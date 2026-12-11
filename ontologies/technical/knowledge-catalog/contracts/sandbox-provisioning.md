---
id: tech:catalog/contract/sandbox-provisioning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/sandbox-provisioning
graph_nodes: [tech:capability/sandbox-provisioning]
sources:
  - tech:catalog/capability/sandbox-provisioning
  - tech:catalog/specification/sandbox-provisioning
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/new-hire-onboarding
  - bss:catalog/policy/access-follows-access-policy
  - tech:rag/research-note-public-data-about-people-california-and-canada
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-78, tech3-061; A6)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-21, C-05; tech4-033)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Sandbox provisioning: capability contract

Promises the Technical Team's members who need a sandbox, and the onboarding of a person placed in the team, that a non-production environment is set up from its definition and is ready for use, that a person placed in the team joins an existing sandbox on a request made here and granted in Business Support's Identity & access management, and that nothing set up here is production or serves a Product Team's product development.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a sandbox | That an experiment, a validation or the development of a tool needs a sandbox, or that a person placed in the team is to be introduced to the lab environment | A Technical Team role: the Agent tooling engineer and the Ontology quality toolsmith (graph); in the onboarding journey, the Onboarding guide (Onboarding & capability assessment). Open: how the need reaches the capability (entry, open question 1) | no | always |
| The person the lab environment is for | That the lab environment is for a particular person being onboarded, named in the lab-access request | Onboarding & capability assessment (Technical Team); held there | yes | in the onboarding journey, for the lab-access request (steward survey decision, Talent Development other 14) |
| The existing sandbox the person joins | Which existing tools-development sandbox the person is to join | Tools-development sandboxes (a provisioned sandbox, guarantee 1); Sandbox steward | no | in the onboarding journey |
| That lab access was granted | That Identity & access management has granted the person access to the existing sandbox | Identity & access management (Business Support Team). Open: no context-map row carries it to this subdomain (see the survey knock-on notes) | no | before the lab environment is shown as ready for the person |
| Sandbox requirements | What the sandbox must offer for the work | Agent tooling engineer (agent framework trials); Ontology quality toolsmith (validation tool development) | no | when the work has requirements of its own |
| The sandbox definition | The definition from which the sandbox is set up. Open: what it holds (entry, open question 5) | Sandbox steward; Tools-development sandboxes | no | always |
| That sandbox infrastructure is available | A fact about the infrastructure the sandbox is set up on | Open: the Technical Team's own budget or the Management Team's workplace technology and procurement (entry, open question 4) | no | always |
| The rules for data in a sandbox | Which data may enter a sandbox: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (steward survey decision, AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026; K-21, both lists allowed; sandbox policy, point 4). A copy of a product's own application counts as a non-personal artifact only when it is code, configuration and schema only, with every secret, key and production address removed, no customer or personal data, and the owning Product Team's agreement (The Board, P-21, 11 December 2026). Personal data in product material is masked before hand-over (The Board, C-05; a Business Support privacy-policy rule; no method named) | Business Support's Data Management & Security, whose answer governs (FINAL-SET A6); written in the sandbox policy. No context-map row carries it to this subdomain (entry, open question 3) | no | when data is to be placed in the sandbox |
| Masked product material, with its masking statement | Code, configuration and schema only, with "Personal data masked: yes", the masking method and its version, the date, the confirming role and the masking record id | SRE, Product Team, from the hand-over of product material (`pt:operation/sandbox-environment-provisioning/hand-over-product-material`, Proposal; fifth open register, pt5-059, bss5-041, 11 December 2026, draft). The context-map row is not drawn yet | no (kinds of fact only) | when product material is to be placed in the sandbox; `tech.declined.data-not-allowed-in-sandbox` stays (guarantee 6) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The ready sandbox | That a non-production sandbox is set up from its definition and is ready for use | The role that stated the need; Technology research & experiments (context-map row "sandboxes for experiments"). To another domain's roles: open, no context-map row (entry, open question 6) | no |
| The lab-access request | That a named person placed in the team is to be given access to a named existing tools-development sandbox | Identity & access management (Business Support Team), which grants the access (steward survey decision, Talent Development other 14). Open: no context-map row from this subdomain (see the survey knock-on notes) | yes |
| A lab environment ready for the person | That the person has joined an existing tools-development sandbox and it is ready for them | Onboarding & capability assessment (the Onboarding guide). Open: no context-map row carries it (entry, open question 6). The person's identity stays in Onboarding & capability assessment | no |
| The provisioned sandbox, for isolation and upkeep | That a sandbox exists and is to be kept separate, usable and current | Tools-development sandboxes (Non-production isolation; Sandbox upkeep), inside the subdomain | no |

## Preconditions

1. A need for a sandbox is stated: an experiment, a validation or the development of a tool, or the introduction of a placed person to the lab environment (`tech:journey/sandbox-lifecycle`, trigger; `tech:journey/new-hire-onboarding-and-assessment`, stage 3). Open: which capability states it (entry, open question 1).
2. A definition exists for the sandbox that is needed (graph mode reason of `tech:capability/sandbox-provisioning`, candidate). Open: what makes one exist (entry, open question 5).
3. Sandbox infrastructure is available. Open: where it comes from (`tech:journey/sandbox-lifecycle`, stage 2, gap; entry, open question 4).
4. The need is for the Technical Team's tools development: it is neither for production nor for a Product Team's product development (`tech:catalog/policy/tools-development-sandboxes-are-non-production`).
5. For a lab environment to be ready for a person: an existing tools-development sandbox has been provisioned for the person to join, and Identity & access management has granted the person access to it ("A person being onboarded joins an existing sandbox, with access granted in Identity & access management"; steward survey decision, Talent Development other 14).

## Guarantees

1. A sandbox is set up from its definition and is ready for use ("A sandbox is set up from its definition for the Technical Team's tools development").
2. In the onboarding journey, the person joins an existing tools-development sandbox, a lab environment is ready for the person once Identity & access management has granted the access, and the Onboarding guide can learn that it is ready ("A lab environment is ready for a person being onboarded"; steward survey decision, Talent Development other 14).
3. What is set up is a non-production environment; nothing is set up or run in production ("Nothing that is provisioned is production").
4. No sandbox is set up for a Product Team's product development ("No sandbox is set up here for a Product Team's product development").
5. No new sandbox is set up for a person being onboarded, and this capability grants no access: it makes the lab-access request, and the access is granted in Identity & access management ("A person being onboarded joins an existing sandbox, with access granted in Identity & access management"; same decision; `bss:catalog/policy/access-follows-access-policy`).
6. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are placed in a sandbox; customer or personal data is declined even when it arrives with allowed data; a copy of a product's own application is placed only when all four conditions of P-21 hold; product material is placed only with its personal data masked ("Public data and Durion's own non-personal artifacts are accepted into a sandbox"; "Customer data or personal data is declined even when it arrives with allowed data"; "A copy of a product's own application enters a sandbox only when every condition holds"; "A copy of a product's own application is declined when a condition is missing"; "Product material reaches a sandbox only with its personal data masked"; The Board, P-78, K-21, P-21 and C-05; sandbox policy, point 4).

Not promised, because nothing recorded supports it: anything about the data a sandbox holds beyond guarantee 6 (entry, open question 3); how the masking is done (C-05 names no method; Data Management & Security); how long provisioning takes (entry, open question 8); how long Identity & access management takes to grant the access.

## Error behaviour

Codes marked new are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A sandbox is to be set up and no need for it is stated | `tech.not-ready.no-sandbox-need-stated` (new) | No sandbox is set up | States the need |
| No definition exists for the sandbox that is needed | `tech.not-found.sandbox-definition-not-available` (new) | No sandbox is set up | Asks the Sandbox steward for a definition. Open: how a definition comes to exist (entry, open question 5) |
| No sandbox infrastructure is available | `tech.not-ready.sandbox-infrastructure-not-available` (new) | No sandbox is set up | Waits for the infrastructure, then tries again |
| Infrastructure is missing and has to be obtained; no rule says through whom | `tech.undecided.sandbox-infrastructure-sourcing` (new) | Open | Stops and raises the open question (entry, open question 4) |
| The environment is asked for production use, or for a Product Team's product development | `tech.declined.not-a-tools-development-sandbox` (new) | No sandbox is set up; guarantees 3 and 4 hold | A Product Team uses its own sandboxes; nothing of the Technical Team's runs in production |
| Customer data, personal data or any data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be placed in the sandbox | `tech.declined.data-not-allowed-in-sandbox` (new, P-78) | That data does not enter; the sandbox may be set up without it | Uses synthetic data or the team's own test accounts |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A copy of a product's own application is to go into the sandbox and one of P-21's conditions does not hold (a database copy, backup or log from a running environment; a secret, key or production address left in; customer or personal data; no agreement from the owning Product Team), or product material is to go in with its personal data not masked (C-05) | `tech.declined.data-not-allowed-in-sandbox` (widened, P-21 and C-05, fourth open register) | The copy or material does not enter (guarantee 6) | Has the copy cleaned or the owning team's agreement recorded, or has the personal data masked under Business Support's privacy policy, then asks again |
| This capability is asked to grant a person access to a sandbox, or to set up a new sandbox for a person being onboarded | `tech.declined.person-sandbox-access-not-granted-here` (new; **Proposal**, open register 2, FINAL-SET tech2-034) | No access is granted and no sandbox is set up for the person (guarantee 5) | Makes the lab-access request to Identity & access management for an existing sandbox |
| A lab environment is to be shown as ready for a person and Identity & access management has not granted the access | `tech.not-ready.lab-access-not-granted` (new; **Proposal**, open register 2, FINAL-SET tech2-034) | The lab environment is not shown as ready (precondition 5) | Waits for the grant from Identity & access management |
| A sandbox is asked about and none is known for that need | `tech.not-found.sandbox-not-found` (new) | Nothing changes | States the need, or asks about another sandbox |

When no lab environment is ready, New-hire onboarding raises its own code, `tech.not-ready.lab-environment-not-available` (`tech:catalog/contract/new-hire-onboarding`); this capability does not raise it.

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 4, guarantees 3, 4 and 6, and the errors `tech.declined.not-a-tools-development-sandbox` and `tech.declined.data-not-allowed-in-sandbox`.
- `bss:catalog/policy/access-follows-access-policy`: not enforced here. It is the reason access is granted in Identity & access management and not here (guarantee 5; steward survey decision, Talent Development other 14).

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire onboarding (`tech:capability/new-hire-onboarding`) | requires | Sandbox provisioning | Precondition 3 of the onboarding contract ("A lab environment is ready for the person") holds only because this capability made it ready (guarantee 2; journey stage 3) |
| Access provisioning (`bss:capability/access-provisioning`) | precedes | Sandbox provisioning | Order only: set-up of equipment and access is stage 2, the lab environment stage 3. The lab access itself is granted in Identity & access management on this capability's request, before the lab environment is shown as ready (precondition 5; steward survey decision, Talent Development other 14); which Identity & access management capability grants it is not named |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | precedes | Sandbox provisioning | Order only, as above |
| Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | precedes | Sandbox provisioning | Order only, as above |

Outside this journey, and so not reported as edges: Non-production isolation (`tech:capability/non-production-isolation`) and Sandbox upkeep (`tech:capability/sandbox-upkeep`), which follow provisioning in `tech:journey/sandbox-lifecycle`.

## Links

- Capability entry: [`../capabilities/sandbox-provisioning.md`](../capabilities/sandbox-provisioning.md)
- Specification: [`../specifications/sandbox-provisioning.feature`](../specifications/sandbox-provisioning.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)
- Decisions: Technical domain map, scope decision "Production operations" and Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: none exists, and none was written. The only context-map row for this subdomain (Tools-development sandboxes to Technology research & experiments, "sandboxes for experiments") is inside one domain, where subdomains may share a model. The hand-over of the ready lab environment to Onboarding & capability assessment crosses a domain boundary with no context-map row (reported in the run notes). The capability contract on the other side is [`new-hire-onboarding`](new-hire-onboarding.md).

## Open questions

1. How the need for a sandbox reaches the capability (entry, open question 1): precondition 1 names the fact, not the capability that produces it.
2. Settled (Talent Development other 14): granting a newly placed person access sits in Identity & access management; the person joins an existing sandbox, and the request is part of Sandbox provisioning. No context-map row yet carries the request and the grant between this subdomain and Identity & access management, and the two error codes the decision needs are defined in `errors.md` as draft names (open register 2, tech2-034; kept as draft names by The Board, 10 December 2026, point 17). `tech.undecided.sandbox-access-for-a-person` is no longer raised here and is retired (open register 2, confirmation point 16).
3. Which data may enter a sandbox (entry, open question 3): *decided* (AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data. *Settled* (K-21, The Board, 10 December 2026): public data that relates to no person and Durion's own non-personal artifacts are allowed. *Settled* (fourth open register, 11 December 2026): a copy of a product's own application counts as a non-personal artifact only on P-21's four conditions, and personal data in product material is masked before hand-over (C-05; a Business Support privacy-policy rule, method not named). *Settled* (The Board, P-21, tech5-067, fifth open register, 11 December 2026): public data that relates to an identifiable person counts as personal data in a sandbox and stays out; Canada federal law supports this (`tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2), and US federal and state law still need evidence (tech4-093; California known only from a search summary). Still open: how the owning Product Team's agreement reaches this subdomain (no context-map row).
4. Where sandbox infrastructure comes from (entry, open question 4): precondition 3 cannot be traced to a capability.
5. What a sandbox definition holds and where definitions are kept (entry, open question 5): precondition 2 cannot be traced to a capability.
6. Hand-overs with no context-map row (entry, open question 6): to Onboarding & capability assessment, to Mentoring & skill growth, and to the other domains whose tools are developed in the sandboxes.
7. The mode is deterministic. Whether provisioning runs on a stated need with nobody calling it, or a role holder starts it each time, is not recorded.
