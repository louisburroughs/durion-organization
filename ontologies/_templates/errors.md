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

Proposed (The Board, 17 December 2026, Technical domain map; EP-OPS-01, EP-OPS-02, EP-ARC-11):
- An eighth class, `conflict`: the record being changed has moved on (its version, an idempotency key
  used with a different request, or its lifecycle stage). The caller re-reads and decides again.
- Each product publishes one table mapping each class to its transport answer, part of its contract,
  read by every generated API, screen and MCP tool, so one condition always gets one answer. For
  example: `not-permitted` 403 (or 404 where the record's existence must not be disclosed);
  `declined` and `not-ready` 422 or 409, by the product's choice; `conflict` 409;
  `provider-unavailable` 503, saying the outcome of a command is unknown and to look it up. The
  figures are the backend specification's (evidence); the table is each product's to set.
- A code of class `undecided` blocks generation of every operation that raises it: an undecided case
  is an open question, never a runtime answer.

The Meaning and What the caller does next columns, and any message a tool returns with a code, name the
condition by kind of fact; they never hold personal data, a person's name or a record's value.
-->

# <Team> error vocabulary

| Code | Meaning | Raised by | What the caller does next | Retry | Rule or decision behind it | Status |
| --- | --- | --- | --- | --- | --- | --- |
| | | capability or contract id | | yes / after change / no | | draft |
