// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {IStadeGuardFactoryErrors} from
    "./Interfaces/IStadeGuardFactoryErrors.sol";
import {IStadeGuardFactoryEvents} from
    "./Interfaces/IStadeGuardFactoryEvents.sol";
import {IStadeGuardCollection} from "./Interfaces/IStadeGuardCollection.sol";
import {StadeGuardCollection} from "./StadeGuardCollection.sol";
import {OwnableRoles} from "solady/auth/OwnableRoles.sol";

/* 
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/  

*/

/// @title StadeGuardFactory
/// @author deltartificiel
/// @notice Factory contract for deploying StadeGuardCollection contracts.

contract StadeGuardFactory is
    IStadeGuardFactoryErrors,
    IStadeGuardFactoryEvents,
    OwnableRoles
{
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTANTS                          */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Role for the admin.
    uint256 public constant ADMIN_ROLE = _ROLE_0;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          STORAGE                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Number of collections deployed.
    uint256 private _collectionCount;

    /// @dev Collection ID to collection address mapping.
    mapping(uint256 => address) private _collectionIdToAddress;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      ADDRESS STORAGE                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Address of the StadeGuardManager contract.
    address public stadeGuardManagerAddress;

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         CONSTRUCTOR                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @param initialOwner The initial owner of the contract.
    /// @param stadeGuardManagerAddress_ The address of the StadeGuardManager contract.
    constructor(address initialOwner, address stadeGuardManagerAddress_) {
        _initializeOwner(initialOwner);
        stadeGuardManagerAddress = stadeGuardManagerAddress_;
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                     EXTERNAL FUNCTIONS                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow factory to deploy a new collection contract.
    /// @param name_ Name of the collection.
    /// @param symbol_ Symbol of the collection.
    /// @param baseURI_ Base URI of the collection.
    /// @param expirationTime_ Expiration time of the collection.
    function deployCollection(
        string memory name_,
        string memory symbol_,
        string memory baseURI_,
        uint256 expirationTime_
    )
        external
        onlyOwnerOrRoles(ADMIN_ROLE)
        returns (uint256 collectionID, address collectionAddress)
    {
        collectionID = _collectionCount;

        if (
            bytes(name_).length == 0 || bytes(symbol_).length == 0
                || bytes(baseURI_).length == 0
        ) {
            revert EmptyParameters();
        }

        if (expirationTime_ <= block.timestamp) {
            revert InvalidExpirationTime();
        }

        StadeGuardCollection collection = new StadeGuardCollection(
            collectionID,
            stadeGuardManagerAddress,
            name_,
            symbol_,
            baseURI_,
            expirationTime_
        );

        collectionAddress = address(collection);
        _collectionCount++;
        _collectionIdToAddress[collectionID] = collectionAddress;

        emit CollectionDeployed(collectionID, collectionAddress);
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       VIEW FUNCTIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Get the collection status for a given collection address.
    /// @param collectionAddress The collection address.
    /// @return isActive The active status of the collection.
    function isCollectionActiveWithAddress(address collectionAddress)
        external
        view
        returns (bool)
    {
        return StadeGuardCollection(collectionAddress).isActive();
    }

    /// @dev Get the collection status for a given collection ID.
    /// @param collectionID The collection ID.
    /// @return isActive The active status of the collection.
    function isCollectionActiveWithID(uint256 collectionID)
        external
        view
        returns (bool)
    {
        return StadeGuardCollection(_collectionIdToAddress[collectionID])
            .isActive();
    }

    /// @dev Get the collection info for a given collection ID.
    /// @param collectionID The collection ID.
    /// @return name_ The name of the collection.
    /// @return symbol_ The symbol of the collection.
    /// @return baseURI_ The base URI of the collection.
    /// @return expirationTime_ The expiration time of the collection.
    /// @return isActive_ The active status of the collection.
    function getCollectionInfo(uint256 collectionID)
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
        StadeGuardCollection collection =
            StadeGuardCollection(_collectionIdToAddress[collectionID]);

        (name_, symbol_, baseURI_, expirationTime_, isActive_) =
            collection.getCollectionInfo();
    }

    /// @dev Get the deployed collections.
    /// @return deployedCollections The deployed collections.
    function getDeployedCollections()
        external
        view
        returns (address[] memory deployedCollections)
    {
        deployedCollections = new address[](_collectionCount);

        for (uint256 i; i < _collectionCount; ++i) {
            deployedCollections[i] = _collectionIdToAddress[i];
        }
    }

    /// @dev Get the number of collections deployed.
    /// @return collectionCount The number of collections deployed.
    function getCollectionCount() external view returns (uint256) {
        return _collectionCount;
    }

    /// @dev Get the collection address for a given collection ID.
    /// @param collectionID The collection ID.
    /// @return collectionAddress The collection address.
    function getCollectionAddress(uint256 collectionID)
        external
        view
        returns (address)
    {
        return _collectionIdToAddress[collectionID];
    }

    /// @dev Get the collection ID for a given collection address.
    /// @param collectionAddress The collection address.
    /// @return collectionID The collection ID.

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                    EMERGENCY FUNCTIONS                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Allow owner to update the StadeGuardManager address.
    /// @param stadeGuardManagerAddress_ The new StadeGuardManager address.
    function updateStadeGuardManagerAddress(address stadeGuardManagerAddress_)
        external
        onlyOwner
    {
        stadeGuardManagerAddress = stadeGuardManagerAddress_;
        emit StadeGuardManagerAddressUpdated(stadeGuardManagerAddress_);
    }
}
