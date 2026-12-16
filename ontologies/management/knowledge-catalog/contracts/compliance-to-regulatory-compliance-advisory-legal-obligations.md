---
id: mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: bss:subdomain/regulatory-compliance-advisory
  carries: "Legal obligations"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - bss:subdomain/regulatory-compliance-advisory
  - mgmt:capability/obligations-register-publication
sources:
  - ontologies/management/domain-models/context-map.md (section 2, Risk & Compliance to all domains; section 3, Business Support Team and Compliance)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Regulatory & compliance advisory)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance)
  - mgmt:catalog/capability/obligations-register-publication
  - mgmt:catalog/specification/obligations-register-publication
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/knowledge-graph/graph.yaml and ontologies/business-support/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
---

# Compliance to Regulatory & compliance advisory, legal obligations: cross-domain contract

Each published version of the obligations register is made available from Compliance to Business Support's Regulatory & compliance advisory, so that the advice teams receive rests on the same obligations every domain uses; what is learnt there of new or changed obligations is passed back to Compliance. This contract states no law.

## Context-map link realized

The two maps word the link differently; both are quoted and neither is chosen.

| Map | Row | What flows | Direction |
| --- | --- | --- | --- |
| [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md), "Other Durion teams" | Business Support Team, Compliance | "Legal obligations: changes in the law in, for the obligations register; the obligations register, the single source, read back" | Two-way |
| [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md), "Management Team" | Regulatory & compliance advisory | "obligations: changes in the law passed to Compliance for the obligations register; the register, the single source, read for the template assessment and training" | Two-way |

The Management map names the Business Support Team and not a subdomain; the Business Support map names Regulatory & compliance advisory, which is also the subdomain the capability graph uses (`mgmt:capability/obligations-register-publication` `relates_to` `bss:subdomain/regulatory-compliance-advisory`: "exchange of legal obligations; advice to Product Teams on them"). The separate row for privacy obligations (Privacy & data protection) is not covered here.

## Owner

Compliance subdomain, Risk & Compliance domain, Management Team: legal and regulatory obligations and the controls that meet them sit there and are published once for every domain (Management domain map). Regulatory & compliance advisory (Legal domain, Business Support Team) is its customer for the published version, and owns the advice it gives on it. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published version of the obligations register | Obligations and their required controls, in one stable versioned form | no | When a version is published (capability contract, guarantee 4). *Proposed:* only once it is approved |
| *Proposed.* That a new version has been published | A change to what is published | no | When a version is published. Open: the form of the notice (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Changes in the law | That something new or changed may bind the corporation, and where it comes from. Regulatory & compliance advisory watches the law and passes each change to Compliance, which updates the register and declares any mandatory change (`bss:capability/legal-obligation-tracking`; steward survey, Business Support, Legal 14) | no | When Regulatory & compliance advisory learns of one |

## Permitted interactions

Kind of interface: a published constraint with help to meet it. Compliance publishes (open host service, published language: context map, section 2); Business Support explains and helps (Business Support context map, rule 2). It is not an approval gate on any team's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Compliance | Publish a version of the register and make it available as it is | Advise a Product Team on how to meet an obligation: that sits in Regulatory & compliance advisory (graph edge, "advice to Product Teams on them") |
| Regulatory & compliance advisory | Read the published version and explain to a team which obligations apply and why; pass back a new or changed obligation it has come to know of | Publish, change or keep its own version of the register (policy, point 2) |
| *Proposed.* Regulatory & compliance advisory | | Treat a draft that is not approved as published (capability contract, guarantee 4) |
| *Proposed.* Either side | | Pass a fact about a person on this link |

The register is the single source: there is no separate Business Support view of the obligations, and Legal's obligation tracking only feeds the register (steward survey, Business Support, Legal 14). Privacy & data protection, People-practice training & materials and Marketing methods & training read the published register directly (steward survey, Business Support, Legal 14 and People Enablement 3; Marketing methods & training: second confirmation cycle, 10 December 2026, Q-097); they are readers of the published version, not parties to this link.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Obligations register | none | Used in the graph and the Management domain map's open questions; in no glossary (reported for the Management glossary) |
| Obligation | none | "Legal and regulatory obligations" in the Management domain map; "legal obligations that bind Durion" in the Business Support graph. No glossary defines it, so one meaning is not yet secured (open question 3) |
| Required control | none | "The controls that meet them" (Management domain map); in no glossary |
| Published version (of the register) | none | Reported for the Management glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A version that is not approved is asked for as published | `mgmt.not-ready.obligations-version-not-approved` | Use the last published version |
| *Proposed.* Nothing is published for the subject and place asked about | `mgmt.not-found.obligation-not-in-register` | Do not read the absence as "no obligation"; ask Compliance to have the subject identified |
| *Proposed.* An obligation has changed and no agreed message tells those who rely on it beyond this link | `mgmt.undecided.obligation-change-notice` | Stop and raise the open question |

## Links

- Capability contracts on each side: Compliance: [`obligations-register-publication`](obligations-register-publication.md). Regulatory & compliance advisory: [`legal-constraint-explanation`](../../../business-support/knowledge-catalog/contracts/legal-constraint-explanation.md) and, for the return flow, [`legal-obligation-tracking`](../../../business-support/knowledge-catalog/contracts/legal-obligation-tracking.md).
- Specifications: [`../specifications/obligations-register-publication.feature`](../specifications/obligations-register-publication.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: steward survey, Business Support, Legal 14 and People Enablement 3 (7 December 2026).

## Open questions

1. *Decided 7 December 2026 (steward survey, Business Support, Legal 14):* the register is the single source; Regulatory & compliance advisory watches the law and passes changes to Compliance. `mgmt.undecided.register-and-advisory-view-differ` is no longer raised.
2. The form of the published language and of the notice of a new version (Management context map, Next steps, item 2).
3. "Obligation", "obligations register" and "required control" are in no glossary.
4. *Decided 7 December 2026 (steward survey, Business Support, People Enablement 3):* a changed employment obligation reaches People-practice training & materials because it reads the published register directly, not over this link; it asks Regulatory & compliance advisory only when it needs an explanation. That reading has its own context-map row (Management context map, Business Support Team to Compliance, "The obligations register (employment obligations), read directly ...").
5. Who engages outside counsel. *Decided in part:* there is one outside counsel relationship (steward survey, Business Support, People Enablement 17 and Legal 17), and counsel for disputes and government inquiries is instructed from Disputes & claims (steward survey Risk & Compliance 14). The Management context map still links external legal counsel to Compliance.
