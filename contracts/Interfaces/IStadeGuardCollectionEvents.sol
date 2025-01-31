// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     
   ____              __    
  / __/  _____ ___  / /____
 / _/| |/ / -_) _ \/ __(_-<
/___/|___/\__/_//_/\__/___/
                           
*/

/// @title StadeGuardCollection Events
/// @author deltartificiel
/// @notice This contract is an interface for the StadeGuardCollection events.

interface IStadeGuardCollectionEvents {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           EVENTS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Emitted when a new ticket is minted.
    event TicketMinted(uint256 indexed ticketID, uint96 indexed ownerID);

    /// @dev Emitted when a ticket is withdrawn back to the StadeGuardManager.
    event TicketWithdrew(uint256 indexed ticketID);

    /// @dev Emitted when a ticket is canceled.
    event TicketCanceled(uint256 indexed ticketID);

    /// @dev Emitted when a ticket owner is set.
    event TicketOwnerIDSet(uint256 indexed ticketID);

    /// @dev Emitted when the base URI is updated.
    event BaseURIUpdated(string baseURI);

    /// @dev Emitted when the StadeGuardManager address is updated.
    event StadeGuardManagerAddressUpdated(address stadeGuardManagerAddress);

    /// @dev Emitted when the expiration time is updated.
    event ExpirationTimeUpdated(uint256 expirationTime);

    /// @dev Emitted when the active status is updated.
    event ActiveStatusUpdated(bool isActive);
}
