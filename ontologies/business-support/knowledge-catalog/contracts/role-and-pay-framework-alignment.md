---
id: bss:catalog/contract/role-and-pay-framework-alignment
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/role-and-pay-framework-alignment
graph_nodes: [bss:capability/role-and-pay-framework-alignment]
sources: [bss:catalog/capability/role-and-pay-framework-alignment, bss:catalog/specification/role-and-pay-framework-alignment, bss:catalog/policy/people-practice-materials-follow-management-frameworks, mgmt:catalog/capability/role-and-pay-frameworks, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md]
---

# Role and pay framework alignment: capability contract

Promises a team that what the people-practice training and materials say about roles and pay matches the role and pay frameworks the Management Team has published. It sits in People-practice training & materials.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Published role and pay frameworks | The published roles and their base pay rates (Management glossary, "Role and pay frameworks") | Talent acquisition (Management Team) | no | always |
| People-practice training and materials | What the materials currently say about roles and pay | People-practice training & materials | no | always |
| *Proposed.* Notice of a framework change | That a framework was published or changed | Open: no agreed message exists (entry, open question 1) | no | when a framework changes |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Aligned training and materials | Materials whose role and pay wording matches the current frameworks | Teams that use the materials; in this journey, Membership & hiring (Product Team) | no |
| Approved corrections | Each correction, approved by `bss:role/people-practice-trainer` | People-practice training & materials | no |
| Referral of a suspected framework fault | A difference that looks like a fault in the framework itself | The Management Team (the frameworks are kept in Talent acquisition) | no |

## Preconditions

1. The Management Team has published its role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`; specification, "Materials used for a vacancy match the published frameworks").
2. One of the entry's starting events has occurred: a framework is published or changed, materials are written or revised, or a team is about to use the materials for a vacancy (entry, "Starts when").

## Guarantees

1. What the materials say about roles and pay matches the published frameworks (scenario "Materials used for a vacancy match the published frameworks").
2. A framework change is carried into the affected training and materials, and each correction is approved (scenario "A change to a framework is carried into the materials").
3. The materials never state a role or a pay rate that the framework does not state; a suspected fault in the framework is referred to the Management Team, not corrected here (scenario "A doubt about the framework goes back to the Management Team").
4. It is not an approval gate on opening a vacancy: nothing in the sources makes alignment a condition of the team's hiring (context-map design rules; entry, open question 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No framework has been published for the role concerned | `bss.not-ready.frameworks-not-published` | The materials state no role or pay rate for it | Takes it to Talent acquisition (Management Team); whether a team may request a role is open there |
| The difference looks like a fault in the framework itself | `bss.declined.framework-fault-referred` | The difference is referred to the Management Team; the materials are not changed to say what the framework does not | Waits for the Management Team's framework; uses the published framework meanwhile |
| *Proposed.* A framework changes while a vacancy is already open | `bss.undecided.framework-change-during-open-vacancy` | The materials are aligned to the changed framework; what happens to the open vacancy is not decided | Raises an open question (entry, open question 3) |

## Rules enforced

- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: guarantees 1 to 3; Business Support applies the frameworks and does not set or reword them.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 1; the Management Team's rule, cited, not restated.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/role-and-pay-framework-alignment` | requires | `mgmt:capability/role-and-pay-frameworks` | There is nothing to align to until the frameworks are published (specification, first scenario) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/hiring-and-interviewing-training` | Stage 3 comes before stage 6; the training entry says alignment corrects the materials where they differ |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/onboarding-and-feedback-materials` | Stage 2 (assessment of the materials affected) before stage 3 (update) of `bss:journey/framework-or-law-change-realignment` (graph note) |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/role-and-pay-framework-alignment` | Both at stage 5 of `bss:journey/external-training-programme-adoption`; no source orders them (graph note) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `bss:capability/vendor-performance-review-guidance` | Stage 5 before stage 6 of `bss:journey/external-training-programme-adoption` (graph note) |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/role-and-pay-framework-alignment` | Feedback on the materials comes before their alignment with the frameworks (People Enablement 6) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `pt:capability/bonus-structure-design` | Stage 1 before stage 2 of `pt:journey/bonus-structure-and-payout` (graph note) |
| `mgmt:capability/common-operating-budget-planning` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 2 before stage 3 (graph note; `pt:catalog/contract/operating-budget-planning`) |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 2 before stage 3 (graph note; Product Team journey map) |
| `mgmt:capability/hr-payroll-system-configuration` | parallel_with | `bss:capability/role-and-pay-framework-alignment` | Both follow publication at stage 7 of `mgmt:journey/role-and-pay-framework-publication`; neither is produced from the other (graph note) |
| `mgmt:capability/internal-corporate-announcements` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 6 before stage 7 of `mgmt:journey/role-and-pay-framework-publication`; mere order (graph note) |

## Links

- Capability entry: [`../capabilities/role-and-pay-framework-alignment.md`](../capabilities/role-and-pay-framework-alignment.md)
- Specification: [`../specifications/role-and-pay-framework-alignment.feature`](../specifications/role-and-pay-framework-alignment.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: none specific; domain map, People-practice training & materials ("aligned with the Management Team's role and pay frameworks").
- Cross-domain contracts it relies on: the link "role & pay frameworks", Into Business Support (Business Support context map, section 4, Management Team). The Management Team owns what is exposed, so that contract is the Management Team's to write; see [`../../../management/knowledge-catalog/capabilities/role-and-pay-frameworks.md`](../../../management/knowledge-catalog/capabilities/role-and-pay-frameworks.md).

## Open questions

1. How People Enablement learns of a framework change: no agreed message (entry, open question 1).
2. Whether the capability is really used at stage 3, where no Business Support role is listed, or the team relies on materials already aligned (entry, open question 2). The answer would change stage 3.
3. What a team does with a vacancy open when a framework changes (entry, open question 3).
4. Outside rules on pay wording in hiring materials (US federal and state, then Canada): no source in the RAG (entry, open question 4).
