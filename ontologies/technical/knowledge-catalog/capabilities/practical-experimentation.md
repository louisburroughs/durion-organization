---
id: tech:catalog/capability/practical-experimentation
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/practical-experimentation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; Technology research & experiments; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review "Lab environments")
  - ontologies/technical/domain-models/context-map.md (subdomain links "promising results", "sandboxes for experiments" and "learning through experiments"; design principle 3)
  - ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool, stage 3; Scouting a new technology into an experiment, stages 3 to 6; Investigating an innovation a Product Team discovered, stages 5 and 6)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8; AI & Agent Engineering 9, extended to every technology trial)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-118, Q-126)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-10)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-52, tech3-075)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Practical experimentation

Designing and running hands-on experiments that investigate a new technology, tool or method and record what was learned.

## Where it sits

Subdomain **Technology research & experiments**, in the Technical Team's **Experimentation & Innovation** domain. The subdomain says where the responsibility sits; it does not act.

Links recorded in the Technical context map, section 1:

- "Tools-development sandboxes | Technology research & experiments | sandboxes for experiments": experiments run in the Technical Team's own sandboxes, not in production (same domain).
- "Technology research & experiments | Generalization & validation | promising results": "Only results that hold up are generalized" (same domain).
- "Technology research & experiments | Mentoring & skill growth (both ways) | learning through experiments" (Talent Development; partnership).

## Roles

- **Accountable:** Technology researcher (`tech:role/technology-researcher`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Trials of agent frameworks and automation tools as experiments"; Sandbox steward (`tech:role/sandbox-steward`): "Sandbox environments for each experiment"; Mentor (`tech:role/mentor`): "Supervision of developing members working on the experiments"; Contract counsel (`bss:role/contract-counsel`, Business Support Team): "Answers on unclear licence terms for an evaluation trial (R-52)".
- In `tech:journey/agent-framework-recommendation`, stage 3, the journey map also names the Agent methods engineer (`tech:role/agent-methods-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Choosing what an experiment should prove and reading its results needs a person; AI can build and run much of it." Which part of the work the secondary mode covers is not recorded (Open questions 8).

## Starts when

- A technology, tool or method has been chosen for investigation and a sandbox has been prepared (`tech:journey/technology-scouting-to-experiment`, stages 2, 4 and 5; `tech:journey/innovation-intake-and-experiment`, stages 3 to 5).
- In `tech:journey/agent-framework-recommendation`, stage 3, "Sandbox trial and evaluation": a candidate agent framework or automation tool has been through vendor and licence assessment (stage 2) and is trialled in a sandbox, alongside Agent framework evaluation (AI & Agent Engineering).

## Ends when

The findings are recorded: what was tried and what was learned. The item is then either put forward, with its promising results, for generalization and validation, or set aside with the reason (outcomes of `tech:journey/technology-scouting-to-experiment` and `tech:journey/innovation-intake-and-experiment`). *Proposed:* this entry calls the record "the experiment findings".

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Nothing of an experiment runs in production.** Experiments run in the Technical Team's own tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; context-map link "sandboxes for experiments").
- **A person chooses what an experiment proves and reads its results.** AI may build and run much of it (graph mode reason; candidate). Findings drafted with AI help are not findings until a person holding the Technology researcher role confirms them.
- **Only results that hold up go on.** Promising results pass to Generalization & validation; nothing is offered to another team as tried (context-map link "promising results"; design principle 3, "Generalize at the boundary").
- **A learning member joins an experiment only when its researcher agrees to host.** The researcher running the experiment agrees to host a learning member; the mentor is matched first and the member and mentor agree the plan in Development planning (steward survey decision, Talent Development 8; learning through experiments).
- **Findings are not a recommendation and buy nothing.** A recommendation is recorded in the one register in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md)); the build-or-buy judgement is made in Component sourcing (`tech:journey/agent-framework-recommendation`, stage 4). Adoption is driven by demonstrated value; only Standards-approved standards bind (domain map, purpose).
- **A trial starts early only where the licence allows evaluation use without signing.** A sandbox trial of any technology may start before the vendor and licence checks, without customer data, only where the technology's own licence allows evaluation use without anyone signing for Durion; otherwise it waits for licence clearance (AI & Agent Engineering 9, extended to every technology trial: Q-118, The Board's C-10, 10 December 2026). Who gives licence clearance is unchanged (Vendor and licence assessment, with Business Support's Open-source licence advice). Whether the licence allows evaluation use is judged by the trial owner: the Agent tooling engineer for an agent framework, otherwise the trial's owning role (here the Technology researcher); unclear terms go to Contract counsel (Business Support) and the trial waits (The Board, R-52, tech3-075, 10 December 2026).
- **Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) enter the sandbox.** No customer data and no personal data enter a tools-development sandbox (The Board, P-78, tech3-061, 10 December 2026; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 4).
- **A framework trial is recorded and decided in Agent framework evaluation** (AI & Agent Engineering 9); the Agent tooling engineer's trial work here feeds it.

Not settled; each is an open question:

- What a given licence permits (evidence, Open questions 1). Who judges it is decided: the trial owner (The Board, R-52).
- Where experiment records are kept and for how long (Open questions 3).
- How findings reach Build-or-buy evaluation and Automation & agent tooling (Open questions 5).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft). Point 4 sets which data may enter; the policy lists as not settled whether joint experiments with a Product Team or a research partner run in the Technical Team's sandboxes on the same terms.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why findings are not a recommendation.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): experiment records are records the team keeps itself; no period is set.
- "Generalize at the boundary" (Technical context map, design principle 3). Recorded; no catalog entry.
- No law is stated here. What a vendor's evaluation licence or an open-source licence permits during a trial has no source in the RAG for this capability (US federal law first, then the states involved, which are not listed; Canada where it differs).

## Used by

- `tech:journey/agent-framework-recommendation`, "Recommending an agent framework or automation tool", stage 3, Sandbox trial and evaluation. The specification and contract are written for this journey.
- Also, in the graph: `tech:journey/technology-scouting-to-experiment` (stages 5 and 6), `tech:journey/innovation-intake-and-experiment` (stages 5 and 6), `tech:journey/research-partnership` (stage 4), `tech:journey/ontology-method-development`, `tech:journey/domain-agent-method-release`, `tech:journey/agent-evaluation-tooling-release`, `tech:journey/pipeline-tooling-development`, `tech:journey/documentation-and-permissions-check-rollout` and `tech:journey/mentoring-and-skill-growth`.

## Specification

[`../specifications/practical-experimentation.feature`](../specifications/practical-experimentation.feature)

## Contract

[`../contracts/practical-experimentation.md`](../contracts/practical-experimentation.md) (draft). No cross-domain contract: the sandbox and promising-results links are inside the domain; in this journey nothing crosses on the "learning through experiments" link, which is two-way, with no single owner of what is exposed.

## Personal data

None intended. Findings describe a technology and what it did. A trial of an agent framework may need data to work on; no customer or personal data enters a tools-development sandbox, only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (The Board, P-78; sandbox policy, point 4). Which members worked on an experiment, and what a developing member learned from it, are facts about identifiable people; they are held where the work sits (Technology research & experiments, and Mentoring & skill growth for learning) and never in this repository.

## Open questions

1. **Trial licences.** *Decided* (Q-118; The Board, C-10, 10 December 2026): the trial rule of AI & Agent Engineering 9 applies to every technology trial, `tech.undecided.trial-licence-terms-not-defined` is replaced by `tech.not-ready.trial-awaits-licence-clearance` (with `tech.declined.customer-data-in-early-trial`), and the stage 3 gap of `tech:journey/technology-scouting-to-experiment` goes. *Decided* (The Board, R-52, 10 December 2026): the trial owner judges, and unclear terms go to Contract counsel while the trial waits. Still open, as evidence: what a given licence permits (licence text and governing law: US state contract law, state unknown; in Canada provincial law).
2. **Data in the sandbox.** *Decided* (The Board, P-78, tech3-061, 10 December 2026; `bss-data-management-security`'s answer governs, A6): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; never customer or personal data (both lists allowed, K-21, The Board, 10 December 2026).
3. **Experiment records.** "Where experiment records are kept and how long (retention rules from Records management & retention) is not stated" (gap, `tech:journey/innovation-intake-and-experiment`, stage 6).
4. **Division with Agent framework evaluation.** *Settled* by AI & Agent Engineering 9: Agent framework evaluation records the findings of a framework trial and decides.
5. **Findings to Component sourcing and to AI & Agent Engineering.** *Decided* (The Board, D-11, 10 December 2026): both rows inside the Technical context map are agreed and drawn, from Technology research & experiments "findings from an experiment on a candidate to buy or build" to Component sourcing (build or buy), and "experiment findings: findings from an experiment on agent tooling" to Automation & agent tooling. `tech.undecided.experiment-findings-handover-not-agreed` is retired, with no replacement: the hand-over is drawn.
6. **Reply to an origin team.** "No capability covers reporting the findings back to the origin team" (gap, `tech:journey/innovation-intake-and-experiment`, stage 6). Outside this journey; recorded for completeness.
7. **What makes a result promising** is not recorded (Technical glossary, "Promising results").
8. **The secondary mode.** Which part of an experiment is AI-led and human-approved, and who approves it, is not recorded.
9. **Role question, parked:** who holds the Technology researcher role belongs in the Management domain map's open questions.
