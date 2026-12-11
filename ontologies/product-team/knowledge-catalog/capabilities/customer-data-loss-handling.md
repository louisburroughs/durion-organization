---
id: pt:catalog/capability/customer-data-loss-handling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-data-loss-handling]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-handles-customer-data-loss-without-a-breach
  - pt:catalog/contract/backup-and-restore-operation
  - bss:catalog/contract/data-loss-recovery-support
  - mgmt:catalog/contract/enterprise-risk-register
---

# Customer data loss handling

Handling customer data that is lost or corrupted inside the product without a security breach: establishing what was affected, recovering it, and reporting the actions taken to the Management Team's Enterprise risk (graph description).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to five other subdomains:

- **DevOps** (same domain, which shares a model): restoration of the data from backup, in [Backup and restore operation](backup-and-restore-operation.md).
- **Customer support** (Product Team, Customer Experience): keeping affected customers informed. No context-map row carries it from SRE (open question 3).
- **Enterprise risk** (Management Team): destination of the report of the actions taken. Carried by the row "SRE | Report of actions taken after customer data is lost or corrupted without a security breach | Out to the Management Team" and its [cross-domain contract](../contracts/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md), which this team owns.
- **Data governance & stewardship** (Business Support Team): lead of Business Support's help with the loss (row "SRE | Help when customer data is lost or corrupted without a security breach | Into the Product Team").
- **Privacy & data protection** (Business Support Team): participation when personal data is involved (row "SRE | Help with a non-breach data loss when personal data is involved | Into the Product Team").

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Delivery engineer (restoration of the data from backup); Support specialist (updates to affected customers); Incident coordinator (coordination and reporting of the actions taken).
- **Named on journey stages, without a graph edge to the capability:** Data steward, Business Support Team (`mgmt:journey/customer-data-loss-risk-report`, stage 1); Enterprise risk officer, Management Team (same journey, stage 2; `pt:journey/customer-data-loss`, stage 6); Customer success partner (`bss:journey/non-breach-customer-data-loss`, stage 6).

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "AI helps establish what was affected and recover it; a person is accountable for the findings and the report to Enterprise risk."

## Starts when

Customer data in the product is found lost or corrupted (`pt:journey/customer-data-loss`, trigger), usually out of a product incident (same journey, "Comes from: Handling a product incident") or from customer reports (`pt:journey/incident-customer-communication`, stage 2, "Identification of affected customers").

## Ends when

The data is recovered as far as possible, affected customers are informed, and the actions taken are reported to Enterprise risk (`pt:journey/customer-data-loss`, outcome; `mgmt:journey/customer-data-loss-risk-report`, stage 2, "Report of the actions taken to Enterprise risk"). A review and prevention follow in [Post-incident review](post-incident-review.md) (`pt:journey/customer-data-loss`, stage 7).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The loss is the team's, with Business Support.** Data governance & stewardship leads Business Support's help; Privacy & data protection joins when personal data is involved ([the team handles customer data lost or corrupted without a security breach](../policies/team-handles-customer-data-loss-without-a-breach.md), points 1 and 2). Business Support restores nothing; the team restores the data (`bss:catalog/contract/data-loss-recovery-support`, guarantee 2).
- **The report goes to Enterprise risk** (same policy, point 3). Recording it there decides nothing about what the team did (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 7).
- **A restore overwrites production data only on approval** in Backup and restore operation (`pt:catalog/contract/backup-and-restore-operation`, guarantee 2).
- **Legal holds reach customer data inside a product and its backups** ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).

Not settled; each is an open question:

- A security cause is found behind the loss. Business Support's help then passes the case to Security operations & incident response (`bss:catalog/contract/data-loss-recovery-support`, guarantee 4), and the case moves to Incident response with Security operations; a first report already sent to Enterprise risk stands (third open register, pt3-047, 10 December 2026; open question 2).
- Whether affected customers must be told, and on what terms (gap, `mgmt:journey/customer-data-loss-risk-report`, stage 3; depends on the customer contracts and on the US states, and if relevant Canadian provinces, involved, which are not listed).
- What the report contains, when it is sent and whether it may identify a customer (open question 1).
- Who approves a restore when SRE leads recovery (`pt.undecided.restore-approver-in-incident`).
- A loss that crosses teams is escalated to an emergency (`mgmt:journey/customer-data-loss-risk-report`, stage 5); how it is referred is the same open question as for any incident ([Incident response](incident-response.md), open question 3).

## Rules it depends on

- [The team handles customer data lost or corrupted without a security breach, with Business Support, and reports its actions to Enterprise risk](../policies/team-handles-customer-data-loss-without-a-breach.md) (`pt`, application policy, draft; written in this run from three Decisions from review rows).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, draft).
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (`bss`, draft): applies instead once a breach is involved.

That a person is accountable for the findings and the report rests on the graph's mode reason, not on a catalog rule.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/customer-data-loss-risk-report`, Receiving a report of customer data loss without a security breach | 1, Handling of the loss inside the Product Team; 2, Report of the actions taken to Enterprise risk |
| `pt:journey/customer-data-loss`, Handling customer data loss without a breach | 1, Establishment of what was affected; 6, Report of the actions taken to Enterprise risk |
| `pt:journey/incident-customer-communication` | 2, Identification of affected customers |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/non-breach-customer-data-loss` (1, Report of the loss by the Product Team; 5, Restoration of the data; 6, Notice to affected customers).

## Specification

[`../specifications/customer-data-loss-handling.feature`](../specifications/customer-data-loss-handling.feature)

## Contract

[`../contracts/customer-data-loss-handling.md`](../contracts/customer-data-loss-handling.md) (draft); cross-domain: [`../contracts/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md`](../contracts/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss.md) (draft).

## Open questions

1. **What the report contains**, when it is sent (once at the end, or also as the loss is handled), and whether it may identify a customer (`mgmt:catalog/contract/enterprise-risk-register`, Inputs and open question 6). For the steward: whether the report is sent once after the data is recovered or as soon as the loss is known would change the order of stages 1 and 2 of `mgmt:journey/customer-data-loss-risk-report`. Needs agreement from `mgmt-risk-compliance`.
2. **A security cause found during handling.** Settled (third open register, pt3-047, 10 December 2026, with `bss-data-management-security` and `mgmt-risk-compliance` consenting): the case moves to Incident response with Security operations, and a first report already sent stands. `pt.undecided.data-loss-security-cause-handling` is retired.
3. **Keeping affected customers informed:** the graph relates the capability to Customer support, but no context-map row carries anything from SRE to Customer support.
4. **Notice to affected customers:** whether it is owed depends on the customer contracts and on the states and provinces involved; no source is in the RAG.
5. **Personal data:** the lost data may include personal data; what the record of the loss and the report may hold about people is not recorded, and the flags have not been reviewed by Data Management & Security.
