// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Test.sol";
import {StadeGuardFactory} from "../../../contracts/StadeGuardFactory.sol";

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

/// @title StadeGuardFactoryConstructorStateTest
/// @author deltartificial
/// @notice Constructor functions testing for StadeGuardFactory contract.

contract StadeGuardFactoryConstructorStateTest is Test {
    StadeGuardFactory internal stadeGuardFactory;

    /// @dev Address of the initial owner.
    address public initialOwner = address(0);

    /// @dev Address of the StadeGuardManager.
    address internal stadeGuardManager;

    /// @dev Set up the test environment
    function setUp() public virtual {
        stadeGuardFactory =
            new StadeGuardFactory(initialOwner, address(stadeGuardManager));
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          constructor                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Test the initial owner of the contract.
    function test_initialOwner() public view {
        assertEq(address(stadeGuardFactory.owner()), initialOwner);
    }
}
