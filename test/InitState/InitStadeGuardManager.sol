// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {StadeGuardManager} from "../../contracts/StadeGuardManager.sol";

/*
   ______          __    _____                 ____  ___                           
  / __/ /____ ____/ /__ / ___/_ _____ ________/ /  |/  /__ ____  ___ ____ ____ ____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /|_/ / _ `/ _ \/ _ `/ _ `/ -_) __/
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  /_/\_,_/_//_/\_,_/\_, /\__/_/   
                                                                    /___/          

*/

/// @title InitStadeGuardManager
/// @author deltartificial
/// @notice Initialize the StadeGuardManager contract for testing.

abstract contract InitStadeGuardManager {
    StadeGuardManager internal stadeGuardManager;

    /// @dev Address of the initial owner.
    address public initialOwner = address(0);

    /// @dev Set up the test environment
    function setUp() public virtual {
        stadeGuardManager = new StadeGuardManager(initialOwner);
    }
}
