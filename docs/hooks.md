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
