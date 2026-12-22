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

### Restricting a jar to the default token

A jar owner who can only off-ramp the default token can decline other
allowlisted assets for that jar. The owner signs this call; the contract
admin's allowlist remains unchanged:

```bash
stellar contract invoke --id "$CONTRACT_ID" --network testnet --source "$OWNER" -- \
  set_jar_tokens_default_only --jar_id '@myjar' --default_only true
```

Pass `false` to accept other allowlisted tokens again. Check the setting
with `get_jar_tokens_default_only` or the `default_token_only` field of
`get_jar_info`. A tip page should use that field to offer only the default
token. If a supporter still calls `tip_in_token` with another token, the
call fails before any transfer. The Stellar CLI prints the contract code as:

```json
{ "error": { "contract": 43 } }
```

The code is `NonDefaultToken` (43); Soroban host diagnostics may also render it
as `Error(Contract, #43)`. A tip page should map code 43 to a message such "This jar accepts only the default token" and offer the asset
returned by `get_token()` instead. A default-token `tip` still works.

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
