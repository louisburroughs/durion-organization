---
id: mgmt:catalog/capability/standards-exception-and-non-conformance-handling
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/standards-exception-and-non-conformance-handling]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards; Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"; open question 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - mgmt:catalog/contract/certification-and-external-audits
  - mgmt:catalog/contract/control-remediation-follow-up
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
---

# Standards exception and non-conformance handling

Receives a team's request for an exception to an approved standard, and reports that a product or service does not meet one, and decides what follows after the Technical Team's advice.

## Where it sits

Standards subdomain, Shared Operations domain, Management Team (domain map, Standards row: Standards "decides a team's request for an exception, after the Technical Team's advice"; Decisions from review: "A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice"). A subdomain says where the responsibility lives; it does not act.

The graph relates it to the Technical Team's Technical standards (advice before an exception is decided, and on the technical effect of a shortfall; `tech:capability/standards-exception-advice`), to the Product Team's Product engineering (requests for exceptions and correction of shortfalls in its product) and to Enterprise risk (destination of the risk an accepted exception or open shortfall creates). The team corrects a shortfall in its own product; this capability corrects nothing.

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), technical judgement alongside the Technical Team's advice on an exception or shortfall.
- Who in a team asks Standards for an exception is a parked role question (domain map, open question 7); the journey map names the Product engineer and the Team governance liaison (Product Team) as candidates.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: intake and tracking can be coded, but deciding an exception weighs risk against a team's needs and needs a person's judgement.

## Starts when

- A team asks Standards for an exception to an approved standard (context map: Product Teams to Standards, "Requests for an exception to an approved standard; the decision back").
- A report shows that a product or shared service does not meet an approved standard: from a check, an audit, a review or a team (Management journey, *Handling a shortfall against an approved standard*, trigger). Checks are offered to teams, not forced into their pipelines (decisions-steward-survey.md, Shared Operations 3). Certification findings go to Compliance, not here (Shared Operations 3).

## Ends when

- For a request: Standards has decided it after the Technical Team's advice, and the team is told the decision.
- For a shortfall: Standards has decided what follows, after the Technical Team's advice.
- For a granted exception: the review at its lapse has been recorded, and the exception has ended, been renewed, or been turned into a change to the standard (open register 2, mgmt2-054).

## Exceptions

Settled by Shared Operations 3 (decisions-steward-survey.md):

- A team cannot meet an approved standard: it asks Standards for an exception, decided after the Technical Team's advice; the risk is entered in the enterprise risk register; the standard applies meanwhile. Nothing is imposed as a gate.
- The shortfall is against a Business Support security policy: it is an exception request to Business Support's Security policy & risk, not to Standards.
- The shortfall is against a legal obligation: no exception can be granted.
- A certification finding: it goes to Compliance.
- A failed packaged ontology check or a stale catalog entry is a finding the Product Team weighs, and the team sets whether it blocks its own pipeline; it is a non-conformance here only where an approved standard requires the check (Technical decisions, Knowledge Engineering 2).

Settled by open register 2, mgmt2-054 (10 December 2026):

- No exception is open-ended. Every exception granted here records its conditions (or "none beyond the stated scope"), an end date, and a review at lapse.
- At lapse the exception ends unless it is renewed, or the review turns it into a change to the standard. Enterprise risk's risk entry for the exception is closed or reassessed with it.

Open:

- The maximum length of an exception and the review interval: policy content, not decided (mgmt2-054).

- The request comes from the Business Support or Technical Team: the domain map says "a team"; the context map carries requests from Product Teams only.

## Rules it depends on

No catalog rule yet. Recorded, not yet as catalog entries:

- A team asks Standards for an exception, and Standards decides after the Technical Team's advice (Management domain map, Decisions from review).
- Only approved standards bind teams (Management domain map, Standards row).
- Interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules; Product Team context map, design principles).

## Used by

- `mgmt:journey/certification-and-external-audit`, stage 6, "Correction of findings".
- Management journey map: *Deciding a request for an exception to a standard* (stages 1 and 4); *Handling a shortfall against an approved standard* (stages 2 and 4); *Retiring an approved standard* (stage 7, closure of related exceptions); handling teams that will miss the date of a mandatory change (stage 7).

## Specification

[`../specifications/standards-exception-and-non-conformance-handling.feature`](../specifications/standards-exception-and-non-conformance-handling.feature)

## Contract

[`../contracts/standards-exception-and-non-conformance-handling.md`](../contracts/standards-exception-and-non-conformance-handling.md) (draft). Cross-domain: [`../contracts/standards-to-product-engineering-exception-requests-and-decisions.md`](../contracts/standards-to-product-engineering-exception-requests-and-decisions.md) (draft).

## Open questions

1. **What follows an uncorrected shortfall.** Decided (Shared Operations 3): the team asks for an exception, the risk is entered in the enterprise risk register and the standard applies meanwhile; there is no gate and no escalation.
2. **Exceptions to a security policy or a legal obligation.** Decided (Shared Operations 3): a security-policy shortfall is an exception request to Business Support's Security policy & risk; a legal obligation cannot be excepted. Still open: no context-map row carries such a request from Standards (or from the team) to Security policy & risk.
3. **Register of exceptions.** Decided (9 December 2026, mgmt-068): no new capability. The exceptions register is the record kept by this capability (each decision, granted or declined, with its reasons: Shared Operations 1), and Enterprise risk's register holds only the risk entry each exception creates. Decided (10 December 2026, mgmt2-054): every exception records its conditions (or "none beyond the stated scope"), an end date and a review at lapse; at lapse it ends unless renewed, or the review turns it into a change to the standard; Enterprise risk's risk entry is closed or reassessed with it; no exception is open-ended. Still open: the maximum length and the review interval, which are policy content (`mgmt.undecided.exception-register-and-review`, narrowed to those two points).
4. **Risk to Enterprise risk.** Decided (Shared Operations 3): the risk is entered in the enterprise risk register, on the context-map row Standards to Enterprise risk ("Risk of an accepted exception or an open shortfall"). `mgmt.undecided.exception-risk-link-not-agreed` is retired (The Board, C-07, 10 December 2026). Still open: no cross-domain contract realizes the row, so no event carries it.
5. Checks are offered, not forced into pipelines (Shared Operations 3). No context-map row carries shortfall reports from the Technical Team's checks or from Compliance's control testing to Standards.
6. Requests from the Business Support and Technical Teams have no context-map row.
7. **Certification findings.** Decided (Shared Operations 3): they go to Compliance. The edge from Certification and external audits to this capability is no longer supported.
8. The Technical Team's advice arrives on the row "Proposals to retire a standard, and advice on a team's request for an exception" (Management context map); the row names advice on requests, not on shortfalls, though the graph has both.
