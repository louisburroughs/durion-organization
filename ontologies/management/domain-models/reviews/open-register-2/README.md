---
id: mgmt:domain-model/review/open-register-2
status: draft
owner: Management Team (Governance)
---

# Second open register: everything still unsettled, merged

This is step 2 of the `settle-open-items` skill, run on 9 December 2026 under [`BRIEF.md`](BRIEF.md). It is the one list of every item the first open register ([`../open-register/`](../open-register/README.md)), The Board's confirmations ([`../open-register/CONFIRMATIONS.md`](../open-register/CONFIRMATIONS.md)), the journey-branches open questions and Management domain map open question 13 left unsettled, sorted by kind (S settled, W work, T team consensus, P policy content, R role question, E evidence, and D duplicate after this merge). It is built from the four team registers in this folder. It lists and sorts; it settles nothing and invents nothing. Round 1 of consent takes the T items below; nothing here has been put to a team yet.

## How the merge was done

- 14 rows were found to repeat a row in another (or the same) register and were changed to kind **D** with a note starting "duplicate of <id>" (the former kind and note follow it). The row kept is the one in the register of the team whose agent the source names first; where that was unclear, the Management row was kept. Kept and dropped rows: bss2-024 (kept mgmt2-007), bss2-013 (mgmt2-027), tech2-005 (mgmt2-052), tech2-065 (mgmt2-098), pt2-029 (mgmt2-047), pt2-046 (bss2-016), pt2-058 (bss2-014), bss2-007 (pt2-008, which also names the third code), bss2-008 (mgmt2-067), bss2-063 (bss2-005), pt2-037 (mgmt2-074), tech2-007 (bss2-056), bss2-069 (mgmt2-001), pt2-031 (pt2-022). Ids never changed; the D rows stay in their registers.
- Rows that look alike but are each team's own carry-through in its own files (the reword of the "knock-on effects not yet carried through" Decisions rows, the TODO descriptions, the events no tool design consumes, the retests of competency questions, the Component sourcing proposals) were not merged.
- The "Counts:" line at the foot of each register file is the compiler's own and was not edited; the counts below replace it.
- Kinds were not changed except to D. The T rows were each read against the question "is this a design choice a team can settle?"; the doubtful ones are listed in "Rows whose kind is in doubt". "With" agents are domain agents only (the 29 `mgmt-`, `bss-`, `tech-` and `pt-` agents), taken from each row's owning agents and its note; support agents named in a note are not listed.
- S rows were not re-checked beyond what each register cites, except where a T row cites a decision that another register marks S (see the doubts).

## Counts after de-duplication

Rows per kind per team (D rows are duplicates and are not items).

| Team register | S | W | T | P | R | E | Items (without D) | D | Rows |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Management Team | 5 | 19 | 33 | 18 | 17 | 6 | 98 | 0 | 98 |
| Business Support Team | 10 | 19 | 16 | 11 | 8 | 5 | 69 | 6 | 75 |
| Technical Team | 11 | 19 | 26 | 14 | 9 | 1 | 80 | 3 | 83 |
| Durion Product Team | 6 | 15 | 26 | 11 | 6 | 4 | 68 | 5 | 73 |
| **All teams** | **32** | **72** | **101** | **54** | **40** | **16** | **315** | 14 | 329 |

## T items for one round of consensus, by the team that decides

Each item is "<id>: <question> (with `<other agents>`)", the Item column of the register row. Items that need more than one team are in the next section. There are 44 T items in this section.


### Management Team (agents `mgmt-*`) (15)

- mgmt2-008: Whether `mgmt:domain/risk-compliance` gets a `relates_to` edge to `mgmt:capability/controller-fraud-outside-investigation`
- mgmt2-009: Optional `relates_to` from `mgmt:capability/risk-appetite-setting` to enterprise risk (with `mgmt-risk-compliance`)
- mgmt2-011: Deviation kind for the founder-role case (board states the need, defines the vacancy and selects) in `mgmt:journey/mgmt-member-hiring` (with `mgmt-human-resources`)
- mgmt2-013: Hand-over text of the trigger of `mgmt:journey/mgmt-code-of-conduct-in-team` (with `mgmt-strategy-governance`, `mgmt-human-resources`)
- mgmt2-015: Whether the Human Resources journeys that hand to the leaver journey name the hold-check stage (with `mgmt-shared-operations`)
- mgmt2-022: Whether a context-map row is drawn for the hand-over from Compliance to Employment & separation in the fraud journey (with `mgmt-risk-compliance`, `mgmt-human-resources`)
- mgmt2-031: Who besides Compliance reads the outside investigator's findings (with `mgmt-finance-investor-relations`, `mgmt-strategy-governance`)
- mgmt2-032: Whether the outside-investigation route covers others in Accounting & financial reporting (with `mgmt-finance-investor-relations`)
- mgmt2-033: Whether the outside investigation joins Human Resources' investigation (with `mgmt-human-resources`)
- mgmt2-037: The context-map row by which the approved risk appetite reaches Enterprise risk (with `mgmt-strategy-governance`)
- mgmt2-038: Journey stage that uses `risk-appetite-setting` (with `mgmt-risk-compliance`)
- mgmt2-042: Where the later review of an emergency decision sits (with `mgmt-strategy-governance`)
- mgmt2-054: Whether an exception to a standard has conditions, an end date and a review at lapse (with `mgmt-risk-compliance`)
- mgmt2-060: Whether the reserved-matters list is policy content (with `mgmt-team-management`)
- mgmt2-097: Whether the fraud journey's stage 5 also replaces `financial-fraud-investigation` on the Financial controller route (with `mgmt-finance-investor-relations`)

### Business Support Team (agents `bss-*`) (4)

- bss2-001: Reorder stages 3 and 4 of `bss:journey/new-member-onboarding` so needs are identified before responsibilities are allocated and commitments negotiated; the journey has no needs stage
- bss2-047: Whether `materials-release-under-revision` is raised when a release marked under revision is read
- bss2-054: Which stage of `bss:journey/new-service-introduction` is split (decision Service Management 5)
- bss2-060: Whether Data Management & Security agrees that an AI agent reads only commitment facts (with `bss-data-management-security`)

### Technical Team (agents `tech-*`) (16)

- tech2-001: New capability `ambiguity-criteria-writing` `requires` `domain-modeling-and-context-mapping-method`: keep or drop the edge (with `tech-knowledge-engineering`)
- tech2-002: Widen `tech.not-ready.ambiguity-criteria-not-written` to 'reading criteria not yet approved', or keep two codes (with `tech-knowledge-engineering`)
- tech2-004: Stage 2 gap of `tech:journey/agent-incident-learning` (and the stage 2 agreement it needs from the delivery agent): keep the gap for the move to Automation & agent tooling, or remove it (with `tech-delivery-practices-tooling`)
- tech2-019: No operation records a matter being sent to The Board with each member's position: add one or not
- tech2-021: Whether `ontology-check-integration` and `mandatory-change-tooling` get their own `issue-fault-warning` operation (E&I 4), or the warning stays a guarantee (with `tech-experimentation-innovation`)
- tech2-022: Which operations carry KE 3 (direct tools route to Catalog stewardship) and KE 6 (shared non-adoption) (with `tech-knowledge-engineering`)
- tech2-025: Edge showing that the approval of a version in `domain-agent-method-release` waits on the missed-ambiguity test
- tech2-028: Rename operation `approve-design-system-release` of `design-system-maintenance` (it is the design-quality check, not the release approval)
- tech2-030: Whether the drafting operation in `backup-and-recovery-requirements-proposal.yaml` moves wholesale to `backup-and-recovery-practice` or stays (with `tech-delivery-practices-tooling`)
- tech2-034: Code for the placeholders 'Code to be defined', 'code to add' or 'No code is defined' left in contracts (`cross-context-validation`, `cross-team-migration-method`, `practical-experimentation`, `sandbox-provisioning` (2 rows) and others; 16 lines in 10 Technical contracts) (with `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`, `tech-team-management`, `tech-talent-development`)
- tech2-041: Who runs the ontology check in a Technical Team trial or pattern on a sample application (result is marked 'ontology check missing')
- tech2-042: Which capability of Generalization & validation generalizes a pattern (open question 2 of `portability-pattern-capture`)
- tech2-047: Whether `product-ontology-guideline-drafting` stays related to Standards directly now that it `precedes` `standards-proposal-drafting` (with `tech-architecture-standards`)
- tech2-054: Owner's agreement to the reworded specifications of `commitment-matching`, `responsibility-allocation` and `tmlu-negotiation` ('the role holder has decided the placement') (with `tech-team-management`)
- tech2-055: Typed edge between `advancement-criteria-definition` and `advancement-and-transfer-reporting`
- tech2-064: Does a branch ever need a stage the main route lacks, or a loop back?

### Durion Product Team (agents `pt-*`) (9)

- pt2-002: Edge `support-service-design` precedes the new `support-launch-readiness-confirmation`
- pt2-003: Whether the Account executive keeps `relates_to` `product-launch-coordination` now that sales readiness has its own capability
- pt2-017: Context-map row for the DevOps capability sending delivery risk to Project management ("the existing row" was not found) (with `pt-product-development`)
- pt2-023: Whether `pt-go-to-market` agrees to the row from Sales & customer contracts to Customer support (service levels promised, read); `promised-service-levels-to-customer-support-not-agreed` stays until then (with `pt-go-to-market`)
- pt2-024: The revised draft budget goes to consensus, against the 5 December 2026 decision that changing the budget first does not open the vacancy; and whether a later check may give "fits" (with `pt-management`)
- pt2-032: The detail of the SRE confirmation of a plan's service levels, and how it reaches Pricing & subscriptions (with `pt-product-development`)
- pt2-036: Typed edge from `production-ai-agent-oversight` (SRE) or a DevOps capability to `pt:capability/team-risk-reporting` (none exists) (with `pt-product-development`)
- pt2-050: The row carrying the imposed-change assessment to Product roadmap & improvement; and who writes the entry set of the new capability (the apply notes disagree) (with `pt-product-evolution`)
- pt2-057: Whether the code `catalog-entries-on-withdrawn-source` keeps its `undecided` name now that the route is decided


## T items that need more than one team (cross-team)

Grouped by the register that holds the row (the owning team). The agents of other teams who must take part are given after "with". There are 57.


### Management Team (agents `mgmt-*`) (18)

- mgmt2-002: Whether `mgmt:capability/calculated-allocation-confirmation` `requires` `mgmt:capability/team-and-consolidated-bookkeeping` (with `bss-financial-advisory`)
- mgmt2-003: Reword of the stage 3 `gap` of `mgmt:journey/profit-participation-determination` (with `bss-financial-advisory`)
- mgmt2-004: What the confirmation tests against the books, `calculated-allocation-confirmation` (with `bss-financial-advisory`)
- mgmt2-005: Whether a declined confirmation carries a reason (with `bss-financial-advisory`)
- mgmt2-006: Whether a decline needs its own event id (with `bss-financial-advisory`)
- mgmt2-007: Which existing capability stage 2 of `yearly-pay-rate-adjustment` uses where the decision names only the Business Support subdomain (with `bss-financial-advisory`)
- mgmt2-010: Whether `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision` (with `pt-go-to-market`)
- mgmt2-014: Termination stage 6 of the leaver journey: the row names only voluntary separation (with `mgmt-shared-operations`, `bss-data-management-security`)
- mgmt2-027: Whether Corporate records keeping is a hold-notice holder (with `bss-data-management-security`, `mgmt-human-resources`)
- mgmt2-034: How records are preserved in the outside investigation (with `bss-data-management-security`)
- mgmt2-052: Whether the edge `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` is drawn (with `tech-architecture-standards`)
- mgmt2-053: The three Standards decisions on the Technical Team's contract template, error scheme and graph types (with `tech-architecture-standards`, `tech-knowledge-engineering`, `mgmt-risk-compliance`)
- mgmt2-056: Who decides the corporate bonus rules (with `pt-management`)
- mgmt2-058: Whether a count of exceptions to the team pricing limit is recorded (with `pt-go-to-market`)
- mgmt2-059: Whether a member's own TMLU is a personal stake (part (c) of `pt-099`, stays a Proposal) (with `pt-management`)
- mgmt2-064: Whether an AI agent may read a Management TMLU record (with `bss-data-management-security`, `bss-coaching-advice`)
- mgmt2-065: How the original of a Management TMLU record passes to Governance (with `mgmt-strategy-governance`, `bss-coaching-advice`)
- mgmt2-098: Whether the `variants` and `replaces` property names for journey branches are acceptable or go to the guidelines as Proposed rules (with `tech-knowledge-engineering`)

### Business Support Team (agents `bss-*`) (12)

- bss2-011: Approval before effect for approved kinds of change in `bss:capability/data-catalog-maintenance`: how to show it in the tool design (with `mgmt-shared-operations`)
- bss2-014: Whether the restricted research store (`bss-061`: Knowledge acquisition & practitioner research) is the Product Team's product research repository held by Product design & UX (conflict 24) (with `pt-product-ontology`, `pt-product-development`, `tech-talent-development`)
- bss2-018: Stage in `profit-participation-calculation` that uses `mgmt:capability/calculated-allocation-confirmation`, and the typed edge between them (with `mgmt-finance-investor-relations`)
- bss2-020: Event id consumed by `issue-profit-participation` (the agent's proposal) (with `mgmt-finance-investor-relations`)
- bss2-021: Whether issued profit participation itself reaches Team budget & P&L (with `pt-finance`, `mgmt-finance-investor-relations`)
- bss2-023: What funding-and-phasing options does when no alternative fits (with `pt-finance`)
- bss2-026: What follows if the person on the list does not sign a contract within the limit (with `mgmt-strategy-governance`, `pt-go-to-market`)
- bss2-027: Where the signature record of a within-limit signing is kept (with `mgmt-strategy-governance`, `pt-go-to-market`)
- bss2-040: What a training gap is (definition used in people-practice materials feedback) (with `tech-talent-development`)
- bss2-042: Whether a cross-domain contract for member feedback is written, and between which subdomains (with `tech-talent-development`)
- bss2-052: Whether the approval before a deadline warning is kept (it could delay the warning) or the warning becomes a deterministic part (with `mgmt-shared-operations`)
- bss2-056: Which Technical subdomain is the party to the "service catalog" row (with `tech-experimentation-innovation`, `tech-architecture-standards`, `mgmt-shared-operations`)

### Technical Team (agents `tech-*`) (10)

- tech2-012: `tech.undecided.interest-identified-not-declared`, still named by `conduct-and-conflict-of-interest-application`: keep it or replace it (with `mgmt-strategy-governance`)
- tech2-017: Whether `tmlu-review` and `tmlu-negotiation` in the Technical Team take the consensus-and-mediation rule (with `bss-coaching-advice`)
- tech2-032: `contract-compatibility-checking`: does the check reach teams only through the CI/CD row (open question 1; the Contract and tool curator runs it, not DevOps)? (with `pt-product-development`)
- tech2-044: Report of an experiment's findings (stage 6 gap of `innovation-intake-and-experiment`); and whether the meaning check with the origin team (`innovation-generalization` open question 2) is closed by tech-079 (with `pt-product-evolution`)
- tech2-048: Which Product Team capability records a pilot-hosting decision (`pt:capability/team-decision-record` or `pt:capability/consensus-decision-making`) (with `pt-management`)
- tech2-049: Practitioner recruitment and withdrawal in pilot hosting (contract open question 3) (with `pt-product-ontology`)
- tech2-052: Knowledge formats and the Data steward's scope in the 'data catalog, stewardship' contract (open questions 2 and 3) (with `bss-data-management-security`)
- tech2-059: Field for a stage note in the graph schema (stage note on stage 3 of `graduate-and-developing-employee-placement` is held in the journey `description`) (with `tech-knowledge-engineering`, `mgmt-human-resources`)
- tech2-063: Is a branch into another journey (vulnerability exploited, discrimination alleged) a branch of the adopted shape or a `hands_to`? (with `bss-data-management-security`)
- tech2-066: Does a branch condition need a decision row of its own each time? (with `mgmt-strategy-governance`)

### Durion Product Team (agents `pt-*`) (17)

- pt2-001: Edge and `relates_to` for the new capability `customer-breach-notice-delivery`: `bss:capability/breach-notification` precedes it, and `relates_to` its domain (with `bss-data-management-security`)
- pt2-005: `pt:journey/team-vendor-exit` stage 5 still `uses` `mgmt:capability/supplier-risk-and-exit-planning` (with `mgmt-shared-operations`)
- pt2-006: Edges around the rule correction method (`precedes` the method, `parallel_with` error correction) in `pt:journey/catalog-error-correction` (with `tech-knowledge-engineering`)
- pt2-007: The older `parallel_with` between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing` (with `bss-legal`)
- pt2-011: What replaces `mgmt.undecided.emergency-closure` in `emergency-referral-and-response` (Product Team side) (with `mgmt-risk-compliance`)
- pt2-018: Context-map row Purchasing & outside services to Component sourcing adoption (`pt-finance` row 4) (with `tech-architecture-standards`)
- pt2-019: Which Customer success & accounts or Privacy channel and record of delivery serves a breach notice, and who tells individuals under a business customer's contract (with `bss-data-management-security`)
- pt2-025: Whether `role-and-pay-frameworks` stays in stage 1 of `pt:journey/bonus-structure-and-payout` now that `corporate-bonus-rule-setting` is added (with `mgmt-strategy-governance`)
- pt2-027: Whether an event and a cross-domain contract carry `hand-over-agreed-budget` and the funding requests (with `mgmt-finance-investor-relations`)
- pt2-028: Which subdomain sends a price request to Governance: no row carries it from Pricing & subscriptions (with `mgmt-strategy-governance`)
- pt2-030: How Revenue collection & billing operations' acceptance is carried back to the launch; what else makes sales ready; how a launch that does not sell is recognised (with `bss-service-management`)
- pt2-034: No row carries the request for chargeback evidence (to Customer contract register) (with `mgmt-finance-investor-relations`)
- pt2-039: Whether the Management Team's outcome on a matter other than a hiring decision binds the team; `escalation-outcome-for-other-matters` and `escalation-procedure-not-defined` (with `mgmt-strategy-governance`, `tech-team-management`)
- pt2-047: Whether agent logs are covered by `backup-and-restore-operation` (with `bss-data-management-security`)
- pt2-051: Whether `team-vendor-exit` stage 4 uses `vendor-data-recovery` (with `bss-legal`)
- pt2-054: New wording of the outcome of `pt:journey/local-innovation-sharing` (a Proposal) (with `tech-experimentation-innovation`)
- pt2-055: The graph has no field for "read as an offer" (the edge `innovation-sharing` triggers `semantic-model-registration`) (with `tech-knowledge-engineering`)


## Rows whose kind is in doubt

Kinds were not changed except to D. These rows may need another kind, or may repeat another row; the reason is given.

### T rows that may not be a design choice a team can settle

- `mgmt2-004` (T): no source records what the confirmation tests, and no options are given; it may be content (P) or evidence (E).
- `mgmt2-013` (T): the row names no wording for the hand-over text; wording comes from a decision or a cited source, so it may not be a choice for the team.
- `mgmt2-031` (T): the note itself says it is a role question if answered by role (R).
- `mgmt2-032` (T): which people the outside-investigation route covers is closer to rule text (P).
- `mgmt2-053` (T): approving, changing or declining the Technical Team's proposals is Standards approval by the Management Team with the CTO's agreement, not a team design choice.
- `mgmt2-054` (T): whether an exception to a standard has conditions, an end date and a review is rule content (P).
- `mgmt2-056` (T): who decides the corporate bonus rules is a question of authority (R or P).
- `mgmt2-059` (T): confirming part (c) of `pt-099` is about Governance's conflict-of-interest rule, which is not recorded (P).
- `mgmt2-060` (T): the question is itself whether the reserved-matters list is policy content (P).
- `mgmt2-064` (T): whether an AI agent may read a Management TMLU record is an access rule, which is policy content (P) under Data Management & Security.
- `bss2-040` (T): the definition of a training gap is glossary wording; the sources give none, so it cannot be written without a decision or source.
- `bss2-054` (T): the decision names no stage and the options do not name one, so the team has nothing to choose between.
- `bss2-060` (T): whether Data Management & Security agrees what an AI agent reads is a security and privacy policy matter (P).
- `tech2-022` (T): the notes state no exact operation and no options.
- `tech2-041` (T): which role runs the ontology check is a role question (R).
- `tech2-049` (T): how a practitioner is recruited and withdraws is closer to policy content (P).
- `tech2-052` (T): the knowledge formats and the Data steward's scope are contract content; no options are given.
- `pt2-024` (T): asks to confirm a reading of `FINAL-SET.md` pt-123 against the 5 December 2026 decision that changing the budget first does not open the vacancy; part of it may already be settled (see also `pt-123` in the first register's doubts).
- `pt2-030` (T): three contract points with no options in the source.
- `pt2-032` (T): the source names no detail of what the confirmation records.
- `pt2-039` (T): whether the Management Team's outcome binds a team on matters other than hiring is a rule of authority and may be policy content (P); it also repeats in part `tech2-019` (the missing operation for a matter sent to The Board).
- `pt2-050` (T): which agent holds the entry set is a work allocation, not a design choice (W).

### T rows already settled, or in two registers

- `bss2-056` (T) is the same question as `tech2-007` (S, now D), settled by `FINAL-SET.md` tech-081 (Board choice B): `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`, and `bss:subdomain/service-catalog-service-levels`. The rule kept the Business Support row; it is probably S.
- `mgmt2-052` (T, now the kept row) says the Technical steward holds a copy; the copy is `tech2-005`, now D.

### Overlaps that were not merged

- `mgmt2-046` (W, retire `mgmt.undecided.emergency-closure`) and `pt2-011` (T, what replaces it in the Product Team file): one is the retirement, the other the replacement wording; they should be taken together.
- `tech2-008` (W, list and retire 39 Technical codes) includes, in part, `tech2-009`, `tech2-010` and `tech2-011` (W, three named codes).
- `tech2-026` (R) and `tech2-079` (R) both name the roles of stage 3 of `architecture-decision-recording`.
- `bss2-064` (W, retire the promised-service-levels code) and `pt2-023` (T, whether `pt-go-to-market` agrees to the row, so the code stays) concern the same code and row.
- `mgmt2-002`, `mgmt2-003` and `bss2-018` (T) all concern `mgmt:capability/calculated-allocation-confirmation` and its place in the profit participation journeys and edges; they should be taken together.
- `pt2-055` (T) and `tech2-059` (T) both ask whether the graph schema gets a new field (a property needs The Board's go-ahead).
- `bss2-022` (P) and `pt2-069` (P) both include funding for products not yet profitable.
- `bss2-007` (D, kept `pt2-008`): `pt2-008` is the broader row (three codes) and is owned by the Product Team steward, while `bss2-007` came first in the source; check the kept row covers what the Business Support side must stop citing.
- `bss2-002` and `bss2-058` (W) both name no exact operation or change; they cannot be started until the owning agent lists the work.

## P, R and E items (not put to teams)

### P: policy content (not put to teams)

- Management Team: mgmt2-030, mgmt2-036, mgmt2-041, mgmt2-045, mgmt2-050, mgmt2-057, mgmt2-061, mgmt2-062, mgmt2-072, mgmt2-073, mgmt2-074, mgmt2-075, mgmt2-076, mgmt2-077, mgmt2-078, mgmt2-079, mgmt2-080, mgmt2-081
- Business Support Team: bss2-022, bss2-036, bss2-039, bss2-041, bss2-046, bss2-048, bss2-049, bss2-059, bss2-066, bss2-067, bss2-068
- Technical Team: tech2-046, tech2-057, tech2-067, tech2-068, tech2-069, tech2-070, tech2-071, tech2-072, tech2-073, tech2-074, tech2-075, tech2-076, tech2-077, tech2-078
- Durion Product Team: pt2-021, pt2-044, pt2-048, pt2-056, pt2-064, pt2-065, pt2-066, pt2-067, pt2-068, pt2-069, pt2-070

### R: role questions (parked until roles are agreed)

- Management Team: mgmt2-023, mgmt2-024, mgmt2-040, mgmt2-049, mgmt2-063, mgmt2-082, mgmt2-083, mgmt2-084, mgmt2-085, mgmt2-086, mgmt2-087, mgmt2-088, mgmt2-089, mgmt2-090, mgmt2-091, mgmt2-092, mgmt2-093
- Business Support Team: bss2-019, bss2-025, bss2-032, bss2-038, bss2-071, bss2-072, bss2-073, bss2-074
- Technical Team: tech2-003, tech2-026, tech2-045, tech2-058, tech2-079, tech2-080, tech2-081, tech2-082, tech2-083
- Durion Product Team: pt2-040, pt2-041, pt2-053, pt2-071, pt2-072, pt2-073

### E: needs evidence

- Management Team: mgmt2-029, mgmt2-035, mgmt2-047, mgmt2-094, mgmt2-095, mgmt2-096
- Business Support Team: bss2-015, bss2-016, bss2-031, bss2-037, bss2-075
- Technical Team: tech2-053
- Durion Product Team: pt2-020, pt2-038, pt2-045, pt2-049

## W items: work with no decision needed

Who does the work is the owning agent named in the row (the knowledge steward of the team where none is named; `context-map-cartographer` and `tech-component-sourcing` where the note says so).

### Management Team

- mgmt2-012: `mgmt-team-management`
- mgmt2-016: `mgmt-team-management`, Management knowledge steward
- mgmt2-018: `context-map-cartographer`
- mgmt2-019: Management knowledge steward
- mgmt2-020: Management knowledge steward
- mgmt2-021: Management knowledge steward
- mgmt2-025: `mgmt-finance-investor-relations`
- mgmt2-028: `mgmt-human-resources`
- mgmt2-043: `mgmt-strategy-governance`
- mgmt2-044: `mgmt-risk-compliance`
- mgmt2-046: `mgmt-risk-compliance`
- mgmt2-048: `mgmt-risk-compliance`, `tech-component-sourcing`
- mgmt2-051: `mgmt-shared-operations`
- mgmt2-066: `mgmt-team-management`, `ontology-consistency-reviewer`
- mgmt2-067: `mgmt-team-management`, `context-map-cartographer`, Management knowledge steward
- mgmt2-068: Management knowledge steward
- mgmt2-069: Management knowledge steward
- mgmt2-070: `mgmt-finance-investor-relations`
- mgmt2-071: `tech-component-sourcing`

### Business Support Team

- bss2-002: `bss-coaching-advice`
- bss2-003: `bss-data-management-security`, main session
- bss2-004: `context-map-cartographer`
- bss2-005: `bss-team-management`, `bss-coaching-advice`
- bss2-006: `bss-coaching-advice`
- bss2-010: `bss-coaching-advice`
- bss2-017: `bss-data-management-security`
- bss2-028: `bss-legal`
- bss2-030: `bss-legal`
- bss2-035: `bss-marketing-analytics-enablement`, `context-map-cartographer`
- bss2-044: `bss-people-enablement`, `tech-component-sourcing`
- bss2-051: `bss-procurement-advisory`
- bss2-053: `bss-procurement-advisory`
- bss2-055: `bss-service-management`
- bss2-058: `bss-team-management`
- bss2-061: Business Support knowledge steward
- bss2-062: Business Support knowledge steward
- bss2-064: `bss-service-management`
- bss2-065: `bss-legal`, `tech-component-sourcing`

### Technical Team

- tech2-006: `tech-experimentation-innovation`, `mgmt-shared-operations`
- tech2-008: `tech-architecture-standards`, `tech-team-management`, `tech-talent-development`, `tech-knowledge-engineering`, Technical knowledge steward
- tech2-009: `tech-delivery-practices-tooling`, `tech-knowledge-engineering`
- tech2-010: `tech-experimentation-innovation`
- tech2-011: `tech-talent-development`
- tech2-013: `tech-architecture-standards`, main session
- tech2-016: `tech-talent-development`
- tech2-018: `tech-team-management`, Technical knowledge steward
- tech2-020: `tech-architecture-standards`, `tech-delivery-practices-tooling`
- tech2-024: `tech-knowledge-engineering`, `tech-ai-agent-engineering`
- tech2-027: `tech-ai-agent-engineering`, `tech-architecture-standards`, `tech-component-sourcing`
- tech2-029: `tech-architecture-standards`
- tech2-035: `tech-experimentation-innovation`
- tech2-036: `tech-team-management`, `tech-ai-agent-engineering`, `tech-delivery-practices-tooling`
- tech2-037: `tech-ai-agent-engineering`, `tech-architecture-standards`, `tech-team-management`
- tech2-038: `tech-architecture-standards`, `tech-team-management`
- tech2-039: `tech-architecture-standards`, `tech-team-management`
- tech2-051: `tech-knowledge-engineering`
- tech2-056: `tech-talent-development`, `mgmt-human-resources`, `context-map-cartographer`

### Durion Product Team

- pt2-004: `pt-finance`, Product Team knowledge steward
- pt2-008: `pt-management`, `pt-product-ontology`
- pt2-009: `pt-product-ontology`, `pt-product-evolution`
- pt2-010: `pt-management`, main session
- pt2-013: `pt-management`, `pt-product-development`, `pt-finance`
- pt2-014: `pt-product-ontology`, `pt-finance`
- pt2-015: `pt-management`
- pt2-026: `pt-finance`
- pt2-035: `pt-go-to-market`
- pt2-043: `pt-product-development`, `pt-go-to-market`, `tech-component-sourcing`
- pt2-052: `pt-product-development`, `pt-product-ontology`, `context-map-cartographer`
- pt2-060: `pt-product-ontology`, `bss-data-management-security`
- pt2-061: `pt-customer-experience`, `pt-go-to-market`, `pt-product-development`, `tech-architecture-standards`, `tech-component-sourcing`
- pt2-062: Product Team knowledge steward
- pt2-063: Product Team knowledge steward

## S items

Settled already (not put to teams; the register row cites the decision or the file).

- Management Team: mgmt2-001, mgmt2-017, mgmt2-026, mgmt2-039, mgmt2-055
- Business Support Team: bss2-009, bss2-012, bss2-029, bss2-033, bss2-034, bss2-043, bss2-045, bss2-050, bss2-057, bss2-070
- Technical Team: tech2-014, tech2-015, tech2-023, tech2-031, tech2-033, tech2-040, tech2-043, tech2-050, tech2-060, tech2-061, tech2-062
- Durion Product Team: pt2-012, pt2-016, pt2-022, pt2-033, pt2-042, pt2-059

## Agent to T item ids for round 1

Every T item (D rows excluded) in which the agent is the owning agent or is named in the "with" list.

| Agent | T item ids | Count |
| --- | --- | --- |
| `bss-coaching-advice` | bss2-001, mgmt2-064, mgmt2-065, tech2-017 | 4 |
| `bss-data-management-security` | bss2-011, bss2-014, bss2-060, mgmt2-014, mgmt2-027, mgmt2-034, mgmt2-064, pt2-001, pt2-019, pt2-047, tech2-052, tech2-063 | 12 |
| `bss-financial-advisory` | bss2-018, bss2-020, bss2-021, bss2-023, mgmt2-002, mgmt2-003, mgmt2-004, mgmt2-005, mgmt2-006, mgmt2-007 | 10 |
| `bss-legal` | bss2-026, bss2-027, pt2-007, pt2-051 | 4 |
| `bss-people-enablement` | bss2-040, bss2-042, bss2-047 | 3 |
| `bss-procurement-advisory` | bss2-052 | 1 |
| `bss-service-management` | bss2-054, bss2-056, pt2-030 | 3 |
| `bss-team-management` | bss2-060 | 1 |
| `mgmt-finance-investor-relations` | bss2-018, bss2-020, bss2-021, mgmt2-002, mgmt2-003, mgmt2-004, mgmt2-005, mgmt2-006, mgmt2-031, mgmt2-032, mgmt2-097, pt2-027, pt2-034 | 13 |
| `mgmt-human-resources` | mgmt2-007, mgmt2-011, mgmt2-013, mgmt2-014, mgmt2-015, mgmt2-022, mgmt2-027, mgmt2-033, tech2-059 | 9 |
| `mgmt-risk-compliance` | mgmt2-008, mgmt2-009, mgmt2-022, mgmt2-031, mgmt2-032, mgmt2-033, mgmt2-034, mgmt2-037, mgmt2-038, mgmt2-042, mgmt2-053, mgmt2-054, mgmt2-097, pt2-011 | 14 |
| `mgmt-shared-operations` | bss2-011, bss2-052, bss2-056, mgmt2-014, mgmt2-015, mgmt2-052, mgmt2-053, mgmt2-054, mgmt2-098, pt2-005 | 10 |
| `mgmt-strategy-governance` | bss2-026, bss2-027, mgmt2-009, mgmt2-010, mgmt2-013, mgmt2-027, mgmt2-031, mgmt2-037, mgmt2-038, mgmt2-042, mgmt2-056, mgmt2-058, mgmt2-059, mgmt2-060, mgmt2-065, pt2-025, pt2-028, pt2-039, tech2-012, tech2-066 | 20 |
| `mgmt-team-management` | mgmt2-011, mgmt2-013, mgmt2-060, mgmt2-064, mgmt2-065 | 5 |
| `pt-customer-experience` | pt2-001, pt2-002, pt2-019, pt2-023 | 4 |
| `pt-finance` | bss2-021, bss2-023, pt2-018, pt2-024, pt2-025, pt2-027 | 6 |
| `pt-go-to-market` | bss2-026, bss2-027, mgmt2-010, mgmt2-058, pt2-003, pt2-007, pt2-023, pt2-028, pt2-030, pt2-032, pt2-034 | 11 |
| `pt-management` | mgmt2-056, mgmt2-059, pt2-005, pt2-017, pt2-024, pt2-036, pt2-039, tech2-048 | 8 |
| `pt-product-development` | bss2-014, pt2-011, pt2-017, pt2-032, pt2-036, pt2-047, pt2-050, pt2-051, tech2-032 | 9 |
| `pt-product-evolution` | pt2-050, pt2-054, pt2-055, tech2-044 | 4 |
| `pt-product-ontology` | bss2-014, pt2-006, pt2-057, tech2-049 | 4 |
| `tech-ai-agent-engineering` | tech2-001, tech2-002, tech2-004, tech2-025, tech2-034 | 5 |
| `tech-architecture-standards` | bss2-056, mgmt2-052, mgmt2-053, pt2-018, tech2-028, tech2-030, tech2-047 | 7 |
| `tech-delivery-practices-tooling` | tech2-004, tech2-021, tech2-022, tech2-030, tech2-032, tech2-034 | 6 |
| `tech-experimentation-innovation` | bss2-056, pt2-054, tech2-021, tech2-034, tech2-041, tech2-042, tech2-044 | 7 |
| `tech-knowledge-engineering` | mgmt2-053, mgmt2-098, pt2-006, pt2-055, tech2-001, tech2-002, tech2-022, tech2-047, tech2-048, tech2-049, tech2-052, tech2-059, tech2-063, tech2-064, tech2-066 | 15 |
| `tech-talent-development` | bss2-014, bss2-040, bss2-042, tech2-034, tech2-054, tech2-055, tech2-059 | 7 |
| `tech-team-management` | pt2-039, tech2-012, tech2-017, tech2-019, tech2-034, tech2-054 | 6 |

28 of the 29 domain agents appear in round 1; those not listed are named in no T item: `bss-marketing-analytics-enablement`.
