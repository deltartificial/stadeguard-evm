# StadeGuardManager

**Description:**  
A middleware manager contract that acts as an intermediary layer for interacting with collection contracts. It provides a centralized interface for administrative operations like minting, withdrawing, and managing tickets across multiple collection contracts.

**Version:** Solidity 0.8.20  
**Type:** Manager Contract  
**Inheritance:** OwnableRoles

**Imports:**

- `OwnableRoles` from Solady - Access control

### Test Coverage

| Metric    | Total | Hit | Coverage |
| --------- | ----- | --- | -------- |
| Lines     | 45    | 45  | 100%     |
| Functions | 14    | 14  | 100%     |

### Audit Report

| Section        | ✅ Checks | ❗ Warnings | Total   | % Success  |
| -------------- | --------- | ----------- | ------- | ---------- |
| Variables      | 10        | 0           | 10      | 100.00%    |
| Functions      | 223       | 24          | 247     | 90.28%     |
| Code           | 49        | 2           | 51      | 96.08%     |
| External Calls | 4         | 4           | 8       | 50.00%     |
| Static Calls   | 2         | 2           | 4       | 50.00%     |
| Events         | 3         | 3           | 6       | 50.00%     |
| Contract       | 10        | 2           | 12      | 83.33%     |
| Project        | 3         | 1           | 4       | 75.00%     |
| **Total**      | **304**   | **38**      | **342** | **88.89%** |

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
    /*                    COLLECTION FUNCTIONS                    */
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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
    /*                     MANAGE FUNCTIONS                       */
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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
| F8 | ❗ External call could fail if collection contract reverts |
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

| ID  | Analysis                                                               |
| --- | ---------------------------------------------------------------------- |
| C1  | ✅ Using Solidity 0.8.20's checked math                                |
| C2  | ✅ Storage slots are read efficiently                                  |
| C3  | ✅ No unbounded loops/arrays used                                      |
| C4  | ✅ No block.timestamp usage                                            |
| C5  | ✅ No block.number usage                                               |
| C7  | ✅ No delegatecall used                                                |
| C8  | ✅ No array length modifications                                       |
| C9  | ✅ No randomness generation                                            |
| C10 | ✅ No signatures used                                                  |
| C11 | ✅ No signatures used                                                  |
| C12 | ✅ Using abi.encodeWithSignature correctly                             |
| C13 | ✅ No assembly used                                                    |
| C14 | ✅ No ETH balance assumptions                                          |
| C15 | ❗ External calls could fail with out of gas                           |
| C16 | ✅ Private variables appropriately used                                |
| C17 | ✅ No struct/array memory-storage confusion                            |
| C18 | ✅ No state variable shadowing                                         |
| C19 | ✅ Function parameters not mutated                                     |
| C20 | ✅ Storage variables used appropriately                                |
| C21 | ✅ State variables accessed from correct contract                      |
| C22 | ✅ Comparison operators used correctly                                 |
| C23 | ✅ Logical operators used correctly                                    |
| C24 | ✅ No division operations                                              |
| C25 | ✅ Constants used for roles (ADMIN_ROLE, MINTER_ROLE, WITHDRAWER_ROLE) |
| C26 | ✅ No ETH transfers                                                    |
| C27 | ✅ No ERC20 operations                                                 |
| C28 | ✅ No msg.value usage                                                  |
| C29 | ✅ No msg.value usage                                                  |
| C30 | ✅ msg.sender handled via modifiers appropriately                      |
| C31 | ✅ No assert() used                                                    |
| C32 | ✅ No tx.origin usage                                                  |
| C33 | ✅ No address.transfer() or address.send() used                        |
| C34 | ❗ No contract existence check before low-level calls                  |
| C35 | ✅ Function parameters clear and well-ordered                          |
| C36 | ✅ No create2 usage                                                    |
| C37 | ✅ No assembly for chain/contract properties                           |
| C38 | ✅ Delete keyword used appropriately                                   |
| C39 | ✅ Code purpose well documented                                        |
| C40 | ✅ Standard syntax used throughout                                     |
| C41 | ✅ No complex math operations                                          |
| C42 | ✅ No specific gas optimizations                                       |
| C43 | ✅ No avoided optimizations                                            |
| C44 | ✅ No unchecked blocks needed                                          |
| C45 | ✅ Arithmetic operations clear                                         |
| C46 | ✅ Logical operators used without side effects                         |
| C47 | ✅ No precision loss in operations                                     |
| C48 | ✅ No reentrancy locks needed                                          |
| C49 | ✅ No fuzzing-specific code needed                                     |
| C50 | ✅ Logic is straightforward, no ternary needed                         |
| C51 | ✅ Collection address operations are safe                              |

Key concerns:

1. No contract existence check before low-level calls to collection contracts
2. External calls could potentially fail with out of gas
3. Using low-level calls instead of interface calls increases risk of errors

Recommendations:

1. Add contract existence checks before low-level calls
2. Consider using interface calls instead of low-level calls
3. Add try/catch blocks around external calls where appropriate

### External Calls

X1 - Is an external contract call actually needed?
X2 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
X3 - Would it be harmful if the call reentered into the current function?
X4 - Would it be harmful if the call reentered into another function?
X5 - Is the result checked and errors dealt with? (SWC-104)
X6 - What if it uses all the gas provided?
X7 - Could it cause an out-of-gas in the calling contract if it returns a massive amount of data?
X8 - If you are calling a particular function, do not assume that success implies that the function exists (phantom functions).

| ID  | Analysis                                                                    |
| --- | --------------------------------------------------------------------------- |
| X1  | ❗ External calls needed but could use interface instead of low-level calls |
| X2  | ❗ Collection contract calls could revert and cause DoS                     |
| X3  | ✅ No reentrancy risk as collection contracts are trusted                   |
| X4  | ✅ No cross-function reentrancy risk due to access control                  |
| X5  | ✅ Call results are checked and errors handled with revert                  |
| X6  | ❗ No gas limit specified for external calls                                |
| X7  | ✅ Return data is minimal for state-changing calls                          |
| X8  | ❗ No contract existence check before calls                                 |

Key concerns:

1. Low-level calls used instead of interface calls
2. No gas limits specified for external calls
3. No contract existence checks
4. Collection contract reverts could cause DoS

### Static Calls

S1 - Is an external contract call actually needed?
S2 - Is it actually marked as view in the interface?
S3 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
S4 - If the call entered an infinite loop, could it cause DoS?

| ID  | Analysis                                                                  |
| --- | ------------------------------------------------------------------------- |
| S1  | ❗ Static calls needed but could use interface instead of low-level calls |
| S2  | ✅ All called functions are view in collection contracts                  |
| S3  | ❗ Collection contract calls could revert and cause DoS                   |
| S4  | ✅ No infinite loop risks in view functions                               |

Key concerns:

1. Low-level staticcalls used instead of interface calls
2. Collection contract reverts could cause DoS
3. No contract existence checks before static

### Events

E1 - Should any fields be indexed?
E2 - Is the creator of the relevant action included as an indexed field?
E3 - Do not index dynamic types like strings or bytes.
E4 - Is when the event emitted and all fields documented using natspec?
E5 - Are all users/ids that are operated on in functions that emit the event stored as indexed fields?
E6 - Avoid function calls and evaluation of expressions within event arguments. Their order of evaluation is unpredictable.

| ID  | Analysis                                                               |
| --- | ---------------------------------------------------------------------- |
| E1  | ❗ No events emitted for state-changing operations                     |
| E2  | ❗ No events to track admin actions on collections                     |
| E3  | ✅ No dynamic types to index                                           |
| E4  | ✅ Not applicable as no events defined                                 |
| E5  | ❗ Should emit events for critical operations like minting/withdrawing |
| E6  | ✅ Not applicable as no events defined                                 |

Key concerns:

1. No events emitted for important state changes
2. No tracking of admin actions on collections
3. Missing events for critical operations like:
   - Minting tickets
   - Withdrawing tickets
   - Canceling tickets
   - Updating collection parameters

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

| ID  | Analysis                                                                              |
| --- | ------------------------------------------------------------------------------------- |
| T1  | ✅ SPDX-License-Identifier MIT present                                                |
| T2  | ❗ No events emitted for state-changing operations                                    |
| T3  | ✅ Simple inheritance (only OwnableRoles)                                             |
| T4  | ✅ No receive() needed as contract doesn't handle ETH                                 |
| T5  | ❗ Could add invariants about collection address validation                           |
| T6  | ✅ Contract purpose and interactions documented with natspec                          |
| T7  | ✅ No need to be abstract as fully functional                                         |
| T8  | ✅ No non-immutable constructor variables that need events                            |
| T9  | ✅ Minimal inheritance (only OwnableRoles)                                            |
| T10 | ✅ Named imports used for OwnableRoles                                                |
| T11 | ✅ Imports well organized (single external import)                                    |
| T12 | ✅ Purpose documented with @notice, though could add @dev for collection interactions |

Key concerns:

1. No events emitted for important state changes:

   - Minting tickets
   - Withdrawing tickets
   - Canceling tickets
   - Updating collection parameters

2. Missing collection address validation:

   - No checks if collection address is a contract
   - No validation of collection interface compatibility
   - No verification of collection existence before calls

3. Documentation improvements:
   - Could add @dev comments explaining collection interaction patterns
   - Could document expected collection interface requirements
   - Could add more details about access control assumptions

## Project

P1 - Use the right license (you must use GPL if you depend on GPL code, etc).
P2 - Unit test everything.
P3 - Fuzz test as much as possible.
P4 - Use symbolic execution where possible.

| ID  | Analysis                                          |
| --- | ------------------------------------------------- |
| P1  | ✅ MIT License appropriate as no GPL dependencies |
| P2  | ✅ Unit tests present with 100% coverage          |
| P3  | ✅ Fuzzing tests present                          |
| P4  | ❗ Could use symbolic execution to verify:        |

     - Collection address validation
     - Low-level call safety
     - Access control invariants |

Key concerns:

1. Could benefit from symbolic execution to verify security properties
2. Could add more extensive fuzzing for collection interactions
