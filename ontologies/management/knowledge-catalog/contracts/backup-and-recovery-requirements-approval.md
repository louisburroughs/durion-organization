---
id: mgmt:catalog/contract/backup-and-recovery-requirements-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
---

# Backup and recovery requirements approval: capability contract

Promises the Technical Team, Technical standards approval and every Product Team that proposed product backup and recovery requirements are assessed, with the check against security policies and obligations, and passed to Technical standards approval, where the Management Team decides them by consensus with the CTO's agreement (decisions-steward-survey.md, Shared Operations 1 and 2); that an AI-drafted assessment approves nothing; and that approving them leaves the corporate continuity plan to Enterprise risk.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proposed backup and recovery requirements | The requirements for backing up a product and recovering it, new or revised, as the Technical Team proposes them. Open: what they hold (entry, open question 8) | Technical standards (Technical Team; Standards proposer), on the row "AI agent and backup-and-recovery requirements proposed for approval" | no | always |
| *Proposed.* The reliability practices the requirements build on | The practices the proposal rests on | Reliability & observability practices (Technical Team; graph `relates_to`). Open: no context-map row carries them to Standards | no | Open |
| The published security policies and obligations | What the proposal is checked against before the decision | Security policy & risk (Business Support) and Compliance (Shared Operations 2); no context-map row yet carries the security policies to Standards | no | always |
| The approved backup and recovery requirements in force | The requirements and version already published | Standards (Standards publication and versioning) | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted assessment | AI's assessment of the proposal for completeness and cost, with the check against security policies and obligations and the Product Teams' comments the proposal records | Technical standards approval (`mgmt:capability/technical-standards-approval`, same subdomain), for the Management Team's decision (Shared Operations 1) | no |
| The approved requirements, for a check | The approved requirements that apply, for checking the corporate continuity plan or a product's backups against them | Enterprise risk (`mgmt:capability/corporate-continuity-planning`; Continuity and emergency coordinator, `mgmt:role/continuity-and-emergency-coordinator`), on a new row Standards to Enterprise risk, "Approved backup and recovery requirements, for the corporate continuity plan" (fourth open register, mgmt4-056, row 1, option A); *Proposed:* Product Teams. Open: the Product Team rows end in Product engineering (entry, open question 6) | no |

## Preconditions

1. Product backup and recovery requirements have been proposed through Technical standards (`tech:capability/backup-and-recovery-requirements-proposal`; context-map row "AI agent and backup-and-recovery requirements proposed for approval"; scenario "Proposed backup and recovery requirements are approved and pass to publication", Given).
2. For the assessment to pass to the decision: the check against Business Support's security policies and Compliance's obligations has been made (Shared Operations 2; scenario "Proposed backup and recovery requirements are assessed and passed to the decision").
3. For a revision: the requirements being revised are approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, precondition 2).

## Guarantees

1. The assessment passes to Technical standards approval; requirements the Management Team approves there by consensus with the CTO's agreement pass to Standards publication and versioning, to bind every Product Team (scenarios "Proposed backup and recovery requirements are assessed and passed to the decision" and "Approved backup and recovery requirements pass to publication"; decision on business continuity; Shared Operations 1).
2. Nothing is approved or returned in this assessment; a return, with reasons, is made in Technical standards approval (Shared Operations 1).
3. An AI-drafted assessment approves and returns nothing, and no Product Team is bound by requirements the Management Team has not approved (scenario "An assessment drafted by AI approves nothing"; domain map, Standards row).
4. Approving product requirements does not set or change the corporate continuity plan, which is kept in Enterprise risk (scenario "Approving product requirements leaves the corporate continuity plan to Enterprise risk"; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, points 1 and 2).
5. Meeting the approved requirements stays each Product Team's own work; this capability runs no backup or recovery (entry, Exceptions; decision on business continuity).
6. Approved requirements do not restate or change a published security policy or obligation (entry, Rules it depends on).
7. The assessment records the check against security policies and obligations and the Product Teams' comments the proposal carries; Standards runs no consultation of its own (Shared Operations 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A decision is asked and no backup and recovery requirements have been proposed through Technical standards | `mgmt.not-ready.backup-recovery-requirements-not-proposed` (new) | Nothing is decided | Put the requirements forward through Technical standards |
| Approval or return is sought before the Management Team has decided in Technical standards approval | `mgmt.not-ready.requirements-decision-not-made` (new) | The requirements are neither approved nor returned (guarantee 3) | Pass the drafted assessment to Technical standards approval |
| The assessment is to pass to the decision before the check against security policies and obligations | `mgmt.not-ready.standard-check-not-made` | The assessment does not pass (precondition 2) | Make the check, then pass the assessment |
| The Management Team does not approve the proposal (in Technical standards approval) | `mgmt.declined.backup-recovery-requirements-returned` (new) | Nothing passes to publication (guarantee 2) | The Technical Team considers the reasons; it may redraft and put the proposal forward again as a new version, answering each reason (third open register, tech3-046) |
| A returned proposal is put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (Technical Team; added by the third open register, tech3-046) | Nothing passes to the decision; the returned proposal stays as returned | Redraft to answer each recorded reason and put it forward again through the same route |
| Proposed requirements are treated as binding, or sent for publication, before approval | `mgmt.not-ready.standard-not-approved` (existing) | Nothing binds a team (guarantee 3) | Take the proposal through Standards for approval |
| Approval is asked to set or change the corporate continuity plan | `mgmt.not-permitted.continuity-plan-not-set-in-standards` (new) | The plan is unchanged (guarantee 4) | Take it to Enterprise risk (corporate continuity planning) |
| Standards is asked to run, restore or rehearse a product's backups | `mgmt.not-permitted.product-backup-run-outside-the-team` (new) | Nothing is done to the product (guarantee 5) | Take it to the Product Team that owns the product |
| A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Check which requirements are meant |
| A check is asked against approved backup and recovery requirements and none is approved | `mgmt.not-found.no-approved-backup-recovery-requirements` (new) | Nothing is reported as met or not met | Raise the gap; none is approved yet |
| *Proposed.* Approved requirements are to reach a Product Team's SRE or DevOps, and the rows end in Product engineering | `mgmt.undecided.requirements-route-to-product-reliability` (new) | They are not passed on an assumed link | Stop and raise the open question (entry, open question 6) |
| *Proposed.* An approval is to be told back to the Technical Team and no context-map row carries it | `mgmt.undecided.requirements-decision-route-to-technical-team` (new) | Open | Stop and raise the open question (entry, open question 5) |
| *Proposed.* It is needed whether a change is a new version, or how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is decided on an assumed rule | Stop and raise the open question |

## Rules enforced

- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`: point 2 shows in guarantees 1 and 5; point 1 in guarantee 4 and `mgmt.not-permitted.continuity-plan-not-set-in-standards`.
- `bss:catalog/policy/security-policies-published-once-for-every-team` and `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantee 6.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry yet): guarantee 3 and `mgmt.not-ready.standard-not-approved`.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Backup and recovery requirements approval | requires | Backup and recovery requirements proposal (`tech:capability/backup-and-recovery-requirements-proposal`) | Precondition 1: there is nothing to decide without the proposal |
| Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | Backup and recovery requirements approval | `mgmt:journey/technical-standard-approval` stage 1 before stage 2 |
| Backup and recovery requirements approval | precedes | Technical standards approval (`mgmt:capability/technical-standards-approval`) | The assessment passes to the decision there (guarantee 1; Shared Operations 1). |
| Backup and recovery requirements approval | precedes | Standards check definition (`tech:capability/standards-check-definition`) | `pt:journey/backup-and-recovery-assurance` stage 2 before stage 3; `mgmt:journey/technical-standard-approval` stage 2 before stage 6 |
| Backup and recovery requirements approval | precedes | Backup and recovery practice (`tech:capability/backup-and-recovery-practice`) | `pt:journey/backup-and-recovery-assurance` stage 2 before stage 3 |

## Links

- Capability entry: [`../capabilities/backup-and-recovery-requirements-approval.md`](../capabilities/backup-and-recovery-requirements-approval.md)
- Specification: [`../specifications/backup-and-recovery-requirements-approval.feature`](../specifications/backup-and-recovery-requirements-approval.feature)
- Rules: [`corporate-continuity-plan-sits-in-enterprise-risk`](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); [`obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns business continuity?"
- Cross-domain contracts it relies on: none written for the row "AI agent and backup-and-recovery requirements proposed for approval" (the Technical Team owns what it exposes). Approved requirements reach Product Teams through [`standards-to-product-engineering-approved-standards`](standards-to-product-engineering-approved-standards.md), after publication.

## Open questions

1. Decided (Shared Operations 1): reviewed here, decided in Technical standards approval; `pt:journey/backup-and-recovery-assurance` and this capability's label still say "approval" (entry, open question 1).
2. Decided (Shared Operations 2): no consultation of Standards' own.
3. Decided (Shared Operations 2): the check is required, and made in this assessment.
4. Decided (Shared Operations 1): Management Team consensus with the CTO's agreement.
5. A returned proposal goes back on the two-way row Technical Team to Standards ("a proposal returned, with the reason"); whether an approval is told back on it is not recorded (entry, open question 5).
6. Where approved requirements land in a Product Team (entry, open question 6).
7. Decided (fourth open register, mgmt4-056, row 1, option A): a separate row Standards to Enterprise risk carries the approved backup and recovery requirements for the corporate continuity plan, from this capability to `mgmt:capability/corporate-continuity-planning`; the existing row for the risk of an accepted exception or an open shortfall is not widened. `mgmt.undecided.continuity-input-link-not-agreed` is no longer raised here. No cross-domain contract is written for the new row yet.
8. Decided (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions.
