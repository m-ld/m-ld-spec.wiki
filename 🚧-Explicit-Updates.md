Possible `"@update"` keyword in **json-rql**, which is redundant with wildcard `@delete` and `@insert` for a property.

Thoughts:
### update representation
Necessary for CRDT literals, can use for numbers

⚠️ old value (maybe hash?) + delta (value literal carries type)

`[{@id:"_b:1",tid:"<tid>",s:"<domain iri>",p:"<domain iri>",o:<literal>,d:<literal>}]`

### consecutive local updates → aggregate delta
if using time for tid

if only one triple object has changed, and only our ticks have changed

can store aggregate update (tick range is inferred)

intermediate tids can be computed and assumed deleted