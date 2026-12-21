## Deploy & bootstrap

The scripts load `.env` from the repository root themselves — exported
variables win over `.env`, and no manual `source` step is needed. They work
when started from any directory.

```bash
./scripts/deploy.sh        # deploys, writes .contract-id.<NETWORK>
./scripts/create-jar.sh    # registers an example jar
./scripts/set-min-tip.sh   # sets (or clears) a jar's minimum tip
./scripts/transfer-jar.sh  # hands a jar to a new owner
```

See [`.env.example`](../.env.example) for required variables, and the
[README's scripts section](../README.md#scripts) for what each script needs and
how `MIN_TIP=none` reaches `Option::None`.
Once a jar exists:

```bash
./scripts/jar-info.sh                      # read-only: owner, recipients, minimum tip
AMOUNT=100000 ./scripts/jar-info.sh        # ... plus what a tip of that size pays each recipient
./scripts/update-splits.sh                 # replace a jar's splits (signed by the jar owner)
SPLITS='[{"to":"G...A","bps":7000},{"to":"G...B","bps":3000}]' ./scripts/update-splits.sh
```

`jar-info.sh` only simulates — it submits no transactions and pays no fee, and
any `SOURCE` identity works. `update-splits.sh` validates the new splits with
the same checks as `create-jar.sh` (both share `scripts/lib/splits.sh`), prints
the old and new splits side by side, refuses to send when they are unchanged,
and requires `SOURCE` to be the jar's owner before invoking `update_splits`.

See [`.env.example`](../.env.example) for required variables.

### USDC trustlines

Every classic `G...` account that sends **or receives** a tip needs a trustline
to the settlement asset first, and tips are all-or-nothing — one recipient
without a line fails the whole tip with the token's `Error(Contract, #13)`.
`scripts/trustline.sh` adds the line for the identities in `IDENTITIES`,
deriving the classic asset (`USDC:<issuer>`) from `USDC_TOKEN` itself, and
skips accounts that already have one. With `SLUG` set it also checks the jar's
recipients; `--check` reports without changing anything and exits non-zero if
anyone cannot be paid:

```bash
IDENTITIES="tipper alice bob" ./scripts/trustline.sh          # add lines
SLUG=@demo ./scripts/trustline.sh --check                     # report only
```

Testnet USDC is issued by the account encoded in the derived asset name
(`USDC:GBBD47IF6LWK7P7MDEVSCWR7DPUWV3NY3DTQEVFL4NAT4AQH3ZLLFLA5`
on testnet). There is no on-chain claim — fund an account by payment from a
holder (see the usage comment at the top of `scripts/trustline.sh`), after
`stellar fund` covers the XLM reserves.

### Inspecting events

When an indexer misses something, the first question is whether the event was
ever emitted. `scripts/events.sh` computes the topic filters with
`stellar xdr encode --type ScVal` instead of hand-rolled base64 (a wrong
encoding fails loudly, a wrong segment count silently returns nothing — see
the encoding walkthrough in the issues thread #57):

```bash
EVENT=tip SLUG=@demo ./scripts/events.sh   # tips to one jar
EVENT=all ./scripts/events.sh              # every event type, recent window
```

It lists the jar events `jar_crtd`, `splits`, `jar_xfer`, `jar_rnm`, `min_tip`
and `tip`, and the admin events `tk_allow`, `tk_dis`, `tip_hook`, `reg_set`,
`fee_set`, `pause`, `resume`, `adm_xfer` and `upgrade`, one line per event with
ledger, name, jar id and decoded payload, defaulting to a recent ledger window.
The [Events](#events) chapter has a section per event with its topics and data
fields, which is how to read the decoded payload. A `START_LEDGER` outside the
RPC's retention window gets an explanatory error. Sample output is in the
script's usage comment.
