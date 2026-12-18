# Tip Splitter threat model

This page describes the security boundary of the on-chain tip_splitter
contract. It is a compact review model, not a promise that the contract or its
integrations are free of defects.

## Assets

- Tip tokens while they move through the contract.
- Held balances owed to recipients whose transfer could not complete.
- Jar ownership, recipient splits, limits, pause state, and recurring schedules.
- The admin role and the deployed Wasm code.
- Event data used by indexers to reconstruct jars and tip history.

## Trust boundaries

The contract does not trust callers, jar owners, recipients, token contracts,
registrars, hooks, indexers, or off-chain scripts by default. Soroban
authorization is checked at each privileged entry point. The contract trusts
the configured admin for emergency and configuration actions, and trusts the
token contract to implement the token interface.

Off-chain services are outside the contract atomicity boundary. They must
validate events and handle duplicate delivery, missing history, and stale
deployments. A UI or indexer must not treat an event alone as proof that a
caller was authorized; it should use the transaction result and current state.

## Main threats and mitigations

| Threat | Mitigation |
| --- | --- |
| Unauthorized caller changes a jar | Owner and recipient authorizations are required by the relevant entry point. |
| Compromised owner cuts a collaborator's locked share | Locked split changes require affected recipients; unreachable recipients use the delayed removal flow. |
| Lost owner key strands a jar | The admin can call admin_recover_jar; this is an explicit trusted-admin recovery path and emits jar_recov. |
| Invalid or oversized tip | Amount, message, recipient-count, split, batch, and configured min/max checks run before settlement. |
| Recipient cannot receive a share | The share is stored under Held(recipient, token) for later withdrawal; other recipients can still be paid. |
| Admin key is compromised | transfer_admin requires the proposed administrator's authorization. Operators should isolate and rotate the admin key. |
| Malicious upgrade changes guarantees | upgrade can replace Wasm and therefore overrides the old code's guarantees. Treat the admin and Wasm hash as high-value controls and review upgrade commits. |
| Storage expires or is archived | Persistent entries use explicit TTL policies and reads/writes renew them; operators must restore archived entries before use. |
| Indexer trusts stale or incomplete data | Rebuild state from events and current reads, pin contract id and network, and compare the deployed interface with the repository interface. |

## Operational assumptions

Keep the admin identity offline or in a narrowly controlled signer, require
review for upgrades and allowlist changes, monitor jar_recov, upgrade, adm_xfer,
pause, and token-policy events, and verify network and contract id before
running scripts. admin_recover_jar is a deliberate admin trust decision, not a
permissionless or owner-recovery mechanism.
