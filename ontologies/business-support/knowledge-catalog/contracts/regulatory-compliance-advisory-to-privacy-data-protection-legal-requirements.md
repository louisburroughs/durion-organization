---
id: bss:catalog/contract/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/regulatory-compliance-advisory
  to: bss:subdomain/privacy-data-protection
  carries: legal requirements
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/regulatory-compliance-advisory, bss:subdomain/privacy-data-protection]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/legal-obligation-tracking, bss:catalog/specification/legal-obligation-tracking, bss:catalog/contract/privacy-requirements-publication, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-076)"]
---

# Regulatory & compliance advisory to Privacy & data protection, legal requirements: cross-domain contract

Promises Privacy & data protection the legal requirements of privacy law that bind Durion, each with its jurisdiction, so that privacy requirements can be set from them there. This contract states no law.

**States an old position.** The steward survey decided on 7 December 2026 (Legal 14) that Compliance's obligations register is the single source: Regulatory & compliance advisory passes changes to Compliance, and Privacy & data protection reads the register. Whether this contract and its context-map row ("legal requirements") are retired, or kept for explanation on request only (Legal 6), is for the context-map cartographer and `bss-data-management-security`; until then nothing is handed over under it that does not also go to Compliance.

## Context-map link realized

- Business Support context map, section 1, Subdomain connections: "Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law" (`ontologies/business-support/domain-models/context-map.md`).

The link is inside the Business Support Team, between the Legal domain and Data Management & Security (domain coupling: "Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice"). The row names no capability. *Proposed:* this contract reads the providing capability as `bss:capability/legal-obligation-tracking`, from its graph edge to Privacy & data protection ("destination of legal requirements to turn into privacy rules"); the privacy contract leaves which capability hands them over open (open question 1).

## Owner

Regulatory & compliance advisory (Legal) owns the meaning of the legal requirements that are exposed. Privacy & data protection (Data Management & Security) relies on them and owns the privacy requirements it sets from them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The legal requirements for privacy | What privacy law requires of Durion, and the jurisdiction of each requirement, as assessed by the third-party expert service and approved by the Regulatory advisor | no | Once the Regulatory advisor has approved the change to the view |
| That a legal requirement has changed | A change to what was handed over before | no | When a change is approved. Open: the form of the notice |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required to receive the requirements | | no | |
| Open: a question from Privacy & data protection on a matter no requirement covers | The matter for which requirements are to be drafted | no | The row is one-way; whether Privacy & data protection may ask is not stated (open question 2) |

## Permitted interactions

Kind of interface: an agreed message between two domains in partnership.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Regulatory & compliance advisory | Hand over a legal requirement of privacy law and its jurisdiction once it is approved | Set, publish or change a privacy requirement (that sits in Privacy & data protection); hand over a requirement the Regulatory advisor has not approved |
| Privacy & data protection | Set and publish privacy requirements from the legal requirements; rely on the jurisdiction named | Read the absence of a requirement as "no law applies"; treat an unapproved assessment as a legal requirement |
| Either side | | Pass a fact about a person on this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Legal requirements (for privacy) | Business Support | "How they relate to the obligations the Management Team's Compliance publishes is open" (glossary) |
| Privacy requirements | Business Support | Set in Privacy & data protection, not here |
| Third-party expert service (legal) | Business Support | |
| Obligation | Management | The Management glossary notes that no common definition exists |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Requirements are to be drafted and no legal requirements have been handed over for the matter | `bss.not-ready.privacy-legal-requirements-not-received` | Takes the matter to Regulatory & compliance advisory |
| A change is relied on that the Regulatory advisor has not approved | `bss.not-ready.obligation-change-not-approved` (renamed by open register bss-076) | Waits; asks the Regulatory advisor |
| Regulatory & compliance advisory is asked to set or publish a privacy requirement | `bss.not-permitted.obligation-tracking-changes-only-the-view` | Sets it in Privacy & data protection |
| A requirement depends on a US state or Canadian province not recorded as involved | `bss.undecided.jurisdictions-involved-not-listed` | Stops and raises the open question |
| The outside service does not deliver its assessment | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |

## Links

- Capability contracts on each side: [`legal-obligation-tracking.md`](legal-obligation-tracking.md); [`privacy-requirements-publication.md`](privacy-requirements-publication.md) (its precondition 1 relies on this link; written by the Data Management & Security agent, not changed here).
- Specifications: [`../specifications/legal-obligation-tracking.feature`](../specifications/legal-obligation-tracking.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: none recorded for this link.

## Open questions

1. Which capability hands the legal requirements over: legal obligation tracking (read here from its graph edge, *Proposed*), or legal constraint explanation when Privacy & data protection asks. Needs agreement from `bss-data-management-security`.
2. Whether Privacy & data protection may ask for the legal requirements on a matter (the row is one-way), and how a change is made known.
3. How the legal requirements handed over here relate to the obligations the Management Team's Compliance publishes, and to the separate row "privacy obligations", two-way, between Privacy & data protection and the Management Team: a privacy obligation could reach Privacy & data protection by either path.
4. Which US states' and Canadian provinces' privacy law is in scope: the states and provinces involved are not listed. No privacy law is evidenced in the RAG for this link.
