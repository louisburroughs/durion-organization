---
id: mgmt:domain-model/review/open-register-2/confirm-apply/stage3-context-maps
status: draft
owner: Management Team (Governance)
---

# Carrying the confirmations through, step 3: context maps

`context-map-cartographer`, 10 December 2026. Only the tables in the four `context-map.md` files were edited. The diagrams and image blocks were then regenerated with `python3 scripts/generate_diagrams.py`. The sources are `../CONFIRMATIONS.md` (points 6 and 20, plus points 1, 2, 4, 5 and 9 where a notes row asks for a row) and the "Context-map links implied" section of all 29 notes files in this folder. A row was drawn only when it rests on a recorded decision or confirmation and names both subdomains. "To confirm" in a row's text marks a subdomain that the decision does not name.

## Points 6 and 20

| Point | Map | Row | Done |
| --- | --- | --- | --- |
| 6 | Management, external parties | New: Board of directors & advisors / Governance: "A matter a team still cannot agree after an escalation's outcome has returned it to the team, which Governance puts to the board" | Out of the team |
| 6 | Management, Product Teams table; Product Team, Management table (Consensus decisions & escalation) | New, mirrored: the matter put to the board through Governance | Into the Management Team / Out to the Management Team |
| 6 | Management, Business Support table; Business Support, Management table (Consensus decisions & escalation) | New, mirrored | Same |
| 6 | Management, Technical table; Technical, Management table (Consensus decisions & escalation) | New, mirrored | Same |
| 20 (with 4) | Management section 1, Compliance → Governance | Reworded: "notice whenever an outside investigation of anyone in Accounting & financial reporting is open" (was "of the Financial controller") | Widened |
| 20 (with 5) | Management section 1, Compliance → Accounting & financial reporting | Widened with "which records to preserve under the legal hold (never the hold notice, which Compliance holds)". The loss amount and control failures were already in the row | Widened |
| 20 | Management section 1, Compliance → Disputes & claims | New: from an outside fraud investigation, only what it must act on: the findings for a claim or an insurance claim (wording from FINAL-SET mgmt2-031) | Drawn |
| 20 | Management section 1, Compliance → Enterprise risk | New: only the loss and the risk entry (FINAL-SET mgmt2-031) | Drawn |
| 20 | Management section 1, Compliance → Employment & separation | Branch reworded: "the branch where anyone in Accounting & financial reporting is implicated"; mgmt2-033 added to the source | Reworded |
| 20 | Management section 1, Accounting & financial reporting → Employment & separation | New: findings that concern an employee, for any conduct outcome, in the main branch (nobody in Accounting & financial reporting implicated). Asked for by `mgmt-finance-investor-relations` and `mgmt-human-resources`; LEFT-OPEN 20 names this gap | Drawn |
| 4, 20 | Management external parties, Outside investigator / Compliance | Reworded: "fraud that implicates anyone in Accounting & financial reporting" (was "the Financial controller"). No notes row asks for this. It follows the wording of Confirmation 4, applied here because the route is the one point 20 widens. **Please confirm** | Reworded |

## Notes rows

| Notes file | Item | Map and row | Done, or not drawn and why |
| --- | --- | --- | --- |
| bss-coaching-advice | none | none | Nothing to draw |
| bss-data-management-security | 5 | Business Support Records management & retention → Management Compliance: the notice to suspend disposal in the outside fraud investigation (Compliance holds it; Accounting & financial reporting is told only what to preserve) | Drawn in both maps. The agent's open point (who tells Accounting what to preserve) gets no row |
| bss-financial-advisory | — | Whether pricing advice also needs a row ending in Pricing & subscriptions | Not drawn: not recorded (the agent's open point) |
| bss-legal | 16 #27 | Business Support section 1: Records management & retention → Intellectual property support, the hold notice and the hold check at disposal for the licence clearance record and the IP record (Data Management & Security 14) | Drawn. **To be confirmed by `bss-data-management-security`**, as the agent asks |
| bss-legal | 16 (Mgmt #26) | IP assignments row | Already present |
| bss-marketing-analytics-enablement, bss-people-enablement, bss-procurement-advisory | none | none | Nothing to draw (the bss2-042 row was drawn in stage 2) |
| bss-service-management | Team Management other 17 | Service usage & demand reporting → Team budget & profit-share allocation: a row inside Business Support (section 1), and mirrored rows to the Technical and Management Teams | Drawn. The decision names teams, not subdomains. The receiving subdomain is the one the agent named by graph id (the Product Team row to Team budget & P&L already existed), and the rows say "receiving subdomain to be confirmed". The decision is itself "subject to confirmation by Data Management & Security". Project management as a reader stays open, as the agent says |
| bss-team-management | 2 | Business Support Responsibilities & TMLUs → Governance, the original TMLU when a termination case starts | Drawn in both maps |
| bss-team-management | 2 | Management → Business Support: a termination case has started and the original is needed | Not drawn: no decision names the sender (`mgmt-human-resources`, `mgmt-strategy-governance` to confirm) |
| bss-team-management | 16 (bss-066) | Project management → Team & individual coaching, made two-way, with requests for a walk | Applied (open register decision bss-066) |
| bss-team-management | 16 (Conflict 2) | Responsibilities & TMLUs → Identity & access management: Why reworded to "Access is revoked when the departure takes effect; the handover names sole-held access and shared secrets (Data Management & Security 9; Conflict 2)" | Applied |
| bss-team-management | 6 | Board route | Drawn (point 6 above) |
| mgmt-finance-investor-relations | 9 | Capital planning → Product portfolio management widened (Capital planning's part in the answer on a team's funding request); Product portfolio management → Capital planning widened (a team's funding request passed on) | Applied |
| mgmt-finance-investor-relations | S&G 8 | New: Governance → Existing investor relations, the shareholder register for those entitled to vote | Drawn |
| mgmt-finance-investor-relations | 20 | Accounting & financial reporting → Employment & separation | Drawn (point 20 above) |
| mgmt-finance-investor-relations | 5 | Compliance → Accounting & financial reporting, what to preserve | Applied (point 20 above) |
| mgmt-finance-investor-relations | S&G 9 | New: Strategy → New investor relations, support for diligence on a counterparty (direction as the agent gave it). What that support contains is the agent's open point | Drawn |
| mgmt-human-resources | 1 | New: Governance → Talent acquisition, the board's appointee as successor CEO or CTO, for the usual new-hire intake (Confirmation 1; to be checked against the founding documents) | Drawn |
| mgmt-human-resources | 20 | Employment & separation as a reader | Drawn (point 20 above) |
| mgmt-risk-compliance | 16 #77 | New: Enterprise risk → Product portfolio management, the register summary for the portfolio review. Strategy & Governance 11 says "on a new row" | Drawn |
| mgmt-risk-compliance | 16 #99 | New: Disputes & claims → Payables, a settlement, judgment or penalty the corporation owes, as a payment due (Risk & Compliance other 16; Finance & Investor Relations 4). Drawn as a new row, not by widening the row the agent named: that row has the standard mgmt-074 wording, which four rows share | Drawn |
| mgmt-risk-compliance | 16 #81 | Enterprise risk → Governance widened: an unagreed risk treatment, for Governance's direction (Strategy & Governance other 18) | Applied. **Please confirm the row**: the agent lists it for confirmation |
| mgmt-risk-compliance | 20; 5, 20 | Compliance → Governance reworded; Compliance → Accounting & financial reporting widened | Applied (point 20 above) |
| mgmt-shared-operations | none | none | Nothing to draw |
| mgmt-strategy-governance | 2 | Product Team and Business Support Responsibilities & TMLUs → Governance | Drawn in all four places |
| mgmt-strategy-governance | 9 | Funding requests and the decision back (Team budget & P&L ⇄ Product portfolio management) | Already worded with the decision back on both sides; no change |
| mgmt-strategy-governance | 9 | Capital planning → Product portfolio management | Widened (above) |
| mgmt-strategy-governance | 20 | Compliance → Governance | Applied (above) |
| mgmt-strategy-governance | 16 | Existing investor relations → Governance widened: the decided board change (the stockholders' election through shareholder vote administration, or the investor agreement), for Governance to record (Finance & Investor Relations other 19) | Applied |
| mgmt-team-management | 1 | External row Board of directors & advisors / Membership & hiring reworded to Confirmation 1 | Applied |
| mgmt-team-management | 16 (RC 5) | The Management Team's own risk report to Enterprise risk | Not drawn: the agent says which subdomain it leaves from is still to be confirmed with `mgmt-risk-compliance`, and the Management graph has no team-risk-reporting capability to fix it |
| pt-customer-experience, pt-finance, pt-go-to-market, pt-product-ontology, pt-product-evolution | none | none | Nothing to draw (the pt-product-evolution rows were done in stage 2) |
| pt-management | 2 | Responsibilities & TMLUs → Governance | Drawn in both maps |
| pt-management | 2 | "and the request for it" | Not drawn: no decision names who asks |
| pt-management | 6 | Board route | Drawn |
| pt-product-development | 10 | Product Team row "DevOps / delivery risk; risk insight back" (two-way), and its Management mirror "Product Teams / Enterprise risk / Delivery risk; risk insight back" | Not changed. Removing a row is a choice, and the agent asks The Board: (a) remove the row (the agent's recommendation, unless `mgmt-risk-compliance` names a "risk insight back" message) or (b) keep "risk insight back" only. **Question for The Board** |
| pt-product-development | 8 | Proposal 8b | Nothing to draw (it waits for The Board, and no row is needed) |
| tech-ai-agent-engineering | E&I 5 | Automation & agent tooling → Security operations & incident response: a security-relevant finding about recommended agent tooling, once, for vulnerability tracking | Drawn in both maps. **To be confirmed by `bss-data-management-security`** (the decision records that need) |
| tech-architecture-standards | 23 | Two rows | Already present |
| tech-delivery-practices-tooling | — | Reliability & observability practices → Security operations & incident response | Not drawn: not decided (Business Support's decision) |
| tech-experimentation-innovation | Talent Development 11 | Technology research & experiments → the Management Team, research partnership | Not drawn: the decision names no Management subdomain |
| tech-experimentation-innovation | — | Technology research & experiments → Contract support, research agreement | Not drawn: still open |
| tech-knowledge-engineering, tech-talent-development, tech-team-management | none | none | Nothing to draw. Point 7 is carried by the existing row. bss2-042 and tech2-056 were done in stage 2 |

## Counts (image `alt` counts are regenerated by the script; no counts appear in the prose)

- Management section 1: Strategy & Governance 33 → 37 links with other domains. Risk & Compliance: 1 → 3 inside the domain, 40 → 42 with other domains. Finance & Investor Relations 41 → 45. Human Resources 36 → 38. External interfaces 45 → 46. Teams: Product Teams 46 → 48, Business Support 72 → 76, Technical 37 → 38.
- Business Support: Management 72 → 76, Technical 27 → 29. In section 1: Service Management, Legal, Data Management & Security and Team Management each gain one link.
- Technical: Business Support 26 → 28, Management 37 → 38.
- Product Team: Management 50 → 52.
- Each team pair grew by the same number on both sides. Management and Business Support show 76 each, and Management and Technical show 38 each. Business Support and Technical show 29 and 28; that difference of one was there before.

## Checks

- `python3 scripts/generate_diagrams.py` wrote 18 changed diagrams, and `--check` reports them up to date.
- The script could not draw three rows, all from before this step and none added now:
  - Management `context-map.md:411` and Product Team `context-map.md:350`: "The subdomain that asked (named in the message)" (bss-064, one team-level row by design).
  - Business Support `context-map.md:274`: "Security operations & incident response (with Privacy & data protection)".
- All 18 changed `.dot` files were rendered to PNG. Four were looked at closely: Management Risk & Compliance, Strategy & Governance, the Technical Team diagram, and Business Support Legal. There are no new overlaps or tangles. In Risk & Compliance, the two edge labels inside the domain sit close to the cluster edge but can be read, so no layout change was made.

## Questions for The Board, and points to confirm

1. Point 10, the Product Team row "DevOps / delivery risk; risk insight back" and its Management mirror. Options: (a) remove both rows; (b) keep "risk insight back" only. The agent (`pt-product-development`) recommends (a).
2. Confirm the Outside investigator row reworded to "anyone in Accounting & financial reporting" (Confirmation 4's wording, applied to a context-map row).
3. Confirm the Enterprise risk → Governance widening for an unagreed risk treatment (`mgmt-risk-compliance` lists it for confirmation).
4. Confirm the receiving subdomain of the usage reports (Team budget & profit-share allocation) in Business Support, the Technical Team and the Management Team.
5. `bss-data-management-security` to agree two rows: Records management & retention → Intellectual property support, and Automation & agent tooling → Security operations & incident response.
6. Not drawn, waiting for a subdomain: who tells a team that a termination case has started and asks for the original TMLU; the Management Team's own risk report to Enterprise risk; the Technical research-partnership row to the Management Team.
7. Not drawn and not asked for: Accounting & financial reporting → Enterprise risk for the main branch's findings. Enterprise risk is a reader in stage 5 of the journey, but no decision or notes row names this row.
8. Point 6: the rows carry the matter to the board only. No decision states what comes back from the board, or whether its answer binds the team, so no return flow was drawn.
