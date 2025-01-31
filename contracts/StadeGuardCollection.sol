// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {IStadeGuardCollectionEvents} from
    "./Interfaces/IStadeGuardCollectionEvents.sol";
import {IStadeGuardCollectionErrors} from
    "./Interfaces/IStadeGuardCollectionErrors.sol";
import {ERC721} from "solady/tokens/ERC721.sol";
import {OwnableRoles} from "solady/auth/OwnableRoles.sol";
import {LibString} from "solady/utils/LibString.sol";

/*
   ______          __    _____                 _______     ____        __  _         
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / ___/__  / / /__ ____/ /_(_)__  ___ 
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /__/ _ \/ / / -_) __/ __/ / _ \/ _ \
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/\___/\___/_/_/\__/\__/\__/_/\___/_//_/
                                                                                     

*/

/// @title StadeGuardCollection
/// @author deltartificiel
/// @notice Deploy a collection of tickets.

contract StadeGuardCollection is
    IStadeGuardCollectionEvents,
    IStadeGuardCollectionErrors,
    ERC721,
    OwnableRoles
{
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTANTS                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection ID.
    uint256 public immutable COLLECTION_ID;

    /// @dev Role for the admin.
    uint256 public constant ADMIN_ROLE = _ROLE_0;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          STORAGE                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Ticket name.
    string private _name;

    /// @dev Ticket symbol.
    string private _symbol;

    /// @dev Ticket base URI.
    string private _baseURI;

    /// @dev Current ticket ID.
    uint256 private _currentTicketID;

    /// @dev Ticket expiration time
    uint256 public expirationTime;

    /// @dev Ticket active status
    bool public isActive;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTRUCTOR                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    constructor(
        uint256 collectionID_,
        address stadeGuardManagerAddress_,
        string memory name_,
        string memory symbol_,
        string memory baseURI_,
        uint256 expirationTime_
    ) {
        COLLECTION_ID = collectionID_;
        _initializeOwner(stadeGuardManagerAddress_);
        _name = name_;
        _symbol = symbol_;
        _baseURI = baseURI_;
        expirationTime = expirationTime_;
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      EXTERNAL FUNCTIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to mint a new ticket and set the owner ID.
    /// @param ownerID The owner ID.
    function mintTicket(uint96 ownerID) external onlyOwnerOrRoles(ADMIN_ROLE) {
        if (!isActive) revert CollectionNotActive();
        if (block.timestamp > expirationTime) revert CollectionExpired();
        _mintTicket(ownerID);
        emit TicketMinted(_currentTicketID, ownerID);
    }

    /// @dev Allow owner to mint a new ticket with ticket ID and set the owner ID.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID.
    function mintTicketWithTicketID(uint256 id, uint96 ownerID)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        if (!isActive) revert CollectionNotActive();
        if (block.timestamp > expirationTime) revert CollectionExpired();
        _mintTicketWithTicketID(id, ownerID);
        emit TicketMinted(id, ownerID);
    }

    /// @dev Allow owner to withdraw a ticket back to the StadeGuardManager contract.
    /// @param id The ticket ID.
    /// @notice This will reset the owner of the ticket to 0.
    function withdrawTicket(uint256 id) external onlyOwnerOrRoles(ADMIN_ROLE) {
        if (!isActive) revert CollectionNotActive();
        if (block.timestamp > expirationTime) revert CollectionExpired();
        _withdrawTicket(id);
        emit TicketWithdrew(id);
    }

    /// @dev Allow owner to cancel a ticket.
    /// @param id The ticket ID.
    function cancelTicket(uint256 id) external onlyOwnerOrRoles(ADMIN_ROLE) {
        if (!isActive) revert CollectionNotActive();
        if (block.timestamp > expirationTime) revert CollectionExpired();
        _withdrawTicket(id);
        emit TicketCanceled(id);
    }

    /// @dev Allow owner to set owner ID for a ticket ID.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID.
    function setTicketOwnerID(uint256 id, uint96 ownerID)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        if (!isActive) revert CollectionNotActive();
        if (block.timestamp > expirationTime) revert CollectionExpired();
        _setTicketOwnerID(id, ownerID);
        emit TicketOwnerIDSet(id);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      INTERNAL FUNCTIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to mint a new ticket and set the owner ID.
    /// @param ownerID The owner ID.
    function _mintTicket(uint96 ownerID) internal {
        _mint(address(owner()), _currentTicketID);
        _setTicketOwnerID(_currentTicketID, ownerID);
        _currentTicketID++;
    }

    /// @dev Allow owner to mint a new ticket with ticket ID and set the owner ID.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID.
    function _mintTicketWithTicketID(uint256 id, uint96 ownerID) internal {
        if (exists(id)) revert TicketAlreadyExists();
        _mint(address(owner()), id);
        _setTicketOwnerID(id, ownerID);
    }

    /// @dev Allow owner to withdraw a ticket back to the StadeGuardManager contract.
    /// @param id The ticket ID.
    /// @notice This will reset the owner of the ticket to 0.
    function _withdrawTicket(uint256 id) internal {
        if (!exists(id)) revert TicketDoesNotExist();
        _setTicketOwnerID(id, 0);
    }

    /// @dev Allow owner to set owner ID for a ticket ID.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID.
    function _setTicketOwnerID(uint256 id, uint96 ownerID) internal {
        _setExtraData(id, ownerID);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      OWNER FUNCTIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to update the base URI.
    /// @param baseURI_ The new base URI.
    function updateBaseURI(string memory baseURI_)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        if (bytes(baseURI_).length == 0) revert InvalidBaseURI();
        _baseURI = baseURI_;
        emit BaseURIUpdated(baseURI_);
    }

    /// @dev Allow owner to update the collection expiration time.
    /// @param expirationTime_ The new expiration time.
    function updateExpirationTime(uint256 expirationTime_)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        if (block.timestamp > expirationTime_) revert InvalidExpirationTime();
        expirationTime = expirationTime_;
        emit ExpirationTimeUpdated(expirationTime_);
    }

    /// @dev Allow owner to toggle the active status.
    function toggleActiveStatus() external onlyOwnerOrRoles(ADMIN_ROLE) {
        if (block.timestamp > expirationTime) revert CollectionExpired();
        isActive = !isActive;
        emit ActiveStatusUpdated(isActive);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       VIEW FUNCTIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Get the owner ID for a given ticket ID.
    /// @param id The ticket ID.
    /// @return The owner ID.
    function getTicketOwnerID(uint256 id) external view returns (uint256) {
        if (!exists(id)) revert TicketDoesNotExist();
        return _getExtraData(id);
    }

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
        )
    {
        return (_name, _symbol, _baseURI, expirationTime, isActive);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       ERC721 FUNCTIONS                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Get the name of the ticket.
    /// @return The name of the ticket.
    function name() public view virtual override returns (string memory) {
        return _name;
    }

    /// @dev Get the symbol of the ticket.
    /// @return The symbol of the ticket.
    function symbol() public view virtual override returns (string memory) {
        return _symbol;
    }

    /// @dev Get the ticket URI for a given ticket ID.
    /// @param id The ticket ID.
    /// @return The ticket URI.
    function tokenURI(uint256 id)
        public
        view
        virtual
        override
        returns (string memory)
    {
        if (!exists(id)) revert TicketDoesNotExist();
        return string(abi.encodePacked(_baseURI, LibString.toString(id)));
    }

    /// @dev Check if a ticket ID exists.
    /// @param id The ticket ID.
    /// @return True if the ticket ID exists, false otherwise.
    function exists(uint256 id) public view virtual returns (bool) {
        return _exists(id);
    }
}
