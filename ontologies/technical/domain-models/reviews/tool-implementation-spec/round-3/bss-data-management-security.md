---
id: tech:domain-model/review/tool-implementation-spec-round-3-bss-data-management-security
status: draft
owner: Business Support Team (Data Management & Security)
version: 0.1.0
---

# Round 3: Data Management & Security on O5

## O5: accept

I accept Knowledge Engineering's removal condition. An attribute's data class is a **field on the attribute row**, not a `classified_as` edge. Attributes are rows, not nodes, unless The Board makes them nodes.

I had already withdrawn the edge in round 2. See [`round-2/bss-data-management-security.md`](../round-2/bss-data-management-security.md), "Round 1 proposals I withdraw or narrow": the class and the retention-schedule entry id go in fields, and `retained_under` is withdrawn too. The objection is therefore settled. Its content (DMS-G16, the four EP-SEC-11 classes) stays the same: only its form changes, as Knowledge Engineering says in [`round-2/tech-knowledge-engineering.md`](../round-2/tech-knowledge-engineering.md), O2.

I accept on the round-2 terms already agreed. These are not new conditions:

1. The attribute row also says **whether the attribute can hold personal data**, as a separate field from the class (my round-2 condition C-a). The masking rule (H10) and the personal-data flags on permissions depend on it.
2. The owning part proposes the class and the Data steward approves it. An AI never sets it (EP-SEC-11; KEN P4).
3. A query can read an attribute's class from the export. Knowledge Engineering's generated named graph is enough (my round-2 consent to KEN Q3 A).

## Knock-on

- None for my domain's files. A retention-schedule entry is referred to by its id in a field (O2), never through an edge.
- If The Board later makes attributes graph nodes (B5, option B), the form of the class can be reopened. That is Knowledge Engineering's call to raise, not mine.
