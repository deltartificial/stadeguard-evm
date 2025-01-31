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

/// @title ManageStadeGuardFactory
/// @notice Stade Guard Factory manager.

contract ManageStadeGuardFactory is Script {
    StadeGuardFactory public factory;

    function run(address factoryAddress) public {
        factory = StadeGuardFactory(factoryAddress);
        
        vm.startBroadcast();

        (uint256 collectionID, address collectionAddress) = factory.deployCollection(
            "New Collection",
            "NC",
            "https://api.newcollection.com/",
            block.timestamp + 365 days
        );

        console.log("Collection deployed with ID:", collectionID);
        console.log("Collection address:", collectionAddress);

        vm.stopBroadcast();
    }
}
