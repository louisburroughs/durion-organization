---
id: pt:catalog/capability/reliability-monitoring
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/reliability-monitoring]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/contract/production-infrastructure-operation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
---

# Reliability monitoring

Observing the running product and tracking its reliability against the team's own targets and the service levels promised to customers. In the journey "Exiting or replacing a team vendor" it is one of the places where notice of a vendor's failure is first had (stage 1): the running product shows that it is failing or degraded.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). The domain map gives the subdomain "Site reliability engineering: keeping the product reliable, and handling incidents with Business Support's security operations where security is involved."

The graph relates the capability to three other subdomains:

- **DevOps** (Product Team, same domain): source of operational signals. The context-map row is "DevOps | SRE | operational signals". The domain shares a model ("Release, environment, incident").
- **Sales & customer contracts** (Product Team, Go-to-Market): the record of service levels promised to customers, read in SRE. The context-map row is "Sales & customer contracts | SRE | Service levels promised to each customer"; its cross-domain contract is `pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer`.
- **Reliability & observability practices** (Technical Team): source of observability practices and tooling. The context-map row is "SRE | observability practices & tooling | Into the Product Team"; it is to become "reliability and observability practices & tooling", carrying recovery, incident and capacity-planning practice as well (Delivery Practices & Tooling 1). Decided (open register, tech-074; confirmed 9 December 2026): the Technical end is Reliability & observability practices and the Product Team end is SRE only, renamed and made two-way; DevOps has no end of this row and uses the "pipeline tooling, CI checks" row, and the route by which DevOps capacity planning reaches the practices (through the SRE row and that row) is to be stated in both context maps. The Technical Team runs nothing for the team (Product Team context map, section 4).
- **Security operations & incident response** (Business Support Team): the product's observability forwards the security events agreed with it to Security monitoring (Data Management & Security 1).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): operational signals from production infrastructure. Product engineer (`pt:role/product-engineer`): instrumentation of the product code.
- **Named on the vendor-exit stage, without a graph edge to the capability:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) and Model provider watcher (`tech:role/model-provider-watcher`, Technical Team).

## How it is done

Candidate, from the graph:

- **Mode:** AI-autonomous, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Telemetry and alert rules run continuously with AI triaging signals; a role reviews reliability against targets afterwards."

## Starts when

Monitoring has no single start while the product is in service. Drawn from the journeys that use it (candidates):

- Production is established and monitoring is set up for it (`pt:journey/production-environment-establishment`, stage 3).
- A release has reached production (`pt:journey/production-release`, stage 5).
- The product is failing or degraded and monitoring detects it (`pt:journey/product-incident`, stage 1; `pt:journey/defect-resolution`, stage 1).
- A team vendor's service the product depends on fails (`pt:journey/team-vendor-exit`, stage 1). The vendor services the product depends on are published here, so a failure is recognised against them (Product Development 11).

## Ends when

Monitoring has no end while the product is in service. A single use ends when:

- Reliability has been measured against the team's own targets and the promised service levels, and the measurement is recorded for the Site reliability engineer to review afterwards.
- A failing or degraded product has been detected and the detection is available in SRE for incident handling. Handling the incident is Incident response, not this capability.

## Exceptions

Settled by a recorded decision or a catalog entry:

- **Promised service levels are read, not kept, here.** Sales & customer contracts keeps the record as part of the contract register; SRE reads from it (Decisions from review, "Which Product Team subdomain keeps the record of service levels promised to customers?"; [the team keeps its customer contract register](../policies/team-keeps-its-customer-contract-register.md)).
- **Only a confirmed register entry counts.** A proposed entry is not what was promised (cross-domain contract, Permitted interactions and Error behaviour).
- **Service credits and refunds are not decided here.** They are decided in Customer success & accounts (domain map, Customer success & accounts).
- **The tooling is the team's to run.** The Technical Team supplies observability practices and tooling and runs nothing.
- **Vendor dependencies and failures.** Reliability monitoring publishes the vendor services the product depends on and sends failure notice to Purchasing & outside services and Product succession & continuity (decided 7 December 2026, Product Development 11; needs agreement from `pt-finance` and `pt-product-evolution`).
- **Working monitoring before first customers.** The go-live readiness check in SRE requires working monitoring (Product Development 6).

Not settled; each is an open question:

- The team has set no reliability targets of its own.
- Operational signals are not available, or the observability tooling is not.
- Whether measured reliability against a promised level is reported to anyone outside SRE.

## Rules it depends on

- [The team keeps its customer contract register](../policies/team-keeps-its-customer-contract-register.md) (`pt`): the promised service levels are read from the register.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The Technical Team runs nothing for the team" (Product Team context map, section 4).
- Business Support's security and privacy policies are constraints the team accepts as they are (context-map design principle 3). Whether a signal can identify a customer or a person is not recorded (`pt:catalog/contract/production-infrastructure-operation`, Outputs).

No rule is recorded for what the team's own reliability targets are, who sets them or how often reliability is reviewed (open question 2).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/team-vendor-exit`, Exiting or replacing a team vendor | 1, Notice of vendor failure or service end |
| `pt:journey/product-incident`, Handling a product incident | 1, Detection of the incident |
| `pt:journey/defect-resolution` | 1 |
| `pt:journey/production-release` | 5 |
| `pt:journey/reliability-review` | 2, 3 and 4 |
| `pt:journey/capacity-and-cost-cycle` | 1 |
| `pt:journey/production-environment-establishment` | 3 |
| `pt:journey/product-health-and-continuity-review` | 1 |

Only the first was examined in full for this draft; the others were read for triggers.

## Specification

[`../specifications/reliability-monitoring.feature`](../specifications/reliability-monitoring.feature)

## Contract

[`../contracts/reliability-monitoring.md`](../contracts/reliability-monitoring.md) (draft)

## Open questions

1. **A vendor's failure.** How a detected failure or degradation is recognised as a team vendor's, and how the notice passes from SRE to Purchasing & outside services (where Team vendor exit planning sits) and to Key dependency tracking. Settled on 7 December 2026 (Product Development 11): the vendor services are published and failure notice goes to Purchasing & outside services and Product succession & continuity. The context-map rows are still to be added.
2. **The team's own targets.** What they are, where they are set and recorded, and how often the Site reliability engineer reviews reliability "afterwards". The graph's mode reason is the only source.
3. **Whether anything flows back** from SRE to Sales & customer contracts or Customer success & accounts: measured reliability against a promised level, which a service credit would rest on (cross-domain contract, open question 1). Needs agreement from `pt-go-to-market` and `pt-customer-experience`.
4. **What a promised service level consists of** is not defined (cross-domain contract, open question 2).
5. **What operational signals contain**, and whether a signal can identify a customer or a person. The personal-data flag is not reviewed. Needs agreement from `bss-data-management-security`.
6. **What happens when signals or tooling are not available**: whether that is itself an incident.
7. **The line with Incident response and Incident intake and reporting**: where detection ends and handling starts is drawn here at "the detection is available in SRE", which is *Proposed*.
