---
id: <prefix>:catalog/errors
status: draft                        # draft | proposed | accepted | retired
steward: TBD
version: 0.1.0
sources: []
---

<!--
One file per team: `knowledge-catalog/contracts/errors.md`. The team that raises a code defines it;
callers cite the full code, and its prefix shows which file holds it.

Code: `<prefix>.<class>.<condition-slug>`, for example `mgmt.declined.published-condition-not-met`.
It names the business condition, never a person or a value, and is stable like a graph id.

Classes (the same seven for every team):
- `not-ready`: a precondition is unmet.
- `declined`: a rule says no.
- `not-permitted`: the caller may not ask.
- `not-found`: the thing asked about does not exist.
- `withdrawn`: the other party stopped.
- `provider-unavailable`: a third party cannot deliver.
- `undecided`: no rule exists yet, so stop and raise an open question.

The Meaning and What the caller does next columns, and any message a tool returns with a code, name the
condition by kind of fact; they never hold personal data, a person's name or a record's value.
-->

# <Team> error vocabulary

| Code | Meaning | Raised by | What the caller does next | Retry | Rule or decision behind it | Status |
| --- | --- | --- | --- | --- | --- | --- |
| | | capability or contract id | | yes / after change / no | | draft |
