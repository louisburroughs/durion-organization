---
id: bss:catalog/contract/goal-and-measure-setting-methods
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/goal-and-measure-setting-methods
graph_nodes: [bss:capability/goal-and-measure-setting-methods]
sources: [bss:catalog/capability/goal-and-measure-setting-methods, bss:catalog/specification/goal-and-measure-setting-methods, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-04, bss4-077)]
---

# Goal and measure-setting methods: capability contract

Promises Product Teams and the Management Team an approved method for choosing their own goals, measures, baselines and targets and for reviewing their own performance against them. It sits in Business analytics methods & training. Business Support sets no goal, measure, baseline or target for anyone.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team wants the method, or that it no longer fits | Business analytics (Product Team; *Proposed:* also Marketing, Sales & customer contracts); Strategy (Management Team; open register mgmt-086) | no | when the method is drafted or revised on a team's need; picking it up needs no request |
| Fit with marketing goals and measures | Whether the drafted method suits marketing goals | Marketing methods & training (candidate role `bss:role/marketing-methods-steward`, same domain) | no | when the method is drafted or revised |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The goal and measure-setting method | The approved method; no goal, measure, baseline or target of any team | Business analytics (Product Team); Strategy (Management Team). Whether it is published through the Analytics method library is open (entry, open question 2) | no |
| *Proposed.* Proposed method awaiting approval | A drafted new or revised method | Analytics methods steward | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking the method up needs no request and no approval (scenario "A team chooses its own goals and measures with the method").
2. *Proposed.* For the method to be provided: the Analytics methods steward has approved it (scenario "A team chooses its own goals and measures with the method"; graph mode, candidate).

## Guarantees

1. A team that picks the method up holds the approved method and chooses its own goals, measures, baselines and targets with it; no team needs an approval to use it (scenario "A team chooses its own goals and measures with the method").
2. Business Support chooses no goal, measure, baseline or target for a team and does not judge the team's performance; the choice stays with the team (scenario "Business Support sets no goal or target for a team").
3. In the strategy cycle the Management Team chooses its own corporate performance measures, baselines and targets with the method (scenario "The Management Team sets its own corporate performance measures with the method").
4. *Proposed.* A draft that is not approved is never provided as the method; the method as last approved stays (scenario "A method that is not approved is not provided").
5. The method is revised only through a new approved release, and retired only by an approved retire mark at a scheduled method library review; a method marked to revise stays as last approved until the revision is approved, and a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (Marketing & Analytics Enablement 4; third open register, P-02, draft). Which capability carries the review marks for this method follows open question 2. No scenario states this yet.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The method is asked for and none has been approved | `bss.not-found.no-goal-and-measure-method-published` | Nothing is presented as the method; no goal or measure is set for the caller | Raises the method need; setting its own goals does not wait on the method |
| *Proposed.* A drafted method is to be relied on and the Analytics methods steward has not approved it | `bss.not-ready.goal-and-measure-method-not-approved` | The method as last approved stays | Takes the draft to approval, or uses the approved method |
| *Proposed.* The Analytics methods steward declines a drafted method | `bss.declined.goal-and-measure-method-draft-not-accepted` | The draft does not stand | Changes the draft and proposes it again |
| Business Support is asked to choose a goal, a measure, a baseline or a target for a team, or to judge its performance | `bss.declined.goals-and-targets-stay-with-team` | The team still holds the method | Chooses its own; may ask for training or for help applying the method |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 2 and 3, error `bss.declined.goals-and-targets-stay-with-team`.
- Business Support steward-survey decision Marketing & Analytics Enablement 4: guarantee 5.
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2; no policy entry states them yet.

## Related capabilities

Edges within `mgmt:journey/corporate-strategy-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/goal-and-measure-setting-methods` | precedes | `mgmt:capability/corporate-performance-measurement` | The method is selected before the Management Team uses it (`bss:journey/management-team-method-support`, stage 2 before stage 4). Not `requires`: no source makes the method a condition of setting corporate performance measures |

No edge to `bss:capability/analytics-method-library` is reported: whether the method is published through the library is open (entry, open question 2).

## Links

- Capability entry: [`../capabilities/goal-and-measure-setting-methods.md`](../capabilities/goal-and-measure-setting-methods.md)
- Specification: [`../specifications/goal-and-measure-setting-methods.feature`](../specifications/goal-and-measure-setting-methods.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-strategy-analytics-methods-training.md`](business-analytics-methods-training-to-strategy-analytics-methods-training.md) (Management Team). The Product Team row has no cross-domain contract yet.

## Open questions

1. Closed: Management's use of the method sits in Strategy (open register mgmt-086; `FINAL-SET.md`).
2. Whether the method is published through the Analytics method library (entry, open question 2).
3. Settled (Marketing & Analytics Enablement 4; second open register, points confirmed, point 16): revision through a new approved release, retirement by an approved mark at the scheduled review (guarantee 5); `bss.undecided.method-revision-or-retirement` is retired. Settled in the third open register (10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050); the review point is once a year from publication, and earlier if usage reports show no use for six months (P-03, bss3-051); the Analytics methods steward proposes and approves the mark for this method (R-04, bss3-072). Settled in the fourth open register (R-04, bss4-077, draft): the Analytics methods steward sets the review date, recording it at publication and bringing it forward when usage reports show six months without use. Still open: which capability marks this method at the review (open question 2).
4. Help with applying the method has no input, output or guarantee here: its boundary is not defined (entry, open question 4).
5. Whether a measure a team chooses must use a common metric definition (entry, open question 5).
6. Which Product Team subdomains the method reaches (entry, open question 6).
