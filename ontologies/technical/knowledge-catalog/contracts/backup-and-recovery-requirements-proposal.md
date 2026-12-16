---
id: tech:catalog/contract/backup-and-recovery-requirements-proposal
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/backup-and-recovery-requirements-proposal
graph_nodes: [tech:capability/backup-and-recovery-requirements-proposal]
sources:
  - tech:catalog/capability/backup-and-recovery-requirements-proposal
  - tech:catalog/specification/backup-and-recovery-requirements-proposal
  - tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-030)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046)
---

# Backup and recovery requirements proposal: capability contract

Promises the Management Team's Standards subdomain that every set of proposed backup and recovery requirements it receives from the Technical Team has been approved by the Standards proposer, and promises every Product Team and Enterprise risk that a proposal binds nobody, runs no product's backups and sets nothing in the corporate continuity plan. Written for `mgmt:journey/technical-standard-approval`, stage 1; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A specialist draft | Backup and recovery requirements drafted by a specialist subdomain (steward survey, Architecture & Standards 4) | Reliability & observability practices (Delivery Practices & Tooling), drafted by `tech:operation/backup-and-recovery-practice/propose-backup-recovery-requirements` in `tech:capability/backup-and-recovery-practice`, the only drafting of them, *Proposed:* on a Technical-internal context-map row to Technical standards (tech-042, 9 December 2026; open register 2, tech2-030); Business Support's Records management & retention and Security policy & risk review the draft before it is read here and submitted | no | always |
| *Proposed.* The approved backup and recovery requirements in force | The requirements and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision |
| The Standards proposer's decision | Approval of the draft as the Technical Team's proposal, or a decline | Standards proposer (`tech:role/standards-proposer`) | no | always, before anything is submitted |
| Standards' decision on the proposal | Approved, or returned with reasons | Standards (`mgmt:role/standards-steward`) | no | after submission |

The drafting inputs (backup and recovery patterns from Reference architectures & patterns, the security and privacy policies built in by `tech:capability/security-policy-incorporation`, the requirements in force for a revision, and the corporate continuity plan, whose route stays open) are inputs of the drafting operation in `tech:capability/backup-and-recovery-practice`, not of this capability, which only submits (open register 2, tech2-030).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Drafted backup and recovery requirements, declined | A draft the Standards proposer does not own as a proposal, returned unsubmitted (guarantee 3) | Reliability & observability practices (the drafter) | no |
| Proposed backup and recovery requirements | The Technical Team's proposal, as the Standards proposer approved it | Standards (`tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements`) | no |
| The proposal with Standards' decision | A submitted proposal and the decision returned on it | Technical standards (Standards proposer; Reference architect) | no |

## Preconditions

1. For drafted requirements to be approved, declined or read: they exist, awaiting the Standards proposer (scenarios "Requirements the Standards proposer has not approved are not submitted", "Declined requirements are not submitted").
2. For a submission: the Standards proposer has approved the draft (scenario "Approved backup and recovery requirements are submitted to Standards"; graph mode reason).
3. *Proposed.* For a revision: the requirements concerned are approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
4. *Proposed:* For a draft drawn on the corporate continuity plan: Open (entry, open question 2). The draft comes from Reliability & observability practices, where it is drafted (the drafting operation of this capability is removed: open register 2, tech2-030), and is reviewed by Records management & retention and Security policy & risk before submission (tech-042).
5. For a submitted proposal to be read: it has been submitted (guarantee 1).
6. For a resubmission of requirements Standards returned: the new version answers each of Standards' recorded reasons (third open register, tech3-046).

## Guarantees

1. Requirements the Standards proposer has approved are submitted to Standards as proposed backup and recovery requirements, and the Standards steward has them for a decision ("Approved backup and recovery requirements are submitted to Standards").
2. Nothing is submitted before the Standards proposer approves it ("Requirements the Standards proposer has not approved are not submitted").
3. *Proposed.* Declined requirements are not submitted, and the approved requirements in force are unchanged ("Declined requirements are not submitted").
4. Proposed requirements bind no team and stay advice until Standards approves them ("Proposed requirements bind no team and run no product's backups"; Technical domain map, Decisions from review).
5. This capability runs, checks or rehearses no product's backups or recovery; each Product Team meets the approved requirements in its own product ("Proposed requirements bind no team and run no product's backups"; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, point 2).
6. Nothing in the corporate continuity plan is set or changed here ("The proposal does not set the corporate continuity plan"; same policy, points 1 and 2).
7. Backup and recovery requirements reach Standards only as submitted by Technical standards, and are decided in Standards' one approval capability ("Backup and recovery requirements reach Standards only through Technical standards"; steward survey, Architecture & Standards 4).
8. Requirements Standards returned may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions; a new version that does not answer each reason is not submitted, and the returned proposal stays as returned (third open register, tech3-046). No scenario states it.

Not promised, because nothing recorded supports it: what a testable form requires (entry, open question 1); what the requirements hold (open question 4). The hearing of the teams the requirements would bind is not promised here: it sits in `tech:capability/standards-proposal-drafting` (its precondition 6 and guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034; open question 5).

## Error behaviour

New codes are reported in the run notes; the others exist in `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Drafted requirements are approved, declined or read and none exist | `tech.not-found.standard-proposal-draft-not-found` | Nothing changes | Has the draft prepared first |
| Requirements are to be submitted and the Standards proposer has not approved them | `tech.not-ready.standard-proposal-not-approved` | Nothing is submitted (guarantee 2) | Puts the draft to the Standards proposer |
| *Proposed.* The Standards proposer declines the draft | `tech.declined.standard-proposal-draft-not-accepted` | Nothing is submitted (guarantee 3) | Redrafts, or leaves it |
| *Proposed.* A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` | Nothing is submitted | Checks which standard is meant |
| Proposed requirements are treated as binding or published before Standards approves them | `tech.declined.standard-proposal-binds-no-team` | Nothing binds (guarantee 4) | Waits for Standards' decision |
| The proposal is asked to run, check or rehearse a product's backups or recovery | `tech.declined.product-backup-and-recovery-stays-with-team` | Nothing is done in any product (guarantee 5) | Takes it to the Product Team that owns the product |
| The proposal is asked to set or change the corporate continuity plan | `tech.declined.continuity-plan-not-set-here` | The plan is unchanged (guarantee 6) | Takes it to Enterprise risk (Corporate continuity planning) |
| *Proposed.* It is needed what a testable form requires | `tech.undecided.backup-requirements-testability-not-defined` | Nothing is submitted on an assumed form | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed what the requirements must hold | `tech.undecided.standard-proposal-content-not-defined` | Nothing is submitted on an assumed content | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A submitted proposal is asked for and none exists | `tech.not-found.standard-proposal-not-found` | Nothing is returned | Checks which proposal is meant |
| Returned requirements are put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (new; third open register, tech3-046; replaces the retired `tech.undecided.standard-proposal-resubmission-after-decline`) | Nothing is submitted; the returned proposal stays as returned (precondition 6; guarantee 8) | Redrafts to answer each reason, then puts the new version forward again |

## Rules enforced

- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk` (points 1 and 2): guarantees 5 and 6, `tech.declined.product-backup-and-recovery-stays-with-team`, `tech.declined.continuity-plan-not-set-here`.
- `bss:catalog/policy/security-policies-published-once-for-every-team`: the policies built into the draft in Backup and recovery practice (open register 2, tech2-030); taken as given.
- "Only approved standards are binding" (Technical domain map; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `mgmt:journey/technical-standard-approval`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Backup and recovery requirements approval (`mgmt:capability/backup-and-recovery-requirements-approval`) | requires | Backup and recovery requirements proposal | Standards decides only on requirements the Technical Team proposed (domain maps, Decisions from review; row "AI agent and backup-and-recovery requirements proposed for approval") |
| *Proposed.* Security policy incorporation (`tech:capability/security-policy-incorporation`) | precedes | Backup and recovery requirements proposal | The policies are built into the draft before the Standards proposer approves it. Not `requires`: only when a policy applies |

## Links

- Capability entry: [`../capabilities/backup-and-recovery-requirements-proposal.md`](../capabilities/backup-and-recovery-requirements-proposal.md)
- Specification: [`../specifications/backup-and-recovery-requirements-proposal.feature`](../specifications/backup-and-recovery-requirements-proposal.feature)
- Rules: [`corporate-continuity-plan-sits-in-enterprise-risk`](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md); [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Technical domain map, "Who sets the backup and recovery requirements every product must meet?"; Management domain map, "Who owns business continuity?"
- Cross-domain contracts it relies on: [`technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements`](technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md)

## Open questions

1. What a testable form requires (entry, open question 1).
2. No row from Enterprise risk for the corporate continuity plan (entry, open question 2): precondition 4.
3. Decided (tech-042, 9 December 2026): Reliability & observability practices drafts, this capability only submits, and the row from Reliability & observability practices to Technical standards is Technical-internal (entry, open question 3). Carried as a merge (open register 2, tech2-030): this capability's drafting operation is removed, `propose-backup-recovery-requirements` in Backup and recovery practice drafts with its inputs, and `tech.undecided.backup-requirements-input-route` (the continuity-plan route, still open) is raised there, not here.
4. What the requirements hold (entry, open question 4).
5. Consultation before submission: settled (Q-004, second confirmation cycle, 10 December 2026). The hearing of binding teams sits in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034); `tech.undecided.standards-consultation-before-submission` is removed from this contract with no replacement (entry, open question 5).
6. Which Management node is Standards' one approval capability (decided in principle, Architecture & Standards 4; entry, open question 6).
7. Guarantee 3 rests on a `@proposed` scenario.
