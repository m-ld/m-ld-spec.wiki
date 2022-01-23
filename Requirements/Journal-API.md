## Requirements

Candidate ideas – to be validated against use-cases.

### Garbage Collection & Compaction

The API should support application-specific storage management of the journal,
either by direct calls or by deploying a pre-packaged "clerk"
implementation.

- Drop history e.g. for clones with limited storage capacity.
  - Measure journal storage consumption
- Compress (fuse) contiguous entries according to some strategy
  - see §Undo & §Version Control
- Garbage-collect redundant "latest" entries from snapshot
  - should be automatic

### Traceability & Auditing

See [Security Project: Traceability](https://github.com/m-ld/m-ld-security-spec/blob/main/design/traceability.md)

- Timestamped entries
- Signed entries (Assure project)
- Re-signed entries (e.g. after compression)
- Convergent state hashes that can be signed
  - e.g. e-Invoicing
  - see §Version Control

### Undo

- Apply entries in reverse
- Track entry positions (ticks)
- Identify local versus remote entries (local can be undone)
- Maybe identify user (undo from another device!)
- Journal compression only between undo points
  - could get progressively more aggressive as entries get older, to save
    storage

### Version Control

- Rewind to historical state (not Undo)
  - Allows e.g. tentative rev-up to latest, but fork if it's a mess (see also [#55](https://github.com/m-ld/m-ld-spec/issues/55))
- Mark interesting states (versions/**tags**)
- Proactive tagging based on application semantics
  - e.g. to prevent compression of history across a potential tag (see §Undo)
- Branching/rebasing