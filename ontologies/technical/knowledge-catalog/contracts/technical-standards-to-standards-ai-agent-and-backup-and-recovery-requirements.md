---
id: tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: mgmt:subdomain/standards
  carries: "AI agent and backup-and-recovery requirements proposed for approval"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technical-standards, mgmt:subdomain/standards]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/journey-map.md, tech:catalog/capability/ai-agent-standards-proposal, tech:catalog/contract/ai-agent-standards-proposal, tech:catalog/capability/backup-and-recovery-requirements-proposal, tech:catalog/contract/backup-and-recovery-requirements-proposal, pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent, mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk, mgmt:catalog/contract/standards-publication-and-versioning, ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md, mgmt:catalog/contract/ai-agent-standards-approval, mgmt:catalog/contract/backup-and-recovery-requirements-approval, "ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1, 2)"]
---

# Technical standards to Standards, AI agent and backup-and-recovery requirements: cross-domain contract

Promises the Management Team's Standards subdomain the AI agent requirements and the backup and recovery requirements the Technical Team proposes, each approved by the Standards proposer before it is sent; and leaves every decision on them, and every publication, to Standards.

## Context-map link realized

- Technical Team context map, Management Team: "Technical standards | AI agent and backup-and-recovery requirements proposed for approval | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Standards | AI agent and backup-and-recovery requirements proposed for approval | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word the row the same way and agree on the direction (Technical to Management). Neither row carries Standards' decision back; the general row "proposed ⇄ approved standards (Standards)" is two-way on both maps (Open questions 1).

## Owner

Technical standards (Technical Team, Architecture & Standards) owns the meaning of the requirements as proposed: "the Technical Team proposes the requirements for agent behaviour, autonomy and checks" and "the Technical Team proposes" the backup and recovery requirements (Technical domain map, Decisions from review). Standards (Management Team, Shared Operations) is its customer and owns the decision and the approved requirements. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/ai-agent-standards-proposal`, `tech:capability/backup-and-recovery-requirements-proposal`. Receiving capabilities: `mgmt:capability/ai-agent-standards-approval` ([contract](../../../management/knowledge-catalog/contracts/ai-agent-standards-approval.md)), `mgmt:capability/backup-and-recovery-requirements-approval` ([contract](../../../management/knowledge-catalog/contracts/backup-and-recovery-requirements-approval.md)).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Proposed AI agent requirements | The Technical Team's proposed requirements for product AI agents' behaviour, autonomy and checks. *Proposed:* Open: what they hold (Open questions 2) | no | Once the Standards proposer has approved them (`tech:catalog/contract/ai-agent-standards-proposal`, guarantees 1 and 2) |
| Proposed backup and recovery requirements | The Technical Team's proposed requirements every product must meet. *Proposed:* Open: what they hold (Open questions 2) | no | Once the Standards proposer has approved them (`tech:catalog/contract/backup-and-recovery-requirements-proposal`, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Standards' decision on the proposal | Approved, or returned with reasons (Management journey map, *Approving a technical standard*, outcome) | no | After Standards has decided. *Proposed:* Open: by which row and by when (Open questions 1 and 3) |
| The approved requirements concerned | The requirements and version in force | no | For a revision (`mgmt:capability/standards-publication-and-versioning`) |

## Permitted interactions

Kind of interface: an **agreed message** between the Technical Team and the Management Team (Technical context map, section 2: Architecture & Standards to Management Team, customer-supplier). It is not an approval gate on any Product Team: a proposal binds nobody.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Send proposed requirements approved by the Standards proposer | Send a draft the Standards proposer has not approved; approve or publish requirements; oversee a product's agent; run a product's backups; set the corporate continuity plan |
| Standards (Management Team) | Approve proposed requirements or return them with reasons; publish what it approves | Publish requirements it has not approved (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2) |
| Either side | | Treat proposed requirements as approved; take over a Product Team's oversight of its own agent ([`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)) or its meeting of the requirements in its own product ([`mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* AI agent requirements | Technical Team | Proposed term, draft |
| *Proposed.* Approved AI standards | Product Team (candidate; the Management glossary may be the better home) | Used as defined there |
| *Proposed.* Proposed backup and recovery requirements | Technical Team | Draft glossary term |
| *Proposed.* Approved backup and recovery requirements | Product Team (candidate) | Used as defined there |
| Proposed standard | Technical Team | Used as defined there |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A draft is sent before the Standards proposer has approved it | `tech.not-ready.standard-proposal-not-approved` | Has nothing to decide; waits for a proposal |
| Proposed requirements are treated as binding, or published, before Standards approves them | `tech.declined.standard-proposal-binds-no-team` | Decides the proposal in Standards; publication follows approval |
| *Proposed.* Proposed requirements are asked for that were not sent | `tech.not-found.standard-proposal-not-found` | Checks which proposal is meant |
| A revision names requirements that are not approved and published | `mgmt.not-found.standard-not-published` | Checks which standard is meant |
| Returned requirements are sent again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (new; third open register, tech3-046; replaces the retired `tech.undecided.standard-proposal-resubmission-after-decline`) | Has nothing new to decide; the returned proposal stays as returned until a new version answers each reason |

## Links

- Capability contracts on each side: Technical Team: [`ai-agent-standards-proposal.md`](ai-agent-standards-proposal.md), [`backup-and-recovery-requirements-proposal.md`](backup-and-recovery-requirements-proposal.md). Management Team: [`ai-agent-standards-approval`](../../../management/knowledge-catalog/contracts/ai-agent-standards-approval.md) and [`backup-and-recovery-requirements-approval`](../../../management/knowledge-catalog/contracts/backup-and-recovery-requirements-approval.md); [`standards-publication-and-versioning`](../../../management/knowledge-catalog/contracts/standards-publication-and-versioning.md) for what follows approval.
- Specifications: [`../specifications/ai-agent-standards-proposal.feature`](../specifications/ai-agent-standards-proposal.feature), [`../specifications/backup-and-recovery-requirements-proposal.feature`](../specifications/backup-and-recovery-requirements-proposal.feature)
- Rules: `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`.
- Decisions: Technical domain map, "Who owns AI governance for product AI agents?" and "Who sets the backup and recovery requirements every product must meet?"; Management domain map, "Who owns AI governance ..." and "Who owns business continuity?"

## Open questions

1. **The decision back.** This row runs one way only. Whether Standards' decision on these requirements returns on the general row "proposed ⇄ approved standards (Standards)" (two-way on both maps) is not stated. Needs agreement from `mgmt-shared-operations`.
2. **What the requirements hold.** No content is recorded for either kind (Technical glossary, "AI agent requirements"; Product Team glossary, "Approved backup and recovery requirements").
3. **By when Standards decides** (Product Teams are heard before submission, not in Standards: Shared Operations 2).
4. **Which Management capability decides.** Settled (Shared Operations 1): the two approval capabilities prepare the review; the decision is made in Technical standards approval by Management Team consensus with the CTO's agreement.
5. **The Management side** is stated only as its context map, domain map and journey map state it.
