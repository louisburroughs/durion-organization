---
id: mgmt:catalog/contract/ai-agent-standards-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
| *Proposed.* The agent methods the requirements build on | The methods for domain agents the proposal rests on | Domain-agent methods (Technical Team; graph `relates_to`). Open: no context-map row carries them to Standards | no | Open |
| The published security policies and obligations | What the proposal is checked against before the decision | Security policy & risk (Business Support) and Compliance (Shared Operations 2); no context-map row yet carries the security policies to Standards | no | always |
| The approved AI agent requirements in force | The requirements and version already published | Standards (Standards publication and versioning) | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared review | The review of a proposal, prepared with AI help, with the check against security policies and obligations and the Product Teams' comments the proposal records | Technical standards approval (`mgmt:capability/technical-standards-approval`, same subdomain), for the Management Team's decision (Shared Operations 1) | no |
| *Proposed.* Whether something falls within the approved requirements | The approved requirements that apply, for a check | Whoever checks against them (entry, Used by). Open: whether this sits here (entry, open question 8) | no |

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
| Approval or return is sought before the Management Team has decided in Technical standards approval | `mgmt.not-ready.requirements-decision-not-made` (new) | The requirements are neither approved nor returned (guarantee 5) | Pass the prepared review to Technical standards approval |
| The review is to pass to the decision before the check against security policies and obligations | `mgmt.not-ready.standard-check-not-made` | The review does not pass (precondition 2) | Make the check, then pass the review |
| The Management Team does not approve the proposal (in Technical standards approval) | `mgmt.declined.ai-agent-requirements-returned` (new) | Nothing passes to publication (guarantee 2) | The Technical Team considers the reasons; it may redraft and put the proposal forward again as a new version, answering each reason (third open register, tech3-046) |
| A returned proposal is put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (Technical Team; added by the third open register, tech3-046) | Nothing passes to the decision; the returned proposal stays as returned | Redraft to answer each recorded reason and put it forward again through the same route |
| Proposed requirements are treated as binding, or sent for publication, before approval | `mgmt.not-ready.standard-not-approved` (existing) | Nothing binds a team (guarantee 3) | Take the proposal through Standards for approval |
| Standards is asked to oversee, restrict or halt a product's AI agent | `mgmt.not-permitted.agent-oversight-outside-the-team` (new) | Nothing is done to the agent (guarantee 4) | Take it to the Product Team that owns the agent |
| A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Check which requirements are meant |
| *Proposed.* A check is asked against approved AI agent requirements and none is approved | `mgmt.not-found.no-approved-ai-agent-requirements` (new) | Nothing is reported as within or outside requirements | Raise the gap; none is approved yet |
| *Proposed.* An approval is to be told back to the Technical Team and no context-map row carries it | `mgmt.undecided.requirements-decision-route-to-technical-team` (new) | Open | Stop and raise the open question (entry, open question 5) |
| *Proposed.* It is needed whether a change is a new version, or how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is decided on an assumed rule | Stop and raise the open question |

## Rules enforced

- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: points 1 and 2 show in guarantees 1 and 4 and in `mgmt.not-permitted.agent-oversight-outside-the-team`.
- `bss:catalog/policy/security-policies-published-once-for-every-team` and `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantee 6.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry yet): guarantee 3 and `mgmt.not-ready.standard-not-approved`.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| AI agent standards approval | requires | AI agent standards proposal (`tech:capability/ai-agent-standards-proposal`) | Precondition 1: there is nothing to decide without the proposal |
| Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | AI agent standards approval | `mgmt:journey/technical-standard-approval` stage 1 before stage 2; `tech:journey/ai-agent-requirements-proposal` stage 2 before stage 3 |
| AI agent standards approval | precedes | Technical standards approval (`mgmt:capability/technical-standards-approval`) | The review passes to the decision there (guarantee 1; Shared Operations 1) |

## Links

- Capability entry: [`../capabilities/ai-agent-standards-approval.md`](../capabilities/ai-agent-standards-approval.md)
- Specification: [`../specifications/ai-agent-standards-approval.feature`](../specifications/ai-agent-standards-approval.feature)
- Rules: [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); [`obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked?"
- Cross-domain contracts it relies on: none written for the row "AI agent and backup-and-recovery requirements proposed for approval" (the Technical Team owns what it exposes). Approved requirements reach Product Teams through [`standards-to-product-engineering-approved-standards`](standards-to-product-engineering-approved-standards.md), after publication.

## Open questions

1. Decided (Shared Operations 1): reviewed here, decided in Technical standards approval; the Technical Team's journeys and this capability's label still say "approval" (entry, open question 1).
2. Decided (Shared Operations 2): no consultation of Standards' own.
3. Decided (Shared Operations 2): the check is required, and made in this review.
4. Decided (Shared Operations 1): Management Team consensus with the CTO's agreement.
5. A returned proposal goes back on the two-way row Technical Team to Standards ("a proposal returned, with the reason"); whether an approval is told back on the same row is not recorded (entry, open question 5).
6. Decided (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions.
7. Whether checking something against the approved requirements sits here (entry, open question 8).
