---
id: bss:catalog/contract/new-member-onboarding
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/new-member-onboarding
graph_nodes: [bss:capability/new-member-onboarding]
sources:
  - bss:catalog/capability/new-member-onboarding
  - bss:catalog/specification/new-member-onboarding
  - bss:catalog/contract/hiring-under-corporate-procedures
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
---

# New member onboarding: capability contract

Promises the new member and the Business Support Team that a person handed to the team as its new member is brought into the team's ways of working and passed on for first responsibilities and the first TMLU; and promises that onboarding never employs, equips or tests the person and never holds the content of a TMLU. It sits in **Membership & hiring** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The new member, placed in the team | That the person is employed by Durion and placed in the Business Support Team | Membership & hiring (Hiring under corporate procedures), on the hand-back from Talent acquisition, Management Team (New-hire intake), on the context-map row "The hire handed over on the first day, from Talent acquisition". Held in Membership & hiring | yes | always, for a new hire |
| A member arriving by transfer | That a member has moved to the Business Support Team with a handover. *Proposed:* Open: what is handed over | Advancement & transfer pathways, Technical Team, on the context-map row "Membership & hiring" (C50) and [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) | yes | when the member arrives by transfer |
| Onboarding training and materials | People-practice materials on onboarding | People-practice training & materials (Business Support Team), on the row from Membership & hiring to People-practice training & materials (bss3-028; [`people-practice-training-materials-to-bss-membership-hiring-training`](people-practice-training-materials-to-bss-membership-hiring-training.md)) | no | *Proposed:* Open (entry, open question 5) |
| *Proposed.* That devices, accounts and access are ready | A fact about the new member's working set-up | Open: Workplace technology & support (Management Team) and Identity & access management; no context-map row | yes | Open (entry, open question 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The new member, introduced | That the new member has been brought into the team's ways of working | Membership & hiring; the team | yes; held in Membership & hiring |
| The new member, passed on for first responsibilities and the first TMLU | That the allocation of first responsibilities and the negotiation of the first TMLU are due. Never the content of a TMLU | Responsibilities & TMLUs; Business Support TMLU record keeper | yes; held in Responsibilities & TMLUs |

## Preconditions

1. A person has been handed to the Business Support Team as its new member: employed by Durion and handed back by New-hire intake (specification, Background; made true by `mgmt:capability/new-hire-intake` and `bss:capability/hiring-under-corporate-procedures`), or arrived by transfer (`tech:journey/transfer-to-business-support`; Open what is handed over).

Readiness of devices, accounts and access is not a precondition any source states (entry, open question 4).

## Guarantees

1. The new member is brought into the team's ways of working and is passed on for the allocation of first responsibilities ("A new member is brought into the team's ways of working").
2. Onboarding never allocates responsibilities and never negotiates, records or holds the content of a TMLU: in Responsibilities & TMLUs the team allocates the first responsibilities by consensus, then the first TMLU is negotiated and agreed by consensus, then recorded in the team's own TMLU records; the same for a transferred member ("The first TMLU is negotiated and kept by the team, not by onboarding"; steward survey, Team Management 5).
3. Onboarding never employs, pays, equips or tests the person: the employee record, payroll, benefits and devices are the Management Team's, and access is granted in Identity & access management ("Onboarding does not employ or equip the new member").
4. Coaching is not built into the introduction: it is offered on request, by a Coaching & Advice member not party to the matter ("Coaching is offered on request, not built into the introduction"; steward survey, Team Management 16).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Onboarding is asked for a person who has not been handed to the team as its new member | `bss.not-ready.new-member-not-handed-over` | Onboarding does not start | Wait for the hand-back from New-hire intake (or the transfer handover) |
| *Proposed.* It is asked whether onboarding is complete, or what it must cover | `bss.undecided.onboarding-coverage-and-completion` | Open: no source defines either | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Devices, accounts or access are not ready when the new member is handed over | `bss.undecided.onboarding-without-working-setup` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The person leaves, or the employment does not hold, after onboarding has started | `bss.undecided.new-member-left-during-onboarding` | Open | Stops and raises the open question |

## Rules enforced

- Business Support domain map, Decisions from review, "Who keeps TMLU records?" and the Responsibilities & TMLUs row: guarantee 2. No catalog entry states this rule for the Business Support Team yet; `pt:catalog/policy/team-keeps-its-own-tmlu-records` is the Product Team's.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 3 (testing against conditions is intake's, before the hand-back).
- `mgmt:catalog/invariant/only-management-ends-employment`: the team cannot end the employment of the member it onboards.

## Related capabilities

Edges to capabilities of `mgmt:journey/new-hire-employment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire intake (`mgmt:capability/new-hire-intake`) | triggers | New member onboarding | Stage 9, "Handover to the team for onboarding": the hand-back of the employee starts the team's onboarding (intake contract, guarantee 6). Not `requires`: onboarding also starts for a member who arrives by transfer |
| Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | precedes | New member onboarding | Its guarantee 5 places the person in the team before onboarding; `bss:journey/member-hiring` leads to onboarding |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | precedes | New member onboarding | Stage 8 before stage 9; `bss:journey/new-member-onboarding`, stage 1 before stage 2. Mere order: no source makes it a condition |
| Access provisioning (`bss:capability/access-provisioning`) | precedes | New member onboarding | Same stages; mere order |

Hand-overs to Responsibility allocation, TMLU negotiation and TMLU record keeping belong to `bss:journey/new-member-onboarding`, which has not been taken through these phases; they are named in the outputs and guarantees only.

## Links

- Capability entry: [`../capabilities/new-member-onboarding.md`](../capabilities/new-member-onboarding.md)
- Specification: [`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)
- Rules: [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`people-practice-materials-follow-management-frameworks`](../policies/people-practice-materials-follow-management-frameworks.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "How does Business Support run itself?".
- Cross-domain contracts it relies on: none exists. The hand-back comes from [`new-hire-intake`](../../../management/knowledge-catalog/contracts/new-hire-intake.md); the Management Team's cross-domain contract for hires covers Product Teams only.

## Open questions

1. The context-map row "The hire handed over on the first day, from Talent acquisition" carries the employee handed back; no cross-domain contract is written for it yet, and the tool design has no event.
2. No context-map row inside Business Support carries team coaching of the team's own members to Membership & hiring (the Team Management subdomains have no recorded links inside Business Support). That coaching is on request, by a member not party to the matter, is settled (guarantee 4; steward survey, Team Management 16).
3. No context-map row carries "devices, accounts and access are ready" to Membership & hiring.
4. What is handed over with a member who arrives by transfer beyond the member's skills and remaining development needs (C50).
5. What onboarding must cover, who judges that it has ended, and whether any record of it is kept beyond the two outputs.
6. When a person counts as a member of the team (New-hire intake entry, open question 7).
7. The hand-over to Responsibilities & TMLUs stays inside Team Management, where a model may be shared; whether it needs an agreed message is not decided.
