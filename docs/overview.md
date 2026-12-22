# `tip_splitter` — contract interface

Receives a single USDC tip and splits it across one or more recipients by
basis-point shares, in one transaction. A recipient who cannot receive the token
no longer blocks the others: their share is escrowed by the contract for later
withdrawal.

## Glossary

- <a id="glossary-jar"></a>**jar** — a creator's tip target, registered under a unique slug with an `owner` and a list of recipient splits.
- <a id="glossary-slug"></a>**slug** — a jar's canonical public identifier (`jar_id`), formatted as `@` followed by 3–32 lowercase ASCII letters, digits, `_`, or `-`.
- <a id="glossary-split"></a>**split** — a `(to, bps)` entry mapping a recipient `Address` to its percentage share of each tip.
- <a id="glossary-bps"></a>**bps** — basis points (`1/100` of a percent, so `10_000 bps = 100%`).
- <a id="glossary-share"></a>**share** — the portion of a net tip allocated to one recipient according to their `bps`.
- <a id="glossary-held"></a>**held** — funds owed to a recipient that could not be transferred during a tip and are stored by the contract for later withdrawal.
- <a id="glossary-escrow"></a>**escrow** — the contract's internal holding mechanism (`DataKey::Held`) that retains undeliverable recipient shares until `withdraw_held` succeeds.
- <a id="glossary-keeper"></a>**keeper** — any off-chain caller or automation service that triggers permissionless `collect_recurring` executions when a schedule is due.
- <a id="glossary-registrar"></a>**registrar** — an optional address configured by the admin whose co-signature is required to register new jars via `create_jar`.
- <a id="glossary-hook"></a>**hook** — an optional post-tip contract (`set_tip_hook`) invoked after a tip settles, without blocking or reverting the tip.
- <a id="glossary-net"></a>**net** — the tip amount remaining after subtracting the protocol fee, distributed across recipients.
- <a id="glossary-gross"></a>**gross** — the total tip amount paid by the supporter before deducting the protocol fee.
- <a id="glossary-dust"></a>**dust** — the integer-division remainder left over from splitting `net` by `bps`, always assigned to the last recipient.
- <a id="glossary-sequence-number"></a>**sequence number** — a monotonically increasing contract-wide `u64` assigned to each successful tip and emitted in the `tip` event.
## Concepts

- **Jar** — a creator's tip target ([jar](#glossary-jar)), identified by a public [slug](#glossary-slug) (e.g. `@alice`).
  Holds an `owner` and a list of `Split`s ([split](#glossary-split)). A slug (`jar_id`) is canonical: a
  leading `@` followed by 3–32 lower-case ASCII letters, digits, `_` or `-`
  — exactly the backend's `SLUG_REGEX`. Anything else (upper case, whitespace,
  control bytes, a missing `@`, or a length outside that range) is rejected with
  `InvalidJarId`, so lookalikes cannot exist next to a real creator's slug.
  A slug doubles as a storage key, an event topic, and a public URL slug,
  which is why the canonical length range is the only length bound.
- **Split** — a recipient `Address` and its [share](#glossary-share) in basis points ([`bps`](#glossary-bps)).
  Every split must have `bps >= 1`, all splits in a jar must sum to exactly
  `10_000` (= 100%), and no address may appear more than once.
- **USDC token** — the Stellar Asset Contract id is fixed at deploy time; every
  tip settles in that asset.
- **Message** — the free-text note a supporter attaches to a tip. Capped at
  `280` bytes (`MAX_MESSAGE_LEN`), must be valid UTF-8, and may not contain
  control characters other than newline; echoed into the `tip` event.
- **Sequence number** — a contract-wide `u64` ([sequence number](#glossary-sequence-number)), incremented once per successful
  tip, returned by `tip` and published in the `tip` event. Gives each tip an
  identifier of its own where the transaction hash does not.
- **Reference** — an optional 32-byte opaque id a tipper attaches with
  `tip_with_ref`, echoed in the `tip` event so the calling integration can
  match the on-chain event back to whatever it created off-chain. Never stored
  and never checked by the contract.
## Storage keys and lifetimes

`DataKey` is the complete set of contract storage keys. Persistent entries have
their own TTL, chosen by a named lifetime policy (`Lifetime::Jar`, `Lifetime::Escrow`, `Lifetime::Schedule`): jar-related paths extend an entry to `JAR_TTL_LEDGERS` (1,000,000
ledgers) when it falls below `JAR_TTL_THRESHOLD` (500,000). Instance entries
share one contract-instance TTL; `create_jar` and a successful tip extend the
instance to the same target. An archived entry must be restored before it can
be read or written again. Instance entries archive together, while persistent
entries archive independently.

| `DataKey` variant | Storage | Writers | Readers | TTL extension | After archival |
|------------------|---------|---------|---------|---------------|-----------------|
| `Admin` | Instance | `__constructor`, `transfer_admin` | `get_admin`, `require_admin` and every admin-only function | With the shared instance TTL | Restore the contract instance before admin-gated calls can read it. |
| `Token` | Instance | `__constructor` | `get_token`, default-token tip and recurring paths | With the shared instance TTL | Restore the contract instance; there is no token setter. |
| `Jar(jar_id)` | Persistent | `create_jar`, `store_jar` used by owner, split, pause, lock and recovery changes | `load_jar`, jar reads, tips and recurring operations | `store_jar` and `load_jar` extend the jar | Restore to make the jar available again; event history remains available for reconstruction. |
| `MinTip(jar_id)` | Persistent | `set_min_tip_amount`, clear, and `rename_jar` | Tip validation, previews and minimum-tip reads | Set/clear, minimum reads, and `load_jar` renew it alongside the jar | Restore it to recover the configured floor; a never-set floor is `None`. |
| `Held(recipient, token)` | Persistent | `pay_out` when a recipient cannot receive a share | `get_held`, `withdraw_held` | A new held credit and positive `get_held` reads extend it | Restore to withdraw the balance; the event log alone cannot recreate a spendable held balance. |
| `Recurring(id)` | Persistent | `create_recurring`, `update_recurring`, `collect_recurring` | `get_recurring`, `cancel_recurring`, `update_recurring`, `collect_recurring` | Creation, update, read and collection extend it | Restore the schedule; otherwise collection reports `RecurringNotFound`. |
| `JarUid(slug)`, `RecurringJar(id)` | Persistent | `create_jar`, `rename_jar` (moves the uid), `create_recurring` | `collect_recurring` | Extended with the jar and the schedule | Absent for jars created before #222 until a schedule is registered against them; a schedule with no `RecurringJar` entry is not checked. |
| `RecurringCount` | Persistent | `create_recurring` | `create_recurring` | Extended when a schedule is created | Restore the counter to preserve the next id; an absent counter is read as zero. |
| `Stats(jar_id)` | Persistent | Successful tips through `bump_totals`; `rename_jar` moves an existing entry | `get_jar_stats`, combined jar info | A successful tip and a positive stats read extend it | Restore to recover totals; if no stats entry has ever been written, the getter returns zero totals. |
| `JarUid(jar_id)`, `SupporterOf(jar_uid, supporter)` | Persistent | `create_jar` assigns the uid, `rename_jar` moves it, `delete_jar` removes it; tips write `SupporterOf` through `bump_totals` | `get_supporter_stats` | Extended with the jar and on tips | A jar created before #225 has no uid and keeps its `Supporter(jar_id, supporter)` entries. |
| `Supporter(jar_id, supporter)` | Persistent | Successful tips through `bump_totals` (jars without a uid only) | `get_supporter_stats` | A successful tip and a positive stats read extend it | Restore to recover totals; a never-written entry reads as zero totals. |
| `AllowedToken(token)` | Instance | `__constructor`, `allow_token`, `disallow_token` | `is_token_allowed`, `tip_in_token` | With the shared instance TTL | Restoring the contract instance restores the allowlist; the default token is initially allowed. |
| `TipCount` | Instance | Successful tip settlement | Sequence assignment and `get_tip_count` | With the shared instance TTL | Restore the instance to preserve the sequence counter. |
| `TipHook` | Instance | `set_tip_hook` | `get_tip_hook` and successful tip settlement | With the shared instance TTL | Restore the instance; an absent hook means no hook is configured. |
| `Registrar` | Instance | `set_registrar` | `get_registrar` and `create_jar` | With the shared instance TTL | Restore the instance; an absent registrar means no co-signature is required. |
| `Paused` | Instance | `pause`, removed by `resume` | `is_paused` and tip entry points | With the shared instance TTL | Restore the instance; absent pause state means the contract is not paused. |
| `FeeBps` | Instance | `set_fee_bps` | `get_fee_bps` and tip settlement | With the shared instance TTL | Restore the instance; absent fee state defaults to zero. |
| `WasmHash` | Instance | Successful `upgrade` | The next `upgrade` event | With the shared instance TTL | Restore the instance; absent history is reported as `previous_hash: None`. |
| `MaxTip(jar_id)` | Persistent | `set_max_tip_amount`, clear, and `rename_jar` | Tip validation, previews and maximum-tip reads | Set/read and tip paths extend the entry | Restore to recover the cap; a never-set maximum is `None`. |
| `PendingRemoval(jar_id)` | Persistent | `request_recipient_removal`; cleared by `cancel_recipient_removal`, `execute_recipient_removal`, `delete_jar`, `rename_jar` and `change_recipient` (when it replaces the named recipient) | `cancel_recipient_removal`, `execute_recipient_removal` | Extended when the request is written | Restore to recover the request; losing it only means the owner must announce it again. `rename_jar` drops it and emits `rm_cancel` for the old slug; `change_recipient` drops it the same way when it replaces the address the request names (#379). |
| `PendingRemoval(jar_id)` | Persistent | `request_recipient_removal`; cleared by `cancel_recipient_removal`, `execute_recipient_removal`, `delete_jar` and `rename_jar` | `cancel_recipient_removal`, `execute_recipient_removal` | Extended when the request is written | Restore to recover the request; losing it only means the owner must announce it again. `rename_jar` drops it and emits `rm_cancel` for the old slug. |
| `PendingRecovery(jar_id)` | Persistent | `request_jar_recovery`; cleared by `cancel_jar_recovery`, `execute_jar_recovery` and `delete_jar`; moved by `rename_jar` | `cancel_jar_recovery`, `execute_jar_recovery`, `get_pending_jar_recovery` | Extended when written and alongside the jar on execution | Restore to recover the request; losing it only means the admin must announce it again. |
| `AllowedTokens` | Instance | `__constructor`, `allow_token`, `disallow_token` | `get_allowed_tokens` | With the shared instance TTL | Restore the instance; older deployments without the list fall back to the default token. |
| `SchemaVersion` | Instance | `migrate` | `migrate` | With the shared instance TTL | Restore the instance; an absent version is treated as zero so migration can run. |

Deleting a jar explicitly removes its `Jar`, `Stats`, `MinTip` and `MaxTip`
entries. `Supporter`, `Held`, recurring schedules, and contract-wide counters
have independent keys and are not removed by `delete_jar`.

The last storage additions are summarized here for readers comparing an older
deployment with this schema:

| Key | Class | Purpose and lifetime |
| --- | --- | --- |
| JarCount | Instance | Monotonic jar UID counter; restored with the shared instance TTL. |
| DefaultTokenOnly(jar_id) | Persistent | Per-jar token policy; moved during rename and renewed on policy/read paths. |
| FeeRecipient | Instance | Optional protocol-fee destination; absence means the admin. |
| AllowedTokens | Instance | Ordered bounded allowlist; older deployments fall back to the default token when the list is absent. |
| SchemaVersion | Instance | Migration marker; absence is version zero. |
## Limits

Quick reference for bounds enforced by the contract:

| Limit | Value | Constant | Error when exceeded |
|---|---|---|---|
| Basis point denominator | `10_000` | `BPS_DENOM` | `SplitOutOfRange` (11), `SplitSumNot100Pct` (12) |
| Maximum recipient count | `20` | `MAX_RECIPIENTS` | `TooManyRecipients` (6) |
| Maximum message length | `280` bytes | `MAX_MESSAGE_LEN` | `MessageTooLong` (8) |
| Maximum batch tips | `8` | `MAX_BATCH_TIPS` | `BatchTooLarge` (38) |
| Maximum jar id length | `33` bytes (`@` + 32) | `MAX_JAR_SLUG_LEN + 1` | `InvalidJarId` (9) |
| Minimum jar id length | `4` bytes (`@` + 3) | `MIN_JAR_SLUG_LEN + 1` | `InvalidJarId` (9) |
| Maximum protocol fee | `500` bps (5%) | `MAX_FEE_BPS` | `FeeTooHigh` (35) |
| Maximum allowlist size | `10` tokens | `MAX_ALLOWED_TOKENS` | `TooManyAllowedTokens` (40) |
| Recipient-removal delay | `120_960` ledgers (~7 days) | `RECIPIENT_REMOVAL_DELAY_LEDGERS` | — (a wait, not a rejection) |
| Client reference size | `32` bytes | `REFERENCE_LEN` | — (fixed by the entry-point signature) |
## Types

```rust
struct Split    { to: Address, bps: u32 }
struct Jar      { owner: Address, splits: Vec<Split>, locked: bool, paused: bool }
struct Limits   {
    bps_denom: u32, max_recipients: u32, max_message_len: u32, max_batch_tips: u32,
    max_jar_id_len: u32, min_jar_id_len: u32, max_fee_bps: u32,
    max_allowed_tokens: u32, recipient_remove_delay_ledgers: u32, reference_len: u32,
}
struct JarInfo {
    owner: Address, splits: Vec<Split>, locked: bool, paused: bool,
    min_tip_amount: Option<i128>, max_tip_amount: Option<i128>,
    default_token_only: bool, min_accepted_tip: i128,
    tip_count: u64, total: i128, fee_bps: u32,
}
struct Recurring {
    supporter: Address, jar_id: String, amount: i128,
    period_ledgers: u32, message: String, next_due_ledger: u32,
}
struct TipRequest     { jar_id: String, amount: i128, message: String, reference: Option<BytesN<32>> }
struct JarStats       { tip_count: u64, total: i128 }
struct SupporterStats { tip_count: u64, total: i128 }
```

`TipRequest` is one entry of a [`tip_many`](functions.md#tipping-many-jars-at-once-84) batch: the
slug to tip, the amount, and the message that rides along with that jar's `tip`
event, plus an optional 32-byte `reference` echoed in that entry's `tip`
event exactly as `tip_with_ref` echoes it (#318).

`JarStats` and `SupporterStats` are the on-chain totals behind
[reading tip totals](stats.md#reading-tip-totals). They share a shape but not a key:
one belongs to a jar, the other to a `(jar, supporter)` pair.
