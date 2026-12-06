---
id: tech:catalog/contract/licence-clearance-record-keeping
status: draft
steward: TBD
version: 0.1.0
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
---

# Licence clearance record keeping: capability contract

Promises whoever must later show why the Technical Team recommends a component (the Sourcing analyst, the Component maintainer linking the register to it) that the licence record holds the approved vendor and licence assessment behind the component, citing the licence advice it rests on where advice was given; and promises that the record gives no legal opinion, holds no draft, and is not a product's record of what it ships. Written for `tech:journey/build-or-buy-decision`, stage 5. The grouping of inputs and outputs, and the term "licence record", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved assessment | The vendor and licence assessment the Sourcing analyst approved, and the component it is for | Vendor and licence assessment, same subdomain (`tech:catalog/contract/vendor-and-licence-assessment`, guarantee 1) | no; yes where the vendor is a sole trader or a maintainer is named, held in Component sourcing | always |
| The licence advice | That Business Support's licence advice was given on the component, and what it concerns | Intellectual property support, Business Support (graph: "the open-source licence advice the record cites"). Open: no context-map row carries it (entry, open question 4) | no | when advice was given |
| A request to show the basis | Which recommended component's basis is asked for | Sourcing analyst; Component maintainer (graph, contributing role) | no | when the basis is asked for |
| The retention and legal-hold rules | How long a record is kept; that a legal hold covers a record, or no longer does | Records management & retention, Business Support (no context-map row; entry, open question 4) | no | Open: no period is set |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The licence record | The approved assessment kept against its component, with the licence advice it cites | Component sourcing (build or buy) | as for the approved assessment |
| The basis for a recommendation | What the licence record shows for a recommended component | Sourcing analyst; Component maintainer, to link the register entry (Reusable frameworks & components) | no |
| That a record has been disposed of | That the retention rules were carried out | Component sourcing (build or buy). Open: whether Records management & retention is told | no |

## Preconditions

1. To keep a record: the Sourcing analyst has approved a vendor and licence assessment for the component (specification, "An approved assessment is kept against its component", Given; Vendor and licence assessment, guarantee 1).
2. To show a basis: the licence record holds an approved assessment for the component asked about (specification, "The basis for a recommendation can be shown later", Given).
3. To dispose of a record: the retention schedule allows it and no legal hold covers the record ("A licence record under a legal hold is not disposed of"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2). Open: no period is set.

## Guarantees

1. Each approved assessment is kept against its component, citing the licence advice given on it, where advice was given ("An approved assessment is kept against its component").
2. Nothing is kept from a draft the Sourcing analyst has not approved ("A drafted assessment is not kept as a licence record").
3. For a recommended component, the licence record shows the approved assessment and the advice it cites, and gives no legal opinion of its own ("The basis for a recommendation can be shown later").
4. The licence record never stands in for a product's own record of the components it ships ("The licence record does not stand in for a product's own record of what it ships"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
5. A record under a legal hold is not disposed of ("A licence record under a legal hold is not disposed of").

It promises nothing about whether this record or Business Support's is authoritative, about records for components not (yet) recommended, about earlier records when an assessment is redone, or about how long a record is kept (open questions 1 to 4).

## Error behaviour

All codes but `tech.not-ready.vendor-assessment-not-approved` and `tech.not-found.vendor-assessment-not-found` are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is to be kept and the assessment has not been approved by the Sourcing analyst | `tech.not-ready.vendor-assessment-not-approved` | Nothing is kept (guarantee 2) | Takes the draft to the Sourcing analyst |
| A record is to be kept for an assessment that does not exist | `tech.not-found.vendor-assessment-not-found` | Nothing is kept | Asks for a vendor and licence assessment |
| The basis is asked for a component with no licence record | `tech.not-found.licence-record-not-found` | Nothing is returned as a basis | Has the component assessed and the approved assessment kept |
| The record is asked whether a licence permits a use, or to clear a component legally | `tech.declined.licence-record-gives-no-legal-opinion` | No legal opinion is given (guarantee 3) | Business Support's Open-source licence advice |
| The record is asked to hold, or to answer for, what a product ships | `tech.declined.licence-record-is-not-the-shipped-component-record` | It holds no such record (guarantee 4) | The Product Team's own record of what its product ships |
| A record is to be disposed of and a legal hold covers it | `tech.declined.licence-record-under-legal-hold` | The record is kept (guarantee 5) | Waits until the hold is lifted |
| A record is to be disposed of and it is needed how long licence records are kept | `tech.undecided.licence-record-retention-period` | Nothing is disposed of on an assumption | Stops and raises the open question (entry, open question 5) |
| It is needed whether this record or Business Support's licence clearance record is the authoritative one | `tech.undecided.licence-record-authority-not-decided` | The record is kept as it stands; neither is treated as superseding the other | Stops and raises the open question (entry, open question 1) |
| A record is to be kept for a component the Technical Team does not, or not yet, recommend | `tech.undecided.licence-record-scope-not-defined` | Nothing is kept on an assumption | Stops and raises the open question (entry, open question 2) |
| An assessment is redone for a component that already has a record, and it is needed whether the earlier record is kept or replaced | `tech.undecided.licence-record-on-reassessment` | The earlier record is not overwritten | Stops and raises the open question (entry, open question 3) |
| Licence advice is to be cited and no link carries it from Intellectual property support | `tech.undecided.licence-advice-hand-over-not-defined` | The record is kept without the citation and says that advice is not cited | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (point 3): guarantee 4 and its declined error.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (points 1 and 2): precondition 3, guarantee 5.
- The capability's candidate mode (graph: "Storing each approved assessment against its component"): precondition 1, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/build-or-buy-decision`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Licence clearance record keeping | requires | Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | Precondition 1 holds only because that capability produced an approved assessment (graph mode reason; its guarantee 1) |
| Open-source licence advice (`bss:capability/open-source-licence-advice`) | precedes | Licence clearance record keeping | Order only: stage 2 before stage 5; the advice is cited where it was given, and is not a precondition |
| Licence clearance record keeping | parallel_with | Licence clearance recording (`bss:capability/licence-clearance-recording`) | Same stage (5); no source makes one wait for the other, and whether they are one record is open (open question 1) |
| Licence clearance record keeping | precedes | Component intake (`tech:capability/component-intake`) | Order only: stage 5 before stage 6. Not `requires`: no source makes a licence record a condition of intake |

## Links

- Capability entry: [`../capabilities/licence-clearance-record-keeping.md`](../capabilities/licence-clearance-record-keeping.md)
- Specification: [`../specifications/licence-clearance-record-keeping.feature`](../specifications/licence-clearance-record-keeping.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?", "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none. No context-map row carries licence advice or the retention rules into Component sourcing.

## Open questions

1. Whether this record and Business Support's licence clearance record are one record or two, and which is authoritative (entry, open question 1).
2. Whether a record is kept for a component not, or not yet, recommended (entry, open question 2).
3. What happens to an earlier record when an assessment is redone (entry, open question 3).
4. The hand-overs with no context-map row: licence advice from Intellectual property support; the retention rules and legal holds from Records management & retention (entry, open question 4).
5. No retention period is set, and how a legal hold reaches the team is not recorded (entry, open question 5).
6. No law is stated. Whether any law requires the licence basis of a component to be kept, or for how long (US federal and the states involved, not listed; Canada federal and provincial), has no source in the RAG.
