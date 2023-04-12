# update syntax
Update syntax for **json-rql**, which is redundant with wildcard `@delete` and `@insert` for a property.

## default insert with infix operator
E.g. typical incremental update from a starting value:
```json
{
  "@delete": { "@id": "counter", "count": 0 },
  "@insert": { "@id": "counter", "count": 1 }
}
```
This can be expressed as an increment:
```json
{
  "@delete": { "@id": "counter", "count": "?count" },
  "@insert": { "@id": "counter", "count": { "@id": "?count", "@plus": 1 } }
}
```
The use of a variable matches every prior value of the property, unless further qualified in the `@where`.

In this example, the `@delete ... ?count` could be implicit, i.e. this is a way to bind variables in the `@insert` (and the variable `?count` can be omitted), i.e.:
```json
{
  "@insert": { "@id": "counter", "count": { "@plus": 1 } }
}
```

In the absence of a constraint this does not represent a merge – by default, the prior values are known and must match at other clones, else a new value results, as normal. If a previous update has incurred a 'conflict' (a value array), then _all_ values are operated on.

The update notified to the app is therefore the usual concrete `@delete` and `@insert` (as above).

## constrained insert with operator

If there exists a constraint associated with the `count` property, which knows that `@plus` is commutative, it re-writes updates as follows:

on `check`:
- creates an operation `counter count "+1"`, which is tunneled through the m-ld protocol
- blocks the default delete/insert assertions

(This requires a 'pre-operate' constraint option which captures the app API Update prior to applying operators according to the default behaviour above.)

for both `check` and `apply`:
- MAY entail removal of the old value and insertion of the new, so the app sees a normal update, and queries retrieve the new value (this makes sense for a counter).
- OR just notifies the operator syntax, leaving the app to maintain its own state. Queries retrieve the baseline value (not useful for a counter, but see below).

The use of entailment here ensures convergence in case of explicit assertions concurrent with the use of the operator:
- the SU-Set only knows about the baseline value, if any
- explicit assertions change the baseline, which may incur a 'conflict' (a value array) if the prior baseline has been entailed away
- if a `maxCount` has been set for the property in a SHACL constraint, it will collapse the entailed and asserted values in the normal way

## text CRDT

This follows the same pattern as the counter. The update syntax uses a json-rql custom function which represents a splice `[index: number, deleteCount: number, insert?: string]`:
```json
{
  "@insert": { "@id": "document", "text": { "@splice": [0, 5, "Hi"] } }
}
```
Note:
- We will eventually need a way to invoke custom infix functions, but a keyword is fine here.
- Sequential splices (operator applications) cannot be made atomic. This is consistent with the realtime principle, that updates are expected to be small and frequent.
- The use of the `@insert` key is a bit jarring, since the splice may be a pure delete. The sense is 'make it so'; where a delete is 'make it not so'. This is kind-of consistent with RDF semantics in general (although in open-world the delete would be more like 'make it unknown').

The text CRDT constraint is configured to match the document `text` property, and:
- asserts the baseline value (see below), if not already exists
- derives an operation `document text "<tseq op>"`
- stores the operation in its oplog, in KVP
- on apply, applies incoming operations and stores them in its oplog
- notifies the app using `@splice`
- on snapshot, and periodically as required, collapses the oplog to a current value

## lazy entailment

When querying CRDT text, the graph may only know the current entailed value, which may be behind some operations, or not present at all.
- For filtering, it's probably fine that the text appears to be an empty string, or not a string at all. We don't have text indexing anyway; the app can do its own thing if it wants to.
- For retrieval, we want to dynamically invoke the oplog collapse behaviour of the constraint. This could be done with a special RDF literal datatype, `mld:proxied`, which is used for the text CRDT baseline value and detected in query results. (Here we would need to ensure that the `state` lock is always available in the results streaming – which it is already for describes and constructs.)

## see also

- [[Fused-Updates]]