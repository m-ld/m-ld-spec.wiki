## update syntax
Update syntax for **json-rql**, which is redundant with wildcard `@delete` and `@insert` for a property?

E.g. typical incremental update from a starting value:
```json
{
  "@delete": { "@id": "counter", "count": 0 },
  "@insert": { "@id": "counter", "count": 1 }
}
```

## insert with infix operator
```json
{
  "@delete": { "@id": "counter", "count": "?count" },
  "@insert": { "@id": "counter", "count": { "@id": "?count", "@plus": 1 } }
}
```
In this example, the `@delete ... ?count` could be implicit, i.e. this is a way to bind variables in the `@insert` (and the variable `?count` can be omitted).

The use of a variable matches every prior value of the property unless further qualified in the `@where`.

This does _not_ represent a merge – the prior values are known and must match at other clones, else a new value results, as normal. (So, not useful for CRDT literals.)

## see also

- [[Fused-Updates]]