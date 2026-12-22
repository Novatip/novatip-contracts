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
[protocol fee](fees.md#the-protocol-fee-79) is set, also authorize one transfer of the
fee to `get_admin()`: the fee is `amount - sum(preview_split(jar_id, amount))`.

`examples/tip-forwarder` is a worked example of exactly this — one function
that tips a jar from the contract's own balance — with tests that run it
against the real `TipSplitter` and a test SAC, including the failure mode where
the fee transfer is not authorized. See its
[`README.md`](../examples/tip-forwarder/README.md).
