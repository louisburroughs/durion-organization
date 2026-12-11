---
id: tech:catalog/contract/practical-experimentation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/practical-experimentation
graph_nodes: [tech:capability/practical-experimentation]
sources:
  - tech:catalog/capability/practical-experimentation
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-023, bss5-042)
  - tech:catalog/specification/practical-experimentation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/sandbox-provisioning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 9, extended to every technology trial)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-118, Q-126)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-10, D-11)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-52, tech3-075)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Practical experimentation: capability contract

Promises the Technical Team that an experiment runs only in a ready tools-development sandbox, that a person decides what it proves and confirms what it found, and that its findings are recorded with the item put forward or set aside; and promises every team that findings are not a recommendation, buy nothing and run nothing in production. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The item to investigate | The technology, tool, method or received innovation the experiment is about; in this journey, a candidate agent framework or automation tool | Technology research & experiments (watch-list entry, received innovation or research agenda choice, same subdomain). Open: whether a framework candidate needs the agenda's choice (entry, open question 4 of Technology scouting) | no | always |
| What the experiment is to prove | A person's statement of the question the experiment answers | Technology researcher (`tech:role/technology-researcher`) | no | always |
| The ready sandbox | That a tools-development sandbox is set up and ready for the experiment | Tools-development sandboxes (context-map link "sandboxes for experiments"; `tech:catalog/contract/sandbox-provisioning`, output "The ready sandbox"); Sandbox steward | no | always |
| Whether the licence allows evaluation use without signing | That the technology's own licence allows evaluation use without anyone signing for Durion, or that licence clearance has been given | The trial owner judges whether the licence allows evaluation use: the Agent tooling engineer (`tech:role/agent-tooling-engineer`) for an agent framework, otherwise the trial's owning role, here the Technology researcher (`tech:role/technology-researcher`); where the terms are unclear the question goes to Contract counsel (`bss:role/contract-counsel`, Business Support) and the trial waits (The Board, R-52, tech3-075, 10 December 2026), on the two-way row Technology research & experiments to Contract support, "unclear licence terms for an evaluation trial; Contract counsel's answer back" (fourth open register, tech4-046: Contract counsel only, one row per sending subdomain; to be drawn by the cartographer). Licence clearance stays with Vendor and licence assessment (Component sourcing), with Business Support's Open-source licence advice (Q-118). What a given licence permits remains evidence (entry, open question 1) | no | to start a trial before the vendor and licence checks are done |
| The vendor and licence assessment | Whether the candidate's vendor and licence fit, as approved | Component sourcing (`tech:capability/vendor-and-licence-assessment`, stage 2). A trial that starts before it follows precondition 6 | no | when the trial does not start early |
| The trial of an agent framework | What the Agent tooling engineer tried with the framework as an experiment | Agent tooling engineer (`tech:role/agent-tooling-engineer`), contributing role in the graph. A framework trial's findings are recorded and decided in Agent framework evaluation (AI & Agent Engineering 9) | no | when the item is an agent framework or automation tool |
| Data to work on | Data the trial needs: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer data and no personal data (The Board, P-78, tech3-061, and K-21, 10 December 2026; sandbox policy, point 4). A copy of a product's own application only on P-21's four conditions, with personal data in product material masked before hand-over (The Board, P-21 and C-05, 11 December 2026) | The trial owner | no | when the trial needs data |
| The researcher's agreement to host a learning member | That the Technology researcher running the experiment agrees to host a member whose plan includes joining it | Technology researcher (`tech:role/technology-researcher`); steward survey decision, Talent Development 8 | no | when a learning member is to join the experiment |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Unclear licence terms for an evaluation trial | The trial owner's question whether a licence's unclear terms allow evaluation use, with the licence and the intended trial | Contract counsel (`bss:role/contract-counsel`), Contract support, Business Support Team, on the two-way row of tech4-046 (cross-domain contract `tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms`, tech5-023), received by `bss:capability/contract-obligation-advice` (`hand-over-contract-question`, bss5-042); the answer comes back on the same row. Open-source licence advice stays for adoption or shipping | no |
| The experiment findings | What was tried and what was learned, confirmed by a person | Technology researcher; held in Technology research & experiments | no |
| Promising results | Findings that hold up, put forward for generalization and validation | Generalization & validation (context-map link "promising results", same domain) | no |
| The reason for setting the item aside | Why an item is not taken further | Technology researcher; held in Technology research & experiments | no |
| The findings for the build-or-buy judgement | What the trial showed, for stage 4 | Component sourcing (build or buy), for Build-or-buy evaluation (context-map row "findings from an experiment on a candidate to buy or build"), and Automation & agent tooling for findings on agent tooling (context-map row "experiment findings: findings from an experiment on agent tooling"); both rows drawn, The Board, D-11 | no |

## Preconditions

1. An item to investigate is named (specification, first scenario, first Given; `tech:journey/agent-framework-recommendation`, stages 1 and 3).
2. A person holding the Technology researcher role has stated what the experiment is to prove ("A person decides what an experiment proves and confirms what it found"; graph mode reason).
3. A tools-development sandbox is ready for the experiment (first scenario; Sandbox provisioning, guarantee of a ready sandbox; context-map link "sandboxes for experiments").
4. For findings to be recorded: the experiment has run and the Technology researcher has confirmed what it found (second and third scenarios).
5. For findings to be read or passed on: they are recorded (guarantee 3).
6. To start a trial before the vendor and licence checks are done: the trial owner (the Agent tooling engineer for an agent framework, otherwise the Technology researcher) has judged that the technology's own licence allows evaluation use without anyone signing for Durion, and no customer data is used; where the terms are unclear, Contract counsel has answered (The Board, R-52); otherwise licence clearance has been given (specification, "A trial starts before the full checks only where the licence allows evaluation use without signing" and "A trial waits for licence clearance where the licence needs someone to sign for Durion"; AI & Agent Engineering 9, extended to every technology trial by Q-118 and The Board's C-10).

## Guarantees

1. An experiment runs in a tools-development sandbox and nothing of it runs in production ("An experiment runs in a tools-development sandbox and nothing of it runs in production"; sandbox policy, point 1).
2. An experiment has recorded findings only when a person holding the Technology researcher role has stated what it is to prove and confirmed what it found; work an AI agent did is not findings by itself ("A person decides what an experiment proves and confirms what it found"). Rests on the graph's candidate mode.
3. The experiment findings say what was tried and what was learned, and the item is either put forward with its promising results for generalization and validation, or set aside with the reason ("Findings are recorded and the item is put forward or set aside").
4. Findings are not a recommendation: nothing is recorded as recommended, nothing is bought, and no team is asked to adopt anything ("Findings are not a recommendation"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
5. A learning member joins an experiment only when the Technology researcher running it has agreed to host the member ("A learning member joins an experiment only when its researcher agrees to host"; steward survey decision, Talent Development 8).
6. No trial starts before the vendor and licence checks unless the technology's own licence allows evaluation use without anyone signing for Durion, and no customer data is used in such a trial; nothing is accepted or signed on Durion's behalf here (precondition 6; AI & Agent Engineering 9, extended to every technology trial).

Not promised, because nothing recorded supports it: any reply to an origin team (entry, open question 6); how long findings are kept (entry, open question 3).

## Error behaviour

`tech.undecided.sandbox-data-rules-not-stated` (retired by K-21; settled by `tech.declined.data-not-allowed-in-sandbox`), `tech.not-ready.trial-awaits-licence-clearance` and `tech.declined.customer-data-in-early-trial` are existing (Technical `errors.md`; the last two reused from Agent framework evaluation under Q-118); `tech.declined.data-not-allowed-in-sandbox` is new with the third open register (P-78) and is in the notes `open-register-3/apply-3/tech-experimentation-innovation.md`; every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An experiment is to start and no tools-development sandbox is ready for it | `tech.not-ready.experiment-sandbox-not-ready` | Nothing of the experiment runs (guarantee 1) | Asks Sandbox provisioning for a sandbox, then tries again |
| An experiment is to start and no person has stated what it is to prove | `tech.not-ready.experiment-purpose-not-stated` | Nothing of the experiment runs | The Technology researcher states it |
| Findings are to be recorded, read as findings or passed on, and the Technology researcher has not confirmed them | `tech.not-ready.experiment-findings-not-confirmed` | The experiment has no recorded findings (guarantee 2) | The Technology researcher confirms or reworks them |
| An experiment or its findings are asked for and none is recorded | `tech.not-found.experiment-not-found` | Nothing changes | Checks which experiment is meant |
| The experiment is asked to run in production or to reach a production system, to record a recommendation, to buy or license something, or to offer the item to another team as tried | `tech.declined.outside-practical-experimentation` | Nothing runs in production, is recommended, bought or offered (guarantees 1 and 4) | Goes to the recommendation and adoption register for a recommendation; to Component sourcing for buying; to Generalization & validation for reuse |
| A learning member is to join an experiment and its researcher has not agreed to host | `tech.not-ready.researcher-has-not-agreed-to-host` (existing; reused, open register 2, FINAL-SET tech2-034) | The member does not join (guarantee 5) | Asks the Technology researcher to agree, or the member and mentor plan another experiment |
| The trial would put customer data, personal data or any other data than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts into the sandbox | `tech.declined.data-not-allowed-in-sandbox` (new, P-78) | No such data enters the sandbox | Runs the trial on synthetic data or the team's own test accounts |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A trial is to start before the vendor and licence checks and the technology's licence does not allow evaluation use without someone signing for Durion, and licence clearance has not been given; or the trial owner finds the terms unclear and Contract counsel has not yet answered | `tech.not-ready.trial-awaits-licence-clearance` (existing; replaces `tech.undecided.trial-licence-terms-not-defined`, Q-118; widened for R-52) | No trial starts; nothing is accepted on Durion's behalf (guarantee 6) | Waits for licence clearance (Vendor and licence assessment, with Open-source licence advice), or for Contract counsel's answer on unclear terms |
| Customer data is to be used in a trial that starts before the vendor and licence checks | `tech.declined.customer-data-in-early-trial` (existing) | No customer data is used (guarantee 6) | Runs the trial without customer data |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): precondition 3, guarantee 1 and the declined error.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4.
- "Generalize at the boundary" (Technical context map, design principle 3; no catalog entry): guarantee 3 and the declined error.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/vendor-and-licence-assessment` | precedes | `tech:capability/practical-experimentation` | Order of the journey (stage 2, then stage 3) and of `tech:journey/technology-scouting-to-experiment` (stage 3 "Licence and vendor check for the trial", then stage 5). Not `requires`: a trial may start before the assessment where the licence allows evaluation use without signing (precondition 6; Q-118) |
| `tech:capability/practical-experimentation` | parallel_with | `tech:capability/agent-framework-evaluation` | Both in stage 3 of the journey and in stage 5 of `tech:journey/technology-scouting-to-experiment`; the graph has the Agent tooling engineer contribute framework trials here |
| `tech:capability/practical-experimentation` | precedes | `tech:capability/build-or-buy-evaluation` | Order of the journey (stage 3, then stage 4). The findings reach Component sourcing on the context-map row drawn by D-11; the edge is left as `precedes`, and whether it becomes `requires` is not decided |

## Links

- Capability entry: [`../capabilities/practical-experimentation.md`](../capabilities/practical-experimentation.md)
- Specification: [`../specifications/practical-experimentation.feature`](../specifications/practical-experimentation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (experiment records)
- Decisions: Technical domain map, scope decision "Production operations"; Decisions from review "Lab environments"
- Cross-domain contracts it relies on: none. The sandbox comes from the same domain ([`sandbox-provisioning`](sandbox-provisioning.md)).

## Open questions

1. *Decided* (Q-118; The Board, C-10, 10 December 2026): the trial rule of AI & Agent Engineering 9 applies to every technology trial (precondition 6, guarantee 6). *Decided* (The Board, R-52, 10 December 2026): the trial owner judges whether the licence allows evaluation use (the Agent tooling engineer for an agent framework, otherwise the Technology researcher), and unclear terms go to Contract counsel while the trial waits. Still open, as evidence: what a given licence permits (licence text and governing law; US state contract law, state unknown; in Canada provincial law).
2. *Decided* (The Board, P-78, tech3-061, 10 December 2026): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts enter a sandbox; no customer or personal data. *Settled* (K-21): both lists allowed. *Settled* (fourth open register, P-21 and C-05): a copy of a product's own application on four conditions; masking before hand-over.
5. *Settled* (fourth open register, tech4-046, 11 December 2026): unclear licence terms for an evaluation trial go to Contract counsel only, on a two-way row from Technology research & experiments to Contract support (Automation & agent tooling has its own row, same label). *Settled* (fifth open register, tech5-023 and bss5-042): the cross-domain contract is `tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms`; the receiving operation is Contract obligation advice's `hand-over-contract-question`; the event id for the question is *Proposed* there, and the answer's event is `bss-legal`'s to name.
3. *Decided* (The Board, D-11, 10 December 2026): the route of findings to Component sourcing and to Automation & agent tooling (entry, open question 5) is the two rows inside the Technical context map, now drawn; the fourth output is no longer open, and `tech.undecided.experiment-findings-handover-not-agreed` is retired with no replacement. The division with Agent framework evaluation is settled: it records and decides a framework trial (AI & Agent Engineering 9).
4. Guarantee 2 rests on the graph's candidate mode; the outcomes in guarantee 3 on candidate journeys, not on a recorded decision.
5. No law is stated; evidence is needed on what evaluation and open-source licences permit in a trial, for the US (federal and the states involved, not listed) and Canada.
