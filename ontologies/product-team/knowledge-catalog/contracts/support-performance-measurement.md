---
id: pt:catalog/contract/support-performance-measurement
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/support-performance-measurement
graph_nodes: [pt:capability/support-performance-measurement]
sources:
  - pt:catalog/capability/support-performance-measurement
  - pt:catalog/specification/support-performance-measurement
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-39)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-27)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-056)
---

# Support performance measurement: capability contract

Promises the Support specialist, the Customer insight steward and Customer feedback & discovery that the handling of support requests and complaints, and customers' satisfaction with it, is measured by the team's own measures from the records held in Customer support, and that satisfaction results are available as customer signals; and that the results are evidence, never a decision on support or the roadmap. Written for `pt:journey/customer-complaint-resolution`, stage 6; the capability's other journeys were read for inputs. It states no law. The name "support performance results" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Customer support requests and their recorded resolutions | What customers asked or complained of, and how and when each request was resolved | Customer support; Support specialist (`pt:catalog/contract/support-request-handling`, guarantee 1) | yes, possibly: a recorded resolution may name the customer contact (Product Team glossary, "Recorded resolution"); held in Customer support | always |
| The measures of support handling and satisfaction | Which measures are taken and the rule that computes each. Set by open register 4, P-39 (The Board, 11 December 2026; draft): five handling measures (time to first response; time to resolution; the share resolved without escalation; the share reopened within 30 days; the number of complaints, reported apart) and one satisfaction measure (the share of customers satisfied, from one optional question asked after a request is resolved), computed monthly from the recorded resolutions. The rule that computes each: open register 5, P-27 (guarantee 6). The team may change the list by consensus | The team's recorded list (P-39); Support specialist keeps it | no | always |
| Customers' satisfaction responses | The answer to the one optional question asked after a request is resolved (P-39) | External party: customers, in the channel the case was handled in (guarantee 8; open register 5, pt5-056) | *Proposed:* Open (open question 2); held only as monthly totals (guarantee 7); never named in a result (P-39) | when a customer answers the optional question |
| *Proposed.* The team's analysis of support data | Analysis of support data made in Business analytics | Business analytics (graph relation). Open: no context-map row (open question 4) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support performance results | Each of the five handling measures for the month, computed by its rule, as totals for the period (P-39) | Support specialist; held in Customer support | no: results are totals and never name a customer contact (P-39) |
| Satisfaction results | The share of customers satisfied for the month, from the one optional question (P-39) | Customer feedback & discovery; Customer insight steward (graph relation "destination of satisfaction results as customer signals"; same domain, shared model) | no: a total; never names a customer contact (P-39) |
| Complaint results | The number of complaints for the month, reported apart from ordinary requests (P-39), each with the remedy chosen or the dispute referral | Support specialist; Customer feedback & discovery, which turns them into needs (steward survey, Customer Experience 5; row "questions & complaints") | no, as totals (P-39). *Proposed:* Open: whether a complaint's remedy or referral, passed on with it, names a customer (open question 2) |

## Preconditions

1. Customer support requests with their recorded resolutions for the period are held in Customer support (Support request handling, guarantee 1; scenario "Handling of support requests and complaints is measured from the recorded resolutions").
2. The team's list of measures is recorded: P-39's five handling measures and one satisfaction measure, or the list as the team has changed it by consensus (same scenario; graph mode reason "computed by rules"; open register 4, P-39, draft).

## Guarantees

1. Each measure is computed by its rule from the support records for the period, with customers' satisfaction with the handling and resolution, and the results are available to the Support specialist for improving support ("Handling of support requests and complaints is measured from the recorded resolutions"; graph description and mode reason).
2. Satisfaction results are available to Customer feedback & discovery as customer signals, for the Customer insight steward ("Satisfaction results reach Customer feedback & discovery as customer signals"; graph relation and contributing edge).
3. Results are never given as a decision on how support changes or on the roadmap, nor as a stated need ("Results inform the team and decide nothing"; `pt:catalog/invariant/consensus-not-voting`; *Designing and reviewing the support service*, stage 5).
4. The measuring stays with the team in Customer support; Business Support's published analytics methods may be used without approval ("The team measures its own support"; `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`).
5. Support requests marked as complaints are reported apart from ordinary requests, each with the remedy chosen or the dispute referral, and are available to Customer feedback & discovery to be turned into needs ("Complaints are reported separately, with their remedy or referral"; steward survey, Customer Experience 5).
6. Each month the five handling measures (time to first response, time to resolution, the share resolved without escalation, the share reopened within 30 days, the number of complaints) and the one satisfaction measure (the share of customers satisfied, from one optional question after resolution) are computed from the recorded resolutions; a change to the list is made only by the team's consensus. Each is computed by this rule: For each calendar month, over the cases recorded resolved in that month: (1) time to first response, from the case being opened to the first reply from a person or an agent, as the median; (2) time to resolution, from opened to recorded resolved, as the median; (3) the share resolved without escalation, the cases never escalated out of Customer support divided by all resolved cases; (4) the share reopened, the cases reopened within the reopen window P-39 names (30 days, figure not sourced) divided by the cases resolved in the month that ends one window earlier; (5) complaints, the count of cases marked as complaints, reported apart; (6) satisfaction, the share of responses that say satisfied. Computed over the whole team. *Proposed:* Not yet set: the satisfaction answer scale, and whether times count business or calendar hours (open register 5, P-27, option A, draft). ("Support is measured monthly by five handling measures and one satisfaction measure"; open register 4, P-39, draft).
7. Every result is a total for the period and never names a customer contact; a satisfaction answer is never tied to a person in a result, and satisfaction responses are held only as monthly totals ("Results are totals and name no customer contact"; P-39; open register 5, pt5-056).
8. The one satisfaction question is asked once per resolved case, when the case is recorded as resolved, in the channel the case was handled in (the support conversation itself, or the e-mail address on the case); no reminder is sent, and no phone call or text message is used (open register 5, pt5-056, draft, **needs evidence**: survey law, pt5-089) (scenario "The satisfaction question is asked once, in the case's own channel").

It promises nothing about measurement against promised service levels, or how long results are kept (open questions 5 and 7).

## Error behaviour

`pt.not-found.support-performance-results-not-found`, `pt.not-ready.support-records-not-available`, `pt.declined.support-measures-are-not-a-decision` and `pt.undecided.support-data-to-business-analytics-handover-not-agreed` are new with this contract and are proposed in the notes. The other codes exist. `pt.undecided.support-measures-undefined` is no longer used here: P-39 sets the measures (open register 4, 11 December 2026); it is for the steward to retire. `pt.undecided.satisfaction-gathering-not-agreed` is no longer raised here: the channel is settled (guarantee 8; open register 5, pt5-056), and the code retires with no replacement (for the steward); if survey law rules out the channel (pt5-089), the code comes back. `pt.undecided.complaint-not-distinguished-from-request` is no longer used here: the steward survey settled it (Customer Experience 5). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Results are looked for, for a measure or a period, and none are recorded | `pt.not-found.support-performance-results-not-found` | Nothing is returned as a result | Checks which measure or period is meant, or has the period measured |
| *Proposed.* Support performance is to be measured for a period and no support requests with recorded resolutions are held for it | `pt.not-ready.support-records-not-available` | Nothing is computed (precondition 1) | Checks the period, or waits until requests are resolved and recorded |
| Results are asked for as a decision on how support changes | `pt.declined.support-measures-are-not-a-decision` | Nothing is decided (guarantee 3) | Takes the change to the team's consensus decision |
| Results are asked for as a stated need for the roadmap | `pt.declined.feedback-is-not-a-stated-need` | It is not given as a need (guarantee 3) | Takes it to Customer need synthesis |
| *Proposed.* A satisfaction result would carry a customer's or a customer contact's details into Customer feedback & discovery | `pt.undecided.customer-feedback-personal-data` | Nothing that names a person is passed on an assumed rule | Stops and raises the open question (open questions 2 and 7) |
| *Proposed.* Support data is to pass from Customer support to Business analytics | `pt.undecided.support-data-to-business-analytics-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (open question 4) |
| *Proposed.* Analysis of support data is to come from Business analytics to Customer support | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing is taken in on an unrecorded link | Stops and raises the open question (open question 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 and its declined errors.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data rows; no requirement is published to Customer support for satisfaction responses.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: results and responses are records the team keeps itself; no period is recorded (open question 7).
- Guarantees 1 and 2 rest on the graph's description, candidate mode and relations; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/customer-complaint-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Support performance measurement | requires | Support request handling (`pt:capability/support-request-handling`) | Precondition 1 holds only because Support request handling recorded the resolutions (its guarantee 1); the complaint is closed at stage 5 before it is measured at stage 6 |
| Support performance measurement | parallel_with | Support issue pattern capture (`pt:capability/support-issue-pattern-capture`) | Both are in stage 6, "Capture of the complaint as a customer signal" (journey map), and each works from the recorded resolutions on its own |

Not reported: an edge with Service credit and refund decisions or Customer dispute referral; no source says a remedy or a referral is measured.

## Links

- Capability entry: [`../capabilities/support-performance-measurement.md`](../capabilities/support-performance-measurement.md)
- Specification: [`../specifications/support-performance-measurement.feature`](../specifications/support-performance-measurement.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. Satisfaction results stay inside the Customer Experience domain, which shares one model; no row carries support data to Business analytics.

## Open questions

1. Settled (open register 4, P-39, The Board, 11 December 2026; draft): five handling measures and one satisfaction measure, computed monthly; results are totals, name no customer contact and decide nothing; the team may change the list by consensus. The exact rule for each measure is settled as draft (open register 5, P-27, option A; guarantee 6): monthly, medians for the two times, over the whole team. Not yet set: the satisfaction answer scale, and whether times count business or calendar hours. The 30-day reopen window stays a figure not sourced. Business Support's analytics methods may be used without approval (guarantee 4).
2. Settled as draft (open register 5, pt5-056): one question per resolved case, once, in the case's own channel, no reminder, monthly totals only (guarantees 7 and 8); `pt.undecided.satisfaction-gathering-not-agreed` retires. Still **needs evidence**: the law on contacting customers for a survey and on keeping their answers is not checked (pt5-089: US federal and state, then Canada; no source in the RAG); if it rules out the channel, the code comes back. No privacy requirement is published for the answers. Whether a complaint's remedy or referral, passed on with the complaint results, names a customer is also open.
3. Settled (steward survey, Customer Experience 5): a complaint is a support request marked as a complaint, reported separately here with its remedy or referral.
4. No context-map row carries support data to Business analytics or analysis back to Customer support.
5. Whether handling is measured against service levels promised to a customer in the contract register (Sales & customer contracts); no row reaches Customer support.
6. Whether the row "questions & complaints" carries satisfaction results, or the domain's shared model is enough.
7. How long results and satisfaction responses are kept.
