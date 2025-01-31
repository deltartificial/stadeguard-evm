// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     
   ____                   
  / __/__________  _______
 / _// __/ __/ _ \/ __(_-<
/___/_/ /_/  \___/_/ /___/
                          
*/

/// @title StadeGuardCollection Errors
/// @author deltartificiel
/// @notice This contract is an interface for the StadeGuardCollection errors.

interface IStadeGuardCollectionErrors {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           ERRORS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Error emitted when collection has expired.
    error CollectionExpired();

    /// @dev Error emitted when collection is not active.
    error CollectionNotActive();

    /// @dev Error emitted when ticket does not exist.
    error TicketDoesNotExist();

    /// @dev Error emitted when ticket already exists.
    error TicketAlreadyExists();

    /// @dev Error emitted when the new expiration time is invalid.
    error InvalidExpirationTime();

    /// @dev Error emitted when the new base URI is invalid.
    error InvalidBaseURI();
}
