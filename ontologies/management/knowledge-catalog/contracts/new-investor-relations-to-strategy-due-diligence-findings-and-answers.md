---
id: mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/new-investor-relations
  to: mgmt:subdomain/strategy
  carries: "Support for diligence on a counterparty in a company-level transaction or product sale: the request; financial diligence findings back; a counterparty's due diligence request on Durion, and the cleared answer and findings back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/new-investor-relations
  - mgmt:subdomain/strategy
  - mgmt:capability/due-diligence-support
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Strategy and New investor relations, both ways)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - mgmt:catalog/capability/due-diligence-support
  - mgmt:catalog/contract/due-diligence-support
  - mgmt:catalog/specification/due-diligence-support
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-088)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-055)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W row mgmt4-007)
---

# Due diligence findings and answers: cross-domain contract

New investor relations gives Strategy, in Finance's own terms, the financial side of diligence: the financial findings on a counterparty Strategy asked about, and the cleared answer to a counterparty's due diligence request on Durion that Strategy passed on. Strategy leads the diligence and deals with the counterparty; the counterparty never deals with New investor relations directly. Nothing here decides a transaction or agrees a term. Written in the fourth open register apply (work item mgmt4-007, 11 December 2026). The request side (what Strategy sends and its event ids) is Strategy's to name; it is described here only as required.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Strategy | New investor relations (both ways) | Support for diligence on a counterparty in a company-level transaction or product sale: the request (the counterparty, the transaction or product sale, the financial questions, and when); financial diligence findings back; a counterparty's due diligence request on Durion, and the cleared answer and findings back | Counterparty diligence is led from Strategy with Due diligence support (Strategy & Governance 9); the support in this domain is the financial side only (Q-088); both directions in one capability (mgmt3-055) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The counterparty stays behind Strategy's anti-corruption layer.

## Owner

New investor relations subdomain, Finance & Investor Relations domain, Management Team: it owns the meaning of the findings and answers it exposes. Strategy (Strategy & Governance domain) owns the request, the diligence as a whole and every contact with the counterparty. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/due-diligence-support` (operations `hand-over-counterparty-financial-findings` and `issue-due-diligence-answer`). Receiving capabilities: `mgmt:capability/corporate-restructuring-and-transactions` (company-level transaction; graph edge `requires`) and `mgmt:capability/product-sale-and-spin-off` (product sale; its input "Counterparty diligence").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Financial diligence findings on the counterparty | The financial side only, approved by the accountable role holder before they leave | no (open where the counterparty is a person) | When the findings are approved (capability contract, precondition 4) |
| The answer released, for the counterparty | Only information cleared for release through the disclosure gate, approved before release | yes: the request may name people acting for the counterparty | When the release is approved (capability contract, precondition 3) |

*Proposed.* Events (draft names, proposed in the fourth open register apply): `mgmt:event/due-diligence-support/counterparty-financial-findings-handed-over`, emitted by `mgmt:operation/due-diligence-support/hand-over-counterparty-financial-findings`; `mgmt:event/due-diligence-support/counterparty-answer-released`, emitted by `mgmt:operation/due-diligence-support/issue-due-diligence-answer`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request for financial diligence on a counterparty | The counterparty, the transaction or product sale, the financial questions, and when (Q-088) | no (open where the counterparty is a person) | Before findings are drafted |
| A counterparty's due diligence request on Durion | The request as Strategy passes it on | yes | Before an answer is drafted |

*Proposed.* No event carries either request yet: their ids are Strategy's to name.

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| New investor relations | Draft and hand over approved financial findings; release a cleared, approved answer to Strategy | Contact the counterparty (`mgmt.not-permitted.counterparty-contact-outside-strategy`); release anything not approved or not cleared through the disclosure gate; decide the transaction or agree a term; screen the counterparty for sanctions or export control (Compliance) |
| Strategy | Ask for financial diligence; pass on a counterparty's request; deal with the counterparty | Ask New investor relations to deal with the counterparty directly |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Due diligence | none | Reported for the Management glossary |
| Disclosure gate | Management glossary, "Disclosure gate" | Governance's disclosure policy and Compliance's check; see the policy linked below |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Findings or an answer are asked for before the accountable role holder approved them | `mgmt.not-ready.due-diligence-release-not-approved` | Waits for the approval |
| An answer is to be released and has not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | Waits for the clearance |
| A request arrives, or an answer or finding would go, other than through Strategy | `mgmt.not-permitted.counterparty-contact-outside-strategy` | Routes it through Strategy |
| *Proposed.* The request is withdrawn | `mgmt.withdrawn.due-diligence-request-withdrawn` | Nothing further is released |

## Links

- Capability contracts on each side: New investor relations: [`due-diligence-support`](due-diligence-support.md). Strategy & Governance: [`corporate-restructuring-and-transactions`](corporate-restructuring-and-transactions.md), [`product-sale-and-spin-off`](product-sale-and-spin-off.md).
- Specification: [`../specifications/due-diligence-support.feature`](../specifications/due-diligence-support.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: steward survey, Strategy & Governance 9; second confirmation cycle, Q-088; third open register, mgmt3-055.

## Open questions

1. The request events' ids are for `mgmt-strategy-governance` to name.
2. Where the counterparty is a person, which personal data may cross is not stated; the flags await review by Data Management & Security (mgmt4-008).
3. What happens to information already released when a request is withdrawn is open (capability contract).
