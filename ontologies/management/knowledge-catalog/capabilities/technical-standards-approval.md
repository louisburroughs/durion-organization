---
id: mgmt:catalog/capability/technical-standards-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/technical-standards-approval]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards row; Decisions from review, "Does Standards belong with governance or shared services?", "Who owns AI governance?", "Who owns business continuity?", "Who proposes retiring an approved standard, and who decides an exception to one?"; Responsibilities confirmed in review, "Approving technical standards proposed by the Technical Team"; open question 6)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Standards, "Approval of standards"; Other Durion teams, Technical Team rows to Standards)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards
  - tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
  - tech:catalog/contract/standards-proposal-drafting
  - tech:catalog/contract/security-policy-incorporation
  - mgmt:catalog/contract/standards-publication-and-versioning
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-098)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-098)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-059, tech4-065)
---

# Technical standards approval

Reviews and approves the technical standards the Technical Team proposes, and the retirement of a standard it proposes, so that only approved standards bind teams.

It decides; it does not draft and it does not publish. Proposals are drafted and submitted in the Technical Team (`tech:capability/standards-proposal-drafting`); what is approved here is published in Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`).

## Where it sits

Standards subdomain, Shared Operations domain, Management Team (domain map, Standards row: "Approving the technical standards the Technical Team proposes ... Only approved standards bind teams. It also approves the retirement of a standard"; Responsibilities confirmed in review: "Approving technical standards proposed by the Technical Team | Standards"). A subdomain says where the responsibility lives; it does not act.

The graph relates it to the Technical Team's Technical standards subdomain ("proposal of the standards, and of the retirement of a standard, for approval") and to Governance ("source of the approval authority"; context map, section 1: Governance to Standards, "Approval of standards", "Standards carry governance authority").

Sibling capabilities in Standards handle other kinds of standard and are not this one: AI agent standards review and Backup and recovery requirements review (review steps whose review is decided here; Shared Operations 1), Product-ontology guideline approval, and Regulatory requirements translation (working standards from Compliance's requirements). A team's request for an exception is decided in Standards exception and non-conformance handling (`mgmt:capability/standards-exception-and-non-conformance-handling`), not here.

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical judgement on each proposed standard and retirement".
- Contributing: Management consensus facilitator (`mgmt:role/management-consensus-facilitator`), the team record of the consensus decision (R-22).
- On the other side, not in this capability: the Standards proposer (`tech:role/standards-proposer`) approves a draft as the Technical Team's proposal and submits it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can check a proposed standard for conflicts and impact, but approval binds every team, so a role holder decides each one.

So the work has two parts: a review of the proposal prepared with AI help (conflicts and impact), and the decision, which has effect only when it has been made.

The decision is taken in Standards by Management Team consensus with the CTO's agreement, and Standards records it with its reasons (decisions-steward-survey.md, Shared Operations 1). Before it is taken, the proposal is checked against Business Support's security policies and Compliance's obligations; Product Teams are heard through the Technical Team's proposal, which records their comments, and Standards runs no consultation of its own (Shared Operations 2).

## Starts when

Standards receives a proposal from the Technical Team: a proposed standard or revision, approved by the Standards proposer and submitted on the row "proposed ⇄ approved standards (Standards)" (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`), or a proposal to retire a standard, on the row "Proposals to retire a standard, and advice on a team's request for an exception" (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`).

It also decides proposed AI agent requirements and product backup and recovery requirements, which reach it as the review prepared in AI agent standards review or Backup and recovery requirements review; those are review steps and decide nothing (decisions-steward-survey.md, Shared Operations 1).

In `bss:journey/security-policy-lifecycle`, stage 4, the proposal is one into which the Technical Team has built a published security policy (`tech:capability/security-policy-incorporation`).

## Ends when

One of two outcomes (Management journey map, *Approving a technical standard*, outcome; *Retiring an approved standard*, outcome):

- the standard, revision or retirement is approved and passes to Standards publication and versioning; or
- the proposal is returned to the Technical Team with reasons, and the standards in force are unchanged.

## Exceptions

Settled by the sources:

- A draft the Standards proposer has not approved is not a proposal and is not decided here (`tech:catalog/contract/standards-proposal-drafting`, guarantee 2).
- A review prepared with AI help is not a decision: nothing is approved or returned until the Standards steward decides (graph mode reason, candidate).
- A revision or retirement names a standard that is not approved and published: nothing is decided (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
- A proposal that is not approved binds no team (domain map, Standards row).
- A proposal asks Standards to change, restate or keep its own version of a published security policy: Standards does not; security policies are published once, in Security policy & risk (`bss:catalog/policy/security-policies-published-once-for-every-team`, points 1, 3 and 4).
- The Management Team has not reached consensus, or the CTO does not agree: nothing is approved (decisions-steward-survey.md, Shared Operations 1).
- The check against Business Support's security policies and Compliance's obligations has not been made: nothing is decided (Shared Operations 2).
- A Product Team asks Standards to consult it separately: Standards runs no consultation of its own; the team's comments reach Standards in the Technical Team's proposal (Shared Operations 2).
- A returned proposal is redrafted and sent again: it may be, as a new version through the same route, answering each of Standards' recorded reasons, with no limit; one that does not answer each reason is declined (third open register, tech3-046, 10 December 2026).

Not settled; each is an open question:

- A security standard written in Security policy & risk: whether it binds as Business Support's policy or only once incorporated and approved here.

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support Team, draft): points 1, 3 and 4. Approval changes no published security policy and Standards keeps no version of one.
- "Only approved standards bind teams" (Management domain map, Standards row). Recorded in the domain map; no catalog entry yet.
- "The Technical Team proposes a retirement, and any team may ask it to; Standards approves" (Management domain map, Decisions from review). No catalog entry yet.
- Governance to Standards, "Approval of standards" (Management context map, section 1): the authority Standards approves with comes from Governance.

Laws: none is stated here. Where a standard must meet a regulatory obligation, the obligation reaches Standards from Compliance (context map, Compliance to Standards, "Regulatory requirements").

## Used by

- `bss:journey/security-policy-lifecycle`, stage 4, "Incorporation into technical standards".
- `mgmt:journey/technical-standard-approval`, stages 2 ("Receipt and review of the proposal") and 4 ("Approval decision").
- `mgmt:journey/regulatory-requirement-to-standard`, stage 4, "Approval and publication".
- `mgmt:journey/standard-retirement`, stages 4 ("Impact review in Standards") and 5 ("Retirement decision in Standards").
- `tech:journey/technical-standard-proposal`, stage 5, "Submission and decision in Standards".
- `tech:journey/technical-standard-revision`, stage 3, "Decision on the revision in Standards".
- `tech:journey/api-documentation-standard-revision`, stage 3, "Approval in Standards".
- `tech:journey/ai-agent-requirements-proposal`, stage 3.
- `tech:journey/agent-requirements-proposal`, stage 6.
- `pt:journey/backup-and-recovery-assurance`, stage 2.

## Specification

[`../specifications/technical-standards-approval.feature`](../specifications/technical-standards-approval.feature)

## Contract

[`../contracts/technical-standards-approval.md`](../contracts/technical-standards-approval.md) (draft). No cross-domain contract written here: the proposal and the decision travel on the row the Technical Team's contract already covers (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`), and the published standard reaches teams through Standards publication and versioning.

## Open questions

1. **Who approves.** Decided (decisions-steward-survey.md, Shared Operations 1): Management Team consensus with the CTO's agreement, recorded in Standards with its reasons. Decided (The Board, R-22, third open register, 10 December 2026): the Standards steward records a Standards consensus decision, with the CTO's agreement; the consensus facilitator contributes the team record.
2. **How a proposal is reviewed.** Decided (Shared Operations 2): no separate consultation; Product Teams are heard through the Technical Team's proposal, which records their comments.
3. **The check against security policy and obligations.** Decided (Shared Operations 2): the check is required before Standards decides. Still open: whether the check is a stage of its own in `mgmt:journey/technical-standard-approval` (stage 3) is for the graph.
4. **Security standards.** Whether a security standard written in Security policy & risk binds as a security policy, or only once incorporated into a technical standard approved here (same policy, open question 2; `bss:journey/security-policy-lifecycle`, stage 4).
5. **After a return.** Decided (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on resubmissions; one that does not answer each reason is declined (`tech.declined.resubmission-without-response-to-reasons`).
6. **What a proposal holds,** including whether a retirement names a successor (`tech:catalog/contract/standards-proposal-drafting`, open question 4).
7. **The retirement decision going back.** A returned proposal, a retirement proposal among them, goes back on the two-way row Technical Team to Standards; how a refused retirement reaches a team that asked for it is not recorded.
8. **Working standards.** If the Technical Team proposes a working standard drawn from a regulatory requirement, whether its approval sits here or in Regulatory requirements translation (`mgmt.undecided.working-standard-drafting-route`).
9. **When an approved standard binds**: on approval or on publication. The journey outcome names both together.
10. **By when** Standards decides a proposal (cross-domain contract, open question 3).
11. **Wording of the row.** The Technical and Management context maps word the Technical Team's standards row differently and disagree on its direction (cross-domain contract, open question 1).
12. **The Technical Team's three pending proposals.** Decided (9 December 2026, mgmt-098): Standards takes the contract template, the error scheme and the graph types as three separate decisions, each by Management Team consensus with the CTO's agreement, after the check against Business Support's security policies and Compliance's obligations. The recommendation to approve the contract template and the error scheme as Technical Team proposals, with changes listed by the consensus, and to approve the graph types after `tech-knowledge-engineering` confirms that `ontologies/_schemas/README.md` and the JSON Schema agree, is a recommendation, not a decision. `tech-knowledge-engineering` has checked that the node-type and edge-type lists agree (11 and 11); the `props` conventions are not checked (the schema leaves them open). Until each is decided, it stays a proposal and not an approved standard. **What is put to Standards** (10 December 2026, mgmt2-053): three separate decisions, each by Management Team consensus with the CTO's agreement after Data Management & Security's check against Business Support's security policies and Compliance's check against obligations: (1) approve `ontologies/_templates/contract.md` as a standard, unchanged; (2) approve the error scheme (the per-team `contracts/errors.md` vocabulary and code form) as a standard, unchanged; (3) approve the node and edge types of `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` (11 node types, 11 edge types), excluding the `props` conventions (mode, abstract journeys and deviations, branches), which stay Technical Team proposals. These are proposals toward Standards' decisions; none of the three is taken until the consensus, the CTO's agreement and the two checks are recorded. The journey-branch property names (`branches`, `variants`, `replaces`, `adds`, `omits`) stay a Technical Team proposal adopted for this repository, with no rule in the product-ontology guidelines now; they reach Standards only with the other `props` conventions or the graph-types decision (mgmt2-098). **Inputs recorded since** (fourth open register, mgmt4-059, 11 December 2026; not a decision): Data Management & Security has no objection to any of the three, on two conditions (error text and tool messages never carry a person's data; no personal data in any graph node or `props` field, a `Concept` naming a kind of fact); Compliance check: no condition (`mgmt-risk-compliance`, fourth open register), for each of the three. The CTO's agreement and the Management Team's consensus decision are not recorded, and the Technical Team has still to submit the three as separate proposals (work item tech4-025), so each stays a Technical Team proposal.
13. **Guide 8 wording.** The reworded lines of guide 8 (stewardship named as a role id; verification kept as `human:<id>`) stay marked `Proposed` until Standards approves them with the CTO's agreement, and guide 8 is not edited before (fourth open register, tech4-065; submission is work item tech4-027).
