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

/// @title StadeGuardFactoryAdminStateTest
/// @author deltartificial
/// @notice Admin functions testing for StadeGuardFactory contract.

contract StadeGuardFactoryAdminStateTest is InitStadeGuardFactory {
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
    /*                 updateStadeGuardManagerAddress             */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to update StadeGuardManager address.
    /// @param caller Address of the caller.
    /// @param newStadeGuardManagerAddress Address of the new StadeGuardManager.
    function testFuzz_updateStadeGuardManagerAddress_withRevert_callerNotOwner(
        address caller,
        address newStadeGuardManagerAddress
    ) public {
        vm.assume(caller != initialOwner);
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardFactory.updateStadeGuardManagerAddress(
            newStadeGuardManagerAddress
        );
    }

    /// @dev Should allow owner to update StadeGuardManager address.
    /// @param newStadeGuardManagerAddress Address of the new StadeGuardManager.
    function test_updateStadeGuardManagerAddress_withSuccess(
        address newStadeGuardManagerAddress
    ) public {
        vm.prank(initialOwner);
        stadeGuardFactory.updateStadeGuardManagerAddress(
            newStadeGuardManagerAddress
        );
        assertEq(
            stadeGuardFactory.stadeGuardManagerAddress(),
            newStadeGuardManagerAddress
        );
    }
}
