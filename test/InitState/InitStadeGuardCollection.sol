// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Test.sol";
import {StadeGuardCollection} from "../../contracts/StadeGuardCollection.sol";
import {InitStadeGuardManager} from "./InitStadeGuardManager.sol";

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     

*/

/// @title InitStadeGuardCollection
/// @author deltartificial
/// @notice Initialize the StadeGuardCollection contract for testing.

abstract contract InitStadeGuardCollection is InitStadeGuardManager, Test {
    StadeGuardCollection internal stadeGuardCollection;

    uint256 public collectionID = 0;
    string public name = "StadeGuard";
    string public symbol = "SG";
    string public uri = "https://sg.com";
    uint256 public expirationTime = 1000;

    /// @dev Set up the test environment
    function setUp() public virtual override {
        super.setUp();
        stadeGuardCollection = new StadeGuardCollection(
            collectionID,
            address(stadeGuardManager),
            name,
            symbol,
            uri,
            expirationTime
        );
    }
}
