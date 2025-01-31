// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "forge-std/Script.sol";
import {StadeGuardCollection} from "../contracts/StadeGuardCollection.sol";

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     

*/

/// @title ManageStadeGuardCollection
/// @notice Stade Guard Collection manager.

contract ManageStadeGuardCollection is Script {
    StadeGuardCollection public collection;

    function setUp() public {
        collection = StadeGuardCollection(address(0xDEF));
    }

    function run() public {
        vm.startBroadcast();

        collection.mintTicket(1);
        collection.mintTicketWithTicketID(100, 2);
        collection.withdrawTicket(1);
        collection.cancelTicket(2);
        collection.updateBaseURI("https://new-api.collection.com/");
        collection.toggleActiveStatus();

        vm.stopBroadcast();
    }
}
