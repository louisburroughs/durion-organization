---
id: pt:catalog/capability/backup-and-restore-operation
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/backup-and-restore-operation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - pt:catalog/contract/production-infrastructure-operation
  - pt:catalog/contract/customer-environment-closure
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-059)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047)
---

# Backup and restore operation

Backing up the product's production data and configuration and restoring them when needed, including after customer data is lost or corrupted, to the approved backup and recovery requirements. It also disposes of the product records held in production, including backups, to the retention schedule and after a fresh check for legal holds (decided, open register, bss-039; confirmed 9 December 2026); the disposal of a closed customer's data stays in Customer environment closure. In the journey "Establishing the product's production environment" it sets up the product's backups (stage 4, "Set-up of backups and the first recovery rehearsal"), beside Recovery exercising.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The domain map gives the subdomain "Deploying and running the product in production, including its pipelines and embedded billing integration".

The graph relates the capability to four other subdomains:

- **Technical standards** (Technical Team): proposal of the backup and recovery requirements.
- **Standards** (Management Team): approval of the backup and recovery requirements. The context map's relationship "Management Team → Product Development: Conformist; approved standards and security and legal constraints only" carries them at domain level; the only row naming approved standards ends in Product engineering, not DevOps (open question 4).
- **SRE** (Product Team, same domain, which shares a model): exercising of recovery, and lead of recovery in an incident or a customer data loss.
- **Records management & retention** (Business Support Team): the retention schedule and legal holds the team carries out on the customer data and backups it holds. Legal holds and the hold check reach DevOps on the row "DevOps | Notice to suspend disposal and the hold check at disposal"; no row carries the retention schedule (open question 4).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`): recovery exercising and lead of recovery in an incident.
- **Named on journey stages, without a graph edge to the capability:** Data steward (`bss:role/data-steward`, Business Support Team; "Handling customer data loss without a breach", stage 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** deterministic, with AI-led and human-approved as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Backups run on schedule as code; a restore overwrites production data, so a role approves each one."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- A product is about to serve its first customers and its backups are to be set up (`pt:journey/production-environment-establishment`, stage 4).
- Approved requirements newly apply, or the product changes in a way that affects recovery (`pt:journey/backup-and-recovery-assurance`, stage 5); a shortfall is to be corrected (same journey, stage 9).
- Customer data in the product is found lost or corrupted (`pt:journey/customer-data-loss`, stage 3, "Restoration from backup"), or a security incident calls for a restore (`pt:journey/security-incident-product-side`, stage 5).
- A customer's environment is closed and its data is to be returned or deleted (`pt:journey/customer-environment-closure`, stage 5).

## Ends when

Backing up has no end while the product is in service. A single use ends when:

- A scheduled backup has run and is recorded.
- A restore that the Delivery engineer approved has taken effect, or a declined one has not.
- A backup whose retention has passed is disposed of, unless a legal hold covers it; no retention period is written (open question 2).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The requirements are approved elsewhere.** The Product Team "meets the approved backup and recovery requirements" (domain map, Decisions from review, "Who owns the product's AI agent in production?"); the Technical Team proposes them and Standards approves them (graph).
- **Retention and legal holds reach backups.** "Records management & retention sets the rules and whoever holds the record carries them out", for everything Durion holds, including customer data inside a product (Decisions from review, "How far do legal holds and the retention schedule reach?"; [the retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). A backup under a legal hold is not disposed of.
- **Disposal of product records held in production sits here.** This capability disposes of the product records held in production, including backups, to the retention schedule, after a fresh check for legal holds made at the time of disposal. It does not dispose of a closed customer's data (that stays in [Customer environment closure](customer-environment-closure.md)), nor of entries in the AI agent's action trail, which are disposed of in [Production AI agent oversight](production-ai-agent-oversight.md) (SRE) at the end of their retention period; it covers trail entries only as part of a backup it disposes of (open register 2, pt2-047, Board answer 7, decided 10 December 2026). Evidence of disposal to Records management & retention, and the way the schedule and holds reach DevOps, are still open (open question 4); the disposal method is P-53's (next point). Open register, bss-039; the holders to be told of a hold include DevOps (bss-059, Product Team part: DevOps and Product design & UX; SRE's sandboxes need no row).
- **Customer data lost without a breach** is the Product Team's, with Business Support; Data governance & stewardship leads Business Support's help and Privacy & data protection joins when personal data is involved; the report of actions goes to Enterprise risk (Decisions from review, three rows). The report is SRE's, not this capability's.
- **The Technical Team runs nothing for the team** (context map, section 4); it supplies backup and recovery practice and tooling.
- **P-53's disposal method is stated here, once, for every disposal of product records** (fourth open register, pt4-059 option A, 11 December 2026): deletion from production; backups expire on their normal schedule, with key destruction where allowed; vendors delete and confirm in writing; a disposal record with no content (class, store, date, method, the legal-hold check against Records management & retention's holds, role). Customer environment closure cites it and keeps its own confirmation. `bss:capability/records-disposal` is where the rule comes from, not where the deletion is done. P-53 is draft policy. Deletion so records cannot be read, and a checked vendor, are supported for consumer-report data by `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` (finding 2). It still needs evidence on backups expiring normally and on the disposal record as proof: no federal rule was found, and states and provinces are not checked.
- **Break-glass access is not held here** ([emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md); Decisions from review, "What is reserved to the Management Team in an emergency?").

Not settled; each is an open question:

- The approved backup and recovery requirements are not written, so what a backup must meet cannot be checked (open question 1).
- No retention period for backups is written.
- A cloud or technology provider holding the backups is unavailable.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, policy): points 1 and 2; the team keeps and disposes of its backups to the schedule.
- [Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md) (`bss`, policy): nor in DevOps.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules: the decision that the team meets the approved backup and recovery requirements; the decisions on non-breach customer data loss; Business Support's security and privacy policies as constraints the team accepts as they are (context map, design principle 3). No rule says which restores the role approves beyond the graph's mode reason ("each one").

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 4, Set-up of backups and the first recovery rehearsal |
| `pt:journey/backup-and-recovery-assurance`, Assuring backup and recovery | 5, Operation of backups; 9, Correction of shortfalls |
| `pt:journey/customer-data-loss`, Handling customer data loss without a breach | 3, Restoration from backup |
| `pt:journey/security-incident-product-side` | 5 |
| `pt:journey/customer-environment-closure` | 5 |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `bss:journey/security-incident-response` | 6 |
| `bss:journey/non-breach-customer-data-loss` | 5 |
| `mgmt:journey/customer-data-loss-risk-report` | 1 |
| `bss:journey/retention-and-disposal-cycle` | 5, Disposal by each holder |

## Specification

[`../specifications/backup-and-restore-operation.feature`](../specifications/backup-and-restore-operation.feature)

## Contract

[`../contracts/backup-and-restore-operation.md`](../contracts/backup-and-restore-operation.md) (draft)

## Open questions

1. **The approved requirements are not written.** Neither the Technical Team's proposal nor Standards' approval has a catalog entry, so what a backup must meet (what is backed up, how often, how long it is kept, how fast it must restore) is not recorded. For the steward: whether a product may serve its first customers before the requirements are approved would change the outcome of stage 4 of this journey ("backed up" to what). Needs agreement from `mgmt-shared-operations` and `tech-delivery-practices-tooling`.
2. **Retention period for backups and for the other product records held in production**: none is written (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 1).
3. **Who approves a restore in a customer data loss or a security incident**: the graph names the Delivery engineer as accountable and the Site reliability engineer as lead of recovery in an incident; whether the lead may approve is not recorded.
4. **No context-map row** carries the approved backup and recovery requirements to DevOps, or the retention schedule from Records management & retention to DevOps.
5. **Disposal of other product records** (moved here from Live product maintenance, open register, bss-039): evidence of disposal to Records management & retention, the schedule and hold notices reaching DevOps, and outside law on deleting customer data (US federal and the states involved, not listed; Canada) are not recorded. Decided 10 December 2026 (open register 2, pt2-047, Board answer 7): Production AI agent oversight's own disposal of agent records stays there; this capability covers trail entries only as part of a backup it disposes of.
6. **Personal data in backups.** Backups of customer data may hold personal data; the flags have not been reviewed by Data Management & Security, and which US states' and which Canadian privacy rules apply to the data is not recorded.
