## Recipient operations

Recipients can manage only their own participation and held funds; they do not
need the jar owner for these operations.

### Change recipient

Call `change_recipient(jar_id, old, new)` from the `old` recipient address.
The contract replaces that address in place, preserving its basis-point share,
position, and the jar's lock. The new address must not already be a recipient
and must be a valid account address. Read the jar before and after the call to
confirm the split changed as intended.

**Pending removals.** If the owner had announced the removal of `old` with
`request_recipient_removal`, that request cannot survive the change — it is only
executable while the jar's splits still equal the ones it snapshotted, and the
change rewrites them. Rather than leave the announcement dangling in storage
(where `execute_recipient_removal` would reject it as `RemovalNotRequested`
while `cancel_recipient_removal` still accepted `old` as its canceller), the
contract drops the request and publishes `rm_cancel` naming `old` and the
cancelling caller. A removal that names a *different* recipient is unaffected
and stays pending. Announce the removal again if `new` still needs to be
removed (#379).

### Leave a jar

Call `leave_jar(jar_id, recipient)` from the recipient address. The recipient
is removed and its share is added to the last remaining split, keeping the
total at 10,000 basis points. A sole recipient cannot leave. Check membership
first with `is_recipient`; the call fails with `NotRecipient` when the address
is not present.

### Withdraw held funds

When a recipient could not receive a past tip because the token trustline was
missing, the share is held by the contract. Read it with
`get_held(recipient, token)`. After the recipient can receive that token, call
`withdraw_held(recipient, token)` from the recipient address. The balance is
paid only for that token and the call fails with `NothingHeld` when it is zero.

### Withdraw held funds to another address

If the original recipient cannot receive the token again, call
`withdraw_held_to(recipient, token, to)` from the original recipient address. This
uses the default token and pays `to`; the destination cannot be the contract
or token address. Confirm the held balance and destination before signing.

**How a client should use it.** Treat an unrecognised number as "newer than I
was built for", not as an error. Every field a lower version documented still
exists at a higher one — changes are appended — so the safe response is to read
what you know and ignore the rest. Refusing to connect on a version you have
not seen would turn a future additive release into an outage.

`version()` is per-contract feature detection. It complements the per-event
schema version proposed in #83 rather than replacing it: that answers "what
shape is this record", this answers "what build is this deployment".
