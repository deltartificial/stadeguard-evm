// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/*
   ______          __    _____                 ______              __    
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/  _____ ___  / /____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _/| |/ / -_) _ \/ __(_-<
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/___/|___/\__/_//_/\__/___/
                           
*/

/// @title StadeGuard Events
/// @author deltartificial
/// @notice This contract is an interface for the StadeGuard events.

interface IStadeGuardEvents {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                  STADEGUARDCOLLECTION EVENTS               */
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

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    STADEGUARDFACTORY EVENTS                */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Emitted when a new collection is deployed.
    event CollectionDeployed(
        uint256 indexed collectionID, address indexed collectionAddress
    );
}
