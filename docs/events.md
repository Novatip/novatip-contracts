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

### Configuration and lifecycle payloads

- **`max_tip`** — topics `(sym, jar_id)`; data `MaxTipEvent { version, amount }`.
  Published by `set_max_tip_amount`; `amount` is the new per-jar ceiling, or
  `None` when the ceiling is cleared.
- **`fee_rcpt`** — topics `(sym)`; data `FeeRecipientEvent { version, admin,
  recipient }`. Published by `set_fee_recipient`; `recipient` is the configured
  payee, or `None` when fees are sent to the admin.
- **`fee_held`** — topics `(sym, jar_id)`; data `FeeHeldEvent { version, payee,
  token, amount }`. Published when the configured fee payee cannot receive the
  fee and the amount is escrowed for later withdrawal.
- **`wd_to`** — topics `(sym, recipient)`; data `HeldWithdrawnToEvent { version,
  amount, token, to }`. Published by `withdraw_held_to` after held funds are
  paid to the destination address.
- **`recr_upd`** — topics `(sym, supporter)`; data `RecurringUpdatedEvent {
  version, id, amount, message }`. Published by `update_recurring` after the
  schedule's amount or message changes.
- **`migrate`** — topics `(sym)`; data `MigratedEvent { version, admin,
  from_version, to_version }`. Published after a successful one-time interface
  migration.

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
  not have the shape above. Call [`version()`](interface.md#detecting-the-interface-version)
  before decoding.
