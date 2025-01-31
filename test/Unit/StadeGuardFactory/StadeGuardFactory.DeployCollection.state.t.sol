// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {IStadeGuardErrors} from "../../utils/IStadeGuardErrors.sol";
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

/// @title StadeGuardFactoryDeployCollectionStateTest
/// @author deltartificial
/// @notice DeployCollection functions testing for StadeGuardFactory contract.

contract StadeGuardFactoryDeployCollectionStateTest is InitStadeGuardFactory {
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
    /*                       deployCollection                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to deploy a collection.
    /// @param caller Address of the caller.
    /// @param name Name of the collection.
    /// @param symbol Symbol of the collection.
    /// @param baseURI Base URI of the collection.
    /// @param expirationTime Expiration time of the collection.
    function testFuzz_deployCollection_withRevert_callerNotOwner(
        address caller,
        string memory name,
        string memory symbol,
        string memory baseURI,
        uint256 expirationTime
    ) public {
        vm.assume(caller != initialOwner);
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardFactory.deployCollection(
            name, symbol, baseURI, expirationTime
        );
    }

    /// @dev Should not allow owner to deploy a collection if name is empty.
    /// @param symbol Symbol of the collection.
    /// @param baseURI Base URI of the collection.
    /// @param expirationTime Expiration time of the collection.
    function testFuzz_deployCollection_withRevert_nameEmpty(
        string memory symbol,
        string memory baseURI,
        uint256 expirationTime
    ) public {
        string memory name = "";
        vm.assume(bytes(symbol).length > 0);
        vm.assume(bytes(baseURI).length > 0);
        vm.assume(expirationTime > block.timestamp);
        vm.prank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.EmptyParameters.selector);
        stadeGuardFactory.deployCollection(
            name, symbol, baseURI, expirationTime
        );
    }

    /// @dev Should not allow owner to deploy a collection if symbol is empty.
    /// @param name Name of the collection.
    /// @param baseURI Base URI of the collection.
    /// @param expirationTime Expiration time of the collection.
    function testFuzz_deployCollection_withRevert_symbolEmpty(
        string memory name,
        string memory baseURI,
        uint256 expirationTime
    ) public {
        string memory symbol = "";
        vm.assume(bytes(name).length > 0);
        vm.assume(bytes(baseURI).length > 0);
        vm.assume(expirationTime > block.timestamp);
        vm.prank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.EmptyParameters.selector);
        stadeGuardFactory.deployCollection(
            name, symbol, baseURI, expirationTime
        );
    }

    /// @dev Should not allow owner to deploy a collection if baseURI is empty.
    /// @param name Name of the collection.
    /// @param symbol Symbol of the collection.
    /// @param expirationTime Expiration time of the collection.
    function testFuzz_deployCollection_withRevert_baseURIEmpty(
        string memory name,
        string memory symbol,
        uint256 expirationTime
    ) public {
        string memory baseURI = "";
        vm.assume(bytes(name).length > 0);
        vm.assume(bytes(symbol).length > 0);
        vm.assume(expirationTime > block.timestamp);
        vm.prank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.EmptyParameters.selector);
        stadeGuardFactory.deployCollection(
            name, symbol, baseURI, expirationTime
        );
    }

    /// @dev Should not allow owner to deploy a collection if expiration time is invalid.
    /// @param name Name of the collection.
    /// @param symbol Symbol of the collection.
    /// @param baseURI Base URI of the collection.
    function testFuzz_deployCollection_withRevert_invalidExpirationTime(
        string memory name,
        string memory symbol,
        string memory baseURI
    ) public {
        uint256 expirationTime = block.timestamp;
        vm.assume(bytes(name).length > 0);
        vm.assume(bytes(symbol).length > 0);
        vm.assume(bytes(baseURI).length > 0);
        vm.prank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.InvalidExpirationTime.selector);
        stadeGuardFactory.deployCollection(
            name, symbol, baseURI, expirationTime
        );
    }

    /// @dev Should allow owner to deploy a collection.
    /// @param name Name of the collection.
    /// @param symbol Symbol of the collection.
    /// @param baseURI Base URI of the collection.
    /// @param expirationTime Expiration time of the collection.
    function testFuzz_deployCollection(
        string memory name,
        string memory symbol,
        string memory baseURI,
        uint256 expirationTime
    ) public {
        vm.assume(bytes(name).length > 0);
        vm.assume(bytes(symbol).length > 0);
        vm.assume(bytes(baseURI).length > 0);
        vm.assume(expirationTime > block.timestamp);

        vm.prank(initialOwner);
        (uint256 collectionID, address collectionAddress) = stadeGuardFactory
            .deployCollection(name, symbol, baseURI, expirationTime);

        assertEq(collectionID, 1);
        assertEq(collectionAddress, stadeGuardFactory.getCollectionAddress(1));
        assertEq(stadeGuardFactory.getCollectionCount(), 2);

        (
            string memory retrievedName,
            string memory retrievedSymbol,
            string memory retrievedBaseURI,
            uint256 retrievedExpTime,
            bool isActive
        ) = stadeGuardFactory.getCollectionInfo(collectionID);

        assertEq(retrievedName, name);
        assertEq(retrievedSymbol, symbol);
        assertEq(retrievedBaseURI, baseURI);
        assertEq(retrievedExpTime, expirationTime);
        assertEq(isActive, false);
    }
}
