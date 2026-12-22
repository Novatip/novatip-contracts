## Storage model and idle jars (#56)

### Where state lives

The contract uses two storage types. The table below lists every key in
`DataKey`, grouped by type.

| Storage | Keys | Extended when |
|---------|------|---------------|
| Instance | `Admin`, `Token`, `AllowedToken(addr)`, `AllowedTokens`, `TipCount`, `TipHook`, `Registrar`, `Paused`, `FeeBps`, `WasmHash`, `SchemaVersion` | `create_jar` and every settled tip. Reads do not extend it. |
| Persistent | `Jar(id)`, `MinTip(id)`, `Stats(id)`, `Supporter(id, addr)` | `Jar` and `MinTip` on every load or store of the jar, reads included. `Stats` and `Supporter` on every tip. |
| Persistent | `MaxTip(id)` | Only `set_max_tip_amount` and `rename_jar`. See the known gap below. |
| Persistent | `Held(addr, token)` | Each tip that escrows a share, and `get_held` while the balance is above zero. |
| Persistent | `Recurring(id)`, `RecurringCount` | Create, update, collect and get for the schedule. Create for the counter. |

Instance storage holds configuration that must not expire ahead of the
contract. Persistent storage holds per-jar and per-address records. The
allowlist is in instance storage for that reason: a silently archived entry
would look like a token that stopped working.

### Idle jars

Persistent entries have a time to live. Each access that finds the entry below
`JAR_TTL_THRESHOLD` (500 000 ledgers) extends it to `JAR_TTL_LEDGERS`
(1 000 000 ledgers). At a 5-second close rate, 1 000 000 ledgers is about 58
days. A jar that nobody reads or tips for about that long is archived.

- Reads count. Any call that loads the jar, such as `get_jar`, `preview_split`
  or `is_recipient`, keeps it alive. A jar that is only viewed does not
  archive.
- A call that touches an archived entry fails with a storage error from the
  host, not with a contract error code. Tips and reads of that jar fail until
  the entry is restored. Treat that failure as a storage problem, not as
  `JarNotFound`.
- To restore an entry, use a restore-footprint operation, then retry. The
  Stellar CLI provides this as `stellar contract restore`.
- An escrowed share has its own `Held` entry. If it archives, restore it before
  calling `withdraw_held`. The funds stay in the contract's token balance until
  then.
- The instance entry is extended only by `create_jar` and by tips. If the
  contract sees neither for about 58 days, the instance can archive, and every
  call fails until it is restored. The instance also holds the Wasm code.

**Known gap: `MaxTip`.** A jar's maximum tip is extended only by
`set_max_tip_amount` and `rename_jar`. Tips and reads do not extend it, even
though every tip reads it. An active jar with a maximum set can therefore
archive. Tips to that jar would then fail until the owner restores the entry or
clears the maximum. The fix belongs with the open issue on extending a jar's
time to live. That issue's number is not given here and should be added.

### What a client should do

- If a read or tip fails with a storage error, check whether the error names an
  archived or expired entry. If it does, restore the entry and retry.
- Keep the two error kinds apart: a contract code such as `JarNotFound` means
  the slug is free; a storage error means the record exists but is archived.
- Do not treat a failed `get_jar` as proof that a jar was deleted.
