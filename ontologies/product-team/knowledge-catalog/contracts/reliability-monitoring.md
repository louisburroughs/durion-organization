---
id: pt:catalog/contract/reliability-monitoring
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/reliability-monitoring
graph_nodes: [pt:capability/reliability-monitoring]
sources:
  - pt:catalog/capability/reliability-monitoring
  - pt:catalog/specification/reliability-monitoring
  - pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer
  - pt:catalog/contract/production-infrastructure-operation
  - pt:catalog/contract/key-dependency-tracking
  - pt:catalog/contract/team-vendor-exit-planning
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
---

# Reliability monitoring: capability contract

Promises a Product Team that its running product is observed, that its reliability is measured against the team's own targets and the service levels promised to customers in confirmed register entries, and that a failing or degraded product is detected and the detection is available in SRE for incident handling. It promises Sales & customer contracts that no promised level is changed or kept here. Written for `pt:journey/team-vendor-exit`, stage 1 ("Notice of vendor failure or service end"); the capability's other journeys were read for inputs and triggers only. The capability sits in **SRE** (`pt:subdomain/sre`). The roles named are accepted (approval round 4a); the grouping of inputs and outputs and the names "reliability measurement" and "detection" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Operational signals | How production is running | DevOps (context map, "operational signals"; same domain); Delivery engineer | no. *Proposed:* Open: whether a signal can identify a customer or a person (open question 5) | always |
| *Proposed.* Instrumentation of the product code | What the product itself reports about how it runs | Product engineering; Product engineer (graph edge; same domain) | Open, as above | Open |
| The team's own reliability targets | What the team has set itself for the product's reliability | *Proposed:* Open: where they are set and recorded (open question 2) | no | to measure against them |
| The service levels promised to each customer | The promised service levels in confirmed entries of the contract register | Sales & customer contracts (cross-domain contract `sales-customer-contracts-to-sre-service-levels-promised-to-each-customer`) | *Proposed:* Open: yes where a customer is a person (that contract, Exposed) | to measure against them |
| Reliability and observability practices and tooling | The practices and tooling the team monitors with, including recovery, incident and capacity-planning practice | Reliability & observability practices, Technical Team, on the row renamed "reliability and observability practices & tooling" (Delivery Practices & Tooling 1; row "SRE \| reliability and observability practices & tooling ...") | no | when the team chooses (offered, not binding) |
| *Proposed.* The review | That the accountable role has reviewed recorded measurements | Site reliability engineer | no | afterwards |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Reliability measurements | How reliable the product is against the team's own targets and against the promised service levels | SRE; Site reliability engineer. Read for capacity planning (`pt:catalog/contract/capacity-and-cost-planning`, precondition 1; same domain) | *Proposed:* Open: by customer where measured against a customer's promised level |
| *Proposed:* A detection | That the product is failing or degraded | SRE, for incident handling (Incident response; same subdomain) | no |
| *Proposed.* The recorded review | That the Site reliability engineer has reviewed the measurements | SRE | no |
| The vendor services the product depends on | Which outside vendors' services the running product depends on | Published for the team; read by Purchasing & outside services and Product succession & continuity (Product Development 11; rows "SRE \| Purchasing & outside services" and "SRE \| Product succession & continuity") | no |
| Notice of a vendor's failure | That a detected failure is in a vendor service the product depends on | Purchasing & outside services (Finance) and Product succession & continuity (Product Evolution) (Product Development 11; rows "SRE \| Purchasing & outside services" and "SRE \| Product succession & continuity") | no |
| Whether monitoring is working | That the product's monitoring is in place and working | The go-live readiness check in SRE (same subdomain; Product Development 6) | no |
| Agreed security events | The security events from the product that Security operations & incident response has agreed with the team, forwarded by the team's observability as holder | Security monitoring, Security operations & incident response, Business Support Team (Data Management & Security 1). *Proposed:* Open: which events are agreed. Row "SRE \| Agreed security events, forwarded through the team's observability" | Open (open question 5) |

## Preconditions

1. Operational signals from production are available in SRE (scenario "Reliability is tracked against the team's own targets and the promised service levels"; made true by `pt:capability/production-infrastructure-operation`, guarantee 2).
2. To measure against the team's own targets: the team has set them (same scenario). *Proposed:* Open: where and by which capability (open question 2).
3. To measure against a customer's promised service levels: the contract register holds a confirmed entry for that customer (scenarios "Reliability is tracked against the team's own targets and the promised service levels" and "A service level from an entry that is not confirmed is not monitored against"; made true by `pt:capability/customer-contract-register`).

## Guarantees

1. The running product is observed and its reliability is measured against the team's own targets and against the promised service levels of confirmed register entries; *Proposed:* each measurement is recorded with no approval beforehand ("Reliability is tracked against the team's own targets and the promised service levels"; rests on the candidate mode).
2. *Proposed.* The Site reliability engineer's review happens afterwards and is recorded with the measurements; no measurement is held back for it ("The Site reliability engineer reviews reliability afterwards"; candidate mode and its reason).
3. No promised service level is read from a proposed entry; reliability is still measured against the team's own targets ("A service level from an entry that is not confirmed is not monitored against").
4. A failing or degraded product is detected, and the detection is recorded and available in SRE for incident handling ("A failing or degraded product is detected and the detection is available for incident handling").
5. It handles no incident, changes nothing in production, keeps no record of what was promised, changes no register entry and decides no service credit or refund ("A failing or degraded product is detected and the detection is available for incident handling"; "Reliability monitoring keeps no record of what was promised and decides no service credit").
6. The vendor services the product depends on are published, and a detected failure in one of them is sent as notice to Purchasing & outside services and to Product succession & continuity ("The vendor services the product depends on are published"; "A vendor's failure is noticed to Purchasing & outside services and Product succession & continuity"; Product Development 11).
7. Whether the product's monitoring is working is available to the go-live readiness check; a product does not serve its first customers without working monitoring ("A product does not serve its first customers without working monitoring"; Product Development 6).
8. The security events agreed with Security operations & incident response are forwarded from the product's observability to Security monitoring; watching them is Business Support's, not SRE's ("Agreed security events are forwarded to Security monitoring"; Data Management & Security 1).

It promises nothing about how soon a failure is detected, what the targets are, or to whom measured reliability is reported outside SRE (open questions 2 and 3).

## Error behaviour

`pt.not-found.customer-contract-not-in-register`, `pt.not-ready.register-entry-not-confirmed`, `pt.undecided.register-entry-content` and `pt.provider-unavailable.cloud-or-technology-provider-unavailable` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Reliability is to be measured and no operational signals are available (precondition 1) | `pt.not-ready.operational-signals-not-available` | No measurement is recorded on assumed signals. Open: whether this is itself an incident (open question 6) | Has the Delivery engineer restore the signals |
| *Proposed.* Reliability is to be measured against the team's own targets and none is set (precondition 2) | `pt.not-ready.reliability-targets-not-set` | Nothing is measured against an assumed target; measurement against promised levels is unaffected | Has the team set its targets |
| The register holds no entry for the customer | `pt.not-found.customer-contract-not-in-register` | Nothing is measured against an assumed promise | Checks with the Account executive whether a contract was signed and entered |
| Only a proposed entry exists for the customer (precondition 3) | `pt.not-ready.register-entry-not-confirmed` | No promised level is read from it (guarantee 3) | Waits for the entry to be confirmed |
| *Proposed.* It must be known what a promised service level holds | `pt.undecided.register-entry-content` | Open | Stops and raises the open question (open question 4) |
| *Proposed.* A measurement, a detection or a review is looked for and none is recorded | `pt.not-found.reliability-record-not-found` | Nothing is changed | Checks that monitoring is set up for the product |
| The capability is asked to handle an incident, change production, change a promised level or decide a service credit or refund | `pt.not-permitted.reliability-monitoring-observes-only` | None of it is done here (guarantee 5) | Takes it to where it sits: Incident response (SRE), DevOps, Sales & customer contracts, or Customer success & accounts |
| *Proposed.* The provider the monitoring runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` | No measurement is recorded as made. Open: what the team does meanwhile (open question 6) | Tries again; a failing product is handled as a product incident |
| A product is to serve its first customers and its monitoring is not working (guarantee 7) | `pt.not-ready.go-live-monitoring-not-working` | The product does not serve its first customers | Sets up or repairs the monitoring |
| *Proposed.* Measured reliability against a promised level is to be reported outside SRE and nothing says to whom | `pt.undecided.reliability-report-against-promised-levels` | Nothing is reported on an assumed link | Stops and raises the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 3 and guarantees 3 and 5 (levels are read from the register and kept nowhere else).
- Guarantees 1 and 2 rest on the candidate mode in the graph, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/team-vendor-exit` only. The edges are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/reliability-monitoring` | parallel_with | `pt:capability/key-dependency-tracking` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/reliability-monitoring` | parallel_with | `tech:capability/model-provider-watch` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/reliability-monitoring` | triggers | `pt:capability/team-vendor-exit-planning` | Failure notice of a vendor service the product depends on goes to Purchasing & outside services (decisions-steward-survey, Product Development 11) |

Not reported: `requires` on `pt:capability/production-infrastructure-operation` or `pt:capability/customer-contract-register` (preconditions 1 and 3). Neither is in this journey's stages.

## Links

- Capability entry: [`../capabilities/reliability-monitoring.md`](../capabilities/reliability-monitoring.md)
- Specification: [`../specifications/reliability-monitoring.feature`](../specifications/reliability-monitoring.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Which Product Team subdomain keeps the record of service levels promised to customers?"
- Cross-domain contracts it relies on: [`sales-customer-contracts-to-sre-service-levels-promised-to-each-customer.md`](sales-customer-contracts-to-sre-service-levels-promised-to-each-customer.md). The row "SRE | reliability and observability practices & tooling" is realized by the Technical Team's `tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling`. "DevOps | SRE | operational signals" is inside one domain and has no contract of its own.

## Open questions

Question 1 was for the steward; the rest are parked.

1. **A vendor's failure.** Settled on 7 December 2026 (Product Development 11): Reliability monitoring publishes the vendor services the product depends on and sends failure notice to Purchasing & outside services and Product succession & continuity. The two context-map rows and the `triggers` edge are in place. Needs agreement from `pt-finance` and `pt-product-evolution`.
2. **The team's own targets:** what they are, where they are set and recorded, and how often the review "afterwards" happens.
3. **Whether measured reliability against a promised level is reported outside SRE**, for instance for a service credit.
4. **What a promised service level consists of.**
5. **What operational signals contain** and whether they can identify a customer or a person.
6. **What happens when signals or tooling are not available.**
7. **Where detection ends and incident handling starts.**
