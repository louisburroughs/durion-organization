---
id: tech:catalog/contract/licence-clearance-record-keeping
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/licence-clearance-record-keeping
graph_nodes: [tech:capability/licence-clearance-record-keeping]
sources:
  - tech:catalog/capability/licence-clearance-record-keeping
  - tech:catalog/specification/licence-clearance-record-keeping
  - tech:catalog/contract/vendor-and-licence-assessment
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
---

# Licence clearance record keeping: capability contract

Promises whoever must later show why the Technical Team recommends a component (the Sourcing analyst, the Component maintainer linking the register to it) that the licence record holds the approved vendor and licence assessment and the sourcing decision behind the component, pointing to Business Support's licence clearance record where advice was given; and promises that the record gives no legal opinion, holds no draft, and is not a product's record of what it ships. Written for `tech:journey/build-or-buy-decision`, stage 5. The grouping of inputs and outputs, and the term "licence record", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved assessment | The vendor and licence assessment the Sourcing analyst approved, and the component it is for | Vendor and licence assessment, same subdomain (`tech:catalog/contract/vendor-and-licence-assessment`, guarantee 1) | no; *Proposed:* yes where the vendor is a sole trader or a maintainer is named, held in Component sourcing | always |
| The build-or-buy outcome | The sourcing decision for the component | Build-or-buy evaluation, same subdomain (steward survey, Architecture & Standards 7) | no | always |
| A pointer to Business Support's licence clearance record | Where the licence advice on the component is recorded; Business Support's record is authoritative on the licence (steward survey, Architecture & Standards 7) | Intellectual property support, Business Support, on the context-map row "Licence advice, and a pointer to the licence clearance record" | no | when advice was given |
| A request to show the basis | Which recommended component's basis is asked for | Sourcing analyst; Component maintainer (graph, contributing role) | no | when the basis is asked for |
| *Proposed.* The retention and legal-hold rules | How long a record is kept; that a legal hold covers a record, or no longer does | Records management & retention, Business Support (no context-map row; entry, open question 4) | no | Open: no period is set |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The licence record | The approved assessment and the sourcing decision kept against the component, pointing to Business Support's licence clearance record | Component sourcing (build or buy); Component intake, which requires it (steward survey, Architecture & Standards 8) | as for the approved assessment |
| The basis for a recommendation | What the licence record shows for a recommended component | Sourcing analyst; Component maintainer, to link the register entry (Reusable frameworks & components) | no |
| *Proposed.* That a record has been disposed of | That the retention rules were carried out | Component sourcing (build or buy). Open: whether Records management & retention is told | no |

## Preconditions

1. To keep a record: the Sourcing analyst has approved a vendor and licence assessment for the component (specification, "An approved assessment is kept against its component", Given; Vendor and licence assessment, guarantee 1).
2. To show a basis: the licence record holds an approved assessment for the component asked about (specification, "The basis for a recommendation can be shown later", Given).
3. To dispose of a record: the retention schedule allows it and no legal hold covers the record ("A licence record under a legal hold is not disposed of"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2). *Proposed:* Open: no period is set.

## Guarantees

1. Each approved assessment is kept with the sourcing decision against its component, pointing to Business Support's licence clearance record where advice was given ("An approved assessment is kept against its component"; steward survey, Architecture & Standards 7).
2. *Proposed.* Nothing is kept from a draft the Sourcing analyst has not approved ("A drafted assessment is not kept as a licence record").
3. For a recommended component, the licence record shows the approved assessment, the sourcing decision and where the advice is recorded, and gives no legal opinion of its own ("The basis for a recommendation can be shown later").
4. The licence record never stands in for a product's own record of the components it ships ("The licence record does not stand in for a product's own record of what it ships"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
5. A record under a legal hold is not disposed of ("A licence record under a legal hold is not disposed of").
6. On the licence itself, Business Support's licence clearance record is authoritative; this record answers only for the sourcing decision ("Business Support's licence clearance record is authoritative on the licence"; steward survey, Architecture & Standards 7). The two records are linked by component, and each is authoritative for its own (Business Support steward-survey decisions, Procurement Advisory 6).
7. A packaged innovation entering the maintained set has a record here, like any other component: the licences of the third-party material in it and the licence it is released under. The obligation does not depend on whether Business Support has given advice ("A packaged innovation entering the maintained set needs a licence record"; tech-045, 9 December 2026).

It promises nothing about records for trial components, about records for components not (yet) recommended and not entering the maintained set, about earlier records when an assessment is redone, or about how long a record is kept (open questions 2 to 5).

## Error behaviour

All codes but `tech.not-ready.vendor-assessment-not-approved` and `tech.not-found.vendor-assessment-not-found` are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A record is to be kept and the assessment has not been approved by the Sourcing analyst | `tech.not-ready.vendor-assessment-not-approved` | Nothing is kept (guarantee 2) | Takes the draft to the Sourcing analyst |
| *Proposed.* A record is to be kept for an assessment that does not exist | `tech.not-found.vendor-assessment-not-found` | Nothing is kept | Asks for a vendor and licence assessment |
| *Proposed.* The basis is asked for a component with no licence record | `tech.not-found.licence-record-not-found` | Nothing is returned as a basis | Has the component assessed and the approved assessment kept |
| The record is asked whether a licence permits a use, or to clear a component legally | `tech.declined.licence-record-gives-no-legal-opinion` | No legal opinion is given (guarantee 3) | Business Support's Open-source licence advice |
| The record is asked to hold, or to answer for, what a product ships | `tech.declined.licence-record-is-not-the-shipped-component-record` | It holds no such record (guarantee 4) | The Product Team's own record of what its product ships |
| A record is to be disposed of and a legal hold covers it | `tech.declined.licence-record-under-legal-hold` | The record is kept (guarantee 5) | Waits until the hold is lifted |
| *Proposed.* A record is to be disposed of and it is needed how long licence records are kept | `tech.undecided.licence-record-retention-period` | Nothing is disposed of on an assumption | Stops and raises the open question (entry, open question 5) |
| The record is asked what a licence allows | `tech.declined.licence-record-gives-no-legal-opinion` | Nothing is answered on the licence here (guarantee 6) | Reads Business Support's licence clearance record, which is authoritative |
| *Proposed.* A record is to be kept for a component the Technical Team does not, or not yet, recommend | `tech.undecided.licence-record-scope-not-defined` | Nothing is kept on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An assessment is redone for a component that already has a record, and it is needed whether the earlier record is kept or replaced | `tech.undecided.licence-record-on-reassessment` | The earlier record is not overwritten | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Business Support's licence clearance record is to be pointed to and no link carries it from Intellectual property support | `tech.undecided.licence-advice-hand-over-not-defined` | The record is kept without the pointer and says that advice is not pointed to | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (point 3): guarantee 4 and its declined error.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (points 1 and 2): precondition 3, guarantee 5.
- The accepted specification, "An approved assessment is kept against its component": precondition 1, guarantee 1. Guarantee 2 rests on a `@proposed` scenario.

## Related capabilities

Edges to other capabilities of `tech:journey/build-or-buy-decision`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Licence clearance record keeping | requires | Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | Precondition 1 holds only because that capability produced an approved assessment (graph mode reason; its guarantee 1) |
| *Proposed.* Open-source licence advice (`bss:capability/open-source-licence-advice`) | precedes | Licence clearance record keeping | Order only: stage 2 before stage 5; the advice is pointed to where it was given, and is not a precondition |
| Licence clearance recording (`bss:capability/licence-clearance-recording`) | precedes | Licence clearance record keeping | Business Support records the advice on receipt (steward survey, Architecture & Standards 7), so its record exists before this one points to it. Replaces the earlier `parallel_with` at stage 5 |
| Component intake (`tech:capability/component-intake`) | requires | Licence clearance record keeping | Intake requires a licence record (steward survey, Architecture & Standards 8). Replaces the earlier `precedes` |
| Licence clearance record keeping | requires | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | The record holds the sourcing decision (steward survey, Architecture & Standards 7) |

## Links

- Capability entry: [`../capabilities/licence-clearance-record-keeping.md`](../capabilities/licence-clearance-record-keeping.md)
- Specification: [`../specifications/licence-clearance-record-keeping.feature`](../specifications/licence-clearance-record-keeping.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?", "How far do legal holds and the retention schedule reach?"; steward survey, Architecture & Standards 7 and 8.
- Cross-domain contracts it relies on: none. The row "Licence advice, and a pointer to the licence clearance record" carries licence advice in from Business Support; no cross-domain contract is written for it. No row carries the retention rules.

## Open questions

1. Decided: two records, Business Support's authoritative on the licence (Architecture & Standards 7); a licence record is a condition of intake (Architecture & Standards 8).
2. Decided for a packaged innovation entering the maintained set (tech-045; guarantee 7). Whether a record is kept for a component not, or not yet, recommended and not entering the maintained set (entry, open question 2).
3. What happens to an earlier record when an assessment is redone (entry, open question 3).
4. The retention rules and legal holds from Records management & retention cross on no context-map row (entry, open question 4); licence advice comes in on its row.
5. No retention period is set, and how a legal hold reaches the team is not recorded (entry, open question 5).
6. No law is stated. Whether any law requires the licence basis of a component to be kept, or for how long (US federal and the states involved, not listed; Canada federal and provincial), has no source in the RAG.
