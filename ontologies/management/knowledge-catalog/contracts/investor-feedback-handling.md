---
id: mgmt:catalog/contract/investor-feedback-handling
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/investor-feedback-handling
graph_nodes: [mgmt:capability/investor-feedback-handling]
sources:
  - mgmt:catalog/capability/investor-feedback-handling
  - mgmt:catalog/specification/investor-feedback-handling
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback
---

# Investor feedback handling: capability contract

Promises Strategy that the feedback investors and shareholders have given reaches it, in a form the accountable role holder stands behind; and promises the corporation that gathering feedback tells investors nothing beyond the disclosure policy and commits the strategy to nothing. Written for `mgmt:journey/corporate-strategy-cycle`, stage 2.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Feedback from an investor or shareholder | What the investor said, as given (context map, section 3: "Reports, votes, feedback") | External party: existing investors and shareholders, through Existing investor relations | yes, flagged: an investor may be a person and feedback as given can be traced to who gave it; held in Existing investor relations | always |
| The disclosure policy | What may be said to investors (context map: "Disclosure policy") | Governance (Strategy & Governance) | no | whenever an investor is spoken to |
| The wish to have investor feedback for the strategy | That the strategy is being renewed or questioned; an input fact, not a request that is approved | Strategy (investor feedback intake); Chief executive officer | no | when Strategy asks |
| *Proposed.* The confirmation of a summary | That the role holder stands behind the summary as the investors' feedback | Investor relations officer | no | always, before a summary is passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Investor feedback | What investors and shareholders expect and have said, to inform the strategy (context map: "Investor feedback"). Open: attributed to an investor, or themes only (entry, open question 1) | Strategy (Strategy & Governance) | Open; flagged yes until decided |
| The feedback as gathered | The record of what was given, with the investor record | Existing investor relations (held there) | yes |

## Preconditions

1. An investor or shareholder has given feedback to the Investor relations officer (specification, "Feedback gathered from investors and shareholders reaches Strategy", Given).
2. A disclosure policy is in force for what is said to the investor while feedback is gathered (`mgmt:capability/disclosure-policy`; specification, "Nothing is said to investors beyond the disclosure policy while feedback is gathered", Given).
3. *Proposed.* The Investor relations officer has confirmed what is to be passed on (specification, "A summary is passed on only when the Investor relations officer stands behind it"; rests on the capability's candidate mode).

## Guarantees

1. Feedback that has been gathered (*Proposed:* and confirmed) reaches Strategy ("Feedback gathered from investors and shareholders reaches Strategy").
2. *Proposed.* A summary the Investor relations officer has not confirmed is never passed on as the investors' feedback ("A summary is passed on only when the Investor relations officer stands behind it").
3. Gathering and passing on feedback sets no theme or goal and promises an investor nothing about the strategy; the themes and goals are set in Strategy ("Passing feedback on decides nothing about the strategy").
4. An investor is told nothing in the exchange that the disclosure policy does not allow ("Nothing is said to investors beyond the disclosure policy while feedback is gathered").
5. *Proposed.* Nothing is passed to Strategy that names an investor until it is decided whether feedback is attributed: the hand-over stops on that point when attribution is asked for (entry, open question 1; no scenario).

## Error behaviour

No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Strategy asks for investor feedback and none has been gathered | `mgmt.not-found.investor-feedback-not-gathered` | Nothing is given as the investors' feedback | Waits, or asks that feedback be gathered; how and from whom is open (entry, open question 5) |
| *Proposed.* Feedback is to be passed on and the role holder has not confirmed it | `mgmt.not-ready.investor-feedback-not-confirmed` | Nothing is passed on (guarantee 2) | Takes the summary to the Investor relations officer |
| *Proposed.* An investor is to be spoken to and no disclosure policy is in force | `mgmt.not-found.disclosure-policy-not-in-force` (existing) | Open: what may be said meanwhile (disclosure policy entry) | Stops; raises it with Governance |
| Something is to be said to an investor that the disclosure policy does not allow | `mgmt.not-permitted.information-beyond-disclosure-policy-in-feedback-exchange` | It is not said (guarantee 4) | Takes the material through the disclosure gate, or leaves it out |
| *Proposed.* It is asked that feedback be passed on naming the investor who gave it | `mgmt.undecided.investor-feedback-attribution` | Nothing naming an investor is passed on (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Feedback is not about strategy (a complaint, one product, a request for information) | `mgmt.undecided.investor-feedback-outside-strategy` | It is kept in Existing investor relations and not sent over an unrecorded link | Stops and raises the open question (entry, open question 2) |
| A commitment about the strategy is asked for in the exchange | `mgmt.not-permitted.strategy-commitment-in-feedback-exchange` | No commitment is made (guarantee 3) | Passes the point on as feedback |
| *Proposed.* It is asked what an investor is told about what became of the feedback | `mgmt.undecided.reply-to-investor-feedback` | Open | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 2 and guarantee 4.
- Management domain map, Strategy row ("informed by investors") and context map, Existing investor relations to Strategy (no catalog entry): guarantees 1 and 3.
- *Proposed.* The capability's candidate mode (graph: "Investors give frank feedback to a person they know; AI summarises it and passes the themes on"): precondition 3 and guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Setting and renewing the corporate strategy* (`mgmt:journey/corporate-strategy-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investor feedback handling | triggers | Investor feedback intake (`mgmt:capability/investor-feedback-intake`) | The feedback passed on over the context-map row "Investor feedback" is what intake takes into the strategy (stage 2; the journey names this capability as where it comes from). How the two divide the work is open (entry, open question 4) |
| Investor feedback handling | precedes | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Order only: stage 2 comes before stage 5. Feedback informs the themes and does not set them (guarantee 3) |

## Links

- Capability entry: [`../capabilities/investor-feedback-handling.md`](../capabilities/investor-feedback-handling.md)
- Specification: [`../specifications/investor-feedback-handling.feature`](../specifications/investor-feedback-handling.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"
- Cross-domain contracts it relies on: [`existing-investor-relations-to-strategy-investor-feedback`](existing-investor-relations-to-strategy-investor-feedback.md) (written with this contract); [`governance-to-existing-investor-relations-disclosure-policy`](governance-to-existing-investor-relations-disclosure-policy.md) (Governance's).

## Open questions

1. Attribution (entry, open question 1): the personal-data cell of the output and guarantee 5 wait on it.
2. Feedback that is not about strategy (entry, open question 2).
3. A reply to the investor (entry, open question 3): no output goes back to the external party.
4. The split with Strategy's investor feedback intake (entry, open question 4): the edge is reported as `triggers`; if Strategy may hear investors directly, intake does not depend on this capability alone.
5. How feedback is gathered and how often (entry, open question 5): precondition 1 takes it as given.
6. What the summary may leave out (entry, open question 7).
