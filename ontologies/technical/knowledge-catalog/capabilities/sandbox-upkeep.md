---
id: tech:catalog/capability/sandbox-upkeep
status: accepted
steward: tech:role/sandbox-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/sandbox-upkeep]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Tools-development sandboxes; scope decision "Production operations"; Decisions from review, "Lab environments" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (design principle 1; Tools-development sandboxes to Technology research & experiments, "sandboxes for experiments")
  - ontologies/technical/domain-models/journey-map.md (Retiring agent tooling or a generator; Providing a tools-development sandbox; Restoring a breached sandbox isolation)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "How far do legal holds and the retention schedule reach?")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - bss:catalog/contract/retention-schedule-management
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-71, P-76, P-78)
  - tech:rag/research-note-sandbox-records-retention
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-23, P-24; tech4-067)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-19, P-20; tech5-065, tech5-066)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Sandbox upkeep

Keeps the Technical Team's tools-development sandboxes usable and current, and retires them when they are no longer needed.

## Where it sits

Tools-development sandboxes subdomain, Experimentation & Innovation domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) Only the Technical Team's own tools-development sandboxes are kept and retired here. Product Teams keep their own sandboxes for product development (Technical domain map, Decisions from review, "Lab environments"), and nothing in production is touched (scope decision "Production operations").

## Roles

- Accountable: Sandbox steward (`tech:role/sandbox-steward`).
- Contributing: Technology researcher (`tech:role/technology-researcher`; notice of sandboxes no longer needed after experiments end).
- In the journey *Retiring agent tooling or a generator* (`tech:journey/agent-tooling-retirement`, stage 5), the Sandbox steward is named with the Records manager (`bss:role/records-manager`, Business Support Team), who acts in Retention schedule management, not here.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: non-production environments carry low risk, so AI can update and retire them within set limits; a role reviews afterwards. Where the limits come from is decided: the Technical Team agrees them by consensus, on a proposal from Tools-development sandboxes, inside Business Support's security policies and the risk appetite approved by the board of directors, and a person reviews the unattended work afterwards (steward survey decision, Experimentation & Innovation 1). The Board set the limits on 10 December 2026 (P-76, tech3-059): with no person present, AI may apply security patches and minor updates, rebuild a sandbox from its recorded definition and retire a sandbox idle for 30 days with nothing linked, all within a monthly spending cap, and a person reviews afterwards. No figure for the cap is decided (Open questions, 2).

## Starts when

- A tools-development sandbox is in use and needs to be kept usable and current (`tech:journey/sandbox-lifecycle`, stage 5).
- A sandbox is no longer needed: an experiment has ended (contributing role's notice, graph), or, in *Retiring agent tooling or a generator*, the Technical Team has agreed to retire agent tooling or a generator and it has been withdrawn from the register (stages 2 and 3), so that the sandboxes kept for it are to be retired (stage 5; journey outcome "its sandboxes are retired").
- A sandbox's isolation has been breached and is to be restored (`tech:journey/sandbox-isolation-breach`, stage 2, with Non-production isolation).

How the notice that a sandbox is no longer needed reaches this capability is not recorded (Open questions, 3).

## Ends when

The sandbox is kept usable and current, or the sandbox is retired, and the Sandbox steward has what was done to review afterwards (graph mode reason). *Proposed:* this entry calls the second fact "the retired sandbox". In *Retiring agent tooling or a generator* the journey ends with the tooling withdrawn from the register, adopters moved to a replacement and its sandboxes retired (journey outcome).

## Exceptions

Settled by recorded decisions:

- Nothing in production and nothing in a Product Team's product-development sandbox is changed or retired here (scope decision "Production operations"; Decisions from review, "Lab environments"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`). Retiring the Technical Team's sandbox for agent tooling changes no adopting team's product.
- Records held in a sandbox are within the reach of the retention schedule and legal holds, and the holder carries the rule out (Business Support and Technical domain maps, Decisions from review, "How far do legal holds and the retention schedule reach?"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`). So a record under a legal hold is not disposed of while the hold applies, and a record is not disposed of before the published period for its kind has passed.
- **Records still to be kept leave a retiring sandbox.** When a sandbox is retired, records still to be kept (under a hold, or within their period) move to a Technical Team record store under Records management & retention's rules, so the sandbox can be retired (steward survey decision, Experimentation & Innovation 1). The record store sits in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule of Records management & retention (open register, tech-047). It is read-only, readable only by the Sandbox steward and the role that made the record, and every read is logged; write-ups are kept while their item is in the register plus one year, agent logs for 90 days, and a legal hold overrides both (The Board, P-71, tech3-054, 10 December 2026; needs evidence).
- **Unattended upkeep stays inside the limits The Board set** (P-76, tech3-059, 10 December 2026): patches and minor updates, rebuilds from the recorded definition, and retirement of a sandbox idle 30 days with nothing linked, within a monthly spending cap; anything else is done by a person; a person reviews afterwards. **The cap** is 10% of the sandbox line in the Technical Team's monthly operating budget; once it is used, further upkeep that month waits for a person (The Board, P-23, tech4-075, 11 December 2026; a Proposal figure, not checked against cost data). The sandbox line is a line of the team's operating budget, agreed by consensus with the budget (fourth open register, tech4-067). Until a line is agreed, nothing that costs money is updated or retired with no person present.
- **What a retired sandbox leaves** (The Board, P-24, tech4-076, 11 December 2026): besides write-ups and agent logs, the recorded definition and change history, upkeep and isolation records with the person's later review, access and read logs, and spending records move to the record store; synthetic test data and build outputs are deleted at retirement.
- **Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) are in a sandbox.** No customer or personal data (The Board, P-78, tech3-061; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 4).

Not settled by any recorded decision; each is an open question:

- No period is set yet for the record kinds P-24 adds (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 1). *Settled* (The Board, P-20, tech5-066, fifth open register, 11 December 2026): nothing of those kinds is disposed of until the research on spending records (tech5-077, under E-01) returns; The Board then sets one period for each kind, and a legal hold overrides every period.
- The amount of the sandbox line. *Settled* (The Board, P-19, tech5-065, fifth open register, 11 December 2026): the team sets it by consensus at its first operating budget, and P-23's 10% applies to that amount; no figure is set now (Open questions, 2).
- A sandbox is used for more than one piece of tooling or experiment, and only one of them is retired.

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): sets where the schedule is made (Records management & retention) and that the holder of a record, here Tools-development sandboxes, carries it out.

## Used by

- `tech:journey/agent-tooling-retirement`, stage 5, "Retirement of sandboxes and records" (with Retention schedule management, Business Support Team).
- `tech:journey/sandbox-lifecycle`, stage 5, "Upkeep of the sandbox", and stage 6, "Retirement of the sandbox" (gap: disposal of sandbox contents against the retention schedule has no capability there).
- `tech:journey/sandbox-isolation-breach`, stage 2, "Containment and restoration of isolation" (with Non-production isolation).
- `tech:journey/documentation-and-permissions-check-rollout`, stage 3 (per the graph).

## Specification

[`../specifications/sandbox-upkeep.feature`](../specifications/sandbox-upkeep.feature)

## Contract

[`../contracts/sandbox-upkeep.md`](../contracts/sandbox-upkeep.md) (draft)

## Open questions

1. **Settled** (steward survey decision, Experimentation & Innovation 1; open register, tech-047): records still to be kept move to a record store in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule of Records management & retention and, where personal data is in it, as a restricted store; the withdraw operation of this capability outputs the records to that subdomain, and the sandbox is retired. How the move is recorded is the record of upkeep.
2. **Settled in part** (same decision; The Board, P-76, tech3-059, 10 December 2026): the limits are patches and minor updates, rebuilds and retirement of a sandbox idle 30 days with nothing linked, within a monthly spending cap, reviewed afterwards. *Settled* (fourth open register, 11 December 2026): the cap is 10% of the sandbox line (The Board, P-23), and the line is set in the Technical Team's operating budget by consensus with it (tech4-067). *Settled* (The Board, P-19, fifth open register): the team sets the line's amount by consensus at its first operating budget; no figure is set now. Open: the amount itself, set at the first operating budget; it reaches Tools-development sandboxes on the row from Team budget & profit-share allocation (tech5-048). The deterministic secondary mode is not tied to any part of the work.
3. How the notice that a sandbox is no longer needed reaches this capability. In this journey the retirement of the tooling is agreed in Consensus decisions & escalation and withdrawn in Reusable frameworks & components (Architecture & Standards); the tooling is kept in Automation & agent tooling or MCP tool generation (AI & Agent Engineering). No context-map row carries any of these to Tools-development sandboxes.
4. How the retention schedule and legal holds reach Tools-development sandboxes: no context-map row carries them from Records management & retention (Business Support) to the Technical Team (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 2). The journey map names the hand-over ("Leads to: bss Records management & retention: retention rules for sandbox records").
5. Which contents of a sandbox count as records, and which may be discarded with the sandbox as working material. *Settled* (The Board, P-71 and P-24): write-ups and agent logs are records, with set periods; the recorded definition and change history, upkeep and isolation records, access and read logs and spending records are records too, with no period set yet; synthetic test data and build outputs are deleted at retirement. *Settled* (The Board, P-20, fifth open register): nothing of the kinds P-24 adds is disposed of until the research on spending records (tech5-077) returns. Open: one period for each kind, which The Board sets once that research returns (needs evidence, tech4-091, tech5-077).
6. Whether a sandbox kept for agent tooling may be retired before migration help to adopters (stage 4) has ended, for example when an architecture demonstration still runs in it. The stages give an order; no source says retirement waits.
7. What "current" means for a sandbox (updates to what, and how often). Not recorded; no time limit or frequency is stated.
8. P-71 needs evidence. A research note finds no US federal or Canadian federal rule that sets a period for sandbox records (`tech:rag/research-note-sandbox-records-retention`), but its findings are carried from earlier files and were not read again, so the flag stays; US state and Canadian provincial rules are not covered (see the run notes, `evidence_needed`).
