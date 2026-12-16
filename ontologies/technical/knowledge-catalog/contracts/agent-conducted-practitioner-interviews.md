---
id: tech:catalog/contract/agent-conducted-practitioner-interviews
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-conducted-practitioner-interviews
graph_nodes: [tech:capability/agent-conducted-practitioner-interviews]
sources:
  - tech:catalog/capability/agent-conducted-practitioner-interviews
  - tech:catalog/specification/agent-conducted-practitioner-interviews
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/practitioner-research-safeguards
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - tech:catalog/capability/ai-assisted-interview-method
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/practitioner-interviews-and-observation
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 8)
---

# Agent-conducted practitioner interviews: capability contract

Promises every Product Team that runs practitioner research an agent-conducted interview and observation method, completed by a person holding the Agent methods engineer role and built on the practitioner research safeguards that have been set, which the team may choose for a research round; and promises that the method adds no privacy requirement, retention period or jurisdiction of its own, binds no team, and runs no session, obtains no consent and holds no research records for any team. Written for `pt:journey/practitioner-research-round`, stage 3. The names "drafted agent-conducted method version" and "agent-conducted interview method" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The interview and observation methods | How practitioners are interviewed and observed, as set in Practitioner research methods | Practitioner research methods (Knowledge Engineering), row "interview & observation agents"; *AI-assisted interview method* and *Practitioner observation method*, on the cross-domain contract [`practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`](practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (events "interview method set for agents" and "observation method approved for agents") | no | always |
| The practitioner research safeguards | What interviews and observation must follow, as set by the Practitioner research methodologist | Practitioner research methods (`tech:catalog/contract/practitioner-research-safeguards`, output "The practitioner research safeguards", to Domain agent methods) | no | always |
| The knowledge-engineering method | The lifecycle by which evidence enters the ontology | Ontology engineering methods, row "knowledge-engineering method"; Ontology methodologist contributing on fit | no | always |
| *Proposed.* The need for an agent-conducted method | That a Product Team or Practitioner research methods asks for agents to conduct structured sessions | Open: `tech:journey/agent-interview-method-adaptation`, trigger; no context-map row carries a Product Team's request (entry, open question 5) | no | to draft a new version |
| The engineer's completion | That a person holding the Agent methods engineer role has completed a drafted version | Agent methods engineer (`tech:role/agent-methods-engineer`) | no | for a version to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted agent-conducted method version | How an agent takes part in structured sessions, as drafted with AI help, not yet completed | Agent methods engineer; held in Domain agent methods | no |
| *Proposed.* A comparison with the safeguards | Where a drafted version does not carry the safeguards that have been set | Agent methods engineer | no |
| The agent-conducted interview method | The completed version, stating the safeguards it carries | Knowledge acquisition & practitioner research (Product Team), row "domain agent methods" (cross-domain contract); Automation & agent tooling (same domain, row "agent tooling") | no |

## Preconditions

1. To draft a version: the interview and observation methods are available from Practitioner research methods (row "interview & observation agents"; `tech:journey/agent-interview-method-adaptation`, stage 1 before stage 3).
2. *Proposed.* To draft or complete a version: the practitioner research safeguards have been set (scenario "No version is adapted before the safeguards are set"; `tech:catalog/contract/practitioner-research-safeguards`, guarantees 1 and 2).
3. To complete a version: a drafted version exists and a person holding the Agent methods engineer role completes it (scenario "A version drafted with AI help is not offered until the Agent methods engineer completes it"; graph mode reason).
4. For a team to read or choose the method: a version has been published to Product Teams (scenario "A Product Team chooses the method and runs its research itself", second Given).
5. To offer a new version: it has been piloted inside a willing Product Team's research, judged against success criteria written before the pilot started, and the judgement is recorded in Practitioner research methods (scenario "A new version is piloted before it is offered"; decisions-steward-survey, Knowledge Engineering 8).

## Guarantees

1. A completed version states which practitioner research safeguards it carries, and states no privacy requirement, retention period or jurisdiction of its own (scenario "A completed agent-conducted method carries the practitioner research safeguards"; `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`, points 1 to 6, *Proposed*).
2. A version drafted with AI help is not offered to Product Teams until the Agent methods engineer has completed it; a version completed earlier still stands (scenario "A version drafted with AI help is not offered until the Agent methods engineer completes it"; graph mode reason, candidate).
3. *Proposed.* No version is completed while no safeguards have been set; the need is put to Practitioner research methods (scenario "No version is adapted before the safeguards are set").
4. The method binds no team: choosing it needs no approval from the Technical Team; the team runs its own sessions, oversees its own agent and holds its research records; the Technical Team runs no session, recruits no practitioner and obtains no consent (scenario "A Product Team chooses the method and runs its research itself"; Technical context map, design principles 1 and 2; guide 4; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, statement 1; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
5. Under the method, the relationship with practitioners stays with the team's Practitioner researcher (same scenario, last Then; `pt:catalog/contract/practitioner-interviews-and-observation`, guarantee 4).
6. The method holds no personal data and names no AI model or provider (entry, Personal data; Technical context map, section 3, anti-corruption layer).
7. A new version is not offered to teams until its pilot has been judged against criteria written beforehand and the judgement is recorded in Practitioner research methods; this capability runs no pilot and holds no pilot records (scenario "A new version is piloted before it is offered"; decisions-steward-survey, Knowledge Engineering 8 and 7).

Not promised, because nothing recorded supports it: that an agent may conduct a session with no person present (entry, open question 1); how consent is obtained or recorded (open question 3); that the method meets any law (open question 4).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be drafted and the interview and observation methods are not available from Practitioner research methods | `tech.not-ready.interview-observation-methods-not-available` | Nothing is drafted on an assumed method (precondition 1) | Has Practitioner research methods set and pass on the methods, then tries again |
| *Proposed.* A version is to be drafted or completed and no practitioner research safeguards have been set | `tech.not-found.research-safeguards-not-found` (existing) | No version is completed (guarantee 3) | Puts the need for safeguards to Practitioner research methods |
| A drafted version is to be offered to teams, or relied on, before the Agent methods engineer has completed it | `tech.not-ready.agent-interview-method-not-completed` | It goes nowhere; a version completed earlier stands (guarantee 2) | Puts the drafted version to the Agent methods engineer |
| *Proposed.* A version is to be completed, compared or read and none exists | `tech.not-found.agent-interview-method-not-found` | Nothing is changed or returned | Checks which version is meant, or has one drafted |
| A team asks for the method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` (existing) | Nothing is given in its place (precondition 4) | Waits for, or asks for, a published version |
| The capability is asked to run a session for a team, recruit practitioners, obtain consent, hold or dispose of research records, approve or stop a team's research, or require a team to use the method | `tech.declined.outside-agent-conducted-practitioner-interviews` | None of it is done here (guarantee 4) | The team runs its research and holds its records (Practitioner interviews and observation, Research privacy safeguards); Standards for anything binding |
| *Proposed.* The method is to let an agent conduct a session with no person present | `tech.undecided.unattended-agent-session-not-decided` | No version says so; the relationship stays with the Practitioner researcher (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| A new version is to be offered for teams to choose before its pilot has been judged and the judgement recorded | `tech.not-ready.method-version-not-trialled` (replaces `tech.not-ready.agent-interview-method-not-piloted`, The Board, D-10, 10 December 2026) | It is not offered; a version offered earlier stands (guarantee 7) | Has the pilot run in a willing team's research and judged against criteria written beforehand (Research method piloting) |
| *Proposed.* The method is to say how or when an agent obtains a practitioner's consent | `tech.undecided.consent-recording-not-defined` (existing) | The method carries the safeguard's ask for consent and says no more | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The method depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing, Business Support) | No jurisdiction is chosen (guarantee 1) | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`: guarantee 1 and precondition 2.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 4.
- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, statements 1 and 2: guarantee 4; the requirements for agent behaviour, autonomy and checks are for the standards path, and none is approved.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: carried by the method's input from the knowledge-engineering method; what a session yields is evidence (entry, Exceptions).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team` and `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (which reaches "AI agent logs"): carried through the safeguards, guarantee 1.
- Context-map design rules ("never routine approval gates"): guarantee 4.

## Related capabilities

Edges to other capabilities of `pt:journey/practitioner-research-round` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/agent-conducted-practitioner-interviews` | requires | `tech:capability/practitioner-research-safeguards` | Precondition 2 holds only because Practitioner research safeguards has set the safeguards and passes them to Domain agent methods (its contract, Outputs). In this journey the safeguards are applied at stage 2, before the choice at stage 3 |
| `tech:capability/agent-conducted-practitioner-interviews` | parallel_with | `tech:capability/practitioner-observation-method` | Both at stage 3, "Choice of research method", with no order given |
| `tech:capability/agent-conducted-practitioner-interviews` | precedes | `pt:capability/practitioner-interviews-and-observation` | The method is chosen at stage 3 before sessions at stage 5. Not `requires`: the team adopts methods "by demonstrated value; not a condition" (`pt:catalog/contract/practitioner-interviews-and-observation`, Inputs) |

## Links

- Capability entry: [`../capabilities/agent-conducted-practitioner-interviews.md`](../capabilities/agent-conducted-practitioner-interviews.md)
- Specification: [`../specifications/agent-conducted-practitioner-interviews.feature`](../specifications/agent-conducted-practitioner-interviews.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md); [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Who owns AI governance for product AI agents?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (existing; does not yet name this method). Inbound: [`practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md`](practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (Knowledge Engineering's; found 10 December 2026).

## Open questions

1. Whether an agent may conduct a session with no person present (entry, open question 1).
2. Decided: a new version is piloted before it is offered (decisions-steward-survey, Knowledge Engineering 8). Open: what counts as a new version against a revised one, and the journey's stage 2 names no pilot (entry, open question 2).
3. Decided: written or electronic consent before any session, and a separate yes for an AI agent taking part (P-60). Open: at what point in an agent-run session the agent asks for that yes (entry, open question 3).
4. Which jurisdictions' law applies; no source in the RAG (entry, open question 4).
5. Decided: the safeguards are applied at stage 2, before the choice of method at stage 3 (`pt:journey/practitioner-research-round`, accepted).
6. No context-map row carries a Product Team's request into Domain agent methods; the fourth input is open (entry, open question 5).
7. Guarantees 1, 2 and 4 rest on the accepted policies and specification; the safeguards themselves are marked *Proposed* in guide 4.
