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

/// @title StadeGuardCollectionManagementTest
/// @author deltartificial
/// @notice Functional testing for collection management scenarios in the StadeGuard system

contract StadeGuardCollectionManagementTest is InitStadeGuardFactory {
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    SETUP & HELPERS                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    uint256 public constant ADMIN_ROLE = 1;
    address public operator;
    uint256 public collectionId;
    address public collectionAddr;

    function setUp() public virtual override {
        super.setUp();
        operator = makeAddr("operator");
        
        vm.startPrank(initialOwner);
        (collectionId, collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    COLLECTION LIFECYCLE                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test complete collection lifecycle: deploy -> activate -> manage -> expire
    function test_scenario_collectionLifecycle() public {
        vm.startPrank(initialOwner);
        
        (string memory name,
         string memory symbol,
         string memory baseURI,
         uint256 expirationTime,
         bool isActive) = stadeGuardManager.getCollectionInfo(collectionAddr);
         
        assertEq(name, "Test Collection");
        assertEq(symbol, "TEST");
        assertEq(baseURI, "ipfs://test/");
        assertEq(isActive, false);
        
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        (, , , , bool isActiveAfterToggle) = stadeGuardManager.getCollectionInfo(collectionAddr);
        assertEq(isActiveAfterToggle, true);
        
        stadeGuardManager.updateBaseURI(collectionAddr, "ipfs://updated/");
        (, , string memory updatedURI, ,) = stadeGuardManager.getCollectionInfo(collectionAddr);
        assertEq(updatedURI, "ipfs://updated/");
        
        vm.warp(block.timestamp + 366 days);
        vm.expectRevert();
        stadeGuardManager.mintTicket(collectionAddr, 123);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    OPERATOR MANAGEMENT                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test operator management scenarios
    function test_scenario_operatorManagement() public {
        vm.startPrank(initialOwner);
        stadeGuardManager.grantRoles(operator, ADMIN_ROLE);
        assertTrue(stadeGuardManager.hasAllRoles(operator, ADMIN_ROLE));
        
        vm.stopPrank();
        vm.startPrank(operator);
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        (, , , , bool isActive) = stadeGuardManager.getCollectionInfo(collectionAddr);
        assertTrue(isActive);
        
        vm.stopPrank();
        vm.startPrank(initialOwner);
        stadeGuardManager.revokeRoles(operator, ADMIN_ROLE);
        assertFalse(stadeGuardManager.hasAllRoles(operator, ADMIN_ROLE));
        
        vm.stopPrank();
        vm.startPrank(operator);
        vm.expectRevert();
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    MULTI-COLLECTION                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test managing multiple collections
    function test_scenario_multiCollectionManagement() public {
        vm.startPrank(initialOwner);
        
        (uint256 collection2Id, address collection2Addr) = stadeGuardFactory.deployCollection(
            "Collection 2",
            "TEST2",
            "ipfs://test2/",
            block.timestamp + 365 days
        );
        
        (uint256 collection3Id, address collection3Addr) = stadeGuardFactory.deployCollection(
            "Collection 3",
            "TEST3",
            "ipfs://test3/",
            block.timestamp + 180 days
        );
        
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        stadeGuardManager.toggleActiveStatus(collection2Addr);
        stadeGuardManager.toggleActiveStatus(collection3Addr);
        
        (, , , , bool isActive1) = stadeGuardManager.getCollectionInfo(collectionAddr);
        (, , , , bool isActive2) = stadeGuardManager.getCollectionInfo(collection2Addr);
        (, , , , bool isActive3) = stadeGuardManager.getCollectionInfo(collection3Addr);
        
        assertTrue(isActive1 && isActive2 && isActive3);
        
        vm.warp(block.timestamp + 200 days);
        
        vm.expectRevert();
        stadeGuardManager.mintTicket(collection3Addr, 123);
        
        stadeGuardManager.mintTicket(collectionAddr, 456);
        stadeGuardManager.mintTicket(collection2Addr, 789);
        vm.stopPrank();
    }
} 