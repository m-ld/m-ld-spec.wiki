Fused updates ('fusions') for journaling.

- IFF causal history of updates do not change. 
- Fusions are for one process ID.
- Cannot split a fusion (no intermediate state).

Need to answer a rev-up from an intermediate tick.
- If revving-up from within a fusion, could get an intersecting but not subset
  fusion (due to a third-party message).
- ⇒ Require fusion-cut operator.

Note, drop `'@type': 'rdf:Statement'` from reifications.

## Form
```typescript
// Same as version 1 encoding
[{
  delta: {
    delete: [],
    insert: [{ '@id': 'fred', name: 'F', age: 40 }],
  },
  time: [1], // => TID '04E1'
  gwc: 1
}, {
  delta: {
    delete: [{ '@id': '_:b1', s: 'fred', p: 'name', o: 'F', tid: '04E1' }],
    insert: [{ '@id': 'fred', name: 'Fr' }],
  },
  time: [2], // => TID '7002'
  gwc: 2
}]
```
⇒
```typescript
// Version 2 encoding with 'fused' flag, implies reified inserts
[{
  delta: {
    delete: [
      // If revving-up from 1, must delete *all* triples inserted by [1,2)
      // Such inserts will be found in *my* journal
      // No { '@id': '_:b1', s: 'fred', p: 'name', o: 'F', tid: '04E1' }
    ],
    insert: [ // Reified for TIDs => version 2 encoding
      { '@id': '_:b1', s: 'fred', p: 'age', o: 40, tid: '04E1' },
      { '@id': '_:b2', s: 'fred', p: 'name', o: 'Fr', tid: '7002' }
      // No { '@id': '_:b2', s: 'fred', p: 'name', o: 'F', tid: '04E1' }
    ],
  },
  // Covered entry times will be sequential because causally contiguous
  from: 1,
  time: [2],
  gwc: 2
}]
```

## Fusion-Cut Operator
A cut B
- Fusions are for same process ID
- Not commutative
- Result is a substitute for B
- Result R has `R.from == A.time.ticked().ticks`

Example:\
Unfused: `[0:{ insert p }, 1:{ delete 0:p insert q }, 2:{ delete 1:q insert r }]`\
A: `0-1:{ insert 1:q }`\
B: `1-2:{ delete 0:p insert 2:r }`\

Algorithm:
1. i := tids(A) ∩ tids(B), a := tids(A) ∖ i
1. Remove any deletes from B where tid in a
1. Add deletes for any inserts from A where tid in i
1. Unfuse if possible

R: `2:{ delete 1:q insert r }` – same as 2

Longer example:\
Unfused: `[0:{ insert p }, 1:{ delete 0:p insert q }, 2:{ delete 1:q insert r }, 3:{ delete 2:r insert s }]`\
A: `0-2:{ insert 2:r }`\
B: `1-3:{ delete 0:p insert 3:s }`\
R: `3:{ delete 2:r insert s }`\

