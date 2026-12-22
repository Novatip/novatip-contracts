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
whatever the recipient count (see [reading tip totals](stats.md#reading-tip-totals)).

The tipper's wallet shows one transfer approval per recipient, so a twenty-way
split asks for twenty approvals in one transaction.

**Why the cap is twenty.** `MAX_RECIPIENTS` is a compile-time bound on the
fan-out of one tip. Without it a single tip could issue an unbounded number of
transfers. `tip_many` multiplies the bound by `MAX_BATCH_TIPS` (8), so the
worst case for one batch is 160 transfers (see
[tipping many jars at once](functions.md#tipping-many-jars-at-once-84)).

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
