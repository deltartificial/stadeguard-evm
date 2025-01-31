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

/// @title StadeGuardAccessControlTest
/// @author deltartificial
/// @notice Functional testing for access control and permissions in the StadeGuard system

contract StadeGuardAccessControlTest is InitStadeGuardFactory {
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    SETUP & HELPERS                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    uint256 public constant ADMIN_ROLE = 0x0000000000000000000000000000000000000000000000000000000000000001;
    uint256 public constant OPERATOR_ROLE = 2;
    address public admin;
    address public operator;
    address public unauthorized;
    uint256 public collectionId;
    address public collectionAddr;

    function setUp() public virtual override {
        super.setUp();
        admin = makeAddr("admin");
        operator = makeAddr("operator");
        unauthorized = makeAddr("unauthorized");
        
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
    /*                    OWNERSHIP TRANSFER                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test ownership transfer scenarios
    function test_scenario_ownershipTransfer() public {
        vm.startPrank(initialOwner);
        stadeGuardFactory.transferOwnership(admin);
        assertEq(stadeGuardFactory.owner(), admin);
        
        vm.stopPrank();
        vm.startPrank(initialOwner);
        vm.expectRevert();
        stadeGuardFactory.deployCollection(
            "New Collection",
            "NEW",
            "ipfs://new/",
            block.timestamp + 365 days
        );
        
        vm.stopPrank();
        vm.startPrank(admin);
        (uint256 newCollectionId, address newCollectionAddr) = stadeGuardFactory.deployCollection(
            "New Collection",
            "NEW",
            "ipfs://new/",
            block.timestamp + 365 days
        );
        assertGt(newCollectionId, 0);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    OPERATOR PERMISSIONS                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test operator permission boundaries
    function test_scenario_operatorPermissions() public {
        vm.startPrank(initialOwner);
        stadeGuardManager.grantRoles(operator, ADMIN_ROLE);
        
        vm.stopPrank();
        vm.startPrank(operator);
        stadeGuardManager.mintTicket(collectionAddr, 123);
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        
        vm.expectRevert();
        stadeGuardManager.grantRoles(unauthorized, ADMIN_ROLE);
        
        vm.expectRevert();
        stadeGuardFactory.updateStadeGuardManagerAddress(address(0x123));
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    UNAUTHORIZED ACCESS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test unauthorized access attempts
    function test_scenario_unauthorizedAccess() public {
        vm.startPrank(unauthorized);
        
        vm.expectRevert();
        stadeGuardFactory.deployCollection(
            "Unauthorized Collection",
            "UNAUTH",
            "ipfs://unauth/",
            block.timestamp + 365 days
        );
        
        vm.expectRevert();
        stadeGuardManager.mintTicket(collectionAddr, 123);
        
        vm.expectRevert();
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        
        vm.expectRevert();
        stadeGuardManager.updateBaseURI(collectionAddr, "ipfs://hack/");
        
        vm.expectRevert();
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    ROLE HIERARCHY                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test role hierarchy and inheritance
    function test_scenario_roleHierarchy() public {
        vm.startPrank(initialOwner);
        stadeGuardManager.grantRoles(admin, ADMIN_ROLE);
        stadeGuardManager.grantRoles(operator, ADMIN_ROLE);
        vm.stopPrank();
        
        vm.startPrank(admin);
        stadeGuardManager.mintTicket(collectionAddr, 123);
        
        vm.expectRevert();
        stadeGuardManager.grantRoles(unauthorized, ADMIN_ROLE);
        vm.stopPrank();
        
        vm.startPrank(operator);
        stadeGuardManager.mintTicket(collectionAddr, 456);
        
        vm.expectRevert();
        stadeGuardManager.grantRoles(unauthorized, ADMIN_ROLE);
        vm.stopPrank();
    }
} 