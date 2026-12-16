---
id: tech:catalog/contract/automation-agent-tooling-to-contract-support-unclear-licence-terms
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/automation-agent-tooling
  to: bss:subdomain/contract-support
  carries: "Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046)"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/automation-agent-tooling, bss:subdomain/contract-support]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, tech:catalog/capability/agent-framework-evaluation, tech:catalog/contract/agent-framework-evaluation, tech:catalog/specification/agent-framework-evaluation, bss:catalog/contract/contract-obligation-advice, ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md]
---

# Automation & agent tooling to Contract support, unclear licence terms: cross-domain contract

Promises Business Support's Contract support that a question about licence terms comes only from a trial owner who has judged the terms of a candidate agent framework unclear for evaluation use, with those terms provided. Promises the Technical Team that Contract counsel's answer comes back on the same row, and that no trial starts before it does. Contract support answers what the terms require; the Technical Team signs, accepts and negotiates nothing.

## Context-map link realized

- Technical Team context map, section 4, Business Support Team: "Automation & agent tooling | Unclear licence terms for an evaluation trial, to Contract support; Contract counsel's answer back (fourth open register, tech4-046) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Business Support Team context map, Technical Team: "Contract support | Unclear licence terms for an evaluation trial, from Automation & agent tooling; Contract counsel's answer back (fourth open register, tech4-046) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).

The two maps word the same two facts. The same row from Technology research & experiments has its own contract (`tech-experimentation-innovation`, tech5-023).

## Owner

Automation & agent tooling (Technical Team, AI & Agent Engineering) owns the meaning of the question: which terms are unclear, and for which trial. Contract support (Business Support Team, Legal) owns the answer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/agent-framework-evaluation` (operation `record-framework-trial-results`, whose input "Contract counsel's answer on unclear licence terms" this row carries). Receiving capability: `bss:capability/contract-obligation-advice`, operation `bss:operation/contract-obligation-advice/hand-over-contract-question`, widened to take this question (bss5-042, fifth open register, confirmed by The Board, 11 December 2026). Roles: the Agent tooling engineer (`tech:role/agent-tooling-engineer`) as trial owner judges whether the terms are unclear (R-52); Contract counsel (`bss:role/contract-counsel`) answers.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Unclear licence terms for an evaluation trial | The candidate framework, the licence terms offered for the trial, and what the trial owner finds unclear about evaluation use | no (the terms are a vendor's or a project's; nothing about a person is needed) | When the trial owner judges the terms unclear before the stage 2 checks are done (agent-framework-evaluation, guarantee 9) |

Event: none named. No source names an event for this row; it is left open (open question 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Contract counsel's answer | What the licence terms require for evaluation use, as the third-party expert service read them and the Contract counsel approved (`bss:catalog/contract/contract-obligation-advice`, guarantee 2) | no | Before the trial starts (agent-framework-evaluation, guarantee 9; `tech.not-ready.trial-awaits-licence-clearance`) |

A needed change of terms is not part of this answer. It becomes a separate request, not negotiation support on this row (bss5-042, noted by `tech-ai-agent-engineering` and `tech-experimentation-innovation`).

## Permitted interactions

Kind of interface: a **service** Business Support provides the Technical Team as a customer (Business Support "enables rather than gates").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling | Send the terms a trial owner finds unclear, with the trial they are for; read the answer | Accept, sign or negotiate the terms; start the trial before the answer is back; judge a licence for any use other than evaluation (tech4-047) |
| Contract support (Business Support) | Answer what the terms require, through Contract obligation advice | Decide whether the trial goes ahead or what the Technical Team evaluates |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Tools-development sandbox | Technical Team | In the glossary (draft); where every trial runs |
| *Proposed.* Licence clearance | none checked | Used in `tech.not-ready.trial-awaits-licence-clearance`; whether either glossary holds it is not checked here |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A trial is to start before the stage 2 checks and the trial owner finds the licence terms unclear and Contract counsel has not answered | `tech.not-ready.trial-awaits-licence-clearance` (existing) | Automation & agent tooling sends the terms on this row and waits |
| Automation & agent tooling is asked through this row to accept, sign or negotiate terms, or to judge a licence for any use other than evaluation | `tech.declined.outside-agent-framework-evaluation` (existing) | Contract support answers what the terms require; a change of terms is a separate request |

## Links

- Capability contracts on each side: [`agent-framework-evaluation.md`](agent-framework-evaluation.md); Business Support: [`contract-obligation-advice`](../../../business-support/knowledge-catalog/contracts/contract-obligation-advice.md).
- Specifications: [`../specifications/agent-framework-evaluation.feature`](../specifications/agent-framework-evaluation.feature)
- Decisions: R-52 (third open register: the trial owner judges; unclear terms go to Contract counsel and the trial waits); tech4-046 and tech4-047 (fourth open register: the row, and the declined wording); bss5-042 and tech5-023 (fifth open register: the receiving operation, and this contract).

## Open questions

1. No event id is named for the question or the answer; none is invented here.
2. Which law governs a given licence is not stated; this contract states no law (E-02 parks the list of states).
3. Needs agreement from `bss-legal`: the Business Support side is stated only as its context map and bss5-042 state it.
