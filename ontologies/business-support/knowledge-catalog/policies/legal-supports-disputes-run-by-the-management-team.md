---
id: bss:catalog/policy/legal-supports-disputes-run-by-the-management-team
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:capability/dispute-case-support, bss:subdomain/regulatory-compliance-advisory]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md]
---

# The Legal domain supports a dispute; the Management Team runs it

Business Support's Legal domain does not run disputes and litigation. The Management Team owns them as an activity for the corporation, in Disputes & claims. Legal keeps advising Product Teams and supports the case.

## Statement

1. A dispute or claim, by or against the company, is run in the Management Team's Disputes & claims: receiving it, directing the defence, instructing outside counsel and pursuing claims.
2. Business Support's Legal domain advises and supports the case. It runs none.
3. Legal keeps advising Product Teams while a dispute is run.

## Where the rule is recorded

- Business Support domain map, Decisions from review: "Does the Legal domain run disputes and litigation? No. The **Management Team** owns disputes and litigation as an activity for the corporation. Legal keeps advising Product Teams and supports the case." and "Which Management subdomain holds disputes and litigation? A new Risk & Compliance subdomain, **Disputes & claims**. Business Support's Legal domain advises and supports." (`ontologies/business-support/domain-models/domain-map.md`)
- Management domain map, Decisions from review: "Who owns disputes and litigation: receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims against suppliers? The **Management Team**, as an activity for the corporation. Business Support's Legal domain keeps advising Product Teams and supports the case." and "... Disputes & claims covers every claim by or against the company, whoever the other party is." (`ontologies/management/domain-models/domain-map.md`)
- Context maps: "Regulatory & compliance advisory | Legal advice and case support on disputes and litigation | Out to the team" (Business Support, section 4, Management Team) and "Business Support Team | Disputes & claims | Legal advice and case support on disputes and litigation | Into the Management Team" (Management).

## Why it is a policy, not an invariant

It is a choice about where a responsibility sits, recorded in domain maps that are themselves `status: draft`. A recorded decision could change it. It is classified `application-policy`.

## What this entry does not say

- What "supports the case" covers beyond the graph's description of the candidate capability (legal analysis, contract history and earlier advice).
- Who in the Management Team decides to settle (gap in `mgmt:journey/lawsuit-defence`, stage 6). That rule would be the Management Team's to write.
- How the support relates to the outside counsel Disputes & claims instructs.
- Any law on disputes, litigation or the protection of legal advice from disclosure (US or Canada): none is in the RAG.

## Governs

- [`../capabilities/dispute-case-support.md`](../capabilities/dispute-case-support.md)

## Open questions

1. Whether the Management Team's catalog states statement 1 as its own rule; if it does, this entry should point to it and keep statements 2 and 3 only. Needs agreement from `mgmt-risk-compliance`.
