# Contributing to `novatip-contracts`

Thanks for your interest. The full contribution guide for every Novatip
repository lives in one place:

**[Novatip contributing guide](https://novatip-docs.pages.dev/contributing)**
([source](https://github.com/Novatip/novatip-docs/blob/main/CONTRIBUTING.md))

Read that first. This page only covers what is specific to this repository.

## Quick start

```bash
git clone https://github.com/YOUR_USERNAME/novatip-contracts
cd novatip-contracts
git remote add upstream https://github.com/Novatip/novatip-contracts
git checkout -b fix/short-description
```

Building to wasm needs the target the Stellar CLI uses:

```bash
rustup target add wasm32v1-none
make build
```

`make test` runs natively and does not need it.

### Wasm smoke test

The smoke tests in `src/test/wasm_smoke.rs` run against the compiled wasm
through the client generated from its spec, so a difference between the native
build and the deployed artifact is caught. Build the artifact first — the
module imports it at compile time — then enable the `wasm-test` feature:

```bash
cargo build --target wasm32v1-none --release
cargo test --features wasm-test
```

The first command writes `target/wasm32v1-none/release/tip_splitter.wasm`; the
second fails to compile without it.

## Before you push

Run everything CI checks with one command:

```bash
make ci
```

It runs the format check, clippy, tests, the release wasm build and the wasm
size check, in the same order with the same flags as CI. Right after the
tests it runs `./scripts/check-snapshots.sh`, which fails if `cargo test`
changed or created anything under `contracts/*/test_snapshots/`.

**Commit your test snapshots.** Every test writes a JSON snapshot of the
ledger state and events it produced. Commit the new and changed snapshot
files with your change, so storage and event changes show up in review.
Property tests run from a fixed seed so their snapshots are stable; set
`PROPTEST_RNG_SEED` to explore other cases, but do not commit the snapshots
that run writes. See
[RELEASING.md](./RELEASING.md) for how a contract release is versioned,
tagged and deployed.

## Opening a pull request

- One issue per pull request, opened against `main`
- Reference the issue so it closes on merge: `Closes #123`
- Use [conventional commits](https://novatip-docs.pages.dev/contributing):
  `feat:`, `fix:`, `docs:`, `test:`, `chore:`, `refactor:`

### First contribution walkthrough

For a first change, keep the scope small and make the complete path from
local branch to review visible. For example, a documentation-only change can
clarify one contract behavior in `docs/CONTRACT.md`:

1. Fork this repository, clone your fork, and add the canonical repository as
   the `upstream` remote.
2. Create a branch such as `docs/clarify-tip-events` from `main`.
3. Read the relevant section and make one focused edit. Keep the wording
   consistent with the existing documentation and do not include generated
   files in the same change.
4. Run `cargo fmt --all -- --check`, `cargo test`, and
   `./scripts/check-snapshots.sh`. For a documentation-only change, also run
   `./scripts/check-docs.sh` if it is available in your checkout.
5. Commit with a conventional message, for example
   `docs: clarify tip event handling`, then push the branch to your fork.
6. Open a pull request from your branch to `Novatip/novatip-contracts:main`,
   explain what changed and how it was checked, and reference the issue with
   `Closes #<number>`.

This same workflow applies to code and test contributions; only the focused
file set and validation commands change.

## Reporting security issues

Do not open a public issue. See
[SECURITY.md](https://github.com/Novatip/novatip-docs/blob/main/SECURITY.md).

## Local checks (match CI)

| Check | Command |
| ----- | ------- |
| Format / lint / test | `cargo fmt --all -- --check`, `cargo clippy --all-targets -- -D warnings`, `cargo test` |
| MSRV pin sync (#133) | `make check-msrv` — `rust-toolchain.toml` `channel` and workspace `rust-version` must share major.minor. The crate inherits `rust-version.workspace = true`. |
| Dependency audit (#132) | `cargo deny check` (`cargo install cargo-deny`) — advisories, licenses, bans. See `deny.toml`. |
| Test snapshots (#264) | `cargo test && ./scripts/check-snapshots.sh` — fails when a test changed or created a snapshot that is not committed. |
| Contract size (#131) | `make build && ./scripts/check-wasm-size.sh` — measures the `stellar contract build` artifact. |
| Public interface (#134) | `make interface` to regenerate `contracts/tip-splitter/interface.json`, then `./scripts/check-interface.sh`. **When it changes:** regenerate, add a CHANGELOG entry, and never renumber existing `Error` variants — append only. |

## Required CI checks & PR safety check

`main` only accepts a pull request when both required checks pass:

- **`build-test`**: runs formatting (`cargo fmt --all -- --check`), clippy (`cargo clippy --all-targets -- -D warnings`), unit tests (`cargo test`), wasm build & size check, MSRV sync, doc checks, and interface checks.
- **`PR safety check`**: flags risky changes for extra maintainer review — including changes under `.github/`, `build.rs`, `scripts/`, new binaries, hidden Unicode characters, very long lines, and commits credited to someone else. A flagged change is not necessarily wrong; it simply requires a maintainer to review and approve the exception before merge.

Both checks are merge gates. A pull request that fails **`build-test`** or
**`PR safety check`** will not be merged. The safety check may report a
legitimate, intentional change, but it must be reviewed and approved by a
maintainer before merge; contributors must not bypass or disable the check.
