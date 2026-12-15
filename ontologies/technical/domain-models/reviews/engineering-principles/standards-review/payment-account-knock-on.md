---
id: tech:review/engineering-principles/standards-review/payment-account-knock-on
status: draft
owner: mgmt:domain/finance-investor-relations
---

# Payment platform account: knock-on request to the Product Team and the graph

**Decision.** The Board decided on 15 December 2026 (Management domain map, Decisions from review, "Where does the payment platform account for a product's own customer payments sit?"):
- The standard payment service has one platform account, and it sits in Revenue collection & billing operations, beside Durion's own billing.
- Each Product Team onboards its customers' own accounts under it and runs the integration (`pt:capability/billing-integration-operation`).
- Customers' money never passes through Durion's accounts (EP-ARC-10).

**What Finance & Investor Relations changed, in its own files only:**
- `ontologies/management/knowledge-catalog/capabilities/billing-service-configuration.md`, version 0.2.0: a new Exceptions bullet and a new open question 12.
- `ontologies/management/knowledge-catalog/contracts/billing-service-configuration.md`, version 0.2.0: guarantee 12, a line under "Rules enforced" and open question 7.
- `ontologies/management/tools/operations/billing-service-configuration.yaml`, version 0.2.0:
  - `propose-configuration-change`: wider "when to use" and "when not to use" text.
  - `propose-configuration-change` and `approve-configuration-change`: both now cite guarantee 12.
  - a new open question.

What follows is a **request**. Nothing in it is edited here. Each item needs agreement from the agent named.

## To `pt-product-development`: `pt:capability/billing-integration-operation`

1. **Catalog entry, contract and tool design.** State that the capability onboards each customer's own account under Durion's one platform account. Record these points:
   - The customer is the merchant of record on its own account.
   - The product never holds the platform account's secret credentials.
   - Card data stays with the provider: only a reference token, the last four digits and the card type are kept, and only where a report needs them (Business Support security policy point 6).
2. **Onboarding.** Say what the team's onboarding of a customer account must collect through the provider's hosted pages. Identity and bank details are collected by the provider (EP-ARC-10).
3. **Needs for the platform account.** Name what the integration needs from the platform account and sends to Revenue collection & billing operations. Candidates:
   - a change the account needs, for example a new country or payment method;
   - a report of each customer account onboarded or closed.

   Neither is defined. No source says which is needed.
4. **Money.** Confirm that no product flow settles a customer's money to a Durion account, including refunds and chargebacks on customers' own payments.

## Context maps (both teams' sides)

5. **New row.** Revenue collection & billing operations ⇄ DevOps, or the subdomain that holds `pt:capability/billing-integration-operation`: "payment platform account: account changes needed ⇄ platform account configured". It needs a cross-domain contract once both sides agree. It goes in both the Management and the Product Team context maps, and the diagrams are regenerated with `python3 scripts/generate_diagrams.py`.

## Graph (Management and Product Team `graph.yaml`)

6. **Typed edge.** The edge from `mgmt:capability/billing-service-configuration` to `pt:capability/billing-integration-operation` is `parallel_with`. Proposed: keep it, and add `requires` from `pt:capability/billing-integration-operation` to `mgmt:capability/billing-service-configuration`, because onboarding a customer account needs the platform account to be configured. This needs agreement from `pt-product-development`. Once added, both contracts' "Related capabilities" tables add the row (contract-table shapes G1 and G2).
7. **Descriptions.** Widen the graph descriptions of both capabilities:
   - `mgmt:capability/billing-service-configuration` also holds the payment platform account;
   - `pt:capability/billing-integration-operation` also onboards customers' own accounts.

   After that, run `python3 scripts/generate_capability_maps.py`.
8. **Journeys.** Check `pt:journey/billing-integration-change` and `mgmt:journey/product-billing-setup` for a stage that onboards a customer account. If they have none, they need a new stage or a gap.

## Still open

- **Fee on customers' payments.** Whether Durion earns a fee on customers' payments, which would be Durion revenue collected centrally. This is a portfolio and capital question.
- **State law.** Which US states' money-transmission rules apply, raised by `mgmt-risk-compliance`. Keeping customers' money out of Durion's accounts is designed to stay clear of them, but nothing has been researched.
