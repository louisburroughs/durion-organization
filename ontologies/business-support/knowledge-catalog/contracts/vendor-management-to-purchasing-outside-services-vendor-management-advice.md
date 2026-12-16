---
id: bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/vendor-management
  to: pt:subdomain/purchasing-outside-services
  carries: "Vendor management advice: supplier-risk guidance and checklist, on request, for a team's own vendor contract"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/vendor-management
  - pt:subdomain/purchasing-outside-services
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/vendor-dependency-advice
  - bss:catalog/specification/vendor-dependency-advice
  - bss:catalog/contract/vendor-dependency-advice
  - bss:catalog/capability/vendor-security-requirements-guidance
  - bss:catalog/contract/vendor-security-requirements-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - pt:catalog/contract/team-vendor-management
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100)
---

# Vendor management advice to Purchasing & outside services, supplier-risk guidance and checklist: cross-domain contract

Promises a Product Team that asks for it supplier-risk guidance and a checklist, as advice, for a vendor contract the team makes and keeps itself within its limits. The team makes and keeps its own supplier-risk result; nobody outside the team approves it, and no Procurement supplier risk result is needed for a team's own vendor (open point 2, decided 9 December 2026). The row was decided in the first open register (bss-022) and this contract is written for it in the second (bss2-051). It covers only what the row carries: the other advice of Vendor management advice (vendor selection, vendor performance review, renewal and exit advice) is not on this row (Open question 1).

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Vendor management advice | Supplier-risk guidance and checklist, on request, for a team's own vendor contract, to Purchasing & outside services (advice only, no gate) | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Purchasing & outside services | Vendor management advice: supplier-risk guidance and checklist, on request, for the team's own vendor contract (advice only, no gate) | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree. Both show one direction, out to the team; neither shows the team's request or what it states to get the guidance (Open question 2). The row "sourcing and vendor advice" (Sourcing & purchasing advice to Purchasing & outside services) is left as it is.

## Owner

Vendor management advice (Business Support Team, Procurement Advisory) owns the guidance and the checklist. It is carried through `bss:capability/vendor-dependency-advice`, with `bss:capability/vendor-security-requirements-guidance` for the security part (open register bss-022). Purchasing & outside services (Product Team, Finance) is its customer; the receiving side is `pt:capability/team-vendor-management`, advice only (`pt-finance` stood aside on bss-022). (A subdomain says where the responsibility lives; the accountable role is a separate question.) The vendor, the contract and the supplier-risk result are the team's (domain map, Procurement Advisory).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Supplier-risk guidance | Advice on the supplier risk of a vendor the team contracts with itself, *Proposed:* approved by the Vendor relationship advisor before the team receives it (`vendor-dependency-advice` contract, guarantees 2 and 9) | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 4) | When the team has asked and stated which vendor it asks about (`vendor-dependency-advice` contract, preconditions 1 and 2) |
| Supplier-risk checklist | A checklist the team may use to make its own supplier-risk result (`vendor-dependency-advice` contract, guarantee 9) | no | *Proposed:* Open: whether it is published for self-service or given with each request is not recorded (Open question 3) |
| The security part of the guidance | An explanation of the published vendor security requirements that apply to the vendor, which evidence they ask for, and, once Security policy & risk has signed off a check result, an explanation of it (`vendor-security-requirements-guidance` contract, guarantees 1, 3 and 4). The check itself, the vendor's evidence and the signed-off result travel on the two-way row Purchasing & outside services to Security policy & risk, not on this row (second confirmation cycle, Q-100 option (a); C-27 A) | no (subject to that contract's open question on a vendor's evidence) | An explanation when asked; a result is explained only once signed off in Security policy & risk |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A request for the guidance | That the team wants it | no | Only when the team wants the guidance; nothing requires a team to ask |
| The vendor and the contract | Which team vendor it is, as the team states it | no (subject to Open question 4) | Always, for the guidance |
| That the vendor is the team's own | That the vendor is not one every product depends on, whose supplier risk sits in Procurement (Management Team) | no | Always. *Proposed:* How it is known is open (`vendor-dependency-advice` contract, open question 5) |

## Permitted interactions

This is a **service** the team requests. It is never a routine approval gate: "Advice and guidance only. Product Teams place their own orders and manage their own vendors within their limits." (Business Support domain map, Scope decisions, "Procurement"). A team's own vendor contract within its limits needs no Procurement supplier risk result (open point 2, 9 December 2026).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services (Product Team) | Ask for the guidance and the checklist, or not; make and keep its own supplier-risk result; contract with its own vendors within its limits, whatever the guidance says | Go beyond the limits the Management Team sets on the strength of the guidance; treat the guidance as a waiver of a published security or privacy requirement |
| Vendor management advice | Give supplier-risk guidance and the checklist as advice; explain the published vendor security requirements, which evidence they ask for, and a check result signed off in Security policy & risk | Make, approve or refuse the team's supplier-risk result; make, approve, decline or relay a vendor check result (Q-100); approve or refuse the vendor or the contract; set, change or waive a security requirement; charge the team for the guidance |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Advice (as opposed to approval) | bss | Governs both sides |
| Delegated limits | mgmt | The values are not yet defined |
| *Proposed.* Supplier-risk guidance | none | Not in a glossary; named by the decision (bss-022). Proposed for the steward's glossary pass |
| Shared vendor | mgmt | A vendor every product depends on; its supplier risk sits in Procurement and is not on this row |
| *Proposed.* Vendor dependency | bss | The team vendor the guidance is about |

## Error behaviour

All codes are existing (Business Support `errors.md`).

| When | Code | What the other side does next |
| --- | --- | --- |
| The team asks without stating which vendor it asks about | `bss.not-ready.vendor-dependency-not-stated` | States it, then asks again |
| The vendor is one every product depends on | `bss.not-permitted.shared-vendor-dependency-stays-with-procurement` | Its supplier risk is in Procurement (Management Team); the team asks there |
| *Proposed.* The guidance is looked for before the Vendor relationship advisor has approved it | `bss.not-ready.vendor-dependency-advice-not-approved` | Waits |
| The team asks Business Support to make, approve or refuse its supplier-risk result or its choice | `bss.declined.dependency-preparation-stays-with-team` | The team makes and keeps its own result, within its limits |
| A security check result is to be explained before Security policy & risk has signed it off | `bss.not-ready.vendor-check-result-not-approved` | Waits for the sign-off in Security policy & risk |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` | Raises the open question |

## Links

- Capability contracts on the Business Support side: [`vendor-dependency-advice.md`](vendor-dependency-advice.md), [`vendor-security-requirements-guidance.md`](vendor-security-requirements-guidance.md). Product Team side: `pt:catalog/contract/team-vendor-management`.
- Specifications: [`../specifications/vendor-dependency-advice.feature`](../specifications/vendor-dependency-advice.feature) (scenario "A team asks for supplier-risk guidance on its own vendor"); [`../specifications/vendor-security-requirements-guidance.feature`](../specifications/vendor-security-requirements-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, Scope decisions, "Procurement" and "Funding"; open point 2 (9 December 2026); open register bss-022; second open register bss2-051.

## Open questions

1. The row carries supplier-risk guidance and the checklist only. Whether the other advice of Vendor management advice (vendor selection guidance, vendor performance review guidance, renewal and exit advice) moves to this row or stays on "sourcing and vendor advice" is not decided; each of those entries keeps the question. Needs agreement from `pt-finance`.
2. Both maps show the row as one-way, out to the team; the team's request travels the other way, as on "sourcing and vendor advice".
3. Where the supplier-risk checklist is published, and what it holds, is not recorded (the Procurement guidance curator keeps a checklist for self-service use, graph).
4. Partly settled: a vendor may be one person, a sole trader, recorded by trading name only (C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes what crosses personal data.
