---
id: tech:catalog/capability/standards-exception-advice
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/standards-exception-advice]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Technical standards; purpose, "Demonstrate, don't police"; scope decision "Architecture & platform services"; Decisions from review, "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team")
  - ontologies/management/domain-models/context-map.md (Technical Team, Standards, same row, "Into the Management Team"; Product Teams, Standards, "Requests for an exception to an approved standard; the decision back")
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards; Decisions from review, same question)
  - ontologies/product-team/domain-models/journey-map.md (Taking an imposed change into the roadmap; Obtaining an exception to a standard)
  - ontologies/management/domain-models/journey-map.md (Deciding a request for an exception to a standard; Handling a shortfall against an approved standard)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journey tech:journey/standards-exception-advice; none agreed)
  - mgmt:catalog/capability/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-072)
---

# Standards exception advice

Advises the Management Team's Standards subdomain on the technical effect of a team's request for an exception to an approved standard, before the request is decided in Standards. The advice decides nothing: Standards decides the exception.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain (domain map: Technical standards "advises on exceptions"; Decisions from review: "A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice"). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Management Team's **Standards** subdomain ("intake of the request; decision on the exception after the advice") and to the Product Team's **Product engineering** ("request to Standards for the exception for its product"). The advice reaches Standards on the context-map row "Proposals to retire a standard, and advice on a team's request for an exception" (Technical map: Out to the team; Management map: Into the Management Team). The receiving capability is `mgmt:capability/standards-exception-and-non-conformance-handling`, whose contract decides nothing before the advice is in (its guarantee 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Reference architect (`tech:role/reference-architect`), "Assessment of the architectural effect of the requested exception".
- **On the receiving side:** Standards steward (`mgmt:role/standards-steward`).
- Who in a team asks Standards for an exception is a parked role question (Management domain map, open question 7).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Each request is a particular case needing technical judgement and talk with the team; AI helps analyse the effect." *Proposed:* an analysis of the effect prepared with AI help is a working draft; the advice is what the Standards proposer gives.

## Starts when

- A team has asked Standards for an exception to an approved standard and Standards has the request (`tech:journey/standards-exception-advice`, trigger and stage 1; Management journey *Deciding a request for an exception to a standard*, stage 1 before stage 2).
- In `pt:journey/external-change-into-roadmap`, stage 4, "Request for an exception, where needed": after the team has re-prioritized its roadmap for an imposed change (stage 3), where the team asks Standards for an exception. When an imposed change calls for one is not recorded (Open questions 1).

## Ends when

Standards has the Technical Team's advice on the technical effect of the requested exception, and can decide (`tech:journey/standards-exception-advice`, outcome: "Standards has the Technical Team's advice and decides the exception; the advice is kept for later revision of the standard"). Keeping the advice for later revision rests on that candidate journey only; how it is kept is not recorded (Open questions 7).

## Exceptions

Settled by a recorded decision or a domain map:

- **The advice decides nothing.** Standards decides the exception, granted or refused (Technical and Management domain maps, Decisions from review).
- **The advice binds no team.** Only standards approved in Standards bind teams; the Technical Team demonstrates rather than polices (Technical domain map, purpose and Decisions from review, "Who approves technical standards?"). Until Standards grants an exception, the approved standard still applies (`mgmt:catalog/contract/standards-exception-and-non-conformance-handling`, guarantee 3).
- **The advice changes nothing in a product.** The Technical Team owns practices and tooling, not execution (scope decision "Architecture & platform services"); each Product Team chooses its own architectures within the approved standards.
- **No advice on a standard that is not approved and published.** An unapproved standard binds no team, so there is nothing to except (Management domain map, Standards row: "Only approved standards bind teams").
- **No advice on a security policy or a legal obligation.** A shortfall against a Business Support security policy is an exception request to Business Support's Security policy & risk, and a legal obligation cannot be excepted (Management steward-survey decisions, Shared Operations 3).
- **What follows the request is Standards'.** A team that cannot meet a standard asks Standards for an exception, decided after this advice; the risk is entered in the enterprise risk register and the standard applies meanwhile; certification findings go to Compliance (Shared Operations 3). None of it is done here.

Not settled; each is an open question:

- Advice given to a team before it asks Standards (Open questions 2).
- Advice on a shortfall not brought as a request (Open questions 3).
- Which part of an approved standard that only embeds a security policy or a legal obligation may be excepted (Open questions 4).
- A request from the Business Support Team or from the Technical Team itself (Open questions 5).

## Rules it depends on

No catalog policy or invariant governs this capability, and none was written. Recorded, not yet as catalog entries:

- A team asks Standards for an exception, and Standards decides after the Technical Team's advice (Technical and Management domain maps, Decisions from review).
- Only approved standards bind teams (Technical domain map, Technical standards row; Management domain map, Standards row).
- Interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (`CLAUDE.md`, context-map design rules).

## Used by

- `pt:journey/external-change-into-roadmap`, stage 4, "Request for an exception, where needed", with Standards exception and non-conformance handling. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/standards-exception-advice` (stage 2), `mgmt:journey/standard-exception-request` (stage 2), `mgmt:journey/standard-non-conformance` (stage 2), `pt:journey/standards-exception` (stage 2) and `bss:journey/policy-non-conformance` (stage 3).
- Decided (tech-072 (b), 9 December 2026; the graph change is listed in the notes): `mgmt:journey/certification-and-external-audit`, a new stage named "Advice on the technical effect of a standards exception" between the external audit (stage 4) and the correction of findings (stage 5), using this capability (its roles are an R row, parked; needs agreement from `mgmt-shared-operations`), so that Standards decides an exception arising from an audit only after this advice (steward survey, Architecture & Standards 6; needs agreement from `mgmt-shared-operations`).

## Specification

[`../specifications/standards-exception-advice.feature`](../specifications/standards-exception-advice.feature)

## Contract

[`../contracts/standards-exception-advice.md`](../contracts/standards-exception-advice.md) (draft). Cross-domain: [`../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md`](../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (draft).

## Personal data

None is needed. A request names a standard, a product and the departure asked for (`mgmt:catalog/contract/standards-exception-and-non-conformance-handling`, Inputs: no personal data), and the advice names its technical effect. No law is stated here.

## Open questions

1. **What an exception means in this journey.** The imposed change may be a mandatory cross-team change, a retired standard or an ending AI model (journey trigger). Only an exception to an approved standard goes to Standards; whether a team may ask for an exception to a mandatory change or a later date, and where, is not decided (`mgmt:catalog/capability/mandatory-cross-team-change-coordination`, open question 2; `pt:catalog/capability/mandatory-change-planning`, open question 2). An exception to a retirement is not described anywhere. Settled in part (steward survey, Architecture & Standards 14): teams must make a declared change by the date, and the Technical Team's method and tooling for it bind only if approved as a standard, so departing from a method that is not a standard needs no exception and no advice here; whether a later date may be asked for is still not decided.
2. **Advice before the request.** `pt:journey/standards-exception` puts "Advice from the Technical Team" (stage 2) before the team agrees to ask (stage 3) and submits to Standards (stage 4), with the Product engineer as a role. The graph description and the domain-map decision make it advice to Standards on a request already made. No context-map row carries exception advice from Technical standards to Product engineering.
3. **Advice on a shortfall.** The Management graph uses this capability in `mgmt:journey/standard-non-conformance` (stage 2), and the Management contract assesses a shortfall "with the Technical Team's advice" (its guarantee 4). The capability's description and the context-map row name advice on requests only (also `mgmt:catalog/capability/standards-exception-and-non-conformance-handling`, open question 8). Settled in part (Shared Operations 3): a team that cannot meet a standard asks Standards for an exception, so the shortfall reaches this capability as a request; certification findings go to Compliance.
4. **A standard that embeds a security policy or a legal obligation.** Settled in part (Shared Operations 3): an exception to a security policy is asked of Business Support's Security policy & risk, and a legal obligation cannot be excepted, so no advice is given on either. Where an approved standard only embeds such a policy or obligation, which part may still be excepted in Standards, with this advice, is not recorded.
5. **Requests from teams other than Product Teams**, including the Technical Team's own: no context-map row carries them to Standards (`mgmt:catalog/capability/standards-exception-and-non-conformance-handling`, open question 6). Where the Technical Team asks, it would advise on its own request.
6. **Whether the requesting team receives the advice**, or only Standards' decision (`mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions`, open question 3); and how "talk with the team" (graph mode reason) happens with no row for it.
7. **Keeping the advice for later revision.** "No capability records exceptions granted so their pattern can inform a revision" (gap, `tech:journey/standards-exception-advice`, stage 4); no register of granted exceptions exists (Management journey, stage 6 gap).
8. **What the advice holds, and by when.** No form, content or time for the advice is recorded; Standards waits for it (Management contract, guarantee 2), so a request may wait without limit.
9. **`bss:journey/policy-non-conformance`, stage 3**, uses this capability on a breach of a Business Support security or privacy policy. No context-map row carries advice from Technical standards to Business Support, and the capability's description is about approved standards. Needs agreement from `bss-data-management-security`.
