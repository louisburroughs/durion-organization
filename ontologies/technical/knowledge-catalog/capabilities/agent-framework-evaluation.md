---
id: tech:catalog/capability/agent-framework-evaluation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-framework-evaluation]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Security, identity & compliance"; Decisions from review, "Lab environments", "How many registers does the Technical Team keep of what it has recommended and who adopted it?" and "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?")
  - ontologies/technical/domain-models/context-map.md (subdomain links; External parties; design rules)
  - ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; basis "proposal"; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
---

# Agent framework evaluation

Assesses and demonstrates agent frameworks and automation tools that teams could adopt. In the journey this entry is written for, it is the sandbox trial and the judgement of a candidate's fit for teams; it recommends nothing by itself, buys nothing and binds no team.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map; the subdomain's responsibility ("Agent frameworks, automation tools and their integration with models") covers it.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Technology research & experiments**, in Experimentation & Innovation ("the practical experiments behind an evaluation"). No context-map row runs between Technology research & experiments and Automation & agent tooling (Open questions 5). The trials run in the Technical Team's **Tools-development sandboxes** (journey stage 3 names the Sandbox steward; Technical context map, "Tools-development sandboxes | Technology research & experiments | sandboxes for experiments"); no row runs from the sandboxes to Automation & agent tooling either.

External parties: a candidate may come from a vendor (journey trigger). The context map carries "tools to evaluate" from Technology vendors & open-source communities to **Technology research & experiments**, not to Automation & agent tooling; AI model providers reach Automation & agent tooling ("models, APIs", two-way). Every external interface goes through an anti-corruption layer (Technical context map, section 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`); role map: "Trials of candidate agent frameworks and automation tools in sandboxes before recommendation".
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Fit of candidate frameworks with the domain agent methods".
- **Named in the same stage, not on the capability:** Sandbox steward (`tech:role/sandbox-steward`), for the sandbox the trial runs in (`tech:journey/agent-framework-recommendation`, stage 3).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "AI can run trials and comparisons, but judging fit for teams and demonstrating to them needs a person."

## Starts when

A candidate agent framework or automation tool has been brought forward by scouting, a vendor or a Product Team (`tech:journey/agent-framework-recommendation`, trigger and stage 1), and the journey reaches "Sandbox trial and evaluation" (stage 3), after "Vendor and licence assessment" (stage 2). Whether a trial may begin before the stage 2 checks are done is not recorded (Open questions 2).

## Ends when

The Agent tooling engineer has judged the candidate's fit for teams, favourable or not, and the judgement is recorded with its reasons as the **framework evaluation** (*Proposed* name). The journey goes on to the build-or-buy judgement (stage 4); a recommendation is entered, or the reasons for not recommending are published, only later (journey outcome; stages 5 and 6).

## Exceptions

Settled by a recorded decision, a domain map, the graph (candidate) or a catalog rule:

- **Trials run only in the Technical Team's tools-development sandboxes, never in production** ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, "Practices and tooling, not execution").
- **An AI-prepared comparison is not an evaluation.** Judging fit for teams needs a person (graph mode reason).
- **An evaluation is not a recommendation and binds no team.** What the Technical Team recommends is entered in the one register in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md)); "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose).
- **Evaluating buys nothing, selects no vendor and holds no contract.** A vendor every product depends on is selected in Component sourcing and its contract is held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)); the journey hands to the Management Team's procurement "if the framework needs a shared vendor contract".
- **No licence, legal or security judgement is made here.** Those are the stage 2 capabilities' (Vendor and licence assessment; Business Support's Open-source licence advice and Vendor security requirements); security sits with Business Support (Technical domain map, scope decision "Security, identity & compliance").

Not settled; each is an open question:

- What a candidate is evaluated against (Open questions 1).
- Whether a trial waits for the stage 2 checks (Open questions 2).
- Which data may be used in a trial (Open questions 3).
- Where the reasons for not recommending are published (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- Technical domain map, purpose, "Demonstrate, don't police": recorded; no catalog entry.
- No law is stated here. Whether a candidate's terms of use or licence allow a trial is a stage 2 point, not this capability's.

## Used by

- `tech:journey/agent-framework-recommendation`, "Recommending an agent framework or automation tool", stage 3, Sandbox trial and evaluation. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/model-change-notice` (stage 3, assessment of replacement models), `tech:journey/agent-requirements-proposal` (stage 1), `tech:journey/technology-scouting-to-experiment` (stage 5) and `tech:journey/domain-agent-tooling-release` (stage 2).

## Specification

[`../specifications/agent-framework-evaluation.feature`](../specifications/agent-framework-evaluation.feature)

## Contract

[`../contracts/agent-framework-evaluation.md`](../contracts/agent-framework-evaluation.md) (draft). No cross-domain contract: no context-map row carries a candidate into Automation & agent tooling, or an evaluation out of it, across a domain boundary.

## Personal data

None is needed. A candidate framework or tool and its trial results are not personal data. A vendor that is a sole trader, or a named maintainer of an open-source tool, would be personal data held where the work sits, in Automation & agent tooling; never in this repository. Whether trial data may include personal data is open (Open questions 3).

## Open questions

1. **What a candidate is evaluated against.** No criteria for "fit for teams" are recorded; the Agent methods engineer's view of fit with the domain agent methods is the only named input. Whether that view is needed for every candidate (an automation tool that is not an agent framework, for example) is not recorded.
2. **Order against the stage 2 checks.** The journey puts Vendor and licence assessment, Open-source licence advice and Vendor security requirements in stage 2, before the trial. Whether a sandbox trial may start before they are done, or must wait for them, is not recorded. It decides whether stage 2 is a precondition of stage 3.
3. **Data in a trial.** The rules for which data may enter a sandbox "belong to Business Support's security and privacy policies and are not yet stated" (Technical journey map, *Providing a tools-development sandbox*, stage 4, gap; restated in the sandbox policy).
4. **Reasons for not recommending.** The journey's outcome is that "the reasons for not recommending it are published"; where, by which capability and to whom is not recorded. Needs agreement from `tech-experimentation-innovation` (stage 6) and `tech-architecture-standards` (the register).
5. **Links the graph and the journey have and the context maps do not:** Technology research & experiments to Automation & agent tooling (practical experiments, and candidates from scouting or from a Product Team, stage 1); Automation & agent tooling to Component sourcing (build or buy) (the evaluation, for stage 4). Both cross a domain boundary inside the Technical Team.
6. **Demonstrating.** The graph description says the capability "demonstrates"; the journey's demonstration stage (6) uses Adoption documentation and Adoption support (Packaging & dissemination) and names the Agent tooling engineer there. Whether demonstrating to teams is done in this capability or in Adoption support is not recorded. Needs agreement from `tech-experimentation-innovation`.
7. **Division with Practical experimentation.** Both sit in stage 3; the graph says the experiments are "behind an evaluation". Whether an evaluation always rests on a practical experiment, or the two are separate pieces of work, is not recorded.
8. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
