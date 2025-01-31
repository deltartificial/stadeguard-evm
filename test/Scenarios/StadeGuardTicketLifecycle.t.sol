// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Test} from "forge-std/Test.sol";
import {StadeGuardFactory} from "../../contracts/StadeGuardFactory.sol";
import {StadeGuardManager} from "../../contracts/StadeGuardManager.sol";
import {StadeGuardCollection} from "../../contracts/StadeGuardCollection.sol";
import {InitStadeGuardFactory} from "../InitState/InitStadeGuardFactory.sol";

/*
   ______          __    _____                 ___                             
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / 
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/
                                    
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 
      
      
*/

/// @title StadeGuardTicketLifecycleTest
/// @author deltartificial
/// @notice Functional testing for complete ticket lifecycle scenarios in the StadeGuard system

contract StadeGuardTicketLifecycleTest is InitStadeGuardFactory {
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    SETUP & HELPERS                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    address public user1;
    address public user2;
    uint256 public collectionId;
    address public collectionAddr;

    function setUp() public virtual override {
        super.setUp();
        user1 = makeAddr("user1");
        user2 = makeAddr("user2");
        
        vm.startPrank(initialOwner);
        (collectionId, collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    STANDARD LIFECYCLE                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test complete lifecycle: mint -> transfer -> withdraw -> cancel
    function test_scenario_standardTicketLifecycle() public {
        vm.startPrank(initialOwner);
        uint96 user1ID = 123;
        stadeGuardManager.mintTicketWithTicketID(collectionAddr, 0, user1ID);
        
        StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
        assertEq(collection.getTicketOwnerID(0), user1ID);
        
        uint96 user2ID = 456;
        stadeGuardManager.setTicketOwnerID(collectionAddr, 0, user2ID);
        assertEq(collection.getTicketOwnerID(0), user2ID);
        
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        assertEq(collection.getTicketOwnerID(0), 0);
        
        stadeGuardManager.cancelTicket(collectionAddr, 0);
        assertEq(collection.getTicketOwnerID(0), 0);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    BATCH OPERATIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test batch minting and operations
    function test_scenario_batchTicketOperations() public {
        vm.startPrank(initialOwner);
        
        uint96[] memory ownerIDs = new uint96[](3);
        ownerIDs[0] = 111;
        ownerIDs[1] = 222;
        ownerIDs[2] = 333;
        
        for (uint256 i = 0; i < 3; i++) {
            stadeGuardManager.mintTicketWithTicketID(collectionAddr, i, ownerIDs[i]);
        }
        
        StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
        
        for (uint256 i = 0; i < 3; i++) {
            assertEq(collection.getTicketOwnerID(i), ownerIDs[i]);
        }
        
        uint96[] memory newOwnerIDs = new uint96[](3);
        newOwnerIDs[0] = 444;
        newOwnerIDs[1] = 555;
        newOwnerIDs[2] = 666;
        
        for (uint256 i = 0; i < 3; i++) {
            stadeGuardManager.setTicketOwnerID(collectionAddr, i, newOwnerIDs[i]);
            assertEq(collection.getTicketOwnerID(i), newOwnerIDs[i]);
        }
        
        for (uint256 i = 0; i < 3; i++) {
            stadeGuardManager.withdrawTicket(collectionAddr, i);
            assertEq(collection.getTicketOwnerID(i), 0);
        }
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    EXPIRATION SCENARIOS                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test ticket operations near expiration
    function test_scenario_expirationBehavior() public {
        vm.startPrank(initialOwner);
        
        (uint256 shortCollectionId, address shortCollectionAddr) = stadeGuardFactory.deployCollection(
            "Short Collection",
            "SHORT",
            "ipfs://short/",
            block.timestamp + 1 days
        );
        
        stadeGuardManager.toggleActiveStatus(shortCollectionAddr);
        stadeGuardManager.mintTicketWithTicketID(shortCollectionAddr, 0, 123);
        
        vm.warp(block.timestamp + 23 hours);
        stadeGuardManager.setTicketOwnerID(shortCollectionAddr, 0, 456);
        
        vm.warp(block.timestamp + 2 hours);
        vm.expectRevert();
        stadeGuardManager.setTicketOwnerID(shortCollectionAddr, 0, 789);
        vm.stopPrank();
    }
} 