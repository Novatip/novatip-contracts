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
