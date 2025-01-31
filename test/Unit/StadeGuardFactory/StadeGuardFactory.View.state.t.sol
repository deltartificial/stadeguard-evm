// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {InitStadeGuardFactory} from "../../InitState/InitStadeGuardFactory.sol";

/* 
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/  
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 
      
*/

/// @title StadeGuardFactoryViewStateTest
/// @author deltartificial
/// @notice View functions testing for StadeGuardFactory contract.

contract StadeGuardFactoryViewStateTest is InitStadeGuardFactory {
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
    /*                  isCollectionActiveWithAddress             */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to check if a collection is active with an address.
    function test_isCollectionActiveWithAddress() public {
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        assertEq(
            stadeGuardFactory.isCollectionActiveWithAddress(collectionAddress),
            false
        );
        vm.prank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);
        assertEq(
            stadeGuardFactory.isCollectionActiveWithAddress(collectionAddress),
            true
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                     isCollectionActiveWithID               */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to check if a collection is active with an ID.
    function test_isCollectionActiveWithID() public {
        assertEq(stadeGuardFactory.isCollectionActiveWithID(0), false);
        address collectionAddress = stadeGuardFactory.getCollectionAddress(0);
        vm.prank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collectionAddress);
        assertEq(stadeGuardFactory.isCollectionActiveWithID(0), true);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                        getCollectionInfo                   */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get collection info with collection ID.
    function test_getCollectionInfo() public {
        (
            string memory name,
            string memory symbol,
            string memory baseURI,
            uint256 expirationTime,
            bool isActive
        ) = stadeGuardFactory.getCollectionInfo(0);
        assertEq(name, name_);
        assertEq(symbol, symbol_);
        assertEq(baseURI, baseURI_);
        assertEq(expirationTime, expirationTime_);
        assertEq(isActive, false);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(
            stadeGuardFactory.getCollectionAddress(0)
        );
        stadeGuardManager.updateBaseURI(
            stadeGuardFactory.getCollectionAddress(0),
            "https://2.api.stadeguards.io/"
        );
        stadeGuardManager.updateExpirationTime(
            stadeGuardFactory.getCollectionAddress(0), 1e10
        );
        (name, symbol, baseURI, expirationTime, isActive) =
            stadeGuardFactory.getCollectionInfo(0);
        assertEq(name, name_);
        assertEq(symbol, symbol_);
        assertEq(baseURI, "https://2.api.stadeguards.io/");
        assertEq(expirationTime, 1e10);
        assertEq(isActive, true);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      getDeployedCollections                */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get all deployed collections.
    function test_getDeployedCollections() public {
        address[] memory deployedCollections =
            stadeGuardFactory.getDeployedCollections();
        assertEq(deployedCollections.length, 1);
        assertEq(
            deployedCollections[0], stadeGuardFactory.getCollectionAddress(0)
        );

        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
        deployedCollections = stadeGuardFactory.getDeployedCollections();
        assertEq(deployedCollections.length, 2);
        assertEq(
            deployedCollections[1], stadeGuardFactory.getCollectionAddress(1)
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                        getCollectionCount                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get collection count.
    function test_getCollectionCount() public {
        assertEq(stadeGuardFactory.getCollectionCount(), 1);
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
        assertEq(stadeGuardFactory.getCollectionCount(), 2);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       getCollectionAddress                 */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should allow caller to get collection address with collection ID.
    function test_getCollectionAddress() public {
        assertEq(
            stadeGuardFactory.getCollectionAddress(0),
            stadeGuardFactory.getDeployedCollections()[0]
        );
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
        assertEq(
            stadeGuardFactory.getCollectionAddress(1),
            stadeGuardFactory.getDeployedCollections()[1]
        );
    }
}
