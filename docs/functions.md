## Functions

| Function | Auth | Description |
|----------|------|-------------|
| `__constructor(admin, token)` | — | Deploy-time init. Stores the admin and USDC token address, and puts that token on the tip allowlist as its first entry. |
| `create_jar(owner, jar_id, splits)` | `owner`, plus the [`registrar`](overview.md#glossary-registrar)'s co-signature over `(jar_id, owner)` while one is registered | Register a new jar. Fails if the slug is not a canonical `@`-prefixed `[a-z0-9_-]{3,32}` slug, already exists, or splits are invalid. Emits a `jar_crtd` event. See [the registrar gate](admin.md#the-jar-registrar-and-its-trust-model-178). |
| `update_splits(jar_id, splits)` | jar `owner`, plus every current recipient whose share **decreases or is removed** when the jar is locked | Replace a jar's splits. Subject to the same validation as `create_jar`. On a locked jar the owner alone cannot cut a collaborator — see [`lock_splits`](#locking-a-jars-splits). Emits a `splits` event. |
| `change_recipient(jar_id, old, new)` | `old` | Replace `old` with `new` in the jar's splits, keeping the same bps and position (#310). The owner is not needed, and it works on a locked jar (the lock is kept). Rejects a `new` already in the jar (`DuplicateRecipient`), the contract or token address (`InvalidRecipient`), and an `old` that is not a recipient (`NotRecipient`). If a pending [`request_recipient_removal`](#recovering-a-locked-jar-from-an-unreachable-recipient-239) names `old`, it is dropped and an `rm_cancel` event is published (#379). Emits a `splits` event. |
| `lock_splits(jar_id)` | jar `owner` | Lock a jar so `update_splits` needs each reduced/removed recipient's consent. Emits a `lock` event with `JarLockEvent { version, locked: true }` data. |
| `unlock_splits(jar_id)` | jar `owner` **and every current recipient** | Remove the lock. Consent mirrors a reduction: all recipients must sign, or the owner could disarm the lock and then cut shares. A recipient who cannot sign is removed with [`request_recipient_removal`](#recovering-a-locked-jar-from-an-unreachable-recipient-239) instead. Emits a `lock` event with `JarLockEvent { version, locked: false }` data. |
| `request_recipient_removal(jar_id, recipient)` | jar `owner` | Announce that `recipient`, who cannot sign, is to be removed after `RECIPIENT_REMOVAL_DELAY_LEDGERS` (120 960 ledgers, about 7 days) (#239). Rejects a non-recipient (`NotRecipient`) and the only recipient (`SoleRecipient`). One request per jar; a new one replaces it and restarts the delay. Emits `rm_req`. |
| `cancel_recipient_removal(jar_id, caller)` | `caller`: the named recipient or the jar `owner` | Cancel the pending removal (#239). `RemovalNotRequested` if none, `NotAuthorized` for anyone else. Emits `rm_cancel`. |
| `get_pending_recipient_removal(jar_id) -> Option<PendingRemoval>` | — | Read the pending recipient and ready ledger for the recovery flow; returns `None` when no removal is pending. |
| `execute_recipient_removal(jar_id)` | jar `owner` | Remove the announced recipient once the delay has passed (#239). `RemovalNotRequested` if none or the splits changed since; `RemovalNotReady` if early. The share goes to the last remaining recipient, as in `leave_jar`; the lock stays on. Emits `splits`. |
| `is_splits_locked(jar_id) -> bool` | — | Whether the jar's splits are locked. Panics with `JarNotFound` if the slug is free. |
| `set_jar_paused(jar_id, paused)` | jar `owner` | Pause (`true`) or resume (`false`) tipping for one jar (#45). While paused, every tip entry point rejects the jar with `JarPaused`; reads stay available. The flag survives `transfer_jar_ownership`. Emits a `jar_pause` event with `JarPausedEvent { version, paused }` data. See [pausing a jar](#pausing-a-jar-45). |
| `is_jar_paused(jar_id) -> bool` | — | Whether tipping is currently paused for the jar. Panics with `JarNotFound` if the slug is free. |
| `leave_jar(jar_id, recipient)` | `recipient` | Remove `recipient` from the jar's splits. Their share is added to the last remaining entry so the splits still sum to 10 000. Rejected with `SoleRecipient` (only entry) or `NotRecipient` (not in the jar). Emits a `splits` event. |
| `set_min_tip_amount(jar_id, min_amount)` | jar `owner` | Set or clear an optional minimum tip amount for a jar. `min_amount` must be strictly positive (`> 0`) or `None` to clear. Emits a `min_tip` event. |
| `set_max_tip_amount(jar_id, max_amount)` | jar `owner` | Set or clear an optional maximum tip amount for a jar (#323). `max_amount` must be positive and no lower than the jar's minimum (`InvalidMaximumAmount`), or `None` to clear. Tips in the default token and previews above it are rejected with `AboveMaxTipAmount`. Emits a `max_tip` event with `MaxTipEvent { version, amount }` data. |
| `set_jar_tokens_default_only(jar_id, default_only)` | jar `owner` | Make `tip_in_token` accept only the default token for this jar (#313); other tokens fail with `NonDefaultToken`. `false` clears the flag. The flag survives `rename_jar` and `transfer_jar_ownership`. See [restricting a jar to the default token](tokens.md#restricting-a-jar-to-the-default-token). |
| `get_jar_tokens_default_only(jar_id) -> bool` | — | Whether the jar accepts only the default token. `false` when unset. |
| `get_max_tip_amount(jar_id) -> Option<i128>` | — | Read a jar's optional maximum tip amount. Panics with `JarNotFound` if the slug is free. |
| `transfer_jar_ownership(jar_id, new_owner)` | current jar `owner` and `new_owner` | Hand control of a jar to `new_owner`. The exact `(jar_id, new_owner)` pair must be signed by both parties; a transfer to the current owner is rejected. Splits are unchanged. Emits a `jar_xfer` event carrying both owners. |
| `request_jar_recovery(jar_id, new_owner)` | contract admin | Announce that a jar whose owner key is lost is to be reassigned to `new_owner` after `RECOVERY_DELAY_LEDGERS` (120 960 ledgers, about 7 days) (#371). Rejects a new owner that is the current owner, the contract, or an allowed token (`InvalidRecipient`). One request per jar; a new one replaces it and restarts the delay. Emits `recov_req`. |
| `cancel_jar_recovery(jar_id, caller)` | `caller`: the jar's current `owner` or the contract admin | Cancel a pending recovery (#371). `RemovalNotRequested` if none is pending, `NotAuthorized` for anyone else. The owner vetoes an admin recovery by signing. Emits `recov_can`. |
| `get_pending_jar_recovery(jar_id) -> Option<PendingRecovery>` | — | Read the pending recovery (`previous_owner`, `new_owner`, `ready_ledger`); returns `None` when no recovery is pending. |
| `execute_jar_recovery(jar_id)` | contract admin | Reassign the jar to the announced `new_owner` once the delay has passed (#371). `RemovalNotRequested` if none is pending or the jar's owner changed since the request; `RecoveryNotReady` if early. Preserves splits and jar flags, refreshes per-jar entry TTLs, and drops any pending recipient removal with `rm_cancel`. Emits `jar_recov`. |
| `delete_jar(jar_id)` | current jar `owner`, plus **every current recipient** when the jar is locked (#223) | Delete a registered jar and free its slug so it can be recreated. Removes the jar, its stats, and any minimum-tip value for that slug. Emits a `jar_del` event with the jar id as a topic. |
| `rename_jar(jar_id, new_jar_id)` | jar `owner`, plus the [`registrar`](overview.md#glossary-registrar)'s co-signature over `(new_jar_id, owner)` while one is registered (#224) | Move a jar, its stats and its minimum to a new slug. The old slug stops resolving immediately; `new_jar_id` must be free and pass the same length checks as `create_jar`. If a recipient-removal request is pending, it is dropped and a `rm_cancel` event is published for the old slug. Emits a `jar_rnm` event with the old jar id as a topic and `JarRenamedEvent { version, jar_id, new_jar_id }` data. |
| `tip(from, jar_id, amount, message)` | `from` | Move `amount` USDC out of `from` and route it across the jar's recipients. A recipient who cannot receive the token has their share **escrowed in the contract** (see `get_held`/`withdraw_held`) instead of reverting the tip. Emits a `tip` event carrying the per-recipient breakdown. Rejects amounts below the jar's minimum with `BelowMinTipAmount`. |
| `get_held(recipient, token) -> i128` | — | How much the contract is holding ([held](overview.md#glossary-held)) for `recipient` in `token` because a past tip could not deliver their share. `0` when nothing is held. |
| `withdraw_held(recipient, token)` | `recipient` | Pay a recipient their balance held in `token` once they can receive again. Pays only that token's balance. Rejected with `NothingHeld` when nothing is owed in `token`. Emits a `withdraw` event with `HeldWithdrawnEvent { version, amount, token }` data. |
| `withdraw_held_to(recipient, token, to)` | `recipient` | Pay `recipient`'s balance held in `token` to `to` instead (#311), for an account that can no longer receive the token. Rejects `to` equal to the contract or any allowed token (`InvalidRecipient`) and `NothingHeld` when nothing is owed. Emits a `wd_to` event with topics `(wd_to, recipient)` and `HeldWithdrawnToEvent { version, amount, to, token }` data. |
| `create_recurring(supporter, jar_id, amount, period_ledgers, message) -> u128` | `supporter` | Register a recurring-tip schedule. Validates the jar exists and the amount/message pass the same checks `tip` applies; `period_ledgers` must be non-zero. Assigns a fresh id, stores the entry with its first `next_due_ledger`, and emits a `recr_add` event. Returns the id. Rejects a schedule that would move no funds with `NoFundsMoved`. The schedule is bound to the jar's internal uid, not just its slug (see [recurring tips and jar changes](recurring.md#recurring-tips-and-jar-changes)). The schedule moves funds through `collect_recurring`: the supporter must have approved this contract as a token spender for at least `amount` per period. |
| `cancel_recurring(caller, id)` | `caller`: the entry's `supporter` or the jar's `owner` | Remove a recurring-tip record. Either party may cancel (#324); anyone else gets `NotAuthorized`. Emits a `recr_del` event naming who cancelled. |
| `cancel_recurring(id)` | the entry's `supporter` | Remove a recurring-tip record. Emits a `recr_del` event. |
| `update_recurring(id, amount, message)` | the entry's `supporter` | Change a recurring tip's amount and message in place (#316). Keeps the id and `next_due_ledger`. Validated like `create_recurring` (`AmountZero` / `AmountNegative` → `MessageTooLong` / `InvalidMessage` → `JarNotFound` → `BelowMinTipAmount` → split arithmetic); `RecurringNotFound` for an unknown id. Emits a `recr_upd` event. |
| `get_recurring(id) -> Recurring` | — | Read a stored recurring-tip entry. Panics with `RecurringNotFound` for an unknown id. |
| `collect_recurring(id)` | — (any caller, typically a [keeper](overview.md#glossary-keeper)) | Collect **one due period** of a recurring tip (#175). Pays the schedule's `amount` from the supporter's approved allowance with `transfer_from` (this contract is the spender), split by the same arithmetic as `tip`, and publishes the identical `tip` event. `next_due_ledger` advances by exactly `period_ledgers`. Too early — `NotDue`; allowance below `amount` (exhausted or expired) — `InsufficientAllowance`; supporter balance below `amount` — `InsufficientBalance`; all raised before any transfer, with zero state change. See [collecting recurring tips](recurring.md#collecting-a-due-recurring-tip-175). |
| `tip(from, jar_id, amount, message)` | `from` | Transfer `amount` of the **default token** from `from`, split across the jar's recipients. Emits a `tip` event carrying the per-recipient breakdown and the token paid in. Rejects amounts below the jar's minimum with `BelowMinTipAmount`. |
| `tip_in_token(from, jar_id, token, amount, message)` | `from` | Same split, paid in `token`, which must be on the allowlist — otherwise `TokenNotAllowed`, raised before any transfer. The jar minimum applies only when `token` is the default token. Emits the same `tip` event. |
| `allow_token(token)` | contract `admin` | Add `token` to the allowlist. A repeat call for an allowed token does nothing. Otherwise emits a `tk_allow` event in the shared admin shape, carrying the admin and the allowed token. |
| `disallow_token(token)` | contract `admin` | Remove `token` from the allowlist. Refuses the default token with `CannotDisallowDefault`. A call for a token that is not allowed does nothing. Otherwise emits a `tk_dis` event in the shared admin shape, carrying the admin and the token. |
| `set_tip_hook(hook)` | contract `admin` | Register or clear (`None`) the post-tip [hook](overview.md#glossary-hook) contract (#176). Emits a `tip_hook` event carrying the admin who made the change. See [the post-tip hook](hooks.md#the-post-tip-hook-176). |
| `get_tip_hook() -> Option<Address>` | — | The registered hook, or `None` when tips settle without one. |
| `set_registrar(registrar)` | contract `admin` | Register or clear (`None`) the registrar whose co-signature `create_jar` requires (#178). Emits a `reg_set` event carrying the admin. See [the registrar gate](admin.md#the-jar-registrar-and-its-trust-model-178). |
| `get_registrar() -> Option<Address>` | — | The registrar `create_jar` currently requires, or `None` when jar creation is permissionless. |
| `set_fee_bps(fee_bps)` | contract `admin` | Set the protocol fee taken from every tip before the split, in basis points (#79). Defaults to `0`; above `500` (5%) is rejected with `FeeTooHigh`. The fee is paid to the fee recipient (the admin unless `set_fee_recipient` set one). Emits a `fee_set` event. See [the protocol fee](fees.md#the-protocol-fee-79). |
| `get_fee_bps() -> u32` | — | The protocol fee currently taken from every tip, in basis points. `0` until the admin sets one. |
| `set_fee_recipient(recipient)` | contract `admin` | Send protocol fees to `recipient` instead of the admin, or `None` to go back to the admin (#312). Rejects the contract or token address (`InvalidRecipient`). A tip from the fee recipient moves no fee (the self-transfer rule). Emits a `fee_rcpt` event in the shared admin shape. |
| `get_fee_recipient() -> Address` | — | Where protocol fees are paid: the configured recipient, or the admin when none is set. |
| `tip(from, jar_id, amount, message) -> u64` | `from` | Transfer `amount` USDC from `from`, split across the jar's recipients. Emits a `tip` event carrying the per-recipient breakdown and this tip's sequence number, and returns that number. Rejects amounts below the jar's minimum with `BelowMinTipAmount`. |
| `tip_with_ref(from, jar_id, amount, message, reference) -> u64` | `from` | Identical to `tip`, plus an optional 32-byte opaque `reference` echoed in the `tip` event. Same transfers, same validation, same counter — both entry points call one internal implementation. |
| `tip_many(from, tips, token) -> Vec<u64>` | `from` | Tip several jars in one transaction, each with its own amount, message and optional reference. `token` is `None` for the default token, or one allowed token for the whole batch (#322), checked like `tip_in_token` before any transfer (`TokenNotAllowed`); the jar minimum applies only to the default token. `from` authorises once for the whole batch, and every entry settles exactly as a single `tip` would — same validation, same minimum-tip check, same protocol fee, same self-transfer skip — and publishes its own `tip` event. The batch is bounded by `MAX_BATCH_TIPS` (`BatchTooLarge`); an empty batch is `BatchEmpty`. **All-or-nothing**: a failure in any jar reverts the whole call, leaving the earlier jars untouched. Returns one sequence number per entry, in order. See [tipping many jars at once](#tipping-many-jars-at-once-84). |
| `get_tip_count() -> u64` | — | How many tips the contract has taken, i.e. the number the next tip will receive. `0` on a fresh deploy. |
| `get_jar(jar_id) -> Jar` | — | Read a jar's configuration. Panics with `JarNotFound` if the slug is free. |
| `get_jar_owner(jar_id) -> Address` | — | Read just a jar's owner. Panics with `JarNotFound` if the slug is free. |
| `get_split_count(jar_id) -> u32` | — | How many recipients a jar pays. Panics with `JarNotFound` if the slug is free. |
| `preview_split(jar_id, amount) -> Vec<i128>` | — | What each recipient would receive from a tip of `amount`, in split order. Rejects amounts below the jar's minimum with `BelowMinTipAmount` as well as the amounts `tip` rejects; panics with `JarNotFound` if the slug is free. |
| `preview_split_details(jar_id, amount) -> Vec<PreviewSplit>` | — | The same preview paired with each recipient's address, so a client that renders the breakdown needs one call instead of `preview_split` plus `get_jar`. Validates exactly as `preview_split` does. |
| `get_min_accepted_tip(jar_id) -> i128` | — | The smallest positive amount that pays every configured recipient a non-zero share, raised to the jar's minimum when that minimum is larger. Panics with `JarNotFound` if the slug is free. |
| `preview_tip(jar_id, from, amount) -> Vec<i128>` | — | What each recipient would **actually** receive from a `tip` of `amount` sent by `from` (#177), in split order: the sender-aware sibling of `preview_split`. A recipient who is the sender is reported as `0`, exactly as the `tip` event's breakdown records them, because their share is never transferred and stays with them. Computed by the same private helper the tip payout loop uses, so preview and payout cannot drift. Rejects what `tip` rejects. |
| `jar_exists(jar_id) -> bool` | — | Whether the slug is already registered. |
| `is_recipient(jar_id, address) -> bool` | — | Whether `address` appears in the jar's splits. Panics with `JarNotFound` if the slug is free. |
| `get_min_tip_amount(jar_id) -> Option<i128>` | — | Read a jar's optional minimum tip amount. Returns `None` if no minimum is set. Panics with `JarNotFound` if the slug is free. |
| `get_min_accepted_tip(jar_id) -> i128` | — | The smallest tip this jar accepts: the larger of the amount needed to give every recipient a non-zero share and the jar's configured minimum. See [the smallest amount a jar accepts](#the-smallest-amount-a-jar-accepts-86). Panics with `JarNotFound` if the slug is free. |
| `get_token() -> Address` | — | The USDC token address tips settle in. |
| `get_admin() -> Address` | — | The contract admin recorded at deploy time. |
| `transfer_admin(new_admin)` | contract `admin` | Hand admin control to `new_admin`. Rejected with `AdminExists` when it is already the current admin. Emits an `adm_xfer` event with `AdminTransferredEvent { version, admin, new_admin }` data. |
| `pause()` | contract `admin` | Pause tipping: `tip`, `tip_with_ref`, `tip_in_token` and `tip_many` reject with `ContractPaused`; see [what each pause blocks](#what-each-pause-blocks). Emits a `pause` event in the shared admin shape with `paused: true`. |
| `resume()` | contract `admin` | Lift a pause. Emits a `resume` event in the shared admin shape with `paused: false`. |
| `is_paused() -> bool` | — | Whether tipping is currently paused. Reads instance storage. |
| `upgrade(new_wasm_hash)` | contract `admin` | Replace the running contract Wasm while keeping the address and all stored state. Emits an `upgrade` event carrying the previous and new hashes. |
| `migrate()` | contract `admin` | Bring stored state up to this build's schema after an `upgrade` (#325). Runs once per schema version and emits a `migrate` event; a call with nothing to do changes nothing. |
| `get_limits() -> Limits` | — | The bounds this contract enforces: `bps_denom`, `max_recipients`, `max_message_len`, `max_batch_tips`, `max_jar_id_len`, `min_jar_id_len`, `max_fee_bps`, `max_allowed_tokens`, `recipient_remove_delay_ledgers`, `reference_len`. Reads no storage. |
| `version() -> u32` | — | Which interface shape this deployment speaks. Reads no storage. See [detecting the interface version](interface.md#detecting-the-interface-version). |
| `get_jar_stats(jar_id) -> JarStats` | — | A jar's on-chain tip count and total. Zeros for a jar nobody has tipped; `JarNotFound` if the slug is free. |
| `get_jar_info(jar_id) -> JarInfo` | — | Everything a tip page needs in one call (#319, #376): `owner`, `splits`, `locked`, `paused`, `min_tip_amount`, `max_tip_amount`, `default_token_only`, `min_accepted_tip`, `tip_count`, `total` and the current `fee_bps`. The same values as `get_jar`, `get_min_tip_amount`, `get_max_tip_amount`, `get_jar_tokens_default_only`, `get_min_accepted_tip`, `get_jar_stats` and `get_fee_bps`; `JarNotFound` if the slug is free. |
| `get_supporter_stats(jar_id, supporter) -> SupporterStats` | — | One address's tip count and total against one jar. Zeros for an address that has never tipped it; `JarNotFound` if the slug is free. |
| `is_token_allowed(token) -> bool` | — | Whether the admin has put `token` on the tip allowlist. The default token is always allowed. |
| `get_allowed_tokens() -> Vec<Address>` | — | Every allowed token, default first (#321). The list holds at most 10 tokens (`MAX_ALLOWED_TOKENS`); `allow_token` beyond that is rejected with `TooManyAllowedTokens`. |
The **Errors** column lists the `tip_splitter` error codes a call can return,
**in the order the contract checks them** — only the first failure a call hits

### Admin powers and blast radius

Every privileged entry point requires the contract `admin` signature (`transfer_admin` hands that role to a new address):

| Admin function | What it can affect | What it can never do |
| -------------- | ------------------ | -------------------- |
| `pause()` / `resume()` | Halts or resumes `tip`, `tip_with_ref`, `tip_in_token`, `tip_many` and `collect_recurring` (#220) | Cannot move funds out of any jar or alter existing splits |
| `set_fee_bps(fee_bps)` | Sets the protocol fee taken off the top of tips (capped at 5% / `500` bps) | Cannot exceed `500` bps or take funds retroactively |
| `allow_token(token)` / `disallow_token(token)` | Controls which tokens (besides the default USDC token) can be tipped | Cannot disallow the default token or seize held balances |
| `set_tip_hook(hook)` | Registers or clears a post-tip hook contract called after tip transfers | Cannot intercept or revert funds already sent to recipients before the hook runs (hook failure reverts the whole tx) |
| `set_registrar(registrar)` | Registers or clears a co-signer required for new jar creation | Cannot modify, pause, or delete already-registered jars |
| `transfer_admin(new_admin)` | Transfers the `admin` role to `new_admin` | Cannot bypass any per-function bounds by itself |
| `migrate()` | Runs once per schema version after an upgrade to migrate stored state | Cannot run arbitrarily without a preceding `upgrade` |
| `upgrade(new_wasm_hash)` | **Replaces the contract Wasm code** while keeping the address and all stored state | **Overrides every other guarantee above** — new code is not bound by the old contract's caps or invariants |
is reported, so the order tells a client what it will actually see. An error is
written as raised only when every earlier check has passed.

### Admin recovery trust model

Jar recovery is an intentionally exceptional admin power, used when a jar owner
has permanently lost the signing key. It is a two-step, delayed flow modeled on
locked-jar recipient removal (#371):

1. `request_jar_recovery(jar_id, new_owner)` (contract admin only) validates the
   new owner, stores `PendingRecovery { previous_owner, new_owner, ready_ledger }`,
   and emits a versioned `recov_req` event. The delay is
   `RECOVERY_DELAY_LEDGERS` (120 960 ledgers, about 7 days at 5 seconds per
   ledger), the same window as recipient removal. A new request replaces the
   pending one and restarts the delay.
2. During the delay the jar's current owner can veto the recovery by signing
   `cancel_jar_recovery(jar_id, caller)`; the admin can also withdraw the
   request. Either way the pending request is removed and a versioned
   `recov_can` event is emitted.
3. `execute_jar_recovery(jar_id)` (contract admin only) reassigns the jar only
   after the delay. It fails with `RemovalNotRequested` if no request is pending
   or the jar's owner changed since the request (an ownership transfer voids
   the announcement), and with `RecoveryNotReady` if called early. On success it
   preserves the jar's splits and flags, refreshes the per-jar entry lifetimes,
   drops any pending recipient removal with `rm_cancel` (#372), and emits the
   versioned `jar_recov` event with the admin, previous owner, and new owner.

Neither the previous owner nor the new owner signs the recovery itself, so the
admin remains a trusted recovery authority, not merely a deployment operator. A
compromised or mistaken admin can still redirect control of any jar after
waiting out the delay; the owner's protection is the 120 960-ledger window to
notice `recov_req` and cancel (or transfer ownership, which voids the request).
Recovery does not directly transfer the jar's funds or rewrite its splits.
Protect the admin key, verify recovery requests out of band, and monitor
`recov_req`, `recov_can`, and `jar_recov` events. Once recovery completes, the
new owner is the jar's normal owner and can use every owner-authorized function.

| Function | Auth | Errors (in check order) | Description |
|----------|------|-------------------------|-------------|
| `__constructor(admin, token)` | — | — | Deploy-time init. Stores the admin and USDC token address. |
| `create_jar(owner, jar_id, splits)` | `owner` (+ registrar co-auth when set) | `InvalidJarId` → `JarExists` → `SplitsEmpty` → `TooManyRecipients` → `SplitOutOfRange` / `DuplicateRecipient` (per entry) → `SplitSumNot100Pct` → Soroban auth error (missing registrar co-signature, #178) | Register a new jar. Fails if the slug is not a canonical `@`-prefixed `[a-z0-9_-]{3,32}` slug, already exists, or splits are invalid. The registrar's co-signature is demanded only after validation passes, so a malformed request never burns one. Emits a `jar_crtd` event. |
| `update_splits(jar_id, splits)` | jar `owner` | `JarNotFound` → `SplitsEmpty` → `TooManyRecipients` → `SplitOutOfRange` / `DuplicateRecipient` (per entry) → `SplitSumNot100Pct` | Replace a jar's splits. Subject to the same validation as `create_jar`. Emits a `splits` event. |
| `set_min_tip_amount(jar_id, min_amount)` | jar `owner` | `JarNotFound` → `InvalidMinimumAmount` | Set or clear an optional minimum tip amount for a jar. `min_amount` must be strictly positive (`> 0`) or `None` to clear. Emits a `min_tip` event. |
| `transfer_jar_ownership(jar_id, new_owner)` | current jar `owner` and `new_owner` | `JarNotFound` → `InvalidRecipient` (new owner is the contract itself or the token) → `SameOwner` (new owner is the current owner) | Hand control of a jar to `new_owner`. The exact `(jar_id, new_owner)` pair is signed by both owners. Splits are unchanged. Emits a `jar_xfer` event carrying both owners. |
| `request_jar_recovery(jar_id, new_owner)` | contract admin | `JarNotFound` → `InvalidRecipient` (new owner is current owner, contract, or allowed token) | Announce a jar recovery after owner-key loss. One pending request per jar; a new one restarts the delay. Preserves splits and flags; emits `recov_req`. |
| `cancel_jar_recovery(jar_id, caller)` | jar's current `owner` or contract admin (`caller`) | `RemovalNotRequested` (no recovery pending) → `JarNotFound` → `NotAuthorized` | Cancel a pending recovery. Emits `recov_can`. |
| `get_pending_jar_recovery(jar_id) -> Option<PendingRecovery>` | — | `JarNotFound` | Read the pending recovery, if any. |
| `execute_jar_recovery(jar_id)` | contract admin | `JarNotFound` → `RemovalNotRequested` (no request pending or owner changed since the request) → `RecoveryNotReady` (delay not elapsed) | Reassign the jar after the delay. Preserves splits and flags, refreshes per-jar TTLs, drops a pending recipient removal with `rm_cancel`; emits `jar_recov`. |
| `delete_jar(jar_id)` | current jar `owner`, plus every current recipient when the jar is locked | `JarNotFound` | Delete a registered jar and free its slug for reuse. Removes the jar, its stats, and the associated minimum-tip value. Emits a `jar_del` event with the jar id as a topic. |
| `rename_jar(jar_id, new_jar_id)` | jar `owner` (+ registrar co-auth over `(new_jar_id, owner)` when set) | `InvalidJarId` (new id not a canonical `@`-prefixed `[a-z0-9_-]{3,32}` slug) → `JarNotFound` → `JarIdInUse` | Move a jar, its stats and its minimum to `new_jar_id`. The old id stops resolving once the move is complete. A pending recipient-removal request is dropped and emits `rm_cancel` for the old slug. Emits a `jar_rnm` event with the old jar id as a topic and `JarRenamedEvent { version, jar_id, new_jar_id }` data. |
| `tip(from, jar_id, amount, message)` | `from` | `ContractPaused` → `NotInitialized` → `AmountZero` (amount = 0) / `AmountNegative` (amount < 0) → `MessageTooLong` → `JarNotFound` → `JarPaused` → `BelowMinTipAmount` → `AboveMaxTipAmount` → `SplitAmountTooSmall` (a share truncates to zero) / `AmountOverflow` (`amount * bps` overflows `i128`) → `InsufficientBalance` (checked against what the plan moves, fee included) | Transfer `amount` USDC from `from`, split across the jar's recipients. Emits a `tip` event carrying the per-recipient breakdown. Rejects amounts below the jar's minimum with `BelowMinTipAmount` and amounts that cannot pay every recipient with `SplitAmountTooSmall`; see [the smallest amount a jar accepts](#the-smallest-amount-a-jar-accepts-86). A failing token `transfer` reverts the whole call with the **token contract's own error**, not one of this contract's codes (e.g. an insufficient balance). |
| `get_jar(jar_id) -> Jar` | — | `JarNotFound` | Read a jar's configuration. Panics with `JarNotFound` if the slug is free. |
| `get_jar_owner(jar_id) -> Address` | — | `JarNotFound` | Read just a jar's owner. Panics with `JarNotFound` if the slug is free. |
| `get_split_count(jar_id) -> u32` | — | `JarNotFound` | How many recipients a jar pays. Panics with `JarNotFound` if the slug is free. |
| `preview_split(jar_id, amount) -> Vec<i128>` | — | `AmountZero` / `AmountNegative` → `JarNotFound` → `BelowMinTipAmount` → `SplitAmountTooSmall` / `AmountOverflow` | What each recipient would receive from a tip of `amount`, in split order. Rejects amounts below the jar's minimum with `BelowMinTipAmount` as well as the amounts `tip` rejects, in the same order; panics with `JarNotFound` if the slug is free. |
| `preview_tip(jar_id, from, amount) -> Vec<i128>` | — | `AmountZero` (amount = 0) / `AmountNegative` (amount < 0) → `JarNotFound` → `BelowMinTipAmount` → `SplitAmountTooSmall` / `AmountOverflow` | The sender-aware preview (#177): exactly the amounts `tip` will transfer for `from`, helper-shared with the payout. |
| `preview_tip(jar_id, from, amount) -> Vec<i128>` | — | `AmountZero` / `AmountNegative` → `JarNotFound` → `BelowMinTipAmount` → `SplitAmountTooSmall` (a share truncates to zero) / `AmountOverflow` (`amount * bps` overflows) | The sender-aware preview (#177): exactly the amounts `tip` will transfer for `from`, helper-shared with the payout. |
| `tip_many(from, tips, token) -> Vec<u64>` | `from` | Soroban auth error (missing `from` signature) → `ContractPaused` → `BatchEmpty` → `BatchTooLarge` → `NotInitialized` → `TokenNotAllowed`, then per entry the same sequence as `tip`: `AmountZero` / `AmountNegative` → `MessageTooLong` → `JarNotFound` → `BelowMinTipAmount` → `AboveMaxTipAmount` → `SplitAmountTooSmall` / `AmountOverflow` → `InsufficientBalance` → the token contract's own error | Tip several jars in one transaction (#84). The batch-size and pause checks run first, before any jar is looked up; each entry is then settled exactly as `tip` would settle it (including the per-jar `JarPaused` check), and a failure in any entry reverts the whole call. |
| `collect_recurring(id)` | — | `RecurringNotFound` → `ContractPaused` → `NotDue` → `JarNotFound` → `JarPaused` → `NotInitialized` → `InsufficientAllowance` → `InsufficientBalance` | Collect one due period of a recurring schedule through the supporter's token allowance (#175). Publishes the same `tip` event and fires the post-tip hook. |
| `jar_exists(jar_id) -> bool` | — | — | Whether the slug is already registered. Reads one key and returns a plain `bool`; never panics on a free slug. |
| `is_recipient(jar_id, address) -> bool` | — | `JarNotFound` | Whether `address` appears in the jar's splits. Panics with `JarNotFound` if the slug is free. |
| `get_min_tip_amount(jar_id) -> Option<i128>` | — | `JarNotFound` | Read a jar's optional minimum tip amount. Returns `None` if no minimum is set. Panics with `JarNotFound` if the slug is free. |
| `get_min_accepted_tip(jar_id) -> i128` | — | `JarNotFound` | The smallest tip this jar accepts: the larger of the truncation floor and the configured minimum. See [the smallest amount a jar accepts](#the-smallest-amount-a-jar-accepts-86). |
| `get_token() -> Address` | — | `NotInitialized` | The USDC token address tips settle in. Reads instance storage; `NotInitialized` if the deploy-time token is absent. |
| `get_admin() -> Address` | — | `NotInitialized` | The contract admin recorded at deploy time. Reads instance storage; `NotInitialized` if the deploy-time admin is absent. |
| `get_limits() -> Limits` | — | — | The bounds this contract enforces: `bps_denom`, `max_recipients`, `max_message_len`, `max_batch_tips`, `max_jar_id_len`, `min_jar_id_len`, `max_fee_bps`, `max_allowed_tokens`, `recipient_remove_delay_ledgers`, `reference_len`. Reads no storage. |

Two ordering notes that are easy to get wrong:

- **Auth is not a contract error code.** A call that lacks the required
  signature fails with Soroban's authorization error, not a `tip_splitter`
  variant. The owner-only setters (`update_splits`, `set_min_tip_amount`,
  `transfer_jar_ownership`) look the jar up *before* requiring the owner's
  signature, so an unauthenticated caller using a free slug sees `JarNotFound`,
  not an auth failure. `create_jar` requires the declared owner's signature
  first.
- **`tip` validates the message before it looks up the jar**, so an over-long
  message to an unregistered slug reports `MessageTooLong`, not `JarNotFound`,
  and a non-UTF-8 or control-byte message reports `InvalidMessage` at the same
  point. Likewise `validate_splits` checks each entry's `bps` range
  before scanning for that entry's duplicates, so
  `[{to: a, bps: 0}, {to: a, bps: 10_000}]` reports `SplitOutOfRange`.

### Confirming you are a recipient

A collaborator added to someone else's jar has no cheap way to confirm they are
actually in it. The alternative is fetching the whole jar with `get_jar` and
scanning the split vector for your own address, which is awkward from a wallet
or a one-line script.

`is_recipient(jar_id, address)` answers it directly and returns a plain
`bool`. It reads the same single persistent key `get_jar` does, so it is
cheap enough for a lightweight client.

**Membership is not ownership.** The answer tracks the split vector only: a jar
owner who takes no share of a tip gets `false`, and an address listed in the
splits gets `true` whether or not it owns the jar. Use
[`get_jar_owner`](#reading-just-the-owner) to ask who controls a jar.

**A missing jar is an error, not a `false`.** An unregistered slug panics with
`JarNotFound`, exactly as `get_jar` does. Returning `false` would make a typo'd
jar id indistinguishable from a genuine non-membership. Use `jar_exists` when
the question is whether the slug is registered at all.

Membership follows `update_splits`: a collaborator removed by a splits update
immediately reads as `false`, and one added reads as `true`. There is no
historical view — the answer describes the jar's current splits, so it is not a
record of who was paid by past tips. For that, read the per-recipient
breakdown in the [`tip` event](#tip--published-on-every-successful-tip). For
what a *future* tip would pay each of them, use
[`preview_split`](#previewing-a-tip).

### Reading the contract's limits

`BPS_DENOM`, `MAX_RECIPIENTS`, `MAX_MESSAGE_LEN` and `MAX_BATCH_TIPS` are
private constants, so a client that wants to validate input before paying for a
transaction has no way to read them. The result was that every client carried
its own copy — the tip form capped messages at its own number, the splits editor
hardcoded the twenty recipient limit — and changing a bound here silently
desynchronised the stack.
`BPS_DENOM`, `MAX_RECIPIENTS`, `MAX_MESSAGE_LEN` and `MAX_JAR_SLUG_LEN` are
private constants, so a client that wants to validate
input before paying for a transaction has no way to read them. The result was
that every client carried its own copy — the tip form capped messages at its
own number, the splits editor hardcoded the twenty recipient limit, the
onboarding form hardcoded 64 for the jar id — and changing a bound here
silently desynchronised the stack.

`get_limits` returns all ten:

```rust
Limits {
    bps_denom: 10_000,       // BPS_DENOM — the denominator every `bps` is a share of
    max_recipients: 20,      // MAX_RECIPIENTS — most recipients in one jar
    max_message_len: 280,    // MAX_MESSAGE_LEN — longest tip message, in UTF-8 bytes
    max_batch_tips: 8,       // MAX_BATCH_TIPS — most jars one `tip_many` call may tip
    max_jar_id_len: 33,      // MAX_JAR_SLUG_LEN + 1 — longest canonical jar id ("@" + 32)
    min_jar_id_len: 4,       // MIN_JAR_SLUG_LEN + 1 — shortest canonical jar id ("@" + 3)
    max_fee_bps: 500,        // MAX_FEE_BPS — highest fee `set_fee_bps` accepts
    max_allowed_tokens: 10,  // MAX_ALLOWED_TOKENS — most tokens the allowlist may hold
    recipient_remove_delay_ledgers: 120_960, // RECIPIENT_REMOVAL_DELAY_LEDGERS — ledgers before a removal is executable
    reference_len: 32,       // REFERENCE_LEN — size in bytes of a client reference
}
```

All of them are compile-time constants, so the view reads no storage and costs
the same regardless of contract state. A client can fetch it once at startup
and cache it for the session.

`max_jar_id_len` is the input bound: the canonical rule in
[`jar_id` validation](#jar_id-validation) caps an id at a leading `@` plus 32
characters, and a longer value is rejected with `InvalidJarId`. The contract has
no separate, looser storage cap; one earlier existed (64 bytes) but could never
be reached, so it was removed.

**Consumer-facing change:** `max_jar_id_len` is a new field in the map
`get_limits` returns (#98). A decoder typed against the previous three-field
`Limits` must add the field, or ignore map keys it does not know, before
pointing at a deployment that reports it; `version()` stays at 3 because no
existing function, error code or event changed shape.

`max_message_len` is a **byte** count, not a character count — see
[Message](overview.md#concepts) above. A client showing a remaining-characters indicator
must count UTF-8 bytes against this number, not `message.length`.

A test asserts the returned values equal the constants (`get_limits_matches_
contract_constants` in `src/test/views.rs`), so the view and the enforcement cannot drift
apart. The current values are also asserted literally, which means changing a
bound fails the suite until the constants are updated with it. The document
you are reading is checked too: `scripts/check-docs.sh` (`make check-docs`,
and a CI step) builds the contract, reads its public interface out of the
built wasm, and fails when the Functions table above or the Errors table
below no longer matches the contract — a function or error variant missing
from either table, listed there although the contract does not have it, or
documented with a different error number.

### Tipping many jars at once (84)

A tipper who supports several creators pays for it per creator: one transaction,
one wallet approval and one network fee each. For micro-tips, where the point is
speed and the amounts are small, that overhead is a large fraction of the whole
interaction.

`tip_many(from, tips)` settles a whole batch under **one** authorisation. Each
entry in `tips` is a `TipRequest` — the slug, the amount, and the message — and
each is settled exactly as a standalone [`tip`](#tip--published-on-every-successful-tip)
would settle it:

```rust
TipRequest { jar_id: String, amount: i128, message: String }
```

"Exactly" is literal. Every entry goes through the same private `settle_tip` the
single-jar entry points share, so a batched jar gets the same validation, the
same minimum-tip check, the same protocol fee, the same self-transfer skip, the
same held-funds fallback, and **its own `tip` event** carrying its own sequence
number. Each entry's amount and message are its own; the single authorisation is
the only thing the entries share.

So a batched tip is indistinguishable, on chain, from the same tips sent one at
a time — an indexer that already decodes a `tip` event needs no change
whatsoever to follow a batch. `tip_many` returns one sequence number per entry,
in the order the entries were given.

**The batch is all-or-nothing.** Soroban rolls the whole transaction back if any
entry panics, so a batch whose last jar is rejected leaves the earlier jars'
balances and totals untouched, and no sequence number is consumed by the entries
that would have settled. A client that wants partial success tips the jars that
would fail separately, or filters them out first.

The batch is bounded by `MAX_BATCH_TIPS` (see
[reading the contract's limits](#reading-the-contracts-limits)) and that bound is
a typed error, not a network abort: each entry can fan out to `MAX_RECIPIENTS`
transfers, so an unbounded batch would eventually exceed the network's
per-transaction limits and fail with an opaque wasm trap or a rejected
footprint. `MAX_BATCH_TIPS * MAX_RECIPIENTS` keeps the worst case at 160
transfers — 179 written ledger entries, inside the network's 200-entry cap (see
[the worst-case budget](resources.md#worst-case-batch-budget-378)). Exceeding the bound is
`BatchTooLarge`; an empty batch is `BatchEmpty`.

### Preparing and debugging a batch

Before asking the supporter to sign a batch:

1. Read `get_limits().max_batch_tips`; submit between 1 and that number of entries (currently at most 8).
2. Check `is_paused()` and, when a non-default `token` is supplied, check `is_token_allowed(token)`. One token applies to the whole batch.
3. For each entry, check `jar_exists(jar_id)`, `is_jar_paused(jar_id)`, the amount, and the message length against `get_limits().max_message_len` (280 bytes).
4. Call `preview_tip(jar_id, from, amount)` for every entry to catch per-jar minimum, split, and arithmetic failures. Each entry is settled like a standalone tip and incurs its own protocol fee.
5. Simulate the exact complete `tip_many` call with the intended sender, token, amounts, and messages before requesting authorization. Per-entry previews do not validate the combined call's authorization or total available balance.

For a deployment that includes `tip_many`, simulate the **whole** call on
testnet with the source, token, jar IDs, amounts, messages and references
you intend to submit. First check the call itself with `stellar contract invoke --send=no`.
It returns the simulated function result, without submitting a transaction:

```bash
CONTRACT_ID=<current-testnet-tip-splitter-id>
SOURCE=<funded-testnet-identity>
TOKEN=<allowed-testnet-token-contract-id>
TIPS='[{"jar_id":"@alice","amount":"1000000","message":"thanks","reference":null},{"jar_id":"@bob","amount":"1000000","message":"thanks","reference":null}]'

stellar contract invoke --id "$CONTRACT_ID" --network testnet \
  --source "$SOURCE" --send=no -- \
  tip_many --from "$(stellar keys address "$SOURCE")" \
  --tips "$TIPS" --token "$TOKEN"
```

To inspect the resource declaration, build the unsigned envelope and
simulate it. Neither command sends a transaction:

```bash
stellar contract invoke --id "$CONTRACT_ID" --network testnet \
  --source "$SOURCE" --build-only -- \
  tip_many --from "$(stellar keys address "$SOURCE")" \
  --tips "$TIPS" --token "$TOKEN" >batch.xdr
stellar tx simulate --network testnet --source "$SOURCE" batch.xdr >simulated.xdr
stellar xdr decode --type TransactionEnvelope --output json-formatted \
  simulated.xdr >simulated.json
jq '.. | objects | select(has("footprint") and has("instructions"))' \
  simulated.json
```

In the decoded `SorobanResources`, `instructions` is the transaction's
declared CPU budget; `disk_read_bytes` and `write_bytes` are the declared
byte budgets. Count the keys in `footprint.read_only` and
`footprint.read_write` to see how many ledger entries are touched and
written. Inspect the actual JSON names if your CLI version renders XDR
fields differently. A read/write key is also read during execution; compare
the total footprint and written count with the network's caps. The values
include the whole call, its token transfers and authorization. Individual
`preview_tip` costs cannot be added to estimate this footprint.

Fetch the current settings on each network you intend to use:

```bash
stellar network settings --network testnet --output json-formatted
stellar network settings --network mainnet --rpc-url "$MAINNET_RPC_URL" \
  --output json-formatted
```

The [worst-case budget](resources.md#worst-case-batch-budget-378) records the limits
observed at Protocol 30, including 200 written entries, 200,000 disk-read
bytes, 132,096 written bytes and 400,000,000 instructions. Network settings
can change, so use the live values before a mainnet submission. Simulation
does not enforce every submission limit; leave headroom for resource margins
and the signed transaction size. If the complete batch is close to or over
any limit, split it into smaller `tip_many` calls and simulate each
resulting call. Every part must stay below `get_limits().max_batch_tips`.
Each smaller call is atomic on its own; a successful first call stays
settled if a later call fails.

The testnet contract ID shown in this repository's README predates
`tip_many`. Use a current testnet deployment for these commands.

If a batch simulation fails, the contract error does not identify which entry failed. Simulate entries individually, or divide the batch into smaller subsets, using the same sender and token; remove or correct the rejected entry, then simulate the complete batch again. Because execution is all-or-nothing, no entry succeeds until the full batch succeeds.

### Reading just the owner

`get_jar_owner` answers "who controls this jar?" without moving the recipient
list. The alternative — `get_jar(jar_id).owner` — deserializes the whole
`splits` vector to read one address, which for a jar near the 20 recipient cap
is a lot of data to render a "you own this jar" badge or to decide whether the
connected wallet may call `update_splits`.

It reads the same stored jar `get_jar` does, so the two never disagree, and it
tracks `transfer_jar_ownership` immediately. A free slug is a `JarNotFound`
panic rather than a placeholder address — a zero address in a return value
would read to a client as a jar somebody owns.

### Counting recipients

`get_split_count` returns the number of entries in a jar's `splits`. A tip page
rendering a "3 collaborators" badge needs that one integer, and
`get_jar(jar_id).splits.len()` makes it pay for the whole recipient vector —
up to 20 addresses and shares — to compute it. It also gives a client a cheap
way to decide whether fetching the full list is worth it at all.

The count is always between `1` and `20` (`MAX_RECIPIENTS`) for a stored jar,
since validation rejects an empty splits list. An unregistered slug therefore
panics with `JarNotFound` rather than returning `0`, which no real jar can
have.

### Previewing a tip

`preview_split` answers "what does each collaborator actually get?" before the
supporter signs. It returns one `i128` per recipient, in the same order as the
jar's `splits`, computed by the same code path `tip` pays out with — the two
share one internal helper, so the quoted split and the paid split cannot drift.

Clients should call it instead of recomputing the split themselves. Doing the
arithmetic client-side puts the rounding rule in two places, and the copy
inevitably falls behind.

```
splits:  alice 70%, bob 30%
preview_split(jar_id, 101) -> [70, 31]
```

Alice's share truncates from 70.7 to 70 and Bob absorbs the leftover 1 on top
of his 30 — the [dust](overview.md#glossary-dust) goes to the **last** recipient, so a UI that rounds evenly
would show Bob the wrong number.

The shares always sum to exactly `amount` minus the
[protocol fee](fees.md#the-protocol-fee-79) — `amount` itself while no fee is set. That holds for awkward amounts too:
a 3333 / 3333 / 3334 jar previewing `100` returns `[33, 33, 34]`, not `[33, 33,
33]` with a unit lost.

`preview_split` rejects exactly what `tip` rejects, so a preview that returns
at all describes a tip that can go through:

- `amount == 0` — `AmountZero`, checked before the jar lookup and the minimum.
- `amount < 0` — `AmountNegative`, at the same point.
- an `amount` small enough that some recipient's share would truncate to zero
  (`amount * bps < 10_000`) — `SplitAmountTooSmall`. See
  [the smallest amount a jar accepts](#the-smallest-amount-a-jar-accepts-86)
  for the floor this implies.
- an `amount` so large that `amount * bps` overflows `i128` — `AmountOverflow`.
- an unregistered slug — `JarNotFound`, rather than an empty vector, which
  would read as a jar that pays nobody.
- an `amount` below the jar's configured minimum — `BelowMinTipAmount`.

The sign checks come first, exactly as in `tip`, so the same amount gets the
same code from both calls even on a jar with a minimum (#97).

One caveat: `tip` withholds a recipient's share when that recipient is also the
tipper — rather than making them pay themselves — and the share simply stays
with them. `preview_split` does not take a `from` address, so
it reports every recipient's full share and disagrees with the actual payout
for a tipper who is on the jar. Do not redo that arithmetic client-side: call
[`preview_tip`](#previewing-a-tip-for-a-known-sender) instead, which takes the
sender and matches the payout exactly.

### Previewing a tip for a known sender

`preview_tip(jar_id, from, amount)` answers the same question as
`preview_split` but *for a specific tipper* (#177). It returns what `tip` will
actually transfer to each recipient, in split order: a recipient who is the
sender is reported as `0` — the same number the `tip` event's breakdown records
for them — and their share stays with them; every other recipient gets exactly
their `preview_split` entry (#78).

```
splits:  alice 50%, bob 30%, carol 20%
preview_split(jar_id, 1000)          -> [500, 300, 200]
preview_tip(jar_id, alice, 1000)     -> [0, 300, 200]   # alice keeps her 500
preview_tip(jar_id, stranger, 1000)  -> [500, 300, 200]
```

The numbers come from the **same private helper** (`payout_amounts`) that
`tip`'s transfer loop consumes, so the view and the payout are one
implementation and cannot drift apart. Earlier builds rolled the tipper's
withheld share into the last recipient, so a tipper on the jar paid their own
share to someone else; #78 fixed that, and both the view and the payout
changed together. Validation mirrors
`tip` (same errors, same precedence); like `preview_split` it reads no
balance, so it never says whether `from` can pay, and a share that ends up
escrowed as `held` at transfer time (#171) is still reported, because that
amount leaves the tipper either way.

### Setting a minimum tip amount

A creator can opt out of micro-dust tips by setting an optional floor on th…16699 tokens truncated…" --network testnet --source "$SOURCE" \
  -- get_held --recipient G...RECIPIENT --token C...TOKEN
```

To find out which tips caused the balance, filter the `tip` events for
breakdown entries with `held: true` for that address
(`EVENT=tip SLUG=@band ./scripts/events.sh`).

### Fix

Make the account able to receive the token before withdrawing. Otherwise the
withdrawal fails the same way the original transfer did.

- **Missing trustline:** `IDENTITIES=G...RECIPIENT ./scripts/trustline.sh`
  adds it, and `./scripts/trustline.sh --check` reports it. See
  [USDC trustlines](deployment.md#usdc-trustlines).
- **Not authorised by the issuer:** ask the issuer to authorise the account.
  The contract cannot do this.

### Withdraw

The recipient signs `withdraw_held(recipient, token)`, which pays the whole
balance held in that token in one transfer and publishes a `withdraw` event:

```bash
stellar contract invoke --id "$CONTRACT_ID" --network testnet --source recipient \
  -- withdraw_held --recipient G...RECIPIENT --token C...TOKEN
```

`scripts/withdraw-held.sh` does the same in one step. It reads `get_held`,
checks the trustline, withdraws, and reads the balance back. It fails with
`NothingHeld` (18) when nothing is owed. If the recipient's own account can
never receive the token (a lost key, or an account the issuer will not
authorise), the recipient can sign `withdraw_held_to(recipient, token, to)` to send
the balance to another address. That publishes `wd_to` instead.

### If it is never withdrawn

The balance does not expire, and nobody else can claim it. The funds stay in
the contract until the recipient withdraws. The storage entry has a TTL,
though. Each new held share and each `get_held` call with a positive balance
extends it, but if it lapses, the entry is archived. Restore it before
withdrawing; see [Storage model and idle jars](storage.md#storage-model-and-idle-jars-56).
The event log alone cannot recreate a spendable balance.

### A fee that cannot be paid

The protocol fee follows the same rule as a recipient's share (#226). If the
payee (the admin, or the fee recipient) cannot receive the token, the fee is
held under `Held(payee, token)`, the tip still settles, and a `fee_held` event
`(sym, jar_id)` with `FeeHeldEvent { version, payee, token, amount }` is
published after the transfer attempt. The `tip` event's `fee` still reports the
fee that left the tipper. The payee collects it with `withdraw_held(payee,
token)` once they can receive the token. `collect_recurring` behaves the same.

### Held balances are per token

A held share is keyed by the recipient **and** the token it was paid in
(`Held(recipient, token)`, #219). A share held from `tip_in_token` in another
token is therefore withdrawn with `withdraw_held(recipient, token)` and paid in
that same token; it never touches the default token's balance. Withdraw each
token separately. `withdraw_held_to` takes the same `token` as `withdraw_held`.
Disallowing a token never blocks withdrawals of balances already held in it.
