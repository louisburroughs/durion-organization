---
id: tech:catalog/capability/non-production-isolation
status: accepted
steward: tech:role/sandbox-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/non-production-isolation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Tools-development sandboxes; purpose "Practices and tooling, not execution"; scope decision "Production operations"; Decisions from review, "Lab environments")
  - ontologies/technical/domain-models/context-map.md (design principle 1; Tools-development sandboxes to Technology research & experiments, "sandboxes for experiments")
  - ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation, stage 3; Providing a tools-development sandbox, stage 4; Restoring a breached sandbox isolation)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, role and journeys)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/customer-off-boarding-automation-tooling
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Non-production isolation

Keeps the Technical Team's tools-development sandboxes separate from any production system and from the Product Teams' own product-development sandboxes.

## Where it sits

Tools-development sandboxes subdomain, Experimentation & Innovation domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) Product Teams keep their own sandboxes for product development (Technical domain map, Decisions from review, "Lab environments"); keeping those separate from their own production is not done here.

## Roles

- Accountable: Sandbox steward (`tech:role/sandbox-steward`).
- Contributing: none is recorded in the graph for this capability.
- Named with it in journey stages: the Off-boarding automation engineer (`tech:role/off-boarding-automation-engineer`) in `tech:journey/off-boarding-automation-release`, stage 3, whose tools are tested in the isolated sandbox; the Security risk architect (`bss:role/security-risk-architect`, Business Support Team) in `tech:journey/sandbox-lifecycle`, stage 4, "Isolation and security set-up".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "Separation from production and from Product Team sandboxes is best enforced by access and network rules a role owns." *Proposed:* this entry calls those rules "the isolation rules". What they hold is not recorded (Open questions, 2).

## Starts when

- A sandbox has been provisioned and is to be kept separate before it is used (`tech:journey/sandbox-lifecycle`, stage 4, after Sandbox provisioning at stage 3; Sandbox provisioning contract, output "The provisioned sandbox, for isolation and upkeep").
- In `tech:journey/off-boarding-automation-release`, stage 3, "Building and sandbox testing of the tools": the off-boarding tools are to be tested in a tools-development sandbox, which must not reach a production system (`tech:catalog/contract/customer-off-boarding-automation-tooling`, guarantee 5).
- A sandbox is found to reach a production system, a Product Team's sandbox, or data it may not hold (trigger of `tech:journey/sandbox-isolation-breach`, stage 1, "Detection of the breach").

## Ends when

The sandbox is kept separate from every production system and from the Product Teams' sandboxes, for as long as it exists (graph description). *Proposed:* this entry calls that fact "the isolated sandbox". When a breach is found, this capability ends its part once the breach is recorded and the Sandbox steward knows of it; restoring isolation is stage 2 of `tech:journey/sandbox-isolation-breach` (with Sandbox upkeep), and reporting it is stage 3 (Business Support's Security risk assessment).

## Exceptions

Settled by the domain map:

- No sandbox is connected to a production system: the Technical Team runs nothing in production and runs only its own tools-development sandboxes (scope decision "Production operations"; policy point 1).
- No tools-development sandbox is joined with a Product Team's product-development sandbox: both teams keep their own (Decisions from review, "Lab environments"; policy point 2).

Settled by the steward survey (AI & Agent Engineering 12; policy point 3):

- A sandbox holds no customer or personal data, only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (The Board, P-78, tech3-061, 10 December 2026); a sandbox found holding data it may not hold is recorded as a breach like one found reaching production.
- Tools tested in a breached sandbox are tested again: the roles that tested in it are told, and the retest is done where the tools are built.
- Records still to be kept move before a sandbox is retired; that is Sandbox upkeep's.

Not settled by any recorded decision; each is an open question:

- What the isolation rules hold, and who keeps them (Open questions, 2).
- Whether work in a sandbox stops while a breach is open (Open questions, 3).
- How a breach is reported to Business Support, and whether a privacy-incident duty arises (Open questions, 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft). Its "Not settled by this rule" names this capability as where the separation sits.
- Business Support's security and privacy policies bind the Technical Team (Technical context map, design principle 2; `CLAUDE.md`, context-map design rules). Which data may enter a sandbox is in [the sandbox policy](../policies/tools-development-sandboxes-are-non-production.md), point 4. How a breach is reported is not stated, so there is no entry to link (Open questions, 4).

## Used by

- `tech:journey/off-boarding-automation-release`, "Building customer off-boarding automation", stage 3, "Building and sandbox testing of the tools". The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/sandbox-lifecycle` (stage 4), `tech:journey/sandbox-isolation-breach` (stages 1 and 2), `tech:journey/domain-agent-tooling-release` (stage 3), `tech:journey/pipeline-tooling-development` (stage 2), `tech:journey/innovation-intake-and-experiment` (stage 4), `tech:journey/technology-scouting-to-experiment` (stage 4), `tech:journey/innovation-generalization-and-validation` (stage 2) and `tech:journey/research-partnership` (stage 4). The breach scenario of the specification is drawn from `tech:journey/sandbox-isolation-breach` because it applies to every sandbox, including the one the off-boarding tools are tested in.

## Specification

[`../specifications/non-production-isolation.feature`](../specifications/non-production-isolation.feature)

## Contract

[`../contracts/non-production-isolation.md`](../contracts/non-production-isolation.md) (draft)

## Personal data

None is meant to be held. No customer or personal data enters a sandbox (AI & Agent Engineering 12; The Board, P-78).

## Open questions

1. **Data in a sandbox. Decided in part** (AI & Agent Engineering 12): no customer or personal data unless Business Support's policy allows it; holding forbidden data is a breach; tools tested in a breached sandbox are retested. *Decided* (The Board, P-78, tech3-061, 10 December 2026; `bss-data-management-security`'s answer governs, FINAL-SET A6): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; never customer or personal data, so customer data may not be used to test the off-boarding tools (both lists allowed, K-21, The Board, 10 December 2026).
2. **The isolation rules.** The graph says separation is enforced "by access and network rules a role owns". No source says what the rules hold, where they are kept, or whether keeping them is part of this capability or of Sandbox provisioning's sandbox definition.
3. **Work during a breach.** Whether a sandbox found reaching production is taken out of use until isolation is restored is not recorded; the breach journey's outcome says only that isolation is restored, reported and its cause fixed.
4. **Reporting a breach.** "The reporting path and any privacy-incident duty depend on Business Support's policies and on which US states (and possibly Canadian provinces) the data concerns; both are open" (`tech:journey/sandbox-isolation-breach`, stage 3, gap). No context-map row carries a breach from Tools-development sandboxes to Business Support (see the run notes, `handovers_without_row`). No law is stated here: the RAG holds no source on breach notification (`evidence_needed`).
5. **How a breach is found.** Whether isolation is checked on a schedule, on each change to a sandbox, or only when someone notices is not recorded.
6. **Hand-over to the domains that test in the sandboxes.** The isolated sandbox is used by Automation & agent tooling (AI & Agent Engineering) in this journey; settled for Automation & agent tooling: the row "a ready sandbox; notice of a breach that requires retesting" (AI & Agent Engineering 11 and 12). The other domains that test in the sandboxes have no row.
7. **A sandbox of a willing Product Team. Settled** (Q-126, confirmed by The Board, 10 December 2026): a validation may run in a willing Product Team's own sandbox under that team's data rule; that sandbox is not a tools-development sandbox, and nothing here keeps it separate.
8. **Role question, parked:** who holds the Sandbox steward role belongs in the Management domain map's open questions.
