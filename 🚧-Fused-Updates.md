Fused updates for journaling.

IFF causal history of updates do not change. 

Need to answer a rev-up from an intermediate tick.

Note, drop `'@type': 'rdf:Statement'` from reifications.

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
// Version 2 encoding with 'fused' flag for reified inserts
[{
  delta: {
    delete: [
      // If revving-up from 1, must delete *all* triples inserted by 1+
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

