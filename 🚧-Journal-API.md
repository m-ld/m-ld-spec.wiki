## Requirements

### Garbage Collection & Compaction

- Drop history e.g. for clones with limited storage capacity.
- Fuse contiguous entries according to some strategy (see §Undo).
- Garbage-collect redundant "latest" entries from snapshot (should be 
  automatic).

### Traceability & Auditing

- Timestamped entries
- Signed entries (Assure project)
- Re-signed entries (e.g. fusions)
- State hashes (e.g. e-Invoicing)

### Undo

- Apply entry in reverse
- Track entry positions (ticks)
- Identify local versus remote
- Maybe identify user (undo from another device!)