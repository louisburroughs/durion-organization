---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/context-maps
status: draft
owner: Management Team (Governance)
---

# Second confirmation cycle, step 2: context maps

By `context-map-cartographer`, 10 December 2026. Only the tables in the four `ontologies/<team>/domain-models/context-map.md` files were edited. The diagrams and image blocks were then regenerated with `python3 scripts/generate_diagrams.py`. Sources: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) section 3 a, [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), and the "Context-map links implied" section of every notes file in this folder. A row was drawn only if it rests on one of those sources and names both subdomains. Each new or changed row cites its item (Q-xxx) or Board answer (C-xx) in its own text. No graph, catalog, tool design or generated file was edited by hand.

## Section 3 a work items

| Item | Maps and rows | Done |
| --- | --- | --- |
| W-01 Q-026 | Management section 1: new row Accounting & financial reporting → Enterprise risk (main branch; only the loss and the risk entry) | Drawn |
| W-02 Q-028 | Management section 1, Compliance → Accounting & financial reporting | Already widened in the first carry-through (stage 3); no change |
| W-03 Q-030 | Management Product Teams row "Governance" (limits, escalations) widened with "direction on a risk treatment the team and Enterprise risk did not agree, returned to the team"; Product Team mirror (Consensus decisions & escalation, outcome of an escalation) widened the same way | Widened, both maps |
| W-04 Q-032 | Management: the Compliance row split into "Trade-compliance programme out; each product's classification back, from Product engineering" and "Trade-screening referrals in, from Sales & customer contracts; the screening result out". Product Team: the Product engineering row narrowed to the programme and the classification; the existing Sales & customer contracts screening row stays | Split and narrowed, both maps |
| W-05 Q-024, C-15 | Management Payables row widened: "or above them with the Management Team's recorded decision". Governance row notes that above-limit purchases are decided by Above-limit purchase decision (C-15). No new row (Governance and `pt-finance` agree row 293 / Product Team line 264 already carry it). Product Team mirror unchanged | Widened |
| W-06 Q-083, C-14 | Management section 1: new row Project management → Enterprise risk (both ways), the Management Team's own risk report from Team risk reporting | Drawn |
| W-07 Q-078 | Removed Product Team "DevOps \| delivery risk; risk insight back" and Management "Product Teams \| Enterprise risk \| Delivery risk; risk insight back" | Removed, both maps |
| W-08 Q-082 | Removed "to be confirmed by `bss-data-management-security`" from Business Support section 1 (Records management & retention → Intellectual property support) and from the Automation & agent tooling finding row in the Business Support and Technical maps | Done, both maps |
| W-09 Q-085 | New finding row Reliability & observability practices → Security operations & incident response | Drawn, Technical and Business Support maps |
| W-10 Q-086, C-02 | The three outward "put to the board through Governance" rows made Two-way with "; the board's answer back through Governance": Management (Product Teams, Business Support, Technical), Business Support, Product Team (line 284 option, as `pt-management` chose) and Technical | Done, all four maps |
| W-11 Q-088 | Management row Strategy → New investor relations made both ways: the request; financial diligence findings back | Done |
| W-12 Q-089 | New rows Pricing, budgeting & expense advisory ⇄ New product & ontology proposals, and ⇄ Pricing & subscriptions; "pricing, expense, budget and funding advice" narrowed to "expense, budget and funding advice"; "and Pricing & subscriptions" dropped from the P&L row | Done, Product Team and Business Support maps. The drop was also applied to the Product Team mirror (line 317), which no source names: **please confirm** |
| W-13 Q-095 | "Dispute of a figure that feeds pay" widened to "Dispute of a figure in an explained P&L" | Done, both maps |
| W-14 Q-097 | Compliance → Marketing methods & training, each map with its own agreed wording | Drawn, Management and Business Support maps |
| W-15 Q-100, C-27 | New two-way row Purchasing & outside services ⇄ Security policy & risk (vendor check request; signed-off result back as advice) | Drawn, both maps |
| W-16 Q-104, C-06 | New row Talent acquisition → Business Support Membership & hiring (approval, decline or withdrawal); the first-day row stays. C-06 confirmed `record-withdrawal`, so all three outcomes have an emitter | Drawn, both maps |
| W-17 Q-129 | IP row widened with "licence advice for the bundle, on the team's request". The Product Team map already had the mirror (Business Support table, Catalog stewardship & change control), so it was widened, not added; Q-129 forbids a second row | Widened, both maps |
| W-18 Q-084 | New rows Technology research & experiments ⇄ Strategy (research partnership) and ⇄ Contract support (research agreement, "or that none was made" in both) | Drawn, Technical, Management and Business Support maps |
| W-19 Q-054 | Technical map, Business Support table: mirror "Team budget & profit-share allocation \| the team's calculated share of company profits for a period, from Profit participation calculation" | Drawn |
| W-20 Q-139 | New two-way row Product succession & continuity ⇄ Product portfolio management (report that the steps are done; confirmation of completion back) | Drawn, both maps |
| W-21 Q-051 B | Management row "TMLU procedures" widened to "published once and sent to both TMLU facilitation and Responsibilities & TMLUs"; Business Support map: new row Responsibilities & TMLUs, "The TMLU procedures in force and their changes, from Governance" | Done, both maps |

## Board answers and notes rows

| Source | Maps and rows | Done |
| --- | --- | --- |
| C-01, Q-036 round 3 | Employment & separation → Responsibilities & TMLUs: notice that a termination case concerning a member has started, after the member is told; the original TMLU is to be handed to Governance; never the grounds; its own row, separate from the departure notice. Drawn for the Product Team, Business Support and Technical Team (both maps each) and inside the Management map for the Management Team's own members | Drawn. Receiving subdomain for Business Support and Technical taken from their `tmlu-record-keeping` `part_of` (as `mgmt-human-resources` and `tech-team-management` note); for the Management Team's own members it follows the other teams (asked for by `mgmt-team-management`): **please confirm** |
| Q-036 | Withdrawal of `mgmt-strategy-governance`'s widening of row 331 and its mirrors | Nothing to withdraw: that widening (the "cue" clause) was proposed but never drawn in any map |
| Q-050 | Management section 1: Governance → Responsibilities & TMLUs, "The TMLU procedures in force and their changes" | Drawn: `apply-2/mgmt-strategy-governance.md` states "I **agree** to the new row" |
| C-14 | See W-06 | Drawn |
| C-19, Q-072 | Management section 1: Procurement → Disputes & claims, "Contract facts for a vendor claim" (`mgmt-risk-compliance` agrees in its notes) | Drawn |
| C-20, Q-073 | Management section 1: Workplace technology & support → Employment & separation, a leaver's device not returned, for Employment & separation's decision (remote lock at once; remote wipe only after the legal-hold check clears) | Drawn (Q-073's command `record-device-not-returned` tells Employment & separation) |
| C-29, Q-126 | Advancement & transfer pathways (Transfer candidate availability) → Product portfolio management, members available for selection, only for a new team's first members or a rebuild, never replacing a running team's own selection | Drawn, Technical and Management maps |
| C-11 item 5, Q-081 | Removed "receiving subdomain to be confirmed" from the five usage-report rows (Business Support section 1, Technical and Management tables, and the Technical and Management maps' mirrors) | Done |
| C-11 item 4, Q-080 | Management Enterprise risk → Governance, treatment disagreement | Already carried by the row; no change |
| Q-093 | Customer success & accounts ⇄ Governance: above-limit credit or refund, the request; the recorded exception or decline back | Drawn, both maps |
| Q-126 | "pipeline tooling, CI checks" widened to "... and release practice" | Widened, Technical and Product Team maps |
| Q-126, tech2-030 | Standards → Reliability & observability practices: the approved backup and recovery requirements in force, for a revision | Drawn, Technical and Management maps. This is the row Q-126 asks the cartographer to confirm; the Technical steward may now retire `tech.undecided.approved-backup-requirements-route-to-practice` |

## Not drawn

| Source | Row | Why |
| --- | --- | --- |
| `pt-management` item 3 (Q-112, Q-113) | Widen "Membership & hiring \| screened candidates" to name the screening request and the hiring-ended notice | Labelled a Proposal, and no source gives a label; the events travel on the existing two-way row |
| `pt-finance` (C-15) | Add "the decision back" to Product Team line 264 | No source words it; Q-024 says the decision comes back on that row as drawn |
| `mgmt-shared-operations` (C-16) | Widen the Technical Team to Shared services management readiness row with "what gives way back" | No source names the wording |
| `mgmt-shared-operations` (C-17) | Break-glass request from the dependent team to Workplace technology & support | No source names the row or its subdomains |
| `tech-architecture-standards` (Q-123) | A row carrying another team's request into Technical standards | No source names its subdomains or label |
| `pt-product-development` (C-26) | Purchasing & outside services → DevOps, "the decision to leave the vendor" | Not asked for by any source; no such row exists |
| `tech-experimentation-innovation` | Two inside-Technical rows from Technology research & experiments | Not agreed as rows by any source (the agent says so) |
| `mgmt-strategy-governance` (Q-047) | Governance corporate records → Disputes & claims, served papers ("row 82") | "Row 82" is a code row in `mgmt-risk-compliance`'s round-1 table, not a context-map row; no source gives a context-map row |
| C-26 item 3 (Q-064), C-30's role-and-rename Proposal, C-31's optional edge | none | Held open by The Board |

Checked, no change needed: the Product Team map mirrors Business Support's consensus-facilitation row (`bss-coaching-advice`); Governance → Talent acquisition (board appointees) is already drawn.

## Diagrams

`python3 scripts/generate_diagrams.py` rewrote 18 diagrams. `--check` passes. It reports three rows it could not draw, all present before this apply and unchanged: Management "The subdomain that asked (named in the message)", Product Team the same, and Business Support "Security operations & incident response (with Privacy & data protection)". The changed diagrams were rendered to PNG and looked at; labels do not overlap and no layout change was needed.

Interface counts after the apply (from the image blocks): Management–Technical 42 / Technical–Management 42; Management–Business Support 79 + 1 not drawn / Business Support–Management 80; Business Support–Technical 31 / Technical–Business Support 31. The Management–Product Teams (51) and Product Team–Management (54) counts, and the Business Support–Product Teams (55 + 1) and Product Team–Business Support (60 + 1) counts, differed before this apply too, because some team-level Management and Business Support rows cover more than one Product Team subdomain; this apply did not widen the gap. No count in the prose of the four maps needed changing.

## Open

- Confirm the Management Team's own receiving subdomain for the case-start notice (Responsibilities & TMLUs).
- Confirm dropping "and Pricing & subscriptions" from the Product Team mirror of the P&L row (line 317).
- The graphs were being edited by the stewards at the same time; the main session should run `python3 scripts/generate_diagrams.py` again after they finish, because the role diagrams and subdomain labels come from `graph.yaml`.
