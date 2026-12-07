---
id: mgmt:catalog/contract/backup-and-recovery-requirements-approval
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/backup-and-recovery-requirements-approval
graph_nodes: [mgmt:capability/backup-and-recovery-requirements-approval]
sources:
  - mgmt:catalog/capability/backup-and-recovery-requirements-approval
  - mgmt:catalog/specification/backup-and-recovery-requirements-approval
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/contract/standards-publication-and-versioning
  - mgmt:catalog/contract/corporate-continuity-planning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
---

# Backup and recovery requirements approval: capability contract

Promises the Technical Team, Technical standards approval and every Product Team that proposed product backup and recovery requirements are assessed, with the check against security policies and obligations, and passed to Technical standards approval, where the Management Team decides them by consensus with the CTO's agreement (decisions-steward-survey.md, Shared Operations 1 and 2); that an AI-drafted assessment approves nothing; and that approving them leaves the corporate continuity plan to Enterprise risk.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed backup and recovery requirements | The requirements for backing up a product and recovering it, new or revised, as the Technical Team proposes them. Open: what they hold (entry, open question 8) | Technical standards (Technical Team; Standards proposer), on the row "AI agent and backup-and-recovery requirements proposed for approval" | no | always |
| The reliability practices the requirements build on | The practices the proposal rests on | Reliability & observability practices (Technical Team; graph `relates_to`). Open: no context-map row carries them to Standards | no | Open |
| Technical judgement | The Chief technology officer's view of the proposal | Chief technology officer (`mgmt:role/chief-technology-officer`) | no | Open: whether it is a condition of approval (entry, open question 4) |
| The approved backup and recovery requirements in force | The requirements and version already published | Standards (Standards publication and versioning) | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted assessment | AI's assessment of the proposal for completeness and cost, awaiting the Standards steward | Standards steward (`mgmt:role/standards-steward`) | no |
| The approved backup and recovery requirements | The requirements as approved in Standards | Standards publication and versioning (same subdomain), which publishes them to the teams | no |
| The return of a proposal | That the proposal is not approved, with reasons | Technical standards (Technical Team). Open: no context-map row carries it (entry, open question 5) | no |
| The approved requirements, for a check | The approved requirements that apply, for checking the corporate continuity plan or a product's backups against them | Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`); Product Teams. Open: no row to Enterprise risk, and the Product Team rows end in Product engineering (entry, open questions 6 and 7) | no |

## Preconditions

1. Product backup and recovery requirements have been proposed through Technical standards (`tech:capability/backup-and-recovery-requirements-proposal`; context-map row "AI agent and backup-and-recovery requirements proposed for approval"; scenario "Proposed backup and recovery requirements are approved and pass to publication", Given).
2. For approval or return: the Standards steward has decided on the drafted assessment (scenario "An assessment drafted by AI approves nothing"; graph mode reason).
3. For a revision: the requirements being revised are approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, precondition 2).

## Guarantees

1. Approved backup and recovery requirements pass to Standards publication and versioning, to bind every Product Team (scenario "Proposed backup and recovery requirements are approved and pass to publication"; decision on business continuity).
2. A proposal that is not approved is returned to the Technical Team with reasons, and nothing of it passes to publication (scenario "A proposal that is not approved is returned with reasons"; journey outcome).
3. An AI-drafted assessment approves and returns nothing, and no Product Team is bound by requirements the Standards steward has not approved (scenario "An assessment drafted by AI approves nothing"; domain map, Standards row).
4. Approving product requirements does not set or change the corporate continuity plan, which is kept in Enterprise risk (scenario "Approving product requirements leaves the corporate continuity plan to Enterprise risk"; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, points 1 and 2).
5. Meeting the approved requirements stays each Product Team's own work; this capability runs no backup or recovery (entry, Exceptions; decision on business continuity).
6. Approved requirements do not restate or change a published security policy or obligation (entry, Rules it depends on).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is asked and no backup and recovery requirements have been proposed through Technical standards | `mgmt.not-ready.backup-recovery-requirements-not-proposed` (new) | Nothing is decided | Put the requirements forward through Technical standards |
| Approval or return is sought before the Standards steward has decided | `mgmt.not-ready.requirements-decision-not-made` (new) | The requirements are neither approved nor returned (guarantee 3) | Put the drafted assessment to the Standards steward |
| The Standards steward does not approve the proposal | `mgmt.declined.backup-recovery-requirements-returned` (new) | Nothing passes to publication (guarantee 2) | The Technical Team considers the reasons; whether it may put the proposal forward again is open |
| A returned proposal is put forward again | `tech.undecided.standard-proposal-resubmission-after-decline` (existing, Technical Team) | Open | Stop and raise the open question (entry, open question 9) |
| Proposed requirements are treated as binding, or sent for publication, before approval | `mgmt.not-ready.standard-not-approved` (existing) | Nothing binds a team (guarantee 3) | Take the proposal through Standards for approval |
| Approval is asked to set or change the corporate continuity plan | `mgmt.not-permitted.continuity-plan-not-set-in-standards` (new) | The plan is unchanged (guarantee 4) | Take it to Enterprise risk (corporate continuity planning) |
| Standards is asked to run, restore or rehearse a product's backups | `mgmt.not-permitted.product-backup-run-outside-the-team` (new) | Nothing is done to the product (guarantee 5) | Take it to the Product Team that owns the product |
| A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Check which requirements are meant |
| A check is asked against approved backup and recovery requirements and none is approved | `mgmt.not-found.no-approved-backup-recovery-requirements` (new) | Nothing is reported as met or not met | Raise the gap; none is approved yet |
| Approved requirements are to reach Enterprise risk for the continuity plan, and no context-map row carries them | `mgmt.undecided.continuity-input-link-not-agreed` (existing) | They are not passed on an assumed link | Stop and raise the open question (entry, open question 7) |
| Approved requirements are to reach a Product Team's SRE or DevOps, and the rows end in Product engineering | `mgmt.undecided.requirements-route-to-product-reliability` (new) | They are not passed on an assumed link | Stop and raise the open question (entry, open question 6) |
| It is needed whether the decision is taken here or in Technical standards approval | `mgmt.undecided.requirements-approval-boundary-with-technical-standards` (new) | Open | Stop and raise the open question (entry, open question 1) |
| It is needed who is consulted on a proposal, or whether Product Teams comment before approval | `mgmt.undecided.standards-proposal-review-route` (new) | Open | Stop and raise the open question (entry, open question 2) |
| It is needed whether a check against security policies and obligations is a step of approval | `mgmt.undecided.security-and-obligations-check-in-approval` (new) | Open | Stop and raise the open question (entry, open question 3) |
| It is needed whether approval is a consensus or a CEO/CTO decision, or whether the CTO must agree | `mgmt.undecided.standards-approval-authority` (new) | Open | Stop and raise the open question (entry, open question 4) |
| The decision is to go back to the Technical Team and no context-map row carries it | `mgmt.undecided.requirements-decision-route-to-technical-team` (new) | Open | Stop and raise the open question (entry, open question 5) |
| It is needed whether a change is a new version, or how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is decided on an assumed rule | Stop and raise the open question |

## Rules enforced

- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`: point 2 shows in guarantees 1 and 5; point 1 in guarantee 4 and `mgmt.not-permitted.continuity-plan-not-set-in-standards`.
- `bss:catalog/policy/security-policies-published-once-for-every-team` and `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantee 6.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry yet): guarantee 3 and precondition 2.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Backup and recovery requirements approval | requires | Backup and recovery requirements proposal (`tech:capability/backup-and-recovery-requirements-proposal`) | Precondition 1: there is nothing to decide without the proposal |
| Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | Backup and recovery requirements approval | `mgmt:journey/technical-standard-approval` stage 1 before stage 2 |
| Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | requires | Backup and recovery requirements approval | Its precondition 1 names the approving capabilities; guarantee 1 here |
| Backup and recovery requirements approval | precedes | Standards check definition (`tech:capability/standards-check-definition`) | `pt:journey/backup-and-recovery-assurance` stage 2 before stage 3; `mgmt:journey/technical-standard-approval` stage 2 before stage 6 |

## Links

- Capability entry: [`../capabilities/backup-and-recovery-requirements-approval.md`](../capabilities/backup-and-recovery-requirements-approval.md)
- Specification: [`../specifications/backup-and-recovery-requirements-approval.feature`](../specifications/backup-and-recovery-requirements-approval.feature)
- Rules: [`corporate-continuity-plan-sits-in-enterprise-risk`](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); [`obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns business continuity?"
- Cross-domain contracts it relies on: none written for the row "AI agent and backup-and-recovery requirements proposed for approval" (the Technical Team owns what it exposes). Approved requirements reach Product Teams through [`standards-to-product-engineering-approved-standards`](standards-to-product-engineering-approved-standards.md), after publication.

## Open questions

1. Whether the requirements are decided here or reviewed here and decided in Technical standards approval (entry, open question 1).
2. How a proposal is reviewed and who is consulted (entry, open question 2).
3. Whether the security and obligations check is a step of approval (entry, open question 3).
4. Who decides, and whether the CTO must agree (entry, open question 4).
5. No context-map row carries the decision back to the Technical Team (entry, open question 5).
6. Where approved requirements land in a Product Team (entry, open question 6).
7. No context-map row from Standards to Enterprise risk (entry, open question 7).
8. Whether a returned proposal may be put forward again (entry, open question 9).
