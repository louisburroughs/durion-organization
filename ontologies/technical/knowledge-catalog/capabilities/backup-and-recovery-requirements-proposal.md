---
id: tech:catalog/capability/backup-and-recovery-requirements-proposal
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/backup-and-recovery-requirements-proposal]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Technical standards; Decisions from review "Who approves technical standards?" and "Who sets the backup and recovery requirements every product must meet?")
  - ontologies/management/domain-models/domain-map.md (Decisions from review "Who owns business continuity?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "Technical standards | AI agent and backup-and-recovery requirements proposed for approval | Out to the team")
  - ontologies/management/domain-models/context-map.md (Technical Team, "Standards | AI agent and backup-and-recovery requirements proposed for approval | Into the Management Team")
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard, stage 1)
  - ontologies/product-team/domain-models/journey-map.md (Assuring backup and recovery, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason, edges and roles)
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - mgmt:catalog/capability/corporate-continuity-planning
  - tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-030)
---

# Backup and recovery requirements proposal

Proposes for approval the backup and recovery requirements every product must meet, in a form each Product Team can test against (graph description). It was decided that a specialist subdomain drafts backup and recovery proposals, that Technical standards submits them, and that Standards decides them in its one approval capability (steward survey, Architecture & Standards 4); this capability is the Technical standards step that submits. Reliability & observability practices drafts, and this capability has no drafting of its own (Open questions 3; tech-042; open register 2, tech2-030). A proposal decides nothing: the Management Team's Standards subdomain approves or returns it, and each Product Team meets what is approved.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act. Recorded decision: "The standards path again: the Technical Team proposes, Standards approves, and each Product Team meets them" (Technical domain map, Decisions from review); "Product backup and recovery requirements follow the standards path ... The corporation's own continuity plan sits with Enterprise risk" (Management domain map, "Who owns business continuity?").

The graph relates the capability to:

- **Standards** (Management Team), "approval of the proposed requirements", on the row "AI agent and backup-and-recovery requirements proposed for approval" ([cross-domain contract](../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md), written with this entry).
- **Enterprise risk** (Management Team), "the corporation's own continuity plan the requirements sit beside". No context-map row carries the plan to Technical standards (Open questions 2).
- **Reliability & observability practices** (Technical Team, Delivery Practices & Tooling), "source of reliability practices that help teams meet the requirements". The two-way context-map row "drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back" joins it to Technical standards (tech-042; tech4-058).
- **SRE** and **DevOps** (Product Team), "meeting of the approved requirements for its product" and "running of the product's backups and restores". Both sit with the Product Team, not here.

## Roles

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Reference architect (`tech:role/reference-architect`), "Backup and recovery patterns in the reference architectures".
- **Named in journeys:** Reliability practice engineer (`tech:role/reliability-practice-engineer`, `mgmt:journey/technical-standard-approval`, stage 1); Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`, `pt:journey/backup-and-recovery-assurance`, stage 1); Standards steward (`mgmt:role/standards-steward`) on the receiving side.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft testable requirements from established practice; a role owns the proposal since every product must meet it." A draft prepared with AI is not a proposal until the Standards proposer has approved it.

## Starts when

- In `mgmt:journey/technical-standard-approval`, stage 1: the Technical Team prepares a proposed standard that includes backup and recovery requirements (journey trigger).
- Products need backup and recovery requirements, or the corporate continuity plan or an incident shows they need revising (trigger of `pt:journey/backup-and-recovery-assurance`, stage 1).

## Ends when

Proposed backup and recovery requirements, approved by the Standards proposer, have been submitted to Standards; or the Standards proposer has declined the draft and nothing is submitted. The decision is made in Standards' one approval capability (steward survey, Architecture & Standards 4; the graph still names `mgmt:capability/backup-and-recovery-requirements-approval`, see Open questions 6).

## Exceptions

Settled by a recorded decision, a domain or context map, or a catalog rule:

- **A proposal binds no team.** Only approved standards bind teams (Technical domain map, Decisions from review).
- **Each Product Team meets the requirements in its own product.** This capability runs, checks or rehearses no product's backups or recovery (Decisions from review; [`mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2; Technical scope decision "Production operations": none).
- **Not the corporate continuity plan.** Product requirements are not set in the corporate plan, and this capability sets or changes nothing in that plan, which sits in Enterprise risk (same policy, points 1 and 2).
- **A person owns each proposal.** Nothing reaches Standards before the Standards proposer approves it (graph mode reason; candidate).
- **Security and privacy policies are taken as given** ([`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)).
- **Reliability & observability practices drafts; this capability only submits (tech-042, 9 December 2026).** Records management & retention and Security policy & risk (Business Support) review the draft before it goes to Standards.
- **One path to Standards.** A specialist subdomain drafts; Technical standards submits; Standards decides in its one approval capability. Backup and recovery requirements reach Standards by no other route (steward survey, Architecture & Standards 4).

Not settled; each is an open question:

- What "a form each Product Team can test against" requires (Open questions 1).
- How the corporate continuity plan reaches the draft (Open questions 2).
- What the requirements hold (Open questions 4). Consultation before submission is settled: it sits in Standards proposal drafting (Open questions 5).

## Rules it depends on

- [The corporate continuity plan sits in Enterprise risk](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, draft), points 1 and 2.
- [Security policies are published once for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft).
- "Only approved standards are binding" (Technical domain map). Recorded; no Technical catalog entry.
- No law is stated: whether any law or customer contract requires given backup or recovery terms is not in the RAG (US federal and the states involved, which are not listed; Canada).

## Used by

- `mgmt:journey/technical-standard-approval`, stage 1, Drafting of the proposal. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `pt:journey/backup-and-recovery-assurance` (stage 1, with Corporate continuity planning).

## Specification

[`../specifications/backup-and-recovery-requirements-proposal.feature`](../specifications/backup-and-recovery-requirements-proposal.feature)

## Contract

[`../contracts/backup-and-recovery-requirements-proposal.md`](../contracts/backup-and-recovery-requirements-proposal.md) (draft). Cross-domain: [`../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md`](../contracts/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md).

## Personal data

None. Requirements describe how products are backed up and recovered; they name no person and hold no customer data.

## Open questions

1. **Testable form.** The graph description says "in a form each Product Team can test against"; what that requires (for example whether recovery objectives are stated as figures) is not recorded. No figure is invented.
2. **The corporate continuity plan.** The Product Team journey drafts the requirements "beside the corporate continuity plan", but no context-map row carries the plan from Enterprise risk to Technical standards (`mgmt.undecided.continuity-input-link-not-agreed` covers the other direction). Needs agreement from `mgmt-risk-compliance`.
3. **Which specialist subdomain drafts, and reliability practice.** Decided (tech-042, 9 December 2026): Reliability & observability practices drafts the backup and recovery requirements, through `tech:capability/backup-and-recovery-practice`; this capability only submits them. A Technical-internal context-map row from Reliability & observability practices to Technical standards carries the draft. Business Support's Records management & retention and Security policy & risk review the draft before it goes to Standards. Carried as a merge (open register 2, tech2-030): this capability's own drafting operation is removed; `tech:operation/backup-and-recovery-practice/propose-backup-recovery-requirements` is the only drafting and takes the patterns, the security and privacy policies and the requirements in force as inputs, and this capability's approve operation reads the draft from Reliability & observability practices after Business Support's review.
4. **What the requirements hold.** Nothing is recorded ("Approved backup and recovery requirements", Product Team glossary: "Their content is not written").
5. **Consultation before submission.** Settled (Q-004, open register 2 confirmation apply, confirmed by The Board on 10 December 2026): the hearing of the Product Teams the requirements would bind sits in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034). `tech.undecided.standards-consultation-before-submission` is removed here with no replacement.
6. **Which Management capability decides.** Decided in principle: Standards decides every kind in its one approval capability (steward survey, Architecture & Standards 4). The graph still has Backup and recovery requirements approval at stage 2 and Technical standards approval at stage 4 of `mgmt:journey/technical-standard-approval`; which node remains is for `mgmt-shared-operations`.
7. **Role question, parked:** who holds the Standards proposer role is for the Management domain map's open questions.
