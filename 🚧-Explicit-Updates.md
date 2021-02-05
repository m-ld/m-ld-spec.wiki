## update json-rql keyword
Possible `"@update"` keyword in **json-rql**, which is redundant with wildcard `@delete` and `@insert` for a property.

Typical incremental update from a starting value:
```json
{
  "@delete": { "@id": "counter", "count": 0 },
  "@insert": { "@id": "counter", "count": 1 }
}
```

Using a variable to capture the previous value, and a **json-rql** expression (not currently possible):
```json
{
  "@delete": { "@id": "counter", "count": "?count" },
  "@insert": { "@id": "counter", "count": { "@plus": ["?count", 1] } }
}
```


## update representation
Necessary for CRDT literals, can use for numbers

⚠️ old value (maybe hash?) + delta (value literal carries type)

`[{@id:"_b:1",tid:"<tid>",s:"<domain iri>",p:"<domain iri>",o:<literal>,d:<literal>}]`

## consecutive local updates → aggregate delta
if using time for tid

if only one triple object has changed, and only our ticks have changed

can store aggregate update (tick range is inferred)

intermediate tids can be computed and assumed deleted