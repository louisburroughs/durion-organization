---
id: mgmt:catalog/contract/ai-agent-standards-approval
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/ai-agent-standards-approval
graph_nodes: [mgmt:capability/ai-agent-standards-approval]
sources:
  - mgmt:catalog/capability/ai-agent-standards-approval
  - mgmt:catalog/specification/ai-agent-standards-approval
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - mgmt:catalog/contract/standards-publication-and-versioning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
---

# AI agent standards approval: capability contract

Promises the Technical Team, Technical standards approval and every Product Team that proposed AI agent requirements are reviewed, with the check against security policies and obligations, and passed to Technical standards approval, where the Management Team decides them by consensus with the CTO's agreement (decisions-steward-survey.md, Shared Operations 1 and 2); that nothing unapproved binds a team; and that approval never takes a team's agent out of its own hands.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed AI agent requirements | The requirements for agent behaviour, autonomy and checks, new or revised, as the Technical Team proposes them. Open: what they hold (entry, open question 7) | Technical standards (Technical Team; Standards proposer), on the row "AI agent and backup-and-recovery requirements proposed for approval" | no | always |
| The agent methods the requirements build on | The methods for domain agents the proposal rests on | Domain-agent methods (Technical Team; graph `relates_to`). Open: no context-map row carries them to Standards | no | Open |
| The published security policies and obligations | What the proposal is checked against before the decision | Security policy & risk (Business Support) and Compliance (Shared Operations 2); no context-map row yet carries the security policies to Standards | no | always |
| The approved AI agent requirements in force | The requirements and version already published | Standards (Standards publication and versioning) | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared review | The review of a proposal, prepared with AI help, with the check against security policies and obligations and the Product Teams' comments the proposal records | Technical standards approval (`mgmt:capability/technical-standards-approval`, same subdomain), for the Management Team's decision (Shared Operations 1) | no |
| Whether something falls within the approved requirements | The approved requirements that apply, for a check | Whoever checks against them (entry, Used by). Open: whether this sits here (entry, open question 8) | no |

## Preconditions

1. AI agent requirements have been proposed through Technical standards (`tech:capability/ai-agent-standards-proposal`; context-map row "AI agent and backup-and-recovery requirements proposed for approval"; scenario "Proposed AI agent requirements are approved and pass to publication", Given).
2. For the review to pass to the decision: the check against Business Support's security policies and Compliance's obligations has been made (Shared Operations 2; scenario "The review includes the check against security policies and obligations").
3. For a revision: the requirements being revised are approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, precondition 2).

## Guarantees

1. The review passes to Technical standards approval; requirements the Management Team approves there by consensus with the CTO's agreement pass to Standards publication and versioning, to bind every Product Team's agent (scenarios "Proposed AI agent requirements are reviewed and passed to the decision" and "Approved AI agent requirements pass to publication"; Shared Operations 1).
2. Nothing is approved or returned in this review; a return, with reasons, is made in Technical standards approval (scenario "Proposed AI agent requirements are reviewed and passed to the decision"; Shared Operations 1).
3. Proposed requirements bind no team before approval (scenario "Proposed requirements bind no team before approval"; domain map, Standards row).
4. Approval sets the requirements only: the Product Team still owns and oversees its own agent, and Standards does not oversee any agent (scenario "Approval sets the requirements and leaves each team's agent with the team"; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, point 1).
5. AI only prepares the review; the decision is the Management Team's (scenario "AI supports the review and the decision is the Management Team's"; graph mode reason; Shared Operations 1).
6. Approved requirements do not restate or change a published security policy or obligation (entry, Rules it depends on: the two "published once" policies).
7. The review records the check against security policies and obligations and the Product Teams' comments the proposal carries; Standards runs no consultation of its own (scenario "The review includes the check against security policies and obligations"; Shared Operations 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is asked and no AI agent requirements have been proposed through Technical standards | `mgmt.not-ready.ai-agent-requirements-not-proposed` (new) | Nothing is decided | Put the requirements forward through Technical standards |
| Approval or return is sought before the Standards steward has decided | `mgmt.not-ready.requirements-decision-not-made` (new) | The requirements are neither approved nor returned (guarantee 5) | Put the prepared review to the Standards steward |
| The Standards steward does not approve the proposal | `mgmt.declined.ai-agent-requirements-returned` (new) | Nothing passes to publication (guarantee 2) | The Technical Team considers the reasons; whether it may put the proposal forward again is open |
| A returned proposal is put forward again | `tech.undecided.standard-proposal-resubmission-after-decline` (existing, Technical Team) | Open | Stop and raise the open question (entry, open question 6) |
| Proposed requirements are treated as binding, or sent for publication, before approval | `mgmt.not-ready.standard-not-approved` (existing) | Nothing binds a team (guarantee 3) | Take the proposal through Standards for approval |
| Standards is asked to oversee, restrict or halt a product's AI agent | `mgmt.not-permitted.agent-oversight-outside-the-team` (new) | Nothing is done to the agent (guarantee 4) | Take it to the Product Team that owns the agent |
| A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Check which requirements are meant |
| A check is asked against approved AI agent requirements and none is approved | `mgmt.not-found.no-approved-ai-agent-requirements` (new) | Nothing is reported as within or outside requirements | Raise the gap; none is approved yet |
| It is needed whether the decision is taken here or in Technical standards approval | `mgmt.undecided.requirements-approval-boundary-with-technical-standards` (new) | Open | Stop and raise the open question (entry, open question 1) |
| It is needed who is consulted on a proposal, or whether Product Teams comment before approval | `mgmt.undecided.standards-proposal-review-route` (new) | Open | Stop and raise the open question (entry, open question 2) |
| It is needed whether a check against security policies and obligations is a step of approval | `mgmt.undecided.security-and-obligations-check-in-approval` (new) | Open | Stop and raise the open question (entry, open question 3) |
| It is needed whether approval is a consensus or a CEO/CTO decision, or whether the CTO must agree | `mgmt.undecided.standards-approval-authority` (new) | Open | Stop and raise the open question (entry, open question 4) |
| The decision is to go back to the Technical Team and no context-map row carries it | `mgmt.undecided.requirements-decision-route-to-technical-team` (new) | Open | Stop and raise the open question (entry, open question 5) |
| It is needed whether a change is a new version, or how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is decided on an assumed rule | Stop and raise the open question |

## Rules enforced

- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: points 1 and 2 show in guarantees 1 and 4 and in `mgmt.not-permitted.agent-oversight-outside-the-team`.
- `bss:catalog/policy/security-policies-published-once-for-every-team` and `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantee 6.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry yet): guarantee 3 and precondition 2.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| AI agent standards approval | requires | AI agent standards proposal (`tech:capability/ai-agent-standards-proposal`) | Precondition 1: there is nothing to decide without the proposal |
| Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | AI agent standards approval | `mgmt:journey/technical-standard-approval` stage 1 before stage 2; `tech:journey/ai-agent-requirements-proposal` stage 2 before stage 3 |
| Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | requires | AI agent standards approval | Its precondition 1 names the approving capabilities; guarantee 1 here |

## Links

- Capability entry: [`../capabilities/ai-agent-standards-approval.md`](../capabilities/ai-agent-standards-approval.md)
- Specification: [`../specifications/ai-agent-standards-approval.feature`](../specifications/ai-agent-standards-approval.feature)
- Rules: [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); [`obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked?"
- Cross-domain contracts it relies on: none written for the row "AI agent and backup-and-recovery requirements proposed for approval" (the Technical Team owns what it exposes). Approved requirements reach Product Teams through [`standards-to-product-engineering-approved-standards`](standards-to-product-engineering-approved-standards.md), after publication.

## Open questions

1. Whether AI agent requirements are decided here or reviewed here and decided in Technical standards approval (entry, open question 1).
2. How a proposal is reviewed and who is consulted (entry, open question 2).
3. Whether the security and obligations check is a step of approval (entry, open question 3).
4. Who decides, and whether the CTO must agree (entry, open question 4).
5. No context-map row carries the decision back to the Technical Team (entry, open question 5).
6. Whether a returned proposal may be put forward again (entry, open question 6).
7. Whether checking something against the approved requirements sits here (entry, open question 8).
