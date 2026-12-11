---
id: mgmt:review/open-register-3-apply-context-maps
status: draft
owner: mgmt:subdomain/governance
---

# Third open register: context-map changes (cartographer, 10 December 2026)

Scope: the four teams' `domain-models/context-map.md` tables only. Then `python3 scripts/generate_diagrams.py` (33 diagrams rewritten, with their SVGs and image blocks; `--check` passes). Sources: `REVISIT.md` (E-0 to E-3), `FINAL-SET.md` section 8 and the "Context-map links implied" sections of `apply-3/`. Line numbers in the notes are older than the files; rows were found by their text.

## 1. Escalation path (E-0 to E-3)

A team other than the Management Team: Consensus decisions & escalation (or the Team Management equivalent) to Business Support's Consensus facilitation & escalation support (mediation), then to the Management Team's Governance for a decision, binding except on a hiring decision (direction; the team must still reach consensus). The Board appears only on the Management side.

| Map | Change |
|---|---|
| Product Team | "limits, contract signature, escalations" row reworded to carry the escalated matter and the decision back; row "The outcome of an escalation, as direction ..." reworded to the decision; **removed** the row putting a matter to the board through Governance. The facilitation row (Business Support section) already existed. |
| Business Support | Own unresolved matters and first-TMLU rows (to Governance) reworded to "for the Management Team's decision; the decision back"; **removed** the board row. "help has ended, back" added to the Technical facilitation row and to the Management coaching row. Internal row Consensus decisions & escalation to Consensus facilitation & escalation support left as is (it already says mediation, then the Management Team). |
| Technical | "Any matter escalated ..." row reworded (mediation, then decision back); **removed** the board row; facilitation row widened with "help has ended, back". |
| Management | Product Teams, Business Support and Technical Team rows to Governance reworded the same way (three board rows **removed**). Board of directors & advisors to Governance reworded to a matter the Management Team could not reach consensus on, with the board's answer back (now two-way). **Added** Board of directors & advisors to Consensus decisions & escalation: a Management Team matter still without consensus after coaching and the CEO's or CTO's direction (E-1), two-way. Coaching row widened with "help has ended, back". |

Two choices of mine, for confirmation: the Board rows on the Management side are two-way (the board's answer is recorded there, E-3); "notice that a matter has stalled" is kept on the rows that carried it, since E-0 to E-3 do not mention it.

## 2. Other rows drawn or widened (both teams' maps)

- bss3-028: Membership & hiring (Technical, Management, and Business Support itself) with Candidate screening support and People-practice training & materials. Technical and Management maps; Business Support map (Technical and Management sections, and two internal rows).
- bss3-025: Recruiting partner sourcing to Membership & hiring widened (fitting partners, check results passed / not passed / not yet done, request back), now two-way (Product Team and Business Support maps).
- bss3-044: Business Support Project management to Management Enterprise risk, added to the Business Support map (Management side already existed).
- bss3-030: Product economics & profit participation and Accounting & financial reporting rows widened (disputed figure corrected at source), both maps.
- bss3-034: Pricing, budgeting & expense advisory to Sourcing & purchasing advice reworded (only what a team shares, nothing automatic).
- bss3-041: Legal and Privacy rows to Marketing methods & training widened.
- bss3-042: "help has ended" carried on the Technical and Management coaching/facilitation rows (see 1).
- mgmt3-041: break-glass request and record of use, two-way, Responsibilities & TMLUs in the Product, Business Support and Technical Teams with Workplace technology & support (six rows, three per map pair).
- mgmt3-042: Workplace technology & support and Employment & separation made two-way (device id and asset status back).
- mgmt3-043: Governance to Disputes & claims (served papers) added.
- mgmt3-040: CI/CD practices & pipeline tooling (Technical) and Shared services management: two-way, "what gives way back"; the Technical row's sending subdomain is now CI/CD practices & pipeline tooling (was Project management).
- mgmt3-055: Strategy and New investor relations row widened (counterparty's due diligence request on Durion).
- mgmt3-057 / A7: Talent acquisition and Membership & hiring (Management internal, and Technical both maps) widened to "approval, decline or the selected person's withdrawal"; the Technical pair is now two-way. The Business Support pair already carried it.
- tech3-032: Technical standards two-way with the request intake: Product Team and Technical maps (Product engineering), Technical and Business Support maps (Security policy & risk), Management and Technical maps (Standards).
- tech3-034: Generalization & validation to a willing Product Team's SRE, two-way (Technical and Product Team maps).
- tech3-036: Ontology engineering methods to Catalog stewardship & change control (Technical and Product Team maps).
- pt3-031 / A11: Purchasing & outside services to Governance widened in the Product Team map to match Management.
- pt3-032: Purchasing & outside services to DevOps (Product Team, one map).
- pt3-037: "notice that the emergency is closed" added to the Product Team's Consensus decisions & escalation row and its Management mirror.
- pt3-043.8, pt3-043.12, pt3-045 (open question 4), pt3-046 code 56, pt3-047 (SRE to Consensus decisions & escalation), pt3-048 launch hand-over (Product roadmap & improvement and Marketing): Product Team internal rows added. pt3-046 code 90: Customers and Customer onboarding & education, training, added to the Product Team external table. pt3-048 R3-W5: row 112 widened.
- pt3-048 R3-W6: Revenue collection & billing operations to Business analytics (Management and Product Team maps), with `mgmt-finance-investor-relations`' wording.

Already drawn, no change: the Product Team's credit-or-refund row to Governance (both maps); bss3-024 vendor-check row (both maps); case-start notice rows (all four teams, both maps); Standards to Enterprise risk and Procurement to Disputes & claims (Management); Technical Advancement & transfer pathways to Product portfolio management; Product succession & continuity to Product portfolio management (both maps, label already carries the confirmation); Technology portability & migration methods and Shared services management (two-way both sides); the profit-share allocation row (A10).

## 3. Not drawn, and why

1. **Team budget & profit-share allocation (Management) with Business Support, "profit participation query" (R2-4.5, bss3-035 B).** The sources disagree on the Business Support subdomain: R2-4.5 names Pricing, budgeting & expense advisory; `bss-financial-advisory` places it in Product economics & profit participation, as the Technical Team's Q-054 row does. Needs a choice by `bss-financial-advisory`.
2. **Advancement & transfer pathways (Technical) to Membership & hiring (Management)** (tech3-037, A9): conditional on The Board saying such a move may happen (R2-4.10).
3. **Automation & agent tooling or Technology research & experiments to Contract support, for unclear licence terms** (R-52): the decision names a role (Contract counsel), not the Technical subdomain; the two Technical agents name different subdomains. `bss-legal` has not confirmed.
4. **Workplace technology & support to Reusable frameworks & components, corporate adoption** (R-28): names roles only; needs `mgmt-shared-operations`' acceptance.
5. **Product portfolio management to Product succession & continuity** (signed sale or spin-off contracts and IP assignment): no decision (pt-product-evolution lists it as open).
6. **SRE to Customer onboarding & education** (failed or declined migration): round 3 says the next step stays in Customer onboarding & education; no row decided.
7. **Rows to Product Team subdomain for the shipped component inventory, R-28's adoption record** (`pt-product-development` asks to confirm the Technical subdomain name): not a decided row.
8. **Widening row 134 (suspected catalog errors, code 82)**: both options accepted, none chosen.
9. **Enterprise risk to Customer support, "declared emergency closed"** (pt-customer-experience alternative): not drawn; pt3-037 carries it on the existing Consensus decisions & escalation row.
10. **The three continuity-input rows of mgmt3-046**: no source names the subdomains.
11. **Hand-over of a Technical Team member to a Product Team's Membership & hiring** (member-transfer-handover): still no row, as before this register.
12. **The three rows the generator has never drawn** (unchanged): Management line 428 and Product Team line 361 ("the subdomain that asked (named in the message)"); Business Support line 276 ("Security operations & incident response (with Privacy & data protection)", two subdomains in one cell).

## 4. Hand-kept diagrams and other points

- **`domain-coupling.dot` (four teams): not changed.** No new coupling pattern between domains is decided: the new rows sit on domain pairs the diagrams already show or carry no pattern in any source. The outstanding items mgmt3-022, bss3-010, tech3-019 and pt3-017 (update after the second apply) are still open, because no source names a pattern for the pairs they would add (for example Product Evolution to Customer Experience, Product Evolution and Go-to-Market, Product Ontology and Product Development in the Product Team).
- No count in the prose of any `context-map.md` needed changing; the generated `alt` counts were rewritten by the script.
- **Removed rows that contracts cite:** tech3-015 and `tech-team-management` describe "matter sent to the board" and "the board's answer" rows that this apply removed; the contract and event work for them falls away under E-0 to E-3 (steward and `tech-team-management` to settle).
- Business Support internal row 121 (Security policy & risk to Consensus facilitation & escalation support, "an unfollowed path") is unchanged; its text names no Governance step, so the "goes on to the Management Team" wording in `bss-data-management-security`'s note needs no row change.
- mgmt3-024 (compare the Talent acquisition rows): I compared the Talent acquisition and Membership & hiring rows across the four maps (hire, outcome, unpublished role, declined placement, frameworks); I did not re-read mgmt-078, mgmt-094 or mgmt-095 themselves. The only hand-over found with no row is item 11.
- The old domain maps' wording of Management line 270 (Board to Governance) now reads as the Management Team's unresolved matters only; the Management steward should check open question 2 of the Product Team domain map against it.

## 5. Confirmations (cartographer, 11 December 2026)

`generate_diagrams.py` rewrote 10 changed diagrams; `--check` passes. Only the four context-map tables changed. Still not drawn: the same three rows as before (Management line 429, Product Team line 361, Business Support line 276; item 12 above).

- **K-29 drawn (profit participation query), Two-way, in both maps of each pair:** Technical map (Team budget & profit-share allocation, Business Support section) and Business Support map (Technical section, Product economics & profit participation); Management map (Business Support section, Team budget & profit-share allocation) and Business Support map (Management section, Product economics & profit participation). Business Support's receiving subdomain is Product economics & profit participation, as The Board chose. Technical's older row ("calculated share, from Profit participation calculation", Q-054) is left as it was. **No Product Team row:** bss3-035 B keeps the product results explanation for Product Teams only, and that is already drawn (Team budget & P&L, Q-089); the sources name no Product Team query. Not-drawn item 1 is closed.
- **K-26 drawn (a Technical member moving into the Management Team through Management's own hiring), Two-way:** Technical map (Advancement & transfer pathways, Management section) and Management map (Technical Team section, Membership & hiring). Request out; approval, decline or the member's withdrawal back. Not-drawn item 2 is closed.
- **K-01 and K-03 reworded** in all four maps: "mediation" now reads as Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus; the Management decision is "binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus". Rows touched: escalation rows to Governance in all four maps (Product, Business Support own matters and first TMLU, Technical, Management's three), Product Team's inbound decision row, the Business Support internal facilitation rows (lines 91 and 133), and the Management row on the board (271), which now says "after the team's own consensus and Business Support's facilitation had both failed" (it still says a matter from another team goes to the board through Governance; the Management steward should check this against E-3, since The Board says a team never sends a matter to the board itself).
- **K-28:** confirmed, no change.
- Counts: no prose count changed; the `alt` counts were rewritten by the script. `domain-coupling.dot` not changed (no new coupling pattern decided).
