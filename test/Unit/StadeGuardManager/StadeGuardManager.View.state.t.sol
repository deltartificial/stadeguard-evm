// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {IStadeGuardErrors} from "../../utils/IStadeGuardErrors.sol";
import {InitStadeGuardFactory} from "../../InitState/InitStadeGuardFactory.sol";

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

/// @title StadeGuardManagerViewStateTest
/// @author deltartificial
/// @notice View functions testing for StadeGuardManager contract.

contract StadeGuardManagerViewStateTest is InitStadeGuardFactory {
    /// @dev Collection params used for testing.
    string public name_ = "StadeGuard";
    string public symbol_ = "SG";
    string public baseURI_ = "https://api.stadeguards.com/";
    uint256 public expirationTime_ = 1e9;

    /// @dev Set up function to deploy StadeGuardFactory contract.
    function setUp() public virtual override {
        super.setUp();
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                        getTicketOwnerID                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow caller to get ticket owner ID for a given collection if token ID does not exist.
    function test_getTicketOwnerID_withRevert_CallFailed() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.getTicketOwnerID(collectionAddress, 0);
    }

    /// @dev Should allow caller to get ticket owner ID for a given collection.
    function test_getTicketOwnerID() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);
        stadeGuardManager.mintTicket(collectionAddress, 1);
        assertEq(stadeGuardManager.getTicketOwnerID(collectionAddress, 0), 1);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      getCollectionInfo                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow caller to get collection information if call fails.
    function test_getCollectionInfo_withRevert_CallFailed() public {
        MockFailingContract mockContract = new MockFailingContract();
        
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.getCollectionInfo(address(mockContract));
    }

    /// @dev Should allow caller to get all collection information.
    function test_getCollectionInfo() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        (
            string memory name,
            string memory symbol,
            string memory baseURI,
            uint256 expirationTime,
            bool isActive
        ) = stadeGuardManager.getCollectionInfo(collectionAddress);

        assertEq(name, name_);
        assertEq(symbol, symbol_);
        assertEq(baseURI, baseURI_);
        assertEq(expirationTime, expirationTime_);
        assertEq(isActive, false);

        vm.prank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);

        (,,,, bool isActiveAfterToggle) =
            stadeGuardManager.getCollectionInfo(collectionAddress);
        assertEq(isActiveAfterToggle, true);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                             name                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get collection name with collection address.
    function test_name() public {
        assertEq(
            stadeGuardManager.name(stadeGuardFactory.getCollectionAddress(0)),
            name_
        );
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
        assertEq(
            stadeGuardManager.name(stadeGuardFactory.getCollectionAddress(1)),
            name_
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                            symbol                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get collection symbol with collection address.
    function test_symbol() public {
        assertEq(
            stadeGuardManager.symbol(stadeGuardFactory.getCollectionAddress(0)),
            symbol_
        );
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
        assertEq(
            stadeGuardManager.symbol(stadeGuardFactory.getCollectionAddress(1)),
            symbol_
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           tokenURI                         */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow caller to get token URI with collection address and token ID if token ID does not exist.
    function test_tokenURI_withRevert_CallFailed() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.tokenURI(collectionAddress, 0);
    }

    /// @dev Should allow caller to get token URI with collection address and token ID.
    function test_tokenURI() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);
        stadeGuardManager.mintTicket(collectionAddress, 1);
        assertEq(
            stadeGuardManager.tokenURI(collectionAddress, 0),
            string(abi.encodePacked(baseURI_, "0"))
        );
        stadeGuardManager.mintTicket(collectionAddress, 1);
        assertEq(
            stadeGuardManager.tokenURI(collectionAddress, 1),
            string(abi.encodePacked(baseURI_, "1"))
        );
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                            exists                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to check if a ticket exists with collection address and token ID.
    function test_exists() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);
        stadeGuardManager.mintTicket(collectionAddress, 1);
        assertEq(stadeGuardManager.exists(collectionAddress, 0), true);
        assertEq(stadeGuardManager.exists(collectionAddress, 1), false);
        stadeGuardManager.mintTicket(collectionAddress, 1);
        assertEq(stadeGuardManager.exists(collectionAddress, 1), true);
        vm.stopPrank();
    }
}

// Mock contract that will always revert on staticcall
contract MockFailingContract {
    function getCollectionInfo() external pure {
        revert("Always fails");
    }
}
