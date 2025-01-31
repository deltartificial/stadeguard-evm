// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {Test, stdError} from "forge-std/Test.sol";
import {StdInvariant} from "forge-std/StdInvariant.sol";
import {StadeGuardFactory} from "../../contracts/StadeGuardFactory.sol";
import {StadeGuardManager} from "../../contracts/StadeGuardManager.sol";
import {StadeGuardCollection} from "../../contracts/StadeGuardCollection.sol";

contract StadeGuardFactoryHandler is Test {
    StadeGuardFactory public factory;
    StadeGuardManager public manager;
    address public owner;
    
    constructor(StadeGuardFactory _factory, StadeGuardManager _manager, address _owner) {
        factory = _factory;
        manager = _manager;
        owner = _owner;
    }
    
    function deployCollection(
        string memory name,
        string memory symbol,
        string memory baseURI,
        uint256 expirationTime
    ) external {
        if (msg.sender != owner) return;
        
        expirationTime = bound(expirationTime, block.timestamp + 1 days, block.timestamp + 1000 days);
        factory.deployCollection(name, symbol, baseURI, expirationTime);
    }
    
    function updateStadeGuardManagerAddress(address newManager) external {
        if (msg.sender != owner) return;
        
        if (newManager == address(0)) return;
        
        factory.updateStadeGuardManagerAddress(newManager);
        
        address[] memory collections = factory.getDeployedCollections();
        for (uint256 i = 0; i < collections.length; i++) {
            StadeGuardCollection collection = StadeGuardCollection(collections[i]);
            collection.transferOwnership(newManager);
        }
    }
    
    function transferOwnership(address newOwner) external {
        return;
    }
}

/* 
   ______          __    _____                 ______         __               
  / __/ /____ ____/ /__ / ___/_ _____ ________/ / __/__ _____/ /____  ______ __
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / _// _ `/ __/ __/ _ \/ __/ // /
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  \_,_/\__/\__/\___/_/  \_, / 
                                                                        /___/  
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 
      
*/

/// @title StadeGuardFactoryInvariantTest
/// @author deltartificial
/// @notice Invariant testing for StadeGuardFactory contract.

contract StadeGuardFactoryInvariantTest is StdInvariant, Test {
    StadeGuardFactory public factory;
    StadeGuardManager public manager;
    address public owner;
    
    function setUp() public {
        owner = makeAddr("owner");
        vm.startPrank(owner);
        
        manager = new StadeGuardManager(owner);
        factory = new StadeGuardFactory(owner, address(manager));
        
        StadeGuardFactoryHandler handler = new StadeGuardFactoryHandler(factory, manager, owner);
        targetContract(address(handler));
        
        vm.stopPrank();
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION COUNT                      */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection count should always match the number of deployed collections
    function invariant_collectionCountMatchesDeployedCollections() public view {
        address[] memory deployedCollections = factory.getDeployedCollections();
        assertEq(deployedCollections.length, factory.getCollectionCount(), "Collection count mismatch");
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION ADDRESS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection addresses should never be zero address
    function invariant_collectionAddressesNeverZero() public view {
        address[] memory deployedCollections = factory.getDeployedCollections();
        for (uint256 i = 0; i < deployedCollections.length; i++) {
            assertTrue(deployedCollections[i] != address(0), "Collection address is zero");
        }
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION IDs                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Collection IDs should be sequential and match their index in storage
    function invariant_collectionIDsSequential() public view {
        uint256 count = factory.getCollectionCount();
        for (uint256 i = 0; i < count; i++) {
            address collectionAddr = factory.getCollectionAddress(i);
            require(collectionAddr != address(0), "Collection not found");
            StadeGuardCollection collection = StadeGuardCollection(collectionAddr);
            assertEq(collection.COLLECTION_ID(), i, "Collection ID not sequential");
        }
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      MANAGER ADDRESS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev StadeGuardManager address should never be zero address
    function invariant_managerAddressNeverZero() public view {
        assertTrue(factory.stadeGuardManagerAddress() != address(0), "Manager address is zero");
    }
    
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      COLLECTION OWNERSHIP                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev All collections should be owned by the current manager
    function invariant_collectionsOwnedByManager() public view {
        address[] memory deployedCollections = factory.getDeployedCollections();
        address currentManager = factory.stadeGuardManagerAddress();
        for (uint256 i = 0; i < deployedCollections.length; i++) {
            StadeGuardCollection collection = StadeGuardCollection(deployedCollections[i]);
            assertEq(collection.owner(), currentManager, "Collection not owned by current manager");
        }
    }
} 