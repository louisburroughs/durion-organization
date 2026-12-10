# Apply 3, step 2: Management steward

Steps 1 to 6 of the steward section of `../APPLY-3.md`, for the Management Team (prefix `mgmt`). Everything is `status: draft`. Nothing was committed. Context-map tables and generated files were not edited.

Checks run at the end: `validate_graphs.py` passes (0 errors, 2 warnings: the two proposed branches of `mgmt:journey/corporate-vendor-lifecycle` have no decision yet). `validate_catalog.py` passes (0 errors). `validate_tools.py` has no error or warning left for a Management error code or event, apart from the generated-file items listed under "Still open".

## Applied

### 1. Error vocabulary (`knowledge-catalog/contracts/errors.md`)

**Added (9).** Each was cited by a contract or tool design and defined nowhere:
`mgmt.declined.copy-not-accepted-as-original-tmlu`, `mgmt.declined.member-tmlu-record-retention-not-ended`, `mgmt.declined.outside-investigator-not-qualified`, `mgmt.not-permitted.asset-status-carries-personal-detail`, `mgmt.not-permitted.board-referral-from-team`, `mgmt.not-permitted.counterparty-contact-outside-strategy`, `mgmt.not-permitted.emergency-decision-beyond-closure`, `mgmt.not-ready.device-return-period-not-passed`, `mgmt.not-ready.vendor-escalation-not-decided`.

**Retired (14).** Each row is kept, marked `retired`, with the replacement (or "no replacement") and "third open register, 10 December 2026". No contract table or tool-design `errors` list cites any of them any more (checked by search across all four teams; the remaining mentions are "no longer raised" prose, competency questions and review notes):
`due-diligence-for-transaction-counterparty`, `stopped-subscription-period-not-set`, `served-papers-handover-not-agreed`, `persistent-deadlock-criteria`, `deadlock-decider-not-set`, `member-tmlu-record-retention-period`, `team-risk-reporting-cycle-not-defined`, `routine-or-larger-capital-item`, `device-not-returned`, `service-agreement-renewal-term`, `emergency-access-request-and-authorisation`, `business-model-change-authority`, `vision-and-mission-decision-authority`, `partnership-decision-authority` (all `mgmt.undecided.*`).

**Widened or narrowed (20):**
- Widened: `mgmt.not-ready.due-diligence-release-not-approved` (both directions), `mgmt.undecided.no-consensus-after-direction` (also a matter of the team's own; goes to The Board; raised by `own-deadlock-handling` `record-board-answer`), `mgmt.declined.consensus-not-reached` ("what next" now carries E-0 to E-3 and the Management Team's own path), `mgmt.not-ready.emergency-not-declared` (also after closure), `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard` (raised also by `check-realigned-agreement`), `mgmt.not-permitted.fact-identifies-a-person` (P-15 for team risk reporting), `mgmt.not-ready.legal-hold-check-not-cleared` (device provisioning).
- Narrowed: `credit-or-refund-above-pricing-limit`, `vendor-issue-to-claim-handover` (no longer raised by the fraud investigation; kept for claim intake and supplier claims), `emergency-binding-decision-scope`, `settlement-decision-authority`, `claim-pursuit-decision-authority`, `escalation-outcome-not-the-teams-decision` (hiring only), `personal-stake-in-decision` (what counts as a stake), `outcome-decider-named-in-complaint`, `intake-recipient-named-in-complaint`, `high-wage-area-adjustment`, `purchase-without-confirmed-budget` (vendor sourcing only), `team-risk-not-defined`, `management-profit-share-not-set` (the percentage only).

### 2. Rows in the notes addressed to Management files

- Event entries added to the tool designs (all cite the new cross-domain contracts): `corrective-outcome-decisions.yaml` (fraud findings about an employee); `enterprise-risk-register.yaml` (fraud loss and risk entry; standards exception risk and lapse review; Business Support's approved team risk report); `insurance-programme-management.yaml` (fraud loss and risk entry); `finance-system-configuration.yaml` (records to preserve); `lawsuit-and-claim-intake.yaml` (contract facts for a vendor claim, both emitters); `offboarding.yaml` (consumes device not returned, emits the device asset status under the id the asset register already consumes, `mgmt:event/offboarding/device-asset-status-decided`); `member-tmlu-record-keeping.yaml` (case-start notice, on `hand-over-member-tmlu-original`).
- `own-deadlock-handling.yaml`: the new operation `refer-matter-to-board` broke the tool check (the verb of a command must be one of the allowed verbs); renamed to `hand-over-matter-to-board` (id and permission). It had no other citation.
- `mandatory-cross-team-change-coordination.yaml` (`record-what-gives-way`): separate output to `tech:subdomain/ci-cd-practices-pipeline-tooling`; the note of the output to Technology portability & migration methods now says "for a late method, not tooling" (tech-delivery-practices-tooling, mgmt3-040 B).
- `ip-ownership-and-assignment-approval.yaml`: dropped the sentence that Intellectual property support's consuming operations do not exist (bss3-037).
- `glossary.md`: "Returned proposal (standard)" and "Return of a proposal (standards)" now say a returned proposal may be put forward again as a new version that answers each recorded reason (tech3-046).
- `policies/people-risk-reported-in-aggregate-only.md`: new point 5, fewer than 5 is not reported (P-15), source added, open question reworded.
- `policies/portfolio-capital-apart-from-corporate-own-spending.md`: new point 5, the line to the board (P-39), source added, open question reworded.
- `risk-appetite-setting.md` (entry and contract): form of the appetite (P-22), still open which six categories.

### 3. Graph (`knowledge-graph/graph.yaml`)

- New role `mgmt:role/outside-financing-counsel` (R-19). Relabelled `mgmt:role/disputes-and-claims-coordinator` to "Disputes and claims lead", id kept (R-18).
- `owned_by`: `team-risk-reporting` to the Management work coordinator (R-30); `above-limit-purchase-decision` to the CEO (R-31); `corrective-outcome-decisions` to the Employment and separation officer (R-21).
- `relates_to`: Investor relations officer and Outside financing counsel to `financing-counsel-instruction` (R-14, R-19); Records manager and Financial controller to `finance-system-configuration` (R-27); Responsibilities steward and Consensus facilitator to `team-risk-reporting` (R-30); Corporate secretary to both above-limit decisions (R-31); Consensus facilitator to `technical-standards-approval` (R-22); board member and Corporate secretary to `role-and-pay-frameworks` (R-33). (R-13: the Financial controller already related to `treasury-controls-administration`; no change.)
- Typed edges: `team-purchase-payment` requires `above-limit-purchase-decision` (mgmt3-029); `board-reporting` precedes `escalated-deadlock-resolution` (mgmt3-026, condition worded to E-0 and E-3; the edge did not exist, so it was added, not reworded); `financial-fraud-investigation` precedes `enterprise-risk-register`, branch `main` (mgmt3-028); `insurance-programme-management` and `risk-assessment-and-treatment` precede `conditions-of-employment-publication` (mgmt3-027); `commitment-matching` and `responsibility-coverage-review` require `member-tmlu-record-keeping` (mgmt3-061 B; edge type to confirm); `new-hire-intake` triggers the Business Support and Technical hiring capabilities; `termination-decision` triggers the four teams' TMLU record keeping; `device-provisioning-and-lifecycle` triggers `offboarding`.
- Journeys: `mgmt-key-person-dependency` loses the stage 5 use of `aggregate-people-risk-reporting` and its outcome is reworded (mgmt3-025); `vendor-performance-issue` stage 4 uses the two vendor capabilities and gains the Corporate buyer (mgmt3-030); `workplace-leaver-recovery` stage 6 gains the Employment and separation officer (mgmt3-031), stage 5 gets the Records manager and the Workplace technology administrator (R-29); `lawsuit-defence` stage 6 gains the Regulatory advisor and its gaps 6 and 7 are reworded to P-24 (R-07); `escalated-deadlock-resolution` description, outcome and stages 3, 6 and 7 follow E-0 to E-3 (each team's Consensus facilitator; stage 3 gap removed); `conduct-complaint` stage 2 gap removed (R-25) and stage 5 given to the Employment and separation officer with its gap removed (R-21); `card-chargeback` stage 2 gains the Account executive (R-38); `break-glass-access` stage 3 gap removed (R-32); `standard-retirement` stage 1 uses `tech:capability/standards-proposal-drafting` and loses its gap (tech3-026); `business-model-revision` stage 2 gap removed (mgmt3-048); `failing-team-response` stage 3 gap reworded (P-56); `corporate-vendor-lifecycle` stage 5 branches `single-subdomain-vendor` and `wider-vendor` with branched `uses` edges (mgmt3-032; names are a Proposal until The Board confirms, hence the two validator warnings).
- `mgmt:capability/due-diligence-support` description widened (mgmt3-055).
- 13 new `Document` nodes for the new cross-domain contracts, each `documented_by` from both subdomains and the emitting capability.

### 4. Domain map

`domain-models/domain-map.md`: the "Consensus decisions & escalation" row, the own-deadlock row and open question 1 (The Board comes last on the Management Team's own path); the Product-Team-route rows of 5 December and the AI-agent row marked as superseded in place; two new rows in "Decisions from review" (the escalation path, and a pointer to the third register's section); open question 13 replaced by a pointer to `open-register-3/FINAL-SET.md` section 9 and `LEFT-OPEN-3.md` (to be written). All cite `REVISIT.md`.

### 5. Decisions

`domain-models/decisions-steward-survey.md`: new section "The third open register (10 December 2026)": E-0 to E-3 and what they supersede; 30 role answers; 43 policy answers; 6 evidence answers; 49 team items settled by consent, and the 11 already settled (3A).

## Not applied, with reason

- `above-limit-price-decision.yaml` `emits` of `price-exception-decided` (pt-customer-experience): no cross-domain contract exists for that row yet. Strategy & Governance left it described only.
- `strategic-partnership-planning` input from Technology research & experiments (tech-experimentation-innovation): it is a design choice; no source says what the input is.
- Edge `above-limit-purchase-decision` precedes `delegated-limit-setting`: the decision allows it "with or without"; not drawn.
- Edge `service-standards-alignment` after `service-agreement-management`: the existing `precedes` runs the other way and a second one would make a loop; not drawn.
- Edge `tech:capability/transfer-candidate-availability` `parallel_with` `product-team-rebuilding`: belongs in the Technical graph (source side); left to the Technical steward.
- `new-hire-intake` events to `mgmt:subdomain/membership-hiring`: no cross-domain contract names the Management receiver.
- `service-agreement-management` guarantee 9 (disagreement escalates to "Governance"): the Management Team is a party to the agreement, so E-2 does not fit it plainly; left as the domain agent left it.
- Escalation contexts in other teams' catalogs, journeys and context maps: other stewards and the cartographer.
- `mgmt3-035` (edge from `mcp-tool-catalog-generation`): neither option was chosen; no edge.
- The `corporate-records-keeping` Outputs row: it no longer cites the served-papers code; nothing to change.
- Edges from Management subdomains to Product, Business Support and Technical contracts written in this apply: each owning team's steward.

## Still open

- Generated files need regenerating (main session): `generate_tools.py` (7 new permissions, 2 more in other teams), `generate_catalog_index.py` (13 new contracts, new Technical files), `generate_capability_maps.py`, `generate_agents.py` (domain map and Product, Business Support and Technical domain maps changed), `generate_diagrams.py`.
- `branch wider-vendor` and `single-subdomain-vendor`: need The Board's confirmation (mgmt3-032).
- Edge type for mgmt3-061 B (`requires`) to confirm.
- Points to confirm in `FINAL-SET.md` section 9, and collisions the domain agents noted: R-16 against mgmt-081; R-17 and personal data; R-13 and R-27 against segregation of duties; R-03 against the signing list; E-2 against reserved matters; P-58 against bonus payout guarantee 6 (pro rata for leavers); R-21 wording ("C-level" against "the CEO and the CTO"); P-27 against P-40; P-15 against a Management Team of fewer than 5.
- Which role records a referral to The Board on the Management side (E-3 names none); a hiring decision still without consensus after The Board's direction; a fallback when every holder of a role is named in a complaint (R-21, R-25); who judges that "Accounting may be implicated" (R-27).
- Policy figures not given: P-24 limits, P-31 dollar cap, P-56 and P-01 figures, which six risk-appetite categories (P-22).
- Not done by the domain agents and not mine: competency question retests (mgmt3-021), TODO descriptions in the generated permission and access files (mgmt3-023), evidence notes E-05 to E-08 (none added; licence unknown).
- Open question 13 points to `LEFT-OPEN-3.md`, which the main session writes.
