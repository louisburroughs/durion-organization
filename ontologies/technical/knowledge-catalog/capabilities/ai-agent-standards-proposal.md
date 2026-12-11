---
id: tech:catalog/capability/ai-agent-standards-proposal
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ai-agent-standards-proposal]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Technical standards; Decisions from review "Who approves technical standards?" and "Who owns AI governance for product AI agents?")
  - "ontologies/management/domain-models/domain-map.md (Decisions from review \"Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked?\")"
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technical standards | AI agent and backup-and-recovery requirements proposed for approval | Out to the team")
  - ontologies/management/domain-models/context-map.md (Technical Team, "Standards | AI agent and backup-and-recovery requirements proposed for approval | Into the Management Team")
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard, stage 1)
  - ontologies/technical/domain-models/journey-map.md (Drafting the requirements for product AI agents, stage 5; Proposing requirements for product AI agents, stage 1; Providing observability for product AI agents, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, mode reason, edges and roles; none agreed)
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - tech:catalog/capability/standards-proposal-drafting
  - tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
---

# AI agent standards proposal

Proposes for approval the requirements for how product AI agents behave, how much autonomy they have and how they are checked (graph description, which also says "drafts"; see below). It was decided that the requirements are drafted in Agent requirements drafting (Automation & agent tooling), and that this capability takes the finished draft through Technical standards to Standards; it drafts nothing itself (steward survey, Architecture & Standards 4, amended, and AI & Agent Engineering 5). A proposal decides nothing: the Management Team's Standards subdomain decides it in its one approval capability, and only approved requirements bind a team.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act. Recorded decision: AI governance for product AI agents "follows the standards path: the Technical Team proposes the requirements for agent behaviour, autonomy and checks, and the Management Team's Standards subdomain approves them. Each Product Team owns and oversees its own agent" (Technical and Management domain maps, Decisions from review).

The graph relates the capability to:

- **Standards** (Management Team, Shared Operations), "approval of the proposed AI agent requirements". Carried by the row "AI agent and backup-and-recovery requirements proposed for approval", which both context maps show in the same direction (Technical to Management); its [cross-domain contract](../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md) is written with this entry.
- **Automation & agent tooling** and **Domain agent methods** (Technical Team, AI & Agent Engineering), "source of agent framework and tooling knowledge" and "source of the agent methods the requirements build on". It was decided that the finished draft comes from Agent requirements drafting in Automation & agent tooling (steward survey, Architecture & Standards 4); no context-map row yet carries it into Technical standards (Open questions 2).
- **Product engineering** (Product Team), "ownership and oversight of its own product agent within the approved standards". Oversight sits with the Product Team ([policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)), not here.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`), "Drafting of the requirements for agent behaviour, autonomy and checks".
- **Named in journeys:** Agent methods engineer (`tech:role/agent-methods-engineer`, `mgmt:journey/technical-standard-approval`, stage 1); Standards steward (`mgmt:role/standards-steward`) on the receiving side.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "How much autonomy product agents get and how they are checked is an accountability judgement people must make; AI helps draft." The drafting now sits in Agent requirements drafting (decided); here a person, with AI help, readies the finished draft as the Technical Team's proposal, and nothing reaches Standards until the Standards proposer has approved it.

## Starts when

- Agent requirements drafting has handed over a finished draft of AI agent requirements (steward survey, Architecture & Standards 4 and AI & Agent Engineering 5).
- In `mgmt:journey/technical-standard-approval`, stage 1 "Drafting of the proposal": the Technical Team prepares a proposed standard that includes AI agent requirements (journey trigger).
- No approved AI agent requirements exist yet, or experience, an agent incident, a model change or a policy change shows they need revising (trigger of `tech:journey/agent-requirements-proposal`).

## Ends when

Proposed AI agent requirements, approved by the Standards proposer, have been submitted to Standards; or the Standards proposer has declined the draft and nothing is submitted. The decision is made in Standards' one approval capability (steward survey, Architecture & Standards 4; the graph still names `mgmt:capability/ai-agent-standards-approval`, see Open questions 5); the journey's outcome is that the standard is approved, versioned and published, "or it is returned to the Technical Team with reasons" (Management journey map).

## Exceptions

Settled by a recorded decision, a domain or context map, or a catalog rule:

- **A proposal binds no team.** Only standards approved in Standards bind teams (Technical domain map, Decisions from review "Who approves technical standards?").
- **The Product Team owns and oversees its own agent.** This capability proposes requirements; it oversees, approves, halts or changes no product's agent ([`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), points 1 and 2).
- **A person owns each proposal.** A draft prepared with AI help is not submitted until the Standards proposer has approved it (graph mode reason; candidate).
- **Security and privacy policies are taken as given.** Business Support's published policies are built in through Security policy incorporation (`tech:capability/security-policy-incorporation`), not changed here ([`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)).
- **No drafting here, one path to Standards.** Agent requirements drafting drafts; this capability takes only the finished draft and submits it; AI agent requirements reach Standards by no other route, and Standards decides them in its one approval capability (steward survey, Architecture & Standards 4, amended; AI & Agent Engineering 5).

Not settled; each is an open question:

- How agent method knowledge reaches the draft (Open questions 2).
- What the requirements hold (Open questions 3). Whether the teams they would bind are heard first is settled: it sits in Standards proposal drafting (Open questions 4).
- Which Management node is Standards' one approval capability (Open questions 5).

## Rules it depends on

- [The team owns and oversees its own AI agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft), points 1 and 2.
- [Security policies are published once for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft).
- "Only approved standards are binding" (Technical domain map, Decisions from review). Recorded; no Technical catalog entry.
- No law on AI systems is stated: none is in the RAG (US federal or state; Canada).

## Used by

- `mgmt:journey/technical-standard-approval`, stage 1, Drafting of the proposal, with Standards proposal drafting, Decision input to standards, Security policy incorporation and Backup and recovery requirements proposal. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/agent-requirements-proposal` (stage 5), `tech:journey/ai-agent-requirements-proposal` (stage 1), `tech:journey/agent-action-observability-provision` (stage 1).

## Specification

[`../specifications/ai-agent-standards-proposal.feature`](../specifications/ai-agent-standards-proposal.feature)

## Contract

[`../contracts/ai-agent-standards-proposal.md`](../contracts/ai-agent-standards-proposal.md) (draft). Cross-domain: [`../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md`](../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md) (draft, written with this entry).

## Personal data

None. Requirements describe how agents behave and are checked; they name no person.

## Open questions

1. **Two capabilities, overlapping work.** Decided (steward survey, Architecture & Standards 4, amended; AI & Agent Engineering 5): Agent requirements drafting drafts and this capability takes the finished draft through Technical standards to Standards. `tech:journey/ai-agent-requirements-proposal`, stage 1, still shows both capabilities drafting together (graph change listed in the survey knock-on notes); the graph description of this capability still says "Drafts".
2. **No row from AI & Agent Engineering.** The draft's route from Automation & agent tooling into Technical standards is decided, but no context-map row carries it yet (listed in the survey knock-on notes). Whether Domain agent methods feeds anything to this capability directly, or only to the drafting, is not recorded.
3. **What the requirements hold.** No content is recorded (glossary, "AI agent requirements": "None is written").
4. **Consultation before submission.** Settled (Q-004, open register 2 confirmation apply, confirmed by The Board on 10 December 2026): the hearing of the teams the requirements would bind sits in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034). `tech.undecided.standards-consultation-before-submission` is removed here with no replacement.
5. **Which Management capability decides.** Decided in principle: Standards decides every kind in its one approval capability (steward survey, Architecture & Standards 4). The graph still has AI agent standards approval at stage 2 and Technical standards approval at stage 4 of `mgmt:journey/technical-standard-approval`; which node remains, and whether the other folds into it, is for `mgmt-shared-operations`.
6. **After a return.** Settled (third open register, tech3-046, 10 December 2026): returned requirements may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions. `tech.undecided.standard-proposal-resubmission-after-decline` retires; a new version that does not answer each reason raises `tech.declined.resubmission-without-response-to-reasons`.
7. **Role question, parked:** who holds the Standards proposer role is for the Management domain map's open questions.
