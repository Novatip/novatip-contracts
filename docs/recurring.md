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
