---
id: tech:catalog/capability/agent-requirements-drafting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-requirements-drafting]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rule "Demonstrate, don't police"; Decisions from review, "Who approves technical standards?" and "Who owns AI governance for product AI agents?")
  - ontologies/technical/domain-models/context-map.md (section 1; section 4, Business Support Team and Management Team rows)
  - ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling; Drafting the requirements for product AI agents)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and relations; basis "map"; none agreed)
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - tech:catalog/capability/agent-evaluation-tooling
  - tech:catalog/capability/standards-check-definition
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
---

# Agent requirements drafting

Drafts the requirements for product AI agents' behaviour, autonomy and checks that the Technical Team proposes through the standards path (graph description). It writes the draft; AI agent standards proposal hands the finished draft to Technical standards, which submits it to the Management Team's Standards subdomain, where it is decided in Standards' one approval capability; only then does it bind a team (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4).

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates it to four other subdomains:

- **Technical standards** (Architecture & Standards): "putting forward of the drafted requirements as a proposed standard". No context-map row runs from Automation & agent tooling to Technical standards (Open questions 1).
- **Standards** (Management Team): "approval of the requirements, which bind teams only once approved". The row is Technical standards' ("AI agent and backup-and-recovery requirements proposed for approval", Technical context map, section 4), not this subdomain's.
- **Security policy & risk** (Business Support): "source of the security and privacy policies the requirements must apply". The only row carrying security policies into the Technical Team ends in Technical standards ("Technical standards | security policies | Into the Technical Team"), not here (Open questions 2).
- **Contracts & MCP tool catalog** (Product Team): "the product's agent and tool catalog that must meet the approved requirements". Nothing is handed to it from here; approved requirements reach teams through Standards.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Requirements drawn from the domain agent methods on proposals and human decisions"; MCP generator maintainer (`tech:role/mcp-generator-maintainer`): "Requirements on the tool catalog and permission mapping agents call".
- **Named in the journey beside it:** Standards proposer (`tech:role/standards-proposer`), stage 1 of `tech:journey/agent-evaluation-tooling-release`.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Requirements on agent autonomy and checks set who is accountable, so a person writes them with AI help before proposing." AI may suggest wording; a person holding the Agent tooling engineer role writes and confirms the draft.

## Starts when

In `tech:journey/agent-evaluation-tooling-release`, stage 1, "Intake of the requirements to evaluate against", when "Approved or proposed AI agent requirements, or a Product Team's request, call for a way to evaluate an agent's actions" (trigger). Its own journey, `tech:journey/agent-requirements-proposal`, starts when "No approved requirements exist yet, or experience, an agent incident, a model change or a policy change shows the requirements need revising".

## Ends when

The Agent tooling engineer has confirmed a draft of the AI agent requirements, and it is available to AI agent standards proposal to hand to Technical standards. A draft is not evaluation criteria: agent evaluation tooling evaluates against criteria the Product Team supplies from its catalog and approved standards (decisions-steward-survey, AI & Agent Engineering 5). The draft binds no team until Standards approves it.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **A draft binds no team.** "Only approved standards are binding" (Technical domain map, Decisions from review, "Who approves technical standards?"); the Technical Team proposes the requirements for agent behaviour, autonomy and checks and Standards approves them ("Who owns AI governance for product AI agents?").
- **A person writes the draft.** AI helps; a draft no person has confirmed is not put forward and not offered as requirements to evaluate against (graph mode reason).
- **Security and privacy policies are applied as published.** They are published once and accepted as they are; the draft keeps no version of its own and changes none of them ([policy](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md), points 3 and 4).
- **The Product Team owns and oversees its own agent.** The draft sets no team's autonomy level, judges no team's agent and approves no release ([policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), points 1 and 2).
- **Drafting is here; submitting is not.** AI agent requirements are drafted only here; AI agent standards proposal hands the finished draft to Technical standards, which submits it to Standards. This capability submits nothing to Standards (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4).
- **A draft is not evaluation criteria.** Agent evaluation tooling evaluates against criteria the Product Team supplies from its catalog and approved standards, not against a draft (decisions-steward-survey, AI & Agent Engineering 5).

Not settled; each is an open question:

- By which context-map row the finished draft reaches AI agent standards proposal in Technical standards (Open questions 1).
- How the security and privacy policies reach this subdomain (Open questions 2).

## Rules it depends on

- [Security policies are published once for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft).
- [The team owns and oversees its own AI agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft).
- Technical domain map, Decisions from review, "Who approves technical standards?" and "Who owns AI governance for product AI agents?": recorded decisions; no catalog entry.
- No law is stated here. Whether any law in the US (federal or a state) or Canada sets requirements for AI agents that the draft must apply is a point with no source in the RAG (see the notes' evidence needed).

## Used by

- `tech:journey/agent-evaluation-tooling-release`, "Providing agent evaluation tooling", stage 1. The specification and contract are written for this journey.
- Also, in the Technical graph, not taken through phase 5 here: `tech:journey/agent-requirements-proposal` (stage 3), `tech:journey/agent-control-tooling-release` (stage 1), `tech:journey/agent-incident-learning` (stage 5) and `tech:journey/ai-agent-requirements-proposal` (stage 1).

## Specification

[`../specifications/agent-requirements-drafting.feature`](../specifications/agent-requirements-drafting.feature)

## Contract

[`../contracts/agent-requirements-drafting.md`](../contracts/agent-requirements-drafting.md) (draft). No cross-domain contract is written: no context-map row carries the draft from Automation & agent tooling to Technical standards.

## Personal data

None. The requirements are about agents' behaviour, autonomy and checks, not about people.

## Open questions

1. **Route to Technical standards.** Decided: the finished draft goes to AI agent standards proposal, in Technical standards (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4). The Technical context map row "Automation & agent tooling → Technical standards: finished AI agent requirements draft, for submission" now carries it, so `tech.undecided.agent-requirements-route-to-technical-standards` is no longer raised (open-register-2 CONFIRMATIONS point 16). Still open: the row has no cross-domain contract.
2. **Route of the policies.** The graph names Security policy & risk as the source of the security and privacy policies the requirements apply; the only row ends in Technical standards. Whether they reach this subdomain directly or through Technical standards is not recorded. Needs agreement from `bss-data-management-security`.
3. **Drafts as evaluation criteria.** Decided: they are not; the Product Team supplies the criteria from its catalog and approved standards (decisions-steward-survey, AI & Agent Engineering 5). The evaluation journey's trigger in the graph still says "Approved or proposed AI agent requirements".
4. **Line with AI agent standards proposal.** Decided: drafting sits here; AI agent standards proposal only hands the finished draft on (decisions-steward-survey, AI & Agent Engineering 5 and Architecture & Standards 4). The graph description of `tech:capability/ai-agent-standards-proposal` still says "Drafting and proposing".
5. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
