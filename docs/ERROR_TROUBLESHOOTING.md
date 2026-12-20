# Contract error troubleshooting

Use the contract source as the authority for numeric codes. These rows map the
common operator action for every code currently exposed by `tip_splitter`.

| Code | Name | Common cause | Fix |
|---:|---|---|---|
| 1 | NotInitialized | Deployment state is missing | Re-run the deploy flow and verify `get_token`/`get_admin` |
| 2 | JarExists | Slug is already registered | Choose another `SLUG` |
| 3 | JarNotFound | Slug is absent | Run `scripts/jar-info.sh` with the correct `SLUG` |
| 4 | InvalidSplits | Legacy validation code | Use `SPLITS` validation in `scripts/create-jar.sh` |
| 5 | InvalidAmount | Legacy amount code | Use a positive amount in `scripts/tip.sh` |
| 6 | TooManyRecipients | More than 20 recipients | Reduce `SPLITS` to 20 or fewer entries |
| 7 | DuplicateRecipient | Address appears twice | Remove the duplicate split entry |
| 8 | MessageTooLong | Message exceeds 280 bytes | Shorten `MESSAGE` in `scripts/tip.sh` |
| 9 | InvalidJarId | Slug is not canonical | Use `@` plus 3–32 lowercase slug characters |
| 10 | SplitsEmpty | No split entries supplied | Set `RECIPIENT` or `SPLITS` |
| 11 | SplitOutOfRange | Basis points are outside 1–10000 | Correct each `bps` value |
| 12 | SplitSumNot100Pct | Shares do not total 10000 bps | Rebalance the split percentages |
| 13 | BelowMinTipAmount | Tip is below the jar floor | Read the floor and increase `AMOUNT` |
| 14 | NotRecipient | Caller is not in the jar | Use the recipient identity or `change-recipient.sh` |
| 15 | SoleRecipient | Leaving would empty the jar | Add another recipient before leaving |
| 16 | RecurringNotFound | Schedule id is unknown | Run `scripts/recurring.sh show` with a valid id |
| 17 | InvalidPeriod | Period is zero or overflows | Set a positive `PERIOD_LEDGERS` |
| 18 | NothingHeld | No escrowed balance exists | Read `get_held` before `scripts/withdraw-held.sh` |
| 19 | TokenNotAllowed | Token is not allowlisted | Run `scripts/allowlist.sh` as admin |
| 20 | CannotDisallowDefault | Default token cannot be removed | Keep the deployment token allowlisted |
| 21 | StatsOverflow | Running counter would overflow | Stop and investigate the deployment before retrying |
| 22 | InsufficientBalance | Sender lacks token balance | Fund the sender and retry `scripts/tip.sh` |
| 23 | NotDue | Recurring tip is early | Wait until the next due ledger |
| 24 | InsufficientAllowance | Allowance is below the scheduled amount | Re-run the token `approve` command printed by `scripts/recurring.sh` |
| 25 | AmountZero | Amount is zero | Set a positive `AMOUNT` |
| 26 | AmountNegative | Amount is negative | Set a positive `AMOUNT` |
| 27 | SplitAmountTooSmall | A recipient share truncates to zero | Increase `AMOUNT` or rebalance shares |
| 28 | AmountOverflow | Arithmetic would overflow | Reduce `AMOUNT` |
| 29 | InvalidMinimumAmount | Minimum is zero or negative | Set a positive minimum |
| 30 | NoFundsMoved | Every recipient is the tipper and no fee is due | Use a different recipient or enable the intended fee |
| 31 | InvalidRecipient | Recipient is a contract/token address | Use a valid Stellar account address |
| 32 | AdminExists | New admin equals current admin | Supply a different `NEW_ADMIN` |
| 33 | ContractPaused | Contract-wide pause is active | Run `scripts/pause-contract.sh` with `ACTION=resume` |
| 34 | JarIdInUse | Rename target is occupied | Choose an unused target slug |
| 35 | FeeTooHigh | Fee exceeds 500 bps | Set `FEE_BPS` to 500 or less |
| 36 | InvalidMessage | Message contains invalid/control bytes | Use valid UTF-8 text without control characters |
| 37 | BatchEmpty | Batch contains no tips | Supply at least one batch entry |
| 38 | BatchTooLarge | Batch exceeds the contract limit | Split the batch into smaller calls |
| 39 | JarPaused | Jar owner paused tipping | Ask the owner to resume the jar |
| 40 | TooManyAllowedTokens | Allowlist is full | Disallow an unused non-default token first |
| 41 | AboveMaxTipAmount | Tip exceeds the jar ceiling | Reduce `AMOUNT` |
| 42 | InvalidMaximumAmount | Maximum is invalid or below minimum | Set a positive maximum above the minimum |
| 43 | NonDefaultToken | Jar rejects this token | Use the default token or update the jar policy |
| 44 | NotAuthorized | Caller lacks the required role | Use the supporter, recipient, owner, or admin identity |
| 45 | SameOwner | Ownership target is current owner | Supply a different `NEW_OWNER` |
| 46 | RemovalNotRequested | No matching removal request exists | Run the removal request flow first |
| 47 | RemovalNotReady | Removal delay has not elapsed | Wait until `ready_ledger` |
| 48 | JarChanged | Slug now points to another jar | Recreate the schedule for the current jar |
| 49 | InvalidToken | Address is not a valid SAC | Supply a Stellar Asset Contract address |
| 50 | RecoveryNotReady | Jar recovery delay has not elapsed | Wait until the pending recovery's `ready_ledger`, or cancel it with `cancel_jar_recovery` |
