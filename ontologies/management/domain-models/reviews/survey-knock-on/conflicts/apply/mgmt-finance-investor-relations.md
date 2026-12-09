---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Conflicts applied: Finance & Investor Relations (`mgmt-finance-investor-relations`)

Conflicts 5, 6, 15, 16 and 26, as confirmed by The Board on 9 December 2026 (`../OUTCOME.md`). Only files of capabilities `part_of` my subdomains were edited.

## Changed

| Conflict | File | What changed |
|---|---|---|
| 5 | `knowledge-catalog/capabilities/team-spend-reporting.md` | Report goes to the team, which shares it with Financial Advisory on request; exceptions and open question 4 settled |
| 5, 6 | `knowledge-catalog/capabilities/team-spend-reporting.md` | Budget registered once in the books, read there, no Payables register (exceptions, open question 2) |
| 5, 6 | `knowledge-catalog/contracts/team-spend-reporting.md` | Summary, budget input, Financial Advisory output removed, precondition 3, guarantees 7 and 8, error row, open question 4 |
| 5, 6 | `knowledge-catalog/specifications/team-spend-reporting.feature` | Financial Advisory scenario reworded to team-shares; scenario added for spend set against the budget held in the books |
| 5, 6 | `knowledge-catalog/policies/spend-reported-back-to-each-team.md` | Point 6 reworded; budget open question settled; footnote 5 |
| 5, 6 | `tools/operations/team-spend-reporting.yaml` | Financial Advisory output removed from both operations; advisor removed from read callers; notes and open questions reworded |
| 5, 6 | `knowledge-catalog/contracts/payables-to-team-budget-pl-spend-against-budget.md` | Required budget row and open questions 1 and 5 settled |
| 15 | `knowledge-catalog/capabilities/billing-operations.md` | Exception added: unattended customer-started first fee kept; SO 15 named; cap optional |
| 15 | `knowledge-catalog/capabilities/billing-service-configuration.md` | Exception added naming SO 15; approval of configuration changes unchanged |
| 15 | `knowledge-catalog/contracts/billing-operations.md` | Open question 3 names SO 15 and the optional cap |
| 15 | `tools/operations/billing-operations.yaml` | Two open notes name SO 15 and the optional cap; `ai_agent: unattended` kept |
| 16 | `knowledge-catalog/capabilities/capital-allocation.md` | "Used by" notes stage 4 of `pt:journey/budget-revision` removed; extra funding goes to Product portfolio management |
| 26 | `knowledge-catalog/capabilities/offering-filings.md` | Open question 3 settled: counsel engaged through Corporate purchasing, instructed by Finance & Investor Relations |
| 26 | `knowledge-catalog/capabilities/term-sheet-negotiation.md` | Counsel route stated; `contract-counsel` use stays until the graph changes |
| 26 | `knowledge-catalog/capabilities/credit-facility-management.md` | Open question 7 states the counsel route |
| 26 | `tools/operations/term-sheet-negotiation.yaml` | Open question on counsel states the route |

## Graph changes needed

| Conflict | Team graph | Change |
|---|---|---|
| 5 | management | Remove any `relates_to` or output from `mgmt:capability/team-spend-reporting` to `bss:subdomain/pricing-budgeting-expense-advisory`, if the graph holds one (none was checked in the graph; the graph named only team subdomains as destinations) |
| 6 | management | None |
| 15 | management | None |
| 16 | product-team | Remove edge `pt:journey/budget-revision` `uses` `mgmt:capability/capital-allocation` (stage 4); stage 5 `pt:capability/team-decision-record` then becomes stage 4 (for the knowledge steward and `pt-finance`) |
| 26 | management | None now; `mgmt:journey/capital-raise` stage 5 keeps its `contract-counsel` use until all agree |

## Error codes needed

None.

## Context-map links implied

| Conflict | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 5 | Management, Payables | Business Support, Pricing, budgeting & expense advisory | No row drawn; the standing row is not added and, if one exists in a table or diagram, it is removed | Not drawn |
| 6 | Product Team, Team budget & P&L | Management, Accounting & financial reporting | The team's agreed budget, registered once in the books (the row FA 8 is drawn to the books, not to Payables) | Customer-supplier (existing row of the Product Team's decision; to be checked) |
| 26 | Management, New investor relations or Capital planning | Management, Procurement (Corporate purchasing) | Need to engage outside counsel for financing documents and offering filings; which of my subdomains instructs stays open | Service |
| 26 | Management, Procurement | External legal counsel | Engagement of counsel for financing (external party, through an anti-corruption layer) | Open host / ACL, existing external-party pattern |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
|---|---|---|
| 5 | Management | Payables row and context-map text "expense and company-card spend reported against the team's budget" stay; no Financial Advisory copy is stated |
| 6 | Management | Accounting & financial reporting row: it holds the record of each team's agreed budget; Payables reads it |
| 26 | Management | Any text on how counsel is engaged for financing: through Corporate purchasing, instructed by Finance & Investor Relations |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 5 | `bss-financial-advisory` | Financial Advisory entries and contracts for budget planning advice and expense advice (FA 7, FA 8) | Say the spend report arrives from the team with its request for advice, not from Payables |
| 6 | `bss-financial-advisory` | `bss:capability/budget-planning-advice` ("Ends when") | Name the budget held in the books; redraw the FA 8 row to Accounting & financial reporting |
| 6 | `pt-finance` | `pt:capability/operating-budget-planning` and the contract for budget registration | The team registers its agreed budget once in Accounting & financial reporting |
| 15 | `mgmt-shared-operations` | Entry for SO 15 | Note the carve-out for a customer-started first fee within the approved offering |
| 15 | `pt-go-to-market` | GTM 4 and 5 entries | Unchanged; confirm they name SO 15 |
| 16 | `pt-finance` | `pt:journey/budget-revision` entries | Remove stage 4; hand the funding request to Product portfolio management; renumber later stages |
| 16 | `mgmt-strategy-governance` | Product portfolio management entry | Receives the request for extra funding, decided with Capital planning |
| 26 | `mgmt-risk-compliance` | `mgmt:capability/outside-counsel-instruction` | State that RC 14 covers disputes and inquiries only and financing counsel has the separate route |
| 26 | `mgmt-shared-operations` | Corporate purchasing entries | Accept the engagement of financing counsel, with checks in proportion and urgent engagements not gated |
| 26 | `bss-legal` | Outside counsel engagement entry | Supports the terms of the engagement |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 5 | The graph was not read for an existing edge to Financial Advisory; left to the knowledge steward |
| 6 | The error code `mgmt.undecided.team-budget-not-available-for-spend-report` still stands for a team that has not registered a budget |
| 15 | No cap figure is given; a cap is optional |
| 16 | The graph edge and the stage renumbering are the knowledge steward's; whether `investment-case-management` joins is not decided |
| 26 | Which of New investor relations or Capital planning instructs counsel stays open; no specification or contract of mine states a counsel-engagement step beyond the notes |
