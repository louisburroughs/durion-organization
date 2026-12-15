---
id: tech:catalog/capability/sandbox-provisioning
status: accepted
steward: tech:role/sandbox-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/sandbox-provisioning]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; scope decision "Production operations"; Decisions from review, "Lab environments")
  - ontologies/technical/domain-models/context-map.md (Tools-development sandboxes to Technology research & experiments, "sandboxes for experiments")
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/contract/new-hire-onboarding
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-21, C-05)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Sandbox provisioning

Sets up the non-production environments in which the Technical Team develops and tests its tools.

## Where it sits

Tools-development sandboxes subdomain, Experimentation & Innovation domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) Product Teams keep their own sandboxes for product development, in their own SRE subdomain (Technical domain map, Decisions from review, "Lab environments"; Product Team domain map, SRE); those are not set up here.

## Roles

- Accountable: Sandbox steward (`tech:role/sandbox-steward`).
- Contributing: Agent tooling engineer (`tech:role/agent-tooling-engineer`; sandbox requirements for agent framework trials); Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`; sandbox requirements for validation tool development).
- In the journey *Onboarding and assessing a new hire placed in the Technical Team* (`tech:journey/new-hire-onboarding-and-assessment`, stage 3), the Onboarding guide (`tech:role/onboarding-guide`) relies on a lab environment being ready for the person; the Sandbox steward is named in the stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: environments can be created from scripted definitions with no judgement; a role owns the definitions.

## Starts when

An experiment, a validation or the development of a tool needs a sandbox (trigger of `tech:journey/sandbox-lifecycle`). In the journey *Onboarding and assessing a new hire placed in the Technical Team*, it starts when a person placed in the Technical Team is to be introduced to the lab environment (stage 3; `tech:catalog/contract/new-hire-onboarding`, precondition 3: "A lab environment is ready for the person").

How the need reaches this capability is open: the journey map records "No capability covers requesting a sandbox" (`tech:journey/sandbox-lifecycle`, stage 1, gap). See Open questions, 1.

## Ends when

The sandbox is set up from its definition and is ready for use (graph description and mode reason; `tech:journey/sandbox-lifecycle`, stage 3). *Proposed:* this entry calls that fact "the ready sandbox". In the onboarding journey, it ends when the person has joined an existing sandbox, with access granted in Identity & access management on the request made here, and a lab environment is ready for the person, which is what New-hire onboarding waits for (steward survey decision, Talent Development other 14).

Keeping the sandbox separate from production (Non-production isolation), keeping it usable and current, and retiring it (Sandbox upkeep) are other candidate capabilities of the same subdomain and come afterwards (`tech:journey/sandbox-lifecycle`, stages 4 to 6).

## Exceptions

Settled by the domain map:

- Nothing is set up in production, and nothing set up here is a production system: the Technical Team runs only its own tools-development sandboxes (scope decision "Production operations").
- No environment is set up here for a Product Team's product development: Product Teams keep their own sandboxes (Decisions from review, "Lab environments").

Settled by the steward survey:

- **A person being onboarded joins an existing sandbox.** Granting a newly placed person access to the lab sits in Business Support's Identity & access management; the person joins an existing tools-development sandbox, and the request is part of Sandbox provisioning (Talent Development other 14; needs agreement from `bss-data-management-security`). No sandbox is set up for the person, and no access is granted here.
- **No customer or personal data.** Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts enter a sandbox; other data is declined (`tech.declined.data-not-allowed-in-sandbox`) (AI & Agent Engineering 12; The Board, P-78, tech3-061 and K-21, 10 December 2026; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 4). A copy of a product's own application counts as a non-personal artifact only when it is code, configuration and schema only, every secret, key and production address is removed, it holds no customer or personal data, and the owning Product Team agreed (The Board, P-21, 11 December 2026). Personal data in product material is masked before it is handed to a sandbox (The Board, C-05, 11 December 2026; a Business Support privacy-policy rule; no method named).

Not settled by any recorded decision; each is an open question:

- No sandbox infrastructure is available. Whether it is bought through the Technical Team's own budget or through the Management Team's workplace technology and procurement is not decided (`tech:journey/sandbox-lifecycle`, stage 2, gap).
- No definition exists for the kind of sandbox that is needed.

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft): access to Durion systems is granted in Identity & access management, in line with the access policy; a newly placed person's access to a sandbox is granted there too (Talent Development other 14).
- Business Support's security and privacy policies bind the Technical Team (Technical context map, design principle 2; `CLAUDE.md`, context-map design rules). Which data may enter is in [the sandbox policy](../policies/tools-development-sandboxes-are-non-production.md), point 4; the masking method is still Data Management & Security's (Open questions, 3).

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, stage 3, "Welcome and introduction to the lab environment".
- `tech:journey/sandbox-lifecycle`, stage 3, "Provisioning of the sandbox".
- `tech:journey/mentoring-and-skill-growth`, stage 2, "Hands-on work on experiments alongside the mentor".
- Also, per the graph, 17 other Technical Team journeys in which a tool, a method or an experiment is built, tried or demonstrated in a sandbox (among them `tech:journey/innovation-intake-and-experiment`, `tech:journey/technology-scouting-to-experiment`, `tech:journey/innovation-generalization-and-validation`, `tech:journey/research-partnership`, `tech:journey/migration-method-development` and `tech:journey/ontology-quality-tool-release`).

## Specification

[`../specifications/sandbox-provisioning.feature`](../specifications/sandbox-provisioning.feature)

## Contract

[`../contracts/sandbox-provisioning.md`](../contracts/sandbox-provisioning.md) (draft)

## Open questions

1. How a need for a sandbox reaches this capability. The journey map records that no capability covers requesting a sandbox; stage 1 of *Providing a tools-development sandbox* uses Team work planning. Whether stating the need is part of this capability, of work planning, or of each using capability is not decided.
2. **Settled** (Talent Development other 14): granting a newly placed person access to the lab sits in Identity & access management; the person joins an existing sandbox, and the request is part of Sandbox provisioning. Still open: the only access row between the teams in the context maps is "access requests" at Automation & agent tooling, so no row yet carries the lab-access request from this subdomain and the grant back; which Identity & access management capability grants it is not named.
3. Which data may enter a sandbox. *Decided* (AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; never customer or personal data (both lists allowed, K-21, The Board, 10 December 2026). *Decided* (fourth open register, 11 December 2026): a copy of a product's own application on P-21's conditions; masking before hand-over (C-05). *Settled* (The Board, P-21, tech5-067, fifth open register, 11 December 2026): public data that relates to an identifiable person counts as personal data in a sandbox and stays out. Still open: how the masking is done (Data Management & Security), and evidence that P-21 matches US federal and state law and Canadian federal law (evidence row tech4-093).
4. Where sandbox infrastructure comes from and who pays for it (the Technical Team's own budget, or the Management Team's workplace technology and procurement). Recorded as a gap; not decided.
5. What a sandbox definition holds, and whether keeping the definitions is part of this capability. The graph's mode reason says "a role owns the definitions"; no source describes them, so the contract takes a definition as an input and promises nothing about its content.
6. Three hand-overs have no context-map row: the ready lab environment from Tools-development sandboxes to Onboarding & capability assessment (Talent Development); the same to Mentoring & skill growth (`tech:journey/mentoring-and-skill-growth`, stage 2); and sandboxes for the tool development of Knowledge Engineering, Architecture & Standards and Delivery Practices & Tooling (AI & Agent Engineering has the row "a ready sandbox; notice of a breach that requires retesting", AI & Agent Engineering 11 and 12), which the journey map shows in many journeys. The only recorded row runs to Technology research & experiments, inside the same domain.
7. Whether a sandbox used for a joint experiment with a Product Team or a research partner is set up on the same terms as one for the team's own work, and whether an outside party is ever given access. Nothing is recorded.
8. No time limit, size, cost limit or number of sandboxes is recorded anywhere.
9. No outside evidence has been gathered. Whether any US federal or state rule, or a Canadian federal or provincial one, bears on what a non-production environment may hold (personal data in test environments, for example) is not in the RAG (see the run notes, `evidence_needed`).
