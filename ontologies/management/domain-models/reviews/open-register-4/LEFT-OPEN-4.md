---
id: mgmt:review/open-register-4-left-open
status: draft
owner: mgmt:subdomain/governance
sources: [FINAL-SET.md, BOARD-ANSWERS.md, APPLY-4.md, apply-4/]
---

# What the fourth open register leaves open

The apply of the fourth open register is done (11 December 2026). The 29 domain agents, one steward per team and the cartographer changed their files (notes in [`apply-4/`](apply-4/)). The main session then renamed seven tool operations whose verbs the tool check refused, gave approvals to three operations, and deleted one stray empty file. All eight checks pass.

Totals: tool check "OK: 694 tool designs, 2976 operations (2117 open), 643 event references, 195 warning(s)"; "Coverage: 694 of 705 capabilities have a tool design. Realization: 184 build, 405 buy, 54 manual, 18 not_decided, 33 provider_handover". Catalog check "coverage: 705 of 705 capabilities have a catalog entry, 693 a specification, 693 a contract; 6 slot(s) of common journey shapes are written once"; 0 errors.

Format as in [`../open-register-3/LEFT-OPEN-3.md`](../open-register-3/LEFT-OPEN-3.md). Part 1 lists changes made by reading a source rather than by its exact words, with the confirmation needed. Part 2 lists points that need a decision. Part 3 lists work not done. Marks: **[owner]** would change a capability's owner, **[stages]** a journey's stages, **[outcome]** a specification's outcome.

## Part 1: To confirm

**Answered on 11 December 2026:** see [`CONFIRMATIONS-4.md`](CONFIRMATIONS-4.md). 24 points were confirmed as applied; L4-02, L4-17, L4-21 to L4-26 were answered one by one. Parts 2 and 3 stay open.

### Error codes

- **L4-01. Codes retired by reading the decisions** (`apply-4/steward-*.md`). The four stewards retired 50 codes (Management 9, Business Support 9, Product Team 18, Technical 14), each after a search showing no contract table or tool design lists it. Confirm each retirement stands. Codes still cited only in prose and competency questions are listed in each steward's notes.
- **L4-02. `bss.undecided.plan-against-funding-envelope`** (`steward-business-support.md`). Retired by inference from bss4-046, which does not name the code. Confirm. **[outcome]** (guarantee 8 of `funding-and-phasing-options`).
- **L4-03. Retirement that waited on the cartographer's rows** (`steward-management.md`, `steward-technical.md`). `mgmt.undecided.continuity-input-link-not-agreed` was retired on the condition that the three continuity rows are drawn; they are. `tech.undecided.migration-method-route-not-agreed` was not retired; its rows are now drawn. Confirm the first stands and say whether to retire the second.
- **L4-04. Management codes proposed by agents and added** (`steward-management.md`): five (`preservation-where-accounting-may-be-implicated`, `billing-end-before-wind-down-notice-period`, `unclaimed-property-state-not-known`, `service-performance-review-not-held`, `venture-envelope-beyond-portfolio-envelope`). Retry values for two are "not stated". Confirm names and meanings.
- **L4-05. Business Support codes added** (`steward-business-support.md`): `own-tmlu-record-disposal-not-approved` and `finance-hold-implication-not-judged`. Confirm.
- **L4-06. Product Team codes added** (`steward-product-team.md`): eight, with meanings taken from the domain agents' contract rows (three from `pt-product-ontology`). Confirm names and meanings.
- **L4-07. Technical codes marked Proposed** (`steward-technical.md`): five (feedback summary names a member; feedback and decline record under legal hold; two retention-not-passed). Two rest on P-29 and P-74, which still need evidence. Confirm.
- **L4-08. `mgmt.undecided.service-agreement-disagreement`** (`steward-management.md`). The route is decided (mgmt4-036 A), but the code kept its `undecided` name. Keep, or rename to a settled class (four files cite it).

### Events, flags and wording proposed by agents

- **L4-09. Event ids named by agents** (`bss-people-enablement.md`, `pt-customer-experience.md`, `pt-go-to-market.md`, `bss-financial-advisory.md`, `mgmt-shared-operations.md`). Business Support `screening-requested` and `training-requested`, Product Team's two customer-experience ids, `pricing-advice-requested`, `agreement-realigned`. Confirm the ids.
- **L4-10. `agreement-realigned` uses the capability contract as its cross-domain contract** (`mgmt-shared-operations.md`) because the template has no event inside one domain. Confirm.
- **L4-11. Personal-data flags set as Proposals** (`mgmt-shared-operations.md`, `mgmt-strategy-governance.md`, `pt-management.md`): `list-held-critical-accounts`, `price-exception-decided` (event and outputs differ), and new Product Team inputs. Data Management & Security has not reviewed them.
- **L4-12. Kind in doubt** (`mgmt-strategy-governance.md`, `bss-legal.md`, `pt-finance.md`, `pt-product-evolution.md`, `tech-talent-development.md`): mgmt4-037, pt4-044, pt4-054, tech4-071 and tech4-072 may be policy, not team design. They were written as the consent answer; if treated as policy the same text stands as a Proposal. Confirm the kind.

### Map rows and graph

- **L4-13. Rows widened or drawn without a source row of their own** (`context-maps.md`): the Compliance to Records management & retention route drawn by widening the legal-hold row (C-06, R-01); Business Support Membership & hiring to People-practice training "back" (no new decision); Technical Project management to Enterprise risk made two-way. Confirm.
- **L4-14. Labels on the tech4-046 rows** (`context-maps.md`). The wording is the owners'; `tech-experimentation-innovation` asked for it to be confirmed.
- **L4-15. Management coupling pairs** (mgmt4-058). Pair 5 is drawn by widening the "All domains to Risk & Compliance" row; pair 4 carries Human Resources' condition. Confirm the six as drawn.
- **L4-16. Outside employee relations investigator role** (`steward-management.md`). The two agents differed on its domain edges; the steward took both (Human Resources and Strategy & Governance). Confirm.
- **L4-17. `mgmt:journey/escalated-deadlock-resolution` stage 3** (`steward-management.md`). Roles added (R-12) reading "stage 3" as the receipt. Confirm the stage. **[stages]**
- **L4-18. R-12 against the recommendation of `tech-team-management`** (`BOARD-ANSWERS.md`). Option A taken; Technical recommended B, `pt-management` said A and B could fit. Confirm.
- **L4-19. P-36 against the recommendation of `pt-finance`** (`BOARD-ANSWERS.md`). Option A taken (set per venture); Finance recommended B. The two figures are Proposals, "not checked against a Durion number". Confirm.
- **L4-20. C-04 placement** (`mgmt-finance-investor-relations.md`, `bss-financial-advisory.md`). Profit for profit sharing is written in Management's policy entry as Business Support Financial Advisory's definition; Business Support's and the Product Team's files cite it. Confirm that placement.
- **L4-21. R-01, the controller-fraud branch** (`mgmt-risk-compliance.md`, `context-maps.md`). Read as always "implicated", so only the loss amount and the control failures go to Accounting. The cartographer left that row unchanged. Confirm the reading. **[outcome]**
- **L4-22. tech4-061, backup and restore tooling** (`tech-delivery-practices-tooling.md`). Read as neither observability nor monitoring tooling, so it stays in Backup and recovery practice, and a code was retired there. Confirm. **[owner]**
- **L4-23. pt4-060, "Durion people"** (`bss-data-management-security.md`). Read as Durion's own people, services and agents, as opposed to customers. If people only, agent identities need a home. **[owner]**
- **L4-24. Where P-18 disposal sits** (`pt-product-development.md`). The Product Team writes migration disposal; the closure case is in the Business Support entry. `bss-data-management-security` has not agreed. **[owner]**
- **L4-25. P-16 against Technical AI & Agent Engineering 7** (`tech-ai-agent-engineering.md`). Who holds a shared model contract at first use. Needs `bss-procurement-advisory` and `mgmt-shared-operations`. **[owner]**
- **L4-26. R-08 against Finance other 18** (`pt-finance.md`). A model-provider exit reaches the team's purchasing coordinator directly (R-08) or through Product engineering (guarantee 8). May be read together; no source says so. Not applied. **[outcome]**
- **L4-27. P-03 cap read as not yet set** (`pt-finance.md`). The three credit-or-refund codes stay until a dollar figure exists. Confirm.

### Tools and main session

- **L4-28. The main session's seven operation renames.** `delete-expired-feedback` to `dispose-expired-feedback`; `receive-risk-insight` to `record-risk-insight` (Business Support and Technical); `close-withdrawn-hire-records` to `record-withdrawn-hire-closure`; `close-facilitation-request` to `record-facilitation-request-closed`; `write-feedback-summary` to `record-feedback-summary`; `delete-raw-feedback` to `dispose-raw-feedback`. Operation and permission ids changed. Confirm names.
- **L4-29. The main session's approvals.** Both `record-risk-insight` operations: approver is the team's work coordinator. `issue-wind-down-notice` (Management): approver stated in words as not named yet. Confirm.
- **L4-30. Rebuilt access capabilities** (`steward-technical.md`). `tech:access/placed-person-admission` and `tech:access/product-team-innovation-intake` were rebuilt from their permissions' descriptions after an overwrite, so labels and descriptions are new wording; the research-partnership one was restored word for word. `tech-team-management` and `tech-experimentation-innovation` to compare with the earlier text.
- **L4-31. Four access capabilities given new ids** (`steward-technical.md`) to stop the generator's duplicate-id fault. Confirm.
- **L4-32. Licences corrected on eight Business Support RAG entries** (`steward-business-support.md`). One was named; seven more had the same fault (Cornell LII pages of US text). Confirm.

## Part 2: To decide

### Team design

- Where the venture envelope reaches the books, and who receives "the first budget" (C-08; mgmt-finance 3, mgmt-strategy 3).
- What Capital planning does when a venture envelope comes back beyond the portfolio envelope; whether the Business Support, Technical and Management Teams have an envelope.
- Where a supplier invoice after the 90-day window is booked (pt4-049).
- Where the Management Team's own team purchase is recorded (mgmt4-037).
- Which capability and event carry the P-09 stall notice (none defined on any side).
- Which capability holds the break-glass request, the event that records its use, and a departing holder.
- The records-to-preserve route (C-06): receiving operation, contract, confirmation back.
- Compliance to Accounting & financial reporting row: the two agents disagree on what it carries.
- Reserved-matter referral: which row and which operation (placed on `hand-over-identification-request`, marked open); trade-compliance input placed on `hand-over-counsel-question` as "nearest fit".
- Stage and row for engaging the outside investigator (R-02); the stage 2 gap of the management-member complaint journey; a corrective outcome where the decider is not named.
- tech4-074 pairs 1 to 6; pt4-068; tech4-031.
- Where `bss4-063`'s pattern check sits; whether Records management & retention covers the methods archive (C10).
- Whether Product Team's P-22 and P-32 mean the same by "security"; whether the between-quarters report (bss4-060) applies to the Product Team and the Technical Team.
- Technical: one escalated-matters contract or three; no return event or withdrawal operation; where decline records are kept and how disposal is confirmed; P-35 for the Technical Team.
- Whether `data-protection-impact-checks` `requires` `recruiting-partner-search` (contract and graph disagree).
- Which side owns the prefix row (pt4-064) and which operation receives a prefix entry.
- Receiving team's consensus on a transfer (pt4-044): row or input fact; stage 8 of backup journey; retirement coordinator at stage 9.
- A credit covering several products (P-17); what is done with a held profit share or bonus portion; the Management and Business Support shares' base (P-12); the funding envelope into the first operating budget.
- How a shared-vendor list and a second team's use reach Procurement and Sourcing advice (P-16).
- Who masks, how, and how masking is recorded (C-05).
- Own deadlock handling question 6 (hiring decision after The Board's direction); parked C15, C19, C20, C26, C27, C43, C45, C50, C51.

### Policy

- Dollar figures and percentages waiting for the first operating budget or accounts: P-03 cap, 1% and 5% shares, reserve percentage, Management share, delegated limits, sandbox line, 10% share checks.
- Masking method (C-05); retention periods (P-20 restart on revision, P-24 record kinds, C10 archive); "aggregated" minimum group size (pt4-024); P-39 computation rule; P-07 0.5% figure "not checked"; risk-appetite sentences.
- mgmt4-059: Standards decision, needing the CTO's agreement and Management consensus.
- P-13 and P-14 agreement marks; P-14 governing law; reminder content; P-12 timing for Technical; tech4-093 public data; whether a mandatory-change method waits for a replacement vendor; where P-25's entry sits.
- Positivity IP ownership (E-04, domain map open question 10).

### Role

- Who gives each team's member count (bss4-056).
- Which Technical role requests screening and training; who is Mentor and Talent pathway steward.
- R-13 and R-27 both put payment-run release and preservation with the Financial controller; `mgmt:access/treasury-controls-administration` still owned by the Treasurer.
- Whether `mgmt:role/financial-controller` stays at stage 3 of `over-limit-purchase-advice`.

### Evidence

- E-01 (licence check), E-02 (states), E-03 (hosts) block: bss4-080, 082, 084, 086, 087, 090, 091, 094; pt4-090, 092, 094, 096; tech4-090, 092, 094, 096; P-27 to P-29, P-74; mgmt4-076 to 078; C20 (FASB text); P-11 sanctions; P-15 bid guidance; P-39 survey law; P-43, P-48.

## Part 3: Not done

- Competency-question retests (bss4-012, tech4-018, `pt-ending-02`) and questions citing retired codes.
- 195 tool-check warnings: events no design consumes or emits, event ids not yet named.
- Standards proposals tech4-025, 026, 027 (no folder named).
- Template and script changes tech4-053 and tech4-054.
- `generate_tools.py` duplicate-id behaviour (new bundle repeats the id of a described one).
- Cross-domain contracts not written: C-06 route, tech4-046, pt4-064, pt4-066 (Management side), mgmt4-055 and pt4-061 adoption rows, tech4-058 back direction, tech4-073 link 2, Technical team report and case-start notice, emergency-referral row, launch review to Product roadmap, signature routing approval, C50, risk-insight rows.
- Scenarios for new guarantees (Product Team Finance and Go-to-market, `legal-hold-handling` 15, Tech).
- Graph edges for other teams' nodes not added; descriptions without wording (Observability pattern adoption, Shared model fault notification); glossary "Deadlock" and "Vendor"; "direction" wording in a generated permission and one glossary term; credit and refund wording sweep (bss4-019).
- Evidence rows; `pt:access/go-live-readiness-check` grouping check; `placed-person-admission.yaml` contract note; context-map rows listed as not drawn in `context-maps.md` section 5.
