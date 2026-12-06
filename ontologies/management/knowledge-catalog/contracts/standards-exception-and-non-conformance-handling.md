---
id: mgmt:catalog/contract/standards-exception-and-non-conformance-handling
status: draft
steward: TBD
version: 0.1.0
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
---

# Standards exception and non-conformance handling: capability contract

Promises a team that its request for an exception to an approved standard is decided in Standards, after the Technical Team's advice, and that it is told the decision; and promises that a reported shortfall against an approved standard is assessed with the Technical Team's advice before anything follows. It corrects nothing in a product and never makes a correction a routine gate.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for an exception | Which approved standard, for which product, and what departure the team asks for | Product engineering (Product Team; context-map row). Open: from other teams, no row | no | for a request |
| The report of a shortfall | That a product or shared service does not meet an approved standard, and which | Certification and external audits (Standards, same subdomain) for certification findings. Open: from pipeline checks (Technical Team), control testing (Compliance), reviews or teams, no row | no | for a shortfall |
| The Technical Team's advice | The technical effect of the requested exception, or of the shortfall | Technical standards (Technical Team; `tech:capability/standards-exception-advice`; context-map row for requests) | no | always |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed assessment | A draft assessment of the request or shortfall, prepared for the decision (*Proposed* shape; the mode is AI-assisted) | Standards steward | no |
| The decision on the request | Exception granted or refused | Product engineering (Product Team; "the decision back") | no |
| The decision on a shortfall | What follows from the shortfall. Open: the options (entry, open question 1) | Open | no |
| The risk of an accepted exception or an open shortfall | That an exception or shortfall carries a risk | Enterprise risk. Open: no context-map row (entry, open question 4) | no |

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

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is sought and the Technical Team's advice is not in | `mgmt.not-ready.exception-advice-not-received` (new) | Nothing is decided (guarantees 2 and 4) | Waits for the advice |
| The standard named is not an approved, published standard | `mgmt.not-found.standard-not-published` (new; also proposed for standards publication) | Nothing is decided; an unpublished standard binds no team | Checks which standard is meant |
| Standards refuses the exception | `mgmt.declined.exception-refused` (new) | The approved standard still applies (guarantee 3) | The team meets the standard; it may ask again with a changed request. Open: whether and how |
| The standard embeds a security policy or a legal obligation | `mgmt.undecided.exception-to-policy-or-obligation-route` (new) | Nothing is decided by Standards alone | Stops and raises the open question (entry, open question 2) |
| A team does not correct a shortfall | `mgmt.undecided.uncorrected-shortfall-handling` (new) | Nothing is imposed as a gate | Stops and raises the open question (entry, open question 1) |
| The request comes from a team no context-map row links to Standards for it | `mgmt.undecided.exception-request-route-for-team` (new) | Open | Stops and raises the open question (entry, open question 6) |
| A shortfall report is to arrive from a pipeline check or control testing and no row carries it | `mgmt.undecided.shortfall-report-link-not-agreed` (new) | Nothing is received on an assumed link | Stops and raises the open question (entry, open question 5) |
| The risk of an accepted exception or open shortfall is to reach Enterprise risk and no row carries it | `mgmt.undecided.exception-risk-link-not-agreed` (new) | The decision stands in Standards; nothing is passed on an assumed link | Stops and raises the open question (entry, open question 4) |
| Conditions, an end date or a review of an exception are needed | `mgmt.undecided.exception-register-and-review` (new) | Open | Stops and raises the open question (entry, open question 3) |

## Rules enforced

No catalog rule yet. From the Management domain map, Decisions from review ("A team asks Standards for an exception, and Standards decides after the Technical Team's advice"): preconditions 2 and 3, guarantees 1 and 2. From the Standards row ("Only approved standards bind teams"): precondition 1, guarantee 3. From the context-map design rules (no routine approval gates for Product Teams): guarantee 5 and the uncorrected-shortfall error.

## Related capabilities

Only edges to capabilities of `mgmt:journey/certification-and-external-audit`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Certification and external audits (`mgmt:capability/certification-and-external-audits`) | precedes | Standards exception and non-conformance handling | Stage 4 (the audit and its findings, recorded in Standards) before stage 5. Not `triggers`: no source says a finding starts this capability by itself |
| Standards exception and non-conformance handling | parallel_with | Control remediation follow-up (`mgmt:capability/control-remediation-follow-up`) | Both in stage 5; no source orders them or splits the findings between them (entry, open question 7) |

## Links

- Capability entry: [`../capabilities/standards-exception-and-non-conformance-handling.md`](../capabilities/standards-exception-and-non-conformance-handling.md)
- Specification: [`../specifications/standards-exception-and-non-conformance-handling.feature`](../specifications/standards-exception-and-non-conformance-handling.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts: [`standards-to-product-engineering-exception-requests-and-decisions`](standards-to-product-engineering-exception-requests-and-decisions.md). The Technical Team's advice travels on a row the Technical Team owns ("advice on a team's request for an exception"); no contract for it yet.

## Open questions

1. What follows an uncorrected shortfall (entry, open question 1).
2. Exceptions to a standard that embeds a security policy or a legal obligation (entry, open question 2).
3. Register, conditions, end dates and review of exceptions (entry, open question 3).
4. The links to Enterprise risk, from pipeline checks and control testing, and from teams other than Product Teams (entry, open questions 4 to 6).
5. How certification findings are split between this capability and control remediation follow-up (entry, open question 7).
