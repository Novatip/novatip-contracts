## Detecting the interface version

```rust
version() -> u32   // reads no storage
```

The shape of `tip`'s event has changed twice and `jar_xfer`'s data once, always
under the same function names, and `decodeTipEvent` in the SDK kept reading
three elements after the contract published four. A client given only a
contract id had no way to find out which build it was talking to before
decoding, so a mismatch surfaced as a parse failure — or as silently ignored
new data.

`version()` lets it ask first. It returns a compile-time constant, so it costs
no storage read and works against a contract with no jars and no callers.

**When the number moves.** Bump `INTERFACE_VERSION` by one when a function is
added or removed, an error code is added or renumbered, or an event's shape
changes. Do not bump it for an internal refactor, a new storage key, or a doc
edit — none of those are visible to a consumer, and a version that changes when
nothing observable did is a version consumers stop trusting.

This build ships `version() == 18`. Every bump since `version()` was added:
This build ships `version() == 17`. Every bump since `version()` was added:

| Version | What it added or changed | Changelog |
|---------|--------------------------|--------|
| [1](../CHANGELOG.md#interface-v1) | First numbered interface. Covers the escrow (`held`) breakdown in the `tip` event and `get_held` / `withdraw_held`, the token allowlist (`allow_token`, `disallow_token`, `is_token_allowed`, `tip_in_token`), the totals views (`get_jar_stats`, `get_supporter_stats`), the sequence-numbered `tip` event with `get_tip_count`, and `version()` itself. | #167, #168, #169, #170, #171 |
| 2 | Adds `collect_recurring`, `preview_tip`, `set_tip_hook` / `get_tip_hook`, `set_registrar` / `get_registrar`, and the `tip_hook` and `reg_set` events. Makes the `tip` event data one canonical struct for every settle path. Renumbers the colliding error codes 14/15/16 to 19–22. | #175, #176, #177, #178 |
| 3 | Adds the protocol fee: `set_fee_bps` / `get_fee_bps`, the `fee_set` event, the `FeeTooHigh` error (35) and the `fee` field in the `tip` event. A tipper who is also a recipient now keeps their own share, which `preview_tip` reports. | #78, #79 |
| 4 | Adds `tip_many`, the `TipRequest` type and the `BatchEmpty` (37) / `BatchTooLarge` (38) errors. No existing function, error or event changed. | #84 |
| 5 | Adds `set_jar_paused` / `is_jar_paused`, `delete_jar` and the `JarPaused` error (39). | #45 |
| 6 | The `splits` event from `leave_jar` uses the same `SplitsUpdatedEvent` as `update_splits` instead of a bare count. | follow-up to #172 |
| 7 | Every admin event gets one shape: a name-only topic and a versioned data struct starting with `version` and `admin`. `lock`, `jar_pause`, `withdraw`, `adm_xfer` and `jar_rnm` publish named, versioned structs. The jar id is added to the `jar_del` and `jar_rnm` topics. The `upgrade` event gains `previous_hash`. | #330, #331, #332, #333, #334 |
| 8 | Adds `update_recurring` and the `recr_upd` event, `get_jar_info`, `get_allowed_tokens` with the `TooManyAllowedTokens` error (40), `set_max_tip_amount` / `get_max_tip_amount` with the `max_tip` event and errors 41 and 42, and `migrate` with the `migrate` event. `recr_add` publishes `RecurringAddedEvent` with the jar in its topics. `cancel_recurring` takes the caller, which may be the jar owner, and `recr_del` reports who cancelled. `tip_many` takes a batch `token` and `TipRequest` gains `reference`. `get_limits` reports `min_jar_id_len` and `max_fee_bps`. | #316, #317, #318, #319, #320, #321, #322, #323, #324, #325 |
| 9 | Adds admin-only `admin_recover_jar` and the `jar_recov` event. | #52 |
| 10 | Adds `change_recipient` (publishes `splits`), `withdraw_held_to` with the `wd_to` event, and `set_fee_recipient` / `get_fee_recipient` with the `fee_rcpt` event. No new error codes. | #310, #311, #312 |
| 11 | Adds `request_recipient_removal`, `cancel_recipient_removal` and `execute_recipient_removal` with the `rm_req` / `rm_cancel` events, and appends error codes 45–47. `NotAuthorized` moves from the colliding 40 to 44. | #239, #241 |
| 12 | Held balances are keyed by token: `get_held(recipient, token)` and `withdraw_held(recipient, token)` take the token, and the `withdraw` event is version 2 with a `token` field. Held balances written under the old single-token key are not migrated. No new error codes. | #219 |
| 13 | Recurring schedules are bound to the jar they were created for, with the new `JarChanged` error (48). No function signature changed. | #222 |
| 14 | A protocol fee the payee cannot receive is escrowed for them (`Held(payee, token)`, collected with `withdraw_held`) instead of failing the tip, and the new `fee_held` event records it. No new error codes. | #226 |
| 15 | `allow_token` and the constructor reject an address that is not a Stellar Asset Contract with the new `InvalidToken` error (49). It was merged with the number 44, which collided with `NotAuthorized`; it is appended as 49 instead. No function signature changed. | #363 |
| 16 | `withdraw_held_to` takes a `token`, and its `wd_to` event (`HeldWithdrawnToEvent`) carries the token the balance was held in, so held balances in a disallowed token stay withdrawable. No new error codes. | #382 |
| 17 | `get_jar_info` reports the jar's maximum tip (`max_tip_amount`) and whether it accepts only the default token (`default_token_only`), alongside the existing fields, so a tip page renders from one call. No function signature changed. | #376 |
| 18 | `get_limits` reports the allowlist size (`max_allowed_tokens`), the recipient-removal delay (`recipient_remove_delay_ledgers`) and the client reference size (`reference_len`), alongside the existing bounds, so clients stop hardcoding them. The `Limits` map gains three keys; no function signature changed. | #377 |
| 17 | Replaces `admin_recover_jar` with the delayed, cancellable two-step flow: `request_jar_recovery`, `cancel_jar_recovery`, `get_pending_jar_recovery` and `execute_jar_recovery`, the `recov_req` / `recov_can` events, and the appended `RecoveryNotReady` error (50). `RemovalNotRequested` (46) is also raised by the recovery flow. | #371 |

`CHANGELOG.md` has the full entry for each change.

The version rows above are also the changelog index: use the issue links in a
row to jump to the corresponding entry in `CHANGELOG.md`.

| Version | Changelog entry |
|---------|-----------------|
| 1 | [Interface v1](../CHANGELOG.md#interface-v1) |
| 2 | [Interface v2](../CHANGELOG.md#interface-v2) |
| 3 | [Interface v3](../CHANGELOG.md#interface-v3) |
| 4 | [Interface v4](../CHANGELOG.md#interface-v4) |
| 5 | [Interface v5](../CHANGELOG.md#interface-v5) |
| 6 | [Interface v6](../CHANGELOG.md#interface-v6) |
| 7 | [Interface v7](../CHANGELOG.md#interface-v7) |
| 8 | [Interface v8](../CHANGELOG.md#interface-v8) |
| 9 | [Interface v9](../CHANGELOG.md#interface-v9) |
| 10 | [Interface v10](../CHANGELOG.md#interface-v10) |
| 11 | [Interface v11](../CHANGELOG.md#interface-v11) |
| 12 | [Interface v12](../CHANGELOG.md#interface-v12) |
| 13 | [Interface v13](../CHANGELOG.md#interface-v13) |
| 14 | [Interface v14](../CHANGELOG.md#interface-v14) |
| 15 | [Interface v15](../CHANGELOG.md#interface-v15) |
| 17 | [Interface v17](../CHANGELOG.md#interface-v17) |
