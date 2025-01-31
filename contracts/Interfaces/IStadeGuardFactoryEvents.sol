// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/                                                                                      
   ____              __    
  / __/  _____ ___  / /____
 / _/| |/ / -_) _ \/ __(_-<
/___/|___/\__/_//_/\__/___/
                           
*/

/// @title StadeGuardFactory Events
/// @notice This contract is an interface for the StadeGuardFactory events.

interface IStadeGuardFactoryEvents {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           EVENTS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Emitted when a new collection is deployed.
    event CollectionDeployed(
        uint256 indexed collectionID, address indexed collectionAddress
    );

    /// @dev Emitted when the StadeGuardManager address is updated.
    event StadeGuardManagerAddressUpdated(address stadeGuardManagerAddress);
}
