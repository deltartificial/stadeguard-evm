// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Script.sol";
import {StadeGuardFactory} from "../contracts/StadeGuardFactory.sol";

/* 
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/  

*/

/// @title DeployStadeGuardFactory
/// @notice Stade Guard Factory deployer.

contract DeployStadeGuardFactory is Script {
    function run(address stadeGuardManagerAddress) external {
        vm.startBroadcast();

        address initialOwner = msg.sender;

        StadeGuardFactory factory =
            new StadeGuardFactory(initialOwner, stadeGuardManagerAddress);

        vm.stopBroadcast();

        console.log("StadeGuardFactory deployed at:", address(factory));
    }
}
