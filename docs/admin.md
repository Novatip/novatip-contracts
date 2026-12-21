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
