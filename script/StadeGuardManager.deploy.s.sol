// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Script.sol";
import {StadeGuardManager} from "../contracts/StadeGuardManager.sol";

/*
   ______          __    _____                 ____  ___                           
  / __/ /____ ____/ /__ / ___/_ _____ ________/ /  |/  /__ ____  ___ ____ ____ ____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /|_/ / _ `/ _ \/ _ `/ _ `/ -_) __/
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  /_/\_,_/_//_/\_,_/\_, /\__/_/   
                                                                    /___/          

*/

/// @title DeployStadeGuardManager
/// @notice Stade Guard Manager deployer.

contract DeployStadeGuardManager is Script {
    function run() external {
        vm.startBroadcast();

        address initialOwner = msg.sender;

        StadeGuardManager manager = new StadeGuardManager(initialOwner);

        vm.stopBroadcast();

        console.log("StadeGuardManager deployed at:", address(manager));
    }
}
