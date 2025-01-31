// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Test, stdError} from "forge-std/Test.sol";
import {StdInvariant} from "forge-std/StdInvariant.sol";
import {StadeGuardFactory} from "../../contracts/StadeGuardFactory.sol";
import {StadeGuardManager} from "../../contracts/StadeGuardManager.sol";
import {StadeGuardCollection} from "../../contracts/StadeGuardCollection.sol";


contract StadeGuardManagerHandler is Test {
    StadeGuardManager public manager;
    StadeGuardCollection public collection;
    mapping(uint256 => bool) public ticketExists;
    uint256 public currentTicketId;
    
    constructor(StadeGuardManager _manager, StadeGuardCollection _collection) {
        manager = _manager;
        collection = _collection;
    }
    
    function mintTicket(uint96 ownerID) external {
        manager.mintTicket(address(collection), ownerID);
        ticketExists[currentTicketId] = true;
        currentTicketId++;
    }
    
    function withdrawTicket(uint256 ticketId) external {
        if (!ticketExists[ticketId]) return;
        manager.withdrawTicket(address(collection), ticketId);
    }
    
    function cancelTicket(uint256 ticketId) external {
        if (!ticketExists[ticketId]) return;
        manager.cancelTicket(address(collection), ticketId);
    }
}

/* 
   ______          __    _____                 ____  ___                           
  / __/ /____ ____/ /__ / ___/_ _____ ________/ /  |/  /__ ____  ___ ____ ____ ____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /|_/ / _ `/ _ \/ _ `/ _ `/ -_) __/
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  /_/\_,_/_//_/\_,_/\_, /\__/_/   
                                                                    /___/          
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 
      
*/

/// @title StadeGuardManagerInvariantTest
/// @author deltartificial
/// @notice Invariant testing for StadeGuardManager contract.

contract StadeGuardManagerInvariantTest is StdInvariant, Test {
    StadeGuardFactory public factory;
    StadeGuardManager public manager;
    StadeGuardCollection public collection;
    address public owner;
    
    function setUp() public {
        owner = makeAddr("owner");
        vm.startPrank(owner);
        
        manager = new StadeGuardManager(owner);
        factory = new StadeGuardFactory(owner, address(manager));
        
        (uint256 collectionId, address collectionAddr) = factory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        collection = StadeGuardCollection(collectionAddr);
        
        manager.toggleActiveStatus(address(collection));
        
        StadeGuardManagerHandler handler = new StadeGuardManagerHandler(manager, collection);
        targetContract(address(handler));
        
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      ACCESS CONTROL                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Only owner or admin should be able to mint tickets
    function invariant_onlyOwnerCanMintTickets() public {
        vm.startPrank(makeAddr("attacker"));
        vm.expectRevert();
        manager.mintTicket(address(collection), 1);
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      TICKET OWNER IDs                      */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Ticket owner IDs should be retrievable after minting
    function invariant_ticketOwnerIDsRetrievable() public {
        vm.startPrank(owner);
        uint96 ownerID = 123;
        manager.mintTicket(address(collection), ownerID);
        uint256 ticketId = 0;
        assertEq(manager.getTicketOwnerID(address(collection), ticketId), ownerID);
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION INFO                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection info should always be retrievable and valid
    function invariant_collectionInfoRetrievable() public view {
        (
            string memory name,
            string memory symbol,
            string memory baseURI,
            uint256 expirationTime,
            bool isActive
        ) = manager.getCollectionInfo(address(collection));
        
        assertTrue(bytes(name).length > 0, "Name should not be empty");
        assertTrue(bytes(symbol).length > 0, "Symbol should not be empty");
        assertTrue(bytes(baseURI).length > 0, "BaseURI should not be empty");
        assertTrue(expirationTime > block.timestamp, "Collection should not be expired");
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      TICKET WITHDRAWAL                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Withdrawn tickets should have their owner ID set to 0
    function invariant_withdrawnTicketsHaveZeroOwnerID() public {
        vm.startPrank(owner);
        uint96 ownerID = 123;
        manager.mintTicket(address(collection), ownerID);
        uint256 ticketId = 0;
        manager.withdrawTicket(address(collection), ticketId);
        assertEq(manager.getTicketOwnerID(address(collection), ticketId), 0);
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      TICKET CANCELLATION                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Canceled tickets should have their owner ID set to 0
    function invariant_canceledTicketsHaveZeroOwnerID() public {
        vm.startPrank(owner);
        uint96 ownerID = 123;
        manager.mintTicket(address(collection), ownerID);
        uint256 ticketId = 0;
        manager.cancelTicket(address(collection), ticketId);
        assertEq(manager.getTicketOwnerID(address(collection), ticketId), 0);
        vm.stopPrank();
    }
} 