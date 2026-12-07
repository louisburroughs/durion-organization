---
id: mgmt:catalog/capability/sales-tax-oversight
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/sales-tax-oversight]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Tax & statutory filings; Revenue collection & billing operations; Accounting & financial reporting; Decisions from review, "Is the standard billing service part of the finance system?")
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Tax & statutory filings; Compliance to Tax & statutory filings; section 3, Billing service provider; Tax authorities)
  - ontologies/management/domain-models/journey-map.md (Setting up a product or plan in central billing, stage 5; Filing tax returns and statutory financial filings, stage 2; Registering for tax where Durion newly creates an obligation, stage 4)
  - ontologies/management/knowledge-catalog/glossary.md (Standard billing service)
  - mgmt:catalog/contract/billing-provider-management
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis "proposal"; candidate roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 13)
---

# Sales tax oversight

Checks that the sales tax the billing provider handles is reflected correctly in the corporation's tax position.

## Where it sits

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Sales tax itself is handled by the billing provider (domain map, Tax & statutory filings). The day-to-day work with the provider on that handling sits in Revenue collection & billing operations ([Billing provider management](billing-provider-management.md)), which is the source of the provider's sales tax handling for this check (graph). The books sit in Accounting & financial reporting, which supplies "Financial records" to Tax & statutory filings (context map, section 1). The three subdomains are in one domain and may share a model.

The graph marks this capability `basis: proposal`: no domain-map line names it; it follows from the domain-map words "sales tax is handled by the billing provider" and from the journey *Filing tax returns and statutory financial filings* ("including checking the sales tax the billing provider handles").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Billing operations specialist (`mgmt:role/billing-operations-specialist`; sales tax reports from the billing provider).

## How it is done

Candidate. Mode: AI-autonomous, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: reconciling the provider's sales tax figures to the books is a rule; AI flags differences for periodic review.

## Starts when

- In `mgmt:journey/product-billing-setup`, stage 5 ("Sales tax set-up with the billing provider"), per the graph. Decided since: oversight leaves set-up and the plan's treatment is set by billing service configuration (Finance & Investor Relations 13); the graph's stage is still to change.
- In `mgmt:journey/tax-and-statutory-filing-cycle`, stage 2: a filing obligation falls due and the sales tax handled by the provider is checked.
- In `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 4: sales tax collection is set up for a new place.

## Ends when

The provider's sales tax figures have been compared with the books and the result is recorded: either they agree, or each difference is flagged for the Financial controller's review. *Proposed:* "check", "result" and "difference" are shape only; no source names what is kept.

## Exceptions

Settled by a decision or a map:

- No tax return or statutory filing is prepared or filed here on the strength of the check; and sales tax is handled by the billing provider (domain map, Tax & statutory filings).
- Nothing in the books is changed here: the books sit in Accounting & financial reporting (domain map; [Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md)).
- The configuration of the billing service is not changed here: its configuration and data sit in Revenue collection & billing operations (domain map; Decisions from review, "Is the standard billing service part of the finance system?").
- A plan's sales tax treatment is set before it goes live by billing service configuration, not here; this capability works in the filing cycle. Tax & statutory filings decides each difference, and only then are the books or the configuration corrected (Finance & Investor Relations 13).
- Nothing is taken up with the provider here: that is [Billing provider management](billing-provider-management.md), and the provider is an external party reached from Revenue collection & billing operations (context map, section 3).

Not settled; each is an open question:

- What "reflected correctly" means: which figures are compared, for which period, and what counts as a difference.
- How the work on sales tax divides with billing provider management.

## Rules it depends on

- Management domain map, Tax & statutory filings: "sales tax is handled by the billing provider". No catalog entry of its own.
- [Billing and collection through the standard billing service](../policies/billing-and-collection-through-the-standard-billing-service.md) (Management Team, draft).
- [Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft).
- "Tax rules" from Compliance (context map, section 1, Compliance to Tax & statutory filings: "Filings follow the law"), in the published form of the obligations register ([Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md)). Their content is not recorded.
- The rule the check applies (the graph says the reconciliation "is a rule") is not recorded anywhere: open question 1.

## Used by

- `mgmt:journey/product-billing-setup`, stage 5, "Sales tax set-up with the billing provider".
- `mgmt:journey/tax-and-statutory-filing-cycle`, stage 2, "Check of sales tax handled by the billing provider".
- `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 4, "Set-up of payroll withholding and sales tax collection".

## Specification

[`../specifications/sales-tax-oversight.feature`](../specifications/sales-tax-oversight.feature)

## Contract

[`../contracts/sales-tax-oversight.md`](../contracts/sales-tax-oversight.md) (draft). No cross-domain contract was written: what this capability takes and gives stays inside Finance & Investor Relations, and the row "Compliance to Tax & statutory filings, Tax rules" is Compliance's to write.

## Personal data

None by kind: the figures compared are sales tax totals. Open: whether the provider's sales tax reports show individual customers (open question 6); if they do, that data is held in Revenue collection & billing operations (in the standard billing service) and is not copied here.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a rule of sales tax law in any US state or of the Canadian federal or provincial sales taxes. See the run notes, evidence needed.

## Open questions

1. What the check compares and what "reflected correctly" means: which of the provider's figures, against which accounts in the books, for which period, how often, and what counts as a difference. The graph calls the reconciliation "a rule"; no source states it.
2. **Settled for a plan (Finance & Investor Relations 13, 7 December 2026):** oversight leaves the set-up of a plan; billing service configuration sets the plan's sales tax treatment before it goes live, and oversight works in the filing cycle. The graph's use of this capability at `mgmt:journey/product-billing-setup`, stage 5, should move (see the knock-on notes for this domain). What it does at a new place (`mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 4) is still open.
3. **Settled (Finance & Investor Relations 13):** Tax & statutory filings decides each flagged difference; then the books or the billing service configuration are corrected. Who in Tax & statutory filings decides is a role question, parked.
4. How the work on sales tax divides with billing provider management (the same question is open question 2 of that entry).
5. What "the corporation's tax position" holds for sales tax, and whether sales tax the provider handles appears in any return or filing prepared in Tax & statutory filings.
6. Whether the provider's sales tax reports show individual customers, and so whether personal data reaches this check.
7. In which US states, and whether in Canada, sales tax arises: the states where customers are located are not listed (CLAUDE.md, known gaps). Outside rules have no source in the RAG.
8. The limits the AI works within, and how often the Financial controller reviews ("periodic review" in the graph; no period is recorded).
