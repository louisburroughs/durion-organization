---
id: mgmt:review/open-register-4-apply-context-maps
status: draft
owner: context-map-cartographer
---

# Context maps: the fourth open register (11 December 2026)

Only the four `context-map.md` tables and the two hand-kept `domain-coupling.dot` files (Management, Technical) were edited. `python3 scripts/generate_diagrams.py` was run and `--check` passes. The only rows it cannot draw are the two that were already undrawn ("The subdomain that asked (named in the message)", Management line 441 and Product Team line 364). The changed diagrams were rendered to PNG and looked at: no overlap needing a layout change. Alt counts are rewritten by the script. No subdomain was added, so `generate_agents.py` was not needed.

Abbreviations: M = Management, B = Business Support, P = Product Team, T = Technical map. Rows in a team's "Other Durion teams" table name only the map's own subdomain; the other team's subdomain is in the label (the script reads it that way).

## 1. Drawn: new rows

| Row | Source | Maps |
| --- | --- | --- |
| Standards to Enterprise risk, approved backup and recovery requirements | mgmt4-056 row 1, option A | M (internal) |
| Workplace technology & support to Enterprise risk, which critical accounts are held for emergency access (never credentials) | mgmt4-056 row 2 | M (internal) |
| SRE to Enterprise risk, recovery test results, a report and never a gate | mgmt4-056 row 3 | M and P |
| Product portfolio management to Product succession & continuity, signed sale or spin-off terms and IP assignment (label A) | pt4-066 | M and P |
| Workplace technology & support to Reusable frameworks & components, corporate adoption recorded in the register | mgmt4-055, R-28 | M and T |
| Catalog stewardship & change control and Shared semantic model registry, two-way (label A) | pt4-064 | P and T |
| API documentation & contract tooling to DevOps, fault warning, advice only | tech4-056 | P and T |
| Product economics & profit participation to Team budget & profit-share allocation, the Management Team's own share | bss4-047 | M and B |
| Procurement to Sourcing & purchasing advice, published list of shared vendors, decides nothing | P-16 (The Board) | M and B |
| Contract support to Automation & agent tooling; Contract support to Technology research & experiments (two rows, two-way) | tech4-046 | T and B |
| Technology portability & migration methods to Component sourcing (build or buy), two-way | tech4-073 link 2 | T (internal) |
| Technology portability & migration methods to CI/CD practices & pipeline tooling, two-way | tech4-060 part 3, tech4-073 link 3 | T (internal) |
| Membership & hiring (each of the four teams) to Service usage & demand reporting, member count only | bss4-056 | P, T, M, B (each team's map, and B internal) |
| Contract support to Service usage & demand reporting, count of deal requests | bss4-058 | B (internal) |
| Corporate adoption row for Architecture & Standards to Product Teams and the Management Team, open host service | tech4-074, the four settled points | T (coupling table and `domain-coupling.dot`) |
| Six Management coupling pairs with Team Management (see section 4) | mgmt4-058 | M (coupling table and `domain-coupling.dot`) |

The bss4-038 split is done too: Business Support's row "Security operations & incident response (with Privacy & data protection)" is now one row per subdomain (same label, so the Product Teams diagram has one more link).

## 2. Drawn: widened labels

| Row | Change | Source | Maps |
| --- | --- | --- | --- |
| Product portfolio management to Capital planning; Capital planning to Product portfolio management | venture envelope brought back first; the portfolio funding envelope and its conditions | C-08, C39 | M (internal) |
| Business Support Consensus facilitation & escalation support and Management Consensus decisions & escalation | "that help has ended and the steps already taken, back" | bss4-042 | M and B |
| Records management & retention (legal hold requests) and Compliance | adds "which records to preserve under a hold on finance records that the Records manager places, never the matter behind it". This is the Compliance to Records management & retention route C-06 names; it is drawn by widening the existing legal-hold row, not as a second row | C-06, R-01 | M and B |
| Governance escalation row (Product Team Consensus decisions & escalation) | adds the team's withdrawal of an escalation and The Board's answer on the Management Team's referral | pt4-038, bss4-059 | M and P |
| Billing data row and the configuration row (Pricing & subscriptions) | subscription end at off-boarding or retirement; withdrawal of a retired product's plans | pt4-043 | M and P |
| Purchasing & outside services and Sourcing & purchasing advice, "sourcing and vendor advice" | two-way: the team's optional request for budget and limit guidance | pt4-052 | P and B |
| Recruiting partner sourcing to Membership & hiring | "the check results (vendor security and privacy impact)" | bss4-054, pt4-041 | P and B |
| Advancement & transfer pathways and the Product Team's Membership & hiring | adds the hand-over of a selected, consenting member's skills and development needs | tech4-070, C-29 | P and T |
| Advancement & transfer pathways and Business Support's Membership & hiring | same, and the row becomes two-way | C50 (settled in substance), C-29 | B and T |
| Reusable frameworks & components and Product engineering | adoptions recorded in the register by the adopting team's Product engineer | pt4-061, R-28 | P and T |
| Technology portability & migration methods and Product engineering | adds "the method for a mandatory change, as help to meet it" | tech4-060, tech4-073 link 1 (A) | P and T |
| CI/CD practices & pipeline tooling and Shared services management | two-way: the declared mandatory change starts the tooling; the tooling back | tech4-060 part 2 | M and T |
| Reliability & observability practices and Technical standards (Technical internal) | two-way: check definitions of the approved requirements back | tech4-058 | T |
| MCP tool generation and Security operations & incident response | "security-relevant generator fault (P-14), an over-granting mapping among them" | tech4-052 | T and B |
| Technology research & experiments and Strategy | the wording of mgmt4-052 (the Technical row already had it) | mgmt4-052 | M |
| Project management (Technical) and Enterprise risk | one-way becomes two-way with "risk insight back", to match the Management row | mgmt4-041 | T |
| Customer support to Catalog stewardship & change control | adds "and suspected catalog errors" | pt4-062 | P (internal) |
| Business Support Membership & hiring to People-practice training & materials | adds "the training and materials back", as on the Technical and Management rows | bss3-028 (the people-enablement note; no new decision) | B (internal) |

## 3. Checked, already drawn: no change

mgmt4-011 and pt4-023 (above-limit credit or refund, both maps); pt4-030 and Q-139 (retirement report and confirmation, both maps); the Product Team Project management risk report rows (mgmt4-041); the break-glass rows (pt4-039, mgmt4-018, all four maps); the escalation rows in B (bss4-059: no new row); bss4-063 (Team & individual coaching to Organizational well-being, already in both maps, B line 362 and M line 380); bss4-054's Privacy & data protection row; pt4-027, pt4-029, pt4-069, tech4-056's CI/CD row, tech4-059 (late notice, both maps); tech4-063; the Product Team's Revenue collection & billing operations to Business analytics row (pt4-028); mgmt4-018.

## 4. Domain coupling

**Management (`domain-coupling.dot` and the "Between domains" table), mgmt4-058.** Team Management was not in the diagram. The six pairs, as `mgmt-strategy-governance` proposed and the consent round settled, with `mgmt-human-resources`' condition on pair 4:

1. Strategy & Governance to Team Management: conformist.
2. Team Management to Strategy & Governance: published language.
3. Team Management to Human Resources: customer-supplier, ACL in HR (the bonus allocation to be paid crosses here, to Payroll & benefits).
4. Team Management to Finance & Investor Relations: customer-supplier, ACL in Finance (the team budget and the cost only).
5. Team Management to Risk & Compliance: covered by the existing "All domains to Risk & Compliance" row; the arrow is drawn and the row now reads "All domains (Team Management included)".
6. Human Resources to Shared Operations: published language, ACL in Shared Operations (joiner or leaver notice and device status only).

A Team Management node and six arrows were added to the dot file; the table has five new rows. Counts: the table went from 7 to 12 pair rows. The diagram's `alt` has no count.

**Technical (`domain-coupling.dot` and the "Between domains" table), tech4-074.** Only the four settled points of `tech-architecture-standards`: one new row, Architecture & Standards to Product Teams and the Management Team, open host service, drawn as two arrows (to Product Teams and to the Management Team node). Points 2 and 3 add no row (lines 133 and 134 cover them), and point 4 is folded into the new row; the existing customer-supplier row to the Management Team stays. Pairs 1 to 6 of `tech-team-management` are not agreed and were not drawn. pt4-068 (Product Team coupling) was not done: no owner answered, and the Product Team's `domain-coupling.dot` was not touched.

## 5. Not drawn, and why

| Item | Reason |
| --- | --- |
| Compliance to Regulatory & compliance advisory ("whether Accounting may be implicated in a hold") | R-01 names the role and the step, not the row; `bss-legal` says it needs `mgmt-risk-compliance` to confirm the wording, and no answer is on file |
| Management row Compliance to Accounting & financial reporting (line 87) | the notes disagree. `mgmt-finance-investor-relations` asks to add the Compliance officer's judgement; `mgmt-risk-compliance` says the row no longer carries "what to preserve" on this branch (C-06). The row was left as it is until the two agree |
| Product portfolio management to Accounting & financial reporting (venture envelope reaching the books) | no source names the message; `mgmt-strategy-governance` has not agreed |
| Employment & separation to Procurement (engaging the outside investigator; findings route) | no source names both subdomains |
| Business Support Records management & retention to Technical Mentoring & skill growth (hold on raw member feedback) | P-28 names no row |
| Technical Advancement & transfer pathways to the Management Team's Membership & hiring (K-26 row) | C51 is parked until its contract is written |
| Project management to CI/CD practices & pipeline tooling and to Technology portability & migration methods ("cannot be ready in time", tech4-031) | tech4-031 is in no round outcome or FINAL-SET; only `tech-team-management` asks for it |
| Team budget & profit-share allocation to Tools-development sandboxes (P-23) and Project management to Technology research & experiments (P-25) | implied, no source row; needs `tech-team-management` |
| Service usage & demand reporting to Enterprise risk | C15 stays parked |
| Recruiting partner sourcing to the Management Team's Membership & hiring | `bss-people-enablement` mentions the Management Team, but only the Product Team and Business Support rows exist and no source asks for a third |
| Technical map `tech4-074` pairs 1 to 6; Product Team `pt4-068` | not agreed (see section 4) |
| Not changed on purpose: row 421 in Management (fraud branch: "Accounting & financial reporting is told only what to preserve") and Business Support's matching row | outside C-06's finance-hold case; `mgmt-risk-compliance` to say if it also changes |

## 6. Open points

- The Compliance to Records management & retention route (C-06) has a context-map row now, but still no cross-domain contract or operation (see `bss-data-management-security.md`). 
- The label wording on the tech4-046 rows is the owners' (`tech-ai-agent-engineering`, `tech-experimentation-innovation`); the latter asked for it to be confirmed.
- Business Support's row for the tech4-070 hand-over (C50) has no contract yet.
- The Technical map's "Why" for the new internal rows cites only the item ids; if a reader needs the reasons in plain words, the domain agents should supply them.
