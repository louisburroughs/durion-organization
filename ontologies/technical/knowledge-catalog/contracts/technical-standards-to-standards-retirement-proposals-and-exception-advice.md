---
id: tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: mgmt:subdomain/standards
  carries: "Proposals to retire a standard, and advice on a team's request for an exception"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technical-standards, mgmt:subdomain/standards]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/standards-exception-advice, tech:catalog/specification/standards-exception-advice, tech:catalog/contract/standards-exception-advice, mgmt:catalog/contract/standards-exception-and-non-conformance-handling, tech:catalog/contract/standards-proposal-drafting, mgmt:catalog/contract/technical-standards-approval]
---

# Technical standards to Standards, retirement proposals and exception advice: cross-domain contract

Promises the Management Team's Standards subdomain the Technical Team's advice on a team's request for an exception to an approved standard, and its proposals to retire a standard; and leaves every decision on an exception or a retirement to Standards.

## Context-map link realized

- Technical Team context map, Management Team: "Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Standards | Proposals to retire a standard, and advice on a team's request for an exception | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps use the same words and agree on the direction. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

This contract is written from the exception-advice side (`tech:capability/standards-exception-advice`). The retirement side is written from `tech:capability/standards-proposal-drafting`.

## Owner

Technical standards (Technical Team, Architecture & Standards) owns the meaning of the advice and of a proposal as sent. Standards (Management Team, Shared Operations) is its customer and owns every decision: an exception is decided and a retirement approved there (Technical and Management domain maps, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/standards-exception-advice` (advice) and `tech:capability/standards-proposal-drafting` (retirement proposals). Receiving capability for the advice: `mgmt:capability/standards-exception-and-non-conformance-handling`. Receiving capability for retirement proposals: `mgmt:capability/technical-standards-approval`, decided by Management Team consensus with the CTO's agreement (Shared Operations 1); a refused retirement goes back on the two-way row Technical Team to Standards (management capabilities/technical-standards-approval.md, open question 7).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The exception advice | The Technical Team's advice on the technical effect of a team's requested exception to an approved standard. *Proposed:* Open: what it holds (advice contract, open question 8) | no | Once the Standards proposer has given it (advice contract, guarantees 1 and 4) |
| That no advice is given | That the standard named is not an approved, published standard | no | When the request names such a standard (advice contract, guarantee 5) |
| A proposal to retire a standard | That the Technical Team proposes an approved standard be retired; any team may ask it to (domain maps, Decisions from review). *Proposed:* Open: what a proposal holds, and whether it names a successor | no | Once the Standards proposer has approved it (`tech:catalog/contract/standards-proposal-drafting`, guarantee 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request for an exception | Which approved standard, for which product, and what departure the team asks for | no | Once a team has asked Standards (graph: Standards, "intake of the request"); not carried on this row, which is one-way. *Proposed:* Open: how the request reaches Technical standards |
| The approved standard concerned | The standard and version in force | no | Always (`mgmt:capability/standards-publication-and-versioning`) |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: the advice decides nothing, and a proposal retires nothing until Standards approves it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Give advice on a requested exception once the Standards proposer has given it; propose the retirement of a standard | Grant or refuse an exception; retire a standard; bind a team by advice; change anything in a team's product; *Proposed:* pass an analysis prepared with AI help as advice |
| Standards (Management Team) | Decide the exception after the advice; approve or refuse a retirement; ask for the advice | Decide a request before the advice is in (`mgmt:catalog/contract/standards-exception-and-non-conformance-handling`, guarantee 2) |
| Either side | | Treat the advice as the decision |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved standard | Management glossary; Product Team glossary | Used as both define it |
| Exception to an approved standard | Management glossary; Product Team glossary | Used as both define it |
| *Proposed.* Exception advice | Technical Team | Draft glossary term |
| *Proposed.* Proposal to retire a standard | Technical Team | Draft glossary term |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The advice is expected and the Standards proposer has not given it | `tech.not-ready.exception-advice-not-given` | Waits for the advice; decides nothing (its guarantee 2) |
| The standard named is not an approved, published standard | `mgmt.not-found.standard-not-published` | Checks which standard is meant |
| The advice is treated as granting or refusing the exception, or as binding a team | `tech.declined.exception-advice-is-not-a-decision` | Decides the exception in Standards |
| *Proposed.* Advice is asked on a shortfall, which this row does not name | `tech.undecided.exception-advice-on-shortfall` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: Technical Team: [`standards-exception-advice.md`](standards-exception-advice.md); retirement proposals: [`standards-proposal-drafting.md`](standards-proposal-drafting.md). Management Team: [`standards-exception-and-non-conformance-handling`](../../../management/knowledge-catalog/contracts/standards-exception-and-non-conformance-handling.md); for retirement proposals, [`technical-standards-approval`](../../../management/knowledge-catalog/contracts/technical-standards-approval.md).
- Specifications: [`../specifications/standards-exception-advice.feature`](../specifications/standards-exception-advice.feature)
- Rules: none in a catalog.
- Decisions: Technical and Management domain maps, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"

## Open questions

1. How a request reaches Technical standards: the row is one-way, into the Management Team, and the request travels on the Product Teams to Standards row. Whether Standards passes it on, and on what row, is not recorded.
2. Advice on a shortfall: the Management contract assesses shortfalls with the Technical Team's advice (its guarantee 4); this row names advice on requests only.
3. The retirement side: what a proposal holds, and whether a successor is named. Settled: a team's ask for a retirement reaches Technical standards through the one intake (Q-123; tech3-032).
4. Whether the advice also reaches the requesting team (`mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions`, open question 3).
5. Needs agreement from `mgmt-shared-operations`: the Management side is stated only as its context map, domain map and existing contract state it.
