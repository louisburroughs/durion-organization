---
id: bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/regulatory-compliance-advisory
  to: mgmt:subdomain/disputes-claims
  carries: Legal advice and case support on disputes and litigation
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/regulatory-compliance-advisory, mgmt:subdomain/disputes-claims]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/dispute-case-support, bss:catalog/specification/dispute-case-support, bss:catalog/policy/legal-supports-disputes-run-by-the-management-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)"]
---

# Regulatory & compliance advisory to Disputes & claims, legal advice and case support: cross-domain contract

Promises the Management Team's Disputes & claims, for a dispute or claim it runs, the Legal domain's advice and case support. Disputes & claims runs the dispute; the Legal domain supports it and decides nothing in it.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Regulatory & compliance advisory | Legal advice and case support on disputes and litigation | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map, other teams: "Business Support Team | Disputes & claims | Legal advice and case support on disputes and litigation | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same. The Management map names the Business Support Team and no subdomain; the Business Support map names Regulatory & compliance advisory. Both give one direction only (into the Management Team); neither carries the opening of a dispute, or what the case needs, to the Legal domain (open question 1).

## Owner

Regulatory & compliance advisory (Business Support Team, Legal) owns the meaning of the advice and case support that is exposed. Disputes & claims (Management Team, Risk & Compliance) is the other side and owns the dispute (Decisions from review, "Which Management subdomain holds disputes and litigation?"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The case support | The contract history and the earlier advice found for the case; and, before Disputes & claims instructs outside counsel, the third-party expert service's legal analysis (Risk & Compliance 15) | Open: yes where a party to the dispute is a person or a contact is named | Once a person holding the Regulatory advisor or Contract counsel role hands it over, for a dispute or claim Disputes & claims runs |
| The first reading | The Legal domain's first reading of the matter | Open, as above | Beside intake, without waiting for it to finish (Risk & Compliance 15) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The dispute or claim | That Disputes & claims runs it, and what it concerns | Open, as above | To start. Open: the row is one-way and does not carry it (open question 1) |
| *Proposed.* What the case needs | Which analysis, history or earlier advice is asked for | Open, as above | To start. Open, as above |

## Permitted interactions

This is a **service to the Management Team**: support for an activity it owns. Neither side approves the other's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Disputes & claims (Management Team) | Ask for case support, or not; direct the case, instruct outside counsel and resolve the dispute, with or without the support | Treat the support as a decision in the dispute |
| Regulatory & compliance advisory | Give a first reading beside intake; until outside counsel is instructed, have the case analysed by the third-party expert service; supply the contract history and the earlier advice found | Direct the defence, instruct counsel for the dispute, settle, or decide anything in the dispute; place a hold itself; write a legal analysis in the service's place; supply case analysis once Disputes & claims has instructed outside counsel, whose analysis the case then rests on (Risk & Compliance 15) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Third-party expert service (legal) | Business Support | Whether it is the same party as Disputes & claims' outside counsel is not recorded |
| Matter | Business Support | "The dispute, claim, government inquiry or audit that a legal hold serves" |
| Legal hold | Business Support | |
| *Proposed.* Case support | none | Proposed for the Business Support glossary in this run |
| *Proposed.* Dispute; Claim | none | Used in both domain maps; whether the Management glossary defines them was not found. An open question, not a choice for the author |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Case support is asked for and Disputes & claims runs no dispute or claim on the matter | `bss.not-ready.no-dispute-or-claim-run` | Opens the matter first |
| *Proposed.* What the case needs is not stated | `bss.not-ready.case-need-not-stated` | States it, then asks again |
| The Legal domain is asked to direct, settle or decide | `bss.declined.dispute-run-in-disputes-claims` | Decides itself |
| The Legal domain is asked to instruct counsel for the dispute | `bss.declined.dispute-counsel-instructed-from-disputes-claims` | Instructs counsel itself |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Open |
| Case analysis is asked of the Legal domain once outside counsel is instructed | *Proposed:* Code needed: see the survey knock-on notes for `bss-legal`, Pass 2 (replaces `bss.undecided.case-analysis-service-or-dispute-counsel`) | Takes the analysis from its outside counsel; receives history and earlier advice |

## Links

- Capability contracts on each side: [`dispute-case-support.md`](dispute-case-support.md); Management Team side: `mgmt:capability/lawsuit-and-claim-intake` and `mgmt:capability/defence-direction` (their contracts are written in the same run by their own agent; not checked here).
- Specifications: [`../specifications/dispute-case-support.feature`](../specifications/dispute-case-support.feature)
- Rules: [`../policies/legal-supports-disputes-run-by-the-management-team.md`](../policies/legal-supports-disputes-run-by-the-management-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Does the Legal domain run disputes and litigation?" and "Which Management subdomain holds disputes and litigation?"; Management domain map, Decisions from review, "Who owns disputes and litigation ...?"

## Open questions

1. The row is one-way. How the opening of a dispute and what the case needs reach the Legal domain, and whether the outcome comes back, are not carried by a row.
2. The row names "legal advice" beside "case support". Which Legal capability gives that advice to Disputes & claims (this one, contract obligation advice or legal constraint explanation) is not recorded; this contract covers case support.
3. *Partly closed by Risk & Compliance 15:* once Disputes & claims has instructed outside counsel, the case rests on counsel's analysis and the Legal domain supplies history and earlier advice. Whether the Legal domain may pass anything to that counsel directly (the external party connects to Disputes & claims on the Management map) is still open.
4. Contract history comes from Contract support, and the row names Regulatory & compliance advisory only. Inside the Legal domain the two share a model (context map, section 2); whether the row should name both is not recorded.
5. Whether what crosses is protected from disclosure, and how it must be handled (no source in the RAG; US federal and the states involved, then Canada).
