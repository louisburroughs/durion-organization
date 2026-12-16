---
id: pt:catalog/contract/customer-onboarding
status: accepted
steward: pt:role/onboarding-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-onboarding
graph_nodes: [pt:capability/customer-onboarding]
sources:
  - pt:catalog/capability/customer-onboarding
  - pt:catalog/specification/customer-onboarding
  - pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education
  - pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment
  - pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work
  - pt:catalog/contract/customer-environment-and-data-migration
  - pt:catalog/contract/new-account-handover
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/account-expansion
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-060)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-079)
---

# Customer onboarding: capability contract

Promises a customer with agreed terms that the customer-specific setup those terms call for is planned and led by a person in Customer onboarding & education, done where each part sits, and put to it for acceptance only once every part has been handed back; and promises Sales & customer contracts and Pricing & subscriptions that onboarding agrees no terms and changes no subscription. Written for `pt:journey/account-expansion`, stage 4 ("Additional setup"), and to hold for `pt:journey/customer-onboarding`. It states no law. The grouping of inputs and outputs, and the names "onboarding plan", "setup requirements" and "integration request", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed terms the setup is for | For a new customer, the new account and its agreed terms; for an expansion, the expanded terms and what the expansion calls for (the setup is agreed before the subscription changes; steward survey, Go-to-Market 15) | Customer success & accounts (shared kernel; the new account reaches it over "Sales & customer contracts \| Customer success & accounts \| new accounts"); Customer success partner for an expansion. *Proposed:* Open: no context-map row from Sales & customer contracts or Pricing & subscriptions to this subdomain (entry, open question 4) | *Proposed:* Open: yes where the customer is a person or a contact person is named; held in Sales & customer contracts (customer contract register) | always |
| What the customer needs set up | The configuration, the environment and data to migrate, and the integrations the customer needs | *Proposed:* External party: customers. Open: no context-map row from customers to this subdomain (entry, open question 9) | *Proposed:* Open, as above | always |
| The migration result | The customer's environment with its data migrated, approved by the Delivery engineer | DevOps ([cross-domain contract](customer-onboarding-education-to-devops-data-migration-and-environment.md); `pt:catalog/contract/customer-environment-and-data-migration`, guarantee 1) | *Proposed:* Open, as the customer's data; held in DevOps | when the setup calls for it |
| The integrations built | That the integrations asked for are in place | Product engineering ([cross-domain contract](customer-onboarding-education-to-product-engineering-integration-work.md)), handed back only after the Product engineer role has approved them and DevOps has deployed them through Release deployment (steward survey, Product Development 9) | no | when the setup calls for them |
| Onboarding guides and training material | What the customer's users learn the setup from | Education content author (same subdomain; graph role edge) | no | *Proposed:* Open |
| The acceptance criteria | What the setup must meet for the customer to sign it off, agreed with the customer when setup starts | *Proposed:* External party: customers, with the Onboarding specialist. Open: on no recorded link (entry, open question 9) | *Proposed:* Open, as the agreed terms | always |
| The request for setup on an expansion | That an expansion needs new configuration, data migration or integration, asked for by Customer success & accounts | Customer success & accounts, Customer success partner (same domain; steward survey, Customer Experience 2) | *Proposed:* Open, as the agreed terms | for an expansion |
| The customer's answer | Whether the customer signs the setup off against the acceptance criteria, or the defects it finds | *Proposed:* External party: customers. Open: on no recorded link (entry, open question 9) | yes; the customer's contact; held in Customer onboarding & education | to end the setup |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The onboarding plan and setup requirements | What setup the customer needs and where each part is done | Onboarding specialist; Customer success partner (`pt:journey/customer-onboarding`, stage 2) | *Proposed:* Open, as the agreed terms |
| The setup request | The environment and the data to be migrated | DevOps ([cross-domain contract](customer-onboarding-education-to-devops-data-migration-and-environment.md)) | *Proposed:* Open, as the agreed terms |
| The integration request | The integrations the setup calls for | Product engineering ([cross-domain contract](customer-onboarding-education-to-product-engineering-integration-work.md)) | no |
| The configured product | That the product is configured for the customer | Customer onboarding & education | no |
| The setup put for acceptance, and the customer's answer | That the setup was put to the customer, and whether it accepted | External party: customers; Account executive (`pt:journey/customer-onboarding`, stage 6) | yes, as the customer's answer |
| The defect list | Where a setup the customer did not accept falls short of the agreed criteria | Onboarding specialist; DevOps or Product engineering for a part done there | *Proposed:* Open, as the customer's answer |
| A second refusal, for a remedy | That the customer refused the setup a second time, with the defect lists | Customer success & accounts, Customer success partner (same domain; steward survey, Customer Experience 1) | *Proposed:* Open, as the customer's answer |
| The training need | Which of the customer's users need training on the setup, passed once the setup is accepted | Customer training delivery (same subdomain; `pt:journey/account-expansion`, stage 5; `pt:journey/customer-onboarding`, stage 7) | no |
| That onboarding has ended | A fact about the customer's onboarding: the setup accepted and first training given | Customer success & accounts (graph edge "take-over of the ongoing relationship after onboarding"; shared kernel). For an expansion nothing is handed over: the customer never left Customer success & accounts | no |
| A request beyond the agreed terms | What the customer asked for that its terms do not cover | Customer success partner (shared kernel) | *Proposed:* Open, as the agreed terms |

## Preconditions

1. The customer has agreed terms that call for customer-specific setup: a new account handed over (`pt:capability/new-account-handover`) or expanded terms agreed and signed (after Customer terms negotiation and Contract signature routing), before the subscription changes in Subscription order handling (steward survey, Go-to-Market 15; open register, pt-079) (scenario "The setup a customer's agreed terms call for is planned and asked of where it is done").
2. Before any part of the setup is asked of DevOps or Product engineering, or the product is configured: the Onboarding specialist has recorded the onboarding plan and setup requirements (same scenario).
3. Before the setup is put to the customer for acceptance: the product is configured, every part asked of DevOps and Product engineering has been handed back, and the Delivery engineer has approved the migration result (scenario "A setup is not put to the customer for acceptance until every part has been handed back"; `pt:catalog/contract/customer-environment-and-data-migration`, guarantee 2).
4. Before the setup is recorded as accepted: acceptance criteria were agreed with the customer when setup started (scenarios "Acceptance criteria are agreed with the customer when setup starts" and "The customer accepts the setup by signing it off against the agreed criteria"; steward survey, Customer Experience 1).
5. For an expansion: Customer success & accounts has asked for the setup, because the expansion needs new configuration, data migration or integration, and the Onboarding specialist has confirmed the scope (scenario "Only an expansion that needs setup goes through it, on a request from Customer success & accounts"; Customer Experience 2).
6. Before the training need is passed on, and before onboarding is recorded as ended: the customer has accepted the setup; onboarding of a new customer is recorded as ended only once its users have had their first training (scenarios "The training a setup calls for is passed to customer training once the setup is accepted" and "Onboarding of a new customer ends at acceptance and first training"; Customer Experience 1).

## Guarantees

1. On agreed terms, the onboarding plan and setup requirements are recorded by the Onboarding specialist, and the environment and data migration the setup calls for are asked of DevOps and its integrations of Product engineering ("The setup a customer's agreed terms call for is planned and asked of where it is done").
2. The environment and data migration are done in DevOps and the integrations in Product engineering; the configuration of the product is done here, and onboarding does neither of the other parts ("Customer-specific setup is led in Customer onboarding and done where each part sits"; policy).
3. Nothing is put to the customer for acceptance until every part asked for has been handed back and the migration result approved ("A setup is not put to the customer for acceptance until every part has been handed back").
4. Onboarding agrees no terms, signs nothing, sets no price and changes no subscription; something the customer asks for that its agreed terms do not cover is not set up and is brought to the Customer success partner ("Onboarding agrees no terms").
5. The training the onboarding plan calls for is passed to Customer training delivery once the customer has accepted the setup, and not before ("The training a setup calls for is passed to customer training once the setup is accepted"; Customer Experience 1 and 2).
6. It grants no access to the customer's environment (entry, Exceptions; `bss:catalog/policy/access-follows-access-policy`; no scenario). The customer's own user accounts at setup are created in Customer environment and data migration (DevOps), under Business Support's security policy, as part of the setup onboarding asks of DevOps; Identity & access management covers only Durion people's access (open register 4, pt4-060).
7. A setup is recorded as accepted only on the customer's sign-off against the criteria agreed when setup started ("The customer accepts the setup by signing it off against the agreed criteria").
8. A first non-acceptance returns the setup with a defect list, and the setup is put to the customer again; a second refusal goes to Customer success & accounts for a remedy, and no remedy is decided here ("A first non-acceptance returns the setup with a defect list"; "A second refusal goes to Customer success & accounts for a remedy").
9. Onboarding of a new customer is recorded as ended at acceptance plus first training, and the relationship then sits with Customer success & accounts; an existing customer stays with Customer success & accounts throughout ("Onboarding of a new customer ends at acceptance and first training").
10. An expansion passes through setup only when it needs new configuration, data migration or integration and Customer success & accounts has asked for it; one that needs none is not set up here ("Only an expansion that needs setup goes through it, on a request from Customer success & accounts"; "An expansion that needs no setup does not pass through onboarding").

11. Customer onboarding & education leads and arranges contact with the customer's people for the setup; Product engineering connects to the customer's systems on its own external-party row, through an anti-corruption layer ("Contact with the customer's people is led and arranged in onboarding"; steward survey, Product Development 10).
12. An integration counts as handed back only after the Product engineer role has approved it and DevOps has deployed it through Release deployment, so nothing is put to the customer for acceptance before then ("An integration is handed back only after it is deployed"; steward survey, Product Development 9).

It promises nothing about how the customer's data is handled on its way to migration (entry, open question 5).

## Error behaviour

`pt.not-ready.migration-result-not-approved`, `pt.undecided.handover-to-onboarding-not-agreed`, `pt.undecided.migrated-customer-data-handling-rules` and `pt.not-permitted.production-access-granted-in-identity-access-management` exist; `pt.undecided.customer-access-on-environment-setup` is no longer raised here (open register 4, pt4-060: the customer's own user accounts are created in Customer environment and data migration); the other codes are new with this contract and are proposed in the notes. The proposed codes carry the steward survey decisions (Customer Experience 1 and 2) and replace `pt.undecided.customer-acceptance-criteria`, `pt.undecided.customer-onboarding-end-not-defined` and `pt.undecided.expansion-setup-need-not-defined`, and the unaccepted-setup half of `pt.undecided.failed-migration-or-unaccepted-setup`, in this contract. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is to be recorded and no agreed terms calling for setup have been received (precondition 1) | `pt.not-ready.agreed-terms-not-received` | No plan is recorded and nothing is asked of DevOps or Product engineering | Waits for the new account or the agreed expanded terms |
| A part of the setup is to be asked for, the product configured or the setup put for acceptance, and no onboarding plan is recorded (precondition 2) | `pt.not-ready.onboarding-plan-not-recorded` | Nothing is asked for or configured | Has the Onboarding specialist record the plan and setup requirements |
| The setup is to be put for acceptance and a part asked for has not been handed back (precondition 3) | `pt.not-ready.setup-not-handed-back` | Nothing is put to the customer (guarantee 3) | Waits for DevOps or Product engineering to hand the part back |
| The setup is to be put for acceptance and the Delivery engineer has not approved the migration result (precondition 3) | `pt.not-ready.migration-result-not-approved` | Nothing is put to the customer (guarantee 3) | Waits for the Delivery engineer's approval in DevOps |
| Customer onboarding is asked to set up the environment, migrate the data or build an integration itself | `pt.not-permitted.setup-part-done-in-devops-or-product-engineering` | It is not done here (guarantee 2) | Asks it of DevOps or Product engineering over the cross-domain contract |
| Onboarding is asked to agree or change terms, set a price or change the subscription, or to set up what the agreed terms do not cover | `pt.not-permitted.onboarding-agrees-no-terms` | Nothing is set up and no term is changed (guarantee 4) | Brings the request to the Customer success partner; terms to Customer terms negotiation, the subscription to Subscription order handling |
| Onboarding is asked to grant access to the customer's environment | `pt.not-permitted.production-access-granted-in-identity-access-management` | No access is changed here (guarantee 6) | For a Durion person's access, passes an access request to Identity & access management (Business Support Team); for the customer's own user accounts, includes them in the setup asked of DevOps (Customer environment and data migration; open register 4, pt4-060) |
| *Proposed.* An onboarding is looked for and none is recorded for the customer | `pt.not-found.customer-onboarding-not-found` | Nothing is returned | Checks whether agreed terms were received |
| *Proposed.* The new account or the changed subscription is to come straight from Sales & customer contracts or Pricing & subscriptions | `pt.undecided.handover-to-onboarding-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 4) |
| A setup is to be recorded as accepted and no acceptance criteria were agreed when setup started (precondition 4) | `pt.not-ready.acceptance-criteria-not-agreed` | Nothing is recorded as accepted (guarantee 7) | Agrees the criteria with the customer and puts the setup to it against them |
| The customer does not accept the setup the first time | `pt.declined.setup-not-accepted` | The setup is returned with a defect list and is not recorded as accepted (guarantee 8) | Deals with the defects, in DevOps or Product engineering where the part sits, and puts the setup to the customer again |
| The customer refuses the setup a second time | `pt.declined.setup-refused-twice` | No remedy is decided here; the refusal and the defect lists go to Customer success & accounts (guarantee 8) | Customer success & accounts decides the remedy |
| The training need is to be passed on, or onboarding recorded as ended, before the customer has accepted the setup or, for a new customer, before first training (precondition 6) | `pt.not-ready.setup-not-accepted` | No training on the setup is asked for and nothing is recorded as ended (guarantees 5 and 9) | Waits for the customer's sign-off, then for first training |
| Setup is asked for on an expansion and Customer success & accounts has not asked for it, or its scope is not confirmed (precondition 5) | `pt.not-ready.expansion-setup-not-requested` | No additional setup is planned (guarantee 10) | Has the Customer success partner ask for it and the Onboarding specialist confirm the scope |
| *Proposed.* The customer's data is to pass to DevOps and its handling rules must be known | `pt.undecided.migrated-customer-data-handling-rules` | Nothing is passed on an assumed rule | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education`: guarantees 1 and 2 and the `not-permitted` error on setup parts.
- `bss:catalog/policy/access-follows-access-policy`: guarantee 6.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the onboarding record and the customer's answer; it shows in no precondition or guarantee (no period is stated).
- Guarantee 3 rests on `pt:catalog/contract/customer-environment-and-data-migration`, guarantee 2, and on the journey's stage order. Guarantee 4 rests on where terms and subscriptions sit (`pt:catalog/contract/account-expansion`, guarantee 4; journey stages 3 and 4), not on a catalog rule written for onboarding.

## Related capabilities

Edges within `pt:journey/account-expansion` only. Report only; proposed, not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-onboarding` | precedes | `pt:capability/subscription-order-handling` | In `pt:journey/account-expansion` the additional setup is stage 4 and the change of the subscription stage 5: setup is agreed before the subscription changes (steward survey, Go-to-Market 15; open register, pt-079). Replaces the earlier edge in the other direction ("Stage 4 before stage 5"). Not `requires`: the setup is only agreed first, and an expansion goes through setup only when it needs it |
| `pt:capability/customer-onboarding` | precedes | `pt:capability/customer-training-delivery` | Training follows acceptance in an expansion as for a new customer (steward survey, Customer Experience 2); replaces the earlier `parallel_with` report. Not `requires`: training also starts from other journeys |

## Links

- Capability entry: [`../capabilities/customer-onboarding.md`](../capabilities/customer-onboarding.md)
- Specification: [`../specifications/customer-onboarding.feature`](../specifications/customer-onboarding.feature)
- Rules: [`../policies/customer-specific-setup-led-in-customer-onboarding-education.md`](../policies/customer-specific-setup-led-in-customer-onboarding-education.md), [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "Who onboards customers and writes user guides and help content?" and "Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)?"
- Cross-domain contracts it relies on: [`customer-onboarding-education-to-devops-data-migration-and-environment.md`](customer-onboarding-education-to-devops-data-migration-and-environment.md) and [`customer-onboarding-education-to-product-engineering-integration-work.md`](customer-onboarding-education-to-product-engineering-integration-work.md) (owner side). The other sides' capability contracts: [`customer-environment-and-data-migration`](customer-environment-and-data-migration.md) and [`customer-integration-building`](customer-integration-building.md).

## Open questions

1. Settled (steward survey, Customer Experience 1): acceptance is a sign-off against criteria agreed when setup starts; non-acceptance returns setup with a defect list; a second refusal goes to Customer success & accounts.
2. Settled (Customer Experience 2): only an expansion that needs new configuration, migration or integration; Customer success & accounts asks and Customer onboarding & education confirms the scope.
3. Settled (Customer Experience 1): at acceptance plus first training.
4. How the agreed terms reach Customer onboarding & education; no context-map row from Sales & customer contracts or Pricing & subscriptions.
5. Which rules govern the customer's data on its way to migration. No law is stated; US federal and state law (states not listed) and Canadian federal and provincial law would bear on it and no source is in the RAG.
6. Settled (Customer Experience 2; open register, pt-079): training follows acceptance in both journeys, and in `pt:journey/account-expansion` the stages are now setup (4), change of the subscription (5) and training (6), as Go-to-Market 15 fixes.
7. What Product engineering hands back. Settled (steward survey, Product Development 9): an integration is approved by the Product engineer role and deployed by DevOps through Release deployment before it is handed back. Still open: what the hand-back carries.
8. Settled (open register 4, pt4-060): the customer's own user accounts at setup are created in Customer environment and data migration (DevOps), under Business Support's security policy; Identity & access management covers only Durion people's access; `pt.undecided.customer-access-on-environment-setup` retires.
9. No context-map row from Customer onboarding & education to Customers.
