---
id: tech:catalog/contract/agent-requirements-drafting
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-requirements-drafting
graph_nodes: [tech:capability/agent-requirements-drafting]
sources:
  - tech:catalog/capability/agent-requirements-drafting
  - tech:catalog/specification/agent-requirements-drafting
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - tech:catalog/contract/agent-evaluation-tooling
  - tech:catalog/contract/standards-check-definition
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Agent requirements drafting: capability contract

Promises the Technical Team's Technical standards and Agent evaluation tooling that a draft of the AI agent requirements is offered only once a person holding the Agent tooling engineer role has written and confirmed it, and that it applies the published security and privacy policies as they are; and promises every Product Team that a draft binds no team, sets no team's autonomy level and judges no team's agent. Written for `tech:journey/agent-evaluation-tooling-release`, stage 1. The grouping of inputs and outputs, and the names "drafted AI agent requirements" and "confirmed draft", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The call for requirements | That requirements are needed to evaluate against, or that no approved requirements exist, or that evidence shows they need revising | `tech:journey/agent-evaluation-tooling-release` trigger; `tech:journey/agent-requirements-proposal` trigger. *Proposed:* Open: no context-map row carries a Product Team's request into Automation & agent tooling | no | always |
| The published security and privacy policies | The policies the requirements must apply, as published | Security policy & risk (Business Support; graph relation). *Proposed:* Open: the only row ends in Technical standards (entry, open question 2) | no | always |
| Evidence from agent methods and the tool catalog | Requirements drawn from the domain agent methods and from the tool catalog and permission mapping agents call | Agent methods engineer (`tech:role/agent-methods-engineer`), MCP generator maintainer (`tech:role/mcp-generator-maintainer`); same domain (graph, contributing roles) | no | when drafting |
| The approved AI agent requirements in force | The version Standards decided, if any: decided in Standards by Management Team consensus with the CTO's agreement and recorded there with its reasons; the AI agent approval is a review step within that decision (Management decisions-steward-survey, Shared Operations 1) | Standards (Management Team), through Technical standards. None is approved yet (Technical glossary, "AI agent requirements") | no | when revising |
| The confirmation of the draft | That the Agent tooling engineer has written and confirmed the draft | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before the draft goes on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A draft awaiting confirmation | Requirements drafted with AI help, available to no one | Agent tooling engineer | no |
| The confirmed draft of the AI agent requirements | Requirements for agent behaviour, autonomy and checks, confirmed by a person, not yet approved | AI agent standards proposal, in Technical standards, which hands the finished draft to Technical standards for submission (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4), on the Technical context map row "Automation & agent tooling → Technical standards: finished AI agent requirements draft, for submission". Not to Agent evaluation tooling as criteria (decisions-steward-survey, AI & Agent Engineering 5) | no |

## Preconditions

1. Requirements are called for: to evaluate an agent's actions, or because none is approved or evidence shows they need revising (`tech:journey/agent-evaluation-tooling-release` trigger; `tech:journey/agent-requirements-proposal` trigger).
2. To draft: the security and privacy policies that apply are published (scenario "The draft applies the published security and privacy policies as they are"; `bss:catalog/policy/security-policies-published-once-for-every-team`).
3. *Proposed.* For a draft to go on: the Agent tooling engineer has confirmed it (scenario "A draft no person has confirmed goes nowhere"; graph mode reason).
4. To read a confirmed draft: one exists (guarantee 1).

## Guarantees

1. *Proposed.* No draft is offered as AI agent requirements or put forward through Technical standards until the Agent tooling engineer has confirmed it (scenario "A draft no person has confirmed goes nowhere"; graph mode reason).
2. A draft binds no team; it stays advice until Standards approves it, and an approved version in force is unchanged by a draft (scenario "Drafted AI agent requirements bind no team"; Technical domain map, Decisions from review, "Who approves technical standards?" and "Who owns AI governance for product AI agents?").
3. The draft applies the published security and privacy policies as published, keeps no version of its own and changes nothing in them (scenario "The draft applies the published security and privacy policies as they are"; Business Support policy, points 3 and 4).
4. The draft sets no team's autonomy level, judges no team's agent and approves no release; each Product Team owns and oversees its own agent (scenario "The Product Team keeps owning and overseeing its own agent"; Product Team policy, points 1 and 2).
5. Nothing is submitted to Standards from here: AI agent requirements are drafted only here, AI agent standards proposal hands the finished draft to Technical standards, and Technical standards submits it (scenario "A confirmed draft is handed on through AI agent standards proposal, not submitted from here"; decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4; Technical context map, section 4, the row "AI agent and backup-and-recovery requirements proposed for approval" is Technical standards').
6. A draft is not offered as criteria for agent evaluation tooling; the criteria come from the Product Team's own catalog and approved standards (scenario "A draft is not used as evaluation criteria"; decisions-steward-survey, AI & Agent Engineering 5).
7. The confirmed draft crosses to Technical standards only on the Technical context map row "finished AI agent requirements draft, for submission" from Automation & agent tooling (Technical context map, section 1; decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A draft is to go on, or is read as confirmed, and the Agent tooling engineer has not confirmed it | `tech.not-ready.agent-requirements-draft-not-confirmed` | Nothing goes on (guarantee 1) | Takes the draft to the Agent tooling engineer |
| *Proposed.* A draft is asked about, confirmed or put forward and none exists | `tech.not-found.agent-requirements-draft-not-found` | Nothing is changed or returned | Checks which draft is meant, or has one written |
| A draft is to be treated as binding on a team before Standards approves it | `tech.declined.standard-proposal-binds-no-team` (existing) | Nothing binds any team (guarantee 2) | Waits for Standards' decision |
| Requirements are to be treated as approved and Standards has not approved them | `mgmt.not-ready.standard-not-approved` (existing) | Nothing is published as approved (guarantee 2) | Takes them through the standards path |
| The draft is asked to weaken, extend or restate a published security or privacy policy | `tech.declined.security-policy-changed-only-by-security-policy-risk` (existing) | Nothing in the policy is changed (guarantee 3) | Takes the change to Security policy & risk |
| The capability is asked to set a team's autonomy level, judge or halt a team's agent, approve a release, submit to Standards, or require a team to adopt the draft | `tech.declined.outside-agent-requirements-drafting` | None of it is done here (guarantees 4 and 5) | The Product Team oversees its agent; Technical standards proposes; Standards approves |
| *Proposed.* The security and privacy policies are to be taken in here and no context-map row carries them to Automation & agent tooling | `tech.undecided.policy-route-to-agent-requirements-drafting` | No policy is taken in on an assumed link | Stops and raises the open question (open question 2) |
| A draft not yet approved is to serve as criteria for evaluation tooling a team relies on | `tech.declined.draft-requirements-not-evaluation-criteria` | The draft is not offered as criteria (guarantee 6) | The Product Team supplies criteria from its catalog and approved standards |

## Rules enforced

- [`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md), points 3 and 4: precondition 2 and guarantee 3.
- [`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), points 1 and 2: guarantee 4.
- Technical domain map, Decisions from review, "Who approves technical standards?" and "Who owns AI governance for product AI agents?": guarantees 2 and 5. No catalog entry.
- Guarantee 1 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-evaluation-tooling-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent requirements drafting | parallel_with | Standards check definition (`tech:capability/standards-check-definition`) | Both in stage 1; check definition works only on approved standards (its precondition 1), drafting on requirements not yet approved; no source shows either using the other's output |
| Agent requirements drafting | precedes | Agent evaluation tooling (`tech:capability/agent-evaluation-tooling`) | Order only: stage 1 before stage 2. A draft is not a source of evaluation criteria (guarantee 6; decisions-steward-survey, AI & Agent Engineering 5); whether the edge and the stage 1 use stay is listed for the graph |
| AI agent standards proposal (`tech:capability/ai-agent-standards-proposal`) | requires | Agent requirements drafting | AI agent standards proposal hands on only a finished draft written here (guarantee 5; decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4). Outside this journey. Needs agreement from `tech-architecture-standards` |

## Links

- Capability entry: [`../capabilities/agent-requirements-drafting.md`](../capabilities/agent-requirements-drafting.md)
- Specification: [`../specifications/agent-requirements-drafting.feature`](../specifications/agent-requirements-drafting.feature)
- Rules: [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?", "Who owns AI governance for product AI agents?"
- Cross-domain contracts it relies on: none exists. The row to Technical standards is drawn (Technical context map, section 1) but has no cross-domain contract yet; onward, [`technical-standards-to-standards-proposed-and-approved-standards`](technical-standards-to-standards-proposed-and-approved-standards.md) is Technical standards'.

## Open questions

1. Settled: the Technical context map row "Automation & agent tooling → Technical standards: finished AI agent requirements draft, for submission" carries the confirmed draft (guarantee 7); `tech.undecided.agent-requirements-route-to-technical-standards` is no longer raised (open-register-2 CONFIRMATIONS point 16). Still open: the row has no cross-domain contract (entry, open question 1).
2. The route of the security and privacy policies to this subdomain (entry, open question 2). Needs agreement from `bss-data-management-security`.
3. Decided: a draft is not evaluation criteria (decisions-steward-survey, AI & Agent Engineering 5).
4. Decided: drafting is here; AI agent standards proposal hands on the finished draft (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4).
