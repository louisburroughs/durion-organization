---
id: mgmt:catalog/capability/tax-planning
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/tax-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Tax & statutory filings, Capital planning, Revenue collection & billing operations; Risk & Compliance, Compliance; Decisions from review, "Who leads when a government agency opens an inquiry or audit?", "How is a capability's degree of automation recorded?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Tax & statutory filings, "Tax rules"; Accounting & financial reporting to Tax & statutory filings, "Financial records"; section 3, Tax authorities)
  - ontologies/management/domain-models/journey-map.md (Filing tax returns and statutory financial filings, stage 1; Registering for tax where Durion newly creates an obligation, stages 1 and 2)
  - ontologies/management/knowledge-catalog/glossary.md (Tax position; Obligations register; Outside tax firm; Cash plan)
  - mgmt:rag/organizational-operating-model (Management Team handles finance transactions, including tax)
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/capability/obligations-register-publication
  - mgmt:catalog/capability/tax-return-preparation
  - mgmt:catalog/capability/sales-tax-oversight
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 11)
---

# Tax planning

Plans the corporation's tax position ahead of filing, including keeping track of which jurisdictions its people, customers and revenue create tax obligations and registrations in.

## Where it sits

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph links it to four other subdomains (`relates_to`):

- Compliance (Risk & Compliance domain): "source of the tax rules for each jurisdiction". The context map carries them as "Tax rules" from Compliance to Tax & statutory filings ("Filings follow the law"), in the published form of the obligations register ([Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md)).
- Payroll & benefits (Human Resources domain): "source of where employees work and are paid". No context-map row carries this to Tax & statutory filings (Open questions 3).
- Revenue collection & billing operations (same domain): "source of where customers are billed". Same domain, so the subdomains may share a model.
- Capital planning (same domain): "destination of expected tax payments for the cash plan".

The graph marks this capability `basis: proposal`: no domain-map line names tax planning; it follows from the subdomain's "Tax returns" and from the journeys above.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Treasurer (`mgmt:role/treasurer`; expected tax payments in the cash plan); Billing operations specialist (`mgmt:role/billing-operations-specialist`; where customers are billed, from the billing service).
- In the journeys: the Compliance officer (`mgmt:role/compliance-officer`) at stage 1 of the filing cycle and stage 2 of the new-jurisdiction journey; the Employment and separation officer (`mgmt:role/employment-and-separation-officer`) at stage 1 of the new-jurisdiction journey.
- The outside expertise (the graph's "adviser") is a third-party expert service, not a Durion role. It is the same one outside tax firm as in [Tax return preparation](tax-return-preparation.md) (Finance & Investor Relations 11).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: multi-state and cross-border tax positions need outside expertise; a role holder works closely with the adviser and decides. For a third-party capability the mode describes Durion's part (domain map, Decisions from review, "How is a capability's degree of automation recorded?"): asking the outside adviser, recording what it hands back, and the Financial controller's decision. AI helps; no command runs without a person.

## Starts when

- A filing obligation falls due (`mgmt:journey/tax-and-statutory-filing-cycle`, trigger and stage 1, "Identification of obligations due").
- A team hires in a new state, or customers or revenue arrive from a new state or from Canada (`mgmt:journey/tax-obligation-in-new-jurisdiction`, trigger; stage 1, "Detection of the new location"; stage 2, "Assessment of the obligation").

## Ends when

*Proposed (shape only):* the Financial controller has decided a tax plan that names the obligations due and the jurisdictions in which the corporation's people, customers and revenue create tax obligations or registrations, and the expected tax payments are passed to Capital planning for the cash plan. What a tax plan holds, how often it is made and what is passed on are open (Open questions 1, 4 and 6).

## Exceptions

Settled by a map, a decision or a catalog entry:

- No tax rule is decided here: the tax rules for each jurisdiction come from Compliance in the published form of the obligations register (graph; context map, "Filings follow the law"; policy). Absence from the register is not a statement that no obligation exists ([Obligations register publication](obligations-register-publication.md), Exceptions).
- No return or filing is prepared or filed here: that is [Tax return preparation](tax-return-preparation.md) and [Statutory financial filing](statutory-financial-filing.md) (journey, stage 3).
- No tax is paid here, and the cash plan is not changed here: expected tax payments go to Capital planning (graph; domain map, Capital planning, "cash flow and treasury").
- Nothing in the books is changed here ([Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md)).
- Sales tax is handled by the billing provider (domain map, Tax & statutory filings); checking it is [Sales tax oversight](sales-tax-oversight.md).
- An assessment, enquiry or audit by a tax authority is not answered from here: Compliance always leads (domain map, Decisions from review); facts and records reach it through [Tax assessment handling](tax-assessment-handling.md).

Not settled; each is an open question:

- The US states (and Canadian provinces) where people and customers are located are not listed, so state and provincial obligations cannot be identified (gap in the filing cycle, stage 1).
- The outside adviser does not deliver, or cannot say, what a position requires.
- A new location is detected and no rule is published for it in the register.

## Rules it depends on

- [Obligations are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the form in which Compliance's "Tax rules" reach this capability. Their content is not recorded.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): nothing in the books is changed here.
- "Compliance always leads and is the single point of contact" (domain map, Decisions from review). No Management catalog entry of its own.
- Domain map, Tax & statutory filings: "sales tax is handled by the billing provider". No catalog entry of its own.
- Tax law itself: none is stated. The RAG holds payroll-tax research only (US and Canada, federal); nothing on corporate income tax, state tax obligations or registrations.

## Used by

- `mgmt:journey/tax-and-statutory-filing-cycle`, stage 1, "Identification of obligations due".
- `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 1, "Detection of the new location", and stage 2, "Assessment of the obligation".

## Specification

[`../specifications/tax-planning.feature`](../specifications/tax-planning.feature)

## Contract

[`../contracts/tax-planning.md`](../contracts/tax-planning.md) (draft). No cross-domain contract was written: the row "Compliance to Tax & statutory filings, Tax rules" is Compliance's to write (it owns what is exposed); the inputs from Revenue collection & billing operations and the output to Capital planning stay inside the domain; no context-map row carries where employees work from Payroll & benefits; the outside adviser has no context-map row.

## Personal data

A tax plan is not personal data by kind. Where employees work and are paid is held in Payroll & benefits; *Proposed:* only the jurisdictions (the places, counted) reach this capability, never the employee's identity. Whether that is enough for the outside adviser is open (Open questions 7).

## Evidence

No outside evidence is in the RAG for this capability. Nothing here states which taxes US federal law, Delaware law for the entity, or the states where Durion has people or customers (not listed) impose, what creates an obligation or a registration in a state, or what Canada would require. See the run notes, evidence needed.

## Open questions

1. What a tax plan holds and how often it is made (each filing cycle, yearly, or on a new location). "Tax position" is not defined anywhere (glossary).
2. **Settled (Finance & Investor Relations 11, 7 December 2026):** the one outside tax firm advises on planning; Durion supplies the records and a Finance role approves; `provider: third-party` stands. Still open: how the firm is engaged, and no context-map row links it to Tax & statutory filings.
3. How where employees work and are paid reaches Tax & statutory filings from Payroll & benefits (or Employment & separation, which the new-jurisdiction journey names at stage 1). The graph has the link; no context-map row carries it.
4. What is passed to Capital planning for the cash plan (expected tax payments: amounts, dates, by jurisdiction?) and when. Same domain; nothing records it.
5. The US states and Canadian provinces where people and customers are located are not listed (CLAUDE.md, known gaps), so no plan can be complete for state or provincial tax.
6. What follows the plan in the new-jurisdiction journey: registration is Statutory financial filing (Finance & Investor Relations 12); whether the plan hands a new obligation to Statutory financial filing, to Payroll & benefits (payroll withholding) and to Revenue collection & billing operations (sales tax set-up) is not recorded.
7. Whether the outside adviser needs facts about individual employees (for example a person's work state) and which safeguards then apply.
8. Whether the Financial controller alone decides the plan, or whether a plan that changes the cash plan or the corporation's tax exposure goes further (to the CEO or the board). Nothing records it.
