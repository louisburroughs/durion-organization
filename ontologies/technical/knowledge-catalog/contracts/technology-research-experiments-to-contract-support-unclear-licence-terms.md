---
id: tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-research-experiments
  to: bss:subdomain/contract-support
  carries: "Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046)"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-research-experiments, bss:subdomain/contract-support]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, tech:catalog/capability/practical-experimentation, tech:catalog/contract/practical-experimentation, tech:catalog/specification/practical-experimentation, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md, bss:catalog/contract/contract-obligation-advice]
---

# Technology research & experiments to Contract support, unclear licence terms for an evaluation trial: cross-domain contract

Promises Business Support's Contract support that a question about a licence comes only when the trial owner has read the licence and finds its terms unclear on evaluation use, and that it comes with the licence and the intended trial; and promises the Technical Team that Contract counsel's answer comes back on the same row. While the question is open, the trial waits. Contract counsel answers; the Technical Team signs nothing and asks for no change of terms on this row.

## Context-map link realized

- Technical Team context map, Business Support Team: "Technology research & experiments | Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Business Support Team context map, Technical Team: "Contract support | Unclear licence terms for an evaluation trial, from Technology research & experiments; Contract counsel's answer back (fourth open register, tech4-046) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).

Automation & agent tooling has its own row with the same label; its contract is `tech-ai-agent-engineering`'s (tech5-023).

## Owner

Technology research & experiments (Technical Team, Experimentation & Innovation) owns the meaning of the question. Contract support (Business Support Team, Legal) owns the answer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/practical-experimentation` (operation `propose-experiment`; output "Unclear licence terms for an evaluation trial"). The trial owner judges the licence: the Agent tooling engineer for an agent framework, otherwise the Technology researcher (The Board, R-52, 10 December 2026). Receiving capability: `bss:capability/contract-obligation-advice`, operation `hand-over-contract-question`, widened as `bss-legal` worded it (fifth open register, bss5-042, settled by consent). Contract counsel (`bss:role/contract-counsel`) answers.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Unclear licence terms for an evaluation trial | The trial owner's question whether the licence's unclear terms allow evaluation use without anyone signing for Durion, with the licence text and the intended trial (what is tried, in a tools-development sandbox, with which data) | no | When the trial owner finds the terms unclear before an early trial (Q-118; The Board, C-10 and R-52, 10 December 2026) |

*Proposed.* Event: `tech:event/practical-experimentation/unclear-licence-terms-referred` (*Proposed* id; no source names it).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Contract counsel's answer | Whether the licence allows the intended evaluation use without anyone signing for Durion, as the third-party expert service read it and the Contract counsel approved (`bss:catalog/contract/contract-obligation-advice`, guarantee 2) | no | Before the trial starts early; until then the trial waits (`tech.not-ready.trial-awaits-licence-clearance`) |

The event for the answer back is Business Support's to name (`bss-legal`).

## Permitted interactions

Kind of interface: a **service** Business Support provides the Technical Team as a customer.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology research & experiments | Put the question with the licence and the intended trial; read the answer; hold the trial until it comes | Treat its own reading of unclear terms as clearance; sign or accept terms for Durion |
| Contract support (Business Support) | Answer whether the terms allow the intended evaluation use | Decide whether the experiment goes ahead; negotiate a change of terms on this row |

A change of terms that the answer shows is needed is a separate request, not negotiation support on this row (noted by `tech-ai-agent-engineering` and `tech-experimentation-innovation`, bss5-042). Open-source licence advice for adoption or shipping stays with Intellectual property support.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Evaluation trial | none checked | A trial of a technology in a tools-development sandbox before the vendor and licence checks (Q-118, C-10) |
| *Proposed.* Licence clearance | none checked | Contract counsel's answer that the terms allow the intended evaluation use. Not the Business Support "Licence clearance record" (Intellectual property support) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| An early trial is asked for and the trial owner finds the licence terms unclear and Contract counsel has not answered | `tech.not-ready.trial-awaits-licence-clearance` (existing) | The trial waits for the answer |
| An early trial would use customer data | `tech.declined.customer-data-in-early-trial` (existing) | Nothing is asked of Contract support; the data is replaced with allowed data |

## Links

- Capability contract on the Technical side: [`practical-experimentation.md`](practical-experimentation.md); Business Support: [`contract-obligation-advice`](../../../business-support/knowledge-catalog/contracts/contract-obligation-advice.md).
- Specification: [`../specifications/practical-experimentation.feature`](../specifications/practical-experimentation.feature).
- Decisions: Q-118; The Board, C-10 and R-52 (10 December 2026); fourth open register tech4-046 (the row); fifth open register bss5-042 (the receiving operation), tech5-023 (this contract).

## Open questions

1. The event id for the question is *Proposed*; the event for the answer back is for `bss-legal` to name.
2. What a given licence permits is evidence, not stated here (licence text and governing law; US state contract law, state unknown, E-03 keeps the states parked; Canada provincial law).
3. Needs agreement from `bss-legal`: the Business Support side is stated only as bss5-042 states it.
