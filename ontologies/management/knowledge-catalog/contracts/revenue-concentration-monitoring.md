---
id: mgmt:catalog/contract/revenue-concentration-monitoring
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/revenue-concentration-monitoring
graph_nodes: [mgmt:capability/revenue-concentration-monitoring]
sources:
  - mgmt:catalog/capability/revenue-concentration-monitoring
  - mgmt:catalog/specification/revenue-concentration-monitoring
  - mgmt:catalog/contract/enterprise-risk-register
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Revenue concentration monitoring: capability contract

Promises the rest of Enterprise risk that the exposure from dependence on large clients and key accounts is measured by rule, against thresholds a role owns, and fed into the enterprise risk register; and promises Product Teams and Finance that measuring changes nothing they own. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Revenue data | Revenue by customer account for a period. *Proposed:* Open: its source and the link that carries it (entry, open question 2) | *Proposed:* Open | *Proposed:* Open; flagged yes until decided: a customer may be a person (entry, open question 3) | always |
| The thresholds and rules | What counts as a large client or key account, how dependence is measured and at what level it is an exposure. *Proposed:* Open: none recorded | Enterprise risk officer | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Revenue concentration exposure | The exposure created by dependence on large clients and key accounts, in Enterprise risk's terms | Enterprise risk (`mgmt:capability/enterprise-risk-register`) | *Proposed:* Open; flagged yes until it is decided whether the measure names a customer |
| *Proposed.* The thresholds and rules in force | What the measure was made against | Enterprise risk | no |

## Preconditions

1. The Enterprise risk officer has set the thresholds and rules (scenario "Dependence on large clients and key accounts is measured and fed into the enterprise risk picture"; graph mode reason). None is recorded today, so measuring stops on `mgmt.undecided.concentration-thresholds-not-set`.
2. The revenue data for the period is available (same scenario). Its source is open, so measuring stops on `mgmt.undecided.revenue-data-source-for-concentration`.

## Guarantees

1. The exposure from dependence on large clients and key accounts is measured, and it is fed into the enterprise risk register ("Dependence on large clients and key accounts is measured and fed into the enterprise risk picture").
2. *Proposed.* The measure is made by rule: the same revenue data and the same thresholds give the same exposure ("The same revenue data and thresholds give the same exposure").
3. Measuring changes no customer contract, price or account relationship, and no record in the books or the billing service; the customer relationship stays with the Product Team that holds it ("Measuring concentration changes nothing for the customer or the team").
4. *Proposed.* The measure decides nothing about the exposure: assessing and treating it sit in risk assessment and treatment (entry, Exceptions).

## Error behaviour

All codes are new in this run and are reported for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No thresholds or rules are set, or what counts as a large client or key account is not defined | `mgmt.undecided.concentration-thresholds-not-set` | No exposure is stated against an assumed threshold | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The source of revenue by customer, or the link that carries it, is needed and not agreed | `mgmt.undecided.revenue-data-source-for-concentration` | Nothing is measured from an assumed source | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The revenue data for the period asked about is not available | `mgmt.not-ready.revenue-data-for-concentration-not-available` | No measure is made for that period. *Proposed shape:* no scenario covers it | Asks again when the data is available |
| A measure is asked for and none has been made for the period | `mgmt.not-found.concentration-measure-not-found` | The absence is not a finding that there is no concentration | Has the measure made |
| *Proposed.* It must be known whether a measure may name a customer, or who may read it | `mgmt.undecided.customer-named-in-concentration-measure` | Nothing that names a customer is passed on an assumption | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- Context map, section 3, External parties (Large clients & key accounts to Enterprise risk, "Revenue concentration risk"; anti-corruption layer; no catalog entry): guarantees 1 and 3.
- Graph mode (deterministic; a role owns the thresholds and the rules; candidate): precondition 1 and guarantee 2.

## Related capabilities

Only edges to capabilities of `mgmt:journey/portfolio-review-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Revenue concentration monitoring | triggers | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | The exposure is fed into the enterprise risk picture (graph description; guarantee 1) |

No edge is reported to `mgmt:capability/investment-case-management` (stage 3): no source says the exposure reaches the portfolio review other than through the register. No edge is reported to `bss:capability/product-p-l-reporting` (stage 1): no source makes it the source of the revenue data.

## Links

- Capability entry: [`../capabilities/revenue-concentration-monitoring.md`](../capabilities/revenue-concentration-monitoring.md)
- Specification: [`../specifications/revenue-concentration-monitoring.feature`](../specifications/revenue-concentration-monitoring.feature)
- Rules: none in the catalog; see Rules enforced.
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. Large clients and key accounts are an external party, not a domain; the feed to the register stays inside Enterprise risk.

## Open questions

1. The thresholds and rules (entry, open question 1); until then precondition 1 cannot hold.
2. The source of the revenue data and the link that carries it (entry, open question 2); until then precondition 2 cannot hold.
3. Whether a measure names a customer, and who may read it (entry, open question 3).
4. How often the measure is made and what starts it (entry, open question 5).
5. Whether the capability is confirmed, since the graph marks it a proposal (entry, open question 7).
