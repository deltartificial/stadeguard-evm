// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import {IStadeGuardErrors} from "../../utils/IStadeGuardErrors.sol";
import {InitStadeGuardFactory} from "../../InitState/InitStadeGuardFactory.sol";

/*
   ______          __    _____                 ____  ___                           
  / __/ /____ ____/ /__ / ___/_ _____ ________/ /  |/  /__ ____  ___ ____ ____ ____
 _\ \/ __/ _ `/ _  / -_) (_ / // / _ `/ __/ _  / /|_/ / _ `/ _ \/ _ `/ _ `/ -_) __/
/___/\__/\_,_/\_,_/\__/\___/\_,_/\_,_/_/  \_,_/_/  /_/\_,_/_//_/\_,_/\_, /\__/_/   
                                                                    /___/          
 ______        __ 
/_  __/__ ___ / /_
 / / / -_|_-</ __/
/_/  \__/___/\__/ 

*/

/// @title StadeGuardManagerAdminStateTest
/// @author deltartificial
/// @notice Admin functions testing for StadeGuardManager contract.

contract StadeGuardManagerAdminStateTest is InitStadeGuardFactory {
    /// @dev Collection params used for testing.
    string public name_ = "StadeGuard";
    string public symbol_ = "SG";
    string public baseURI_ = "https://api.stadeguards.com/";
    uint256 public expirationTime_ = 1000;

    /// @dev Set up function
    function setUp() public virtual override {
        super.setUp();
        vm.prank(initialOwner);
        stadeGuardFactory.deployCollection(
            name_, symbol_, baseURI_, expirationTime_
        );
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          mintTicket                        */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to mint ticket.
    /// @param caller Address of the caller.
    function testFuzz_mintTicket_withRevert_callerNotOwner(address caller)
        public
    {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint96 ownerID = 1;
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.mintTicket(collection, ownerID);
    }

    /// @dev Should not allow owner to mint ticket if collection is not active.
    function test_mintTicket_withRevert_collectionNotActive() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.mintTicket(collection, ownerID);
    }

    /// @dev Should allow owner to mint ticket.
    function test_mintTicket() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.mintTicket(collection, ownerID);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      mintTicketWithTicketID                */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to mint ticket with ticket ID.
    /// @param caller Address of the caller.
    function testFuzz_mintTicketWithTicketID_withRevert_callerNotOwner(
        address caller
    ) public {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.mintTicketWithTicketID(collection, id, ownerID);
    }

    /// @dev Should not allow owner to mint ticket with ticket ID if collection is not active.
    function test_mintTicketWithTicketID_withRevert_collectionNotActive()
        public
    {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.mintTicketWithTicketID(collection, id, ownerID);
    }

    /// @dev Should allow owner to mint ticket with ticket ID.
    function test_mintTicketWithTicketID() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.mintTicketWithTicketID(collection, id, ownerID);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         withdrawTicket                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to withdraw ticket.
    /// @param caller Address of the caller.
    function testFuzz_withdrawTicket_withRevert_callerNotOwner(address caller)
        public
    {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.withdrawTicket(collection, id);
    }

    /// @dev Should not allow owner to withdraw ticket if collection is not active.
    function test_withdrawTicket_withRevert_collectionNotActive() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.startPrank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.withdrawTicket(collection, id);
    }

    /// @dev Should not allow owner to withdraw ticket if ticket does not exist.
    function test_withdrawTicket_withRevert_ticketDoesNotExist() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.withdrawTicket(collection, id);
    }

    /// @dev Should allow owner to withdraw ticket.
    /// @param id ID of the ticket.
    function testFuzz_withdrawTicket(uint256 id) public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.mintTicketWithTicketID(collection, id, 1);
        stadeGuardManager.withdrawTicket(collection, id);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         cancelTicket                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to cancel ticket.
    /// @param caller Address of the caller.
    function testFuzz_cancelTicket_withRevert_callerNotOwner(address caller)
        public
    {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.cancelTicket(collection, id);
    }

    /// @dev Should not allow owner to cancel ticket if collection is not active.
    function test_cancelTicket_withRevert_collectionNotActive() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.startPrank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.cancelTicket(collection, id);
    }

    /// @dev Should not allow owner to cancel ticket if ticket does not exist.
    function test_cancelTicket_withRevert_ticketDoesNotExist() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.cancelTicket(collection, id);
    }

    /// @dev Should allow owner to cancel ticket.
    /// @param id ID of the ticket.
    function testFuzz_cancelTicket(uint256 id) public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.mintTicketWithTicketID(collection, id, 1);
        stadeGuardManager.cancelTicket(collection, id);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                        setTicketOwnerID                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to set ticket owner ID.
    /// @param caller Address of the caller.
    function testFuzz_setTicketOwnerID_withRevert_callerNotOwner(address caller)
        public
    {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.setTicketOwnerID(collection, id, ownerID);
    }

    /// @dev Should not allow owner to set ticket owner ID if collection is not active.
    function test_setTicketOwnerID_withRevert_collectionNotActive() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.setTicketOwnerID(collection, id, ownerID);
    }

    /// @dev Should allow owner to set ticket owner ID.
    function test_setTicketOwnerID() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        uint256 id = 1;
        uint96 ownerID = 1;
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.setTicketOwnerID(collection, id, ownerID);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                         updateBaseURI                      */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to update base URI.
    /// @param caller Address of the caller.
    function testFuzz_updateBaseURI_withRevert_callerNotOwner(address caller)
        public
    {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.updateBaseURI(collection, baseURI_);
    }

    /// @dev Should not allow owner to update base URI if base URI is invalid.
    function test_updateBaseURI_withRevert_invalidBaseURI() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.updateBaseURI(collection, "");
    }

    /// @dev Should allow owner to update base URI.
    function test_updateBaseURI() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.updateBaseURI(collection, baseURI_);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      updateExpirationTime                  */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to update expiration time.
    /// @param caller Address of the caller.
    function testFuzz_updateExpirationTime_withRevert_callerNotOwner(
        address caller
    ) public {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.updateExpirationTime(collection, expirationTime_);
    }

    /// @dev Should not allow owner to update expiration time if expiration time is invalid.
    function test_updateExpirationTime_withRevert_invalidExpirationTime()
        public
    {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.updateExpirationTime(collection, 0);
    }

    /// @dev Should allow owner to update expiration time.
    function test_updateExpirationTime() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        stadeGuardManager.updateExpirationTime(collection, expirationTime_);
        vm.stopPrank();
    }

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      toggleActiveStatus                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

    /// @dev Should not allow random caller to toggle active status.
    /// @param caller Address of the caller.
    function testFuzz_toggleActiveStatus_withRevert_callerNotOwner(
        address caller
    ) public {
        vm.assume(caller != initialOwner);
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.prank(caller);
        vm.expectRevert(IStadeGuardErrors.Unauthorized.selector);
        stadeGuardManager.toggleActiveStatus(collection);
    }

    /// @dev Should handle the case where toggleActiveStatus call fails.
    function test_toggleActiveStatus_CallFailed() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);

        vm.warp(1e10);

        vm.expectRevert(IStadeGuardErrors.CallFailed.selector);
        stadeGuardManager.toggleActiveStatus(collection);

        vm.stopPrank();
    }

    /// @dev Should allow owner to toggle active status.
    function test_toggleActiveStatus() public {
        address collection = stadeGuardFactory.getCollectionAddress(0);
        vm.startPrank(initialOwner);
        stadeGuardManager.toggleActiveStatus(collection);
        vm.stopPrank();
    }
}
