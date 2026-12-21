## The protocol fee (#79)

```rust
set_fee_bps(fee_bps: u32)   // admin only; 0..=500
get_fee_bps() -> u32        // 0 until set
```

Every tip used to go entirely to the jar's recipients, and the contract had no
way to fund the platform running it. A fee taken on-chain is more honest than
one taken off-chain: a tipper can read it before signing.

- **Default 0.** No deployment starts charging on upgrade; the admin opts in.
  The intended configured value is **100 bps (1%)** — Buy Me a Coffee takes 5%
  and Patreon 8–12%, and 1% keeps cross-border micro-tipping viable. Set it
  with `FEE_BPS=100 ./scripts/set-fee.sh`.
- **Capped at 500 bps (5%).** Anything higher is rejected with `FeeTooHigh`, so
  the fee can never be set to swallow a tip.
- **Taken before the split.** `fee = floor(amount * fee_bps / 10_000)` goes to
  the contract admin and `net = amount - fee` is split across the recipients.
  The too-small-to-split guard (`SplitAmountTooSmall`) and the rule that the
  last recipient absorbs rounding dust both apply to `net`, so the recipients'
  total plus the fee equals the tip exactly.

```
fee_bps = 100, splits alice 70%, bob 30%
tip 10 000  -> fee 100, alice 6 930, bob 2 970
tip 10 099  -> fee 100, alice 6 999, bob 3 000   (fee truncates; bob takes the dust)
```

Every preview (`preview_split`, `preview_split_details`, `preview_tip`) reports
post-fee shares, so a client shows the fee as `amount - sum(preview_split)`
without redoing the arithmetic. `get_min_accepted_tip` reports the smallest
*gross* amount whose net still pays every recipient.

The fee applies to `tip`, `tip_with_ref`, `tip_in_token` (in the token tipped),
and `collect_recurring` (drawn from the same allowance, which must still cover
`amount`). Stats and the post-tip hook record the gross `amount`. Two edge
cases follow the self-transfer rule: an admin tipping keeps the fee rather than
paying themselves, and the event then reports `fee = 0` because nothing moved.
A fee transfer the admin cannot receive reverts the tip; the admin can set the
fee to `0` to restore tipping.

`set_fee_bps` emits a `fee_set` event: topic `(symbol "fee_set")`, data
`FeeEvent { version, admin, fee_bps }` — the shared admin event shape.
