---
id: pt:catalog/contract/customer-environment-and-data-migration
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/customer-environment-and-data-migration
graph_nodes: [pt:capability/customer-environment-and-data-migration]
sources:
  - pt:catalog/capability/customer-environment-and-data-migration
  - pt:catalog/specification/customer-environment-and-data-migration
  - pt:catalog/contract/production-infrastructure-operation
  - bss:catalog/contract/contract-ending-and-transfer-support
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 8 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-26)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-063)
  - pt:catalog/contract/backup-and-restore-operation
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-18)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-060)
---

# Customer environment and data migration: capability contract

Promises Customer onboarding & education that, on a stated setup, a new customer's environment is set up and its data migrated, and that the result is handed back for the customer's acceptance only once the accountable role has approved it. It promises the customer nothing directly: the setup and its acceptance are led in Customer onboarding & education. First written for `pt:journey/team-vendor-exit`, stage 4 ("Return of data and closure of the contract"); that stage now uses Vendor data recovery instead (Product Development 11; open register 2, pt2-051), so the contract states the capability as the graph describes it, from `pt:journey/customer-environment-setup`, and refuses a vendor exit (open question 1). The capability sits in **DevOps** (`pt:subdomain/devops`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs and the names "setup request" and "migration result" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The setup request | The customer-specific setup a new customer needs: its environment and the data to be migrated | Customer onboarding & education; Onboarding specialist (context map: "Data migration and the environment for a new customer's setup") | Open: yes where the customer is a person or a contact person is named; held in Customer onboarding & education | always |
| The customer's data | The data the customer brings to be migrated | External party: customers, through Customer onboarding & education. Open: how it arrives | Open: yes where it holds personal data, which is not recorded and not known in advance (open question 2). Held in the customer's environment, in DevOps | always for a migration |
| Migration tooling | The tooling the data is mapped and migrated with | Product engineering; Product engineer (graph edge; same domain) | no | Open |
| The approval | That the accountable role approves or declines the migration result | Delivery engineer | no | always, before the hand-back |
| The data handling rules for migrated customer data | How the data is classified and what privacy requires of it | Open: not linked to the capability (journey gap; open question 2) | no | Open |
| The defect list | What the customer did not accept in the setup, against the criteria agreed when setup started | Customer onboarding & education; Onboarding specialist (Customer Experience 1) | Open, as the setup request | when the customer does not accept the setup |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The customer's environment | That the customer's environment is in place in the product | DevOps; for hand-back, Customer onboarding & education | no |
| The migration result | That the customer's data is in its environment, and what was and was not migrated | Delivery engineer, for approval; once approved, Customer onboarding & education; Onboarding specialist (`pt:journey/customer-environment-setup`, stage 6) | Open, as the customer's data |
| The environment the integrations run in | That the environment is available for integration building | Product engineering (graph edge of `pt:capability/customer-integration-building`: "provision of the customer's environment the integrations run in"; same domain) | no |

## Preconditions

1. Customer onboarding has stated the customer-specific setup the customer needs (scenario "A new customer's environment is set up, its data migrated and the result handed back for acceptance"; `pt:journey/customer-environment-setup`, stage 1, Customer onboarding).
2. Before the environment and migrated data are handed back: the Delivery engineer has approved the migration result (scenario "A migration result is not handed back until the Delivery engineer has approved it"; rests on the candidate mode and its reason).

## Guarantees

1. On a stated setup, the customer's environment is set up and its data migrated into it, and the approved result is handed back to Customer onboarding for the customer's acceptance ("A new customer's environment is set up, its data migrated and the result handed back for acceptance").
2. Nothing is handed back before the Delivery engineer has approved the result, and a declined result does not stand ("A migration result is not handed back until the Delivery engineer has approved it").
3. It leads no setup, records no acceptance by the customer and builds no integration ("The setup is led, and accepted by the customer, in Customer onboarding and not here").
4. It grants no Durion person access to the environment ("Access to a customer's environment is not granted here"; `bss:catalog/policy/access-follows-access-policy`). The customer's own user accounts are the exception (guarantee 9).
5. It sets up no billing for the customer, buys nothing from a provider and signs or ends no contract with a vendor (capability entry, Where it sits and Exceptions; `pt:journey/customer-environment-setup`, stage 5 is Billing integration operation; no scenario).
6. When the customer does not accept the setup, the setup returns here with a defect list; the defects are corrected and the result, approved again by the Delivery engineer, is handed back for acceptance. A second refusal goes to Customer success & accounts for a remedy and is not handled here (scenario "A setup the customer does not accept returns with a defect list"; Customer Experience 1).
7. It recovers, returns or moves no data held with a leaving vendor: that is Vendor data recovery, in DevOps (`pt:capability/vendor-data-recovery`; Product Development 11; open register 2, pt2-051; no scenario).
8. A migration that fails part-way, or whose result the Delivery engineer declines, is rolled back and nothing goes live; the next step with the customer stays in Customer onboarding & education (third open register, pt3-047 `failed-migration-or-unaccepted-setup`, narrowed, 10 December 2026, with `pt-customer-experience` and `bss-data-management-security` consenting in round 3; *draft*; scenario "A failed or declined migration is rolled back and nothing goes live").
9. The customer's own user accounts at setup are created here, in DevOps, under Business Support's security policy. Identity & access management covers only Durion people's access to the customer's environment. This mirrors the closure, where the customer's own accounts are closed in DevOps (scenario "The customer's own user accounts are created here at setup"; fourth open register, pt4-060, 11 December 2026, with `bss-data-management-security`'s agreement on the scope of Identity & access management).
10. An environment whose migration failed or was declined, and any customer data copied into it, is disposed of 30 days after the failure or decline is recorded, by P-53's disposal method (as Backup and restore operation states it) and after a fresh legal-hold check. If the customer asks in writing to retry, it may be kept until the retry, for no more than 90 days in all (scenarios "An unaccepted environment is disposed of 30 days after the failure or decline" and "A written request to retry keeps the environment for no more than 90 days in all"; P-18 option A, The Board, 11 December 2026; draft policy, needs evidence).

It promises nothing about how long a migration takes, or how migrated data is classified (open question 2).

## Error behaviour

`pt.provider-unavailable.cloud-or-technology-provider-unavailable` and `pt.not-permitted.production-access-granted-in-identity-access-management` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An environment is to be set up or data migrated and no setup has been stated from Customer onboarding (precondition 1) | `pt.not-ready.customer-setup-not-stated` | No environment is set up and no data is migrated | Has the Onboarding specialist state the setup |
| The result is to be handed back and the Delivery engineer has not approved it (precondition 2) | `pt.not-ready.migration-result-not-approved` | Nothing is handed back (guarantee 2) | Takes the result to the Delivery engineer |
| The Delivery engineer declines the migration result | `pt.declined.migration-result-not-accepted` | The result does not stand; nothing is handed back; the migration is rolled back and nothing goes live (guarantee 8) | Has the migration done again, or leaves the next step with the customer to Customer onboarding & education |
| A customer's environment or migration result is looked for and none exists | `pt.not-found.customer-environment-not-found` | Nothing is changed | Checks whether a setup was stated |
| The capability is asked to lead the setup, record the customer's acceptance, build an integration or set up billing | `pt.not-permitted.customer-setup-step-done-where-it-sits` | None of it is done here (guarantees 3 and 5) | Takes it to where it sits: Customer onboarding & education, Product engineering, or Billing integration operation in DevOps |
| The capability is asked to grant a Durion person access to the environment | `pt.not-permitted.production-access-granted-in-identity-access-management` | No Durion person's access is changed here (guarantee 4) | Passes an access request to Identity & access management (Business Support Team) |
| The cloud or technology provider the environment runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` | No environment or migration is recorded as complete | Tries again; a failing product is handled as a product incident |
| It must be said how migrated customer data is classified or what privacy requires of it | `pt.undecided.migrated-customer-data-handling-rules` | Open: no rule is linked | Stops and raises the open question (open question 2) |
| An unaccepted environment is to be disposed of before 30 days have passed since the failure or decline was recorded, or while a retry the customer asked for in writing is pending within 90 days in all (guarantee 10) | `pt.not-ready.unaccepted-environment-period-not-passed` (new, proposed) | The environment and its data are kept | Waits for the period to pass |
| An unaccepted environment is to be disposed of and a legal hold found by the fresh check covers it (guarantee 10) | `pt.declined.customer-data-under-legal-hold` (existing) | The environment and its data are kept while the hold applies | Waits for Records management & retention to lift the hold |
| The capability is called at a vendor exit, to recover, return or move data held with a leaving vendor | `pt.not-permitted.vendor-exit-data-recovered-in-vendor-data-recovery` (new, proposed) | Nothing is moved, returned or deleted under this contract (guarantee 7) | Takes it to Vendor data recovery in DevOps |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: guarantee 4.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches migrated customer data; guarantee 10 (the fresh legal-hold check before an unaccepted environment is disposed of).
- Guarantee 10 states P-18 (The Board, 11 December 2026, option A; draft policy, needs evidence) and cites P-53 through `pt:catalog/contract/backup-and-restore-operation`, guarantee 8. No catalog policy entry holds P-18 yet.
- Guarantee 9 rests on pt4-060 (fourth open register) and Business Support's security policy, which the team accepts as it is.
- Precondition 2 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule. Guarantee 3 rests on a domain-map decision for which no policy entry exists.

## Related capabilities

The three edges that tied this capability to `pt:journey/team-vendor-exit` rested on the old stage order alone (stage 4 now uses Vendor data recovery, pt2-051; stage 5 uses Team risk reporting). Second confirmation cycle, 10 December 2026: `outside-service-contracting` `precedes` this capability is redrawn as `outside-service-contracting` `precedes` `pt:capability/vendor-data-recovery` (Q-063, option A, consent confirmed by The Board); this capability `precedes` `mgmt:capability/supplier-risk-and-exit-planning` is removed with no redraw (Q-059; The Board, C-26 item 2). The `parallel_with` edge to `bss:capability/contract-ending-and-transfer-support` is also removed (Q-064; The Board, C-26 item 3; `bss-legal` agreed on 10 December 2026) and redrawn as `pt:capability/vendor-data-recovery` `requires` it. No edge is left to this capability on the old stage order.

In the graph, `pt:capability/customer-integration-building` also `requires` this capability (the environment the integrations run in; output 3).

## Links

- Capability entry: [`../capabilities/customer-environment-and-data-migration.md`](../capabilities/customer-environment-and-data-migration.md)
- Specification: [`../specifications/customer-environment-and-data-migration.feature`](../specifications/customer-environment-and-data-migration.feature)
- Rules: [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)?"
- Cross-domain contracts it relies on: [`customer-onboarding-education-to-devops-data-migration-and-environment`](customer-onboarding-education-to-devops-data-migration-and-environment.md), written by Customer onboarding & education for the row "Customer onboarding & education | DevOps | Data migration and the environment for a new customer's setup"; the tool design consumes its setup-request event (open register 2, confirmation 23). What the setup request must hold stays open (open question 6).

## Open questions

Questions 1, 3 and 5 are settled; the rest are parked.

1. **What the capability does at a vendor exit.** *Settled* (Product Development 11; open register, bss-037 and pt-046; open register 2, pt2-051 and confirmation 16): nothing. Recovering the team's data from a leaving vendor and transferring it to where the team keeps it is Vendor data recovery (DevOps), which stage 4 of `pt:journey/team-vendor-exit` uses in place of this capability (guarantee 7). `pt.undecided.data-migration-at-vendor-exit` is retired.
2. **Data handling rules for migrated customer data** (classification, privacy): not linked. No law is stated.
3. **Customer user accounts.** Settled (fourth open register, pt4-060): created here at setup, under Business Support's security policy; Identity & access management covers Durion people's access only (guarantee 9). `pt.undecided.customer-access-on-environment-setup` is no longer cited here.
4. **What the Delivery engineer approves**, and whether the Onboarding specialist's view is a condition.
5. **A failed or partial migration.** A customer that does not accept is settled (guarantee 6; Customer Experience 1). A failed or declined migration is settled (third open register, pt3-047, 10 December 2026): it is rolled back, nothing goes live, and the next step with the customer stays in Customer onboarding & education (guarantee 8). How long an unaccepted environment is kept is settled by P-18 (The Board, 11 December 2026, option A): 30 days, or until a retry the customer asks for in writing, no more than 90 days in all (guarantee 10). `pt.undecided.failed-migration-or-unaccepted-setup` is no longer cited here.
6. **What the setup request must hold, and which side owns what the context-map row carries.**
7. **The line with Production infrastructure operation**, which also provides a customer's environment.
8. **Guarantee 5 has no scenario.**
