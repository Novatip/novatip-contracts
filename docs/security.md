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

