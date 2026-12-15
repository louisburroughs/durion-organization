---
id: pt:catalog/capability/support-issue-pattern-capture
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/support-issue-pattern-capture]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support and Customer feedback & discovery)
  - ontologies/product-team/domain-models/context-map.md (section 1, rows "questions & complaints" and "grounded answers"; section 2, Customer Experience shared kernel)
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/08-how-to-build.md (steps 20 and 21)
  - pt:catalog/contract/support-request-handling
  - pt:catalog/capability/feedback-collection-and-consolidation
  - pt:catalog/capability/bundle-indexing-and-competency-testing
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
---

# Support issue pattern capture

Recording recurring questions and complaints in a form suited to analysis in feedback and discovery. (Graph description; candidate capability, `props.status: candidate`, `basis: proposal`.) It passes on no single request (that is Support request handling, guarantee 6) and states no need: it records what recurs across support requests, as evidence.

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team (`pt:subdomain/customer-support`): "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to Customer feedback & discovery as the "destination of questions and complaints as raw signals". Both subdomains are in one domain, which shares one model of customer, account, request and feedback (context map, section 2), and the row "questions & complaints" (Customer support to Customer feedback & discovery, "Questions reveal gaps") carries what it records. No cross-domain contract is needed for it.

In *Checking the ontology before a release* the recurring questions are also wanted for competency testing, which sits in Catalog stewardship & change control (Product Ontology domain). No context-map row runs from Customer support to that subdomain: the only row between them runs the other way ("grounded answers"). See Open questions 1.

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Customer insight steward (`pt:role/customer-insight-steward`): "Agreement on the form of recorded patterns for feedback analysis".
- In the journeys, beside it: the Education content author (help-content gaps, *Resolving a customer support request*, stage 6; training need, *Designing and delivering customer training*, stage 1), the Catalog steward (*Correcting a wrong catalog entry*, stage 1) and the Domain modeler and Catalog steward (*Checking the ontology before a release*, stage 5). None of them has an edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: "Tagging and clustering recurring questions and complaints is classification AI can do unattended, with outcomes reviewed in feedback and discovery." Which role reviews, and how, is not recorded (open question 3).

## Starts when

Questions and complaints have been raised in customer support requests and recorded with their resolutions in Customer support (`pt:catalog/contract/support-request-handling`). In the journeys:

- *Resolving a customer support request* (`pt:journey/support-request-resolution`), stage 6, "Capture of recurring questions and help-content gaps".
- *Resolving a customer complaint* (`pt:journey/customer-complaint-resolution`), stage 6, "Capture of the complaint as a customer signal".
- *Checking the ontology before a release* (`pt:journey/pre-release-ontology-check`), stage 5, "Testing of competency questions": a release of the product is being prepared.
- *Turning customer feedback into roadmap needs*, stage 1; *Designing and delivering customer training*, stage 1; *Correcting a wrong catalog entry*, stage 1; *Reviewing whether an improvement achieved its aim*, stage 3.

## Ends when

Each question or complaint that recurs is recorded as a support issue pattern (*Proposed name*): what recurs, how often, and the support requests it was seen in, in the form agreed with the Customer insight steward, and is available to Customer feedback & discovery over the row "questions & complaints". A recurring question that Customer support could not answer from the approved catalog is marked as such in the pattern (*Proposed* shape; guide 8, step 21, point 6: "A question that support, sales or an agent could not answer is a gap").

## Exceptions

Settled by the sources:

- **A recurring question support could not answer from the approved catalog is a gap now.** It is sent to Catalog stewardship & change control, which gathers all findings into one pre-release report for Release planning; "no support input" is reported there as a separate gap (steward survey, Product Ontology 11).
- A pattern is asked for as a stated need for the roadmap or as a decision. It is neither: needs are stated in Customer need synthesis, and the roadmap is the team's consensus (Customer insight steward's role description; context map, "The roadmap is a collective decision"; [consensus, not voting](../invariants/consensus-not-voting.md)).
- A pattern is to be treated as a rule of the product, or as a correction of the catalog. It is evidence only; meaning changes only through the catalog ([evidence becomes knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)).

Not settled; each is an open question:

- Recurring or unanswered questions are to be used in competency testing, or a suspected catalog error is to reach Catalog stewardship & change control (no context-map row; the pre-release gap is settled, above).
- No form of recorded patterns has been agreed with the Customer insight steward.
- A pattern would name a customer, a customer contact or what a person said.
- What counts as "recurring" (no threshold is recorded).

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): a pattern informs the roadmap and decides nothing.
- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): a pattern changes no meaning in the catalog.
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; no requirement for support patterns is written.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): patterns are records the team keeps itself; no period is recorded.
- That patterns are recorded with no person approving each one rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: support requests can hold personal data of customer contacts. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/pre-release-ontology-check`, Checking the ontology before a release | 5, Testing of competency questions |
| `pt:journey/support-request-resolution`, Resolving a customer support request | 6, Capture of recurring questions and help-content gaps |
| `pt:journey/customer-complaint-resolution`, Resolving a customer complaint | 6, Capture of the complaint as a customer signal |
| `pt:journey/feedback-to-roadmap`, Turning customer feedback into roadmap needs | 1, Collection and consolidation of feedback |
| `pt:journey/customer-training-programme`, Designing and delivering customer training | 1, Identification of the training need |
| `pt:journey/catalog-error-correction`, Correcting a wrong catalog entry | 1, Report of the suspected error |
| `pt:journey/improvement-outcome-review`, Reviewing whether an improvement achieved its aim | 3, Collection of usage, feedback and support signals |

This entry was written for the first journey; the others were read for inputs and outputs.

## Specification

[`../specifications/support-issue-pattern-capture.feature`](../specifications/support-issue-pattern-capture.feature)

## Contract

[`../contracts/support-issue-pattern-capture.md`](../contracts/support-issue-pattern-capture.md) (draft). No cross-domain contract: the row it uses runs inside the Customer Experience domain, and no row carries patterns to Product Ontology.

## Open questions

1. **Hand-over to competency testing.** Partly settled (Product Ontology 11): unanswered recurring questions go to Catalog stewardship & change control as gaps for the pre-release report; the row that carries them and their use in competency testing stay open. The graph makes Customer support the "source of unanswered questions as competency questions" for Bundle indexing and competency testing, and stage 5 of the pre-release check puts both capabilities together; no context-map row runs from Customer support to Catalog stewardship & change control (the same gap as `pt:catalog/capability/bundle-indexing-and-competency-testing`, open question 4). A suspected catalog error in *Correcting a wrong catalog entry*, stage 1, is sent de-identified by `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error` (*Proposal*; open register 5, pt5-055, option B; P-67) and received by Rule correctness review as a signal (P-61).
2. **Customer details.** Whether a pattern, or an unanswered question taken from one, may carry a customer's or a customer contact's details. No privacy requirement is published to Customer support for this.
3. **Review.** The mode reason says outcomes are "reviewed in feedback and discovery"; which role reviews (the entry takes the Customer insight steward, *Proposed*) and when are not recorded.
4. **The form of recorded patterns.** The graph gives the Customer insight steward "agreement on the form"; no form is recorded, and whether patterns may be recorded before one is agreed is not decided.
5. **What counts as recurring.** No threshold or period is recorded; none is set here.
6. **Overlap with Support request handling**, which already passes questions and complaints to Customer feedback & discovery (its guarantee 6). Whether pattern capture replaces that hand-over or adds to it is not recorded.
7. **How long patterns are kept**: the retention schedule publishes no period for them.
8. **Roles named in the journeys** (Education content author, Catalog steward, Domain modeler) have no edge to the capability; the roles are candidates (parked in the Management domain map's open questions).
