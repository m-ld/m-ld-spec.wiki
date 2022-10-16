# ⚠️ implemented in m-ld-js [v0.7](https://github.com/m-ld/m-ld-js/blob/edge/CHANGELOG.md#v07)

Fused updates ('fusions') for journaling.

- IFF causal history of updates do not change. 
- Fusions are for one process ID.
- Cannot split a fusion (no intermediate state).

Note, drop `'@type': 'rdf:Statement'` from reifications.

PROBLEM: Fusion algorithm is expensive.
- For single editor, a fully-fused journal tail and latest op both have _all 
  data_.
- Push fusions to background? Garbage compactor walks the journal, fusing
  according to a strategy. Same as garbage collector?
- 'Latest operations' must be available for rev-up (and so, included in
  snapshot), but don't actually need to be fused (although fusion on 
  snapshot generation may be no more costly than sending un-fused).

## Form
```typescript
// Same as version 1 encoding
[{
  delete: [],
  insert: [{ '@id': 'fred', name: 'F', age: 40 }],
  time: [1] // => TID '04E1'
}, {
  delete: [{ '@id': '_:b1', s: 'fred', p: 'name', o: 'F', tid: '04E1' }],
  insert: [{ '@id': 'fred', name: 'Fr' }],
  time: [2] // => TID '7002'
}]
```
⇒
```typescript
// Version 2 encoding with 'fused' flag, implies reified inserts
[{
  delete: [
    // No { '@id': '_:b1', s: 'fred', p: 'name', o: 'F', tid: '04E1' }
  ],
  insert: [ // Reified for TIDs => version 2 encoding
    { '@id': '_:b1', s: 'fred', p: 'age', o: 40, tid: '04E1' },
    { '@id': '_:b2', s: 'fred', p: 'name', o: 'Fr', tid: '7002' }
    // No { '@id': '_:b2', s: 'fred', p: 'name', o: 'F', tid: '04E1' }
  ],
  // Covered entry times will be sequential because causally contiguous
  from: 1,
  time: [2]
}]
```

## Rev-Ups
Need to answer a rev-up from an intermediate tick.
- Answer must be the spanning fusion, because intermediates are not available.
- If revving-up from within a hypothetical fusion, the answer could be an
  intersecting but not subset fusion (due to a third-party message).

⇒ Require fusion-cut operator to remove redundant parts of an incoming rev-up.

e.g. See above, if revving-up from 1, must delete *all* triples inserted by
[1,2). Such inserts will be found in *my* journal.

Worst case: I have a snapshot from someone who was in the middle of (what will
eventually be) a fusion. I restart, ask for rev-up, and get the fusion. No-one
can tell me what I need to delete from intermediate ticks in the fusion. Same
for any journal truncation.

Solution: Keep any entry that *could* be fused by its source. That is, all messages
from a source (possibly fused) *since that source last saw anyone else's
message*. Could be from genesis if only one clone is active. But if so, everyone
else will be fusing its updates. Pathology requires that it is broadcasting but
not receiving.

In order to cut, we have to maintain a mapping `process-id -> last-visible-op`.
- last-visible-op is fusion of latest from that process.
- The mapping is for CRDT integrity, cannot be truncated with the journal.
- The mapping must be included with a snapshot.

### Implementing mapping
`process-id` doesn't exist because processes fork. A zeroed-out time doesn't
identify a process because a fusion can span a fork, e.g. `[]` fuses with both
`[0,[1]]` and `[[1],0]` (although in practice a new clone does not have the prev
op to fuse with).

Note: when forking, the clock is re-wound to last external tick. So, no-one can
ever see e.g. `[]`, `[1]`, (`[[1],0]`), `[[2],0]` externally. Must have
- `[]`, (`[[],0]`), `[[1],0]`, `[[2],0]` or
- `[]`, `[1]`, (`[1,[],0]`), `[1,[1],0]`.

So, index by TID (time hash).

Hashing (and equality) rules, accounting for forks:
- `hash([]) == hash([[],0]) == hash([0,[]])`
- `hash([1]) == hash([1,[],0]) == hash([1,0,[]])`

- This means hashes are not useful for internal ticks (document)
- Future-proofing should also allow for clock merges

Then, for a fusable message, previous clock always has the same hash as
`message.time.ticked(message.prev)`, because nothing can have changed. Not true
if not fusable. So, must garbage-collect non-fusable mappings.

`last-visible-op` is redundant with the journal, but process-specific fusions may
not correspond to local journal progression if third-party messages have been
received. Options:
- Fused operation. +ve: easy, fast to cut. -ve: data redundant with journal,
  could be big.
- Indexing into journal entries. +ve: minimal for storage. -ve: complicates
  journal truncation, multiple-operation cuts.

Structure:
1. local tick → entry with tid, not op
1. tid → op
1. journal has set of latest tids for processes

Get all latest := walk backward in single tick increments from every "latest" in
journal.

PROBLEM: Can't reliably remove stale previous tid from journal.latest because
don't know tid of non-contiguous prior op.
- ~Include previous tid as well as previous tick? +28 bytes on entries &
  messages.~
- ~Garbage collect: For "latest" `tid`, remove if `op(tid).time.ticks <
  gwc.getTicks(op(tid).time)`. On snapshot & journal optimisation.~
- Map every node in gwc to a 'latest' tid. "TreeClockMap". Genesis has no value.
  On fork, both sides get the same value. Value is set on `update` with an ID.

### Fusion-Cut Operator
_A_ cut _B_ (_B_ cut-by _A_)
- Fusions are for same process ID
- Not commutative
- Result is a substitute for _B_
- Result _R_ has `R.from == A.time.ticks + 1`

Example:\
Defused: `[0:{ insert p }, 1:{ delete 0:p insert q }, 2:{ delete 1:q insert r }]`\
_A_: `0-1:{ insert 1:q }`\
_B_: `1-2:{ delete 0:p insert 2:r }`

Algorithm:
1. _i_ := tids(_A_) ∩ tids(_B_), _a_ := tids(_A_) ∖ _i_
1. Remove `A.deletes` from `B.deletes`
1. Remove deletes from _B_ where tid in _a_, unless inserted in _A_ (must be
   already deleted)
1. Add deletes for any inserts from _A_ where tid in _i_, unless still inserted
   in _B_
1. Remove inserts from _B_ where tid in _i_

_R_: `2:{ delete 1:q insert r }` – same as 2

Longer example:\
Defused: `[0:{ insert p }, 1:{ delete 0:p insert q }, 2:{ delete 1:q insert r }, 3:{ delete 2:r insert s }]`\
_A_: `0-2:{ insert 2:r }`\
_B_: `1-3:{ delete 0:p insert 3:s }`\
_R_: `3:{ delete 2:r insert s }`

## Appendix: Asides
Rewind on providing new clock does work if no messages have been published since
the last fork:
```
public:   [5]
internal: [6]
fork:     [5,[1],0] & [5,0,[]]
internal: [5,[2],0]
fork:     [5,[[2],0],0] & [5,[0,[]],0]
```

<!-- TODO need to check that prev message handling works when the message source's clock has just forked, with a rewind -->
