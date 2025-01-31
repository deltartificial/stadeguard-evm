// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/                                                                                                                                                                               
   ____                   
  / __/__________  _______
 / _// __/ __/ _ \/ __(_-<
/___/_/ /_/  \___/_/ /___/
                          
*/

/// @title StadeGuardFactory Errors     
/// @author deltartificiel
/// @notice Errors interface for the StadeGuardFactory contract.

interface IStadeGuardFactoryErrors {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           ERRORS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Error emitted when empty parameters are passed into 'deployCollection'.
    error EmptyParameters();

    /// @dev Error emitted when the expiration time is invalid.
    error InvalidExpirationTime();
}
