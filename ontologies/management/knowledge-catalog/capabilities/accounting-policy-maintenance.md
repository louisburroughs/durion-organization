---
id: mgmt:catalog/capability/accounting-policy-maintenance
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/accounting-policy-maintenance]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Compliance; Decisions from review, "Who runs the corporation's HR/payroll and finance systems?")
  - ontologies/management/domain-models/context-map.md (section 1, links of Accounting & financial reporting; section 3, Business Support Team rows)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/period-close; mgmt:journey/annual-financial-statements-and-audit; mgmt:journey/finance-system-change; mgmt:journey/subscription-billing-to-cash)
  - ontologies/business-support/domain-models/journey-map.md (bss:journey/cost-allocation-method-upkeep)
  - ontologies/management/knowledge-catalog/glossary.md (The books; Closed period)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis proposal; roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
---

# Accounting policy maintenance

Sets, documents and publishes the accounting policies the per-team and consolidated books follow, and states what the finance system must do to apply them.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capability is a proposal of the domain agent (graph, `basis: proposal`): the domain map names the books, the period close and the financial statements, and does not name accounting policies. Keeping the books, closing a period, the statements and the configuration of the finance system are capabilities of their own in the same subdomain.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: none named in the graph. The graph ties the capability to Compliance ("source of the financial reporting obligations the policies must meet"), to Workplace technology & support ("administration of the platform of the finance system the books run on") and to Business Support's Product economics & profit participation ("explanation of team numbers prepared under the policies"), without a contributing role in any of them.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: choosing accounting policies is professional judgement with accountability; AI researches standards and drafts the wording.

## Starts when

- A matter the books must treat has no published policy, or a published policy has to change. In `mgmt:journey/period-close`, stage 3 ("Recording of provisions, accruals and asset entries"), the capability stands beside provision and liability accounting and fixed-asset accounting: the entries of that stage are recorded under the policies.
- In `mgmt:journey/finance-system-change`, stage 1 ("Statement of the change"), when an accounting policy changes and the finance system has to apply it.
- In `mgmt:journey/annual-financial-statements-and-audit`, stage 2, when the statements are prepared under the policies.

## Ends when

The policy is published, the books follow it, and what the finance system must do to apply it is stated (graph description). A change to the finance system itself is then made in [finance system configuration](finance-system-configuration.md), not here.

## Exceptions

Settled by a map, a decision or the graph:

- Maintaining a policy does not change the finance system. The capability *states* what the system must do; the configuration and its approval sit in finance system configuration, and the platform sits in Workplace technology & support (domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?").
- A drafted policy is not a policy: an accountable role holder sets it (candidate mode).
- The cost allocation method is set here as a policy and Business Support applies it (settled: Finance & Investor Relations 10).

Not settled; each is an open question:

- Which accounting standards the books follow (Open questions 1).
- The revenue recognition policy (Open questions 2).
- What makes a policy material, so that it needs the Management Team's consensus and goes to the outside auditor (Open questions 3; Finance & Investor Relations 10).
- A policy changes and a closed period was kept under the earlier one (Open questions 4).
- No financial reporting obligation is published for the matter (Open questions 6).

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the books the policies govern. Its open question "Which accounting standards the books follow" is this capability's to answer.
- [Obligations are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the financial reporting obligations a policy must meet come from Compliance's published register, not from this capability.
- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft): the profit participation rules are a capability of their own and are not accounting policies; how the two relate is not recorded.
- No policy or invariant was written with this entry: no domain map, decision or operating-model passage states a rule about accounting policies.

## Used by

- `mgmt:journey/period-close`, stage 3, "Recording of provisions, accruals and asset entries".
- `mgmt:journey/annual-financial-statements-and-audit`, stage 2, "Preparation of the financial statements".
- `mgmt:journey/finance-system-change`, stage 1, "Statement of the change".
- `bss:journey/cost-allocation-method-upkeep`, stage 1, "Identification of the need for a method or a change".
- Named in a gap of `mgmt:journey/subscription-billing-to-cash`, stage 5: the revenue recognition policy sits here and is not yet defined.

## Specification

[`../specifications/accounting-policy-maintenance.feature`](../specifications/accounting-policy-maintenance.feature)

## Contract

[`../contracts/accounting-policy-maintenance.md`](../contracts/accounting-policy-maintenance.md) (draft)

## Personal data

None. An accounting policy is a rule about how matters are treated in the books; it names no person.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states an accounting standard or a legal rule. See the run notes, evidence needed.

## Open questions

1. Which accounting standards the books follow. Nothing in the domain map, the catalog or the RAG says. US first (Delaware entity; federal securities and tax rules, and any lender or investor requirement, may bear on the choice), then where Canada differs; none of it is sourced.
2. The revenue recognition policy: when subscription revenue counts as earned, and whether refunds, service credits, chargebacks and sales tax collected are taken out before revenue is attributed to a team (central revenue collection entry, open question 2; journey gap).
3. **Settled (Finance & Investor Relations 10, 7 December 2026):** material policies need the Management Team's consensus and go to the outside auditor. What makes a policy material is not stated.
4. What a change of policy does to periods already closed, and from when a changed policy applies.
5. **Settled (Finance & Investor Relations 10):** the cost allocation method is an accounting policy set here; Business Support advises on it and applies it. No context-map row yet carries the advice in or the method out. *Fifth open register* (11 December 2026, draft): `pt-finance` and `bss-financial-advisory` draft the method's options with this subdomain (X6, by consent), and The Board chose direct costs only: a product is charged what the team buys, its members' full cost and services it orders and is charged for by usage; corporate costs are not allocated to products (P-29). The interim method and its "provisional" label stay until The Board adopts the method; whether P-29 is that adoption is not stated.
6. How Compliance's financial reporting obligations reach this capability: the context map carries only the fraud-prevention strategy from Compliance to Accounting & financial reporting.
7. To whom the policies are published. The graph names Business Support's Product economics & profit participation as explaining team numbers "prepared under the policies"; no context-map row carries the policies to it, to the teams or to the outside auditor.
8. **Settled (Finance & Investor Relations 10):** entries require a policy in force, so the policies for provisions and fixed assets are needed before those entries can be made.
