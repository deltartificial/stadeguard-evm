// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     
   ____     __          ___            
  /  _/__  / /____ ____/ _/__ ________ 
 _/ // _ \/ __/ -_) __/ _/ _ `/ __/ -_)
/___/_//_/\__/\__/_/ /_/ \_,_/\__/\__/ 
                                       
*/

/// @title StadeGuardCollection Interface
/// @author deltartificiel
/// @notice This contract is an interface for the StadeGuardCollection.

interface IStadeGuardCollection {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         INTERFACE                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Get the collection info.
    /// @return name_ The name of the collection.
    /// @return symbol_ The symbol of the collection.
    /// @return baseURI_ The base URI of the collection.
    /// @return expirationTime_ The expiration time of the collection.
    /// @return isActive_ The active status of the collection.
    function getCollectionInfo()
        external
        view
        returns (
            string memory name_,
            string memory symbol_,
            string memory baseURI_,
            uint256 expirationTime_,
            bool isActive_
        );
}
