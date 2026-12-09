---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/pt-finance
status: draft
owner: pt-finance
---

# Leftovers, apply: pt-finance (L3)

L3 gives pt-finance no new capability (`pt:capability/team-risk-reporting` is `pt-management`'s). pt-finance changed the entries, specification, contract and tool design of the three capabilities that become inputs to the team's risk report. The checks were not run (no shell).

## Changed

| Point | File | What changed |
|---|---|---|
| L3 | `ontologies/product-team/knowledge-catalog/capabilities/financial-risk-reporting.md` | Source line added. Description, "Where it sits" (Enterprise risk bullet), contributing role, "Ends when" and "Exceptions" now say the financial risk reaches Enterprise risk only inside the team's one risk report (`pt:capability/team-risk-reporting`); the team's own vendor risk result is stated in the financial part; open question 1 closed (settled by L3). |
| L3 | `ontologies/product-team/knowledge-catalog/contracts/financial-risk-reporting.md` | Source line added. New input (the team's own vendor risk result); output to Enterprise risk replaced by an output to Team risk reporting; guarantee 5 and the handover error row reworded (the route to Enterprise risk raises no `undecided` error; the portfolio review still does); new `precedes` row to `pt:capability/team-risk-reporting`; open question 2 closed. |
| L3 | `ontologies/product-team/knowledge-catalog/specifications/financial-risk-reporting.feature` | Header comment and feature text updated; first scenario's last line now "an input to the team's risk report"; two scenarios added ("The financial risk reaches Enterprise risk only through the team's risk report"; "The team's own vendor risk is stated in the financial part of the report"). |
| L3 | `ontologies/product-team/tools/operations/financial-risk-reporting.yaml` | `hand-over-financial-risk-report` now passes the report to `pt:subdomain/project-management` (the team's risk report), is `open: false`, no longer lists `pt.undecided.financial-risk-report-handover-not-agreed`; header and `open_questions` reworded. Mode, provider and approval unchanged. |
| L3 | `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-management.md` | Source line added; "no context-map row carries it yet" replaced by: the result is kept here as an input to the team's risk report. |
| L3 | `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-exit-planning.md` | Source line added; Enterprise risk bullet and open question 4 state the L3 route. |
| L3 | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md` | Source line added; output "Supplier risk the team reports" goes to Team risk reporting; open question 4 no longer lists Enterprise risk. |
| L3 | `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml` | `open_questions` text: supplier risk goes inside the team's risk report. |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L3 | product-team | Add edge `pt:capability/financial-risk-reporting` `precedes` `pt:capability/team-risk-reporting` (the contract's Related capabilities row). |
| L3 | product-team | Add edges `pt:capability/team-vendor-management` `precedes` `pt:capability/team-risk-reporting` and `pt:capability/team-vendor-exit-planning` `precedes` `pt:capability/team-risk-reporting` (inputs to the report; the vendor result is kept in Purchasing & outside services). |
| L3 | product-team | Review the edge `pt:capability/financial-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk` (role "destination of the team's financial risk, for the enterprise risk register") and the `precedes` edge to `mgmt:capability/enterprise-risk-register` (note "no agreed link carries..."): since L3 the financial risk no longer goes to Enterprise risk on its own. Reword the notes; remove or keep the edges at the steward's choice (the OUTCOME says only that it "no longer goes to Enterprise risk on its own"). |
| L3 | management | `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 uses `pt:capability/financial-risk-reporting` with `pt:role/team-finance-steward`. The Product Team's reporter at that stage is likely `pt:capability/team-risk-reporting`; the OUTCOME does not say so, so no change is proposed here. Left to `pt-management` / `mgmt-risk-compliance`. |

## Error codes needed

None. No new code; `pt.undecided.financial-risk-report-handover-not-agreed` stays defined (still used by the read operation and the portfolio-review question).

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| L3 | Product Team, Purchasing & outside services | Product Team, Project management | The team's own vendor risk result (internal input to the team's risk report) | Same domain family; replaces the existing row to the Management Team ("A team vendor's risk, carried in the team's own risk report", line 224 of the Product Team map) |
| L3 | Product Team, Team budget & P&L | Product Team, Project management | The financial risk report (input to the team's risk report) | Internal, between Finance and Management; an agreed message crosses (needs agreement from `pt-management`). No row exists from Team budget & P&L today |

The row from Project management to the Management Team (Enterprise risk) is `pt-management`'s. The Management map's row is unchanged (OUTCOME).

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L3 | product-team | Where the domain map lists Purchasing & outside services or Team budget & P&L as sending risk to the Management Team, none found by me to change; the Project management row should mention risk reporting (OUTCOME note), which is `pt-management`'s. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L3 | pt-management | `ontologies/product-team/knowledge-catalog/capabilities/team-risk-reporting.md` and its specification, contract and tool design | Inputs: the approved financial risk report (`pt:capability/financial-risk-reporting`, owner `pt:role/team-finance-steward`) and the team's own vendor risk result (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`, owner `pt:role/team-purchasing-coordinator`). Finance's three capabilities are inputs, not the assembler. |
| L3 | mgmt-risk-compliance | `mgmt:journey/enterprise-risk-reporting-cycle` | Whether stage 1's Product Team reporter changes to `pt:capability/team-risk-reporting` (see Graph changes). |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L3 | Whether the report stands on the Team finance steward's approval alone or needs the team's consensus (financial-risk-reporting open question 1 of the contract, now 1): the OUTCOME fixes the team's one report as consensus-approved, but not the financial input's own approval; left open. |
| L3 | Which Product Team role sends the report stays parked as a role question in the Management domain map. |
| L3 | The cycle and content of the team's risk report are Enterprise risk's policy content (OUTCOME). |
