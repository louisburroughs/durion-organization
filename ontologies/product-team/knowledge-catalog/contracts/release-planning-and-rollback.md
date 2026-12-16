---
id: pt:catalog/contract/release-planning-and-rollback
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/release-planning-and-rollback
graph_nodes: [pt:capability/release-planning-and-rollback]
sources:
  - pt:catalog/capability/release-planning-and-rollback
  - pt:catalog/specification/release-planning-and-rollback
  - pt:catalog/contract/release-deployment
  - pt:catalog/contract/incident-response
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/incident-practice-guidance
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-052)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-25)
---

# Release planning and rollback: capability contract

Promises the Product Team, and those who rely on its product running, that no release plan stands before its deployment risk has been accepted, that every planned release has a prepared way back, that a roll-back returns production to that way back with its health checked, and that Customer support is told what a release changes. Written for `pt:journey/product-incident`, stage 4 ("Handling and resolution"); the capability's other journeys were read for inputs and triggers only. It sits in **DevOps** (`pt:subdomain/devops`). Roles are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A release | The changes to go to production | Product engineering (row "Product engineering \| DevOps \| releases") | no | always, for a plan |
| Content and risk assessment | What the release contains and what could go wrong in deploying it | Product engineer (graph contributing edge) | no | always, for a plan |
| Roll-back readiness | Whether the way back can be used, and the health checks after a release or roll-back | Site reliability engineer, SRE (graph contributing edge; same domain) | no | always |
| *Proposed.* The planned work the release carries | Which planned work items the release delivers | Project management (graph edge). Open: no context-map row links Project management with DevOps (open question 4) | no | Open |
| A failed release | That a deployed release has failed | Release deployment, DevOps (same subdomain); Reliability monitoring, SRE (`pt:journey/production-release`, stages 5 and 6) | no | for a roll-back |
| A call for a roll-back during an incident | That the product incident is to be handled by taking a release back | Incident response, SRE (same domain; `pt:journey/product-incident`, stage 4) | no | for a roll-back during an incident |
| *Proposed.* The acceptance of the deployment risk | That the Delivery engineer accepts or declines the plan's deployment risk | Delivery engineer (*Proposed*; graph mode reason) | no | always, before a plan stands |
| The approval of a roll-back | That a roll-back may take effect | During a product incident, the Incident coordinator's decision, carried out by the Delivery engineer (Product Development 1); otherwise the Delivery engineer | no | always, before a roll-back takes effect |
| The pre-release report | The findings gathered for the release: ontology and documentation checks, unanswered support questions (with "no support input" reported as a separate gap) | Catalog stewardship & change control (Product Ontology 10 and 11; needs agreement from `pt-product-ontology` and `pt-customer-experience`) | no | when the release carries a change to the catalog or documentation |
| Release and roll-back practices | A practice the team may use | CI/CD practices & pipeline tooling, Technical Team (graph edge). On the row "DevOps \| pipeline tooling, CI checks and release practice" (Q-126) | no | when the team chooses |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The release plan | The release, its weighed deployment risk, *Proposed:* its accepted risk, and its prepared way back | Release deployment, DevOps (same subdomain) | no |
| Notice of what a release changes | What the release changes, for customer support | Customer support; Support specialist (graph edge). *Proposed:* Open: no context-map row from DevOps (open question 4) | no |
| The roll-back | That production has been returned to the version the way back leads to | DevOps; SRE (row "DevOps \| SRE \| operational signals"); in an incident, Incident response | no |
| Notice of a roll-back | That a release has been rolled back, and whether the meaning it carried is withdrawn | Catalog stewardship & change control (Product Ontology 14): help content reverts with the release, and the catalog reverts only if the meaning is withdrawn | no |
| The periodic delivery-risk input | The deployment risk weighed across the period's releases, as a periodic input to the team's risk report (open register, pt-029). What the report holds is Enterprise risk's policy content and is not fixed here | Project management, for `pt:capability/team-risk-reporting`, on the row "DevOps \| Project management \| Periodic delivery risk (from release planning and rollback), an input to the team's risk report" (open register 2, pt2-017) and the edge `precedes` `pt:capability/team-risk-reporting` (pt2-036) | no |

## Preconditions

1. Before a release plan stands: Product engineering has passed the release to DevOps (scenario "A release plan stands only once the Delivery engineer has accepted its deployment risk"; row "releases").
2. *Proposed.* Before a release plan stands: the Delivery engineer has accepted its deployment risk (same scenario; graph candidate mode; role *Proposed*).
3. Before a roll-back: a way back was prepared for the release (scenario "A roll-back returns production to the prepared way back"; made true by this capability's own plan, guarantee 2).
4. Before a roll-back takes effect: it has been approved (same scenario; graph candidate mode). During a product incident the Incident coordinator decides it and the Delivery engineer carries it out (scenario "During a product incident the Incident coordinator decides the roll-back and the Delivery engineer carries it out"; Product Development 1).

## Guarantees

1. *Proposed.* No release plan stands, and no release is ready for Release deployment from here, before the deployment risk has been accepted; a declined plan does not stand (scenario "A release plan stands only once the Delivery engineer has accepted its deployment risk").
2. Every planned release has a prepared way back to the version running before it, with the Site reliability engineer's view of roll-back readiness, before it is deployed (scenario "Every planned release has a prepared way back before it is deployed").
3. A roll-back returns production to the version the way back leads to, and the Site reliability engineer checks production health after it (scenario "A roll-back returns production to the prepared way back").
4. A roll-back during a product incident is part of the team's own handling; the incident stays with the Incident coordinator until service is restored, and nothing here refers it to the Management Team (same scenario; `pt:catalog/contract/incident-response`, guarantees 1 and 3; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`).
5. Customer support is told what a release changes before it goes to production (scenario "Customer support is told what a release changes"). The hand-over has no context-map row (open question 4).
6. An offered release or roll-back practice is advice the team adopts by choice; the Technical Team plans, deploys and rolls back nothing in the product (scenario "An offered release and roll-back practice is advice the team adopts by choice").
7. It deploys no release; deployment is Release deployment's (`pt:catalog/contract/release-deployment`, guarantee 5; capability entry, Exceptions; no scenario).
8. The pre-release report is an input the team weighs when it plans the release; a finding in it blocks the release only if an approved standard makes that check blocking (scenario "The pre-release report is weighed in the release plan and blocks nothing by itself"; Product Ontology 10 and 11).
9. Catalog stewardship & change control is told of a roll-back and whether the meaning it carried is withdrawn; the catalog reverts only if the meaning is withdrawn (scenario "A roll-back is reported to Catalog stewardship, which reverts the catalog only if the meaning is withdrawn"; Product Ontology 14).
10. The periodic delivery risk joins the team's risk report as an input sent to Project management once the Delivery engineer has approved it; an event keeps its own route; nothing here sends a periodic report to Enterprise risk itself (scenario "Periodic delivery risk is an input to the team's risk report"; open register, pt-029; open register 2, pt2-017 and pt2-036). The team's risk report is quarterly, sent within 15 working days of quarter end by the Work coordinator, and lists delivery risk among its contents; it is never a gate on work, so a late input stops no release (third open register, P-32, mgmt3-076, and R-26 and R-34, 10 December 2026). The input is made for each quarterly report; what else it holds beyond what P-32 names is not set.

It promises nothing about how a higher-risk release is agreed, notice to customers themselves, when a roll-back is chosen over a fix, or the data written by a release that is rolled back (open questions 2, 3 and 6).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A release plan is to stand and its deployment risk has not been accepted (precondition 2) | `pt.not-ready.release-risk-not-accepted` | The plan does not stand; nothing is ready for Release deployment (guarantee 1) | Take the plan to the Delivery engineer |
| *Proposed.* The Delivery engineer declines a release plan | `pt.declined.release-plan-not-accepted` | The plan does not stand | Change the plan or the release and put it forward again |
| *Proposed.* A release plan is looked for and none exists | `pt.not-found.release-plan-not-found` | Nothing is changed | Have the release planned |
| *Proposed.* The release to be planned or rolled back does not exist (precondition 1) | `pt.not-found.release-not-found` (existing) | Nothing is planned or rolled back | Check which release is meant |
| A roll-back is asked for a release with no prepared way back (precondition 3) | `pt.not-ready.no-way-back-prepared` | Nothing is rolled back on an unprepared way back | Handle the failure through Incident response; prepare the way back for later releases |
| A roll-back is to take effect and has not been approved (precondition 4) | `pt.not-ready.roll-back-not-approved` | Production is unchanged by the roll-back | Have the roll-back approved |
| The periodic delivery-risk input is to go to Project management and the Delivery engineer has not approved it | `pt.not-ready.delivery-risk-input-not-approved` (new) | Nothing goes to Project management (guarantee 10) | Take the drafted input to the Delivery engineer |
| *Proposed.* It must be said how a higher-risk release is agreed (who approves a release is settled: the Product engineer, Product Development 7 and 9) | `pt.undecided.release-approval-not-defined` (existing) | No plan stands on an assumed approval | Stop and raise the open question (open question 2) |
| *Proposed.* A deployment has failed and it must be said what state production is in before the roll-back | `pt.undecided.failed-deployment-state` (existing) | Open | Stop and raise the open question |
| *Proposed.* Customers themselves are to be told what a release changes | `pt.undecided.release-notice-to-customers` | Only Customer support is told (guarantee 5) | Stop and raise the open question (open question 3) |
| *Proposed.* Notice of a release is to pass from DevOps to Customer support and no context-map row carries it | `pt.undecided.release-notice-handover-not-agreed` | Open | Stop and raise the open question (open question 4) |
| *Proposed.* The cloud or technology provider the product runs on is unavailable during a roll-back | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | The roll-back is not recorded as done | Try again; a failing product is handled as a product incident |

## Rules enforced

- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantee 4 (an incident that crosses teams is referred through Consensus decisions & escalation, not here).
- Precondition 2 and guarantee 1 rest on the graph's candidate mode; precondition 4 on Product Development 1 and the accepted specification; none on a catalog rule.
- Guarantee 6 rests on the Product Team context map (design principle 2) and the Technical Team's cross-domain contract; guarantee 7 on `pt:catalog/contract/release-deployment`.

## Related capabilities

Edges within `pt:journey/product-incident` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/release-planning-and-rollback` | parallel_with | `pt:capability/incident-response` | Both at stage 4, "Handling and resolution"; a roll-back is part of the team's handling, and no source makes either's output a precondition of the other |
| `pt:capability/release-planning-and-rollback` | precedes | `pt:capability/post-incident-review` | Stage 4 before stage 7; mere order |

Outside that journey (open register 2, pt2-036; in the graph). It is the edge behind stage 7 of `pt:journey/production-release`, "Periodic delivery-risk input to the team's risk report", which uses this capability with the Delivery engineer (approves the input, guarantee 10) and the Work coordinator (receives it for Team risk reporting), in place of Release deployment and Enterprise risk (The Board, 10 December 2026, C-25; Q-135):

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/release-planning-and-rollback` | precedes | `pt:capability/team-risk-reporting` | Guarantee 10: "An input to the team's risk report." (basis FINAL-SET pt-029) |

Not reported: an edge with `tech:capability/incident-practice-guidance` (stage 4); its contract reports none, and a practice is used by choice. An edge with Release deployment (`pt:journey/production-release`, stages 1 and 4) belongs to that journey.

## Links

- Capability entry: [`../capabilities/release-planning-and-rollback.md`](../capabilities/release-planning-and-rollback.md)
- Specification: [`../specifications/release-planning-and-rollback.feature`](../specifications/release-planning-and-rollback.feature)
- Rules: [`cross-team-emergencies-declared-in-enterprise-risk`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (Technical Team owns it). It writes none: notice to Customer support crosses a domain boundary with no context-map row.

## Open questions

Question 1 was for the steward; the rest are parked.

1. Settled on 7 December 2026 (Product Development 1): during a product incident the Incident coordinator decides a roll-back and the Delivery engineer carries it out (precondition 4).
2. How a higher-risk release is agreed (gap, `pt:journey/production-release`, stage 1); whether accepting the deployment risk here is the approval Release deployment needs. Who approves a release is settled: the Product engineer (Product Development 7 and 9); a switch-over release also needs the team's recorded consensus (conflict 14). `pt-product-development` kept `pt.undecided.release-approval-not-defined` open for the higher-risk part (open register 2, confirmation 16).
3. Notice of a release to customers themselves (gap, `pt:journey/production-release`, stage 3).
4. No context-map row carries notice of a release from DevOps to Customer support, or planned work from Project management to DevOps.
5. *Settled (Q-126):* release practice reaches DevOps on the row "pipeline tooling, CI checks and release practice". Product Ontology 10, 11 and 14 add two Product Team hand-overs, the pre-release report in and the notice of a roll-back out, between Catalog stewardship & change control and DevOps; both rows are in the Product Team context map ("Catalog stewardship & change control -> DevOps: The pre-release report", Product Ontology 11; "DevOps -> Catalog stewardship & change control: A rollback, with whether its meaning is withdrawn", Product Ontology 14; checked 10 December 2026, open register 2, pt2-052). Who determines that a meaning is withdrawn is not recorded.
6. When a roll-back is chosen over a fix, and what becomes of data written by a release that is rolled back.
7. What the periodic delivery-risk input holds, and how often it is sent, is Enterprise risk's policy content (mgmt-103); that it comes from here, on the row DevOps -> Project management, is decided (open register 2, pt2-017 and pt2-036), and stage 7 of `pt:journey/production-release` now shows it (C-25). The policy is now set (third open register, P-32, mgmt3-076, 10 December 2026): the team's report is quarterly, within 15 working days of quarter end, lists delivery risk among its contents, and is never a gate on work (guarantee 10). `pt.undecided.delivery-risk-content` retires as agreed in pt3-047 ("retires when that policy is set"); it is still cited by the retired contract `devops-to-enterprise-risk-delivery-risk`, kept as history.
