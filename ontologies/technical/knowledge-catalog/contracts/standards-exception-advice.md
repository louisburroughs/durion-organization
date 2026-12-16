---
id: tech:catalog/contract/standards-exception-advice
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/standards-exception-advice
graph_nodes: [tech:capability/standards-exception-advice]
sources:
  - tech:catalog/capability/standards-exception-advice
  - tech:catalog/specification/standards-exception-advice
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-security
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 6 and 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-072)
---

# Standards exception advice: capability contract

Promises the Management Team's Standards subdomain the Technical Team's advice on the technical effect of a team's requested exception to an approved standard, given by the Standards proposer; and promises every team that the advice decides no exception, binds no team and changes nothing in any product. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for an exception | Which approved standard, for which product, and what departure the team asks for (as `mgmt:catalog/contract/standards-exception-and-non-conformance-handling` names it) | Standards (Management Team), which received it from Product engineering; an input fact, not a request to approve | no | always |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | always |
| The architectural effect of the requested exception | The Reference architect's assessment of what the departure would change architecturally (graph contributing role) | Reference architect (`tech:role/reference-architect`); Reference architectures & patterns, same domain | no | always. *Proposed:* Open: whether always or only for some requests |
| *Proposed.* An analysis of the effect prepared with AI help | A working draft of the technical effect (*Proposed* shape; candidate mode AI-assisted) | Technical standards | no | when one is prepared |
| *Proposed.* What the team says about its request | The team's account of why the standard does not fit (graph mode reason: "talk with the team") | Open: Product engineering; no context-map row carries it to Technical standards (entry, open question 6) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The exception advice | The Technical Team's advice on the technical effect of the requested exception. *Proposed:* Open: what it holds (entry, open question 8) | Standards (Management Team), Standards steward, by the context-map row "Proposals to retire a standard, and advice on a team's request for an exception" | no |
| The advice, kept for later revision | What was advised, for use when the standard is revised (`tech:journey/standards-exception-advice`, outcome) | Standards proposer; Technical standards, same subdomain. *Proposed:* Open: how it is kept (entry, open question 7) | no |
| That no advice is given | That the standard named is not an approved, published standard | Standards (Management Team) | no |

## Preconditions

1. A team has asked Standards for an exception to an approved standard, and the request is in Standards (graph: relates_to Standards, "intake of the request"; scenario "The Technical Team's advice on the technical effect of a requested exception is in Standards", Given).
2. The standard concerned is an approved, published standard (`mgmt:capability/standards-publication-and-versioning`; scenario "No advice is given on a standard that is not approved").
3. For the advice to stand: the Standards proposer has given it (graph: owned_by Standards proposer; candidate mode AI-assisted; scenario "An analysis prepared with AI help is not advice until the Standards proposer gives it").

## Guarantees

1. Standards receives the Technical Team's advice on the technical effect of the requested exception, so the request can be decided in Standards ("The Technical Team's advice on the technical effect of a requested exception is in Standards"; domain maps, Decisions from review).
2. The advice decides nothing: the exception is granted or refused only in Standards ("The advice decides nothing and binds no team"; same decision).
3. The advice binds no team and changes nothing in any product; until Standards grants an exception, the approved standard still applies (same scenario; Technical domain map, purpose and scope decision "Architecture & platform services"; Management contract, guarantee 3).
4. *Proposed.* An analysis prepared with AI help is not advice; Standards has no advice until the Standards proposer gives it ("An analysis prepared with AI help is not advice until the Standards proposer gives it"; candidate mode).
5. No exception advice is given on a standard that is not an approved, published standard ("No advice is given on a standard that is not approved").
6. The advice is kept in Technical standards for later revision of the standard (`tech:journey/standards-exception-advice`, outcome; accepted journey). No scenario: how it is kept is open (entry, open question 7).
7. Advice is given only on an exception to an approved standard. A shortfall against a Business Support security policy is an exception request to Business Support's Security policy & risk, not to Standards, and a legal obligation cannot be excepted; no advice is given on either ("No advice is given on an exception to a security policy or a legal obligation"; Management steward-survey decisions, Shared Operations 3). While Standards decides, the standard applies and the risk is entered in the enterprise risk register (same decision); neither is done here.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The advice is to be read or passed to Standards and the Standards proposer has not given it | `tech.not-ready.exception-advice-not-given` (new) | Standards has no advice; a draft analysis is not passed in its place (guarantee 4) | Waits for, or asks for, the advice |
| *Proposed.* Advice is asked about and none exists for the request named | `tech.not-found.no-exception-advice` (new) | Nothing is returned | Checks which request is meant |
| The standard named is not an approved, published standard | `mgmt.not-found.standard-not-published` (existing) | No advice is given (guarantee 5); an unpublished standard binds no team | Checks which standard is meant |
| The advice is asked to grant or refuse an exception, to bind a team, or to change a team's product | `tech.declined.exception-advice-is-not-a-decision` (new) | Nothing is decided or changed (guarantees 2 and 3) | Standards decides the exception; the team changes its own product |
| *Proposed.* A team asks for advice on an exception before it has asked Standards | `tech.undecided.exception-advice-before-request` (new) | No advice is given on an assumed route | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Advice is asked on a shortfall against an approved standard, not on a request for an exception | `tech.undecided.exception-advice-on-shortfall` (new) | No advice is given on an assumed link | Stops and raises the open question (entry, open question 3) |
| The exception asked for is to a Business Support security policy | `mgmt.not-permitted.security-policy-exception-outside-standards` (new, Management) | No advice is given (guarantee 7) | The team asks Business Support's Security policy & risk for the exception |
| The exception asked for is to a legal obligation | `mgmt.not-permitted.legal-obligation-not-excepted` (new, Management) | No advice is given; the obligation applies (guarantee 7) | The team meets the obligation |
| *Proposed.* The request comes from a team no context-map row links to Standards for it | `mgmt.undecided.exception-request-route-for-team` (existing) | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The imposed change is a mandatory cross-team change or an ending AI model, not an approved standard, and an exception or a later date is wanted | `tech.undecided.exception-to-imposed-change-not-a-standard` (new) | No advice is given on an assumed route; the change stays as imposed | Stops and raises the open question (entry, open question 1); for a missed fixed date, `mgmt.undecided.missed-fixed-date-handling` |

## Rules enforced

Recorded lines the contract rests on:

- Engineering principles named by the accepted specification: [architecture](../policies/engineering-principles-architecture.md) (EP-ARC-04), [security](../policies/engineering-principles-security.md) (EP-SEC-15). Which term each enforces is open.
- Technical and Management domain maps, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?": precondition 1, guarantees 1 and 2.
- "Only approved standards bind teams" (Technical standards row; Management Standards row): precondition 2, guarantees 3 and 5.
- Technical domain map, purpose ("Demonstrate, don't police") and scope decision "Architecture & platform services": guarantee 3 and `tech.declined.exception-advice-is-not-a-decision`.

## Related capabilities

Edges to other capabilities of `pt:journey/external-change-into-roadmap` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Standards exception and non-conformance handling (`mgmt:capability/standards-exception-and-non-conformance-handling`) | requires | Standards exception advice | Its precondition 2 ("For a decision: the Technical Team has given its advice") holds only because this capability gave the advice (guarantee 1; domain maps, Decisions from review) |

Not reported: the request reaches Standards before the advice (precondition 1), but the receipt and the decision are one Management capability, so an edge from it to this one would make a loop with the edge above. No edge to Roadmap prioritization, Consensus decision-making, Mandatory change planning or Roadmap item handoff: no source shows the advice reaching them; the team hears Standards' decision, not the advice (entry, open question 6).

## Links

- Capability entry: [`../capabilities/standards-exception-advice.md`](../capabilities/standards-exception-advice.md)
- Specification: [`../specifications/standards-exception-advice.feature`](../specifications/standards-exception-advice.feature)
- Rules: [`engineering-principles-architecture`](../policies/engineering-principles-architecture.md); [`engineering-principles-security`](../policies/engineering-principles-security.md).
- Decisions: Technical domain map and Management domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts it relies on: [`technical-standards-to-standards-retirement-proposals-and-exception-advice.md`](technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (draft, written with this contract); Management Team: [`standards-to-product-engineering-exception-requests-and-decisions`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-exception-requests-and-decisions.md) (the request and the decision back).

## Open questions

1. What an exception means in `pt:journey/external-change-into-roadmap` when the imposed change is not an approved standard (entry, open question 1).
2. Advice to a team before it asks Standards, as `pt:journey/standards-exception` stages it (entry, open question 2).
3. Advice on a shortfall (entry, open question 3). Settled in part: a team that cannot meet a standard asks Standards for an exception, decided after this advice, and certification findings go to Compliance (Shared Operations 3). Advice on a shortfall not brought as a request stays open.
4. Settled: a security-policy shortfall is an exception request to Business Support's Security policy & risk, and a legal obligation cannot be excepted (Shared Operations 3; guarantee 7). Where an approved standard only embeds such a policy or obligation, which part is excepted in Standards is not stated (entry, open question 4).
5. Requests from teams other than Product Teams, including the Technical Team's own (entry, open question 5).
6. Whether the requesting team receives the advice, and how the talk with the team happens with no context-map row (entry, open question 6); the fifth input rests on it.
7. How the advice is kept for later revision (entry, open question 7).
8. What the advice holds and by when (entry, open question 8).
