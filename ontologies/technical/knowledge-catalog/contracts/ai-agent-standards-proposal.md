---
id: tech:catalog/contract/ai-agent-standards-proposal
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ai-agent-standards-proposal
graph_nodes: [tech:capability/ai-agent-standards-proposal]
sources:
  - tech:catalog/capability/ai-agent-standards-proposal
  - tech:catalog/specification/ai-agent-standards-proposal
  - tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046)
---

# AI agent standards proposal: capability contract

Promises the Management Team's Standards subdomain that every set of proposed AI agent requirements it receives from the Technical Team has been approved by the Standards proposer, and promises every Product Team that a proposal binds nobody and takes over no team's oversight of its own agent. Written for `mgmt:journey/technical-standard-approval`, stage 1; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* Agent methods | The methods the requirements build on | Domain agent methods (graph edge). Open: whether it reaches this capability or only the drafting (entry, open question 2) | no | Open |
| The finished draft from Agent requirements drafting | Drafted requirements for agent behaviour, autonomy and checks, with the framework and tooling knowledge they rest on | Automation & agent tooling (`tech:capability/agent-requirements-drafting`; steward survey, Architecture & Standards 4 and AI & Agent Engineering 5), on the context-map row "finished AI agent requirements draft, for submission" | no | always |
| Security and privacy policies built into the draft | The policies the requirements must meet | Technical standards (`tech:capability/security-policy-incorporation`) | no | when a policy applies |
| *Proposed.* The approved AI standards in force | The requirements and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision |
| The Standards proposer's decision | Approval of the draft as the Technical Team's proposal, or a decline | Standards proposer (`tech:role/standards-proposer`) | no | always, before anything is submitted |
| Standards' decision on the proposal | Approved, or returned with reasons | Standards (`mgmt:role/standards-steward`) | no | after submission |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Handed-over AI agent requirements | The finished draft, *Proposed:* readied with AI help, awaiting the Standards proposer | Standards proposer | no |
| Proposed AI agent requirements | The Technical Team's proposal, as the Standards proposer approved it | Standards (`tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements`) | no |
| The proposal with Standards' decision | A submitted proposal and the decision returned on it | Technical standards (Standards proposer; Agent tooling engineer) | no |

## Preconditions

1. For drafted requirements to be approved, declined or read: they exist, awaiting the Standards proposer (scenarios "Requirements the Standards proposer has not approved are not submitted", "Declined requirements are not submitted").
2. For a submission: the Standards proposer has approved the draft (scenario "Approved AI agent requirements are submitted to Standards"; graph mode reason).
3. *Proposed.* For a revision: the AI standards concerned are approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
4. For anything to be proposed: Agent requirements drafting has handed over a finished draft; nothing is drafted here (scenario "AI agent requirements are not drafted here"; steward survey, Architecture & Standards 4 and AI & Agent Engineering 5).
5. For a submitted proposal to be read: it has been submitted (guarantee 1).
6. For a resubmission of requirements Standards returned: the new version answers each of Standards' recorded reasons (third open register, tech3-046).

## Guarantees

1. Requirements the Standards proposer has approved are submitted to Standards as proposed AI agent requirements, and the Standards steward has them for a decision ("Approved AI agent requirements are submitted to Standards").
2. Nothing is submitted before the Standards proposer approves it ("Requirements the Standards proposer has not approved are not submitted").
3. *Proposed.* Declined requirements are not submitted, and the approved AI standards in force are unchanged ("Declined requirements are not submitted").
4. Proposed requirements bind no team and stay advice until Standards approves them ("Proposed requirements bind no team and oversee no agent"; Technical domain map, Decisions from review "Who approves technical standards?").
5. This capability oversees, approves, halts or changes no product's agent; each Product Team owns and oversees its own ("Proposed requirements bind no team and oversee no agent"; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, points 1 and 2).
6. AI agent requirements reach Standards only through this capability in Technical standards, from a draft finished in Agent requirements drafting, and are decided in Standards' one approval capability ("AI agent requirements reach Standards only through Technical standards"; steward survey, Architecture & Standards 4).
7. Requirements Standards returned may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions; a new version that does not answer each reason is not submitted, and the returned proposal stays as returned (third open register, tech3-046). No scenario states it.

Not promised, because nothing recorded supports it: what the requirements hold (entry, open question 3); that returned requirements are in fact redrafted (open question 6). The hearing of the teams the requirements would bind is not promised here: it sits in `tech:capability/standards-proposal-drafting` (its precondition 6 and guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034; open question 4).

## Error behaviour

New codes are reported in the run notes; the others exist in `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Drafted requirements are approved, declined or read and none exist | `tech.not-found.standard-proposal-draft-not-found` | Nothing changes | Has the draft prepared first |
| Requirements are to be submitted and the Standards proposer has not approved them | `tech.not-ready.standard-proposal-not-approved` | Nothing is submitted (guarantee 2) | Puts the draft to the Standards proposer |
| *Proposed.* The Standards proposer declines the draft | `tech.declined.standard-proposal-draft-not-accepted` | Nothing is submitted; the AI standards in force are unchanged (guarantee 3) | Redrafts, or leaves it |
| *Proposed.* A revision names AI standards that are not approved and published | `mgmt.not-found.standard-not-published` | Nothing is submitted | Checks which standard is meant |
| Proposed requirements are treated as binding or published before Standards approves them | `tech.declined.standard-proposal-binds-no-team` | Nothing binds (guarantee 4) | Waits for Standards' decision |
| The proposal is asked to oversee, approve, halt or change a product's agent | `tech.declined.agent-oversight-stays-with-product-team` | Nothing changes in any product (guarantee 5) | Takes it to the Product Team that owns the agent |
| *Proposed.* A submitted proposal is asked for and none exists | `tech.not-found.standard-proposal-not-found` | Nothing is returned | Checks which proposal is meant |
| Requirements are to be proposed and no finished draft has come from Agent requirements drafting | `tech.not-found.standard-proposal-draft-not-found` | Nothing is drafted here and nothing is submitted (precondition 4) | Has the draft finished in Agent requirements drafting |
| *Proposed.* It is needed what the requirements must hold | `tech.undecided.standard-proposal-content-not-defined` | Nothing is submitted on an assumed content | Stops and raises the open question (entry, open question 3) |
| Returned requirements are put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (new; third open register, tech3-046; replaces the retired `tech.undecided.standard-proposal-resubmission-after-decline`) | Nothing is submitted; the returned proposal stays as returned (precondition 6; guarantee 7) | Redrafts to answer each reason, then puts the new version forward again |

## Rules enforced

- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent` (points 1 and 2): guarantee 5, `tech.declined.agent-oversight-stays-with-product-team`.
- `bss:catalog/policy/security-policies-published-once-for-every-team`: the input "Security and privacy policies built into the draft"; taken as given.
- "Only approved standards are binding" (Technical domain map; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `mgmt:journey/technical-standard-approval`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| AI agent standards approval (`mgmt:capability/ai-agent-standards-approval`) | requires | AI agent standards proposal | Standards decides only on requirements the Technical Team proposed (domain maps, Decisions from review, AI governance; row "AI agent and backup-and-recovery requirements proposed for approval") |
| *Proposed.* Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | AI agent standards proposal | The policies are built into the draft before the Standards proposer approves it (input "Security and privacy policies built into the draft"). Not `requires`: only when a policy applies |
| AI agent standards proposal | requires | Agent requirements drafting (`tech:capability/agent-requirements-drafting`) | Nothing is proposed without the finished draft (precondition 4; steward survey, Architecture & Standards 4 and AI & Agent Engineering 5). Outside `mgmt:journey/technical-standard-approval`; in `tech:journey/agent-requirements-proposal` and `tech:journey/ai-agent-requirements-proposal` |

## Links

- Capability entry: [`../capabilities/ai-agent-standards-proposal.md`](../capabilities/ai-agent-standards-proposal.md)
- Specification: [`../specifications/ai-agent-standards-proposal.feature`](../specifications/ai-agent-standards-proposal.feature)
- Rules: [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Technical and Management domain maps, Decisions from review, AI governance for product AI agents; "Who approves technical standards?"
- Cross-domain contracts it relies on: [`technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements`](technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md)

## Open questions

1. Hand-off with Agent requirements drafting: decided (Architecture & Standards 4; AI & Agent Engineering 5); precondition 4. It crosses on the context-map row "finished AI agent requirements draft, for submission".
2. Whether Domain agent methods feeds this capability directly (entry, open question 2).
3. What the requirements hold (entry, open question 3).
4. Consultation before submission: settled (Q-004, second confirmation cycle, 10 December 2026). The hearing of binding teams sits in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034); `tech.undecided.standards-consultation-before-submission` is removed from this contract with no replacement (entry, open question 4).
5. Which Management node is Standards' one approval capability (entry, open question 5).
6. After a return: settled (third open register, tech3-046; guarantee 7; entry, open question 6).
7. Guarantee 3 rests on a `@proposed` scenario.
