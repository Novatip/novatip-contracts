# `tip_splitter` contract reference

The reference has moved to the [documentation index](README.md).

- <a id="glossary"></a>[glossary](overview.md#glossary)
- <a id="concepts"></a>[concepts](overview.md#concepts)
- <a id="storage-keys-and-lifetimes"></a>[storage keys and lifetimes](overview.md#storage-keys-and-lifetimes)
- <a id="limits"></a>[limits](overview.md#limits)
- <a id="types"></a>[types](overview.md#types)
- <a id="functions"></a>[functions](functions.md#functions)
- <a id="admin-powers-and-blast-radius"></a>[admin powers and blast radius](functions.md#admin-powers-and-blast-radius)
- <a id="admin-recovery-trust-model"></a>[admin recovery trust model](functions.md#admin-recovery-trust-model)
- <a id="confirming-you-are-a-recipient"></a>[confirming you are a recipient](functions.md#confirming-you-are-a-recipient)
- <a id="reading-the-contracts-limits"></a>[reading the contracts limits](functions.md#reading-the-contracts-limits)
- <a id="tipping-many-jars-at-once-84"></a>[tipping many jars at once 84](functions.md#tipping-many-jars-at-once-84)
- <a id="preparing-and-debugging-a-batch"></a>[preparing and debugging a batch](functions.md#preparing-and-debugging-a-batch)
- <a id="reading-just-the-owner"></a>[reading just the owner](functions.md#reading-just-the-owner)
- <a id="counting-recipients"></a>[counting recipients](functions.md#counting-recipients)
- <a id="previewing-a-tip"></a>[previewing a tip](functions.md#previewing-a-tip)
- <a id="previewing-a-tip-for-a-known-sender"></a>[previewing a tip for a known sender](functions.md#previewing-a-tip-for-a-known-sender)
- <a id="setting-a-minimum-tip-amount"></a>[setting a minimum tip amount](functions.md#setting-a-minimum-tip-amount)
- <a id="fix"></a>[fix](functions.md#fix)
- <a id="withdraw"></a>[withdraw](functions.md#withdraw)
- <a id="if-it-is-never-withdrawn"></a>[if it is never withdrawn](functions.md#if-it-is-never-withdrawn)
- <a id="a-fee-that-cannot-be-paid"></a>[a fee that cannot be paid](functions.md#a-fee-that-cannot-be-paid)
- <a id="held-balances-are-per-token"></a>[held balances are per token](functions.md#held-balances-are-per-token)
- <a id="recurring-tips-and-jar-changes"></a>[recurring tips and jar changes](recurring.md#recurring-tips-and-jar-changes)
- <a id="collecting-a-due-recurring-tip-175"></a>[collecting a due recurring tip 175](recurring.md#collecting-a-due-recurring-tip-175)
- <a id="running-a-keeper"></a>[running a keeper](recurring.md#running-a-keeper)
- <a id="reading-tip-totals"></a>[reading tip totals](stats.md#reading-tip-totals)
- <a id="what-it-costs-per-tip"></a>[what it costs per tip](stats.md#what-it-costs-per-tip)
- <a id="tipping-in-another-token"></a>[tipping in another token](tokens.md#tipping-in-another-token)
- <a id="restricting-a-jar-to-the-default-token"></a>[restricting a jar to the default token](tokens.md#restricting-a-jar-to-the-default-token)
- <a id="the-minimum-tip-and-the-decision-recorded-here"></a>[the minimum tip and the decision recorded here](tokens.md#the-minimum-tip-and-the-decision-recorded-here)
- <a id="the-post-tip-hook-176"></a>[the post tip hook 176](hooks.md#the-post-tip-hook-176)
- <a id="the-interface-a-hook-must-implement"></a>[the interface a hook must implement](hooks.md#the-interface-a-hook-must-implement)
- <a id="when-and-how-it-is-called"></a>[when and how it is called](hooks.md#when-and-how-it-is-called)
- <a id="the-jar-registrar-and-its-trust-model-178"></a>[the jar registrar and its trust model 178](admin.md#the-jar-registrar-and-its-trust-model-178)
- <a id="the-protocol-fee-79"></a>[the protocol fee 79](fees.md#the-protocol-fee-79)
- <a id="detecting-the-interface-version"></a>[detecting the interface version](interface.md#detecting-the-interface-version)
- <a id="recipient-operations"></a>[recipient operations](escrow.md#recipient-operations)
- <a id="change-recipient"></a>[change recipient](escrow.md#change-recipient)
- <a id="leave-a-jar"></a>[leave a jar](escrow.md#leave-a-jar)
- <a id="withdraw-held-funds"></a>[withdraw held funds](escrow.md#withdraw-held-funds)
- <a id="withdraw-held-funds-to-another-address"></a>[withdraw held funds to another address](escrow.md#withdraw-held-funds-to-another-address)
- <a id="jar-discovery-design-decision"></a>[jar discovery design decision](design/jar-discovery.md#jar-discovery-design-decision)
- <a id="history-not-instructions-this-was-never-a-getjarids-migration"></a>[history not instructions this was never a getjarids migration](design/jar-discovery.md#history-not-instructions-this-was-never-a-getjarids-migration)
- <a id="deploy-bootstrap"></a>[deploy bootstrap](deployment.md#deploy-bootstrap)
- <a id="usdc-trustlines"></a>[usdc trustlines](deployment.md#usdc-trustlines)
- <a id="inspecting-events"></a>[inspecting events](deployment.md#inspecting-events)
- <a id="calling-from-another-contract"></a>[calling from another contract](integration.md#calling-from-another-contract)
- <a id="troubleshooting"></a>[troubleshooting](troubleshooting.md#troubleshooting)
- <a id="1-missing-webassembly-target-during-build"></a>[1 missing webassembly target during build](troubleshooting.md#1-missing-webassembly-target-during-build)
- <a id="2-recipient-without-a-trustline-for-the-token"></a>[2 recipient without a trustline for the token](troubleshooting.md#2-recipient-without-a-trustline-for-the-token)
- <a id="3-unfunded-source-account"></a>[3 unfunded source account](troubleshooting.md#3-unfunded-source-account)
- <a id="4-jar-slug-mismatch-or-invalid-format"></a>[4 jar slug mismatch or invalid format](troubleshooting.md#4-jar-slug-mismatch-or-invalid-format)
- <a id="transaction-cost-and-recipient-count-55"></a>[transaction cost and recipient count 55](resources.md#transaction-cost-and-recipient-count-55)
- <a id="worst-case-batch-budget-378"></a>[worst case batch budget 378](resources.md#worst-case-batch-budget-378)
- <a id="figures"></a>[figures](resources.md#figures)
- <a id="method"></a>[method](resources.md#method)
- <a id="storage-model-and-idle-jars-56"></a>[storage model and idle jars 56](storage.md#storage-model-and-idle-jars-56)
- <a id="where-state-lives"></a>[where state lives](storage.md#where-state-lives)
- <a id="idle-jars"></a>[idle jars](storage.md#idle-jars)
- <a id="what-a-client-should-do"></a>[what a client should do](storage.md#what-a-client-should-do)
- <a id="event-encoding-and-getevents-filters-57"></a>[event encoding and getevents filters 57](events.md#event-encoding-and-getevents-filters-57)
- <a id="topics-and-data-by-event"></a>[topics and data by event](events.md#topics-and-data-by-event)
- <a id="building-a-filter-for-tip"></a>[building a filter for tip](events.md#building-a-filter-for-tip)
- <a id="warnings"></a>[warnings](events.md#warnings)
- <a id="security-considerations-58"></a>[security considerations 58](security.md#security-considerations-58)
- <a id="custody"></a>[custody](security.md#custody)
- <a id="who-can-do-what"></a>[who can do what](security.md#who-can-do-what)
- <a id="what-the-admin-can-and-cannot-do"></a>[what the admin can and cannot do](security.md#what-the-admin-can-and-cannot-do)
- <a id="other-notes"></a>[other notes](security.md#other-notes)
- <a id="status"></a>[status](security.md#status)
- <a id="5-archived-persistent-storage-entry"></a>[5 archived persistent storage entry](security.md#5-archived-persistent-storage-entry)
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

`TipRequest` is one entry of a [`tip_many`](#tipping-many-jars-at-once-84) batch: the
slug to tip, the amount, and the message that rides along with that jar's `tip`
event, plus an optional 32-byte `reference` echoed in that entry's `tip`
event exactly as `tip_with_ref` echoes it (#318).

`JarStats` and `SupporterStats` are the on-chain totals behind
[reading tip totals](#reading-tip-totals). They share a shape but not a key:
one belongs to a jar, the other to a `(jar, supporter)` pair.

## Functions

| Function | Auth | Description |
|----------|------|-------------|
| `__constructor(admin, token)` | — | Deploy-time init. Stores the admin and USDC token address, and puts that token on the tip allowlist as its first entry. |
| `create_jar(owner, jar_id, splits)` | `owner`, plus the [`registrar`](#glossary-registrar)'s co-signature over `(jar_id, owner)` while one is registered | Register a new jar. Fails if the slug is not a canonical `@`-prefixed `[a-z0-9_-]{3,32}` slug, already exists, or splits are invalid. Emits a `jar_crtd` event. See [the registrar gate](#the-jar-registrar-and-its-trust-model-178). |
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
| `set_jar_tokens_default_only(jar_id, default_only)` | jar `owner` | Make `tip_in_token` accept only the default token for this jar (#313); other tokens fail with `NonDefaultToken`. `false` clears the flag. The flag survives `rename_jar` and `transfer_jar_ownership`. |
| `get_jar_tokens_default_only(jar_id) -> bool` | — | Whether the jar accepts only the default token. `false` when unset. |
| `get_max_tip_amount(jar_id) -> Option<i128>` | — | Read a jar's optional maximum tip amount. Panics with `JarNotFound` if the slug is free. |
| `transfer_jar_ownership(jar_id, new_owner)` | current jar `owner` and `new_owner` | Hand control of a jar to `new_owner`. The exact `(jar_id, new_owner)` pair must be signed by both parties; a transfer to the current owner is rejected. Splits are unchanged. Emits a `jar_xfer` event carrying both owners. |
| `request_jar_recovery(jar_id, new_owner)` | contract admin | Announce that a jar whose owner key is lost is to be reassigned to `new_owner` after `RECOVERY_DELAY_LEDGERS` (120 960 ledgers, about 7 days) (#371). Rejects a new owner that is the current owner, the contract, or an allowed token (`InvalidRecipient`). One request per jar; a new one replaces it and restarts the delay. Emits `recov_req`. |
| `cancel_jar_recovery(jar_id, caller)` | `caller`: the jar's current `owner` or the contract admin | Cancel a pending recovery (#371). `RemovalNotRequested` if none is pending, `NotAuthorized` for anyone else. The owner vetoes an admin recovery by signing. Emits `recov_can`. |
| `get_pending_jar_recovery(jar_id) -> Option<PendingRecovery>` | — | Read the pending recovery (`previous_owner`, `new_owner`, `ready_ledger`); returns `None` when no recovery is pending. |
| `execute_jar_recovery(jar_id)` | contract admin | Reassign the jar to the announced `new_owner` once the delay has passed (#371). `RemovalNotRequested` if none is pending or the jar's owner changed since the request; `RecoveryNotReady` if early. Preserves splits and jar flags, refreshes per-jar entry TTLs, and drops any pending recipient removal with `rm_cancel`. Emits `jar_recov`. |
| `delete_jar(jar_id)` | current jar `owner`, plus **every current recipient** when the jar is locked (#223) | Delete a registered jar and free its slug so it can be recreated. Removes the jar, its stats, and any minimum-tip value for that slug. Emits a `jar_del` event with the jar id as a topic. |
| `rename_jar(jar_id, new_jar_id)` | jar `owner`, plus the [`registrar`](#glossary-registrar)'s co-signature over `(new_jar_id, owner)` while one is registered (#224) | Move a jar, its stats and its minimum to a new slug. The old slug stops resolving immediately; `new_jar_id` must be free and pass the same length checks as `create_jar`. If a recipient-removal request is pending, it is dropped and a `rm_cancel` event is published for the old slug. Emits a `jar_rnm` event with the old jar id as a topic and `JarRenamedEvent { version, jar_id, new_jar_id }` data. |
| `tip(from, jar_id, amount, message)` | `from` | Move `amount` USDC out of `from` and route it across the jar's recipients. A recipient who cannot receive the token has their share **escrowed in the contract** (see `get_held`/`withdraw_held`) instead of reverting the tip. Emits a `tip` event carrying the per-recipient breakdown. Rejects amounts below the jar's minimum with `BelowMinTipAmount`. |
| `get_held(recipient, token) -> i128` | — | How much the contract is holding ([held](#glossary-held)) for `recipient` in `token` because a past tip could not deliver their share. `0` when nothing is held. |
| `withdraw_held(recipient, token)` | `recipient` | Pay a recipient their balance held in `token` once they can receive again. Pays only that token's balance. Rejected with `NothingHeld` when nothing is owed in `token`. Emits a `withdraw` event with `HeldWithdrawnEvent { version, amount, token }` data. |
| `withdraw_held_to(recipient, token, to)` | `recipient` | Pay `recipient`'s balance held in `token` to `to` instead (#311), for an account that can no longer receive the token. Rejects `to` equal to the contract or any allowed token (`InvalidRecipient`) and `NothingHeld` when nothing is owed. Emits a `wd_to` event with topics `(wd_to, recipient)` and `HeldWithdrawnToEvent { version, amount, to, token }` data. |
| `create_recurring(supporter, jar_id, amount, period_ledgers, message) -> u128` | `supporter` | Register a recurring-tip schedule. Validates the jar exists and the amount/message pass the same checks `tip` applies; `period_ledgers` must be non-zero. Assigns a fresh id, stores the entry with its first `next_due_ledger`, and emits a `recr_add` event. Returns the id. Rejects a schedule that would move no funds with `NoFundsMoved`. The schedule is bound to the jar's internal uid, not just its slug (see [recurring tips and jar changes](#recurring-tips-and-jar-changes)). The schedule moves funds through `collect_recurring`: the supporter must have approved this contract as a token spender for at least `amount` per period. |
| `cancel_recurring(caller, id)` | `caller`: the entry's `supporter` or the jar's `owner` | Remove a recurring-tip record. Either party may cancel (#324); anyone else gets `NotAuthorized`. Emits a `recr_del` event naming who cancelled. |
| `cancel_recurring(id)` | the entry's `supporter` | Remove a recurring-tip record. Emits a `recr_del` event. |
| `update_recurring(id, amount, message)` | the entry's `supporter` | Change a recurring tip's amount and message in place (#316). Keeps the id and `next_due_ledger`. Validated like `create_recurring` (`AmountZero` / `AmountNegative` → `MessageTooLong` / `InvalidMessage` → `JarNotFound` → `BelowMinTipAmount` → split arithmetic); `RecurringNotFound` for an unknown id. Emits a `recr_upd` event. |
| `get_recurring(id) -> Recurring` | — | Read a stored recurring-tip entry. Panics with `RecurringNotFound` for an unknown id. |
| `collect_recurring(id)` | — (any caller, typically a [keeper](#glossary-keeper)) | Collect **one due period** of a recurring tip (#175). Pays the schedule's `amount` from the supporter's approved allowance with `transfer_from` (this contract is the spender), split by the same arithmetic as `tip`, and publishes the identical `tip` event. `next_due_ledger` advances by exactly `period_ledgers`. Too early — `NotDue`; allowance below `amount` (exhausted or expired) — `InsufficientAllowance`; supporter balance below `amount` — `InsufficientBalance`; all raised before any transfer, with zero state change. See [collecting recurring tips](#collecting-a-due-recurring-tip-175). |
| `tip(from, jar_id, amount, message)` | `from` | Transfer `amount` of the **default token** from `from`, split across the jar's recipients. Emits a `tip` event carrying the per-recipient breakdown and the token paid in. Rejects amounts below the jar's minimum with `BelowMinTipAmount`. |
| `tip_in_token(from, jar_id, token, amount, message)` | `from` | Same split, paid in `token`, which must be on the allowlist — otherwise `TokenNotAllowed`, raised before any transfer. The jar minimum applies only when `token` is the default token. Emits the same `tip` event. |
| `allow_token(token)` | contract `admin` | Add `token` to the allowlist. A repeat call for an allowed token does nothing. Otherwise emits a `tk_allow` event in the shared admin shape, carrying the admin and the allowed token. |
| `disallow_token(token)` | contract `admin` | Remove `token` from the allowlist. Refuses the default token with `CannotDisallowDefault`. A call for a token that is not allowed does nothing. Otherwise emits a `tk_dis` event in the shared admin shape, carrying the admin and the token. |
| `set_tip_hook(hook)` | contract `admin` | Register or clear (`None`) the post-tip [hook](#glossary-hook) contract (#176). Emits a `tip_hook` event carrying the admin who made the change. See [the post-tip hook](#the-post-tip-hook-176). |
| `get_tip_hook() -> Option<Address>` | — | The registered hook, or `None` when tips settle without one. |
| `set_registrar(registrar)` | contract `admin` | Register or clear (`None`) the registrar whose co-signature `create_jar` requires (#178). Emits a `reg_set` event carrying the admin. See [the registrar gate](#the-jar-registrar-and-its-trust-model-178). |
| `get_registrar() -> Option<Address>` | — | The registrar `create_jar` currently requires, or `None` when jar creation is permissionless. |
| `set_fee_bps(fee_bps)` | contract `admin` | Set the protocol fee taken from every tip before the split, in basis points (#79). Defaults to `0`; above `500` (5%) is rejected with `FeeTooHigh`. The fee is paid to the fee recipient (the admin unless `set_fee_recipient` set one). Emits a `fee_set` event. See [the protocol fee](#the-protocol-fee-79). |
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
| `version() -> u32` | — | Which interface shape this deployment speaks. Reads no storage. See [detecting the interface version](#detecting-the-interface-version). |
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
[Message](#concepts) above. A client showing a remaining-characters indicator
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
[the worst-case budget](#worst-case-batch-budget-378)). Exceeding the bound is
`BatchTooLarge`; an empty batch is `BatchEmpty`.

### Preparing and debugging a batch

Before asking the supporter to sign a batch:

1. Read `get_limits().max_batch_tips`; submit between 1 and that number of entries (currently at most 8).
2. Check `is_paused()` and, when a non-default `token` is supplied, check `is_token_allowed(token)`. One token applies to the whole batch.
3. For each entry, check `jar_exists(jar_id)`, `is_jar_paused(jar_id)`, the amount, and the message length against `get_limits().max_message_len` (280 bytes).
4. Call `preview_tip(jar_id, from, amount)` for every entry to catch per-jar minimum, split, and arithmetic failures. Each entry is settled like a standalone tip and incurs its own protocol fee.
5. Simulate the exact complete `tip_many` call with the intended sender, token, amounts, and messages before requesting authorization. Per-entry previews do not validate the combined call's authorization or total available balance.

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
of his 30 — the [dust](#glossary-dust) goes to the **last** recipient, so a UI that rounds evenly
would show Bob the wrong number.

The shares always sum to exactly `amount` minus the
[protocol fee](#the-protocol-fee-79) — `amount` itself while no fee is set. That holds for awkward amounts too:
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
  [USDC trustlines](#usdc-trustlines).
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
withdrawing; see [Storage model and idle jars](#storage-model-and-idle-jars-56).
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

## Recurring tips and jar changes

A recurring schedule stores the jar's slug, and `collect_recurring` needs no
signature from the supporter, so it must never follow a slug to a different
jar (#222). Every jar has an internal uid that `create_jar` assigns, `rename_jar`
keeps and `delete_jar` removes. `create_recurring` records the uid of the jar it
was created for.

- **Delete, then re-create the slug:** the new jar has a new uid, so collecting
  the older schedule fails with `JarChanged` (48) and moves no funds.
- **Rename:** the schedule still names the old slug. While the old slug is free
  collection fails with `JarNotFound`; if someone claims it, collection fails
  with `JarChanged`. The schedule does not follow the jar to its new slug.
  Cancel it and register a new one against the new slug.
- **Schedules created before this change** carry no uid binding and are not
  checked.

## Reading tip totals

Two views report what has actually settled on-chain:

```rust
get_jar_stats(jar_id)                -> JarStats       { tip_count, total }
get_supporter_stats(jar_id, supporter) -> SupporterStats { tip_count, total }
```

Both are bumped at the end of a tip that paid out, and neither is written by a
tip that reverted — a transfer that traps aborts the whole call, counters
included. That is what makes them usable as a check rather than a second
opinion:

- `get_jar_stats` is the figure a creator compares against the backend's. The
  indexer has blind spots it cannot report: `planBatch` gives up on any ledger
  that returns a full page of events, and an event older than the RPC's
  retention window can never be backfilled. A missed tip silently lowers a
  creator's total, and until now nothing on-chain contradicted it. A third-party
  page or embeddable button also gets a total with no dependence on Novatip's
  backend.
- `get_supporter_stats` is the data the roadmap's `supporter_badge` contract
  needs. Milestones are phrased as "10 tips or $10 cumulative", and a contract
  cannot read a Postgres row; before this, a badge could only be minted by a
  trusted off-chain service asserting the milestone.

A jar that exists but has never been tipped reads `tip_count: 0, total: 0`, as
does a supporter who has not tipped a given jar. A **free slug** is
`JarNotFound`, not zeros — a typo'd handle must not look like a jar nobody has
tipped.

**Units.** `total` is the raw sum of amounts in the token's smallest unit. It
does not normalize or convert different tokens. For example, adding 1 USDC and
1 EURC (both with six decimal places) produces `2_000_000`, which is not a
meaningful currency total. Consumers that need per-token totals should index
`tip` events, which include the token, and group amounts by token. The planned
[per-token stats enhancement (#314)](https://github.com/Novatip/novatip-contracts/issues/314)
will add on-chain per-token totals.

**Storage.** `DataKey::Stats(jar_id)` and `DataKey::Supporter(jar_id,
supporter)` are persistent entries under the same TTL policy as the jar itself
(`JAR_TTL_LEDGERS`, bumped at the same threshold), and both views bump on read.
The supporter entry describes one supporter's relationship with one jar, so an
archived entry means they restore it or tip again — the history is still in the
event log, and a badge check that reads zeros asks for a restore rather than
minting on a wrong count.

**Supporter totals belong to the jar, not the slug (#225).** Each jar gets an
internal uid when `create_jar` registers it, and `get_supporter_stats` reads the
totals stored under that uid.

- After `delete_jar`, the next `create_jar` on the same slug is a new jar with a
  new uid, so every earlier supporter reads zeros there.
- `rename_jar` moves the uid with the jar: `get_supporter_stats(new_slug, supporter)`
  returns the supporter's totals, and the old slug reads zeros once someone
  registers it.
- A jar created before this change has no uid and keeps its slug-keyed totals.
  Its history cannot follow a rename (the contract has no list of its
  supporters), so after a rename those totals read zero under the new slug.

### What it costs per tip

The totals are two extra persistent writes on a path that already writes.
Measured with `env.cost_estimate()` in `test::tip_writes_the_two_totals_entries`
(one recipient, one supporter tipping a fresh jar twice), against the same tip
with the counters disabled:

| | without totals | with totals | difference |
|---|---|---|---|
| Ledger writes | 4 | 6 | **+2 entries** |
| Bytes written | 884 | 1428 | ~+540 bytes (baseline not re-measured) |
| Persistent rent bumps | 2 | 4 | **+2** |

The write columns were re-measured against the merged payout path — the
"without totals" baseline is now 4 entries, not 3, because the tip sequence
counter writes the contract instance each tip and the escrow fallback (#171)
enlarged the per-tip footprint. The rent-bump columns are one lower than
before because `create_jar` now extends the jar's TTL, so a tip to a fresh jar
no longer bumps it. The "with totals" bytes grew again when supporter totals
moved to jar-uid keys (#225), and the baseline was not re-measured then, so the
byte difference is approximate. The **two extra writes and two extra rent
bumps per tip still hold exactly**. The modelled
CPU delta predates those merges and was not re-measured here.

The difference is flat, not cumulative: a second tip by the same supporter to
the same jar rewrites the same two entries and adds no new ones (the test
asserts this). What the extra rent buys is the ability to disagree with the
indexer — a tip the counters show and the database does not is a bug report,
where previously the two were indistinguishable.

## Tipping in another token

`tip` settles in the deploy-time token, fixed at construction. A supporter
holding EURC had to swap before tipping anything. The admin now manages an
allowlist and there is a second entry point:

```rust
allow_token(token)                     // admin only, idempotent
disallow_token(token)                  // admin only, refuses the default token
is_token_allowed(token) -> bool
tip_in_token(from, jar_id, token, amount, message)
```

`tip_in_token` checks the allowlist before it loads the jar or moves funds, so
an unlisted token fails with `TokenNotAllowed` and pays nobody. Everything else
about it is identical to `tip`: the same `compute_shares`, the same
self-transfer skip, the same breakdown, the same counters, the same event —
which is why the event names the token.

`tip` itself is unchanged and always pays through `get_token()`, which is
allowlisted by the constructor. That keeps every existing integration working,
and means `get_token()` and `is_token_allowed(get_token())` can never disagree.

**Why the default token cannot be disallowed.** `tip` ignores the allowlist by
design — it is the entry point the whole product is built on. Removing its
token would leave a working tip path for an asset the view calls closed, and
`get_token()` would return something `is_token_allowed` rejects. So
`disallow_token` refuses it with `CannotDisallowDefault`; an operator who wants
to retire the default asset deploys a new contract.

**Why the list lives in instance storage.** An allowlist entry is contract
configuration, in the same category as `Admin` and `Token`. A persistent entry
that nobody touches is archived silently, and the failure would look like
"EURC stopped working" with no admin action behind it — the one behaviour an
allowlist must not have. Instance storage is extended with the contract
instance, so an entry cannot expire ahead of the contract that reads it.

Disallowing a token only stops new tips in that token. Funds already held for a
recipient in that token remain withdrawable with `withdraw_held` or
`withdraw_held_to`; the allowlist is not consulted on withdrawal.

### The minimum tip, and the decision recorded here

`set_min_tip_amount` stores a raw `i128` with no unit. Issue #170 asked for a
decision, and there were two defensible ones — apply the floor to the default
token only, or make it per-token:

**Chosen: the minimum applies to the default token only.** A tip in another
allowed asset is not gated by it, even if that asset is the one the minimum was
set in mind for. Making it per-token would mean changing `set_min_tip_amount`'s
signature and its storage key, which breaks every jar that already configured a
minimum — a migration for a feature nobody has asked to price per-asset. The
number is also genuinely unpriceable across assets: 500 is a different amount of
money in a 6-decimal token than in a 7-decimal one, so a per-token floor needs a
unit per entry, not a rename.

The consequence is real and deliberate: **a jar can be tipped below its floor in
another allowed asset.** A creator who cares about a floor should keep the
allowlist to the token they set the minimum in. `preview_split` keeps enforcing
the minimum as it always did, so it describes a default-token tip.

`compute_shares` needed no equivalent decision. It splits by basis points and
never interprets magnitude, so the same arithmetic is correct for any asset —
which is exactly what makes an EURC tip of 100 pay 70/30 just as a USDC tip of
100 does.

## Collecting a due recurring tip (#175)

`create_recurring` stores a schedule; `collect_recurring(id)` moves the money.
The payment rail is the **token allowance** the supporter granted this
contract: an `approve` on the token with `spender = tip_splitter` covering at
least one period's `amount`. With that in place, *anyone* may call
`collect_recurring` — typically the backend keeper or the jar's creator — and
no supporter signature is requested or needed.

A collection:

- checks the schedule exists (`RecurringNotFound`), that the ledger has
  reached `next_due_ledger` (`NotDue`), that the allowance covers `amount`
  (`InsufficientAllowance` — an expired allowance reads as zero and fails the
  same check), and that the supporter's balance covers it
  (`InsufficientBalance`); every one of these is raised **before any funds
  move**, so a rejected call changes nothing, and an early call does not
  cancel the schedule — the same call succeeds once the ledger is reached;
- splits `amount` with the **same** arithmetic `tip` uses (the shared
  `payout_amounts` helper: basis-point shares, dust to the last recipient,
  supporter-is-recipient skipped), and moves each recipient's share with
  `transfer_from` with the contract itself as the spender; a recipient who
  cannot receive is escrowed exactly as in `tip` (#171);
- publishes the **identical `tip` event** — supporter as `from`, the stored
  message, breakdown, token, sequence number, and an explicit absent
  reference — so the indexer, webhooks and analytics see a collected
  installment and a manual tip as the same thing;
- fires the post-tip hook (#176) like any settled tip;
- advances `next_due_ledger` by **exactly one `period_ledgers`**, anchored on
  the old due ledger rather than on "now". At most one period is collected per
  call, so a keeper that was offline for months cannot drain months in one
  call; a backlogged keeper catches up one installment per call, and the
  supporter's allowance is the hard ceiling on the total — revoking it (or
  `cancel_recurring`) stops collections dead.

The per-jar minimum tip is enforced at registration, not re-enforced at
collection: a minimum raised later must not silently strand schedules already
registered under the old floor. A supporter who wants the new floor honoured
cancels and re-registers.

### Running a keeper

Anyone can call `collect_recurring(id)` once a schedule is due; the caller (keeper) pays the Stellar transaction fee, and no supporter signature is required.

- **Discovering due schedules:** Index `recr_add` and `recr_del` contract events to maintain the active set of schedule IDs, and query `get_recurring(id)` to read each schedule's `next_due_ledger` and `period_ledgers`.
- **Polling cadence:** Poll at an interval shorter than `period_ledgers` (for example every few minutes on 5-second ledgers) and invoke `collect_recurring(id)` once `latest_ledger >= next_due_ledger`.

| Error | Meaning | Keeper action |
| ----- | ------- | ------------- |
| `NotDue` | `latest_ledger < next_due_ledger` | **Retryable** — wait until `next_due_ledger` |
| `InsufficientBalance` / `InsufficientAllowance` | Supporter balance or token allowance is currently below `amount` | **Retryable** — back off and retry later |
| `RecurringNotFound` | Schedule was cancelled or never existed | **Dead schedule** — remove `id` from active index |
| `JarNotFound` | Target jar no longer exists | **Dead schedule** — remove `id` from active index |

```bash
# Inspect a recurring schedule
stellar contract invoke --id <CONTRACT_ID> --network testnet -- get_recurring --id 1

# Collect one due period (keeper signs and pays the transaction fee)
stellar contract invoke --id <CONTRACT_ID> --source <KEEPER_ACCOUNT> --network testnet -- collect_recurring --id 1
```

## The post-tip hook (#176)

The admin can register one optional contract — the `supporter_badge` in the
roadmap — that is notified after **every** settled tip:

```rust
set_tip_hook(hook: Option<Address])   // admin-only; None clears
get_tip_hook() -> Option<Address>     // the current hook, if any
```

### The interface a hook must implement

The contract exposes it as a `#[contractclient]` trait (`TipHook`), so a hook
contract can code against it directly:

```rust
#[contractclient(name = "TipHookClient")]
pub trait TipHook {
    fn on_tip(env: Env, jar_id: String, from: Address, amount: i128, token: Address);
}
```

`on_tip` receives the jar id, the tipper, the tip amount, and the token paid.
It is called
with no authorisation requested and its return value is ignored.

### When and how it is called

Every settle path — `tip`, `tip_with_ref`, `tip_in_token`, and a
`collect_recurring` installment — fires the hook **last**, after all transfers
and the `tip` event, through `env.try_invoke_contract`:

- If the hook **panics or returns an error, the failure is caught and
  discarded**: the tip has already paid out and published, and stays settled.
  A broken badge contract must never stop a creator being paid.
- If the hook burns the transaction's remaining instruction budget, the tip
  fails too. This is inherent to the Soroban budget model — `try_invoke_contract`
  can catch a contract error, but an out-of-gas abort tears down the whole
  transaction and cannot be caught anywhere inside it. **Budget exhaustion in
  a hook is therefore the one way a hook can still revert a tip.**

The combination is why the hook is an opt-in, admin-controlled pointer:
admins should point it at a contract they have audited and budget-checked,
and `get_tip_hook` lets anyone verify what is wired in. Every change emits a
`tip_hook` event carrying the admin who made it. With no hook set, tips behave
exactly as before the feature existed.

## The jar registrar and its trust model (#178)

Novatip derives a jar's on-chain id from the claimed slug (`@alice` for
`/alice`). The backend guarantees slug uniqueness **in its database**, but the
chain does not know about the claim: until Alice finishes onboarding, anyone
can call `create_jar("@alice", …)` first and strand her with an "already
registered on-chain" error that has no on-chain recourse.

`set_registrar(registrar: Option<Address>)` (admin-only) names a contract
whose **co-signature** `create_jar` then requires:

```rust
registrar.require_auth_for_args((jar_id.clone(), owner.clone()).into_val(&env));
```

- The co-signature is over the exact `(jar_id, owner)` pair being registered —
  a signature for a different slug or a different owner authorises nothing.
- The check runs **after** all input validation and the duplicate-slug check,
  so a malformed request never burns a co-signature, and a rejected call
  stores nothing.
- While no registrar is set, `create_jar` behaves **exactly as before**: owner
  auth only. Existing deployments and third-party users of the contract are
  untouched until the admin opts in — which is the reversible half of the
  rollout the issue asks for.
- `rename_jar` claims a slug too, so while a registrar is set it requires the
  registrar's co-signature over `(new_jar_id, owner)` in the same way (#224).
  Otherwise anyone holding one approved jar could rename it to an unclaimed
  slug such as `@alice` before her onboarding finished. With no registrar,
  `rename_jar` needs only the owner, as before.
- Every installation or removal emits a `reg_set` event carrying the admin.

**The trust model, stated plainly.** The intended registrar is the Novatip
backend itself: it signs the authorisation entry when a slug claim succeeds,
and the creator's wallet submits the transaction as today. That converts
slug-squatting from *anyone on the public internet* into *only whoever holds
the backend's signing key* — and the backend was designed to hold no keys, so
this mechanism does not decide the trust question, it only makes it concrete
and reversible: an operational decision (key custody, probably a dedicated
low-privilege hot wallet that can sign nothing else) the team can take — or
roll back by clearing the registrar — without redeploying the contract. What
the gate never does is touch existing jars: the registrar can only gate
creations of *free* slugs; owners, splits and funds of registered jars remain
exactly as unreachable to it as they were before.

## The protocol fee (#79)

```rust
set_fee_bps(fee_bps: u32)   // admin only; 0..=500
get_fee_bps() -> u32        // 0 until set
```

Every tip used to go entirely to the jar's recipients, and the contract had no
way to fund the platform running it. A fee taken on-chain is more honest than
one taken off-chain: a tipper can read it before signing.

- **Default 0.** No deployment starts charging on upgrade; the admin opts in.
  The intended configured value is **100 bps (1%)** — Buy Me a Coffee takes 5%
  and Patreon 8–12%, and 1% keeps cross-border micro-tipping viable. Set it
  with `FEE_BPS=100 ./scripts/set-fee.sh`.
- **Capped at 500 bps (5%).** Anything higher is rejected with `FeeTooHigh`, so
  the fee can never be set to swallow a tip.
- **Taken before the split.** `fee = floor(amount * fee_bps / 10_000)` goes to
  the contract admin and `net = amount - fee` is split across the recipients.
  The too-small-to-split guard (`SplitAmountTooSmall`) and the rule that the
  last recipient absorbs rounding dust both apply to `net`, so the recipients'
  total plus the fee equals the tip exactly.

```
fee_bps = 100, splits alice 70%, bob 30%
tip 10 000  -> fee 100, alice 6 930, bob 2 970
tip 10 099  -> fee 100, alice 6 999, bob 3 000   (fee truncates; bob takes the dust)
```

Every preview (`preview_split`, `preview_split_details`, `preview_tip`) reports
post-fee shares, so a client shows the fee as `amount - sum(preview_split)`
without redoing the arithmetic. `get_min_accepted_tip` reports the smallest
*gross* amount whose net still pays every recipient.

The fee applies to `tip`, `tip_with_ref`, `tip_in_token` (in the token tipped),
and `collect_recurring` (drawn from the same allowance, which must still cover
`amount`). Stats and the post-tip hook record the gross `amount`. Two edge
cases follow the self-transfer rule: an admin tipping keeps the fee rather than
paying themselves, and the event then reports `fee = 0` because nothing moved.
A fee transfer the admin cannot receive reverts the tip; the admin can set the
fee to `0` to restore tipping.

`set_fee_bps` emits a `fee_set` event: topic `(symbol "fee_set")`, data
`FeeEvent { version, admin, fee_bps }` — the shared admin event shape.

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

## Recipient operations

Recipients can manage only their own participation and held funds; they do not
need the jar owner for these operations.

### Change recipient

Call `change_recipient(jar_id, old, new)` from the `old` recipient address.
The contract replaces that address in place, preserving its basis-point share,
position, and the jar's lock. The new address must not already be a recipient
and must be a valid account address. Read the jar before and after the call to
confirm the split changed as intended.

**Pending removals.** If the owner had announced the removal of `old` with
`request_recipient_removal`, that request cannot survive the change — it is only
executable while the jar's splits still equal the ones it snapshotted, and the
change rewrites them. Rather than leave the announcement dangling in storage
(where `execute_recipient_removal` would reject it as `RemovalNotRequested`
while `cancel_recipient_removal` still accepted `old` as its canceller), the
contract drops the request and publishes `rm_cancel` naming `old` and the
cancelling caller. A removal that names a *different* recipient is unaffected
and stays pending. Announce the removal again if `new` still needs to be
removed (#379).

### Leave a jar

Call `leave_jar(jar_id, recipient)` from the recipient address. The recipient
is removed and its share is added to the last remaining split, keeping the
total at 10,000 basis points. A sole recipient cannot leave. Check membership
first with `is_recipient`; the call fails with `NotRecipient` when the address
is not present.

### Withdraw held funds

When a recipient could not receive a past tip because the token trustline was
missing, the share is held by the contract. Read it with
`get_held(recipient, token)`. After the recipient can receive that token, call
`withdraw_held(recipient, token)` from the recipient address. The balance is
paid only for that token and the call fails with `NothingHeld` when it is zero.

### Withdraw held funds to another address

If the original recipient cannot receive the token again, call
`withdraw_held_to(recipient, token, to)` from the original recipient address. This
uses the default token and pays `to`; the destination cannot be the contract
or token address. Confirm the held balance and destination before signing.

**How a client should use it.** Treat an unrecognised number as "newer than I
was built for", not as an error. Every field a lower version documented still
exists at a higher one — changes are appended — so the safe response is to read
what you know and ignore the rest. Refusing to connect on a version you have
not seen would turn a future additive release into an outage.

`version()` is per-contract feature detection. It complements the per-event
schema version proposed in #83 rather than replacing it: that answers "what
shape is this record", this answers "what build is this deployment".

## Jar discovery — design decision

Indexing needs a way to enumerate every registered jar. The previous contract
design kept that list on-chain as a `get_jar_ids() -> Vec<String>` view backed
by an instance-storage vector that grew by one entry on every `create_jar` call.
This had two problems:

1. **Unbounded growth.** The vector had no removal path and no size cap, so it
   grew permanently with every jar ever created.
2. **Escalating cost.** Instance storage is read and written in full on every
   `create_jar`. As the vector grew, each new jar creation cost more than the
   last, and the entry would eventually approach the ledger entry size limit,
   causing `create_jar` to fail for all callers.

**Decision — the design in use today:** keep no on-chain list and move discovery
to the event log. `create_jar` emits a `jar_crtd` event carrying the `jar_id`
and `owner`; indexers reconstruct the full jar list by scanning those events
from the contract's creation ledger (or from their last checkpoint). This is the
standard pattern for Soroban contracts where enumeration is needed but unbounded
on-chain state is not acceptable, and it keeps `create_jar` cost O(1) regardless
of how many jars exist.

### History, not instructions: this was never a `get_jar_ids` migration

The `get_jar_ids` view and its backing vector were **added and removed within a
single unreleased cycle** (see `CHANGELOG.md`), so no published build ever
exposed the function — there is nothing to migrate off or seed from. `v0.1.0`
ships only `__constructor`, `create_jar`, `update_splits`, `tip`, `get_jar` and
`get_token`.

The real gap is event coverage, not a removed function. `jar_crtd` is emitted
only by builds **after** `v0.1.0`:

- A deployment built from `v0.1.0` never emitted `jar_crtd` at all, so the jars
  it created are absent from the event log. The testnet contract referenced in
  the README predates the current event payloads as well.
- To find jars created on such a deployment, replay its `create_jar`
  invocations from Horizon (Soroban transaction history), or seed them from an
  off-chain snapshot — not from a `get_jar_ids` response, which no deployment
  has ever returned.

Every jar created by a build that emits `jar_crtd` needs no special handling:
scanning the event log from the contract's creation ledger is enough.

## Deploy & bootstrap

The scripts load `.env` from the repository root themselves — exported
variables win over `.env`, and no manual `source` step is needed. They work
when started from any directory.

```bash
./scripts/deploy.sh        # deploys, writes .contract-id.<NETWORK>
./scripts/create-jar.sh    # registers an example jar
./scripts/set-min-tip.sh   # sets (or clears) a jar's minimum tip
./scripts/transfer-jar.sh  # hands a jar to a new owner
```

See [`.env.example`](../.env.example) for required variables, and the
[README's scripts section](../README.md#scripts) for what each script needs and
how `MIN_TIP=none` reaches `Option::None`.
Once a jar exists:

```bash
./scripts/jar-info.sh                      # read-only: owner, recipients, minimum tip
AMOUNT=100000 ./scripts/jar-info.sh        # ... plus what a tip of that size pays each recipient
./scripts/update-splits.sh                 # replace a jar's splits (signed by the jar owner)
SPLITS='[{"to":"G...A","bps":7000},{"to":"G...B","bps":3000}]' ./scripts/update-splits.sh
```

`jar-info.sh` only simulates — it submits no transactions and pays no fee, and
any `SOURCE` identity works. `update-splits.sh` validates the new splits with
the same checks as `create-jar.sh` (both share `scripts/lib/splits.sh`), prints
the old and new splits side by side, refuses to send when they are unchanged,
and requires `SOURCE` to be the jar's owner before invoking `update_splits`.

See [`.env.example`](../.env.example) for required variables.

### USDC trustlines

Every classic `G...` account that sends **or receives** a tip needs a trustline
to the settlement asset first, and tips are all-or-nothing — one recipient
without a line fails the whole tip with the token's `Error(Contract, #13)`.
`scripts/trustline.sh` adds the line for the identities in `IDENTITIES`,
deriving the classic asset (`USDC:<issuer>`) from `USDC_TOKEN` itself, and
skips accounts that already have one. With `SLUG` set it also checks the jar's
recipients; `--check` reports without changing anything and exits non-zero if
anyone cannot be paid:

```bash
IDENTITIES="tipper alice bob" ./scripts/trustline.sh          # add lines
SLUG=@demo ./scripts/trustline.sh --check                     # report only
```

Testnet USDC is issued by the account encoded in the derived asset name
(`USDC:GBBD47IF6LWK7P7MDEVSCWR7DPUWV3NY3DTQEVFL4NAT4AQH3ZLLFLA5`
on testnet). There is no on-chain claim — fund an account by payment from a
holder (see the usage comment at the top of `scripts/trustline.sh`), after
`stellar fund` covers the XLM reserves.

### Inspecting events

When an indexer misses something, the first question is whether the event was
ever emitted. `scripts/events.sh` computes the topic filters with
`stellar xdr encode --type ScVal` instead of hand-rolled base64 (a wrong
encoding fails loudly, a wrong segment count silently returns nothing — see
the encoding walkthrough in the issues thread #57):

```bash
EVENT=tip SLUG=@demo ./scripts/events.sh   # tips to one jar
EVENT=all ./scripts/events.sh              # every event type, recent window
```

It lists the jar events `jar_crtd`, `splits`, `jar_xfer`, `jar_rnm`, `min_tip`
and `tip`, and the admin events `tk_allow`, `tk_dis`, `tip_hook`, `reg_set`,
`fee_set`, `pause`, `resume`, `adm_xfer` and `upgrade`, one line per event with
ledger, name, jar id and decoded payload, defaulting to a recent ledger window.
The [Events](#events) chapter has a section per event with its topics and data
fields, which is how to read the decoded payload. A `START_LEDGER` outside the
RPC's retention window gets an explanatory error. Sample output is in the
script's usage comment.

## Calling from another contract

`tip` authorizes `from` with `from.require_auth()`, which a calling contract
satisfies automatically — but the per-recipient `transfer(from, …)` calls it
then makes are invoked by `tip_splitter`, not by the caller, so they are not
covered. A contract tipping from its own balance must pre-authorize each
transfer with `env.authorize_as_current_contract`, listing every recipient and
the exact amount, or the tip fails with an auth error.

The amounts to authorize are what `preview_tip(jar_id, caller, amount)`
returns, skipping any `0` entry — a calling contract that is itself a recipient
makes no transfer to itself and keeps its share. When a
[protocol fee](#the-protocol-fee-79) is set, also authorize one transfer of the
fee to `get_admin()`: the fee is `amount - sum(preview_split(jar_id, amount))`.

`examples/tip-forwarder` is a worked example of exactly this — one function
that tips a jar from the contract's own balance — with tests that run it
against the real `TipSplitter` and a test SAC, including the failure mode where
the fee transfer is not authorized. See its
[`README.md`](../examples/tip-forwarder/README.md).

## Troubleshooting

Common failures encountered when building, deploying, or invoking the contract that do not map to contract error codes:

### 1. Missing WebAssembly target during build

**Symptom:**
```text
error: target 'wasm32-unknown-unknown' not found
error: the contract build failed. If it is a missing target, run:
       rustup target add wasm32-unknown-unknown
```
or:
```text
error[E0463]: can't find crate for 'core'
```

**Cause:** The Rust toolchain does not have the compilation target for Soroban WASM installed.

**Fix:** Add the target using `rustup`:
```bash
rustup target add wasm32-unknown-unknown
```

### 2. Recipient without a trustline for the token

**Symptom:**
```text
HostError: Error(Contract, #1)
```
or transaction simulation failure:
```text
txFailed: op_not_authorized / op_no_trustline
```

**Cause:** The Stellar Asset Contract (SAC) requires an existing trustline for custom/non-native assets before an account can receive tokens. If a recipient in a jar split has not established a trustline for the token, direct transfers to that address fail.

**Fix:**
- The recipient must open a trustline for the token's Stellar Asset Contract before receiving:
  ```bash
  stellar contract invoke --id <SAC_CONTRACT_ID> -- trustline --for <RECIPIENT_ADDRESS>
  ```
- Alternatively, if using the tip-splitter contract post-#171, undeliverable shares are automatically escrowed into contract storage. The recipient can withdraw their held funds via `withdraw_held(recipient)` once their trustline is established.

### 3. Unfunded source account

**Symptom:**
```text
error: transaction simulation failed: HostError: Error(Storage, MissingValue)
```
or:
```text
txNO_ACCOUNT: The source account does not exist
```

**Cause:** The invoking account has not been created on the network and holds 0 XLM (below the network reserve).

**Fix:** Fund the account with the minimum reserve:
- On Testnet, use Friendbot:
  ```bash
  curl "https://friendbot.stellar.org?addr=<ACCOUNT_ADDRESS>"
  ```
- On Mainnet, send at least 1–2 XLM from an existing wallet or exchange to establish the account.

### 4. Jar slug mismatch or invalid format

**Symptom:**
```text
HostError: Error(Contract, #3)   # JarNotFound
HostError: Error(Contract, #9)   # InvalidJarId
```

**Cause:** A tip or view was called with a slug that lacks the required leading `@` (producing `InvalidJarId`), uses invalid characters/length, or points to an unregistered jar slug (`JarNotFound`).

**Fix:** Ensure the slug matches `@` followed by 3–32 lowercase alphanumeric characters, dashes, or underscores (`@<slug>`), and verify registration using `get_jar(jar_id)` or `./scripts/jar-info.sh`.


## Transaction cost and recipient count (#55)

A `tip` makes one token transfer per recipient. The cost of a tip therefore
grows with the number of recipients in the jar. A solo jar makes one transfer.
A jar with twenty recipients makes up to twenty.

What adds to the cost of one tip:

- One `transfer` for each recipient with a non-zero share. A tipper who is also
  a recipient is skipped (see [when the tipper is also a recipient](#when-the-tipper-is-also-a-recipient-85)).
- One more `transfer` for the protocol fee, when a fee is set and the tipper is
  not the admin.
- For each recipient who cannot receive the token, one transfer into the
  contract and one persistent write under `Held(recipient)` (#171).
- A `tip` event with one `breakdown` entry per split, so the event grows with
  the recipient count.

What does not grow: the jar totals and the supporter totals are two writes
whatever the recipient count (see [reading tip totals](#reading-tip-totals)).

The tipper's wallet shows one transfer approval per recipient, so a twenty-way
split asks for twenty approvals in one transaction.

**Why the cap is twenty.** `MAX_RECIPIENTS` is a compile-time bound on the
fan-out of one tip. Without it a single tip could issue an unbounded number of
transfers. `tip_many` multiplies the bound by `MAX_BATCH_TIPS` (8), so the
worst case for one batch is 160 transfers (see
[tipping many jars at once](#tipping-many-jars-at-once-84)).

### Worst-case batch budget (#378)

`tip_many` accepts up to `MAX_BATCH_TIPS` (8) jars, each with up to
`MAX_RECIPIENTS` (20) recipients. A worst-case batch settles one tip per jar, so
it writes one ledger entry per recipient whose share moves (a token balance, or
a `Held` entry when the share is escrowed), plus the jar's totals entry and this
supporter's totals entry per jar, plus the sender's balance and the two contract
instances once — `recipients + 2 * jars + 3` writes, in both the paid and the
escrowed branch of the payout.

`tip_many_cost_budget_max_batch_with_full_jars` builds that batch (8 jars × 20
recipients) and asserts the measured resources against Stellar's per-transaction
limits. A batch the contract accepts but the network rejects is unusable, so the
bound is set where the worst case still fits:

| Measure | Worst-case batch (8 × 20) | Network limit (Protocol 30) |
|---------|---------------------------|-----------------------------|
| Read entries | 36 | 200 (`tx_max_disk_read_entries`) |
| Write entries | 179 | 200 (`tx_max_write_ledger_entries`) |
| Read bytes | ≈16 390 | 200 000 (`tx_max_disk_read_bytes`) |
| Write bytes | ≈39 730 | 132 096 (`tx_max_write_bytes`) |
| CPU instructions | ≈50 946 000 | 400 000 000 (`tx_max_instructions`) |
| Memory bytes | ≈12 961 000 | 41 943 040 (`tx_memory_limit`, 40 MiB) |

The write-entry count is the binding one: at the previous bound of 10 jars the
worst case wrote 223 entries, over the 200-entry cap, so a full batch was
accepted by the contract and then rejected by the network. `MAX_BATCH_TIPS` is
now 8, which the test pins (#378). The byte, instruction and memory figures are
the deltas the test prints (`cargo test tip_many_cost_budget -- --nocapture`).

Limits read with `stellar network settings` on mainnet (ledger 65 799 107) and
testnet (ledger 5 706 296), Protocol 30, Stellar CLI 30.0.1; both networks
reported the same numbers. Confirm them again before quoting these.

### Figures

The rows below are not yet measured. Do not quote numbers from this section
until they are filled in.

| Measure | Small split (2 recipients) | Large split (20 recipients) |
|---------|----------------------------|-----------------------------|
| Token transfers per tip (from the code, not measured) | 2 | 20 |
| CPU instructions | to be measured | to be measured |
| Read bytes | to be measured | to be measured |
| Write bytes | to be measured | to be measured |
| Ledger entries read / written | to be measured | to be measured |
| Minimum resource fee (stroops) | to be measured | to be measured |
| `tip` event size (bytes) | to be measured | to be measured |

### Method

1. Deploy the build from `main` to testnet. The testnet deployment listed in
   the README is behind `main`, so do not measure against it.
2. Create two jars: one with two recipients at 5 000 / 5 000 bps, and one with
   twenty recipients at 500 bps each. The last recipient takes any remainder.
3. Give every recipient a trustline to the settlement asset, so the escrow
   path is not measured by accident.
4. Use a supporter who is not on either jar, so no share is skipped.
5. Simulate `tip` for each jar with the same amount. Simulate only, so no
   balances change. Record the cost fields the simulation returns.
6. Repeat each simulation a few times and record the median.
7. Record the date, the ledger, and the Stellar CLI and SDK versions used.

As a cross-check, the test suite can take `env.cost_estimate()` before and
after a tip, as the totals section does. That gives relative deltas, not
testnet figures.

## Storage model and idle jars (#56)

### Where state lives

The contract uses two storage types. The table below lists every key in
`DataKey`, grouped by type.

| Storage | Keys | Extended when |
|---------|------|---------------|
| Instance | `Admin`, `Token`, `AllowedToken(addr)`, `AllowedTokens`, `TipCount`, `TipHook`, `Registrar`, `Paused`, `FeeBps`, `WasmHash`, `SchemaVersion` | `create_jar` and every settled tip. Reads do not extend it. |
| Persistent | `Jar(id)`, `MinTip(id)`, `Stats(id)`, `Supporter(id, addr)` | `Jar` and `MinTip` on every load or store of the jar, reads included. `Stats` and `Supporter` on every tip. |
| Persistent | `MaxTip(id)` | Only `set_max_tip_amount` and `rename_jar`. See the known gap below. |
| Persistent | `Held(addr, token)` | Each tip that escrows a share, and `get_held` while the balance is above zero. |
| Persistent | `Recurring(id)`, `RecurringCount` | Create, update, collect and get for the schedule. Create for the counter. |

Instance storage holds configuration that must not expire ahead of the
contract. Persistent storage holds per-jar and per-address records. The
allowlist is in instance storage for that reason: a silently archived entry
would look like a token that stopped working.

### Idle jars

Persistent entries have a time to live. Each access that finds the entry below
`JAR_TTL_THRESHOLD` (500 000 ledgers) extends it to `JAR_TTL_LEDGERS`
(1 000 000 ledgers). At a 5-second close rate, 1 000 000 ledgers is about 58
days. A jar that nobody reads or tips for about that long is archived.

- Reads count. Any call that loads the jar, such as `get_jar`, `preview_split`
  or `is_recipient`, keeps it alive. A jar that is only viewed does not
  archive.
- A call that touches an archived entry fails with a storage error from the
  host, not with a contract error code. Tips and reads of that jar fail until
  the entry is restored. Treat that failure as a storage problem, not as
  `JarNotFound`.
- To restore an entry, use a restore-footprint operation, then retry. The
  Stellar CLI provides this as `stellar contract restore`.
- An escrowed share has its own `Held` entry. If it archives, restore it before
  calling `withdraw_held`. The funds stay in the contract's token balance until
  then.
- The instance entry is extended only by `create_jar` and by tips. If the
  contract sees neither for about 58 days, the instance can archive, and every
  call fails until it is restored. The instance also holds the Wasm code.

**Known gap: `MaxTip`.** A jar's maximum tip is extended only by
`set_max_tip_amount` and `rename_jar`. Tips and reads do not extend it, even
though every tip reads it. An active jar with a maximum set can therefore
archive. Tips to that jar would then fail until the owner restores the entry or
clears the maximum. The fix belongs with the open issue on extending a jar's
time to live. That issue's number is not given here and should be added.

### What a client should do

- If a read or tip fails with a storage error, check whether the error names an
  archived or expired entry. If it does, restore the entry and retry.
- Keep the two error kinds apart: a contract code such as `JarNotFound` means
  the slug is free; a storage error means the record exists but is archived.
- Do not treat a failed `get_jar` as proof that a jar was deleted.

## Event encoding and `getEvents` filters (#57)

Every event has topics and data. Topics are XDR-encoded `ScVal` values. The
first topic is always the event name, as a `Symbol`. The data is a struct with
named fields, and its first field is `version`.

A filter matches topic segments in order. It must have one segment for each
topic the event publishes. A filter with the wrong number of segments, or with a
segment of the wrong type, returns no events and no error. A quiet filter looks
the same as a quiet contract.

### Topics and data by event

| Event | Topics, in order | Data |
|-------|------------------|------|
| `tk_allow` / `tk_dis` | `(sym)` | `TokenAllowlistEvent { version, admin, token, allowed }` |
| `jar_crtd` | `(sym, jar_id)` | `JarCreatedEvent { version, owner }` |
| `splits` | `(sym, jar_id)` | `SplitsUpdatedEvent { version, count, splits }` |
| `lock` | `(sym, jar_id)` | `JarLockEvent { version, locked }` (emitted by lock and unlock) |
| `jar_pause` | `(sym, jar_id)` | `JarPausedEvent { version, paused }` |
| `jar_xfer` | `(sym, jar_id)` | `JarTransferredEvent { version, previous_owner, new_owner }` |
| `recov_req` | `(sym, jar_id)` | `RecoveryRequestedEvent { version, admin, previous_owner, new_owner, ready_ledger }` (delayed admin jar recovery requested, #371) |
| `recov_can` | `(sym, jar_id)` | `RecoveryCancelledEvent { version, previous_owner, new_owner, caller }` (pending recovery cancelled by owner or admin, #371) |
| `jar_recov` | `(sym, jar_id)` | `JarAdminRecoveredEvent { version, admin, previous_owner, new_owner }` (delayed admin jar recovery executed, #371) |
| `jar_del` | `(sym, jar_id)` | `JarDeletedEvent { version, jar_id }` |
| `jar_rnm` | `(sym, old jar_id)` | `JarRenamedEvent { version, jar_id, new_jar_id }` |
| `fee_held` | `(sym, jar_id)` | `FeeHeldEvent { version, payee, token, amount }` (the protocol fee could not be paid and was escrowed, #226) |
| `min_tip` | `(sym, jar_id)` | `MinTipEvent { version, amount }` |
| `max_tip` | `(sym, jar_id)` | `MaxTipEvent { version, amount }` |
| `tip` | `(sym, jar_id)` | `TipEvent { version, from, amount, fee, message, breakdown, token, seq, reference }` |
| `withdraw` | `(sym, recipient)` | `HeldWithdrawnEvent { version, amount, token }` |
| `wd_to` | `(sym, recipient)` | `HeldWithdrawnToEvent { version, amount, to }` |
| `recr_add` | `(sym, supporter, jar_id)` | `RecurringAddedEvent { version, id, jar_id, amount, period_ledgers, next_due_ledger }` |
| `recr_upd` | `(sym, supporter)` | `RecurringUpdatedEvent { version, id, amount, message }` |
| `recr_del` | `(sym, supporter)` | tuple `(id, cancelled_by)` |
| `adm_xfer` | `(sym)` | `AdminTransferredEvent { version, admin, new_admin }` |
| `pause` / `resume` | `(sym)` | `PauseEvent { version, admin, paused }` |
| `upgrade` | `(sym)` | `UpgradedEvent { version, admin, previous_hash, new_hash }` |
| `migrate` | `(sym)` | `MigratedEvent { version, admin, from_version, to_version }` |
| `tip_hook` | `(sym)` | `TipHookEvent { version, admin, hook }` |
| `reg_set` | `(sym)` | `RegistrarEvent { version, admin, registrar }` |
| `fee_set` | `(sym)` | `FeeEvent { version, admin, fee_bps }` |

Notes on the table:

- `recr_add` has three topics. A creator who wants one jar's schedules filters
  on the third segment. A filter with two segments will not match it.
- `recr_del` is the one event whose data is a tuple, not a named struct.
- `max_tip`, `tip_hook`, `reg_set`, `fee_set` and `recr_upd` are emitted by the
  current build but were not in the earlier list of event names.

### Building a filter for `tip`

A `tip` publishes two topics: the symbol `tip`, then the jar id as a `String`.
The filter therefore has two segments.

- Segment 1, the symbol `tip`: `AAAADwAAAAN0aXAA`
- Segment 2, the jar id:
  - any jar: `*`
  - `@demo`: `AAAADgAAAAVAZGVtbwAAAA==`

A `getEvents` request that follows every tip, across all jars:

```json
{
  "startLedger": "<LEDGER>",
  "filters": [
    {
      "type": "contract",
      "contractIds": ["<TIP_SPLITTER_CONTRACT_ID>"],
      "topics": [["AAAADwAAAAN0aXAA", "*"]]
    }
  ]
}
```

The `*` in the second segment matches any jar id. It matches exactly one
segment. To follow one jar, replace `*` with that jar's encoded string.

Build each segment with `stellar xdr encode --type ScVal`, as
`scripts/events.sh` does, rather than by hand. The two strings above were
checked against the XDR layout (`ScVal` symbol is type 15, `ScVal` string is
type 14). The `*` wildcard and the outer and inner array shape follow the
Soroban RPC convention. They were not run against a live RPC in this document.

### Warnings

- A filter with the wrong segment count returns nothing. A `tip` filter with
  only the symbol segment matches no tips.
- A jar id must be a `String` segment. A `Symbol` segment, or a jar id without
  the leading `@`, matches nothing.
- The testnet deployment listed in the README is behind `main`. Its events may
  not have the shape above. Call [`version()`](#detecting-the-interface-version)
  before decoding.

## Security considerations (#58)

### Custody

- Tips do not sit in the contract. A tip moves funds from the tipper to each
  recipient, and the fee to the admin, in one call.
- One exception: a share that a recipient cannot receive, for example because of
  a missing trustline, is moved into the contract and recorded under
  `Held(recipient)`. The contract holds that balance until the recipient calls
  `withdraw_held`. So the contract is not strictly non-custodial. See
  [the trust implication of escrow](#splitting-rules).
- Only the named recipient can withdraw a held balance. `get_held` reports the
  amount.

### Who can do what

- **Tipper:** authorises its own tip. Nothing else is needed.
- **Anyone:** may call `collect_recurring`. It moves at most the supporter's
  approved amount for one due period, and it fails early with `NotDue`.
- **Jar owner:** splits, locking, pausing, minimum and maximum tips, renaming,
  deleting and transferring the jar. The full list is under
  [owner-only functions](#owner-only-functions).
- **Recipient:** `leave_jar`, `withdraw_held`, and consent when a locked jar's
  shares are reduced.
- **Supporter:** creates, updates and cancels a recurring tip. The jar owner can
  also cancel it.
- **Admin:** the ten admin-gated functions under
  [admin-only functions](#admin-only-functions).

### What the admin can and cannot do

The admin is the address stored at deploy time. Ten functions check it:
`allow_token`, `disallow_token`, `set_tip_hook`, `set_registrar`,
`set_fee_bps`, `transfer_admin`, `pause`, `resume`, `upgrade` and `migrate`.

The admin **can**:

- pause tipping for every jar (`tip`, `tip_with_ref`, `tip_in_token`, `tip_many`);
- set a protocol fee of up to 5% (500 bps), paid to the admin on each tip;
- add or remove tokens from the allowlist;
- point the post-tip hook at a contract, or clear it;
- require a registrar co-signature for new jars;
- transfer the admin role to another address, effective at once, with no
  acceptance step;
- replace the contract code with `upgrade`.

The admin **cannot**:

- move a jar's funds. No function sends a tip or a jar balance to the admin.
  The only transfer out of escrow is `withdraw_held`, and it pays only the
  named recipient;
- edit a jar it does not own. Splits, locks, pauses and ownership check the
  jar owner, and a locked jar also needs each affected recipient;
- change the settlement token after deploy;
- set a fee above 5%;
- stop `withdraw_held` by pausing.

**The upgrade caveat.** `upgrade` replaces the whole contract code. A new build
can read or move anything the contract holds, including held balances. The
statement "the admin cannot move jar funds" describes the code as it is now,
not every future build. The admin key is the contract's root authority for that
reason.

### Other notes

- A recurring tip is pulled from the supporter's token allowance. Revoking the
  allowance, or cancelling the schedule, stops collection. The allowance is the
  ceiling on what any keeper can take.
- `withdraw_held` clears the escrow balance before it transfers, so a repeat
  call cannot withdraw the same amount twice.

### Status

- The contract has not been audited.
- It is for testnet use only. The README lists mainnet as pending an audit.
- The testnet deployment is behind `main`, so this document describes `main`,
  not the deployed build.
### 5. Archived persistent storage entry

**Symptom:**

```text
HostError: Error(Storage, MissingValue)   # or JarNotFound / Stats read as missing after long inactivity
```

When a persistent ledger entry's TTL expires without being bumped, Soroban archives it and subsequent reads treat the entry as absent until restored.

**Storage keys a jar can have:**

- `Jar(jar_id)` — jar owner and split configuration
- `MinTip(jar_id)` — optional per-jar minimum tip floor
- `Stats(jar_id)` — cumulative tip count and volume for the jar
- `Supporter(jar_id, supporter)` — per-supporter tip count and volume against the jar
- `Recurring(id)` — recurring tip schedule associated with a jar
- `Held(jar_id, recipient, token)` — escrowed payout held for a recipient who could not receive at tip time

**Fix:** Restore the archived persistent entry with the Stellar CLI before re-invoking the contract:

```bash
stellar contract restore \
  --id <CONTRACT_ID> \
  --source <ACCOUNT> \
  --network testnet \
  --key '{"vec":[{"symbol":"Jar"},{"symbol":"alice"}]}'
```

