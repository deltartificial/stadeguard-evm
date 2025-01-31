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

/// @title DeployStadeGuardCollection
/// @notice Stade Guard Collection deployer.
contract DeployStadeGuardCollection is Script {
    function run(address stadeGuardManagerAddress) external {
        vm.startBroadcast();

        uint256 collectionID = 1;
        string memory name = "StadeGuard Ticket";
        string memory symbol = "SGT";
        string memory baseURI = "https://api.stadeguard.com/tickets/";
        uint256 expirationTime = block.timestamp + 365 days;

        StadeGuardCollection collection = new StadeGuardCollection(
            collectionID,
            stadeGuardManagerAddress,
            name,
            symbol,
            baseURI,
            expirationTime
        );

        vm.stopBroadcast();

        console.log("StadeGuardCollection deployed at:", address(collection));
    }
}
