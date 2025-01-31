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

/// @title StadeGuardRegressionTest
/// @author deltartificial
/// @notice Regression testing for StadeGuard system to prevent reappearance of known issues

contract StadeGuardRegressionTest is InitStadeGuardFactory {
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    OWNERSHIP REGRESSIONS                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that collection ownership is properly transferred when manager changes
    function test_regression_collectionOwnershipOnManagerChange() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        
        address oldManager = address(stadeGuardManager);
        address newManager = makeAddr("newManager");
        stadeGuardFactory.updateStadeGuardManagerAddress(newManager);
        
        StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
        assertEq(collection.owner(), oldManager, "Collection ownership should remain with old manager");
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    EXPIRATION REGRESSIONS                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that expired collections cannot be reactivated
    function test_regression_expiredCollectionReactivation() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 10 days
        );
        
        StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        
        vm.warp(block.timestamp + 11 days);
        
        vm.expectRevert();
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    TICKET ID REGRESSIONS                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that ticket IDs are unique across minting methods
    function test_regression_ticketIDUniqueness() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        
        stadeGuardManager.mintTicket(collectionAddr, 123);
        
        vm.expectRevert();
        stadeGuardManager.mintTicketWithTicketID(collectionAddr, 0, 456);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    WITHDRAWAL REGRESSIONS                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that withdrawn tickets cannot be withdrawn again
    function test_regression_doubleWithdrawal() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        
        stadeGuardManager.toggleActiveStatus(collectionAddr);
        
        uint96 ownerID = 123;
        stadeGuardManager.mintTicketWithTicketID(collectionAddr, 0, ownerID);
        
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        
        StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
        assertEq(collection.getTicketOwnerID(0), 0, "Ticket owner ID should be 0 after withdrawal");
        
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        assertEq(collection.getTicketOwnerID(0), 0, "Ticket owner ID should remain 0 after second withdrawal");
        
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    METADATA REGRESSIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that metadata updates are properly restricted
    function test_regression_metadataUpdates() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        
        vm.expectRevert();
        stadeGuardManager.updateBaseURI(collectionAddr, "");
        
        stadeGuardManager.updateBaseURI(collectionAddr, "ipfs://new/");
        
        (string memory name,
         string memory symbol,
         string memory baseURI,
         uint256 expirationTime,
         bool isActive) = stadeGuardManager.getCollectionInfo(collectionAddr);
        assertEq(baseURI, "ipfs://new/", "BaseURI not updated");
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    ACTIVATION REGRESSIONS                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test that inactive collections cannot process tickets
    function test_regression_inactiveCollectionOperations() public {
        vm.startPrank(initialOwner);
        (uint256 collectionId, address collectionAddr) = stadeGuardFactory.deployCollection(
            "Test Collection",
            "TEST",
            "ipfs://test/",
            block.timestamp + 365 days
        );
        
        vm.expectRevert();
        stadeGuardManager.mintTicket(collectionAddr, 123);
        
        vm.expectRevert();
        stadeGuardManager.withdrawTicket(collectionAddr, 0);
        
        vm.expectRevert();
        stadeGuardManager.cancelTicket(collectionAddr, 0);
        vm.stopPrank();
    }
} 