// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Test, stdError} from "forge-std/Test.sol";
import {StdInvariant} from "forge-std/StdInvariant.sol";
import {StadeGuardFactory} from "../../contracts/StadeGuardFactory.sol";
import {StadeGuardManager} from "../../contracts/StadeGuardManager.sol";
import {StadeGuardCollection} from "../../contracts/StadeGuardCollection.sol";

// Handler contract
contract StadeGuardCollectionHandler is Test {
    StadeGuardCollection public collection;
    mapping(uint256 => bool) public ticketExists;
    uint256 public currentTicketId;
    
    constructor(StadeGuardCollection _collection) {
        collection = _collection;
    }
    
    function mintTicket(uint96 ownerID) external {
        collection.mintTicket(ownerID);
        ticketExists[currentTicketId] = true;
        currentTicketId++;
    }
    
    function mintTicketWithTicketID(uint256 ticketId, uint96 ownerID) external {
        // Prevent minting with max uint
        if (ticketId == type(uint256).max) return;
        collection.mintTicketWithTicketID(ticketId, ownerID);
        ticketExists[ticketId] = true;
    }
    
    function withdrawTicket(uint256 ticketId) external {
        if (!ticketExists[ticketId]) return;
        collection.withdrawTicket(ticketId);
    }
}

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 
      
*/

/// @title StadeGuardCollectionInvariantTest
/// @author deltartificial
/// @notice Invariant testing for StadeGuardCollection contract.

contract StadeGuardCollectionInvariantTest is StdInvariant, Test {
    StadeGuardFactory public factory;
    StadeGuardManager public manager;
    StadeGuardCollection public collection;
    address public owner;
    uint256 public constant COLLECTION_ID = 0;
    
    function setUp() public {
        owner = makeAddr("owner");
        vm.startPrank(owner);
        
        manager = new StadeGuardManager(owner);
        factory = new StadeGuardFactory(owner, address(manager));
        
        (,address collectionAddr) = factory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        collection = StadeGuardCollection(collectionAddr);
        
        // Activate the collection through manager since it's the owner
        manager.toggleActiveStatus(address(collection));
        
        // Create handler contract to manage function calls
        StadeGuardCollectionHandler handler = new StadeGuardCollectionHandler(collection);
        targetContract(address(handler));
        
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION_ID                         */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection ID should never change once set
    function invariant_collectionIDImmutable() public view {
        assertEq(collection.COLLECTION_ID(), COLLECTION_ID, "Collection ID changed");
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      ACTIVE STATUS                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Expired collections should never be in active state
    function invariant_expiredCollectionsNotActive() public view {
        (,,,uint256 expirationTime, bool isActive) = collection.getCollectionInfo();
        if (block.timestamp > expirationTime) {
            assertTrue(!isActive, "Expired collection should not be active");
        }
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      TICKET EXISTENCE                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Non-existent tickets should always revert when querying owner ID
    function invariant_nonExistentTicketsRevert() public {
        vm.expectRevert();
        collection.getTicketOwnerID(type(uint256).max);
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION METADATA                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection metadata should never be empty at any point
    function invariant_metadataNotEmpty() public view {
        (
            string memory name,
            string memory symbol,
            string memory baseURI,
            ,
        ) = collection.getCollectionInfo();
        
        assertTrue(bytes(name).length > 0, "Name should not be empty");
        assertTrue(bytes(symbol).length > 0, "Symbol should not be empty");
        assertTrue(bytes(baseURI).length > 0, "BaseURI should not be empty");
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      MINTING RESTRICTIONS                 */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Tickets should only be mintable when collection is in active state
    function invariant_mintingOnlyWhenActive() public {
        vm.startPrank(address(manager));
        (,,,, bool isActive) = collection.getCollectionInfo();
        if (!isActive) {
            vm.expectRevert();
            collection.mintTicket(123);
        }
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      TICKET WITHDRAWAL                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Withdrawn tickets should always have their owner ID reset to 0
    function invariant_withdrawnTicketsZeroOwnerID() public {
        vm.startPrank(address(manager));
        collection.mintTicket(123);
        uint256 ticketId = 0;
        collection.withdrawTicket(ticketId);
        assertEq(collection.getTicketOwnerID(ticketId), 0, "Withdrawn ticket should have zero owner ID");
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      EXPIRATION CHECKS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Tickets should not be mintable after collection expiration
    function invariant_noMintingAfterExpiration() public {
        (,,,uint256 expirationTime,) = collection.getCollectionInfo();
        if (block.timestamp > expirationTime) {
            vm.startPrank(address(manager));
            vm.expectRevert();
            collection.mintTicket(123);
            vm.stopPrank();
        }
    }
} 