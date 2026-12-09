---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/pt-finance
status: draft
owner: Product Team, Finance (`pt-finance`)
---

# Conflict decisions applied: `pt-finance` (conflicts 6, 8, 9, 10, 16)

## Changed

| Conflict | File | What changed |
|---|---|---|
| 6 | `ontologies/product-team/knowledge-catalog/capabilities/operating-budget-planning.md` | "Ends when" says the books are the one register of the agreed budget; Payables reads it there and holds none. Source added. |
| 6 | `ontologies/product-team/knowledge-catalog/capabilities/budget-tracking-and-variance.md` | Open question 5 now settled: books register once; Payables reads there and compares all spend, supplier spend included. Source added. |
| 6 | `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md` | Open question 6 now settled in the same words. Source added. |
| 6, 16 | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` | Open question 13 notes both settled; sources added. |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/operating-budget-planning.md` | Open question 3: the funding request is handed off to Product portfolio management and is not a stage; `team-spending-decisions` and `trade-off-reporting` do not return. |
| 10 | `ontologies/product-team/knowledge-catalog/capabilities/outside-service-contracting.md` | Open question 4 settled (Board, 9 December 2026): requires `bss:capability/signature-routing`, no check of its own; signer is a Contract support role on Governance's list. Source added. |
| 10 | `ontologies/product-team/knowledge-catalog/contracts/outside-service-contracting.md` | Related capabilities: `requires` row to `bss:capability/signature-routing`; "Not reported" corrected; open question 1 notes the Board's confirmation. Source added. |
| 10 | `ontologies/product-team/knowledge-catalog/specifications/outside-service-contracting.feature` | Header comment records the decision (scenarios already matched). |
| 10 | `ontologies/product-team/tools/operations/outside-service-contracting.yaml` | Open question records the decision; operations stay open for other reasons. |
| 8, 9 | none | Nothing in Finance's files changes: `pt:capability/team-decision-record` stays as it is (8); matching approval is outside Finance (9). |

## Graph changes needed

| Conflict | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| 10 | product-team | Add edge `pt:capability/outside-service-contracting` `requires` `bss:capability/signature-routing`. |
| 16 | product-team | In `pt:journey/budget-revision`, remove stage 4 ("Request for additional funding from the Management Team"), its gap and its `uses` edge to `mgmt:capability/capital-allocation` (stage 4); renumber later stages (stage 5, `pt:capability/team-decision-record`, becomes 4). |
| 8 | product-team | None; `pt:capability/team-decision-record` is kept. |

## Error codes needed

None.

## Context-map links implied

| Conflict | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| 6 | Product Team, Team budget & P&L | Management Team, Accounting & financial reporting | The agreed budget, registered once (the row business-support "FA 8" is redrawn to the books, not to Payables) | Published message |
| 6 | Management Team, Accounting & financial reporting | Management Team, Payables | The agreed budget, read by Payables for the spend report (no row to Payables from the team) | Same domain; no cross-domain row |
| 10 | Product Team, Purchasing & outside services | Business Support Team, Contract support (signature routing) | The vendor contract passed for the one limit check; the signature result returns | Customer-supplier |
| 16 | Product Team, Team budget & P&L | Management Team, Product portfolio management | The funding request, handed off outside the journey | Published message |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
|---|---|---|
| 6 | product-team | Record in Decisions from review: the books register the agreed budget once; Payables reads it there. |
| 10 | product-team | Record: the one delegated-limit check is in `bss:capability/signature-routing`; the within-limit signer is a Contract support role on Governance's list. |
| 16 | product-team | Record: the funding request is a hand-off to Product portfolio management, not a budget-revision stage. |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 6 | `bss-financial-advisory` | `budget-planning-advice` entry, "Ends when" | Name the budget held in the books. |
| 6 | `mgmt-finance-investor-relations` | `payables-to-team-budget-pl-spend-against-budget` contract; spend-report entry | Payables reads the budget from the books and compares all spend against it; no row from Payables to the team's budget. |
| 9 | `pt-management` | `commitment-and-capacity-matching` entry and contract | Stop citing `pt-finance` for "the accountable role approves matching"; member's agreement approves; Finance 7 applies only where a match changes spending. |
| 10 | `pt-go-to-market` | `contract-signature-routing` entry, contract, tool design | Requires `bss:capability/signature-routing`; wording "calls the one check". |
| 10 | `bss-service-management`, `bss-legal` | `signature-routing` entry and contract | Hold the one check for vendor and customer contracts; routes, never approves. |
| 16 | `mgmt-finance-investor-relations` | `capital-allocation` entry | The Product Team journey stage is removed; extra funding comes as a request to Product portfolio management. |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 9 | `pt-finance.md` (parent folder, line 116) records my earlier reading; it is a notes file outside the catalog, so left for the main session to mark withdrawn. |
| 10 | Which role is on Governance's list of signatories stays a role question; the two limit values do not exist. |
| 16 | `pt-management` notes the hand-off in the budget-revision journey needs checking once the stage is removed; no Management capability for the request is named. |
