---
id: mgmt:catalog/capability/backup-and-recovery-requirements-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/backup-and-recovery-requirements-approval]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards row; Decisions from review, "Who owns business continuity?")
  - ontologies/management/domain-models/context-map.md (Other Durion teams, "Technical Team | Standards | AI agent and backup-and-recovery requirements proposed for approval")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technical standards | AI agent and backup-and-recovery requirements proposed for approval")
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/capability/standards-publication-and-versioning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
---

# Backup and recovery requirements review

Reviews the product backup and recovery requirements the Technical Team proposes, as standards each Product Team meets.

It is a review step: it assesses the proposal and passes the assessment to Technical standards approval (`mgmt:capability/technical-standards-approval`), where every standard, these requirements included, is decided by Management Team consensus with the CTO's agreement and recorded with its reasons (decisions-steward-survey.md, Shared Operations 1). It does not approve or return a proposal itself, draft the requirements, publish them, run backups or keep the corporate continuity plan. The requirements are proposed in the Technical Team (`tech:capability/backup-and-recovery-requirements-proposal`); approved requirements are published in Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`); each Product Team meets them in its own product (`pt:capability/backup-and-restore-operation`, `pt:capability/recovery-exercising`); the corporation's own continuity plan sits in Enterprise risk (`mgmt:capability/corporate-continuity-planning`).

## Where it sits

Standards subdomain, Shared Operations domain, Management Team. The domain map's decision on business continuity places it here: "Product backup and recovery requirements follow the standards path (the Technical Team proposes, **Standards** approves) and each Product Team meets them. The corporation's own continuity plan sits with **Enterprise risk**." A subdomain says where the responsibility lives; it does not act.

The graph relates it to Technical standards ("proposal of the backup and recovery requirements"), to Reliability & observability practices ("source of the reliability practices the requirements build on"), to the Product Team's SRE ("fulfilment of the approved requirements for its product") and to Enterprise risk ("the corporation's own continuity plan that the requirements sit beside"). The proposal reaches Standards on the context-map row "AI agent and backup-and-recovery requirements proposed for approval" (Technical Team to Standards, in both teams' maps).

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical judgement on the proposed backup and recovery requirements".
- Upstream, not in this capability: the Standards proposer (`tech:role/standards-proposer`) puts the proposal forward. In `mgmt:journey/corporate-continuity-plan`, stage 2, the Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`) checks the plan against the approved requirements.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can assess proposed requirements for completeness and cost; a role holder approves each because they bind every Product Team.

So AI drafts an assessment of the proposal, with the check against Business Support's security policies and Compliance's obligations and the Product Teams' comments the Technical Team's proposal records (Standards runs no consultation of its own; Shared Operations 2), and nothing is approved or returned until the Management Team has decided in Technical standards approval.

## Starts when

The Technical Team puts forward proposed product backup and recovery requirements, new or revised, through Technical standards (`mgmt:journey/technical-standard-approval`, trigger; `pt:journey/backup-and-recovery-assurance`, stages 1 and 2).

## Ends when

The assessment is passed to Technical standards approval for the decision (Shared Operations 1). The decision there has one of two outcomes (`mgmt:journey/technical-standard-approval`, outcome):

- the requirements are approved and pass to Standards publication and versioning, to bind every Product Team; or
- the proposal is returned to the Technical Team with reasons.

## Exceptions

Settled by the sources:

- A proposal that is not approved binds no team (domain map, Standards row, "Only approved standards bind teams").
- Approving product requirements does not set or change the corporate continuity plan, which sits in Enterprise risk (`mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, points 1 and 2).
- The requirements bind every Product Team; meeting them is each team's own work, not this capability's (decision on business continuity).

- Nothing is approved or returned here; the decision is taken in Technical standards approval by Management Team consensus with the CTO's agreement (Shared Operations 1).
- The assessment is not complete without the check against Business Support's security policies and Compliance's obligations (Shared Operations 2).
- A returned proposal is put forward again: it may be, as a new version through the same route, answering each of Standards' recorded reasons, with no limit; one that does not answer each reason is declined (third open register, tech3-046, 10 December 2026).

Not settled; each is an open question:

- Whether a product may go live before any requirements are approved (`pt:catalog/contract/backup-and-restore-operation`, open question 1).

## Rules it depends on

- [The corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, draft): point 2 places the product requirements on the standards path; point 1 keeps the corporate plan out of this capability.
- [Security policies are published once, for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft) and [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): approved requirements do not restate or change a security policy or an obligation.
- "Only approved standards bind teams" (Management domain map, Standards row). Recorded in the domain map; no catalog entry yet.

Laws: none is stated here. Whether any law, insurer or customer contract requires backups or recovery of a given form (US federal and the states involved, which are not listed; Canada) is not in the RAG.

## Used by

- `mgmt:journey/technical-standard-approval`, stage 2, "Receipt and review of the proposal".
- `mgmt:journey/corporate-continuity-plan`, stage 2, "Check against the approved backup and recovery requirements".
- `pt:journey/backup-and-recovery-assurance`, stage 2, "Decision in Standards" (with Technical standards approval, which decides).

## Specification

[`../specifications/backup-and-recovery-requirements-approval.feature`](../specifications/backup-and-recovery-requirements-approval.feature)

## Contract

[`../contracts/backup-and-recovery-requirements-approval.md`](../contracts/backup-and-recovery-requirements-approval.md) (draft). No cross-domain contract is written here: the proposal is exposed by the Technical Team, which owns that side of the row; approved requirements reach teams through Standards publication and versioning.

## Open questions

1. **This capability and Technical standards approval.** Decided (Shared Operations 1): reviewed here, decided in Technical standards approval.
2. **How a proposal is reviewed.** Decided (Shared Operations 2): no consultation of Standards' own; Product Teams' comments come in the Technical Team's proposal.
3. **Security and obligations check.** Decided (Shared Operations 2): required before the decision; made in this assessment.
4. **Who decides.** Decided (Shared Operations 1): Management Team consensus with the CTO's agreement, in Technical standards approval. By when Standards decides is parked as policy content (survey, #1327).
5. **The decision back.** A returned proposal goes back on the two-way row Technical Team to Standards ("a proposal returned, with the reason"); whether an approval is told back on it is not recorded.
6. **Where approved requirements land in a Product Team.** The graph names SRE; the Management and Product Team context maps carry approved standards to Product engineering only; the Product Team contracts that rely on the requirements sit in DevOps and SRE (`pt:catalog/contract/backup-and-restore-operation`, open question 5).
7. **Beside the corporate plan.** The graph relates this capability to Enterprise risk, and the continuity plan is checked against the approved requirements, Decided (fourth open register, mgmt4-056, row 1, option A): a separate row Standards to Enterprise risk, "Approved backup and recovery requirements, for the corporate continuity plan", with this capability as sender and `mgmt:capability/corporate-continuity-planning` as receiver; `mgmt.undecided.continuity-input-link-not-agreed` is retired once the three continuity-input rows are drawn. No cross-domain contract is written for the row yet.
8. **What the requirements hold.** None is proposed or approved; whether backups and recovery results recorded under earlier requirements are re-checked when they change is not stated.
9. **After a return.** Decided (third open register, tech3-046, 10 December 2026): it may be redrafted and put forward again as a new version, answering each recorded reason.
