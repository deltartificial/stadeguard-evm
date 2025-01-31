# StadeGuardFactory

**Description:**  
A factory contract for deploying and managing StadeGuardCollection contracts. It handles the creation of new ticket collection contracts and maintains a registry of all deployed collections.

**Version:** Solidity 0.8.20  
**Type:** Factory Contract  
**Inheritance:** OwnableRoles

**Imports:**

- `IStadeGuardFactoryErrors` - Factory errors interface
- `IStadeGuardFactoryEvents` - Factory events interface
- `IStadeGuardCollection` - Collection interface
- `StadeGuardCollection` - Collection implementation
- `OwnableRoles` from Solady - Access control

### Test Coverage

| Metric    | Total | Hit | Coverage |
| --------- | ----- | --- | -------- |
| Lines     | 24    | 24  | 100%     |
| Functions | 9     | 9   | 100%     |

### Audit Report

| Section        | ✅ Checks | ❗ Warnings | Total   | % Success  |
| -------------- | --------- | ----------- | ------- | ---------- |
| Variables      | 37        | 3           | 40      | 92.50%     |
| Functions      | 145       | 7           | 152     | 95.39%     |
| Code           | 48        | 3           | 51      | 94.12%     |
| External Calls | 5         | 3           | 8       | 62.50%     |
| Static Calls   | 3         | 1           | 4       | 75.00%     |
| Events         | 3         | 3           | 6       | 50.00%     |
| Contract       | 10        | 2           | 12      | 83.33%     |
| Project        | 3         | 1           | 4       | 75.00%     |
| **Total**      | **254**   | **23**      | **277** | **91.69%** |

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

Variable: `_collectionCount`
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
| V10 | ✅ Private is appropriate as access controlled through getter |

Variable: `_collectionIdToAddress`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Already private, internal not needed as no inheritance use case |
| V2 | ✅ Cannot be constant as mapping is dynamic |
| V3 | ✅ Cannot be immutable as values are added during operation |
| V4 | ✅ Visibility explicitly set to private |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot pack mappings |
| V7 | ✅ Cannot pack mappings |
| V8 | ✅ Uses full 256 bits for key |
| V9 | ✅ Not an array, but has getter function getCollectionAddress |
| V10 | ✅ Private is appropriate as access controlled through getter |

Variable: `stadeGuardManagerAddress`
| ID | Analysis |
| --- | ----------------------------------------------------------------- |
| V1 | ✅ Cannot be internal as needs to be accessed externally |
| V2 | ✅ Cannot be constant as value can be updated |
| V3 | ❗ Could be immutable if updates not needed after deployment |
| V4 | ✅ Visibility explicitly set to public |
| V5 | ✅ Purpose documented with natspec |
| V6 | ✅ Cannot pack address type efficiently |
| V7 | ✅ Cannot pack address type efficiently |
| V8 | ✅ Uses full address size |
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

Function: `deployCollection(string memory name_, string memory symbol_, string memory baseURI_, uint256 expirationTime_)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't receive ETH |
| F4 | ✅ Function with unique logic |
| F5 | ✅ Parameters validated: empty strings and expiration time checks |
| F6 | ✅ Checks-Effects-Interactions pattern respected |
| F7 | ✅ No front-running risk as protected by onlyOwnerOrRoles |
| F8 | ✅ No griefing risk as access is restricted |
| F9 | ✅ onlyOwnerOrRoles correctly applied |
| F10 | ✅ No return value |
| F11 | ❗ Should verify that \_collectionCount hasn't reached uint256.max |
| F12 | ✅ Event emitted correctly after collection deployment |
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

Function: `isCollectionActiveWithAddress(address collectionAddress)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ❗ Could be combined with isCollectionActiveWithID as similar logic |
| F5 | ✅ No validation needed as invalid address returns false |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns active status correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `isCollectionActiveWithID(uint256 collectionID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ❗ Could be combined with isCollectionActiveWithAddress as similar logic |
| F5 | ❗ Could validate that collectionID < \_collectionCount |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns active status correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `getCollectionInfo(uint256 collectionID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ❗ Could validate that collectionID < \_collectionCount |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return values properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns collection info correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `getDeployedCollections()`

| ID  | Analysis                                           |
| --- | -------------------------------------------------- |
| F1  | ✅ Already external                                |
| F2  | ✅ No, must remain external as called from outside |
| F3  | ✅ No payable needed as it's a view function       |
| F4  | ✅ Function with unique logic                      |
| F5  | ✅ No parameters to validate                       |
| F6  | ✅ View function, no state changes                 |
| F7  | ✅ No front-running risk as view function          |
| F8  | ✅ View functions cannot be DOS                    |
| F9  | ✅ No access control needed for view               |
| F10 | ✅ Return value properly assigned                  |
| F11 | ✅ No preconditions needed                         |
| F12 | ✅ Returns all collection addresses correctly      |
| F13 | ✅ Clear and descriptive name                      |
| F14 | ✅ Function is safe, no special naming needed      |
| F15 | ✅ Natspec documentation present                   |
| F16 | ✅ No msg.sender used                              |
| F17 | ✅ No initialization check needed                  |
| F18 | ✅ External is appropriate                         |
| F19 | ✅ Virtual useless here                            |

Function: `getCollectionCount()`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ✅ No parameters to validate |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns collection count correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `getCollectionAddress(uint256 collectionID)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it's a view function |
| F4 | ✅ Function with unique logic |
| F5 | ❗ Could validate that collectionID < \_collectionCount |
| F6 | ✅ View function, no state changes |
| F7 | ✅ No front-running risk as view function |
| F8 | ✅ No griefing risk as view function |
| F9 | ✅ No access control needed for view |
| F10 | ✅ Return value properly assigned |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Returns collection address correctly |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ No msg.sender used |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

Function: `updateStadeGuardManagerAddress(address stadeGuardManagerAddress_)`
| ID | Analysis |
| --- | ------------------------------------------------------------------------------------- |
| F1 | ✅ Already external |
| F2 | ✅ No, must remain external as called from outside |
| F3 | ✅ No payable needed as it doesn't handle ETH |
| F4 | ✅ Function with unique logic |
| F5 | ❗ Could validate that new address is not zero address |
| F6 | ✅ Checks-Effects-Interactions pattern followed |
| F7 | ✅ No front-running risk as onlyOwner |
| F8 | ✅ No griefing risk as access restricted |
| F9 | ✅ onlyOwner modifier correctly applied |
| F10 | ✅ No return value |
| F11 | ✅ No preconditions needed |
| F12 | ✅ Event emitted after state change |
| F13 | ✅ Clear and descriptive name |
| F14 | ✅ Function is safe, no special naming needed |
| F15 | ✅ Natspec documentation present |
| F16 | ✅ msg.sender checked via modifier |
| F17 | ✅ No initialization check needed |
| F18 | ✅ External is appropriate |
| F19 | ✅ Virtual useless here |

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

| ID  | Analysis                                                            |
| --- | ------------------------------------------------------------------- |
| C1  | ✅ Using Solidity 0.8.20's checked math                             |
| C2  | ✅ Storage slots are read efficiently                               |
| C3  | ❗ getDeployedCollections uses unbounded array that could cause DoS |
| C4  | ✅ No block.timestamp usage                                         |
| C5  | ✅ No block.number usage                                            |
| C7  | ✅ No delegatecall used                                             |
| C8  | ✅ No array length modifications during iteration                   |
| C9  | ✅ No randomness generation                                         |
| C10 | ✅ No signatures used                                               |
| C11 | ✅ No signatures used                                               |
| C12 | ✅ No abi.encodePacked usage                                        |
| C13 | ✅ No assembly used                                                 |
| C14 | ✅ No ETH balance assumptions                                       |
| C15 | ✅ No griefing possibilities                                        |
| C16 | ✅ Private variables appropriately used for internal state          |
| C17 | ✅ No struct/array memory-storage confusion                         |
| C18 | ✅ No state variable shadowing                                      |
| C19 | ✅ Function parameters not mutated                                  |
| C20 | ✅ Storage variables used appropriately                             |
| C21 | ✅ State variables accessed from correct contract                   |
| C22 | ✅ Comparison operators used correctly                              |
| C23 | ✅ Logical operators used correctly                                 |
| C24 | ✅ No division operations                                           |
| C25 | ✅ Constants used for roles (ADMIN_ROLE)                            |
| C26 | ✅ No ETH transfers                                                 |
| C27 | ✅ No ERC20 operations                                              |
| C28 | ✅ No msg.value usage                                               |
| C29 | ✅ No msg.value usage                                               |
| C30 | ✅ msg.sender handled via modifiers appropriately                   |
| C31 | ✅ No assert() used                                                 |
| C32 | ✅ No tx.origin usage                                               |
| C33 | ✅ No address.transfer() or address.send() used                     |
| C34 | ✅ No low-level calls                                               |
| C35 | ✅ Function parameters clear and well-ordered                       |
| C36 | ✅ No create2 usage                                                 |
| C37 | ✅ No assembly for chain/contract properties                        |
| C38 | ✅ Delete keyword used appropriately                                |
| C39 | ✅ Code purpose well documented                                     |
| C40 | ✅ Standard syntax used throughout                                  |
| C41 | ✅ No complex math operations                                       |
| C42 | ✅ No specific gas optimizations                                    |
| C43 | ✅ No avoided optimizations                                         |
| C44 | ❗ Could use unchecked for \_collectionCount++                      |
| C45 | ✅ Arithmetic operations clear and well-parenthesized               |
| C46 | ✅ Logical operators used without side effects                      |
| C47 | ✅ No precision loss in operations                                  |
| C48 | ✅ No reentrancy locks needed                                       |
| C49 | ✅ No fuzzing-specific code needed                                  |
| C50 | ❗ Could use ternary operators in some conditionals                 |
| C51 | ✅ No multi-address operations                                      |

### External Calls

X1 - Is an external contract call actually needed?
X2 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
X3 - Would it be harmful if the call reentered into the current function?
X4 - Would it be harmful if the call reentered into another function?
X5 - Is the result checked and errors dealt with? (SWC-104)
X6 - What if it uses all the gas provided?
X7 - Could it cause an out-of-gas in the calling contract if it returns a massive amount of data?
X8 - If you are calling a particular function, do not assume that success implies that the function exists (phantom functions).

| ID  | Analysis                                                         |
| --- | ---------------------------------------------------------------- |
| X1  | ✅ External calls needed to interact with deployed collections   |
| X2  | ❗ Collection calls could revert and cause DoS in view functions |
| X3  | ✅ No reentrancy risk as view functions or one-way calls         |
| X4  | ✅ No cross-function reentrancy risk                             |
| X5  | ❗ Collection call results not checked in view functions         |
| X6  | ✅ Gas limits not an issue for view functions                    |
| X7  | ✅ Return data size is bounded and reasonable                    |
| X8  | ❗ Collection calls assume contract exists and is correct type   |

Key external calls:

1. `StadeGuardCollection(collectionAddress).isActive()`

   - Used in isCollectionActiveWithAddress
   - Could revert if address is not a valid collection

2. `StadeGuardCollection(_collectionIdToAddress[collectionID]).isActive()`

   - Used in isCollectionActiveWithID
   - Could revert if ID maps to invalid collection

3. `collection.getCollectionInfo()`
   - Used in getCollectionInfo
   - Could revert if collection is invalid

Recommendations:

1. Add try/catch blocks around collection calls
2. Validate collection addresses/IDs before calls
3. Add contract existence checks before calls

### Static Calls

S1 - Is an external contract call actually needed?
S2 - Is it actually marked as view in the interface?
S3 - If there is an error, could it cause DoS? Like balanceOf() reverting. (SWC-113)
S4 - If the call entered an infinite loop, could it cause DoS?

| ID  | Analysis                                                    |
| --- | ----------------------------------------------------------- |
| S1  | ✅ Static calls necessary to get collection information     |
| S2  | ✅ All called functions are marked as view in the interface |
| S3  | ❗ Collection calls could revert and cause DoS              |
| S4  | ✅ No infinite loop risk in static calls                    |

Main static calls:

1. `isActive()` - Safe view call
2. `getCollectionInfo()` - View call returning multiple values

### Events

E1 - Should any fields be indexed?
E2 - Is the creator of the relevant action included as an indexed field?
E3 - Do not index dynamic types like strings or bytes.
E4 - Is when the event emitted and all fields documented using natspec?
E5 - Are all users/ids that are operated on in functions that emit the event stored as indexed fields?
E6 - Avoid function calls and evaluation of expressions within event arguments. Their order of evaluation is unpredictable.

| ID  | Analysis                                               |
| --- | ------------------------------------------------------ |
| E1  | ❗ CollectionDeployed should have collectionID indexed |
| E2  | ❗ Events should include indexed msg.sender            |
| E3  | ✅ No indexed dynamic types                            |
| E4  | ✅ All events well documented with natspec             |
| E5  | ❗ CollectionDeployed should have address indexed      |
| E6  | ✅ No function calls in event arguments                |

Emitted events:

1. `CollectionDeployed(collectionID, address)`

   - Emitted after collection deployment
   - Should index collectionID and address

2. `StadeGuardManagerAddressUpdated(address)`
   - Emitted after manager address update
   - Should index the new address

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
| T2  | ✅ Events emitted for deployCollection and updateStadeGuardManagerAddress             |
| T3  | ✅ Simple inheritance from OwnableRoles and interfaces                                |
| T4  | ✅ No receive() needed as contract doesn't handle ETH                                 |
| T5  | ❗ Could add invariants about collectionCount matching deployed collections count     |
| T6  | ✅ Contract purpose and interactions with StadeGuardCollection documented             |
| T7  | ✅ No need to be abstract as fully functional                                         |
| T8  | ❗ Could emit event for stadeGuardManagerAddress set in constructor                   |
| T9  | ✅ Minimal inheritance (OwnableRoles + interfaces)                                    |
| T10 | ✅ Named imports used for all contracts                                               |
| T11 | ✅ Imports well grouped: Solady external then local interfaces/contracts              |
| T12 | ✅ Purpose documented with @notice, though could add @dev for collection interactions |

### Project

P1 - Use the right license (you must use GPL if you depend on GPL code, etc).
P2 - Unit test everything.
P3 - Fuzz test as much as possible.
P4 - Use symbolic execution where possible.

| ID  | Analysis                                                      |
| --- | ------------------------------------------------------------- |
| P1  | ✅ MIT License appropriate as no GPL dependencies             |
| P2  | ✅ Unit tests present with 100% coverage                      |
| P3  | ✅ Fuzzing tests present for critical functions               |
| P4  | ❗ Could use symbolic execution to verify security invariants |
