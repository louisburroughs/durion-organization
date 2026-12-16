---
id: bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/privacy-data-protection
  to: pt:subdomain/knowledge-acquisition-practitioner-research
  carries: privacy requirements
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/privacy-data-protection, pt:subdomain/knowledge-acquisition-practitioner-research]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/privacy-requirements-publication, bss:catalog/specification/privacy-requirements-publication, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/one-exception-route-for-security-and-privacy-policies]
---

# Privacy & data protection to Knowledge acquisition & practitioner research, privacy requirements: cross-domain contract

Promises a Product Team the published privacy requirements it must meet, with an explanation and help to meet them. It does not serve `bss:journey/people-practice-materials-upkeep`, whose destination is People Enablement and has no context-map row; it was written because it is the one row that carries the requirements out to a team.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Privacy & data protection | privacy requirements | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Knowledge acquisition & practitioner research | privacy requirements | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree on what crosses and its direction. The Business Support map names no Product Team subdomain; the Product Team map names one. See Open questions.

## Owner

Privacy & data protection (Business Support Team, Data Management & Security) owns the privacy requirements. Knowledge acquisition & practitioner research (Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published privacy requirements | The requirements every team must meet, each with the jurisdiction of the law behind it and any point left open | no | Once the Privacy officer (`bss:role/privacy-officer`) has approved them; published, so no request is needed |
| An explanation of a requirement | Which published requirements bear on what the team asked, and why | no | When the team asks |
| Help to meet a requirement | That help is offered, and the help itself | no | When the team asks |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A question about a requirement | What the team wants to know, or what help it asks for | no | For an explanation or help; the published requirements need no request |

The link is "Out to the team" in the Business Support map and "Into the Product Team" in the Product Team map, so nothing else is required of the team.

## Permitted interactions

This is a **published constraint with help to meet it**: one of the few things a team must accept as it is (Business Support context map, design principle 2 and the Conformist row; Product Team context map, Business Support Team). It is not a routine approval gate: nothing here approves or refuses a team's research or plan.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Knowledge acquisition & practitioner research (Product Team) | Read the published requirements; ask what one means for its work; ask for help to meet one; decide for itself how to meet them; ask for an exception, which is decided in Security policy & risk using one exception record | Treat a draft as a requirement |
| Privacy & data protection | Publish approved requirements; explain them; help the team meet them | Publish a requirement the Privacy officer has not approved; approve or refuse the team's plan through this link; choose a US state or Canadian province that is not recorded |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Privacy requirements | Business Support | The link's own wording; Business Support glossary, "Privacy requirements" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team relies on a requirement or an explanation that is not approved | `bss.not-ready.privacy-requirements-not-approved` | Uses what is published; waits for the approval |
| *Proposed.* The team asks about a matter no published requirement covers | `bss.not-found.no-privacy-requirement-published` | Raises the need with the Privacy officer |
| The team asks for its plan to be checked, approved or refused | `bss.declined.privacy-publication-is-not-a-check` | Asks for a data protection impact check, or decides itself within the requirements |
| The team asks for an exception to a requirement | *Proposed:* Open: no code is defined yet | Takes the request to Security policy & risk, where it is decided using one exception record (`bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`); the requirement stands as published meanwhile |
| *Proposed.* The team disagrees with a requirement | `bss.undecided.privacy-requirement-exception` | The requirement stands as published; raises the open question |
| *Proposed.* A requirement depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` | Raises the open question |
| *Proposed.* Another Product Team subdomain needs the requirements and no row carries them to it | `bss.undecided.privacy-requirements-handover-message` | Raises the open question |

## Links

- Capability contracts on each side: [`privacy-requirements-publication.md`](privacy-requirements-publication.md). Product Team side: `pt:catalog/contract/research-privacy-safeguards` (inputs "The published privacy requirements" and "An explanation of a requirement, or help to meet it"; output "A question about a requirement").
- Specifications: [`../specifications/privacy-requirements-publication.feature`](../specifications/privacy-requirements-publication.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md), [`../policies/one-exception-route-for-security-and-privacy-policies.md`](../policies/one-exception-route-for-security-and-privacy-policies.md)
- Decisions: none recorded on this link.

## Open questions

1. The requirements apply to every team and, in a Product Team, to more than research: the graph names Product development as the destination, and `bss:journey/privacy-requirements-lifecycle`, stage 5, names the Product engineer. The Product Team map lands the row in Knowledge acquisition & practitioner research alone. Whether this one contract should serve every Product Team subdomain, or further rows are needed, is not recorded.
2. No row carries the requirements to the Technical Team, to the Management Team (other than "privacy obligations", two-way, with Compliance) or to other Business Support domains.
3. Settled (The Board, 15 December 2026): an exception is decided in Security policy & risk using one exception record. Still open: what happens when a team disagrees.
4. How a team is told that a requirement changed (capability entry, open question 7).
5. Whether a team's question may itself hold personal data (for example about research participants), where it would be held and what may be said in an explanation. This contract assumes it holds none.
