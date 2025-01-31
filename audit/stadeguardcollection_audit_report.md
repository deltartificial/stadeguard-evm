# StadeGuardCollection

**Description:**  
A contract for managing ticket NFTs with expiration dates and active status. Each ticket is associated with an owner ID and can be minted, withdrawn, or canceled by authorized addresses.

**Version:** Solidity 0.8.20  
**Type:** ERC721 NFT Collection Contract  
**Inheritance:** ERC721, OwnableRoles

**Imports:**

- `IStadeGuardCollectionEvents` - Events interface
- `IStadeGuardCollectionErrors` - Errors interface
- `ERC721` from Solady - Base NFT implementation
- `OwnableRoles` from Solady - Access control
- `LibString` from Solady - String utilities

### Test Coverage

| Metric    | Total | Hit | Coverage |
| --------- | ----- | --- | -------- |
| Lines     | 51    | 51  | 100%     |
| Functions | 19    | 19  | 100%     |

### Audit Report

| Section        | ✅ Checks | ❗ Warnings | Total   | % Success  |
| -------------- | --------- | ----------- | ------- | ---------- |
| Variables      | 77        | 6           | 83      | 92.77%     |
| Functions      | 317       | 25          | 342     | 92.69%     |
| Code           | 45        | 5           | 50      | 90.00%     |
| External Calls | 8         | 0           | 8       | 100%       |
| Static Calls   | 4         | 0           | 4       | 100%       |
| Events         | 3         | 3           | 6       | 50.00%     |
| Contract       | 10        | 2           | 12      | 83.33%     |
| Project        | 3         | 1           | 4       | 75.00%     |
| **Total**      | **465**   | **42**      | **507** | **91.78%** |

### Variables

V1 - Can it be `internal`?
V2 - Can it be `constant`?
V3 - Can it be `immutable`?
V4 - Is its visibility set? (SWC-108)
V5 - Is the purpose of the variable and other important information documented using natspec?
V6 - Can it be packed with an adjacent storage variable?
V7 - Can it be packed in a struct with more than 1 other variable?
V8 - Use full 256 bit types unless packing with other variables.
V9 - If it's a public array, is a separate function provided to return the full array?
V10 - Only use private to intentionally prevent child contracts from accessing the variable, prefer internal for flexibility.

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          CONSTANTS                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Variable: `COLLECTION_ID`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already public, needs to be accessible from outside |
| V2 | ✅ Cannot be constant as value set in constructor |
| V3 | ✅ Already immutable as value never changes after construction |
| V4 | ✅ Visibility explicitly set to public |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot be packed as it's immutable |
| V7 | ✅ Cannot be packed as it's immutable |
| V8 | ✅ Uses full 256 bits |
| V9 | ✅ Not an array |
| V10 | ✅ Public visibility needed for external access |

Variable: `ADMIN_ROLE`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already public, needs to be accessible from outside |
| V2 | ✅ Already constant as it's a fixed role value |
| V3 | ✅ Cannot be immutable as it's already constant |
| V4 | ✅ Visibility explicitly set to public |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot be packed as it's constant |
| V7 | ✅ Cannot be packed as it's constant |
| V8 | ✅ Uses full 256 bits |
| V9 | ✅ Not an array |
| V10 | ✅ Public visibility needed for external access |

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                          STORAGE                           */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Variable: `_name`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already private, internal not needed as no inheritance use case |
| V2 | ✅ Cannot be constant as value set in constructor |
| V3 | ✅ Cannot be immutable as it might need to change |
| V4 | ✅ Visibility explicitly set to private |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot pack strings |
| V7 | ✅ Cannot pack strings |
| V8 | ✅ Not applicable for strings |
| V9 | ✅ Not an array |
| V10 | ✅ Private is appropriate as access controlled through getter |

Variable: `_symbol`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already private, internal not needed as no inheritance use case |
| V2 | ✅ Cannot be constant as value set in constructor |
| V3 | ✅ Cannot be immutable as it might need to change |
| V4 | ✅ Visibility explicitly set to private |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot pack strings |
| V7 | ✅ Cannot pack strings |
| V8 | ✅ Not applicable for strings |
| V9 | ✅ Not an array |
| V10 | ✅ Private is appropriate as access controlled through getter |

Variable: `_baseURI`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already private, internal not needed as no inheritance use case |
| V2 | ✅ Cannot be constant as value can be updated |
| V3 | ✅ Cannot be immutable as it needs to be mutable |
| V4 | ✅ Visibility explicitly set to private |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot pack strings |
| V7 | ✅ Cannot pack strings |
| V8 | ✅ Not applicable for strings |
| V9 | ✅ Not an array |
| V10 | ✅ Private is appropriate as access controlled through tokenURI |

Variable: `currentTicketID`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already private, internal not needed as no inheritance use case |
| V2 | ✅ Cannot be constant as value increments |
| V3 | ✅ Cannot be immutable as value changes during operation |
| V4 | ✅ Visibility explicitly set to private |
| V5 | ✅ Purpose documented with natspec |
| V6 | ❗ Could potentially be packed with other uint256 variables |
| V7 | ❗ Could be packed in a struct if other suitable variables exist |
| V8 | ✅ Uses full 256 bits |
| V9 | ✅ Not an array |
| V10 | ✅ Private is appropriate as value managed internally |

Variable: `expirationTime`
| ID | Analysis |
| --- | ---------------------------------------------------------------- |
| V1 | ✅ Cannot be internal as needs to be accessed externally |
| V2 | ✅ Cannot be constant as value can be updated |
| V3 | ✅ Cannot be immutable as it needs to be mutable |
| V4 | ✅ Visibility explicitly set to public |
| V5 | ✅ Purpose documented with natspec |
| V6 | ❗ Could potentially be packed with isActive |
| V7 | ❗ Could be packed in a struct with isActive and other variables |
| V8 | ✅ Uses full 256 bits |
| V9 | ✅ Not an array |
| V10 | ✅ Public visibility needed for external access |

Variable: `isActive`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Cannot be internal as needs to be accessed externally |
| V2 | ✅ Cannot be constant as value can be toggled |
| V3 | ✅ Cannot be immutable as value changes during operation |
| V4 | ✅ Visibility explicitly set to public |
| V5 | ✅ Purpose documented with natspec |
| V6 | ❗ Could potentially be packed with expirationTime |
| V7 | ❗ Could be packed in a struct with expirationTime and other variables |
| V8 | ✅ Not applicable for boolean |
| V9 | ✅ Not an array |
| V10 | ✅ Public visibility needed for external access |

### Functions

F1 - Can it be external?
F2 - Should it be internal?
F3 - Should it be payable?
F4 - Can it be combined with another similar function?
F5 - Validate all parameters are within safe bounds, even if the function can only be called by a trusted users.
F6 - Is the checks before effects pattern followed? (SWC-107)
F7 - Check for front-running possibilities, such as the approve function. (SWC-114)
F8 - Is insufficient gas griefing possible? (SWC-126)
F9 - Are the correct modifiers applied, such as onlyOwner/requiresAuth?
F10 - Are return values always assigned?
F11 - Write down and test invariants about state before a function can run correctly.
F12 - Write down and test invariants about the return or any changes to state after a function has run.
F13 - Take care when naming functions, because people will assume behavior based on the name.
F14 - If a function is intentionally unsafe (to save gas, etc), use an unwieldy name to draw attention to its risk.
F15 - Are all arguments, return values, side effects and other information documented using natspec?
F16 - If the function allows operating on another user in the system, do not assume msg.sender is the user being operated on.
F17 - If the function requires the contract be in an uninitialized state, check an explicit initialized variable. Do not use owner == address(0) or other similar checks as substitutes.
F18 - Only use private to intentionally prevent child contracts from calling the function, prefer internal for flexibility.
F19 - Use virtual if there are legitimate (and safe) instances where a child contract may wish to override the function's behavior.

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      EXTERNAL FUNCTIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Function: `mintTicket(uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ❗ Could potentially be combined with mintTicketWithTicketID but logics are different |
| F5 | ❗ No validation on ownerID, could add require(ownerID > 0) |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ❗ Should verify that currentTicketID hasn't reached uint256.max |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `mintTicketWithTicketID(uint256 id, uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------------ |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ❗ Could be combined with mintTicket but different logic (specific ID vs auto-incremented) |
| F5 | ❗ No validation on ownerID and id, could add checks |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ❗ Should verify that id is within valid range |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `withdrawTicket(uint256 id)`
| ID | Analysis |
| --- | ---------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ❗ Could be combined with cancelTicket as underlying logic is the same |
| F5 | ❗ No validation on id, could verify valid range |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ Ticket existence verification in withdrawTicket |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation presentn |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `cancelTicket(uint256 id)`
| ID | Analysis |
| --- | --------------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ❗ Could be combined with withdrawTicket as underlying logic is the same (only event differs) |
| F5 | ❗ No validation on id, could verify valid range |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ Ticket existence verification in withdrawTicket |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `setTicketOwnerID(uint256 id, uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ✅ Function with unique logic |
| F5 | ❗ No validation on id and ownerID, could add checks |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ❗ Should verify ticket existence before modification |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      INTERNAL FUNCTIONS                    */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Function: `_mintTicket(uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------- |
| F1 | ✅ Not applicable as already internal |
| F2 | ✅ Already internal |
| F3 | ✅ Not applicable as internal function |
| F4 | ❗ Could be combined with mintTicketWithTicketID but logics are different |
| F5 | ❗ No validation on id |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ Not applicable as internal function |
| F8 | ✅ Not applicable as internal function |
| F9 | ✅ Not applicable as internal function |
| F10 | ✅ No return value |
| F11 | ❗ Should verify that currentTicketID hasn't reached uint256.max |
| F12 | ✅ State modifications are consistent |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Internal is appropriate |
| F19 | ✅ Not applicable as internal function |

Function: `_mintTicketWithTicketID(uint256 id, uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------- |
| F1 | ✅ Not applicable as already internal |
| F2 | ✅ Already internal |
| F3 | ✅ Not applicable as internal function |
| F4 | ❗ Could be combined with mintTicket but logics are different |
| F5 | ❗ No validation on ownerID and id |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ Not applicable as internal function |
| F8 | ✅ Not applicable as internal function |
| F9 | ✅ Not applicable as internal function |
| F10 | ✅ No return value |
| F11 | ✅ Ticket existence verification |
| F12 | ✅ State modifications are consistent |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Internal is appropriate |
| F19 | ✅ Not applicable as internal function |

Function: `_withdrawTicket(uint256 id)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------- |
| F1 | ✅ Not applicable as already internal |
| F2 | ✅ Already internal |
| F3 | ✅ Not applicable as internal function |
| F4 | ❗ Could be combined with mintTicketWithTicketID but logics are different |
| F5 | ❗ No validation on id |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ Not applicable as internal function |
| F8 | ✅ Not applicable as internal function |
| F9 | ✅ Not applicable as internal function |
| F10 | ✅ No return value |
| F11 | ✅ Ticket existence verification |
| F12 | ✅ State modifications are consistent |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Internal is appropriate |
| F19 | ✅ Not applicable as internal function |

Function: `_setTicketOwnerID(uint256 id, uint96 ownerID)`
| ID | Analysis |
| --- | ------------------------------------------------------------- |
| F1 | ✅ Not applicable as already internal |
| F2 | ✅ Already internal |
| F3 | ✅ Not applicable as internal function |
| F4 | ❗ Could be combined with mintTicket but logics are different |
| F5 | ❗ No validation on ownerID and id |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ Not applicable as internal function |
| F8 | ✅ Not applicable as internal function |
| F9 | ✅ Not applicable as internal function |
| F10 | ✅ No return value |
| F11 | ✅ Ticket existence verification |
| F12 | ✅ State modifications are consistent |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Internal is appropriate |
| F19 | ✅ Not applicable as internal function |

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                      OWNER FUNCTIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Function: `updateBaseURI(string memory baseURI)`
| ID | Analysis |
| --- | ------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ✅ Function with unique logic |
| F5 | ✅ Validation on baseURI\_ length |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ Verification of baseURI\_ validity |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `updateExpirationTime(uint256 expirationTime)`
| ID | Analysis |
| --- | --------------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ✅ Function with unique logic |
| F5 | ✅ Validation on expirationTime\_ |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ Verification that new expiration is in the future |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function:` toggleActiveStatus()`
| ID | Analysis |
| --- | --------------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ✅ Function with unique logic |
| F5 | ✅ No parameters to validate |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ Verification that collection is not expired |
| F12 | ✅ Event emitted correctly after state modification |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is secure, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender correctly handled via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       VIEW FUNCTIONS                       */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Function: `getTicketOwnerID(uint256 id)`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ✅ Validation through exists(id) check |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ Ticket existence verification |
| F12 | ✅ Returns correct extra data |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `getCollectionInfo()`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ✅ No parameters to validate |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ All return values properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns all collection info correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/
    /*                       ERC721 FUNCTIONS                     */
    /*´:°•.°+.*•´.*:˚.°*.˚•´.°:°•.°•.*•´.*:˚.°*.˚•´.°:°•.°+.*•´.*:*/

Function: `name()`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ❗ Could be external but needs to remain public for ERC721 compliance |
| F2 | ✅ No, must remain public as per ERC721 standard |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic required by ERC721 |
| F5 | ✅ No parameters to validate |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns name correctly |
| F13 | ✅ Standard ERC721 name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Public required by ERC721 |
| F19 | ✅ Already virtual as per ERC721 standard |

Function: `symbol()`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ❗ Could be external but needs to remain public for ERC721 compliance |
| F2 | ✅ No, must remain public as per ERC721 standard |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic required by ERC721 |
| F5 | ✅ No parameters to validate |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns symbol correctly |
| F13 | ✅ Standard ERC721 name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Public required by ERC721 |
| F19 | ✅ Already virtual as per ERC721 standard |

Function: `tokenURI(uint256 id)`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ❗ Could be external but needs to remain public for ERC721 compliance |
| F2 | ✅ No, must remain public as per ERC721 standard |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic required by ERC721 |
| F5 | ✅ Validation through exists(id) check |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ Ticket existence verification |
| F12 | ✅ Returns URI correctly |
| F13 | ✅ Standard ERC721 name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Public required by ERC721 |
| F19 | ✅ Already virtual as per ERC721 standard |

Function: `exists(uint256 id)`
| ID | Analysis |
| --- | ----------------------------------------------------------------------------------------- |
| F1 | ❗ Could be external but needs to remain public for internal usage |
| F2 | ✅ No, must remain public as used internally |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ✅ No validation needed as checking existence |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns existence check correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ Public needed for internal usage |
| F19 | ✅ Already virtual for flexibility |

### Code

C1 - Using SafeMath or 0.8 checked math? (SWC-101)
C2 - Are any storage slots read multiple times?
C3 - Are any unbounded loops/arrays used that can cause DoS? (SWC-128)
C4 - Use block.timestamp only for long intervals. (SWC-116)
C5 - Don't use block.number for elapsed time. (SWC-116)
C7 - Avoid delegatecall wherever possible, especially to external (even if trusted) contracts. (SWC-112)
C8 - Do not update the length of an array while iterating over it.
C9 - Don't use blockhash(), etc for randomness. (SWC-120)
C10 - Are signatures protected against replay with a nonce and block.chainid (SWC-121)
C11 - Ensure all signatures use EIP-712. (SWC-117 SWC-122)
C12 - Output of abi.encodePacked() shouldn't be hashed if using >2 dynamic types. Prefer using abi.encode() in general. (SWC-133)
C13 - Careful with assembly, don't use any arbitrary data. (SWC-127)
C14 - Don't assume a specific ETH balance. (SWC-132)
C15 - Avoid insufficient gas griefing. (SWC-126)
C16 - Private data isn't private. (SWC-136)
C17 - Updating a struct/array in memory won't modify it in storage.
C18 - Never shadow state variables. (SWC-119)
C19 - Do not mutate function parameters.
C20 - Is calculating a value on the fly cheaper than storing it?
C21 - Are all state variables read from the correct contract (master vs. clone)?
C22 - Are comparison operators used correctly (`>`, `<`, `>=`, `<=`), especially to prevent off-by-one errors?
C23 - Are logical operators used correctly (`==`, `!=`, `&&`, `||`, `!`), especially to prevent off-by-one errors?
C24 - Always multiply before dividing, unless the multiplication could overflow.
C25 - Are magic numbers replaced by a constant with an intuitive name?
C26 - If the recipient of ETH had a fallback function that reverted, could it cause DoS? (SWC-113)
C27 - Use SafeERC20 or check return values safely.
C28 - Don't use msg.value in a loop.
C29 - Don't use msg.value if recursive delegatecalls are possible (like if the contract inherits Multicall/Batchable).
C30 - Don't assume msg.sender is always a relevant user.
C31 - Don't use assert() unless for fuzzing or formal verification. (SWC-110)
C32 - Don't use tx.origin for authorization. (SWC-115)
C33 - Don't use address.transfer() or address.send(). Use .call.value(...)("") instead. (SWC-134)
C34 - When using low-level calls, ensure the contract exists before calling.
C35 - When calling a function with many parameters, use the named argument syntax.
C36 - Do not use assembly for create2. Prefer the modern salted contract creation syntax.
C37 - Do not use assembly to access chainid or contract code/size/hash. Prefer the modern Solidity syntax.
C38 - Use the delete keyword when setting a variable to a zero value (0, false, "", etc).
C39 - Comment the "why" as much as possible.
C40 - Comment the "what" if using obscure syntax or writing unconventional code.
C41 - Comment explanations + example inputs/outputs next to complex and fixed point math.
C42 - Comment explanations wherever optimizations are done, along with an estimate of much gas they save.
C43 - Comment explanations wherever certain optimizations are purposely avoided, along with an estimate of much gas they would/wouldn't save if implemented.
C44 - Use unchecked blocks where overflow/underflow is impossible, or where an overflow/underflow is unrealistic on human timescales (counters, etc). Comment explanations wherever unchecked is used, along with an estimate of how much gas it saves (if relevant).
C45 - Do not depend on Solidity's arithmetic operator precedence rules. In addition to the use of parentheses to override default operator precedence, parentheses should also be used to emphasise it.
C46 - Expressions passed to logical/comparison operators (&&/||/>=/==/etc) should not have side-effects.
C47 - Wherever arithmetic operations are performed that could result in precision loss, ensure it benefits the right actors in the system, and document it with comments.
C48 - Document the reason why a reentrancy lock is necessary whenever it's used with an inline or @dev natspec comment.
C49 - When fuzzing functions that only operate on specific numerical ranges use modulo to tighten the fuzzer's inputs (such as x = x % 10000 + 1 to restrict from 1 to 10,000).
C50 - Use ternary expressions to simplify branching logic wherever possible.
C51 - When operating on more than one address, ask yourself what happens if they're the same.

| ID  | Analysis                                                                         |
| --- | -------------------------------------------------------------------------------- |
| C1  | ✅ Using Solidity 0.8.20's checked math                                          |
| C2  | ✅ Storage slots are read efficiently                                            |
| C3  | ✅ No unbounded loops/arrays used                                                |
| C4  | ❗ block.timestamp used for expiration checks, but acceptable for long intervals |
| C5  | ✅ block.number not used for time calculations                                   |
| C7  | ✅ No delegatecall used                                                          |
| C8  | ✅ No array length modifications during iteration                                |
| C9  | ✅ No randomness generation                                                      |
| C10 | ✅ No signatures used                                                            |
| C11 | ✅ No signatures used                                                            |
| C12 | ❗ abi.encodePacked() used in tokenURI but only with 2 parameters                |
| C13 | ✅ No assembly used                                                              |
| C14 | ✅ No ETH balance assumptions                                                    |
| C15 | ✅ No griefing possibilities                                                     |
| C16 | ✅ Private variables appropriately used for internal state                       |
| C17 | ✅ No struct/array memory-storage confusion                                      |
| C18 | ✅ No state variable shadowing                                                   |
| C19 | ✅ Function parameters not mutated                                               |
| C20 | ✅ Storage variables used appropriately                                          |
| C21 | ✅ State variables accessed from correct contract                                |
| C22 | ✅ Comparison operators used correctly                                           |
| C23 | ✅ Logical operators used correctly                                              |
| C24 | ✅ No division operations                                                        |
| C25 | ✅ Constants used for roles (ADMIN_ROLE)                                         |
| C26 | ✅ No ETH transfers                                                              |
| C27 | ✅ No ERC20 operations                                                           |
| C28 | ✅ No msg.value usage                                                            |
| C29 | ✅ No msg.value usage                                                            |
| C30 | ✅ msg.sender handled via modifiers appropriately                                |
| C31 | ✅ No assert() used                                                              |
| C32 | ✅ No tx.origin usage                                                            |
| C33 | ✅ No address.transfer() or address.send() used                                  |
| C34 | ✅ No low-level calls                                                            |
| C35 | ✅ Function parameters clear and well-ordered                                    |
| C36 | ✅ No create2 usage                                                              |
| C37 | ✅ No assembly for chain/contract properties                                     |
| C38 | ❗ Could use delete for resetting ownerID to 0 in withdrawTicket                 |
| C39 | ✅ Code purpose well documented                                                  |
| C40 | ✅ Standard syntax used throughout                                               |
| C41 | ✅ No complex math operations                                                    |
| C42 | ✅ No specific gas optimizations                                                 |
| C43 | ✅ No avoided optimizations                                                      |
| C44 | ❗ Could use unchecked for currentTicketID++                                     |
| C45 | ✅ Arithmetic operations clear and well-parenthesized                            |
| C46 | ✅ Logical operators used without side effects                                   |
| C47 | ✅ No precision loss in operations                                               |
| C48 | ✅ No reentrancy locks needed                                                    |
| C49 | ✅ No fuzzing-specific code needed                                               |
| C50 | ❗ Could use ternary operators in some conditionals                              |
| C51 | ✅ No multi-address operations                                                   |

### External Calls

X1 - Is an external contract call actually needed?
X2 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
X3 - Would it be harmful if the call reentered into the current function?
X4 - Would it be harmful if the call reentered into another function?
X5 - Is the result checked and errors dealt with? (SWC-104)
X6 - What if it uses all the gas provided?
X7 - Could it cause an out-of-gas in the calling contract if it returns a massive amount of data?
X8 - If you are calling a particular function, do not assume that success implies that the function exists (phantom functions).

| ID  | Analysis                                                 |
| --- | -------------------------------------------------------- |
| X1  | ✅ No unnecessary external calls                         |
| X2  | ✅ No external calls that could cause DoS                |
| X3  | ✅ No external calls with reentrancy risk                |
| X4  | ✅ No external calls with cross-function reentrancy risk |
| X5  | ✅ No external calls requiring result checking           |
| X6  | ✅ No external calls with gas concerns                   |
| X7  | ✅ No external calls returning large data                |
| X8  | ✅ No phantom function calls                             |

### Static Calls

S1 - Is an external contract call actually needed?
S2 - Is it actually marked as view in the interface?
S3 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
S4 - If the call entered an infinite loop, could it cause DoS?

| ID  | Analysis                                  |
| --- | ----------------------------------------- |
| S1  | ✅ No unnecessary static calls            |
| S2  | ✅ No view function marking issues        |
| S3  | ✅ No static calls that could cause DoS   |
| S4  | ✅ No infinite loop risks in static calls |

### Events

E1 - Should any fields be indexed?
E2 - Is the creator of the relevant action included as an indexed field?
E3 - Do not index dynamic types like strings or bytes.
E4 - Is when the event emitted and all fields documented using natspec?
E5 - Are all users/ids that are operated on in functions that emit the event stored as indexed fields?
E6 - Avoid function calls and evaluation of expressions within event arguments. Their order of evaluation is unpredictable.

| ID  | Analysis                                                               |
| --- | ---------------------------------------------------------------------- |
| E1  | ❗ TicketMinted event could index id and ownerID fields                |
| E2  | ❗ Events could include msg.sender as indexed field                    |
| E3  | ✅ No dynamic types indexed                                            |
| E4  | ✅ All events well documented with natspec                             |
| E5  | ❗ TicketMinted, TicketWithdrew, TicketCanceled could index ticket IDs |
| E6  | ✅ No function calls in event arguments                                |

### Contract

T1 - Use an SPDX license identifier.
T2 - Are events emitted for every storage mutating function?
T3 - Check for correct inheritance, keep it simple and linear. (SWC-125)
T4 - Use a receive() external payable function if the contract should accept transferred ETH.
T5 - Write down and test invariants about relationships between stored state.
T6 - Is the purpose of the contract and how it interacts with others documented using natspec?
T7 - The contract should be marked abstract if another contract must inherit it to unlock its full functionality.
T8 - Emit an appropriate event for any non-immutable variable set in the constructor that emits an event when mutated elsewhere.
T9 - Avoid over-inheritance as it masks complexity and encourages over-abstraction.
T10 - Always use the named import syntax to explicitly declare which contracts are being imported from another file.
T11 - Group imports by their folder/package. Separate groups with an empty line. Groups of external dependencies should come first, then mock/testing contracts (if relevant), and finally local imports.
T12 - Summarize the purpose and functionality of the contract with a @notice natspec comment. Document how the contract interacts with other contracts inside/outside the project in a @dev natspec comment.

| ID  | Analysis                                                                                |
| --- | --------------------------------------------------------------------------------------- |
| T1  | ✅ SPDX-License-Identifier MIT present                                                  |
| T2  | ✅ Events emitted for all storage-modifying functions                                   |
| T3  | ✅ Simple and linear inheritance (ERC721, OwnableRoles)                                 |
| T4  | ✅ No receive() needed as contract doesn't handle ETH                                   |
| T5  | ❗ Could add invariants about relationship between currentTicketID and existing tickets |
| T6  | ✅ Contract purpose well documented with natspec                                        |
| T7  | ✅ No need to be abstract as fully functional                                           |
| T8  | ❗ Could emit events for non-immutable values initialized in constructor                |
| T9  | ✅ Minimal and necessary inheritance                                                    |
| T10 | ✅ Named imports used correctly                                                         |
| T11 | ✅ Imports well grouped (external then local interfaces)                                |
| T12 | ✅ Complete natspec documentation on contract purpose                                   |

Key concerns:

1. State invariants and validation:

   - Could add invariants about relationship between currentTicketID and existing tickets
   - Could verify ticket ID sequence integrity
   - Could add checks for ticket state transitions

2. Constructor event emissions:

   - Could emit events for non-immutable values initialized in constructor
   - Missing initial state logging
   - No tracking of contract initialization parameters

3. Documentation improvements:
   - Could add more detailed @dev comments about internal state management
   - Could document ticket lifecycle state machine
   - Could add more details about inheritance structure

### Project

P1 - Use the right license (you must use GPL if you depend on GPL code, etc).
P2 - Unit test everything.
P3 - Fuzz test as much as possible.
P4 - Use symbolic execution where possible.

| ID  | Analysis                                                      |
| --- | ------------------------------------------------------------- |
| P1  | ✅ MIT License appropriate as no GPL dependencies             |
| P2  | ✅ Unit tests present                                         |
| P3  | ✅ Fuzzing tests present                                      |
| P4  | ❗ Could use symbolic execution to verify security invariants |

Key concerns:

1. Symbolic execution opportunities:

   - Verify ticket state transition correctness
   - Validate ID sequence integrity
   - Prove access control invariants
   - Check for impossible state combinations
   - Verify ticket ownership rules

2. Additional testing needs:
   - More extensive fuzzing for edge cases in ticket state transitions
   - Property-based testing for invariants
   - Formal verification of critical properties
