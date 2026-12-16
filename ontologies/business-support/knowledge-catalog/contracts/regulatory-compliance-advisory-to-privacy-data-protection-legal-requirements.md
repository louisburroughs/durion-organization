---
id: bss:catalog/contract/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/regulatory-compliance-advisory
  to: bss:subdomain/privacy-data-protection
  carries: legal requirements
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/regulatory-compliance-advisory, bss:subdomain/privacy-data-protection]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/legal-obligation-tracking, bss:catalog/specification/legal-obligation-tracking, bss:catalog/contract/privacy-requirements-publication, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-076)"]
---

# Regulatory & compliance advisory to Privacy & data protection, legal requirements: cross-domain contract

Promises Privacy & data protection, on request, an explanation of a legal requirement of privacy law that binds Durion, with its jurisdiction (Legal 6). Privacy requirements are set from the obligations in Compliance's obligations register, the single source, which Privacy & data protection reads (Legal 14). This contract states no law.

## Context-map link realized

- Business Support context map, section 1, Subdomain connections: "Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law" (`ontologies/business-support/domain-models/context-map.md`).

The link is inside the Business Support Team, between the Legal domain and Data Management & Security (domain coupling: "Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice"). The row names no capability. *Proposed:* this contract reads the providing capability as `bss:capability/legal-obligation-tracking`, from its graph edge to Privacy & data protection ("destination of legal requirements to turn into privacy rules"); the privacy contract leaves which capability hands them over open (open question 1).

## Owner

Regulatory & compliance advisory (Legal) owns the meaning of the legal requirements that are exposed. Privacy & data protection (Data Management & Security) relies on them and owns the privacy requirements it sets from them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An explanation of a legal requirement, on request | What privacy law requires of Durion on the matter asked about, and the jurisdiction of each requirement, as assessed by the third-party expert service and approved by the Regulatory advisor | no | On request (Legal 6), once the Regulatory advisor has approved the assessment |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required to receive the requirements | | no | |
| A question from Privacy & data protection on a matter no obligation in the register covers | The matter for which requirements are to be drafted | no | On request (Legal 6) |

## Permitted interactions

Kind of interface: an agreed message between two domains in partnership.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Regulatory & compliance advisory | Explain a legal requirement of privacy law and its jurisdiction, on request, once the Regulatory advisor has approved the explanation (Legal 6) | Set, publish or change a privacy requirement (that sits in Privacy & data protection); give an explanation the Regulatory advisor has not approved |
| Privacy & data protection | Set and publish privacy requirements from the obligations in Compliance's obligations register, which it reads (Legal 14); ask for an explanation of a legal requirement (Legal 6) | Read the absence of a requirement as "no law applies"; treat an unapproved assessment as a legal requirement |
| Either side | | Pass a fact about a person on this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Legal requirements (for privacy) | Business Support | "How they relate to the obligations the Management Team's Compliance publishes is open" (glossary) |
| Privacy requirements | Business Support | Set in Privacy & data protection, not here |
| Third-party expert service (legal) | Business Support | |
| Obligation | Management | The Management glossary notes that no common definition exists |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Requirements are to be drafted and no legal requirements have been handed over for the matter | `bss.not-ready.privacy-legal-requirements-not-received` | Reads Compliance's obligations register; where no obligation covers the matter, asks Regulatory & compliance advisory (Legal 6) |
| A change is relied on that the Regulatory advisor has not approved | `bss.not-ready.obligation-change-not-approved` (renamed by open register bss-076) | Waits; asks the Regulatory advisor |
| Regulatory & compliance advisory is asked to set or publish a privacy requirement | `bss.not-permitted.obligation-tracking-changes-only-the-view` | Sets it in Privacy & data protection |
| *Proposed.* A requirement depends on a US state or Canadian province not recorded as involved | `bss.undecided.jurisdictions-involved-not-listed` | Stops and raises the open question |
| *Proposed.* The outside service does not deliver its assessment | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |

## Links

- Capability contracts on each side: [`legal-obligation-tracking.md`](legal-obligation-tracking.md); [`privacy-requirements-publication.md`](privacy-requirements-publication.md) (its precondition 1 relies on this link; written by the Data Management & Security agent, not changed here).
- Specifications: [`../specifications/legal-obligation-tracking.feature`](../specifications/legal-obligation-tracking.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support steward survey, Legal 14 (Privacy & data protection reads Compliance's register) and Legal 6 (an explanation is given on request); the link is narrowed to an explanation of a legal requirement, on request (approval round 6, consent).

## Open questions

1. Which capability hands the legal requirements over: legal obligation tracking (read here from its graph edge, *Proposed*), or legal constraint explanation when Privacy & data protection asks. Needs agreement from `bss-data-management-security`.
2. How a change is made known.
3. How the legal requirements handed over here relate to the obligations the Management Team's Compliance publishes, and to the separate row "privacy obligations", two-way, between Privacy & data protection and the Management Team: a privacy obligation could reach Privacy & data protection by either path.
4. Which US states' and Canadian provinces' privacy law is in scope: the states and provinces involved are not listed. No privacy law is evidenced in the RAG for this link.
