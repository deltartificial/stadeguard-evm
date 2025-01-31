// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Test.sol";
import {StadeGuardFactory} from "../../contracts/StadeGuardFactory.sol";
import {InitStadeGuardManager} from "./InitStadeGuardManager.sol";

/* 
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/  

*/

/// @title InitStadeGuardFactory
/// @author deltartificial
/// @notice Initialize the StadeGuardFactory contract for testing.

abstract contract InitStadeGuardFactory is InitStadeGuardManager, Test {
    StadeGuardFactory internal stadeGuardFactory;

    /// @dev Set up the test environment
    function setUp() public virtual override {
        super.setUp();
        stadeGuardFactory =
            new StadeGuardFactory(initialOwner, address(stadeGuardManager));
    }
}
