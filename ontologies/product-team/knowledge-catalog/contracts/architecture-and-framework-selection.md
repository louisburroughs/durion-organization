---
id: pt:catalog/contract/architecture-and-framework-selection
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/architecture-and-framework-selection
graph_nodes: [pt:capability/architecture-and-framework-selection]
sources:
  - pt:catalog/capability/architecture-and-framework-selection
  - pt:catalog/specification/architecture-and-framework-selection
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/production-infrastructure-operation
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-070)
---

# Architecture and framework selection: capability contract

Promises the Product Team, and the teams that rely on its product, that an architecture or framework choice is recorded only within the approved standards or on an exception Standards has granted, that a departure goes to Standards as a request and is never decided in the team, and that an AI agent's draft is never the choice by itself. Written for `pt:journey/production-environment-establishment`, stage 1; the capability's other journeys were read for inputs and outcomes. The capability sits in **Product engineering** (`pt:subdomain/product-engineering`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The technical choice the team faces | What architecture, framework or technical direction is to be chosen, and why | Product engineering; the Product engineer | no | always |
| Approved standards | The standards in force that bind the product | Standards, Management Team (context map, "approved standards") | no | always |
| Reference architectures, technical standards proposed, frameworks | What the Technical Team offers, as advice | Reference architectures & patterns, Technical standards, Reusable frameworks & components, Technical Team (context-map rows) | no | when they exist |
| Deployment, operability, reliability and observability considerations | What the choice means for running the product | Delivery engineer; Site reliability engineer (graph edges) | no | Open: whether they are a condition of recording |
| The engineers' agreement | That a choice inside the product is agreed | Product engineer, with the Delivery engineer and Site reliability engineer where it touches running the product (Product Development 16) | no | for a choice that changes neither cost, vendors nor the whole product |
| The team's consensus record | That a choice that changes cost, vendors or the whole product, or a request for an exception, is agreed by the team; this record is the business decision the choice implements | Consensus decisions & escalation (Product Development 16) | no | for a choice that changes cost, vendors or the whole product, and before a request is passed on |
| Standards' decision on an exception | Granted or refused, after the Technical Team's advice | Standards, Management Team (context map, "the decision back") | no | when an exception was asked for |
| The business decision the choice implements | Which decision of the team the choice carries out: for a consensus choice, the team's consensus record | Consensus decisions & escalation (Product Development 16) | no | always; where the record is held is open (open question 3) |
| Links to the Domain Decision Records the choice rests on | Which business rules' Domain Decision Records, in the Model decision record, the architecture choice rests on | Domain modeling & context mapping (Model decision record, `pt:capability/model-decision-record`), on the row "Links between Domain Decision Records and ADRs, both ways" (Product Ontology 3) | no | only when the choice rests on a business rule (third open register, pt3-033, R3-W7; fourth open register, pt4-034) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The recorded architecture decision | The choice, its reason, the business decision it implements, and any exception granted it rests on | Product engineering and the team; DevOps and SRE build and run to it (same domain) | no |
| A request for an exception to an approved standard | Which standard, the need and its reason | Standards, Management Team (context map, "Requests for an exception to an approved standard") | no |
| A team's request for a standard, a revision or a retirement | The need and the team's reasons; no event, the receiver takes it as an input fact | Technical standards, Technical Team (two-way row "Product engineering \| technical standards", tech3-032; fourth open register, pt4-070) | no |
| The hosting or provider chosen, to buy | The architecture choice of hosting or a provider, to be bought | Purchasing & outside services (Product Development 16; no context-map row yet from Product engineering) | no |
| The shared architecture decision records | The team's architecture decision records, when it chooses to share them | Decision input to standards, Technical Team (Architecture & Standards 2; sharing is voluntary; the context-map row is still to be added) | no |

## Preconditions

1. Before a choice is recorded: a choice inside the product is agreed by the engineers; a choice that changes cost, vendors or the whole product, hosting and providers among them, is agreed by team consensus, and that consensus record is the linked business decision (scenarios "A choice within the approved standards is recorded with the business decision it implements", "Engineers decide a choice inside the product", "A choice that changes cost, vendors or the whole product needs team consensus"; `pt:catalog/invariant/consensus-not-voting`; Product Development 16).
2. Before a choice is recorded as within the standards: the approved standards that apply are known (scenario "A choice within the approved standards is recorded..."; made true by Standards in the Management Team, through the row "approved standards"). No approved standard is written yet (open question 1).
3. Before a request for an exception is passed to Standards: the team has agreed to ask (scenario "A choice that departs from an approved standard goes to Standards as a request for an exception"; stage 3 of `pt:journey/standards-exception`, candidate).
4. Before a departure is recorded as the product's choice: Standards has granted the exception (scenario "Standards' decision on an exception is applied in the product"; Decisions from review).

## Guarantees

1. A recorded choice stays within the approved standards, or rests on an exception Standards has granted, and is recorded with the business decision it implements (scenarios "A choice within the approved standards is recorded..." and "Standards' decision on an exception is applied in the product").
2. A reference architecture, a proposed standard or a framework the Technical Team offers is treated as advice; only an approved standard binds, and departing from advice needs no exception (scenario "A reference architecture is advice, and only an approved standard binds").
3. A departure from an approved standard leaves this capability only as a request for an exception to Standards; the team never decides an exception, and the departure is not recorded as the choice while undecided (scenario "A choice that departs from an approved standard goes to Standards...").
4. Standards' decision is applied: a granted exception is recorded with the choice; on a refusal the product is built to the standard (scenario "Standards' decision on an exception is applied in the product").
5. No AI agent records a choice by itself; it researches and drafts (scenario "An AI agent's draft is not the product's choice"; graph mode).
6. It buys nothing, signs nothing and contracts no provider: hosting and providers are chosen here as an architecture choice, and then bought in Purchasing & outside services (scenario "Hosting is chosen here and bought through Purchasing"; Product Development 16).
7. A choice that changes cost, vendors or the whole product is recorded only with the team's consensus record linked as its business decision (scenario "A choice that changes cost, vendors or the whole product needs team consensus"; Product Development 16).
8. Architecture decision records stay in Product engineering's own ADR set, not in the Model decision record, and link both ways to the Domain Decision Records of the business rules they rest on (scenario "Architecture decision records stay in Product engineering's ADR set and link to Domain Decision Records both ways"; Product Ontology 3).
9. Sharing the team's architecture decision records with the Technical Team is voluntary; records shared feed Decision input to standards (scenario "Sharing architecture decision records with the Technical Team is voluntary"; Architecture & Standards 2).
10. A team's request for a new standard, a revision or a retirement goes to the Technical Team's Technical standards intake as advice, with the need and the team's reasons; no approval or consensus record is needed first, it decides nothing, and it is kept apart from a request for an exception, which goes to Standards (scenario "A request for a standard, a revision or a retirement goes to Technical standards as advice"; fourth open register, pt4-070, with `tech-architecture-standards`' consent; tech3-032).

It promises nothing about where the record is kept, whether the team may build while a request is pending, or how long Standards takes.

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A choice or a request for an exception is to be recorded or passed on and the team has not agreed it (preconditions 1 and 3) | `pt.not-ready.architecture-choice-not-agreed` | Nothing is recorded or passed on | Take it to the team |
| The team cannot reach consensus on a collective choice | `pt.declined.consensus-not-reached` (existing) | Nothing is recorded | Keep working on it, ask Business Support for coaching, or escalate |
| A choice departs from an approved standard and no exception has been granted (precondition 4) | `pt.declined.choice-departs-from-approved-standard` | The departure is not recorded as the product's choice (guarantee 3) | Choose within the standard, or ask Standards for an exception |
| A departure is to be built to while Standards has not decided the request | `pt.not-ready.standards-exception-not-decided` | Nothing is recorded as granted. Open: whether building may go ahead (open question 4) | Wait for Standards' decision |
| Standards refuses the exception | `pt.declined.standards-exception-refused` | The product is built to the standard (guarantee 4) | Choose within the standard |
| The team is asked to decide an exception to an approved standard itself | `pt.not-permitted.matter-reserved-outside-team` (existing) | No exception is decided here (guarantee 3) | Ask Standards (Management Team) |
| A recorded architecture decision is looked for and none exists | `pt.not-found.architecture-decision-not-found` | Nothing is changed | Have the choice made and recorded |
| A choice that changes cost, vendors or the whole product is to be recorded without the team's consensus record | `pt.not-ready.architecture-choice-not-agreed` | Nothing is recorded (guarantee 7) | Take it to the team for consensus |
| A choice must be checked against an approved standard and none is written | `pt.undecided.approved-standards-not-written` | Open | Stop and raise the open question (open question 1) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1 and the `pt.declined.consensus-not-reached` row, where the choice is collective.
- Guarantees 2 to 4 rest on the Product Team context map (design principle 3 and the conformist relationship with the Management Team) and on the Decisions from review row on exceptions, not on a catalog rule entry.
- Guarantee 5 rests on the candidate mode in the graph.

## Related capabilities

Edges within `pt:journey/production-environment-establishment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/architecture-and-framework-selection` | precedes | `pt:capability/production-infrastructure-operation` | Stage 1 before stage 2. Mere order: no precondition of Production infrastructure operation names a recorded choice (`pt:catalog/contract/production-infrastructure-operation`) |
| `pt:capability/architecture-and-framework-selection` | precedes | `pt:capability/product-purchasing` | Hosting and providers are an architecture choice made here, then bought through Purchasing & outside services (decisions-steward-survey, Product Development 16) |
| `pt:capability/architecture-and-framework-selection` | precedes | `pt:capability/outside-service-contracting` | Same basis (Product Development 16) |

## Links

- Capability entry: [`../capabilities/architecture-and-framework-selection.md`](../capabilities/architecture-and-framework-selection.md)
- Specification: [`../specifications/architecture-and-framework-selection.feature`](../specifications/architecture-and-framework-selection.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?".
- Cross-domain contracts it relies on: [`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`](../../../technical/knowledge-catalog/contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (frameworks half open). None written for the rows "approved standards", "reference architectures", "technical standards", or "Requests for an exception to an approved standard; the decision back"; the meaning of each is owned on the other side.

## Open questions

Question 4 is for the steward with the entry's open question 1; the rest are parked.

1. **No approved standard is written**, so precondition 2 cannot yet be checked.
2. Settled on 7 December 2026 (Product Development 16): engineers decide choices inside the product; choices that change cost, vendors or the whole product need team consensus. Needs agreement from `tech-architecture-standards` and `pt-finance`.
3. **Where the decision is recorded.** The link is settled (Product Development 16: the consensus record is the linked business decision), and the architecture decision records stay in Product engineering's ADR set, linked both ways to Domain Decision Records (Product Ontology 3); where the team's consensus records are kept is not.
4. Hosting and providers: settled on 7 December 2026 (Product Development 16), an architecture choice made here, then bought through Purchasing & outside services. Still open: whether building may go ahead while a request for an exception is with Standards.
5. **No cross-domain contract for the exception row**; it is the Management Team's to write (`mgmt-shared-operations`).
6. **Guarantee 6 has no scenario.**
