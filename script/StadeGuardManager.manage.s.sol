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

/// @title ManageStadeGuardManager
/// @notice Stade Guard Manager manager.

contract ManageStadeGuardManager is Script {
    StadeGuardManager public manager;

    function setUp() public {
        manager = StadeGuardManager(address(0x123));
    }

    function run() public {
        vm.startBroadcast();

        manager.mintTicket(address(0x456), 1);
        manager.withdrawTicket(address(0x456), 1);
        manager.cancelTicket(address(0x456), 1);
        manager.updateBaseURI(address(0x456), "https://new-api.stadeguard.com/");
        manager.toggleActiveStatus(address(0x456));

        vm.stopBroadcast();
    }
}
