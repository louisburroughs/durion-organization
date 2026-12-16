---
id: tech:catalog/contract/vendor-and-licence-assessment
status: accepted
steward: tech:role/sourcing-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/vendor-and-licence-assessment
graph_nodes: [tech:capability/vendor-and-licence-assessment]
sources:
  - tech:catalog/capability/vendor-and-licence-assessment
  - tech:catalog/specification/vendor-and-licence-assessment
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)
---

# Vendor and licence assessment: capability contract

Promises whoever sources a component on it (Build-or-buy evaluation, Shared vendor selection, Billing service sourcing) that a vendor and licence assessment was approved by the Sourcing analyst and states technical fit; and promises that it gives no legal opinion, checks no security, screens nobody, weighs no supplier risk and selects nothing. Written for `mgmt:journey/shared-vendor-contracting`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The subject and the need | Which vendor or open-source component is to be assessed, and for what need | Component sourcing (build or buy); from a Product Team or Business Support, by service request (Procurement Advisory 4) | no; yes where the vendor is a sole trader, held in Component sourcing | always |
| The vendor's material | What the vendor says its component or service does, in Durion's terms | Technology vendors & open-source communities (external party, through an anti-corruption layer; context map, "components, licences") | no; yes where a contact person is named, held in Component sourcing | when a vendor is assessed |
| The licence | The terms under which the component may be used | Technology vendors & open-source communities (external party, through an anti-corruption layer) | no | when a licence applies |
| A drafted assessment | The technical fit of the vendor or component for the need, drafted with AI. *Proposed:* Open: against what (entry, open question 2) | Component sourcing (build or buy), same subdomain | no | always |
| The approval or the decline of the draft | The Sourcing analyst's decision on the drafted assessment | Sourcing analyst (`tech:role/sourcing-analyst`) | no | always, before an assessment stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted assessment, awaiting approval | The draft | Sourcing analyst | no |
| The vendor and licence assessment | The approved statement of technical fit for the need | Component sourcing (build or buy); used by Build-or-buy evaluation, Shared vendor selection and Billing service sourcing, same subdomain | as for the subject |
| *Proposed.* A legal doubt about a licence, referred on | That a doubt exists and what it concerns; no legal opinion | Open: the graph says "refers legal doubts on"; no context-map row names where (entry, open question 1) | no |
| *Proposed.* That no assessment stands | That the draft was declined or is not approved, or that the request was not one this capability takes | Whoever asked | no |

## Preconditions

1. A vendor or an open-source component is named, with the need it is assessed for (specification, first scenario, Given).
2. For an assessment to stand: an assessment has been drafted from the vendor's material and the licence (first scenario, Given).
3. For an assessment to stand: the Sourcing analyst has approved the draft (first scenario; rests on the capability's candidate mode).

## Guarantees

1. A vendor and licence assessment stands only once the Sourcing analyst has approved it ("An assessment of technical fit stands once the Sourcing analyst has approved it").
2. *Proposed.* A draft the Sourcing analyst has not approved is not an assessment, and nothing is sourced on it ("A drafted assessment the Sourcing analyst has not approved is not an assessment").
3. *Proposed.* A declined draft does not stand, and an earlier approved assessment of the same vendor or component is unchanged ("A declined assessment does not stand").
4. *Proposed.* An assessment states technical fit and gives no legal opinion on a licence; a legal doubt is named in it as referred on ("A legal doubt about a licence is referred on, not decided in the assessment"; graph mode reason).
5. An assessment says nothing on vendor security requirements, sanctions and export screening or supplier risk, and selects, buys and contracts nothing ("The assessment is of technical fit only"; Technical domain map, scope decision "Security, identity & compliance").
6. A Product Team or Business Support reaches this capability by service request ("A team reaches vendor and licence assessment by service request"; Business Support steward-survey decisions, Procurement Advisory 4).
7. An assessment is neither Business Support's licence clearance record nor the Technical Team's component licence record: those are two records, each authoritative for its own and linked by component (Procurement Advisory 6).

It promises nothing about what a licence obliges, about how long an assessment stands, or about where an approved assessment is kept beyond Component sourcing (open questions 1, 4 and 5).

## Error behaviour

All codes are new and are proposed in this run's notes. No scenario covers the `undecided`, `not-found` and `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment is asked for and no vendor or component, or no need, is stated | `tech.not-ready.assessment-subject-not-stated` | Nothing is drafted | States the subject and the need |
| *Proposed.* An assessment is to be relied on, or read as standing, and the Sourcing analyst has not approved the draft | `tech.not-ready.vendor-assessment-not-approved` | No assessment stands (guarantee 2) | Takes the draft to the Sourcing analyst |
| *Proposed.* The Sourcing analyst declines a drafted assessment | `tech.declined.vendor-assessment-not-accepted` | The draft does not stand; an earlier assessment is unchanged (guarantee 3) | Has the assessment drafted again |
| *Proposed.* An assessment or a draft is asked about, approved or declined and none exists | `tech.not-found.vendor-assessment-not-found` | Nothing is returned as an assessment | Asks for an assessment |
| The capability is asked for *Proposed:* a legal opinion on a licence, a security assessment of a vendor, sanctions or export screening, a view of supplier risk, or a selection | `tech.declined.assessment-is-technical-fit-only` | None of it is given here (guarantees 4 and 5) | Business Support for legal and security points; the Management Team's Compliance for screening and Procurement for supplier risk; Shared vendor selection for a selection |
| *Proposed.* The vendor's material or the licence cannot be obtained from the vendor or community | `tech.provider-unavailable.vendor-material-not-obtained` | Nothing is assessed on an assumption about the missing material | Asks again, or has the draft say what could not be assessed |
| *Proposed.* A legal doubt is to be referred on and no rule says where or on which link | `tech.undecided.licence-doubt-referral-not-defined` | The doubt is named in the assessment as referred on and is not decided here (guarantee 4) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A draft needs criteria for technical fit and none is recorded | `tech.undecided.vendor-assessment-criteria-not-defined` | No fit is stated against an invented criterion | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It is needed whether an assessment still stands after a licence change, an end of support or the passing of time | `tech.undecided.vendor-assessment-validity-not-defined` | The assessment stays as approved; nothing is treated as lapsed by assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (points 1 and 2): guarantee 5, for a vendor every product depends on.
- Technical domain map, scope decision "Security, identity & compliance" (no catalog entry): guarantee 5.
- The accepted specification's first scenario: precondition 3 and guarantee 1. Guarantees 2 to 4 rest on @proposed scenarios.

## Related capabilities

Edges to other capabilities of `mgmt:journey/shared-vendor-contracting`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vendor and licence assessment | precedes | Shared vendor selection (`tech:capability/shared-vendor-selection`) | Order only, from `tech:journey/billing-service-sourcing-and-integration` (stage 2 before stage 3); in this journey both are in stage 1. Not `requires`: the selection contract names an analysis of candidate vendors, not this assessment, as its input |
| Vendor and licence assessment | precedes | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | Order only, from `tech:journey/build-or-buy-decision` (stage 2 before stage 3). Reported in that contract too |
| Billing service sourcing (`tech:capability/billing-service-sourcing`) | parallel_with | Vendor and licence assessment | Written in the graph's direction (contract-table review, 13 December 2026). Same stage here and in `tech:journey/billing-service-sourcing-and-integration`, stage 2; no source makes one wait for the other. Reported in that contract too |

No edge to Vendor security requirements, Sanctions and export screening or Supplier risk and exit planning (stage 2) is reported: guarantee 5 keeps them apart, and the journeys order the security check differently (entry, open question 7).

## Links

- Capability entry: [`../capabilities/vendor-and-licence-assessment.md`](../capabilities/vendor-and-licence-assessment.md)
- Specification: [`../specifications/vendor-and-licence-assessment.feature`](../specifications/vendor-and-licence-assessment.feature)
- Rules: [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, scope decision "Security, identity & compliance"; Decisions from review, "Who records the third-party and open-source components products ship?"
- Cross-domain contracts it relies on: none. No context-map row carries an assessment or a referred doubt out of Component sourcing.

## Open questions

1. Where a legal doubt about a licence is referred, and on which link (entry, open question 1): the third output has no destination.
2. What technical fit is assessed against (entry, open question 2).
3. The graph relates the capability to Business Support's Contract support and Vendor management; no context-map row runs to either (entry, open question 3).
4. How long an assessment stands (entry, open question 4).
5. Settled in part: the licence records are two, each authoritative for its own and linked by component (Procurement Advisory 6; guarantee 7). Where an approved assessment is kept is still open (entry, open question 5).
6. Settled in part: a Product Team or Business Support reaches this capability by service request (Procurement Advisory 4; guarantee 6). No context-map row yet carries the request.
7. No law is stated. What a licence obliges, and whether export controls or sanctions bear on a vendor or component (US federal first; Canada where it differs), have no source in the RAG for this capability.
