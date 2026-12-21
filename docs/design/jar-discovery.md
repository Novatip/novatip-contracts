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
