// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {OwnableRoles} from "solady/auth/OwnableRoles.sol";

/*
   ______          __    _____                 ____  ___                           
  / __/ /____ ____/ /__ / ___/_ _____ ________/ /  |/  /__ ____  ___ ____ ____ ____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /|_/ / _ `/ _ \/ _ `/ _ `/ -_) __/
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  /_/\_,_/_//_/\_,_/\_, /\__/_/   
                                                                    /___/          

*/

/// @title StadeGuardManager
/// @author deltartificiel
/// @notice Middleware manager contract to interact with collections contracts.

contract StadeGuardManager is OwnableRoles {
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTANTS                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Role for the admin.
    uint256 public constant ADMIN_ROLE = _ROLE_0;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                           ERRORS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Error message for failed call.
    error CallFailed();

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTRUCTOR                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @param initialOwner The initial owner of the contract.
    constructor(address initialOwner) {
        _initializeOwner(initialOwner);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    COLLECTION FUNCTIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to mint a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param ownerID The owner ID of the ticket.
    function mintTicket(address collection, uint96 ownerID)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature("mintTicket(uint96)", ownerID)
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to mint a ticket for a given collection with a ticket ID.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID of the ticket.
    function mintTicketWithTicketID(
        address collection,
        uint256 id,
        uint96 ownerID
    ) external onlyOwnerOrRoles(ADMIN_ROLE) {
        (bool success,) = collection.call(
            abi.encodeWithSignature(
                "mintTicketWithTicketID(uint256,uint96)", id, ownerID
            )
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to withdraw a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    function withdrawTicket(address collection, uint256 id)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature("withdrawTicket(uint256)", id)
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to cancel a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    function cancelTicket(address collection, uint256 id)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature("cancelTicket(uint256)", id)
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to set the owner ID of a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    /// @param ownerID The owner ID of the ticket.
    function setTicketOwnerID(address collection, uint256 id, uint96 ownerID)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature(
                "setTicketOwnerID(uint256,uint96)", id, ownerID
            )
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      MANAGE FUNCTIONS                      */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to update the base URI of a collection.
    /// @param collection The collection contract address.
    /// @param baseURI_ The new base URI.
    function updateBaseURI(address collection, string memory baseURI_)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature("updateBaseURI(string)", baseURI_)
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to update the expiration time of a collection.
    /// @notice The new expiration time must be greater than the current time.
    /// @param collection The collection contract address.
    /// @param expirationTime_ The new expiration time.
    function updateExpirationTime(address collection, uint256 expirationTime_)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) = collection.call(
            abi.encodeWithSignature(
                "updateExpirationTime(uint256)", expirationTime_
            )
        );
        if (!success) {
            revert CallFailed();
        }
    }

    /// @dev Allow owner to toggle the active status of a collection.
    /// @param collection The collection contract address.
    function toggleActiveStatus(address collection)
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
    {
        (bool success,) =
            collection.call(abi.encodeWithSignature("toggleActiveStatus()"));
        if (!success) {
            revert CallFailed();
        }
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                        VIEW FUNCTIONS                      */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow caller to get the owner ID of a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    /// @return ownerID The owner ID of the ticket.
    function getTicketOwnerID(address collection, uint256 id)
        external
        view
        returns (uint96 ownerID)
    {
        (bool success, bytes memory data) = collection.staticcall(
            abi.encodeWithSignature("getTicketOwnerID(uint256)", id)
        );
        if (!success) {
            revert CallFailed();
        }
        ownerID = abi.decode(data, (uint96));
    }

    /// @dev Allow caller to get all collection information.
    /// @param collection The collection contract address.
    /// @return name_ The name of the collection.
    /// @return symbol_ The symbol of the collection.
    /// @return baseURI_ The base URI of the collection.
    /// @return expirationTime_ The expiration time of the collection.
    /// @return isActive_ The active status of the collection.
    function getCollectionInfo(address collection)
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
        (bool success, bytes memory data) = collection.staticcall(
            abi.encodeWithSignature("getCollectionInfo()")
        );
        if (!success) {
            revert CallFailed();
        }
        return abi.decode(data, (string, string, string, uint256, bool));
    }

    /// @dev Allow caller to get the name of a collection.
    /// @param collection The collection contract address.
    /// @return name_ The name of the collection.
    function name(address collection)
        external
        view
        returns (string memory name_)
    {
        (bool success, bytes memory data) =
            collection.staticcall(abi.encodeWithSignature("name()"));
        if (success) {
            name_ = abi.decode(data, (string));
        }
    }

    /// @dev Allow caller to get the symbol of a collection.
    /// @param collection The collection contract address.
    /// @return symbol_ The symbol of the collection.
    function symbol(address collection)
        external
        view
        returns (string memory symbol_)
    {
        (bool success, bytes memory data) =
            collection.staticcall(abi.encodeWithSignature("symbol()"));
        if (success) {
            symbol_ = abi.decode(data, (string));
        }
    }

    /// @dev Allow caller to get the token URI of a ticket for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    /// @return tokenURI_ The token URI of the ticket.
    function tokenURI(address collection, uint256 id)
        external
        view
        returns (string memory tokenURI_)
    {
        (bool success, bytes memory data) = collection.staticcall(
            abi.encodeWithSignature("tokenURI(uint256)", id)
        );
        if (!success) {
            revert CallFailed();
        }
        tokenURI_ = abi.decode(data, (string));
    }

    /// @dev Allow caller to check if a ticket exists for a given collection.
    /// @param collection The collection contract address.
    /// @param id The ticket ID.
    /// @return exists_ True if the ticket exists, false otherwise.
    function exists(address collection, uint256 id)
        external
        view
        returns (bool exists_)
    {
        (bool success, bytes memory data) = collection.staticcall(
            abi.encodeWithSignature("exists(uint256)", id)
        );
        if (success) {
            exists_ = abi.decode(data, (bool));
        }
    }
}
