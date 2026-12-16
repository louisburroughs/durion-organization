---
id: tech:catalog/contract/agent-framework-evaluation
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-framework-evaluation
graph_nodes: [tech:capability/agent-framework-evaluation]
sources:
  - tech:catalog/capability/agent-framework-evaluation
  - tech:catalog/specification/agent-framework-evaluation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-52, tech3-075; P-78, tech3-061)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-046, tech4-047)
---

# Agent framework evaluation: capability contract

Promises whoever relies on a framework evaluation (the build-or-buy judgement, the register, and the teams that may later adopt) that it records a person's judgement of a candidate's fit for teams, made on trials run only in the Technical Team's tools-development sandboxes, and that a recommendation is decided here only once the vendor, licence and security checks are done; and promises every team that an evaluation buys, selects and requires nothing. Written for `tech:journey/agent-framework-recommendation`, stage 3. The grouping of inputs and outputs, and the names "framework evaluation" and "trial results", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The candidate | Which agent framework or automation tool is to be evaluated, and who brought it forward (scouting, a vendor or a Product Team) | Open: stage 1 sits in Technology research & experiments; no context-map row carries a candidate into Automation & agent tooling (entry, Contract) | no | always |
| A tools-development sandbox for the trial | That a sandbox is ready for the trial | Tools-development sandboxes (Sandbox steward, journey stage 3), on the row "a ready sandbox" (Technical context map, section 1) | no | to trial |
| The trial results | What the trials and comparisons showed, *Proposed:* prepared with AI | Automation & agent tooling | no | always |
| *Proposed.* The practical experiments behind an evaluation | What experiments on the candidate showed | Technology research & experiments (graph edge). Open: no context-map row; whether always needed (entry, open question 4) | no | Open |
| *Proposed.* The view of fit with the domain agent methods | How the candidate fits the methods domain agents follow | Agent methods engineer (`tech:role/agent-methods-engineer`; graph, contributing role) | no | Open: whether for every candidate (entry, open question 1) |
| The Agent tooling engineer's judgement | Whether the candidate fits teams, and why | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always |
| Whether the licence allows evaluation use without signing | That the framework's own licence allows evaluation use without anyone signing for Durion, or that licence clearance has been given | Vendor and licence assessment (Component sourcing), with Business Support's Open-source licence advice (journey stage 2). Judged by the trial owner, here the Agent tooling engineer; where the terms are unclear they go to Contract counsel (`bss:role/contract-counsel`, in `bss:subdomain/contract-support`) only, not to Open-source licence advice, which stays for adoption or shipping, and the trial waits (R-52, The Board's choice, third open register, 10 December 2026; fourth open register, tech4-046). Carried on the two-way row Automation & agent tooling to Contract support, "unclear licence terms for an evaluation trial; Contract counsel's answer back" (tech4-046; Technical context map, section 4) | no | to trial |
| The stage 2 checks | That the vendor, licence and security checks are done | Vendor and licence assessment; Business Support's Open-source licence advice and Vendor security requirements (journey stage 2) | no | to decide a recommendation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The framework evaluation | The judged fit of the candidate for teams, favourable or not, with the reasons and the trial results it rests on | Automation & agent tooling; Agent tooling engineer. *Proposed:* Open: to Component sourcing (build or buy) for stage 4, no context-map row (entry, Contract) | no |
| That no evaluation stands | That the candidate has not been judged, or the request was not one this capability takes | Whoever asked | no |
| *Proposed.* The reasons for not recommending | Why a candidate judged unfit is not recommended | Open: where they are published (entry, open question 3) | no |
| The recommendation decision | That a candidate is recommended, decided here once the stage 2 checks are done (decisions-steward-survey, AI & Agent Engineering 9) | Reusable frameworks & components, for the register entry (AI & Agent Engineering 1); Component sourcing (build or buy), only for a candidate to be bought or built; Adoption support (Packaging & dissemination), to demonstrate and help; on the rows to Reusable frameworks & components and Packaging & dissemination (Technical context map, section 1). Open: the hand-over to build-or-buy for a candidate to be bought or built | no |

## Preconditions

1. A candidate agent framework or automation tool has been brought forward for evaluation (specification, first scenario, Given; journey trigger).
2. To trial: a tools-development sandbox is available for the trial (specification, first scenario, Given; journey stage 3).
3. *Proposed.* For an evaluation to stand: the Agent tooling engineer has judged the candidate's fit for teams (specification, "A comparison prepared with AI is not an evaluation until a person has judged it"; graph mode reason).
4. To trial before the stage 2 checks are done: the framework's own licence allows evaluation use without anyone signing for Durion, and no customer data is used; otherwise licence clearance has been given (specification, "A trial starts before the checks only where the licence allows evaluation use without signing" and "A trial waits for licence clearance where the licence needs someone to sign for Durion"; decisions-steward-survey, AI & Agent Engineering 9).
5. To decide a recommendation: the stage 2 checks are done (specification, "The recommendation is decided here and requires the checks"; decisions-steward-survey, AI & Agent Engineering 9).

## Guarantees

1. Trials run only in the Technical Team's tools-development sandboxes and never in production ("A candidate is trialled in a tools-development sandbox and judged by the Agent tooling engineer"; sandbox policy, statement 1).
2. *Proposed.* A framework evaluation stands only once the Agent tooling engineer has judged the candidate; trials and comparisons prepared with AI are not an evaluation ("A comparison prepared with AI is not an evaluation until a person has judged it").
3. A judgement, favourable or not, is recorded with its reasons ("A candidate judged unfit is recorded with the reasons"; first scenario).
4. An evaluation obliges no team and is not itself a recommendation: the recommendation is decided here only once the checks are done, and a recommendation exists for teams only once entered in the recommendation and adoption register ("A favourable evaluation binds no team and is not itself a recommendation"; one-register policy, statement 1; "Demonstrate, don't police"; decisions-steward-survey, AI & Agent Engineering 9 and 1).
5. Evaluating buys nothing, selects no vendor and holds no contract, and makes no licence, legal or security judgement, except the trial owner's judgement that a framework's licence allows evaluation use (guarantee 9) ("Evaluating buys nothing and makes no licence or security judgement"; shared-vendor policy; scope decision "Security, identity & compliance").
6. No trial starts before the stage 2 checks unless the framework's own licence allows evaluation use without anyone signing for Durion, and no customer data is used in such a trial (precondition 4; decisions-steward-survey, AI & Agent Engineering 9).
7. No recommendation is decided before the stage 2 checks are done (precondition 5; decisions-steward-survey, AI & Agent Engineering 9).
8. Demonstration and adoption help are not done here; they are Adoption support's ("Demonstration and adoption help are left to Adoption support"; decisions-steward-survey, AI & Agent Engineering 9).
9. Whether a framework's licence allows evaluation use without anyone signing for Durion is judged by the Agent tooling engineer as the trial owner; where the terms are unclear, they go to Contract counsel and no trial starts until the answer is back (R-52, third open register; "The trial owner judges whether the licence allows evaluation use").
10. Trial data is synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only; no customer or personal data goes into the sandbox, before or after the checks (P-78, third open register; "Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) go into a trial").

## Error behaviour

`tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed). The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A trial or an evaluation is asked for and no candidate is stated | `tech.not-ready.no-candidate-framework-stated` | Nothing is trialled or judged | States the candidate |
| A trial is to start and no tools-development sandbox is available for it | `tech.not-ready.trial-sandbox-not-available` | Nothing is trialled anywhere else (guarantee 1) | Asks the Sandbox steward for a sandbox and tries again |
| A trial is asked for in production, in a product's environment or in a Product Team's own sandbox | `tech.declined.trial-outside-tools-development-sandbox` | No trial runs there (guarantee 1) | Asks for a tools-development sandbox |
| *Proposed.* An evaluation is to be recorded as standing, or relied on, and the Agent tooling engineer has not judged the candidate | `tech.not-ready.framework-evaluation-not-judged` | No evaluation stands; trial results are not returned as one (guarantee 2) | Puts the trial results to the Agent tooling engineer |
| *Proposed.* An evaluation is asked about and none is recorded for the candidate | `tech.not-found.framework-evaluation-not-found` | Nothing is returned as an evaluation | Asks for an evaluation |
| The capability is asked to register a recommendation, require adoption, buy, select a vendor, hold a contract, judge a licence for any use other than evaluation, judge a vendor's security, or demonstrate to teams (wording, fourth open register, tech4-047) | `tech.declined.outside-agent-framework-evaluation` | None of it is done here (guarantees 4, 5 and 8) | Recommendation and adoption register for the register entry; Vendor and licence assessment, Open-source licence advice (Business Support) or Vendor security requirements (Business Support) for the stage 2 checks; Procurement (Management Team) for a shared vendor contract; Adoption support for demonstration and help |
| *Proposed.* A candidate is to be judged and no criteria for fit are recorded | `tech.undecided.framework-evaluation-criteria-not-defined` | No candidate is ranked by an invented criterion | Stops and raises the open question (entry, open question 1) |
| A trial is to start before the stage 2 checks and the framework's licence does not allow evaluation use without someone signing for Durion, and licence clearance has not been given | `tech.not-ready.trial-awaits-licence-clearance` | No trial starts (guarantee 6) | Waits for licence clearance (Vendor and licence assessment, with Open-source licence advice) |
| A trial is to start before the stage 2 checks and the Agent tooling engineer finds the licence terms unclear (R-52) | `tech.not-ready.trial-awaits-licence-clearance` (widening proposed, third open register) | No trial starts until Contract counsel has answered (guarantee 9) | Sends the terms to Contract counsel through Contract obligation advice (Business Support Legal, Contract support; tech4-046, bss5-042) and waits; a needed change of terms is a separate request |
| Customer data is to be used in a trial that starts before the stage 2 checks | `tech.declined.customer-data-in-early-trial` | No customer data is used (guarantee 6) | Runs the trial without customer data |
| A recommendation is to be decided and the stage 2 checks are not all done | `tech.not-ready.recommendation-awaits-stage-two-checks` | No recommendation is decided (guarantee 7) | Waits for the checks |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used in a trial, before or after the checks (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register) | The data does not go into the sandbox and nothing is trialled with it (guarantee 10) | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| *Proposed.* The reasons for not recommending a candidate are to be published, and no rule says where or by which capability | `tech.undecided.unrecommended-candidate-reasons-publication` | The reasons stay with the evaluation (guarantee 3); nothing is published on an assumption | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): guarantee 1.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md), statement 1: guarantee 4.
- [`tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md): guarantee 5, for a vendor every product depends on.
- Technical domain map, purpose, "Demonstrate, don't police", and scope decision "Security, identity & compliance": guarantees 4 and 5. Recorded; no catalog entry.
- Guarantee 2 and precondition 3 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent framework evaluation | requires | Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | Precondition 5: the recommendation decided here requires the stage 2 checks; a trial may start before them only where the licence allows evaluation use without signing (decisions-steward-survey, AI & Agent Engineering 9). Was `precedes` in the other direction. Needs agreement from `tech-architecture-standards` |
| Agent framework evaluation | parallel_with | Practical experimentation (`tech:capability/practical-experimentation`) | Both in stage 3; the graph calls the experiments "the practical experiments behind an evaluation", but no contract shows the evaluation's precondition resting on an experiment's output (entry, open question 4) |
| Agent framework evaluation | precedes | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | Stage 3 before stage 4, and only for a candidate to be bought or built (decisions-steward-survey, AI & Agent Engineering 9). Not `requires`: that contract takes no framework evaluation as an input, and no context-map row carries one to Component sourcing (entry, Contract) |
| Agent framework evaluation | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | The recommendation decided here goes to the register entry (stage 5; decisions-steward-survey, AI & Agent Engineering 9 and 1). Open: whether the edge becomes `triggers`, now that a context-map row carries it, is for the graph |
| Agent framework evaluation | precedes | Adoption support (`tech:capability/adoption-support`) | Adoption support demonstrates a recommended framework and helps teams (stage 6; decisions-steward-survey, AI & Agent Engineering 9). Needs agreement from `tech-experimentation-innovation` |

## Links

- Capability entry: [`../capabilities/agent-framework-evaluation.md`](../capabilities/agent-framework-evaluation.md)
- Specification: [`../specifications/agent-framework-evaluation.feature`](../specifications/agent-framework-evaluation.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Lab environments" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-contract-support-unclear-licence-terms.md`](automation-agent-tooling-to-contract-support-unclear-licence-terms.md), the two-way row to Contract support for unclear licence terms (fourth open register, tech4-046; written in the fifth open register, tech5-023; the answer comes from `bss:capability/contract-obligation-advice`, bss5-042). No context-map row carries a candidate in, or the evaluation to build-or-buy.

## Open questions

1. What a candidate is evaluated against, and whether the Agent methods engineer's view is needed for every candidate (entry, open question 1).
2. Decided: a trial waits for licence clearance unless the licence allows evaluation use without signing; the recommendation waits for all checks (decisions-steward-survey, AI & Agent Engineering 9). Decided (R-52, The Board's choice, third open register, tech3-075): the trial owner judges, here the Agent tooling engineer; unclear terms go to Contract counsel and the trial waits (guarantee 9). Decided (fourth open register, tech4-046 and tech4-047): Contract counsel only, in Contract support, on a two-way row from Automation & agent tooling; guarantee 5 keeps its exception and the declined row now reads "judge a licence for any use other than evaluation". Open: whether waiting for Contract counsel needs its own error code (see the notes); and conflict C45 (parked in the Technical domain map's open questions): if `bss-legal` holds that unclear terms belong to Open-source licence advice, only the row's receiving subdomain changes.
3. Decided (P-78, third open register, tech3-061): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts go into the sandbox; no customer or personal data (guarantee 10).
4. Where the reasons for not recommending are published; the third output has no destination (entry, open question 3).
5. No context-map row carries the candidate in, or the evaluation to build-or-buy (entry, Contract).
6. Decided: demonstrating is Adoption support's (decisions-steward-survey, AI & Agent Engineering 9; guarantee 8).
7. How the evaluation and Practical experimentation divide the stage (entry, open question 4).
