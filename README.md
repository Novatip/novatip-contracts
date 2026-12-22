# novatip-contracts

Soroban smart contracts for **Novatip** — tap-to-tip any creator in seconds, with
tips split across collaborators on-chain and settled in USDC on Stellar.

This repository holds the on-chain core. The backend (`novatip-backend`), web app
(`novatip-web`), shared SDK (`novatip-sdk`), and docs (`novatip-docs`) live in
separate repositories under the same organization.

## Contracts

| Contract | Status | Purpose |
|----------|--------|---------|
| `tip-splitter` | ✅ live on testnet (see [Network Deployments](#network-deployments)) | Receives a tip and splits it across recipients by basis points |
| `supporter-badge` | planned | Non-transferable badge minted to supporters |

See [contract documentation](./docs/README.md) for the full `tip-splitter` interface.

## Quick start

```bash
# Requires Stellar CLI 27.1.0 or newer (`stellar version`)
# One-time: the Stellar CLI builds contracts for this target
rustup target add wasm32v1-none

# Build all contracts to wasm
make build

# Run the test suite
make test
```

> Without the target installed, `make build` fails with `can't find crate for
> core` — the CLI moved from `wasm32-unknown-unknown` to `wasm32v1-none`.
> `make test` runs natively and works either way.

## Scripts

Everything under [`scripts/`](./scripts) reads the same environment variables
(see [`.env.example`](./.env.example)) and signs with a configured Stellar CLI
identity. `CONTRACT_ID` is optional for every script that needs it: it falls
back to the `.contract-id.<NETWORK>` file `deploy.sh` writes.

Load your environment once per shell, then run whichever script you need:

```bash
set -a; source .env; set +a

./scripts/deploy.sh          # build (optimized), deploy; writes .contract-id.<NETWORK>
./scripts/create-jar.sh      # register a jar (RECIPIENT or SPLITS)
./scripts/tip.sh             # send AMOUNT of the jar's token to every recipient
./scripts/transfer-jar.sh    # hand a jar to NEW_OWNER
./scripts/set-min-tip.sh     # set a jar's minimum tip, or clear it
./scripts/set-max-tip.sh     # set a jar's maximum tip, or clear it
./scripts/set-fee.sh         # set the protocol fee (default 100 bps = 1%)
./scripts/fee-recipient.sh   # set or clear the protocol fee recipient
./scripts/token-policy.sh    # inspect or set a jar's default-token-only flag
./scripts/set-hook.sh        # set or clear the post-tip hook contract
./scripts/set-registrar.sh   # set or clear the jar-creation registrar
./scripts/pause-jar.sh       # pause or resume tipping (PAUSED=true|false)
./scripts/lock-splits.sh     # lock splits, or print the multisigner unlock flow
./scripts/leave-jar.sh       # remove SOURCE from a jar's recipient splits
./scripts/recipient-removal.sh # request, cancel, execute or inspect recovery
./scripts/change-recipient.sh # replace SOURCE with NEW_RECIPIENT in a jar
./scripts/rename-jar.sh      # rename a jar (SLUG -> NEW_SLUG)
./scripts/delete-jar.sh      # delete a jar after typing its slug to confirm
./scripts/recurring.sh       # create, show, cancel or collect recurring tips
./scripts/holders.sh         # list recipients with non-zero held balances
./scripts/jar-info.sh        # inspect a jar and its held recipient balances
./scripts/keeper.sh          # collect every due recurring tip (cron-safe)
./scripts/upgrade.sh         # upload a wasm and upgrade the deployed contract
./scripts/migrate.sh         # run the post-upgrade storage migration
./scripts/recover-jar.sh     # reassign a jar after its owner key is lost
./scripts/withdraw-held.sh   # release held balances for one or every token
./scripts/allowlist.sh       # allow, disallow or check a token (ACTION=...)
./scripts/pause-contract.sh  # pause, resume or inspect contract tipping
./scripts/transfer-admin.sh  # hand admin control to a verified account
./scripts/check-events.sh    # verify events.sh covers every contract topic
./scripts/tip-many.sh        # send one batch of tips
./scripts/jar-info.sh        # inspect a jar and held balances
./scripts/events.sh          # inspect contract events
./scripts/update-splits.sh   # replace a jar's recipient splits
./scripts/trustline.sh       # create or inspect a token trustline
./scripts/verify-deployment.sh # compare a deployment with this checkout
```

| Script | Needs | Notes |
|--------|-------|-------|
| `deploy.sh` | `NETWORK`, `SOURCE`, `ADMIN`, `USDC_TOKEN` | Prints and saves the deployed contract id to `.contract-id.<NETWORK>` |
| `create-jar.sh` | `NETWORK`, `SOURCE`, `OWNER`, `SLUG`, and `RECIPIENT` or `SPLITS` | `SPLITS` is validated locally (1–20 recipients, bps summing to 10000) before any call |
| `tip.sh` | `NETWORK`, `SOURCE`, `JAR_ID`, `AMOUNT`, and optionally `FROM`, `MESSAGE`, `REFERENCE`, `TOKEN` | `tip` takes the tipper and the message text as arguments; `FROM` defaults to `SOURCE` (only the submitting identity can sign) and `MESSAGE` to a placeholder, since the CLI rejects an empty message. `REFERENCE` (64 hex chars) routes via `tip_with_ref`, and `TOKEN` (`C...`) routes via `tip_in_token` |
| `transfer-jar.sh` | `NETWORK`, `SOURCE`, `SLUG`, `NEW_OWNER` | Reads and prints the jar's current owner first, so a wrong `SOURCE` or contract is visible before the hand-over |
| `jar-info.sh` | `NETWORK`, `SOURCE`, `SLUG`, and optionally `AMOUNT` | Uses `get_jar_info` for the core view, prints limits/state/pending removal, and lists non-zero held balances per recipient and allowed token |
| `set-min-tip.sh` | `NETWORK`, `SOURCE`, `SLUG`, and optionally `MIN_TIP` | `MIN_TIP` is a positive integer in the token's smallest unit. Unset or `none` **clears** the minimum — which means invoking without the `--min_amount` flag at all, the only way to send `Option::None`. Zero, negative and non-numeric values are rejected locally |
| `set-max-tip.sh` | `NETWORK`, `SOURCE`, `SLUG`, and optionally `MAX_TIP` | Sets or clears the maximum, rejects non-positive/non-integer values, and refuses a maximum below the current minimum before signing |
| `set-fee.sh` | `NETWORK`, `SOURCE` (the contract admin), and optionally `FEE_BPS` | Sets the protocol fee taken from every tip before the split. `FEE_BPS` defaults to `100` (1%); `0` turns the fee off; above `500` (5%) is rejected locally and by the contract. Reads the value back |
| `fee-recipient.sh` | `NETWORK`, `SOURCE` (the contract admin), and optionally `FEE_RECIPIENT` | Sets or clears the fee recipient, names the admin when clearing, and warns when the recipient lacks the default token trustline |
| `token-policy.sh` | `NETWORK`, `SOURCE`, `SLUG`, `DEFAULT_ONLY=true|false|status` | Prints the flag and allowed tokens before and after a change; `status` is read-only |
| `set-hook.sh` | `NETWORK`, `SOURCE` (the contract admin), and optionally `HOOK` | Sets the post-tip hook contract (`C...`) or clears it when `HOOK` is unset or `none` (omitting `--hook` to pass `Option::None`). Reads `get_tip_hook` back |
| `set-registrar.sh` | `NETWORK`, `SOURCE` (the contract admin), and optionally `REGISTRAR` | Sets the jar registrar (`G...` or `C...`) or clears it when `REGISTRAR` is unset or `none` (omitting `--registrar` to pass `Option::None`). Reads `get_registrar` back |
| `pause-jar.sh` | `NETWORK`, `SOURCE` (the jar owner), `SLUG`, `PAUSED=true|false` | Pauses or resumes tipping and reads the resulting state back |
| `lock-splits.sh` | `NETWORK`, `SOURCE` (the jar owner), `SLUG`, `ACTION=lock|unlock` | Locks splits and verifies the state. Unlock requires the owner and every current recipient to sign; `ACTION=unlock` prints build, signing, and submission instructions without submitting an incomplete transaction |
| `leave-jar.sh` | `NETWORK`, `SOURCE` (the recipient), `SLUG`, and optionally `RECIPIENT` | Defaults `RECIPIENT` to the source identity address, checks membership, and prints splits before and after leaving |
| `recipient-removal.sh` | `NETWORK`, `SOURCE`, `SLUG`, `ACTION=request|cancel|execute|status` | Manages the delayed locked-jar recovery flow; status shows recipient, ready ledger, current ledger and remaining ledgers, while execute refuses early |
| `change-recipient.sh` | `NETWORK`, `SOURCE` (the old recipient), `SLUG`, `NEW_RECIPIENT` | Resolves the new identity, refuses missing/non-member/duplicate recipients before signing, and prints splits before and after |
| `rename-jar.sh` | `NETWORK`, `SOURCE` (the jar owner), `SLUG`, `NEW_SLUG` | Validates `NEW_SLUG` with the contract's canonical slug rule, fails early if it is taken, and reads the jar back under the new slug |
| `delete-jar.sh` | `NETWORK`, `SOURCE` (the jar owner), `SLUG`, and optionally `YES=1` | Prints the jar and its totals, requires typing the slug to confirm (skipped with `YES=1`), deletes it, and confirms `jar_exists` is false |
| `recurring.sh` | `NETWORK`, `SOURCE`, and a subcommand: `create` (`SLUG`, `AMOUNT`, `PERIOD_LEDGERS`), `show` / `cancel` / `collect` (`ID`) | `create` prints the token `approve` command with the tip splitter as spender and an expiration ledger; `collect` explains `NotDue` with the schedule's next due ledger; every call validates input locally and reads the result back |
| `holders.sh` | `NETWORK`, `SOURCE`, and optionally `START_LEDGER`, `END_LEDGER`, `WINDOW`, `PAGE_SIZE` | Pages the event window, finds recipients in held-tip and `fee_held` events, and reports non-zero held balances for every allowed token |
| `tip-many.sh` | `NETWORK`, `SOURCE`, and `TIPS` or `BATCH_FILE` | Accepts the existing JSON batch or CSV rows `slug,amount,message,reference`; validates every CSV row and the deployed `max_batch_tips` before sending anything |
| `keeper.sh` | `NETWORK`, `SOURCE`, and `CONTRACT_ID` (or `.contract-id.<NETWORK>`) | Cron-safe scan of `recr_add` events, excluding `recr_del`, and collection of every due schedule. `NotDue`, `JarPaused`, and `JarChanged` are logged per schedule and do not stop the run |
| `upgrade.sh` | `NETWORK`, `SOURCE` (the contract admin), and optionally `WASM`, `CONFIRM_MAINNET=1` | Builds this checkout or takes `WASM`, uploads it, checks the returned hash, requires a typed confirmation on mainnet, calls `upgrade`, verifies the deployed wasm hash, and prints `version()` before and after |
| `withdraw-held.sh` | `NETWORK`, `SOURCE` (the recipient), `RECIPIENT`, and optionally `TOKEN`, `TO`, or legacy `USDC_TOKEN` | Without `TOKEN`, lists non-zero held balances for every allowed token. With `TO`, uses `withdraw_held_to` for the default token and reads the balance back |
| `recover-jar.sh` | `NETWORK`, `SOURCE`, `SLUG`, `ACTION=request|cancel|execute|status`, `NEW_OWNER` for request | Manages the delayed admin jar-recovery flow (#371): `request` (admin) announces and prints `recov_req`, `cancel` lets the current owner or admin withdraw it, `execute` (admin) refuses early and completes after the delay, and `status` shows owner, new owner, ready ledger and remaining ledgers. Blocks mainnet without `CONFIRM_MAINNET=1`. |
| `migrate.sh` | `NETWORK`, `SOURCE` (admin) | Runs the idempotent post-upgrade migration and prints its event |
| `allowlist.sh` | `NETWORK`, `SOURCE` (the contract admin), `TOKEN`, `ACTION=allow|disallow|check` | Refuses to disallow the default token locally (`CannotDisallowDefault`), and reads `is_token_allowed` back after allow/disallow |
| `pause-contract.sh` | `NETWORK`, `SOURCE` (the contract admin), `ACTION=pause|resume|status` | Prints `is_paused` before and after the call and reminds the operator which tip entry points are blocked |
| `transfer-admin.sh` | `NETWORK`, `SOURCE` (the current admin), `NEW_ADMIN` | Resolves `NEW_ADMIN` via `stellar keys` and Horizon, requires typing the address unless `YES=1`, and reads `get_admin` back after the transfer |

`ACTION` is shared by `lock-splits.sh`, `allowlist.sh` and `pause-contract.sh`;
set it per invocation rather than relying on one value in `.env`.

All user-facing scripts accept `-h`/`--help`. Missing required environment
variables print the same usage hint before the error.
Set `DRY_RUN=1` on any script invocation to print each contract invocation and
simulate it with `--send=no` before broadcasting.

`set-min-tip.sh` reads the value back afterwards, since the CLI prints nothing
on success and clearing a jar that already had no floor is a silent no-op.

`recurring.sh update` requires `ID` and at least one of `AMOUNT` or `MESSAGE`,
then prints the schedule before and after the update.

### Create and read a multi-recipient jar on testnet

This example uses the currently deployed testnet contract, which supports
`create_jar` and `get_jar`. Use a funded testnet identity, choose a jar slug
that is not already taken, and replace the two recipient addresses with valid
testnet accounts. The recipient shares must add up to exactly 10,000 basis
points (100%): Alice receives 65% and Bob receives 35%.

```bash
CONTRACT_ID=CCKPD2MPAYQYCL7QJKUMJHTEJWNHSIP7BZYIZBRO3C4DM4VHZKL6VBRL
SOURCE=your-funded-testnet-identity
OWNER=$(stellar keys address "$SOURCE")
ALICE=G... # replace with Alice's testnet address
BOB=G...   # replace with Bob's testnet address
SLUG=@multi-split-demo # choose an unused slug
SPLITS="[{\"to\":\"$ALICE\",\"bps\":6500},{\"to\":\"$BOB\",\"bps\":3500}]"

stellar contract invoke --id "$CONTRACT_ID" --source "$SOURCE" --network testnet -- \
  create_jar --owner "$OWNER" --jar_id "$SLUG" --splits "$SPLITS"

stellar contract invoke --id "$CONTRACT_ID" --source "$SOURCE" --network testnet -- \
  get_jar --jar_id "$SLUG"
```

The read returns the stored owner and two splits in order: Alice at `6500` bps
and Bob at `3500` bps, with `locked: false` and `paused: false` for a newly
created jar. The contract validates the 10,000-bps total when creating the jar.

## Tech

- [Rust](https://www.rust-lang.org/) + [Soroban SDK](https://developers.stellar.org/docs/build/smart-contracts)
- [Stellar CLI](https://developers.stellar.org/docs/tools/cli) 27.1.0+ for build & deploy
- Tips settle in **USDC** (Stellar Asset Contract)

## Network Deployments

| Network | Contract ID | Source Commit | Status |
|---------|-------------|---------------|--------|
| Testnet | [`CCKPD2MPAYQYCL7QJKUMJHTEJWNHSIP7BZYIZBRO3C4DM4VHZKL6VBRL`](https://stellar.expert/explorer/testnet/contract/CCKPD2MPAYQYCL7QJKUMJHTEJWNHSIP7BZYIZBRO3C4DM4VHZKL6VBRL) | pre-`main` (older interface) | live, behind `main` |
| Mainnet | coming soon | — | pending audit |

> **Testnet deployment is behind `main`.** Its deployed interface predates most
> of the functions and event payloads documented in
> [contract documentation](./docs/README.md), including `version()` (calling
> `version()` against the testnet contract fails because the function does not
> exist on that deployment).
>
> Instead of relying on a static function count or missing-function list, compare
> the live testnet contract with [contract documentation](./docs/README.md) (or a
> local build's [`contracts/tip-splitter/interface.json`](./contracts/tip-splitter/interface.json))
> directly:
> ```bash
> stellar contract info interface --id CCKPD2MPAYQYCL7QJKUMJHTEJWNHSIP7BZYIZBRO3C4DM4VHZKL6VBRL --network testnet
> stellar contract info meta --id CCKPD2MPAYQYCL7QJKUMJHTEJWNHSIP7BZYIZBRO3C4DM4VHZKL6VBRL --network testnet
> ```
>
> To verify a deployment matches a local build, run
> `./scripts/verify-deployment.sh` (see issue #128).

The testnet deployment settles in the testnet USDC SAC below. The `@demo` jar
mentioned in earlier revisions may no longer be present — verify with
`get_jar` before relying on it.

USDC Stellar Asset Contract addresses:

| Network | USDC SAC |
|---------|----------|
| Testnet | `CBIELTK6YBZJU5UP2WWQEUCYKLPU6AUNZ2BQ4WWFEIE3USCIHMXQDAMA` |
| Mainnet | `CCW67TSZV3SSS2HXMBQ5JFGCKJNXKZM7UQUWUZPUTHXSTZLEO7SJMI75` |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for a full history of changes.

## License

MIT — see [LICENSE](./LICENSE).
