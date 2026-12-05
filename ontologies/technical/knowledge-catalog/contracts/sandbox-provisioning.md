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
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
---

# Sandbox provisioning: capability contract

Promises the Technical Team's members who need a sandbox, and the onboarding of a person placed in the team, that a non-production environment is set up from its definition and is ready for use, and that nothing set up here is production or serves a Product Team's product development.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a sandbox | That an experiment, a validation or the development of a tool needs a sandbox, or that a person placed in the team is to be introduced to the lab environment | A Technical Team role: the Agent tooling engineer and the Ontology quality toolsmith (graph); in the onboarding journey, the Onboarding guide (Onboarding & capability assessment). Open: how the need reaches the capability (entry, open question 1) | no | always |
| The person the lab environment is for | That the lab environment is for a particular person being onboarded | Onboarding & capability assessment (Technical Team); held there | yes | Open: only in the onboarding journey, and whether the capability needs to know the person at all depends on where access sits (entry, open question 2) |
| Sandbox requirements | What the sandbox must offer for the work | Agent tooling engineer (agent framework trials); Ontology quality toolsmith (validation tool development) | no | when the work has requirements of its own |
| The sandbox definition | The definition from which the sandbox is set up. Open: what it holds (entry, open question 5) | Sandbox steward; Tools-development sandboxes | no | always |
| That sandbox infrastructure is available | A fact about the infrastructure the sandbox is set up on | Open: the Technical Team's own budget or the Management Team's workplace technology and procurement (entry, open question 4) | no | always |
| The rules for data in a sandbox | Which data may enter a sandbox | Security policy & risk (Business Support Team). Open: not stated, and no context-map row carries them to this subdomain (entry, open question 3) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The ready sandbox | That a non-production sandbox is set up from its definition and is ready for use | The role that stated the need; Technology research & experiments (context-map row "sandboxes for experiments"). To another domain's roles: open, no context-map row (entry, open question 6) | no |
| A lab environment ready for the person | That a tools-development sandbox is ready for a person being onboarded | Onboarding & capability assessment (the Onboarding guide). Open: no context-map row carries it (entry, open question 6). The person's identity stays in Onboarding & capability assessment | no |
| The provisioned sandbox, for isolation and upkeep | That a sandbox exists and is to be kept separate, usable and current | Tools-development sandboxes (Non-production isolation; Sandbox upkeep), inside the subdomain | no |

## Preconditions

1. A need for a sandbox is stated: an experiment, a validation or the development of a tool, or the introduction of a placed person to the lab environment (`tech:journey/sandbox-lifecycle`, trigger; `tech:journey/new-hire-onboarding-and-assessment`, stage 3). Open: which capability states it (entry, open question 1).
2. A definition exists for the sandbox that is needed (graph mode reason of `tech:capability/sandbox-provisioning`, candidate). Open: what makes one exist (entry, open question 5).
3. Sandbox infrastructure is available. Open: where it comes from (`tech:journey/sandbox-lifecycle`, stage 2, gap; entry, open question 4).
4. The need is for the Technical Team's tools development: it is neither for production nor for a Product Team's product development (`tech:catalog/policy/tools-development-sandboxes-are-non-production`).

## Guarantees

1. A sandbox is set up from its definition and is ready for use ("A sandbox is set up from its definition for the Technical Team's tools development").
2. In the onboarding journey, a lab environment is ready for the person, and the Onboarding guide can learn that it is ready ("A lab environment is ready for a person being onboarded").
3. What is set up is a non-production environment; nothing is set up or run in production ("Nothing that is provisioned is production").
4. No sandbox is set up for a Product Team's product development ("No sandbox is set up here for a Product Team's product development").

Not promised, because nothing recorded supports it: that a person has access to the sandbox (entry, open question 2); anything about the data a sandbox holds beyond its being non-production (entry, open question 3); how long provisioning takes (entry, open question 8).

## Error behaviour

Codes marked new are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A sandbox is to be set up and no need for it is stated | `tech.not-ready.no-sandbox-need-stated` (new) | No sandbox is set up | States the need |
| No definition exists for the sandbox that is needed | `tech.not-found.sandbox-definition-not-available` (new) | No sandbox is set up | Asks the Sandbox steward for a definition. Open: how a definition comes to exist (entry, open question 5) |
| No sandbox infrastructure is available | `tech.not-ready.sandbox-infrastructure-not-available` (new) | No sandbox is set up | Waits for the infrastructure, then tries again |
| Infrastructure is missing and has to be obtained; no rule says through whom | `tech.undecided.sandbox-infrastructure-sourcing` (new) | Open | Stops and raises the open question (entry, open question 4) |
| The environment is asked for production use, or for a Product Team's product development | `tech.declined.not-a-tools-development-sandbox` (new) | No sandbox is set up; guarantees 3 and 4 hold | A Product Team uses its own sandboxes; nothing of the Technical Team's runs in production |
| Data is to be placed in the sandbox when it is set up, and no rule says which data may enter | `tech.undecided.sandbox-data-rules-not-stated` (new) | Open; the sandbox may be set up without the data | Stops and raises the open question (entry, open question 3) |
| A person is to be given access to the sandbox, and no rule says whether that is done here or in Business Support's Access provisioning | `tech.undecided.sandbox-access-for-a-person` (new) | Open; no access is granted by this capability | Stops and raises the open question (entry, open question 2) |
| A sandbox is asked about and none is known for that need | `tech.not-found.sandbox-not-found` (new) | Nothing changes | States the need, or asks about another sandbox |

When no lab environment is ready, New-hire onboarding raises its own code, `tech.not-ready.lab-environment-not-available` (`tech:catalog/contract/new-hire-onboarding`); this capability does not raise it.

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 4, guarantees 3 and 4, and the error `tech.declined.not-a-tools-development-sandbox`.
- `bss:catalog/policy/access-follows-access-policy`: not enforced here. It is the reason this contract promises no access to a person; see the error `tech.undecided.sandbox-access-for-a-person`.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire onboarding (`tech:capability/new-hire-onboarding`) | requires | Sandbox provisioning | Precondition 3 of the onboarding contract ("A lab environment is ready for the person") holds only because this capability made it ready (guarantee 2; journey stage 3) |
| Access provisioning (`bss:capability/access-provisioning`) | precedes | Sandbox provisioning | Order only: set-up of equipment and access is stage 2, the lab environment stage 3. Whether the lab environment needs the access granted first is open (entry, open question 2) |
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
2. Where giving a person access to a sandbox sits, and whether "ready for the person" means a sandbox of the person's own or an existing one (entry, open question 2): guarantee 2 promises readiness only.
3. Which data may enter a sandbox (entry, open question 3).
4. Where sandbox infrastructure comes from (entry, open question 4): precondition 3 cannot be traced to a capability.
5. What a sandbox definition holds and where definitions are kept (entry, open question 5): precondition 2 cannot be traced to a capability.
6. Hand-overs with no context-map row (entry, open question 6): to Onboarding & capability assessment, to Mentoring & skill growth, and to the other domains whose tools are developed in the sandboxes.
7. The mode is deterministic. Whether provisioning runs on a stated need with nobody calling it, or a role holder starts it each time, is not recorded.
