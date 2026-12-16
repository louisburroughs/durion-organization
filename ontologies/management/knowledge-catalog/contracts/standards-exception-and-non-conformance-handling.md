---
id: mgmt:catalog/contract/standards-exception-and-non-conformance-handling
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/standards-exception-and-non-conformance-handling
graph_nodes: [mgmt:capability/standards-exception-and-non-conformance-handling]
sources:
  - mgmt:catalog/capability/standards-exception-and-non-conformance-handling
  - mgmt:catalog/specification/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/certification-and-external-audits
  - mgmt:catalog/contract/control-remediation-follow-up
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-07)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018; R-26)
---

# Standards exception and non-conformance handling: capability contract

Promises a team that its request for an exception to an approved standard is decided in Standards, after the Technical Team's advice, and that it is told the decision; and promises that a reported shortfall against an approved standard is assessed with the Technical Team's advice before anything follows. It corrects nothing in a product and never makes a correction a routine gate.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for an exception | Which approved standard, for which product, and what departure the team asks for | Product engineering (Product Team; context-map row). *Proposed:* Open: from other teams, no row | no | for a request |
| The report of a shortfall | That a product or shared service does not meet an approved standard, and which | A team, a review or a check the team chose to run. Certification findings go to Compliance, not here (Shared Operations 3). *Proposed:* Open: from the Technical Team's checks or Compliance's control testing, no row | no | for a shortfall |
| The Technical Team's advice | The technical effect of the requested exception; *Proposed:* or of the shortfall (the row names advice on requests only) | Technical standards (Technical Team; `tech:capability/standards-exception-advice`; context-map row for requests) | no | always |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed assessment | A draft assessment of the request or shortfall, prepared for the decision (*Proposed* shape; the mode is AI-assisted) | Standards steward | no |
| The decision on the request | Exception granted or refused; a granted exception states its conditions (or "none beyond the stated scope"), its end date and its review at lapse (mgmt2-054) | Product engineering (Product Team; "the decision back") | no |
| The outcome of the review at lapse | That a granted exception has ended, been renewed (with new conditions, end date and review), or been turned into a change to the standard (mgmt2-054) | Product engineering (Product Team; "the decision back"); Enterprise risk, to close or reassess the risk entry (context-map row Standards to Enterprise risk, "Risk of an accepted exception or an open shortfall"; Shared Operations 3) | no |
| The decision on a shortfall | That the team may ask for an exception and the standard applies meanwhile (Shared Operations 3) | The team | no |
| The risk of an accepted exception or an open shortfall | That an exception or shortfall carries a risk, for entry in the enterprise risk register (Shared Operations 3) | Enterprise risk (context-map row Standards to Enterprise risk, "Risk of an accepted exception or an open shortfall"; Shared Operations 3) | no |

## Preconditions

1. The standard concerned is an approved, published standard (`mgmt:capability/standards-publication-and-versioning`; scenario "A team does not grant itself an exception", Given).
2. For a decision: the Technical Team has given its advice (Management domain map, Decisions from review; scenario "No exception is decided before the Technical Team's advice").
3. For a request: a team has asked Standards for the exception (context map, Product Teams to Standards; scenario "A team's request for an exception is decided in Standards after the Technical Team's advice", Given).

## Guarantees

1. A request is decided in Standards, granted or refused, and the team is told the decision ("A team's request for an exception is decided in Standards after the Technical Team's advice").
2. No request is decided before the Technical Team's advice is in ("No exception is decided before the Technical Team's advice").
3. Without a decision from Standards granting an exception, the approved standard still applies; a team does not grant itself an exception ("A team does not grant itself an exception").
4. A reported shortfall is assessed with the Technical Team's advice, and nothing follows from it in Standards until that advice is in ("A reported shortfall is assessed with the Technical Team's advice before anything is decided").
5. It corrects nothing in a product or service; correction is the team's own work (graph: Product engineering, "correction of shortfalls in its product"). From the entry; no scenario.
6. A team that cannot meet an approved standard asks for an exception; the risk is entered in the enterprise risk register, the standard applies meanwhile, and nothing is imposed as a gate ("A team that cannot meet a standard asks for an exception and the standard applies meanwhile"; Shared Operations 3).
7. Checks are offered to teams, not forced into their pipelines ("Checks are offered, not forced"; Shared Operations 3).
8. An exception to a Business Support security policy is not decided in Standards: that request is for Security policy & risk. No exception to a legal obligation is granted ("A shortfall against a security policy goes to Security policy & risk"; "A legal obligation cannot be excepted"; Shared Operations 3).
9. Certification findings go to Compliance and are not handled here as shortfalls ("Certification findings go to Compliance"; Shared Operations 3).
10. A failed packaged ontology check or a stale catalog entry is a non-conformance here only where an approved standard requires the check; otherwise it is a finding the Product Team weighs ("A failed ontology check is a non-conformance only where a standard requires it"; Knowledge Engineering 2, Technical).

11. The exceptions register is the record kept here: each decision, granted or declined, is recorded with its reasons; Enterprise risk's register holds only the risk entry each exception creates (mgmt-068; "The exceptions register is kept in Standards").
12. No exception is open-ended: every exception granted records its conditions (or "none beyond the stated scope"), an end date and a review at lapse (mgmt2-054; "A granted exception records its conditions, an end date and a review at lapse").
13. At lapse the exception ends unless it is renewed, or the review turns it into a change to the standard; Enterprise risk's risk entry for it is closed or reassessed with it (mgmt2-054; "At lapse an exception ends unless renewed"). A change to the standard follows the usual route (the Technical Team proposes, Standards approves); the review proposes nothing itself.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is sought and the Technical Team's advice is not in | `mgmt.not-ready.exception-advice-not-received` (new) | Nothing is decided (guarantees 2 and 4) | Waits for the advice |
| The standard named is not an approved, published standard | `mgmt.not-found.standard-not-published` (new; also proposed for standards publication) | Nothing is decided; an unpublished standard binds no team | Checks which standard is meant |
| The exception is refused in Standards | `mgmt.declined.exception-refused` (new) | The approved standard still applies (guarantee 3) | The team meets the standard; it may ask again with a changed request. *Proposed:* Open: whether and how |
| The exception asked for is to a Business Support security policy | `mgmt.not-permitted.security-policy-exception-outside-standards` | Nothing is decided in Standards (guarantee 8) | Takes the request to Business Support's Security policy & risk |
| The exception asked for is to a legal obligation | `mgmt.not-permitted.legal-obligation-not-excepted` | No exception is granted; the obligation applies (guarantee 8) | Meets the obligation; for the obligation itself, Compliance |
| A certification finding is sent here as a shortfall | `mgmt.not-permitted.certification-finding-handled-in-compliance` | Nothing is decided here (guarantee 9) | Sends the finding to Compliance |
| *Proposed.* The request comes from a team no context-map row links to Standards for it | `mgmt.undecided.exception-request-route-for-team` (new) | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A shortfall report is to arrive from a pipeline check or control testing and no row carries it | `mgmt.undecided.shortfall-report-link-not-agreed` (new) | Nothing is received on an assumed link | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The end date or the review interval of an exception would need a maximum length or interval, and policy sets none | `mgmt.undecided.exception-register-and-review` (new; narrowed by mgmt2-054 to the maximum length and the review interval, which are policy content) | The exception is not granted on an assumed maximum; conditions, an end date and a review at lapse are still recorded for every exception (guarantee 12) | Stops and raises the open question (entry, open question 3) |

## Rules enforced

No catalog rule yet. From the Management domain map, Decisions from review ("A team asks Standards for an exception, and Standards decides after the Technical Team's advice"): preconditions 2 and 3, guarantees 1 and 2. From the Standards row ("Only approved standards bind teams"): precondition 1, guarantee 3. From the context-map design rules (no routine approval gates for Product Teams): guarantee 5.

## Related capabilities

Only edges to capabilities of `mgmt:journey/certification-and-external-audit`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
None in `mgmt:journey/certification-and-external-audit` now: certification findings go to Compliance (Shared Operations 3), so the earlier edges (Certification and external audits precedes this capability; this capability parallel_with Control remediation follow-up) are proposed for removal. The accepted journey (round 4b) still uses this capability at stage 6; whether to drop that use given Shared Operations 3 is open.

## Links

- Capability entry: [`../capabilities/standards-exception-and-non-conformance-handling.md`](../capabilities/standards-exception-and-non-conformance-handling.md)
- Specification: [`../specifications/standards-exception-and-non-conformance-handling.feature`](../specifications/standards-exception-and-non-conformance-handling.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts: [`standards-to-product-engineering-exception-requests-and-decisions`](standards-to-product-engineering-exception-requests-and-decisions.md); [`standards-to-enterprise-risk-exception-and-shortfall-risk`](standards-to-enterprise-risk-exception-and-shortfall-risk.md) (third open register, mgmt3-018). The Technical Team's advice travels on a row the Technical Team owns ("advice on a team's request for an exception"); no contract for it yet.

## Open questions

1. Decided (Shared Operations 3): an exception request, the risk registered, the standard applying meanwhile.
2. Decided (Shared Operations 3): a security policy goes to Security policy & risk, a legal obligation cannot be excepted; no row yet carries such a request to Security policy & risk.
3. Decided (mgmt-068): the register of exceptions is this capability's record. Decided (mgmt2-054): conditions, an end date and a review at lapse for every exception; at lapse it ends unless renewed or turned into a change to the standard; the risk entry is closed or reassessed with it (guarantees 12 and 13). Still open: the maximum length and the review interval (policy content; entry, open question 3).
4. Decided: the link to Enterprise risk is the row Standards to Enterprise risk (Shared Operations 3); `mgmt.undecided.exception-risk-link-not-agreed` is retired (The Board, C-07, 10 December 2026); the cross-domain contract and its two events are written (third open register, mgmt3-018). Decided (The Board, R-26): in a Product Team the Governance liaison sends an exception request and the Product engineer prepares it. Still open: the links from checks and control testing, and from teams other than Product Teams (entry, open questions 5 and 6).
5. Decided (Shared Operations 3): certification findings go to Compliance.
