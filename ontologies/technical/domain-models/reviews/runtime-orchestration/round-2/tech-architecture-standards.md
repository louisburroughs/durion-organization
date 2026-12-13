---
id: tech:domain-model/review/runtime-orchestration-round-2-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Round 2: Architecture & Standards

Everything below is a **Proposal**. Every guideline item is *Proposed*. Nothing here binds until the Management Team's Standards subdomain approves it.

## 1. The other members, restated

| Member | Wants ... to protect ... within ... | Worst outcome it prevents |
| --- | --- | --- |
| Knowledge Engineering | Wants a runtime that reads a published export and never writes back, with derived facts kept apart and stable identifiers, to protect meaning staying in the catalog and graph, within rule 25, the 11 December decisions and *Proposed* tagging. | A projection, a derived fact or a model score becomes truth by the back door, or a crash is read as a clean check. |
| AI & Agent Engineering | Wants one guide 5 section of ten items (capability before tool, a model's choice grants nothing, the mode limits automation, shadow before enforcing) to protect safe, provider-independent tool choice, within guide 5's Established authorization rule and the mode decision. | A confidence score quietly raises a capability above its mode, or a hidden tool runs without authorization. |
| Delivery Practices & Tooling | Wants publication as a numbered revision behind one pointer, with three check results, to protect a trustworthy green pipeline and rollback, within Product Teams running their own pipelines and generated contracts never hand-edited. | A bad revision goes live and cannot be rolled back, or a check that did not run looks like a pass. |
| Data Management & Security (input) | Wants the guidelines to point to Business Support's policies, not set their own, to protect customer and personal data, within the policies that bind every team. | Personal data leaks into a graph store, a provider, a permission node or telemetry. |

## 2. Can I live with each answer?

- **Knowledge Engineering:** yes.
- **AI & Agent Engineering:** yes. Its section and mine merge (difference 2 below).
- **Delivery Practices & Tooling:** yes.
- **Data Management & Security:** yes; its conditions are met (section 4).

No objections.

## 3. The five differences

1. **Exit codes.** Outside my domain; I stand aside. My only interest: whatever is chosen keeps three distinct outcomes (clean, findings, could not run). The research note (finding 23) shows pySHACL already uses 3 for "unimplemented feature", which Knowledge Engineering and Delivery Practices should weigh before giving 3 another meaning.
2. **Guide 5: one section, and a rule 26 as its one-line summary.** AI & Agent Engineering's "Choosing tools at run time" is the section. Three of my items fold into it; the rest are already there (its items 2, 4 and 10). Wording I could accept from both of us:
   - In item 8, add: "Every decision result is one of *resolved*, *ambiguous*, *unknown* or *error*."
   - New item 11: "**Read generated views, never the source.** A runtime store or index is built from the published export, is read-only, and queries it with the caller's authorization and tenant scope."
   - New item 12: "**Record each runtime choice in an ADR** (provider, store, reasoner, deployment, fallback), linked to the business decision it implements, with a build-or-buy record (guide 8 step 22)."
   - README, **rule 26 (*Proposed*)**: "A product that chooses tools at run time reads the ontology only through generated, read-only views, through one decision interface that works with any provider; a model's choice is a proposal until checked and never raises a capability above its mode (guide 5)." The README lists every rule on one page, so a new section of rules needs its line there; I can live without it only if the section is reworded as advice with no rules in it.
3. **Operation and permission nodes:** generated from `OpenAPI.yaml` and `permissions.yaml` into their own named graph, as AI & Agent Engineering proposes. This refines my round-1 "generated", it does not change it: it matches the 11 December rule that derived facts are kept apart from authored ones.
4. **n10s or a second validator:** the guideline names one reference validator whose report is the result of record, and names no product. I can live with Delivery Practices' and Knowledge Engineering's wording that another validator may run as a report, never a gate, with parity tests. Not a change: the reference validator stays one.
5. **"Decision Definition":** the concept type is Knowledge Engineering's call; I stand aside on profile versus new type. One boundary from ADR practice: a decision definition records how a runtime decision runs (candidates, thresholds, fallback); the ADR records the architectural choice behind it. Each definition should cite its ADR, and neither replaces the other.

## 4. Data Management & Security's conditions

- **Graph store:** met by new item 11 (caller's authorization and tenant scope; read-only). Where personal data may sit is Business Support's policy, which the guideline points to.
- **Permission nodes:** met; nodes name permissions only, never who holds them.
- **IRIs:** met; I add to my step 18 wording "an IRI never contains personal data".
- **Telemetry:** met; my items set no retention and point to the retention schedule.

## 5. Position changes

None. The guide 5 merge is joint wording of my round-1 position, not a new position.

## Open questions and knock-on effects

- Exit-code owner (Knowledge Engineering or Delivery Practices) is still unnamed.
- Files touched if adopted: `guidelines/product-ontology/05-contracts-and-tools.md`, `08-how-to-build.md` (steps 10, 14, 18, 21, 22), `README.md` (rule 26, "Status").
