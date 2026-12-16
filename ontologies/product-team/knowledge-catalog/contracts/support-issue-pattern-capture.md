---
id: pt:catalog/contract/support-issue-pattern-capture
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/support-issue-pattern-capture
graph_nodes: [pt:capability/support-issue-pattern-capture]
sources:
  - pt:catalog/capability/support-issue-pattern-capture
  - pt:catalog/specification/support-issue-pattern-capture
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/bundle-indexing-and-competency-testing
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-062)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-055)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-61, P-67)
---

# Support issue pattern capture: capability contract

Promises Customer feedback & discovery, the Customer insight steward and the Support specialist that questions and complaints which recur across customer support requests are recorded as support issue patterns, with how often they recur and where they were seen, and that a recurring question support could not answer from the approved catalog is marked as such; and that a pattern is evidence, never a stated need, a roadmap decision or a rule. Written for `pt:journey/pre-release-ontology-check`, stage 5; the capability's other journeys were read for inputs. It states no law. The name "support issue pattern", what a pattern holds and the marking of unanswered questions are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Customer support requests and their recorded resolutions | What customers asked or complained of, and how each request was resolved | Customer support; Support specialist (`pt:catalog/contract/support-request-handling`) | yes, possibly: a recorded resolution may name the customer contact (Product Team glossary, "Recorded resolution"); held in Customer support | always |
| Whether a request was answered from the approved catalog | For a question, whether Customer support could answer it from the approved catalog | Customer support (context map, row "grounded answers") | no | when a question was asked |
| *Proposed.* The form of recorded patterns | How patterns are to be recorded for analysis in feedback and discovery | Customer insight steward (graph contributing edge, "Agreement on the form of recorded patterns") | no | Open: no form is recorded (open question 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support issue patterns | Each recurring question or complaint, how often it recurs and the requests it was seen in | Customer feedback & discovery; Customer insight steward (context map, section 1, "questions & complaints"; same domain) | *Proposed:* Open (open question 2); held in Customer support |
| Recurring questions not answered from the approved catalog | The patterns marked as questions support could not answer from the approved catalog | Customer feedback & discovery (as above). Also Catalog stewardship & change control, as support gaps for the pre-release report that it gathers for Release planning (steward survey, Product Ontology 11), on the row "Customer support → Catalog stewardship & change control: Recurring questions the approved catalog does not answer, and suspected catalog errors" (Product Ontology 11; widened, open register 4, pt4-062). No cross-domain contract or event is written for that row. *Proposed:* Open: competency testing's use of them (open question 1) | *Proposed:* Open (open question 2) |
| Suspected catalog errors | A meaning support found wrong in the approved catalog, seen in recurring questions or complaints | Catalog stewardship & change control, on the same row, widened (open register 4, pt4-062), sent by `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error` (*Proposal*; open register 5, pt5-055) and received by `pt:operation/rule-correctness-review/request-rule-review` as a signal (its guarantee 9, P-61); it starts *Correcting a wrong catalog entry* (`pt:capability/rule-correctness-review`) | no: de-identified before it is sent (guarantee 6; P-67) |

## Preconditions

1. Customer support requests with their recorded resolutions are held in Customer support (Support request handling; scenario "Recurring questions and complaints are recorded as patterns for feedback and discovery").
2. For stage 5 of `pt:journey/pre-release-ontology-check`: a release of the product is being prepared (journey trigger; scenario "A recurring question support could not answer from the approved catalog is marked as a gap").

## Guarantees

1. A question or complaint that recurs across customer support requests is recorded as a support issue pattern, with how often it recurs and the requests it was seen in, and is available to Customer feedback & discovery ("Recurring questions and complaints are recorded as patterns for feedback and discovery"; graph description; context-map row "questions & complaints").
2. *Proposed.* Patterns are recorded without a person approving each one first, and are open to review in Customer feedback & discovery ("Patterns are recorded without waiting for a person"; graph mode reason). Which role reviews, and when, is Open (open question 3).
3. *Proposed.* A recurring question that Customer support could not answer from the approved catalog is marked as such in its pattern ("A recurring question support could not answer from the approved catalog is marked as a gap"; guide 8, step 21, point 6).
4. A pattern is never given as an answer to a customer, a change to the catalog, a stated need or a decision on the roadmap ("A pattern is evidence, not a stated need, a decision or a rule"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`; `pt:catalog/invariant/consensus-not-voting`).
5. A recurring question that Customer support could not answer from the approved catalog is sent to Catalog stewardship & change control as a gap, for the one pre-release report it gathers for Release planning ("A recurring unanswered question is sent as a gap for the pre-release report"; steward survey, Product Ontology 11). Reporting that no support input was received is Catalog stewardship & change control's, as a separate gap.
6. A suspected catalog error is sent to Catalog stewardship & change control, citing the approved entry, the question and the answer given, with names, contacts and account ids removed, so that the entry is selected for a rule correctness review as a signal; sending it changes no entry and judges nothing ("A suspected catalog error is sent de-identified as a signal for review"; open register 5, pt5-055, option B; third open register, P-67 and P-61, `status: draft`).

It promises nothing about how patterns reach competency testing, whether a pattern may name a person, what counts as recurring, or how long patterns are kept (open questions 1, 2, 5 and 7).

## Error behaviour

`pt.not-found.support-issue-pattern-not-found` and `pt.undecided.pattern-form-not-agreed` are new with this contract and are proposed in the notes. The other codes exist. `pt.undecided.support-patterns-to-catalog-handover-not-agreed` is no longer raised here: the row to Catalog stewardship & change control is widened to carry suspected catalog errors, and the code retires with no replacement (open register 4, pt4-062). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A pattern is looked for, for a question, a complaint or a period, and none is recorded | `pt.not-found.support-issue-pattern-not-found` | Nothing is returned as a pattern | Checks whether the requests are held in Customer support |
| A pattern is asked for as a stated need for the roadmap | `pt.declined.feedback-is-not-a-stated-need` | It is not given as a need (guarantee 4) | Takes it to Customer need synthesis |
| A pattern is asked for as a decision on the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 4) | Takes it to the team's consensus decision |
| *Proposed.* Patterns are to be recorded and no form has been agreed with the Customer insight steward | `pt.undecided.pattern-form-not-agreed` | Open: nothing is recorded in an assumed form | Stops and raises the open question (open question 4) |
| *Proposed.* A pattern would carry a customer's or a customer contact's details | `pt.undecided.customer-feedback-personal-data` | Nothing that names a person is added to a pattern on an assumed rule | Stops and raises the open question (open questions 2 and 7) |
| A suspected catalog error is to be sent and its question or answer still holds a customer's or a customer contact's details | `pt.not-ready.rule-review-evidence-not-de-identified` | Nothing is sent (guarantee 6) | Removes names, contacts and account ids, then sends it (P-67) |
| *Proposed.* An unanswered question in a pattern that may carry a customer's details is to become a competency question | `pt.undecided.customer-details-in-competency-questions` | It is not offered on an assumption | Stops and raises the open question with Data Management & Security (open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4 (a pattern decides nothing on the roadmap).
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 4 (a pattern changes no meaning).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data rows; no requirement is published to Customer support for patterns.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: patterns are records the team keeps itself; no period is recorded (open question 7).
- Guarantees 1 to 3 rest on the graph's description and candidate mode and on guide 8; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/pre-release-ontology-check` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Support issue pattern capture | parallel_with | Bundle indexing and competency testing (`pt:capability/bundle-indexing-and-competency-testing`) | Both are in stage 5, "Testing of competency questions" (journey map). No stronger edge is reported: the graph makes Customer support the source of unanswered questions for competency testing, but no context-map row carries them (open question 1) |

## Links

- Capability entry: [`../capabilities/support-issue-pattern-capture.md`](../capabilities/support-issue-pattern-capture.md)
- Specification: [`../specifications/support-issue-pattern-capture.feature`](../specifications/support-issue-pattern-capture.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. The row "questions & complaints" runs inside the Customer Experience domain, which shares one model. The row to Catalog stewardship & change control (Product Ontology 11, widened by pt4-062) carries recurring unanswered questions and suspected catalog errors; no cross-domain contract is written for it.

## Open questions

1. Settled as to what goes (steward survey, Product Ontology 11): a recurring unanswered question is sent to Catalog stewardship & change control as a gap for the pre-release report (guarantee 5). The row that carries it is drawn ("Customer support → Catalog stewardship & change control: Recurring questions the approved catalog does not answer"). Settled (open register 4, pt4-062, option b): the row is widened to "Recurring questions the approved catalog does not answer, and suspected catalog errors", so a suspected catalog error reaches that subdomain on it (*Correcting a wrong catalog entry*, stage 1), and `pt.undecided.support-patterns-to-catalog-handover-not-agreed` retires with no replacement. Still open: how competency testing uses the questions. A suspected catalog error is sent on that row by `issue-suspected-catalog-error` (open register 5, pt5-055; guarantee 6).
2. Settled for suspected catalog errors (open register 5, pt5-055, option B): they are sent by `issue-suspected-catalog-error`, de-identified as P-67 says (guarantee 6). Still open: whether a pattern, or an unanswered question taken from it, may carry a customer's or a customer contact's details. No privacy requirement is published and no law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).
3. Which role reviews the recorded patterns in Customer feedback & discovery, and when; the mode reason names no role.
4. The form of recorded patterns, which the Customer insight steward agrees; none is recorded.
5. What counts as recurring; no threshold or period is recorded.
6. Whether pattern capture replaces or adds to Support request handling's hand-over of questions and complaints (its guarantee 6).
7. How long patterns are kept.
