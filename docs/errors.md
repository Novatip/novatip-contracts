# Errors

The contract error codes and troubleshooting guidance are listed in [ERROR_TROUBLESHOOTING.md](ERROR_TROUBLESHOOTING.md).

| Code | Error | Meaning |
| --- | --- | --- |
| 1 | `NotInitialized` | Deployment state is missing |
| 2 | `JarExists` | Slug is already registered |
| 3 | `JarNotFound` | Slug is absent |
| 4 | `InvalidSplits` | Legacy validation code |
| 5 | `InvalidAmount` | Legacy amount code |
| 6 | `TooManyRecipients` | More than 20 recipients |
| 7 | `DuplicateRecipient` | Address appears twice |
| 8 | `MessageTooLong` | Message exceeds 280 bytes |
| 9 | `InvalidJarId` | Slug is not canonical |
| 10 | `SplitsEmpty` | No split entries supplied |
| 11 | `SplitOutOfRange` | Basis points are outside 1–10000 |
| 12 | `SplitSumNot100Pct` | Shares do not total 10000 bps |
| 13 | `BelowMinTipAmount` | Tip is below the jar floor |
| 14 | `NotRecipient` | Caller is not in the jar |
| 15 | `SoleRecipient` | Leaving would empty the jar |
| 16 | `RecurringNotFound` | Schedule id is unknown |
| 17 | `InvalidPeriod` | Period is zero or overflows |
| 18 | `NothingHeld` | No escrowed balance exists |
| 19 | `TokenNotAllowed` | Token is not allowlisted |
| 20 | `CannotDisallowDefault` | Default token cannot be removed |
| 21 | `StatsOverflow` | Running counter would overflow |
| 22 | `InsufficientBalance` | Sender lacks token balance |
| 23 | `NotDue` | Recurring tip is early |
| 24 | `InsufficientAllowance` | Allowance is below the scheduled amount |
| 25 | `AmountZero` | Amount is zero |
| 26 | `AmountNegative` | Amount is negative |
| 27 | `SplitAmountTooSmall` | A recipient share truncates to zero |
| 28 | `AmountOverflow` | Arithmetic would overflow |
| 29 | `InvalidMinimumAmount` | Minimum is zero or negative |
| 30 | `NoFundsMoved` | Every recipient is the tipper and no fee is due |
| 31 | `InvalidRecipient` | Recipient is a contract/token address |
| 32 | `AdminExists` | New admin equals current admin |
| 33 | `ContractPaused` | Contract-wide pause is active |
| 34 | `JarIdInUse` | Rename target is occupied |
| 35 | `FeeTooHigh` | Fee exceeds 500 bps |
| 36 | `InvalidMessage` | Message contains invalid/control bytes |
| 37 | `BatchEmpty` | Batch contains no tips |
| 38 | `BatchTooLarge` | Batch exceeds the contract limit |
| 39 | `JarPaused` | Jar owner paused tipping |
| 40 | `TooManyAllowedTokens` | Allowlist is full |
| 41 | `AboveMaxTipAmount` | Tip exceeds the jar ceiling |
| 42 | `InvalidMaximumAmount` | Maximum is invalid or below minimum |
| 43 | `NonDefaultToken` | Jar rejects this token |
| 44 | `NotAuthorized` | Caller lacks the required role |
| 45 | `SameOwner` | Ownership target is current owner |
| 46 | `RemovalNotRequested` | No matching removal request exists |
| 47 | `RemovalNotReady` | Removal delay has not elapsed |
| 48 | `JarChanged` | Slug now points to another jar |
| 49 | `InvalidToken` | Address is not a valid SAC |
| 50 | `RecoveryNotReady` | Jar recovery delay has not elapsed |
