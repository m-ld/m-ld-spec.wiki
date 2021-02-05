## update json-rql keyword
Possible `"@update"` keyword in **json-rql**, which is redundant with wildcard `@delete` and `@insert` for a property.

Typical incremental update from a starting value:
```json
{
  "@delete": { "@id": "counter", "count": 0 },
  "@insert": { "@id": "counter", "count": 1 }
}
```

Using a variable to capture the previous value, and a **json-rql** expression:
```json
{
  "@delete": { "@id": "counter", "count": "?count" },
  "@insert": { "@id": "counter", "count": { "@plus": ["?count", 1] } }
}
```
This is not currently possible. The `@plus` is being used in-line but not as an infix, as per e.g. `@gt` in a `@where` or `@delete`. Nevertheless, this use of an operator like this in an `@insert` could be an option.

Alternate `@update` syntax:
```json
{
  "@update": { "@id": "counter", "count": { "@plus": 1 } }
}
```
This uses an inline json-rql operator as an infix (consistent with `@where`) operating on the previous value which is determined by query. Assigning the previous value to an explicit variable (e.g. for an additional `@insert` clause) requires the [additional syntax](https://json-rql.org/#subject): `"count": { "@id": "?count", "@plus": 1 }`.

Every _object_ position in an `@update` must specify a delta or a value which applies to _all_ previous values for the subject and predicate, e.g.

- `1`: deletes all values and inserts `1`
- `[1, 2]`: deletes `?` and inserts both 1 and 2
- `{ "@plus": 1 }`: deletes all values and inserts them back incremented
- _If the property is `@list`_ `{ "1": "Milk" }`: replaces the value (or slot) at index 1 (or 0)

<!-- TODO: How to extend for custom types? -->

## update representation in delta
Necessary for CRDT literals, can use for numbers

⚠️ old value (maybe hash?) + delta (value literal carries type)

```json
{
  "@update": [{
    "@id": "_b:1",
    "tid": ["<tid>"],
    "s": "<domain iri>",
    "p": "<domain iri>",
    "o": "<literal>",
    "d": "<some encoded delta>"
  }]
}
```

## consecutive local updates → aggregate delta
If:
- using time for tid
- only one triple object has changed, and
- only our ticks have changed

Then can store aggregate update (tick range is inferable)

Intermediate tids can be computed and assumed deleted