---
id: mgmt:domain-model/review/open-register-2/round-2/bss-financial-advisory
status: draft
owner: Business Support Team
---

# Round 2: bss-financial-advisory

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt2-002 | Can live with | candidate | Confirmation against the books needs the closed per-team and consolidated books (FINAL-SET mgmt-077, bss-027); the edge is Management's to draw. |
| mgmt2-003 | Can live with | B (also A) | Close reading: I can live with the merged wording, which is B. Naming `mgmt:capability/calculated-allocation-confirmation` instead of a candidate role follows "subdomains are not roles" (CLAUDE.md), keeps role questions parked, and keeps the Financial Advisory 9 dispute route unchanged. |
| mgmt2-004 | Can live with | B (also A) | Close reading: B covers both of my tests (per-team results against closed books, and totals against the consolidated results) and adds a rules-version check. The rules are Management's own (`profit-participation-rule-setting`), and B still leaves how the rules were applied to a team to the Financial Advisory 9 route, so it does not re-check Business Support's review. |
| mgmt2-005 | Can live with | candidate | A reason in words, with no personal data, lets Product economics & profit participation recalculate without asking again (Financial Advisory 9). |
| mgmt2-006 | Can live with | candidate | A separate decline event keeps `calculated-allocation-confirmed` limited to the confirmed outcome (bss2-020). It also gives `propose-profit-participation` a clear trigger for recalculation. |
| mgmt2-007 | Can live with | candidate | Costing a pay adjustment against budgets is budget-planning advice (Pricing, budgeting & expense advisory). The stage gap on how the adjustment reaches each team's budget stays open. |
| bss2-018 | Can live with | B (also A) | Both options draw the one `requires` edge I need: issue waits for confirmation (Financial Advisory 9). The reverse `relates_to` is in the Management graph, so whether to keep or replace it is Management's call. Replacing it with no reverse `requires` still leaves no cycle. |
| bss2-020 | Can live with | candidate | Consistent with mgmt2-006: the confirmed event carries the confirmed outcome only. |
| bss2-021 | Can live with | candidate | The issued participation must reach Team budget & P&L, where the team allocates it. The context-map row is reworded in both teams' maps. |
| bss2-023 | Can live with | candidate, including `pt-finance`'s addition | The added clause restates a recorded decision, so I accept it: extra funding is a separate request to Product portfolio management (Product Team decisions, Finance 9 and pt-055). The advice names that route and does not make the request; the team decides by consensus. |

## Cross-team conflicts

None.
