# Round 6 apply: follow-up from the apply notes

Gathered from `notes/*.md` (the apply agents' own notes), grouped by the file kind they touch. Each item keeps its source part.

## Error codes

### bss-coaching-advice-a (Error codes (errors.md))

- Retire `bss.undecided.complaint-route-governance-member`: its Error behaviour row in `bss:catalog/contract/complaint-route-signposting` is deleted; the route is now in guarantee 1 (Management steward survey, Human Resources 5; Team Management 8, as amended). Source row: bss-coaching-advice-a:26. Check no other file still cites it.

### bss-coaching-advice-b (Error codes)

- `bss.not-permitted.pattern-not-checked-for-walk` and `bss.declined.complaint-not-taken-in-conflict-coaching` and `bss.declined.ways-of-working-stay-with-team`: behaviour decided, code shape still *Proposed* in the contracts (bss-coaching-advice-b:9, :17, :40); the rows are marked proposed until the codes are agreed in `ontologies/business-support/knowledge-catalog/contracts/errors.md`.

### bss-data-management-security-a (Error codes)

- `bss.undecided.classification-scheme-not-defined` (Business Support errors.md): reword its meaning to cover only the criteria, the four classes being set (`bss:catalog/policy/data-classified-in-four-classes`): "no classification scheme is recorded" -> "no criteria for the classes are recorded". Source row: bss-data-management-security-a:84.

- `bss.undecided.privacy-requirement-exception`: in `bss:catalog/contract/policy-non-conformance-handling` (Error row "A team asks for an interim exception to a privacy requirement"), the row contradicts `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies` (The Board, 15 December 2026): an interim exception to a privacy requirement now has a route, in Security policy & risk, like the security exception of guarantee 8. Which code replaces the undecided one is for the steward (open); the row is left as written and marked proposed. Source row: bss-data-management-security-a:174.
- An exception request to a privacy requirement, taken in Security policy & risk using one exception record: a code is needed (open, none invented) in `bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements` and `bss:catalog/contract/privacy-requirements-publication`, where the `bss.undecided.privacy-requirement-exception` row is split; the undecided code stays for a team's disagreement only, so its meaning in errors.md narrows to "what happens when a team disagrees with a privacy requirement". Source rows: bss-data-management-security-a:193, :211.
- `bss.not-ready.privacy-legal-requirements-not-received` (Business Support errors.md): its meaning now reads "the obligation is not in Compliance's obligations register" (Legal 14), not "no legal requirements have been handed over"; the code name still says "legal requirements not received". Reword the meaning; whether to rename the code is for the steward. Source row: bss-data-management-security-a:204.

### bss-legal-a (Error codes)

- Add a *not-found* code for `bss:capability/compliant-path-design`, "No compliant alternative is found" (replaces `bss.undecided.no-compliant-path-found` for this capability). The contract row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:13.

- Add a *not-ready* code for `bss:capability/contract-drafting`, "The party's screening result is not on record" (behaviour decided: Risk & Compliance 12, scenario "Drafting waits for the party's screening result"). The row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:20.

- Add a *declined* code for `bss:capability/dispute-case-support`, "Case analysis is asked of the Legal domain after Disputes & claims has instructed outside counsel" (behaviour decided: Risk & Compliance 15, guarantee 9; replaces `bss.undecided.case-analysis-service-or-dispute-counsel`). The row stays marked *Proposed.* until the code is defined. Source: bss-legal-a:122.
- Retire or reassign `mgmt.undecided.ip-record-holder` from `bss:capability/ip-assignment-preparation` (conflict 11 settled where the IP record is kept; the contract's error row was removed). The code is the Management Team's to retire. Source: bss-legal-a:135.

### bss-legal-b (Error codes)

- **ip-registration-preparation, Error behaviour, "The asset is not yet Durion's and the assignment it needs has not been executed"** (bss-legal-b:27): the term is decided (Strategy & Governance 13; decided scenario "A filing waits for an executed assignment") but has no code. A *not-ready* code is needed in Business Support `errors.md`, and `bss.undecided.ip-registration-before-assignment` is to be retired there. Fix open: no code given. In the contract, only the code cell is marked `*Proposed:*`.
- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Error behaviour, "Case analysis is asked of the Legal domain once outside counsel is instructed"** (bss-legal-b:109): decided (Risk & Compliance 15; decided scenario in dispute-case-support.feature) but has no code. A code is needed in `errors.md`, replacing `bss.undecided.case-analysis-service-or-dispute-counsel`. Fix open. Only the code cell is marked `*Proposed:*`.
- **regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design, Error behaviour, "No compliant alternative is found"** (bss-legal-b:121): `bss.undecided.no-compliant-path-found` is replaced in this contract by "Code needed (the same code as `bss:catalog/contract/compliant-path-design`, error row "No compliant alternative is found"; not yet in errors.md)". The code itself is open; `errors.md` should keep the undecided code for Data protection impact checks only.
- **legal-obligation-tracking, `bss.declined.obligation-view-change-not-accepted`** (bss-legal-b:64): the code still names the retired "view" (Legal 14). Renaming it is open.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, `bss.not-ready.privacy-legal-requirements-not-received`**: kept, with the next step changed to "read the register; where no obligation covers the matter, ask on request" (CHANGES (c)). Whether the code's description in `errors.md` should be reworded to match is for the steward.

### bss-people-enablement (Error codes)

- `bss:catalog/contract/hiring-and-interviewing-training`, Error behaviour, "An outside training provider cannot deliver a programme": the Code cell is still "Open". The other contracts use `bss.undecided.outside-training-programme-not-delivered` for the same case (external-training-programme-sourcing; onboarding-and-feedback-materials). Whether to use it here is for the error vocabulary and the steward; row marked *Proposed.* (source row bss-people-enablement:59).
- `bss:catalog/contract/recruiting-partner-engagement-support`, Error behaviour, "The partner stops before terms are agreed" and "Contract support's third-party expert service cannot deliver the draft": no code ("Open"; the second "a code for Legal to define"). Rows marked *Proposed.* (bss-people-enablement:129, :130).
- `bss:catalog/contract/training-provider-review`: the four codes are now cited as defined (errors.md lines 976-979, bss-people-enablement:169). No change to errors.md needed.

### bss-procurement-advisory (Error codes)

- `bss.undecided.requirements-definition-at-contract-drafting`: its row is deleted from the Purchase requirements definition contract (the open question it recorded is settled, round 4b); the code is no longer used by any term of this contract and stays draft (retire it if no other contract uses it). Source: bss-procurement-advisory:34.

- `bss.undecided.delegated-limit-values`: its row is deleted from `sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice` (kind 2, Procurement Advisory 2: limits with no values are not an error). The code is still used by `sourcing-options-advice` Error row 4 (marked proposed). Source: bss-procurement-advisory:90.

### bss-service-management (Error codes)

- Retire `bss.undecided.service-level-without-service-agreement` in `ontologies/business-support/knowledge-catalog/contracts/errors.md`, with no replacement (bss3-020, open-register-3 FINAL-SET.md). No approved term uses it; it stays draft until retired. Source row: bss-service-management:54 (`bss:catalog/contract/service-level-definition`, note below Error behaviour).

### bss-team-management-a (Error codes)

- `bss.undecided.own-personal-stake-in-decision` (Business Support errors.md): its handling in Consensus decision-making is now decided for team members (CHANGES.md, "Other consent changes", bss-team-management-a:20; policy points 4 and 5). Whether the code keeps its `undecided` class (it still covers a candidate for membership, and is parked with `mgmt.undecided.personal-stake-in-decision`, C-03 A) is for the errors.md steward. No change made.

### bss-team-management-b (Error codes)

Renames the findings call for; the fix is open (code ids are stable, so a rename means a new code and retiring the old one). The row text in each contract is right and was left as is.

- `bss.not-ready.staffing-need-not-approved` (staffing-needs-identification): the name calls the confirmation of wording an approval, which Team Management 15 rules out. Source: bss-team-management-b:38.
- `bss.not-ready.capacity-balance-not-approved` (team-capacity-planning): the balance is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:42.
- `bss.not-ready.own-work-plan-not-approved` (team-work-planning): the plan is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:69.
- `bss.not-ready.role-description-not-approved` (vacancy-definition): the role description is agreed by consensus, not approved (Team Management 4). Source: bss-team-management-b:119.
- `bss.undecided.tmlu-commitment-coaching-for-team-without-link` (tmlu-review): the context-map row "Responsibilities & TMLUs | Conflict coaching & advice" now exists (Team Management 16); whether the code is retired is open. Source: bss-team-management-b:106.

### mgmt-finance-investor-relations-a (Error codes (errors.md))

- `accounting-policy-maintenance`: a code of its own is needed for "A material policy is to be set and the Management Team has not agreed it by consensus" (now borrowing `mgmt.not-ready.accounting-policy-not-set`; mgmt-finance-investor-relations-a:45).

- `billing-service-configuration`: the two rows recording `mgmt.undecided.billing-configuration-split-with-team-plan-setup` and `mgmt.undecided.pricing-limit-check-at-configuration` as "no longer raised" were deleted (mgmt-finance-investor-relations-a:80; Go-to-Market 5). If no other contract uses them, retire both in errors.md.

- `central-revenue-collection`: a code is needed for "A receipt carries no product or subscription identifier, or one that matches no team, or is a late receipt for a product that has ended" (behaviour decided, Finance & Investor Relations 7; mgmt-finance-investor-relations-a:117).
- `company-card-administration`: a code is needed for "Card spend is to be settled while a fraud control holds it" (behaviour decided, Finance & Investor Relations 9; mgmt-finance-investor-relations-a:133).
- `credit-facility-management`: a code is needed for "A facility is to be put to the board and the Management Team has not agreed the borrowing by consensus" (behaviour decided, Finance & Investor Relations 2); whether `mgmt.not-ready.management-consensus-not-reached` (used by capital allocation) applies here is open (mgmt-finance-investor-relations-a:143).
- `due-diligence-support`: the meaning of `mgmt.not-ready.due-diligence-release-not-approved` is to be widened to cover financial diligence findings on a counterparty going to Strategy (mgmt-finance-investor-relations-a:157); the row stays *Proposed* until it is.
- `employee-expense-reimbursement`: a code is needed for "A claim held by a fraud control is to be reimbursed, or released by the claimant" (behaviour decided, Finance & Investor Relations 9; mgmt-finance-investor-relations-a:170).

### mgmt-finance-investor-relations-b (Error codes (errors.md))

- `mgmt.not-ready.finance-system-change-not-tested` and `mgmt.not-permitted.configurer-posting-entries`: errors.md says "no contract or operation uses it"; both are now used in `mgmt:catalog/contract/finance-system-configuration`, Error behaviour. Update the note (mgmt-finance-investor-relations-b:19).

### mgmt-finance-investor-relations-c (Error codes)

- Retire `mgmt.undecided.tax-registration-capability-missing` from `mgmt:catalog/contract/tax-planning` (Error behaviour, "A new obligation requires registration with a tax authority"): registration sits in Statutory financial filing (Finance & Investor Relations 12; statutory-financial-filing.feature, "Tax registration is a statutory filing made here"). In errors.md, mark it retired if no other contract uses it. The row's replacement code (a `not-permitted` code sending the caller to Statutory financial filing) is open; the cell now reads "*Proposed:* Open: no code". Source row: mgmt-finance-investor-relations-c:132.

### mgmt-human-resources-a (Error codes)

- `mgmt:catalog/contract/bonus-payout`, Error behaviour row "not a member of the team during the allocation period ... or over the bonus portion": the row still reads "Code to be added". A code is needed for a failing item (not a member during the allocation period, on the payroll record; total over the bonus portion). Which code is open: none is in the record (source row mgmt-human-resources-a:59; entry open question 1). No code invented.
- `mgmt.not-ready.termination-case-not-prepared`: its recorded meaning is a decision asked for with no case (termination-decision contract, Error row 2); the two case-start notice contracts (Business Support and Product Team copies) use it for "the notice is asked for before the case is prepared". The rows are marked proposed; whether the code's wording is widened or a new code is used is open (source rows mgmt-human-resources-a:149, :150).

### mgmt-human-resources-b (Error codes)

None. No row on this worklist adds, retires or rewords a code.

### mgmt-human-resources-c (Error codes)

- `mgmt:catalog/contract/pre-employment-background-check`: whether to add `mgmt.not-ready.offer-not-accepted` for precondition 4 (row mgmt-human-resources-c:12) is open; not added. Left as open question 2.

- `mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`: the code `mgmt.undecided.hire-outside-procedures-budget-or-rate` still names the budget after its row was reworded to "procedures or the published rate" (pt-management-b:162). Whether to rename it (for example to `mgmt.undecided.hire-outside-procedures-or-rate`) is open; errors.md not changed. Its other uses (tech and bss hire-outcome contracts, new-hire-intake) would follow.

- `mgmt:catalog/contract/well-being-programmes`, `mgmt.undecided.well-being-aggregation-level` (mgmt-human-resources-c:128): whether third open register P-15 (fewer than 5) also settles well-being take-up, so that the code is replaced by `mgmt.not-permitted.fact-identifies-a-person` as Q-044 did for retention: open. Row left and marked proposed.
- `mgmt:catalog/contract/workplace-health-and-safety`: same question for its small-group `undecided` code (mgmt-human-resources-c:152); see that contract.

### mgmt-risk-compliance-a (Error codes)

- Retire, or stop citing on `continuity-plan-exercising`: `mgmt.undecided.corporate-emergency-review-not-assigned` is no longer raised there (row removed; mgmt-risk-compliance-a:63, mgmt2-042). Check whether any other contract still raises it before retiring it in `errors.md`.
- `mgmt.undecided.risk-taxonomy-not-defined`: narrow its meaning in `errors.md` to "something the taxonomy holds beyond its six categories (P-02) is needed and not defined" (mgmt-risk-compliance-a:163).
- `mgmt.undecided.continuity-input-link-not-agreed`: the three rows are drawn, so the code can be retired once no contract cites it (mgmt-risk-compliance-a:112; mgmt3-046 a).

### mgmt-risk-compliance-b (Error codes (errors.md; not edited here))

- `mgmt.undecided.purchase-need-handover-not-agreed`: the row Disputes & claims to Procurement ("Engagement of outside counsel as a corporate purchase", Risk & Compliance 14) now carries the engagement, so whether the code retires in `mgmt:catalog/contract/outside-counsel-instruction` is open. The error row is left in place and marked *Proposed.* Source: mgmt-risk-compliance-b:105 and :110.

### mgmt-shared-operations-a (Error vocabulary)

- `mgmt.undecided.mandatory-change-method-and-tooling-route`: its row is deleted from `mandatory-cross-team-change-coordination` (mgmt-shared-operations-a:155; answered by tech4-073, mgmt5-026, tech4-060). If no other contract uses it, retire or keep it as draft in Management `contracts/errors.md`.
- `mgmt.undecided.receipt-confirmation-before-payment`: its "no longer raised here" row is deleted from `procurement-to-payables-purchases-for-payment` (mgmt-shared-operations-a:171; Shared Operations 9). Check whether any contract still uses it.
- `mgmt.undecided.retention-of-data-on-equipment` (`equipment-disposal`): the behaviour is decided (Data Management & Security 14), but the code is in the undecided class and marked "to be reworded". Replacement code: open (mgmt-shared-operations-a:119). Row kept and marked proposed.
- `mgmt.undecided.guideline-proposal-route` (`product-ontology-guideline-approval`): the route is decided (Architecture & Standards 4); the code is marked "to be reworded or retired". Replacement code: open (mgmt-shared-operations-a:187). Row kept and marked proposed.
- `mgmt.undecided.service-withdrawal-moves-responsibility` (`service-agreement-management`): the route is decided (Service Management 6); the code is marked "to be reworded". Replacement code: open (mgmt-shared-operations-a:211). Row kept and marked proposed.
- `mgmt.undecided.company-software-for-a-new-employee-not-defined`: its "When" now covers software outside the standard bundle only (P-25; mgmt-shared-operations-a:64). The meaning in `errors.md` may need the same narrowing.
- `mgmt.not-permitted.team-own-vendor-contract`: its "When" now covers a team's own vendor that is not listed as shared (mgmt-shared-operations-a:179). The meaning in `errors.md` may need the same narrowing.

### mgmt-shared-operations-b (Error codes)

- `mgmt.undecided.service-withdrawal-moves-responsibility` (shared-services-management-to-service-catalog-service-levels-service-agreements, Error row 4): the behaviour is decided (it goes to the steward first; nothing is withdrawn before the steward decides; Service Management 6), but the code is in the `undecided` class. Whether to move it to another class is open. The row is marked proposed meanwhile. Source: mgmt-shared-operations-b:29.
- `bss.undecided.security-policy-handover-message` (technical-standards-approval, Error row): the row "Published security policies, for the check before a decision" (Management context map line 411) now exists, so the case may no longer arise. Whether to drop the row and retire the code from this contract is open (it is Business Support's code). The row is marked proposed meanwhile. Source: mgmt-shared-operations-b:108.
- In the same service-catalog contract's Error row 4, "What the other side does next" still says "Waits for the user's decision". It was not changed because no findings row covers it. Flag it for the steward: "the user" there may mean The Board.

### mgmt-strategy-governance-b (Error codes)

- `bss.not-ready.tmlu-procedures-not-received` is no longer cited in `governance-to-tmlu-facilitation-tmlu-procedures` (Error row 1 now reads as agreed in CHANGES.md). Whether Business Support still raises it is for `bss-coaching-advice` in its own vocabulary. Source: mgmt-strategy-governance-b:87; bss-coaching-advice-b:89.

### mgmt-strategy-governance-c (Error codes)

- `mgmt.undecided.responsibility-move-between-teams` (organization-ontology-stewardship): the behaviour is decided by the scenario "A change that would move a responsibility between teams waits for a decision", so a code outside the undecided class would fit. Which code is open; the row stays marked *Proposed.* Source: mgmt-strategy-governance-c:125.

### mgmt-team-management-a (Error codes)

- `mgmt.undecided.personal-stake-in-decision`, member case. Source rows mgmt-team-management-a:35 (`common-consensus-decision-making`) and a:49 (`common-member-selection`): the member case is now decided (Team Management 10: declare and stand aside), so the rows carry a decided behaviour under an `undecided` code. A decided code for the member case is needed (for example a `declined` or `not-permitted` code for a member with a stake taking part); its name and wording are open, so no code is proposed here. The `undecided` code stays for the candidate-for-membership case (a:35) and the "what counts as a stake" case (`decision-conflict-handling`, a:105). Steward of errors.md to decide.
- `mgmt.undecided.persistent-deadlock-criteria`: already marked to be retired in `common-consensus-decision-making` open question 2 (mgmt3-012); no change made by this apply.

### mgmt-team-management-b (Error codes (errors.md))

- `mgmt.undecided.no-consensus-after-direction` (own-deadlock-handling, Error behaviour row "A matter returned as direction ... still cannot reach consensus"; team-work-planning, Error behaviour "The team still cannot reach consensus after direction"): the handling is settled (D-02, C-02, C-32, E-1, mgmt5-021), but the code is in the `undecided` class. A decided code to replace it is open; no text given (mgmt-team-management-b:51, :155). Rows marked proposed meanwhile.
- `mgmt.undecided.executive-outcome-carrying-out` (team-process-improvement, row "The CEO's or the CTO's direction on a deadlocked process change"): the question is settled (mgmt-085), but the code is in the `undecided` class; a decided code is open (mgmt-team-management-b:133). Row marked proposed meanwhile.
- own-deadlock-handling, Error behaviour "Business Support cannot coach the team": no code is defined; open (mgmt-team-management-b:53).

### pt-customer-experience-a (Error codes)

- Retire `pt.undecided.training-route-to-customers` from the Product Team `contracts/errors.md` if no other contract uses it: its row was removed from `customer-training-delivery` because the row "Customers ⇄ Customer onboarding & education: training arranged with and delivered to customers" is drawn (open register 3, pt3-046 code 90; source row pt-customer-experience-a:166). The tool design `ontologies/product-team/tools/operations/customer-training-delivery.yaml` still names the code; `validate_tools.py` may then fail until it is removed there too.

### pt-finance-a (Error codes)

- `pt.undecided.bonus-portion-remainder` (Product Team errors.md): narrow its meaning to drop the loss case (settled at participation level, fourth open register C-04 and P-37) and the held portion (P-28). Source: pt-finance-a:15.

- `mgmt.declined.bonus-allocation-item-failed-check` (Management errors.md, used by no contract): pt-finance-a:106 proposed it as the code for an allocation failing Payroll's check; mgmt-human-resources-c:183 (the code owner's side) instead names `mgmt.not-ready.bonus-allocation-facts-missing` or `mgmt.not-found.allocated-person-not-on-payroll`, with a code "still to be added" for a person not in the team or a total over the bonus portion. Applied HR's wording in `profit-participation-allocation-to-payroll-benefits-bonus-allocations`, Error behaviour row 4. For `mgmt-human-resources`: whether `item-failed-check` is that still-to-be-added code, and whether `allocated-person-not-on-payroll`'s next step ("what applies to a person who has left is open") now follows P-58/K-15 (a leaver is paid pro rata).

### pt-finance-b (Error codes)

- `pt:catalog/contract/profit-share-allocation`, Error behaviour row "An allocation already in a pay run is to be edited in place" (source row pt-finance-b:20, kind 2): the behaviour is decided (guarantee 9; pt3-049; P-47), but `pt.undecided.profit-share-split-revision` was narrowed in `ontologies/product-team/knowledge-catalog/contracts/errors.md` (line 215) to the funds-committed case. A non-`undecided` code for the bonus case is needed in errors.md; the steward names it (open, no text given). Until then the row keeps the old code and is marked *Proposed.* in the contract.

### pt-go-to-market-a (Error codes)

- `pt.undecided.product-marketing-disclosure-gate`: its rows were removed from `pt:catalog/contract/campaign-management` (pt-go-to-market-a:43) and `pt:catalog/contract/marketing-materials-production` (pt-go-to-market-a:191), as Marketing & Analytics Enablement 9 settles it: product marketing passes no disclosure gate. If no other contract or tool design cites the code, retire it in `ontologies/product-team/knowledge-catalog/contracts/errors.md`. Check the tool designs `tools/operations/campaign-management.yaml` and `marketing-materials-production.yaml` for the code. Both rows note that this needs agreement from `mgmt-strategy-governance`, as MAE 9 records.

### pt-go-to-market-b (Error codes)

- `pt.undecided.product-marketing-disclosure-gate`: its rows were deleted from `product-brand-management`, `product-launch-coordination` and `product-positioning` (pt-go-to-market-b:86, :97, :108; Business Support steward survey, Marketing & Analytics Enablement 9). If no other contract or tool design still uses it, retire it in the Product Team `contracts/errors.md` (first-register mgmt-099 rule). The tool designs `tools/operations/product-brand-management.yaml`, `product-launch-coordination.yaml` and `product-positioning.yaml` may still cite it; not edited here.

### pt-management-a (Error codes)

- pt-management-a:23: `pt.not-ready.commitment-match-not-approved` is no longer used by `pt:catalog/contract/commitment-and-capacity-matching` (row removed, conflict 9). The code stays draft in the Product Team's errors.md; no approved term uses it. No change made to errors.md.
- pt-management-a:42: no code exists for "a decision on opening a vacancy is asked for and the result of the budget check is not known" (`pt:catalog/contract/consensus-decision-making`, open question 7). Row marked *Proposed.*; no code added.

### pt-management-b (Error vocabulary, graph, context-map and glossary changes)

None asked by these rows. The Related capabilities rows added (team-rebuild-cooperation precedes tmlu-negotiation; team-vendor-management precedes team-risk-reporting; technical-team-member-selection precedes advancement-and-transfer-reporting) state edges the findings say are already in the graph; no graph change is needed.

### pt-product-development-a (Error vocabulary changes)

- `pt.provider-unavailable.standard-billing-service-not-reachable` (product-team `contracts/errors.md`, line ~412): the vocabulary row still describes the old meaning (confirming a subscription) and points to a settled open question; the contract (`billing-integration-operation`, Error row 2) now uses it for a stop or resumption of a customer's service. Reword to match Error row 2: open, no recorded wording (source pt-product-development-a:75).
- `pt.undecided.incident-referral-handover-not-agreed`: `incident-response` open question 2 said it retires once the row "SRE | Consensus decisions & escalation" is drawn; the row is drawn (context-map line 114, pt3-047) and the open question is removed (pt-product-development-a:237). If errors.md still lists the code as live, mark it retired (source pt3-047).

### pt-product-development-b (Error codes (errors.md, Product Team and Business Support))

- `pt.undecided.classification-review-by-compliance`: retire. Its row was deleted from `pt:catalog/contract/product-trade-classification` (Compliance records the classification as given, Legal 15; source row pt-product-development-b:51).
- `pt.undecided.classification-handback-not-agreed`: retire. Its row was deleted from `pt:catalog/contract/product-trade-classification` (the Management contract `compliance-to-product-engineering-trade-compliance-programme-and-classification` governs the hand-back, Q-032; source row pt-product-development-b:52).
- `bss.undecided.retention-schedule-handover-message`: no longer cited in `pt:catalog/contract/production-ai-agent-oversight` (row "SRE \| Retention periods for AI agent logs ..." exists, The Board, 14 December 2026; source row pt-product-development-b:67). Whether it retires is for `bss-data-management-security` and `bss-legal` (other contracts may still cite it).
- `pt.undecided.vulnerability-notice-handover-not-agreed`: no longer cited in `pt:catalog/contract/secure-coding` (row "Product engineering \| Single vulnerability notice", Data Management & Security 6; source row pt-product-development-b:151). Retire if no other contract cites it.
- `pt.undecided.data-loss-report-content`: its meaning narrows; "when it is sent" is settled (Risk & Compliance 4). Reword the errors.md entry to "what a report contains, or whether it may identify a customer" (source rows pt-product-development-b:157, mgmt-risk-compliance-b:241).

### pt-product-evolution-a (Error codes)

None added, retired or reworded. `mgmt.not-ready.venture-decision-not-made` (Management Team's code, from mgmt-strategy-governance-d:154) is now cited in `pt:catalog/contract/new-product-ontology-proposals-to-product-portfolio-management-proposals`, Error behaviour row 4, in a row marked *Proposed.*

### pt-product-ontology-a (Error codes)

None added, retired or reworded by these rows. All codes the contracts cite were found in `errors.md` by the findings (the "*new*" markers were removed only).

### tech-ai-agent-engineering-a (Error codes (for errors.md, not changed here))

- `tech.undecided.agent-tooling-fault-notice-route`: the contract's "When" cell no longer names "the adopting teams to come from the register" (the row exists, Technical context map line 86). If errors.md words the code with the register, narrow it to the notice to a Product Team and the corrected version to Packaging & dissemination (source row tech-ai-agent-engineering-a:105).
- `tech.undecided.method-tooling-handover-not-agreed`: fix open: drop the code from `agent-tooling-from-methods`, or narrow it to Packaging & dissemination only, since the hand-over to Generalization & validation is on a row (Technical context map line 96) (source row tech-ai-agent-engineering-a:116).

### tech-ai-agent-engineering-b (Error codes)

- `tech.undecided.generator-fault-security-referral`: retired (fourth open register, tech4-052); `generator-fault-notification` contract now says "retired". Source row tech-ai-agent-engineering-b:50. Check errors.md marks it retired.
- `tech.undecided.sandbox-data-rules-not-stated`: retired, replaced by `tech.declined.data-not-allowed-in-sandbox` (K-21). Source rows tech-ai-agent-engineering-b:17 and :151. Check errors.md.
- `tech.undecided.catalog-refresh-step-route-to-teams`: its meaning narrows to "whether the row 'MCP generators' also carries the catalog refresh step" (the route to DevOps is decided, Delivery Practices & Tooling 4, tech-033). Reword in errors.md if its text still asks which row. Source row tech-delivery-practices-tooling-b:174.
- `tech.undecided.catalog-refresh-stale-input-handling-not-defined`: retirement decided (fourth open register, tech4-062; entry open question 3, "The code is no longer raised"); `tool-catalog-refresh-in-pipelines` contract no longer says "retirement proposed". Source row tech-ai-agent-engineering-b:101. Check errors.md marks it retired.

### tech-architecture-standards-a (Error codes)

- `tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on`, Error behaviour: no row covers a vendor returned because terms were not agreed (mgmt-055; Required row 2). Which code it raises is open; no row added (tech-architecture-standards-a:200).

- `tech.undecided.licence-advice-hand-over-not-defined` (`tech:catalog/contract/licence-clearance-record-keeping`, Error behaviour row 11): the context-map row "Licence advice, and a pointer to the licence clearance record" now exists (Technical context-map line 263), so the condition no longer arises. Whether the code retires is for the steward; the row is left and marked *Proposed.* (tech-architecture-standards-a:268).

### tech-architecture-standards-b (Error codes)

- None to add, retire or reword. `tech.not-ready.vendor-selection-returned-terms-not-agreed` is already defined (Technical `errors.md`, line 1204; tech-architecture-standards-b:99); only the contract's "(code needed, meaning below)" note was removed.

### tech-delivery-practices-tooling-a (Error codes (errors.md, not edited here))

- `tech.undecided.breaking-change-versioning-not-defined` (Technical errors.md): EP-ARC-07 now settles how a breaking change is versioned (a new version beside the old one); only announcing is open. Narrow its meaning to announcing, or retire it: open, for the steward. Source: tech-delivery-practices-tooling-a:129 (contract-compatibility-checking, Error behaviour).
- `tech.not-found.api-documentation-standards-not-found` (api-documentation-standards, Error behaviour): EP-OPS-06 is an approved standard, so a version always exists; the row's "Documents to guide 5 meanwhile; asks for the standards to be drafted" is out of date. Left as written and marked *Proposed.*; whether to reword or retire the code is open. Source: tech-delivery-practices-tooling-a:58.

### tech-delivery-practices-tooling-b (Error codes)

None. No row adds, retires or rewords a code.

### tech-experimentation-innovation-a (Error codes)

- `tech.undecided.agent-tooling-to-validation-route` (tech-experimentation-innovation-a:78): its row is deleted from `tech:catalog/contract/cross-context-validation` (route settled, AI & Agent Engineering 11). The code stays draft in `errors.md`; check whether any other contract still raises it, and if none does, mark it retired.
- `tech.declined.data-not-allowed-in-sandbox` (tech-experimentation-innovation-a:79): the duplicate row in `tech:catalog/contract/cross-context-validation` merged into one (row 10 kept, "P-78; K-21" in its code cell). Exact wording stays open. The same merge was made in `tech:catalog/contract/non-production-isolation` (rows 4 and 5, row 4 kept; tech-experimentation-innovation-a:169).

- `tech.undecided.innovation-material-data-rules-not-stated` (tech-experimentation-innovation-a:124 and :229): the data rule is settled (P-78, K-21, C-05; sandbox policy point 4); only the masking method is open. Its rows in `tech:catalog/contract/innovation-generalization` (Error behaviour row 9) and `tech:catalog/contract/product-team-innovation-intake` (Error behaviour row 7) are marked proposed and left as written. Open: which code replaces it (perhaps `tech.declined.data-not-allowed-in-sandbox` plus an undecided code for the masking method); then reword or retire it in `errors.md`.

### tech-experimentation-innovation-b (Error codes)

- `tech.declined.data-not-allowed-in-sandbox`: the duplicate rows citing "(new, P-78)" were deleted from `sandbox-provisioning` and `technology-transfer-experiments` (rows tech-experimentation-innovation-b:43 and :123). The code stays, used by the K-21 and P-21/C-05 rows. No change to `errors.md` is needed unless its entry cites the removed rows.
- `tech.declined.person-sandbox-access-not-granted-here` and `tech.not-ready.lab-access-not-granted` (`sandbox-provisioning`, row tech-experimentation-innovation-b:44): the behaviour is decided (Talent Development other 14); whether the "**Proposal**" label on the code names should go, now that The Board kept them as draft names (10 December 2026, point 17), is open. Left as written.

### tech-knowledge-engineering-a (Error codes, graph edges, context-map rows)

- None needed by this worklist. (The Technical and Product Team context-map rows quoted in the validation-tooling and rule-correction contracts were taken from the findings rows as already drawn; no map was edited.)

### tech-knowledge-engineering-b (Error codes)

- `tech.undecided.observation-evidence-attribution-not-defined`: its only error row in `tech:catalog/contract/practitioner-observation-method` was removed (settled by the safeguards policy, point 10, and Product Ontology 4; tech-knowledge-engineering-b:26). The code has no user in that contract; check whether any other contract cites it before retiring it in the Technical `errors.md`.
- `tech.undecided.pilot-participation-shortfall-or-withdrawal` (`tech:catalog/contract/research-method-piloting`): the behaviour ("pilot incomplete") is decided by tech2-049, so the code's undecided class no longer fits. A code outside the undecided class is needed; which one is open (tech-knowledge-engineering-b:68). The row is marked *Proposed.* until then.

### tech-team-management-a (Error vocabulary (errors.md, not edited here))

- `tech.withdrawn.escalated-issue-resolved-in-team` / `tech.not-found.no-escalated-issue` (Technical errors.md, around lines 117 and 132): line 132 still gives the caller "Open; tell Governance and raise the open question" and the class note "none (undecided)"; the contract and tech5-038 say "Nothing; Governance has the withdrawal". errors.md should follow the contract. Source: tech-team-management-a:66.

### tech-team-management-b (Error codes)

None added, retired or reworded.

## Glossary

### bss-coaching-advice-a (Glossary (knowledge steward))

- `bss:term/help-has-ended` (Business Support glossary, line 416) names only `bss:event/disagreement-mediation/help-ended`. Widen it to name `bss:event/consensus-facilitation/help-ended` too. The four consensus-facilitation cross-domain contracts now cite the term. Source rows: bss-coaching-advice-a:32, :37, :44, :46.

### bss-coaching-advice-b (Glossary)

- Business Support glossary: add "Help has ended" (source: bss-coaching-advice-b:13; `bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching`, Shared meaning; event `bss:event/disagreement-mediation/help-ended`, bss4-041). Term stays proposed until added and agreed.
- Business Support glossary: add "Walk invitation" (source: bss-coaching-advice-b:48; `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks`, Shared meaning).
- Business Support glossary: add "TMLU commitment" and "Facilitation (of a TMLU negotiation)" (source: bss-coaching-advice-b:63, :64; `bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`, Shared meaning).
- Business Support glossary: "Coaching engagement" is a *Proposed* term there; agreeing it would settle bss-coaching-advice-b:53.

### bss-data-management-security-b (Glossary)

- `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`, "Data asset retired": in no glossary (bss-data-management-security-b:256; tech-knowledge-engineering-b:129). Marked proposed; a Technical glossary row is needed if it is to be decided.
- `security-operations-incident-response-to-sre-incident-handling`, "Incident": in no glossary (bss-data-management-security-b:139). Marked proposed.

- `security-policy-risk-to-enterprise-risk-security-risk`, Shared meaning "Security risk": no Business Support glossary row defines "Security risk" (only "Security risk assessment", line 214, uses it). The term is marked proposed; a glossary row is needed if the term is to be decided (bss-data-management-security-b:154, :155).

### bss-financial-advisory (Glossary changes (for the steward; not made))

- Business Support glossary, "Financial effect (of a service credit or refund)" (line ~302) says "revenue"; K-23 and bss5-017 say it is booked as a cost. Fix to "costs". Source row: bss-financial-advisory:124.
- Product Team glossary, "Profit participation" (line ~14, "net subscription profits") predates C-04 (profit for profit sharing is Financial Advisory's: operating profit less a reserve share, losses carried forward). Fix is `pt-finance`'s. Source row: bss-financial-advisory:180. The contract note now adds "Profit is as C-04 defines it (fourth open register)".

### bss-legal-a (Glossary)

- No glossary change needed: "Prepared IP registration application" is already in the Business Support glossary (line 403); the IP-assignments contract now cites it. Source: bss-legal-a:144.

### bss-legal-b (Glossary)

- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Shared meaning "Case support"** (bss-legal-b:105): proposed for the Business Support glossary; not in it. Marked `*Proposed.*`.
- **Same contract, "Dispute; Claim"** (bss-legal-b:106): whether the Management glossary defines them is open. Marked `*Proposed.*`.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, "Legal requirements (for privacy)"** (bss-legal-b:116): the glossary says its relation to Compliance's obligations is open; after the narrowing (CHANGES (c)) the glossary entry may need rewording. Marked `*Proposed.*`.

### bss-marketing-analytics-enablement (Glossary)

- None needed: the Shared meaning rows changed to "In the glossary" (rows :64, :70, :124, :152) only quote glossary entries that already exist.

### bss-people-enablement (Glossary)

- "Non-hire record" vs "unsuccessful candidates' records": one term still to be chosen (Business Support glossary); Shared meaning row marked *Proposed.* in `candidate-screening-support-to-membership-hiring-screened-candidates` (bss-people-enablement:29).

### bss-service-management (Glossary terms)

None.

### bss-team-management-a (Glossary terms)

- Management glossary, "Direction (outcome of an escalation)": superseded on a hiring decision by K-03 ("input"); the Management glossary has no "input" term. Rewording is the Management steward's (bss-team-management-a:33). Needs agreement from `mgmt-strategy-governance`.

### mgmt-finance-investor-relations-b (Glossary terms)

- Management glossary: add "Due diligence" (`new-investor-relations-to-strategy-due-diligence-findings-and-answers`, Shared meaning; the row is marked *Proposed.* until the term exists; mgmt-finance-investor-relations-b:152).

### mgmt-human-resources-b (Glossary)

- `organizational-well-being-to-enterprise-risk-aggregate-people-risk`, Shared meaning: "People-risk report" and "Aggregate people risk" are in no glossary (already reported in the contract for the Management glossary). "People-risk report" is marked *Proposed.*

### mgmt-risk-compliance-a (Glossary)

- Management glossary, draft row "Product's trade classification" (glossary.md, about line 545): the Product Team glossary holds it as "Product trade classification" (product-team glossary.md, line 443). `mgmt-risk-compliance` agrees the Product Team glossary holds it (pt-product-development-b:56); the Management draft row can be removed or pointed to the Product Team's term. For the glossary steward.

### mgmt-risk-compliance-b (Graph, context maps, glossaries)

- None needed by these rows. The role relabel ("Disputes and claims coordinator" -> "Disputes and claims lead", id `mgmt:role/disputes-and-claims-coordinator` unchanged) is already the graph label (R-18); only contract text was changed (rows :21, :67, :81, :112).

### mgmt-shared-operations-a (Glossary)

- None needed: "Purchase for payment", "Supplier" and "Shared vendor" are already in the Management glossary (draft); the contracts now point to it.

### mgmt-shared-operations-b (Glossary)

- "Corporate adoption" (workplace-technology-support-to-reusable-frameworks-components-corporate-adoption, Shared meaning): the Management glossary has no entry. Add it as a draft term: "An adoption by the corporation for its own workplace technology, not by a Product Team". Source: mgmt-shared-operations-b:163.
- "Leaver signal" (Management glossary line 137): its note "no context-map row carries it" is out of date. The row is Employment & separation to Workplace technology & support, "Leaver signal (device and account recovery)" (Management context map line 101; Human Resources 2). Source: mgmt-shared-operations-b:161.
- "Device not returned": still a proposed term with no glossary entry (its meaning is decided by P-45). Candidate for a Management draft term. Source: mgmt-shared-operations-b:160.

### mgmt-team-management-b (Glossary)

- None needed: the resignation contract now cites the Management glossary rows "Resignation (of a team member)" and "Employment side", which exist (mgmt-team-management-b:30, :31).

### pt-customer-experience-a (Glossary)

- `customer-success-accounts-to-governance-above-limit-credit-or-refund`, Shared meaning "Recorded exception": in no glossary; the contract proposes it for the Management glossary (pt-customer-experience-a:129). Marked *Proposed.* in the contract; no glossary change made.

### pt-go-to-market-a (Glossary)

- "Launch review" (`pt:catalog/contract/marketing-to-product-roadmap-improvement-launch-review`, Shared meaning; pt-go-to-market-a:200): it is in no glossary and is marked proposed. If it is to be decided, it needs a Product Team glossary term.

### pt-go-to-market-b (Glossary)

- Product Team `glossary.md`, "New account": "What makes a customer won is not defined" is out of date since second open register Q-134 (a customer is won when its signed contract is recorded in the register). Source: pt-go-to-market-b:134.
- Product Team `glossary.md`, "Revenue expectations": still marked "Definition to be confirmed with pt-go-to-market"; the contract's Shared meaning row is marked proposed until the glossary is confirmed. Source: pt-go-to-market-b:63.
- "The team's own approval of a customer contract" is not in the Product Team glossary (marked proposed). Source: pt-go-to-market-b:129.

### pt-management-a (Glossary)

- pt-management-a:44: "Deadlock escalation" is a proposed term with no Product Team glossary entry (`pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`, Shared meaning). No change made.
- pt-management-a:140: "Employment side" is a proposed term with no Management glossary entry (`pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`, Shared meaning). No change made.
- mgmt-shared-operations-b:184: "Break-glass access" stays a proposed Management term (glossary line 158). No change made.

### pt-product-development-b (Glossary)

- Technical glossary term is "Recommendation and adoption register"; the Shared meaning row in `pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` now uses it (source row tech-architecture-standards-b:228). No glossary change needed.

### pt-product-evolution-a (Glossary)

None changed. Glossary notes in the Shared meaning tables were updated to the glossary as it stands (a:96, a:97, a:135, a:136, a:142 to a:145).

### pt-product-ontology-a (Glossary)

None requested: the terms named are already in the Product Team glossary.

### tech-ai-agent-engineering-a (Glossary (not changed here))

- "Pipeline automation": no glossary entry; proposed for the Technical glossary (source row tech-ai-agent-engineering-a:126).
- "Licence clearance": no glossary entry checked; proposed (source row tech-ai-agent-engineering-a:128).
- "Off-boarding tools": proposed term, not in a glossary (source row tech-ai-agent-engineering-a:132).
- "Model change notice": in the Technical glossary as "Proposed name. Draft." (source row tech-ai-agent-engineering-a:142).
- "Team known to depend on a model": proposed term, not in a glossary (source row tech-ai-agent-engineering-a:143).
- "Security-relevant finding": proposed term (source row tech-ai-agent-engineering-a:150).

### tech-ai-agent-engineering-b (Glossary)

- "Rule proposal": no Technical glossary row (tech-ai-agent-engineering-b:29); add one if the steward agrees. Term stays proposed.
- "Security-relevant finding": no Technical glossary row (tech-ai-agent-engineering-b:118); term stays proposed.

### tech-architecture-standards-b (Glossary terms)

- None. Shared-meaning rows now cite the terms already in the Technical glossary (Reference architecture, Standards check definition, Proposed standard, Proposed backup and recovery requirements, Exception advice, Proposal to retire a standard, Standard billing integration, Release); all stay marked proposed while the terms are draft, except Standard billing integration, which no row marked.

### tech-delivery-practices-tooling-a (Glossary terms (not edited here))

- Technical glossary: "Security-relevant finding" has no entry; the contract names it a proposed Technical term whose tests are P-14 (open register 3). Source: tech-delivery-practices-tooling-a:42.
- Technical glossary, "Completion evidence (of a mandatory change)" (line 157, draft): its text "What it consists of and how it reaches Shared services management are not defined" predates Delivery Practices & Tooling 6 (the tooling's check result, or the team's own declared proof, from the team to Shared services management). Source: tech-delivery-practices-tooling-a:116.
- "What gives way" (C-16's three outcomes) is in no glossary; Shared services management owns its meaning (late-tooling-notice contract, Owner), so it belongs in the Management glossary. Source: mgmt-shared-operations-b:190; tech-delivery-practices-tooling-a:112.
- Management glossary, "Mandatory cross-team change": still says "Who declares it ... not recorded", which Shared Operations 4 and conflict 13 settle; Management's to reword. Source: mgmt-shared-operations-b:189.

### tech-delivery-practices-tooling-b (Glossary terms)

None.

### tech-experimentation-innovation-a (Glossary)

- Technical glossary, "Learning experiment" (line 188; tech-talent-development:243): its note "whether the Technology researcher or the member must agree to it is open" predates Talent Development 8 (the Technology researcher agrees to host) and tech-061 (the member's own agreement, agreed with the Mentor as a revision of the plan). Reword the note accordingly. Per CHANGES.md (tech-talent-development), the term is in the glossary, so the contract's Shared meaning row is no longer marked proposed.

### tech-experimentation-innovation-b (Glossary)

- `technology-research-experiments-to-contract-support-research-agreement`, "Research agreement" (row :86): no glossary row in any team; marked proposed. A Technical (or Business Support) glossary term would be needed to settle it.
- `technology-research-experiments-to-contract-support-unclear-licence-terms`, "Evaluation trial" and "Licence clearance" (row :89): no glossary row; marked proposed. "Licence clearance" is not Business Support's "Licence clearance record"; a note was added in the contract.
- `technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`, "Build-or-buy result" (row :63): no glossary row; marked proposed.

### tech-knowledge-engineering-a (Glossary)

- Source a:161 and a:160: "Domain modeling and context mapping method" is still "none / Proposed in this run's notes for the Technical glossary" in the coaching contract's Shared meaning row 2; no row gave a fix. If the term is not in the Technical glossary, it needs adding (Technical glossary), or the row reworded.

### tech-knowledge-engineering-b (Glossary)

- "Prefix (of a product ontology)" has no glossary entry in either team (tech-knowledge-engineering-b:99).
- "AI-assisted interview method" and "Practitioner observation method" have no Technical glossary entry (tech-knowledge-engineering-b:33).

### tech-talent-development (Glossary terms)

- "Forming or rebuilding a team" (tech-talent-development:70): the meaning is decided (C-29) but the Management glossary does not hold it. Add to the Management glossary (draft): "Forming or rebuilding a team: forming a new Product Team's first members, or rebuilding a team that has lost most of its people (C-29)". For `mgmt-strategy-governance` (Product portfolio management).
- "Long-unselected ready member" (tech-talent-development:109): Technical glossary line 65 still says a long time is not defined; it predates P-80. Reword: a long time is 12 months (P-80, third open register; tech-064).

### tech-team-management-a (Glossary (not edited here))

- "Input (outcome of an escalated hiring decision)": no glossary row in any team; meaning decided (K-03, tech4-030). Candidate Management glossary term. Source: tech-team-management-a:45.
- "Uncompleted placement" (Management) and "Team-level reason" (Technical): no glossary row in any team; meaning decided (context-map row; L1, L2). Source: tech-team-management-a:91.

### tech-team-management-b (Glossary terms)

None.

## Graph edges

### bss-coaching-advice-a (Context maps (cartographer))

- Business Support context map, Management Team table, row "Consensus facilitation & escalation support | escalation: steps already taken | Out to the team": still one-way, while the Management map's row to Governance is two-way and carries the request for the steps already taken. Make the Business Support row two-way to match. Source row: mgmt-strategy-governance-d:138 (agreed by bss-coaching-advice).

### bss-data-management-security-a (Graph edges)

- `bss:capability/access-revocation` parallel_with `bss:capability/access-provisioning`: open whether it becomes `access-provisioning` precedes `access-revocation` (on a transfer, provisioning first, revocation when the overlap ends; Product Evolution 15). Steward to decide. Source row: bss-data-management-security-a:39.

### bss-data-management-security-b (Context-map rows (for context-map-cartographer))

- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`: open (pt-customer-experience-b:171). The Product Team context map row (line 335) adds "and the privacy policy that governs it"; the Business Support map carries the privacy policy on its own row (lines 253, 265). Whether the Product Team row is split to match is open; the contract's sentence "The two maps word it the same." was left as written.

- `security-policy-risk-to-enterprise-risk-security-risk`: open (mgmt-risk-compliance-b:220). The Management context map draws the row "Business Support Team / Enterprise risk / Security risk; risk insight back / Two-way", while the contract says the row runs one way, matching mgmt3-051 and mgmt4-041 (insight goes back on the team-report row only). Either the Management map row drops "risk insight back" (context-map-cartographer) or this contract adds it; no text until decided. Contract left as written.

### bss-financial-advisory (Graph changes (for the steward; not made))

- Remove `bss:capability/credit-and-refund-advice` parallel_with `pt:capability/service-credit-and-refund-decisions` and parallel_with `mgmt:capability/refund-and-credit-issuance` (BSS graph, note "Same stage 2 of pt:journey/budget-tracking-and-variance"): the capability left that stage (Product Team, Finance 10). Source row: bss-financial-advisory:55. Needs agreement from `pt-customer-experience` and `mgmt-finance-investor-relations`. The contract's Related capabilities table keeps both rows until then.
- Confirm the reason on `bss:capability/profit-participation-calculation` precedes `bss:capability/product-results-explanation` (now listed in the contract's Related capabilities, Why marked *Proposed:*). Source row: bss-financial-advisory:173.

### bss-marketing-analytics-enablement (Graph changes (for the graph's owner))

- Edge note on `bss:capability/analytics-method-library` precedes `mgmt:capability/market-intelligence-gathering` reads "whether the capability serves corporate market intelligence is open"; out of date since Marketing & Analytics Enablement 12 and open register mgmt-086. Exact new text: open (source row bss-marketing-analytics-enablement:43).
- Same note on `bss:capability/market-and-competitor-research-methods` precedes `mgmt:capability/market-intelligence-gathering`; out of date for the same reason. Exact new text: open (source row bss-marketing-analytics-enablement:89).

### bss-people-enablement (Graph edges)

- BSS graph: edge `bss:capability/role-and-pay-framework-alignment` precedes `bss:capability/hiring-and-interviewing-training` (line 22809) has note "Stage 3 before stage 5"; the hiring capability is at stage 6 of `pt:journey/member-hiring`. Proposed note: "Stage 3 before stage 6; alignment corrects the materials where they differ." (bss-people-enablement:97, :96).
- BSS graph: edge `bss:capability/non-hire-record-disposal` requires `bss:capability/preliminary-candidate-screening` (line 22839): its reason (non-hire records held only because screening ran) does not hold for Business Support Team roles (Team Management 1). Whether to keep it is for the graph; the contract row is marked *Proposed.* and the `requires` `bss:capability/applicant-record-keeping` row is added (bss-people-enablement:66).
- BSS graph: edge `bss:capability/external-training-programme-sourcing` precedes `tech:capability/external-training-and-certification` (line 27795): its note says "Open whether it serves the Technical Team"; added to the contract as a *Proposed.* row (bss-people-enablement:56).
- Management graph: edge `mgmt:capability/common-member-selection` from `hiring-and-interviewing-training` (BSS line 23352) is `precedes`, while the BSS-team pair is `parallel_with` (line 23286); the graph note flags the difference ("see conflicts"). Both added as written; not resolved here (bss-people-enablement:63).

### bss-procurement-advisory (Graph changes (for the steward))

- business-support graph.yaml (line ~24353): remove the edge `bss:capability/budget-and-limit-guidance` precedes `pt:capability/operating-budget-planning`; the product-team graph already holds the reverse edge (operating-budget-planning precedes budget-and-limit-guidance, Finance 5). Source: bss-procurement-advisory:16.

- For the steward, open (with `bss-legal`, `pt-finance`, `bss-data-management-security`): whether three edges whose basis was stage 4 of `bss:journey/contract-request-to-signature` (which no longer uses Purchase requirements definition, round 4b) stay: purchase-requirements-definition requires vendor-security-requirements (bss graph ~29034); purchase-requirements-definition parallel_with contract-drafting (bss graph ~25015); `pt:capability/outside-service-contracting` precedes purchase-requirements-definition (pt graph ~26363). Source: bss-procurement-advisory:32. The contract keeps the rows and marks them Open in its intro to Related capabilities.

- For the steward, open (with `pt-finance`, `tech-architecture-standards`): whether four edges of Vendor dependency advice whose basis was stages 1 to 3 of `pt:journey/team-vendor-exit` (which no longer uses it, round 4b) stay: `pt:capability/reliability-monitoring` precedes it; `tech:capability/model-provider-watch` precedes it; it parallel_with `tech:capability/build-or-buy-evaluation`; it precedes `pt:capability/outside-service-contracting`. The parallel_with edges to `pt:capability/team-vendor-exit-planning` and `bss:capability/sourcing-options-advice` hold in `bss:journey/vendor-dependency-preparation`. Source: bss-procurement-advisory:112.

### bss-service-management (Graph edges)

- `bss:capability/service-catalog-publication` governed_by `bss:policy/people-practice-materials-follow-management-frameworks` (source row bss-service-management:38): open. Either add the policy to the contract's `sources` and Rules enforced (guarantee 4), or remove the edge from the Business Support graph. Needs `bss-people-enablement`. Contract text left as written.

- `bss:capability/service-request-intake` governed_by `bss:policy/screening-is-advisory` (source row bss-service-management:80): open. The contract no longer enforces the screening policy (guarantee 8; People Enablement 1: a screening request does not pass through intake). Proposed change: remove the edge from the Business Support graph. Needs `bss-people-enablement`.

### bss-team-management-a (Graph edges)

- `bss:capability/member-departure-handover` `parallel_with` `bss:capability/identity-lifecycle-management` and `parallel_with` `bss:capability/privileged-access-register` (Business Support graph.yaml): their basis (same stage) no longer holds; member-departure-handover is used at stage 5 of `bss:journey/person-access-lifecycle`, the other two at stage 6 (bss-team-management-a:60). Whether the edges stay is open, for the steward.

### bss-team-management-b (Graph edges)

- `bss:capability/team-process-improvement` requires `bss:capability/consensus-decision-making`: the contract's note states this edge, but the graph holds only a `relates_to` edge to the subdomain Consensus decisions & escalation. Whether to add the `requires` edge is open. Source: bss-team-management-b:55.

### mgmt-finance-investor-relations-a (Tool designs and graph (not applied here))

- `accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss`: the `consumes` entry for `fraud-loss-reported-for-claim` is still to be added in `lawsuit-and-claim-intake`'s tool design (mgmt-risk-compliance-b:221; contract Open questions 3).

### mgmt-finance-investor-relations-b (Graph edges)

- Add `mgmt:capability/payment-run-planning` `precedes` `mgmt:capability/treasury-controls-administration` (Management graph.yaml): the edge is missing; `payment-run-planning` contract, open question 7 (Finance & Investor Relations 4) names it (mgmt-finance-investor-relations-b:221). For the steward.

### mgmt-human-resources-b (Graph edges)

None asked for by a row. Related to b:148 (payroll-processing): the edges Offboarding `triggers` Payroll processing and Leave administration `precedes` Payroll processing exist in the graph and are not listed in the payroll-processing contract's Related capabilities; whether that contract is widened to the pay run or a second contract is written is open (no text written).

### mgmt-human-resources-c (Graph edges)

- `mgmt:catalog/contract/well-being-programmes`, Related capabilities, Well-being programmes `parallel_with` Outplacement support (mgmt-human-resources-c:129): the "Why" cell is out of date (support starts at the announcement, `mgmt:journey/collective-separation` stage 4; Human Resources 4). Whether the graph edge stays `parallel_with`: open, for the steward. Text left as written.

### mgmt-risk-compliance-a (Graph)

- None changed. The three `precedes` edges into `mgmt:capability/control-remediation-follow-up` (from government-inquiry-response, certification-and-external-audits, outside-auditor-arrangement) were already in graph.yaml; only the contract's Related capabilities table was brought into line (mgmt-risk-compliance-a:75).
- `enterprise-risk-to-talent-acquisition-conditions-required`: `graph_nodes` now names `mgmt:capability/insurance-programme-management` and `mgmt:capability/risk-assessment-and-treatment`; their graph edges to Talent acquisition are still for the steward (contract open question 1).

### mgmt-shared-operations-a (Graph)

- `procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`: whether the role texts of the `relates_to` edges from `corporate-vendor-management` and `shared-vendor-contract-ownership` to `mgmt:subdomain/disputes-claims` are reworded to mgmt3-033's ("receives the contract facts for a vendor claim (C-19)") is a graph change for the steward (mgmt-shared-operations-a:165).
- No edge was added or removed. Every Related capabilities row added in this apply quotes an edge already in a graph.

### mgmt-shared-operations-b (Graph edges)

- `mgmt:journey/certification-and-external-audit` still uses `mgmt:capability/standards-exception-and-non-conformance-handling` at stage 6 (accepted in round 4b). The contract says the earlier edges with Certification and external audits and Control remediation follow-up are proposed for removal (Shared Operations 3: certification findings go to Compliance). Whether to drop the stage-6 use and those edges is open; it is a graph and journey change for the steward. The contract text was corrected from "stage 5" to "stage 6". Source: mgmt-shared-operations-b:70.
- technical-standards-approval, Related capabilities row 3 (Security policy and standards `precedes` Technical standards approval): its reason was "Not `requires`: no row carries the policy to Standards". That row now exists (Management context map line 411). Whether the edge should become `requires` is open. The edge was left as `precedes` and only the reason was reworded. Source: mgmt-shared-operations-b:103.

### mgmt-strategy-governance-c (Graph edges)

- `mgmt:capability/new-venture-authorization` and `mgmt:capability/investment-case-management`: replace the edge "investment-case-management precedes new-venture-authorization" with "new-venture-authorization requires investment-case-management" (Strategy & Governance 12). Source: mgmt-strategy-governance-c:104. The contract's Related capabilities row is already changed; the graph is not.

### mgmt-strategy-governance-d (Graph changes)

- `mgmt:capability/vision-and-mission-stewardship`, the Governance (Board reporting) destination text "their submission to the board for oversight and approval" contradicts Strategy & Governance 1 (the board oversees and does not approve). Proposed new text: "their submission to the board for oversight". Source row: mgmt-strategy-governance-d:135.

### mgmt-team-management-a (Graph and context maps)

- None needed from this worklist. The edges named in a:18 (budget-spend-tracking: Product Team journeys no longer use it, Team Management 17) should be checked against `ontologies/product-team/knowledge-graph/graph.yaml` journey `uses` edges by the graph steward if any remain; this apply only changed the contract text.

### mgmt-team-management-b (Graph (graph.yaml))

- Edge `mgmt:capability/profit-share-allocation` precedes `mgmt:capability/bonus-payout`: its `note` still says how the approved allocation reaches payroll is not modelled and the payout covers Product Team allocations only. Proposed new note, as the contract now reads: "Order only. Approved bonuses reach Bonus payout by the one route every team's allocation takes, on the context-map row Team budget & profit-share allocation -> Payroll & benefits (Human Resources 13); no cross-domain contract carries it yet." (mgmt-team-management-b:65)

### pt-customer-experience-b (Graph changes (not made; for the steward and `context-map-cartographer`))

- `pt:catalog/contract/incident-intake-and-reporting`: whether to add an edge between `pt:capability/incident-intake-and-reporting` and `bss:capability/out-of-hours-security-response` now that Data Management & Security 5 sends out-of-hours customer security reports straight to Security operations & incident response. Open; no edge proposed. The Related capabilities "Not reported" note and the `precedes bss:capability/security-incident-response` row's "no context-map row links Customer support with Security operations" were left as written (source row: pt-customer-experience-b:60).
- `pt:catalog/contract/user-guide-and-help-content-authoring`: the graph edges `user-guide-and-help-content-authoring parallel_with release-planning-and-rollback` and `user-guide-and-help-content-authoring precedes campaign-management` (marked "To be removed with the direct use at stage 4") are still in the graph though the accepted journey `pt:journey/product-launch` no longer uses the capability at stage 4 (Customer Experience 10). Whether to remove them: open, for `context-map-cartographer` and the graph (source row: pt-customer-experience-b:165).

### pt-finance-a (Graph edges)

- `pt:capability/outside-service-contracting` precedes `bss:capability/purchase-requirements-definition` (product-team graph.yaml, basis "Stage 1 before stage 4" of contract-request-to-signature): the basis is gone; whether the edge stays is a graph change for the steward. The edge stays for now (CHANGES.md B3). The contract row added says "Open". Source: pt-finance-a:71, B3.

### pt-go-to-market-a (Graph edges)

- None from this worklist.

### pt-go-to-market-b (Graph)

- None needed: the `requires` edges sales-channel-selection to consensus-decision-making and the `governed_by` edge sales-readiness-confirmation to launch-ready-means-minimum-lists-met are already in the graph (pt-go-to-market-b:125, :144); the contracts now say so.

### pt-management-a (Graph edges)

- pt-management-a:136: whether `pt:capability/member-selection-and-hiring` precedes `bss:capability/non-hire-record-disposal` should become `triggers` now that `hiring-ended` covers a hiring given up with nobody selected (bss3-027). Open; for the steward. No change made.

### pt-product-development-a (Graph changes)

- `customer-integration-building`, Related capabilities (pt-product-development-a:174): the paragraph "Not yet in the graph (Product Development 9)" still holds. Edges not found in the graph: `pt:capability/customer-integration-building` precedes `pt:capability/release-deployment`; `pt:capability/customer-onboarding` requires `pt:capability/release-deployment`; and a release stage in `pt:journey/customer-environment-setup` before the hand-back. For the steward; not changed here.

### pt-product-evolution-a (Graph edges)

None. Edges named in the rows (a:41, a:58, a:72, a:93, a:116, a:203) are already in the graph; only the contract tables were brought in line.

### pt-product-evolution-b (Graph edges (not edited here))

- Remove `pt:capability/strategic-domain-modeling` parallel_with `pt:capability/proposed-ontology-drafting`; the `requires` edge from Proposed ontology drafting to Strategic domain modeling stays (R2-11; pt-product-evolution-b:156; Product Evolution 2). The contract no longer lists the `parallel_with` row and says the edge is to be removed.
- Duplicate `parallel_with` edges in both directions: `pt:capability/roadmap-prioritization` with `pt:capability/revenue-expectation-forecasting`, and with `pt:capability/capacity-and-cost-planning` (pt-product-evolution-b:168). Open which direction stays; one of each pair should go. Left as an open line in the roadmap prioritization contract.
- `pt:capability/outside-service-contracting` precedes `pt:capability/purchase-requirements-definition` (B3) is not on this worklist; nothing done.

### pt-product-ontology-a (Graph edges)

No edge to add or remove. Graph points carried from settled open questions moved into Links, Decisions (already decided, possibly not yet applied in the graph; for the steward to check):

- `pt:capability/api-documentation` mode reason to read "generated from the implementation metadata and checked against the contracts" (pt3-043.4).
- Gap on stage 4 of `pt:journey/agent-tool-exposure-request` can be removed (pt3-043.13).
- Gap on stage 2 of `pt:journey/product-transfer` for Approved knowledge publishing can be removed (pt3-043.3).
- Gap on stage 4 of `pt:journey/meaning-approval` can be removed (R-39, R-44, pt3-043.2).

### tech-ai-agent-engineering-a (Graph edges (for the graph, not changed here))

- `tech:capability/agent-confirmation-and-halt-controls` parallel_with `pt:capability/production-ai-agent-oversight`: a context-map row (Technical context map, section 4, "Verified agent confirmation and halt controls") now carries the controls to SRE; whether the edge becomes `precedes` or `requires` is open (source row tech-ai-agent-engineering-a:50).
- `tech:capability/agent-framework-evaluation` precedes `tech:capability/recommendation-and-adoption-register`: rows now exist (Technical context map lines 86, 94, 95); whether the edge becomes `triggers` is open (source row tech-ai-agent-engineering-a:79).
- `tech:capability/agent-tooling-from-methods` precedes `tech:capability/cross-context-validation`: the row "approved tooling for validation beyond its origin; failure back" (Technical context map line 96) now carries the tooling; whether the edge becomes `requires` is open (source row tech-ai-agent-engineering-a:122).

### tech-architecture-standards-a (Graph edges)

- `tech:catalog/contract/accessibility-practice-guidance`, Related capabilities: the graph edge `tech:capability/accessibility-practice-guidance` precedes `pt:capability/product-design-system-upkeep` is not in the contract's table (the table covers `pt:journey/help-content-update` only). Whether the table adds it is open; no text given (tech-architecture-standards-a:19).

### tech-architecture-standards-b (Graph edges)

- None.

### tech-delivery-practices-tooling-b (Graph edges)

None. No row asks for an edge change.

### tech-experimentation-innovation-a (Graph edges)

- `tech:catalog/contract/adopter-fault-notification`, Related capabilities (tech-experimentation-innovation-a:31): stage 5 of `tech:journey/adopter-fault-notification` also uses `tech:capability/innovation-packaging`; no edge from Adopter fault notification to it is listed or in the graph. Open: whether `precedes`. Contract text left as is.
- `tech:catalog/contract/adopter-fault-notification`, Related capabilities row 4 (tech-experimentation-innovation-a:32): the graph edge note on "Adopter fault notification precedes Component advisory and withdrawal" says "whether both warn adopters is open"; the contract's reason (one warner per item, Experimentation & Innovation 3) is the later reading. Bring the graph note in line. Contract text left as is.

- `tech:catalog/contract/cross-context-validation`, Related capabilities row 1 (tech-experimentation-innovation-a:80): "Agent tooling from methods precedes Cross-context validation"; its reason "Not `requires`: no agreed link brings the tooling to this subdomain" no longer holds (AI & Agent Engineering 11, two-way row). Open: whether the graph edge becomes `requires`. Contract text left as is.

- `tech:catalog/contract/innovation-adoption-register`, Related capabilities row 2 and the closing sentence (tech-experimentation-innovation-a:106): row 2 says a `requires` edge from Shared asset dependency tracking "is now supported" (Knowledge Engineering 4); the closing sentence says no `requires` edge is reported. Open: which edge (graph keeps `precedes`). Contract text left as is.

- `tech:catalog/contract/innovation-generalization`, Related capabilities, all three rows (tech-experimentation-innovation-a:109): they cite stage 6 of `pt:journey/local-innovation-sharing`, which no longer exists (that journey ends at stage 5). Open: restate the edges against `tech:journey/innovation-generalization-and-validation`. Contract text left as is.

- Technical graph, `tech:capability/adoption-support` `relates_to` Product Evolution ("destination of packaged reusable assets") (pt-product-development-b:200): both context maps end the "packaged reusable assets" row in Product engineering; align the graph relation to `pt:subdomain/product-engineering`. Needs agreement from `pt-product-evolution`.

- `tech:catalog/contract/product-team-innovation-intake`, Related capabilities closing paragraph (tech-experimentation-innovation-a:233): the harvest (stage 6 of `pt:journey/product-retirement`) now comes before stages 7 and 8 (Product Evolution 10). Open: whether `precedes` edges to the capabilities of stages 7 and 8 follow. The paragraph's first sentence ("No edge is reported to the capabilities of stages 6, 7 and 9") and Inputs row 4 ("stage 8") still cite the old stage numbers; left as written.

### tech-team-management-b (Graph edges)

None. Rows tech-team-management-b:23, :49, :76, :96, :102, :111, :128 confirm the edges are already in the graph; only the contracts' wording was changed.

## Context-map rows

### bss-data-management-security-a (Context-map rows)

- Breach notification, summary of the notification decision to Vendor management advice (Procurement Advisory): open whether a context-map row exists (the row to the team's Purchasing & outside services was drawn by pt-082). Cartographer to check. Source row: bss-data-management-security-a:45.

### bss-legal-a (Context-map rows)

- `bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges`: the Product Team context map (line 339) words the row "Advice on what a contract obliges when a service credit or refund is considered, and on customer renewals"; the Business Support map (line 257) and this contract's `carries` lack "and on customer renewals". Open: whether the Business Support map and the contract take the renewal wording (Legal 8 supports advice on customer renewals) or the Product Team map drops it; for `bss-legal` and `context-map-cartographer`. The contract's "The two maps word it the same." and open question 2 were left as written. Source: pt-customer-experience-b:166.

### bss-legal-b (Context-map rows)

- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements** (CHANGES (c); bss-legal-b:111 to 113; bss-data-management-security-b:259 to 262): the contract is narrowed to "an explanation of a legal requirement, on request" (Legal 14, Legal 6). The Business Support context-map row "Regulatory & compliance advisory | Privacy & data protection | legal requirements" (context-map.md line 72) and the contract's `context_map_link.carries: legal requirements` still read the old wording. The row is to be redrawn separately (CHANGES (c)); `carries` follows once the row is redrawn.
- **regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design** (pt-product-evolution-b:198): the Product Team context map (line 383) also carries the request to Service catalog & service levels. Whether the plan reaches Regulatory & compliance advisory directly on this row or through Service catalog & service levels is open, for `bss-legal` and `bss-service-management`; no text given, so the contract is unchanged.

### bss-marketing-analytics-enablement (Context-map rows needed)

- Privacy & data protection -> Business analytics methods & training: confirmation of new or changed privacy constraints in data-use guidance (Marketing & Analytics Enablement 2; source row bss-marketing-analytics-enablement:16). The existing confirmation row runs only to Marketing methods & training (BSS context-map.md line 107). For the cartographer, not drawn here.

### bss-people-enablement (Context-map rows)

- None needed from these rows: the rows cited (BSS 110, 116, 117-118, 119, 243, 244, 282, 283, 333, 402, 406; PT 322, 323, 367, 369) already exist and the contracts now quote them.
- Still without a row (unchanged, recorded as open in the contracts): privacy requirements and access rules to Candidate screening support; the end of the Business Support Team's own hiring to Candidate screening support; the Technical and Management Teams' end-of-hiring events; onboarding and feedback training for the Technical and Management Teams; sourcing advice and quote comparison into People-practice training & materials; partner results to or from Recruiting partner sourcing.

### bss-service-management (Context-map rows)

None.

### bss-team-management-a (Context-map rows)

- From mgmt-risk-compliance-b:219: the Management context map's row cited by `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral` ("Consensus decisions & escalation | Enterprise risk | Referral of a possible emergency", section 1, line 121) is the Management Team's own internal row. On the Management map, Business Support's emergency referrals cross on the Business Support Team table row "Business Support Team / Enterprise risk / Emergency referrals in (an unanswered security alert escalated among them); emergency declaration and coordination out / Two-way". Open: whether this contract realizes that two-way row (with the declaration back; would settle the contract's open question 1) or the Management map needs a row of its own for Business Support's Consensus decisions & escalation. Needs agreement from bss-team-management, mgmt-risk-compliance and context-map-cartographer.

### bss-team-management-b (Context-map rows)

- Business Support context map, line 411 (the fact of a long absence, from Payroll & benefits): whether a cross-domain contract realizes the row is open (responsibility-cover-planning, Links). Source: bss-team-management-b:35.

### mgmt-human-resources-b (Context-map rows)

None asked for. Points left open, with no text written:

- b:83 (`governance-report-handling`, Outputs row "A report about a C-level executive, for the board"; Links; open question 1): Management context-map line 113 carries a report about a C-level executive from Employment & separation to Governance, for the board (Human Resources 5), while the entry and the contract say the route must not pass through Governance (entry, open question 2). Whether that row settles the route or contradicts the entry is open. The row is marked *Proposed.* and its text is unchanged.
- mgmt-risk-compliance-b:227 (`organizational-well-being-to-enterprise-risk-aggregate-people-risk`, open questions 2 and 3): the Management map row is both ways ("risk insight back", Risk & Compliance 6), but mgmt3-051 keeps "risk insight back" on the team-report rows only. Which governs is open, so open questions 2 and 3 are left as written. Open question 5 is applied.

### mgmt-human-resources-c (Context-map rows)

- `mgmt:catalog/contract/role-competency-definition`: rows to Onboarding & capability assessment, Advancement & transfer pathways and Candidate screening support specifically (the competencies, to read) are missing (mgmt-human-resources-c:43, :52), for `context-map-cartographer`.

- `mgmt:catalog/contract/termination-execution`, output "Notice of the departure" (mgmt-human-resources-c:107, :110): no row found carrying the departure notice to the Business Support and Technical Teams' Membership & hiring; for `context-map-cartographer`.

### mgmt-risk-compliance-a (Context map)

- None needed: every row the worklist quoted already exists in the maps; the contracts now quote the current labels.
- `enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`: the front matter `context_map_link.carries` still reads "Emergency referrals in; emergency declaration and coordination out"; the Management map row now adds "(an unanswered security alert escalated among them)". Not changed (the worklist did not ask); for the script or the steward.
- Same for `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` (`carries` lacks "the notice that the emergency is closed").

### mgmt-shared-operations-a (Context map)

- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`: the front matter `carries` ("Contracts with vendors every product depends on") is shorter than both maps' rows, which now also carry the published list of shared vendors and the team's order (two-way). Whether `carries` follows the row text is left for the steward (pt-finance-b:114, "`carries` to follow"). Not changed here.

### mgmt-shared-operations-b (Context-map rows)

- workplace-asset-register, new Inputs row "That the legal hold check has cleared for the leaver": it rests on the Business Support row "Notice to suspend disposal and a hold check at disposal; the legal hold check cleared for a leaver" (Management context map line 399). Which Business Support subdomain sends it is open, and the row should name it. Source: mgmt-shared-operations-b:131.
- shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates: the Management row now reads "progress, with evidence of the change, back" (line 319). Check that the Product Team map's Project management row says the same: the contract still quotes it as "progress back". Source: mgmt-shared-operations-b:22 (knock-on).

### mgmt-strategy-governance-b (Context-map rows)

- Management `context-map.md`, the row from Governance to Product Teams naming "pricing, spending, outside-buying and signature limits": Strategy & Governance 5 says there are only three limits and no spending limit, so "spending" should be dropped from that row (and from its Product Team mirror). Source: mgmt-strategy-governance-b:121 (`governance-to-service-catalog-service-levels-delegated-limits`, open question 2). For the cartographer.
- `governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`, open question 4: a team's request to change the code or the rule is decided by the accepted journey `mgmt:journey/operating-rule-revision` (trigger "a team asks for a change"); whether it needs its own context-map row is for the cartographer. The text was left as written. Source: mgmt-strategy-governance-b:147.

### pt-go-to-market-a (Context-map rows)

- None asked for by this worklist. These are open gaps, and each term is marked proposed: no Product Team row for Team budget & P&L to Marketing (operating budget), Consensus decisions & escalation to Marketing (agreed approach), Business analytics to Data governance & stewardship (data quality), Privacy & data protection to Business analytics, Sales & customer contracts to Disputes & claims (referral), Marketing to New product & ontology proposals (market study), Records management & retention to Sales & customer contracts (retention rule, hold notice), Customer success & accounts to Sales & customer contracts (renewal, expansion).

### pt-management-a (Context-map rows)

- pt-management-a:16: registering a critical account for emergency access crosses the team boundary with no context-map row (`mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`, open question 3). No change made.

### pt-product-ontology-a (Context-map rows)

None requested by these rows.

### tech-architecture-standards-b (Context-map rows)

- pt-product-development-b:205 (`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`, open question now numbered 1): Product engineering and DevOps are in one domain, so a release received in Product engineering reaches DevOps without a new row. Whether the Technical and Product Team maps should still name DevOps on the row "frameworks, standard billing integration" is for the cartographer. The row gave no text; the contract's open question stands unchanged. Needs agreement from `tech-architecture-standards`.

### tech-delivery-practices-tooling-b (Context-map rows)

None. The rows quoted in the SRE contract are already in both maps (Technical context map line 220; Product Team context map line 409).

### tech-knowledge-engineering-b (Context-map rows)

- No context-map row carries the published privacy requirements, the retention schedule or a changed privacy or retention rule from Business Support to Practitioner research methods (tech-knowledge-engineering-b:42 to 44). Open; nothing drawn.
- A team's request for a guideline change has no intake or context-map row (tech-knowledge-engineering-b:52). Open.
- Whether a cross-domain contract is written for the row Ontology engineering methods to Technical standards (tech-043) is open (tech-knowledge-engineering-b:55).

### tech-talent-development (Context-map rows)

- Direction mismatch (tech-talent-development:35, :63; pt-management-b:166): Technical context-map line 221 ("Advancement & transfer pathways", Product Teams table) is Two-way and carries "views on advancement and transfer criteria back"; Product Team context-map line 410 ("Membership & hiring", Technical Team table) reads "Into the Product Team" and omits the views. For `context-map-cartographer` with `pt-management`: make the Product Team row two-way with the views back, or narrow the Technical row. Also, no Product Team row carries the team's selection (Required) back to the Technical Team (`pt:catalog/contract/technical-team-member-selection`, open question 2).
- Role-changing outcomes of onboarding and capability assessment (tech-talent-development:107; mgmt-human-resources-c:191): the Management context-map line 463 row also carries them, by name; the Technical row (line 300) does not, and no cross-domain contract carries them (CHANGES.md: the sender is Onboarding & capability assessment, Technical context-map line 320). Open: which contract carries them, and whether the Technical row 300 is widened to match.

### tech-team-management-a (Context map (not edited here))

- `mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access`: the Exposed row "The record of the use" was removed (mgmt-shared-operations-b:185); only "That emergency access was used" crosses. The context-map rows and the front matter `carries` still say "the record of the use back"; whether to reword them, and whether the reset is reported, are open. Source: mgmt-shared-operations-b:185.
- `tech:catalog/contract/hiring-within-corporate-procedures`: the published role and the hiring procedures into Membership & hiring still have no context-map row (open question 1). Source: tech-team-management-a:75.
- `tech:catalog/contract/hiring-within-corporate-procedures`, error row "The role is not a published one": the Technical context map row "A request for an unpublished role" may settle whether a team may request a role; left open. Source: tech-team-management-a:73.

### tech-team-management-b (Context-map rows)

None to draw. The rows cited in b:43, :103, :106, :107, :104, :112 and :115 already exist; the contracts now quote them.

## Tool designs

### bss-coaching-advice-b (Tool designs)

- `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml`: confirm `pt:event/tmlu-negotiation/facilitation-requested` (emitted by `pt:operation/tmlu-negotiation/request-facilitation`) and add a `consumes` entry for it (source: pt-management-b:152; pt3-014).
- `pt:operation/tmlu-negotiation/request-facilitation` (Product Team tool design, `tmlu-negotiation.yaml`) marks the request personal data; the contract's Required row now says so too (pt-management-b:153). Check the Business Support consuming permission marks `personal_data: true` when the `consumes` entry is added.

### mgmt-team-management-a (Tool designs)

- `mgmt:event/team-risk-reporting/team-risk-report-handed-over` (a:107, a:108): Team Management can live with the proposed event id; adopting it needs the `team-risk-reporting` tool design to name the event and `enterprise-risk-register.yaml` to add the `consumes` entry. Not edited here.

## Left open or unclear

### bss-coaching-advice-a (Points left as written)

- `bss:catalog/contract/disagreement-mediation`: precondition 2 now links the mediation-suitability-screening contract (row :57); that contract is not in the front matter `sources` (the row did not ask). Add `bss:catalog/contract/mediation-suitability-screening` if the source check wants it.
- `bss:catalog/contract/anonymised-pattern-sharing`, open question 3 already records bss5-034 as closed on the holder; precondition 5 now matches it.

### bss-data-management-security-a (Other notes)

- `bss:catalog/contract/data-loss-recovery-support`, Related capabilities and Links: out of date (the contract still describes only `bss:journey/vendor-dependency-preparation`, which it left; edges for `bss:journey/non-breach-customer-data-loss` stages 2, 3 and 7 are not listed, including `parallel_with` Business data ownership assignment; Links says "this journey does not use" the row "Help when customer data is lost or corrupted without a security breach", which the capability's journey now uses). Fix open: which edges, and whether a cross-domain contract for that row is written, is for the steward. Text left as it is. Source row: bss-data-management-security-a:95.

### bss-data-management-security-b (Other teams' contracts)

- `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship` (tech-knowledge-engineering-b:127): the Exposed row "The governing team's notice" was removed here. The row asks that it be listed in the "shared model registry" contract instead; that contract is not on this worklist and was not edited. For `tech-knowledge-engineering`.
- Same contract, Owner (tech-knowledge-engineering-b:126): settled by CHANGES.md B2, steward `tech:role/semantic-registry-curator`. The Owner sentence "written and kept by the Technical Team (tech-056)" was left as written; the steward field is the script's.

### bss-data-management-security-b (Judgement calls)

- `security-policy-risk-to-enterprise-risk-security-risk`, open question 2: mgmt-risk-compliance consents to the use of `mgmt.undecided.risk-appetite-not-set` (mgmt-risk-compliance-b:218). The row gives no new text, so open question 2's "Needs agreement from `mgmt-risk-compliance`" sentence was left as written; the steward may close it.

- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`, Shared meaning "Customer off-boarding": bss-data-management-security-b:13 (kind 1) and pt-customer-experience-b:172 (kind 3, the Product Team glossary defines it) disagree. Applied :172 and left the term unmarked, following R2-6 in CHANGES.md (same term, kind 3, not proposed). The note on "Data rules (for customer off-boarding)" follows :172 ("Data rules (for off-boarding)"), which corrects :14.
- `security-policy-and-standards`, precondition 3 and guarantee 6 (bss-data-management-security-b:145, kind 2): the row gives no text ("Open: how a team's acceptance within appetite and Security policy & risk's decision fit together"). Text left as written and both terms marked `*Proposed.*`. Open for the steward: how the owning team's acceptance within appetite (Data Management & Security 11) and Security policy & risk's decision on every exception (`bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`, point 1; domain map decision of 15 December 2026) fit together.
- `security-policy-risk-to-purchasing-outside-services-vendor-check`, Required "The request for a vendor check": bss-data-management-security-b:183 (kind 1, event id open) and pt-finance-b:102 (kind 3, settled by bss4-029) meet. Applied :102's text; the event name is a draft name in a tool design, so only that clause is marked `*Proposed:*`, the request itself stays decided.
- `security-policy-risk-to-product-engineering-security-policies`, Permitted interactions: bss-data-management-security-b:176 and pt-product-development-b:181 merged into one "May" clause (exception asked of Security policy & risk where the policy allows, on the row "Requests for an exception to a security policy; the decision back"); the "Open" sentence removed from "May not".
- `security-policy-risk-to-technical-standards-security-policies` (tech-architecture-standards-b:224, table left open for this agent): the request for a standard, a revision or a retirement is sent by Security policy & risk, so it was added as an Exposed row (into the one intake, `tech:operation/standards-proposal-drafting/record-standard-request`; tech3-032). Required stays empty. The Business Support context-map quote was also brought up to date (line 307, already widened), beside the Technical quote :223 asked for.
- `vendor-security-requirements`, guarantee 2 (bss-data-management-security-b:195, only part proposed): the two clauses were split so the partial mark can sit before the proposed part. The decided clause ("no assessment result is passed on until approved", scenario "An assessment result reaches the team only once it is approved") now comes first; the rest follows `*Proposed:*`. Wording otherwise unchanged.
- `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding`, Exposed: only the clause "Once the Records manager has approved them" is marked `*Proposed:*` (bss-data-management-security-b:10).

### bss-financial-advisory (Cross-team points (no text; not made))

- Product Team entry `operating-budget-planning`, open question 8, still says whether Business Support services are charged to a team is "not recorded"; the Business Support domain map's scope decision "Funding" says teams are not charged. For `pt-finance`. Source row: bss-financial-advisory:158.

### bss-financial-advisory (Knock-on of CHANGES B4 (not on this worklist; not made))

- B4: a team carries its own budget line with its request to Procurement Advisory; Financial Advisory passes nothing on. The "May" cell of `pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets` is reworded. Still saying Financial Advisory passes the shared budget line on: that contract's lead paragraph, Owner and Exposed row ("The budget line and amount the team shared"); `expense-advice` Outputs row "The budget line and amount the team shares, for sourcing advice" (To: Sourcing & purchasing advice) and guarantee 10 ("only the budget line and amount the team shares ... are passed on"); the expense-advice specification scenario "Only what the team shares of its budget reaches sourcing advice"; and the Business Support context-map row (Pricing, budgeting & expense advisory -> Sourcing & purchasing advice, line ~82), which may need to become a team-to-Procurement row instead. For the steward and the cartographer.

### bss-financial-advisory (Stale text left as is (not on the worklist))

- `product-results-explanation`, Links: "its 'Team P&L explained' row is marked Open and can now be filled from this contract (it was not edited in this run)". That row is now filled (round 6).
- `product-economics-profit-participation-to-profit-participation-allocation-profit-participation`, "Re-pointed" paragraph and the Q-089 paragraph still name Pricing & subscriptions as a reader / "(cartographer)".
- `profit-participation-calculation`, Error behaviour row 3 still reads "until the rules carry The Board's definition of profit, C-04" (C-04 is a Board answer; R2-4 changed only the two reserve-setter phrases).

### bss-legal-a (Unclear fixes (text left, term marked *Proposed.*))

- `bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits`, Summary and Exposed rows 1 and 2: the contract names only contracts "above the limit", while signature-routing guarantee 15 (K-17, C-01 A, C-02 A) sends non-standard terms and contracts with no purchase to the Management Team whatever the value, and bss-017 keeps a Product Team's above-limit customer contract on its own row. Which contracts cross on this row is open; both Exposed rows marked *Proposed.*, Summary left as written. Source: bss-legal-a:76.

- `bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors`, Permitted interactions, Procurement "May": "confirm the vendor checks before signature" added (mgmt-shared-operations-b:175, Shared Operations 6). Whether signing is also listed depends on `mgmt.undecided.purchase-contract-and-signature`: open, not added.
- Knock-on, not on this worklist: `bss:catalog/contract/contract-drafting` guarantee 9 still says "until Procurement publishes its rule for what counts as shared"; P-16 (bss4-070) has since decided the rule (mgmt-shared-operations-b:174). Left as written; for the steward of contract-drafting to align.

- Knock-on, not on this worklist: `bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit` keeps "within the limit" in its title, `carries`, Exposed row 2 ("signed within the limit") and Permitted interactions, though C-01 A says a customer contract is not measured against a value. Left as written (the context-map row uses the words); for `bss-legal` and `context-map-cartographer` to decide whether to reword.

- `bss:catalog/contract/dispute-case-support`, guarantee 10 ("The Legal domain's first reading ... runs beside Disputes & claims' intake"): a domain acts, but the wording is kept from the decided scenario "Legal's first reading runs beside intake". Open; left as written and not marked (the term is decided). Source: bss-legal-a:128.

### bss-legal-b (Left as written (fix unclear or open))

- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Links** (bss-legal-b:110): the Management capability contracts' paths were not checked; the text "their contracts are written in the same run by their own agent; not checked here" is left. Fix open.
- **ip-registration-preparation, Open questions 4 and 6** (bss-legal-b:31): left open, as the row says; not a term to mark.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, Required row 2** (bss-legal-b:115): not marked proposed. bss-data-management-security-b:261 (applied, per CHANGES (c)) settles it as "On request (Legal 6)".
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, Context-map link realized** (bss-legal-b:114) and **regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests, Owner** (bss-legal-b:129): already carry `*Proposed:*` in the text, so nothing was added.
- **Partial marks:** legal-awareness-training guarantee 1 (second half); legal-hold-requests error rows "outside service cannot deliver" (the "Waits" step) and "requester does not approve" (the next step); off-boarding-process-development guarantee 6 (the unattended case); outside-counsel-engagement error row "firm does not deliver" (the "elsewhere" case); signature-routing guarantee 8 (the telling); records-management legal-hold contract, Records management & retention "May not" (the open clause).

### bss-marketing-analytics-enablement (Open fixes left as text (no change made))

- `bss:catalog/contract/analytics-data-use-guidance`, row bss-marketing-analytics-enablement:16 (kind 2, "Open"): the contract has no input or condition for Privacy & data protection's confirmation of new or changed privacy constraints in data-use guidance (Marketing & Analytics Enablement 2). No text added: the confirming role and a context-map row from Privacy & data protection to Business analytics methods & training are not recorded. Precondition 3 is marked *Proposed.* by row :14.

### bss-people-enablement (Unclear fixes)

- `bss:catalog/contract/role-and-pay-framework-alignment`, Inputs, missing "role competencies" (bss-people-enablement:95): the provider (`mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`) exposes role competencies; the row's text is open. No row added; needs wording, and agreement from `mgmt-human-resources` only if their side changes.
- `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`, Introduction ("onboarding and feedback training ... outside this slice"; bss-people-enablement:91): text open; left as is. Open question 4 reworded as the row suggested.
- Same contract, new Required row "Request for hiring readiness": its wording beyond the context-map row is open (`bss:journey/new-team-hiring-readiness`); the When cell is marked *Proposed:* (bss-people-enablement:88; merged with pt-management-b:148 per CHANGES.md).
- `bss:catalog/contract/applicant-record-keeping`, Outputs, "The selected person's applicant record" (bss-people-enablement:18): changed as the row gave; per CHANGES.md R3 the context-map row's words "sent by the team" stand, so no context-map change follows.

### bss-procurement-advisory (Applied beyond the rows (citation consistency))

- sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice: added `decisions-steward-survey.md (Procurement Advisory 2)` to `sources`, the basis of the kind 2 fix (row 90). The context-map paragraph uses bss-procurement-advisory:91's sentence; pt-finance-b:108's bullet 2 wording is the same row text, so the two rows are applied as one.

- purchase-requirements-definition: Inputs row 4 and Outputs row 5 "entry, open question 11" -> "9"; open question 2 "entry, open question 3" -> "1" (entry as accepted in 5b; same basis as rows 22, 23, 24 and 36). Open question 1 kept as "1. Settled: ..." instead of deleted, so the contract's other open-question numbers (cited in its tables) do not shift.

### bss-procurement-advisory (Not applied here)

- CHANGES.md B4 settles bss-procurement-advisory row 162, which sits on a Financial Advisory contract; Financial Advisory rewords its own "May" cell. No file of this worklist changes.

### bss-service-management (Unclear fixes left as written)

- `bss:catalog/contract/delegated-limits-publication`: CHANGES.md (d) names this contract, but its text nowhere says The Board sets the upper dollar cap (open question 5 already says the Management Team sets it, K-18, and reviews it with each yearly budget). No change made.

- `bss:catalog/contract/service-request-intake`, Related capabilities (source row bss-service-management:79): left as written. The sentence that the `precedes` edge to Screening criteria definition "is to be removed" is out of date (the edge is gone), and eleven typed edges in the graph are not reported (`service-usage-recording` requires intake; intake precedes `product-p-l-reporting`, `pt:capability/revenue-and-cost-forecasting`, `vendor-security-requirements`, `contract-template-maintenance`, `sourcing-options-advice`, `cost-driver-analysis`, `security-incident-response`, `marketing-training-delivery`, `analytics-training-delivery`, `marketing-template-provision`). Open: list them, or limit the section to the Coaching & Advice use and say the others are reported by their own contracts. Steward's choice.
- `bss:catalog/contract/service-request-intake`, guarantee 4 last clause (row :70): already marked `*Proposed:*` in the text; no change.

- `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`, open question 1 (row pt-finance-b:107): left as written. The accepted policy `usage-is-not-a-basis-for-charging` settles that Business Support usage is not charged to a team's budget; whether P-29's "charged for by usage" (fifth open register) reaches any Business Support service is not recorded. No text proposed; needs `pt-finance`.

### bss-team-management-a (Unclear or left as text (marked or noted, not changed))

- `bss:catalog/contract/budget-to-actuals-tracking`, guarantee 8: its closing parenthesis "only the expense and card spend have a route today, open question 3" is stale after bss-team-management-a:16 (the books row exists). No row gives the fix; left as written for the steward.
- `bss:catalog/contract/consensus-decision-making`, Error behaviour row `bss.undecided.own-personal-stake-in-decision`: CHANGES.md makes it kind 2 (decided, policy points 4 and 5), while the apply rule says an `undecided` row is always marked. Applied CHANGES.md (it wins): the guaranteed-afterwards cell carries the decided text; only the next-step cell (a candidate for membership) is marked `*Proposed:*`. The code itself stays `undecided`; whether it is renamed or reclassed is for errors.md (see below).
- `bss:catalog/contract/consensus-decision-making`: Inputs row "The code of conduct and the conflict-of-interest rule", Kind of fact "content not in a catalog", Rules enforced, and open question 3 ("Governance's conflict-of-interest rule itself is still not in a catalog") are stale: `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance` exists. No row gives the text; left for the steward. Added that policy to the front matter `sources`.
- `bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral`, Context-map link realized and open question 1 (mgmt-risk-compliance-b:219, kind 3, "open"): left as written, no text given. See Context-map rows.
- `bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated`, Shared meaning "Direction (outcome of an escalation)" (bss-team-management-a:33, kind 2, "open"): contradicts K-03 (on a hiring decision the outcome is input). No text given; left as written and marked `*Proposed.*`.
- `bss:catalog/contract/escalation-to-management-team`, Inputs row "That the matter has stalled": its From cell still names `send-stall-notice`; mgmt-strategy-governance-d:150 and :151 correct the same id to `mgmt:operation/escalated-deadlock-resolution/issue-stall-notice` in the two cross-domain contracts, but no row names this contract. Left as written for the steward.
- `bss:catalog/contract/member-departure-handover`, Related capabilities rows 1 and 2 (`parallel_with` Identity lifecycle management and Privileged access register; bss-team-management-a:60): their basis ("both used at stage 6") is gone. No text given; the Why cells now read "Open: ...", on the pattern of CHANGES.md B3. Not marked in the first cell, so the contract-table check can still read the rows.
- `bss:catalog/contract/member-departure-handover`, open question 1: its first sentence ("No context-map row carries anything between Responsibilities & TMLUs and Employment & separation") reads against bss-team-management-a:52 and :61 (the termination-case notice row exists). No row gives the fix; left as written.
- `bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`, Permitted interactions, Employment & separation "May not" (bss-team-management-a:67, mgmt-human-resources-c:160): used Human Resources' wording from the Product Team copy, which rests on `mgmt:catalog/contract/offboarding` guarantee 5, and kept it marked `*Proposed:*` because no consent round settled it. bss-team-management can live with the wording.
- `bss:catalog/contract/profit-share-allocation`, Error behaviour row `bss.undecided.own-personal-stake-in-decision` and open question 5: marked proposed as bss-team-management-a:90 says, but `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance` point 5 now says a shared stake such as a bonus allocation does not stop the decision. "Open: no source says how this changes the decision" may be stale; no row gives the fix. Left for the steward. Added the bss5-052 cross-domain contract to the front matter `sources` (the Links now cite it).
- `bss:catalog/contract/resignation-receipt`, Error behaviour row `bss.undecided.departure-route-not-defined` ("a retirement") and open question 5: marked proposed as bss-team-management-a:73 says, but mgmt-human-resources-c:162 (on the resignation cross-domain contract) records that a retirement follows the resignation route (Management offboarding entry, Exceptions; Human Resources 2, as amended). The row may now be settled for a retirement; no row on this contract gives the fix. Left for the steward.

### bss-team-management-b (Other notes)

- Stewards (B2): `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` is stewarded by `mgmt:role/enterprise-risk-officer`, so mgmt-risk-compliance-b:223 is settled with no text change; its Owner section stands. bss-team-management-b:125 and :126 (Permitted interactions and Owner: the report is approved by the Business Support work coordinator) were applied; they need agreement from `mgmt-risk-compliance`, as the rows say. The emergency-access contract is stewarded by `mgmt:role/workplace-technology-administrator` (C-17).
- bss-team-management-b:149 (team-risk-reporting, open question 4): no change in that contract; the fix is on the Management side (rows 125 and 126, applied). Open question 4 stays open.
- These two Management contracts were edited because this worklist assigns them to this part. Check that `mgmt-risk-compliance` and `mgmt-shared-operations` did not apply the same rows to the same files, or the changes will be made twice.
- vacancy-definition, Links: the row added the screening contract and said "keep the rest". The sentence still starts "Cross-domain contracts it relies on: none exists.", which now contradicts the contract added after it. Fix it in a later pass: open.
- mgmt-shared-operations-b:176 removed the Exposed row "The record of the use" from the emergency-access contract. `bss:catalog/contract/responsibility-allocation`, Inputs row "The record of the use back", still says the access was "reset afterwards". No row on this worklist covers that, so it was left. Whether a reset is reported is open.
- tmlu-negotiation, guarantee 12: the Management Team row is quoted with "..." for the middle of the row, as finding :76 wrote it. The full row is Business Support context-map line 412.

### mgmt-finance-investor-relations-a (Unclear or merged rows)

- `due-diligence-support`: precondition 4 and the Links line still say "row 167"; no findings row names them, so they were left. The row is now the context-map row Strategy – New investor relations (line 174).

- `capital-planning-to-enterprise-risk-financial-exposure`, Required: the fix is open (mgmt-finance-investor-relations-a:94; what risk insight contains and when it comes back is not recorded). The row is marked *Proposed* and says risk insight comes back; no Required row for the insight was written. The "As above" timing in the commitment row was written out (the funding gap row now carries the "at once" clause for a shortfall only).

- `billing-service-configuration`, Inputs "The team pricing limit": the row was deleted (first option of mgmt-finance-investor-relations-a:75; not checked here, Go-to-Market 5, guarantee 6).

- `accounting-policy-maintenance`, Links "Cross-domain contracts it relies on": open (whether `bss:catalog/contract/cost-allocation` realizes the row Business Support Team – Accounting & financial reporting is Business Support's to confirm; mgmt-finance-investor-relations-a:49). Text left.

- `profit-participation-rules`, Exposed row 1: mgmt-finance-investor-relations-a:22 applied, with C-04 from bss-financial-advisory:101 added in brackets; the rest of :101 is not applied (two wordings of one cell).
- `profit-participation-rules`, Error row "A rule turns on a definition that is not set": :25 wording applied with the P-37 citation from bss-financial-advisory:103.
- `profit-participation-rules`, Required: bss-financial-advisory:100 (a Required row for "a disputed figure where the books are wrong") is open; no text added.

### mgmt-finance-investor-relations-b (Fixes left open (text kept, term marked *Proposed.*))

- `funding-envelope-accounting`, precondition 1 and guarantees 1 and 4 (mgmt-finance-investor-relations-b:99, :100, kind 2): they read "from the decided capital allocation", which contradicts C-08 and mgmt5-001 for a Product Team venture's envelope. No source gives the wording (the contract's open question, now 6), so the text is kept and the three terms are marked *Proposed.*

- `profit-participation-rule-setting`, Error behaviour rows "A rule turns on what profit is distributable ..." and "The Management Team's own share ..." (mgmt-finance-investor-relations-b:269, :270, kind 3, fix open): the cited "Product Team domain map, open question 4" may be out of date since C-04, and "Open; tabled" with "Management domain map, open question 5" may be out of date given P-03 and P-04 (when the percentage is set). No wording given; text kept, both rows marked *Proposed.*

### mgmt-finance-investor-relations-b (Cross-references left behind)

- `funding-envelope-accounting` open question 6 was deleted (mgmt-finance-investor-relations-b:107) and old open question 7 is now 6. `finance-system-configuration`, open question 6, still says "The funding envelope accounting contract (open question 6) expects this contract to take over ... a product and team's accounts"; that point no longer stands in the funding envelope contract. No findings row covers it; for the steward.

- `payables-to-team-budget-pl-spend-against-budget`: after pt-finance-b:110 and :111, two sentences no row names still speak of the old wording: the opening line ("its expense and company-card spend set against its budget") and "The two ends are joined by the identical text and by the graph". Left as they are; for the steward to align.
- mgmt-finance-investor-relations-b:187 says the context-map rows still read "expense and company-card spend" and need widening by the cartographer. They do not: all five rows (Management lines 326, 388, 468; Product Team line 266; Technical line 305; Business Support line 372) already carry supplier spend. No context-map change is needed. Open question 2 was worded from pt-finance-b:111 ("both context-map rows"), not from :194.
- mgmt-finance-investor-relations-b:192 was "open, not checked": `mgmt.not-permitted.spend-report-to-other-than-the-team` is in errors.md, so "(draft name; ..." was dropped to "(replaces ...".

### mgmt-finance-investor-relations-c (Unclear rows (left as text, marked proposed))

- `revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back`: c:34 (receiving capability proposed) gives way to mgmt-risk-compliance-b:234 (settled by Product Team Go-to-Market 17); the Owner's receiving capability is not marked. b:235 added the `mgmt.not-ready.chargeback-handover-without-evidence` row; the "May not" clause on asking for more evidence stays marked *Proposed:* (whether Disputes & claims may ask the Product Team directly is open); open question 3 text unchanged. Added `mgmt:catalog/contract/escalated-chargeback-takeover` to `sources` (the new row rests on it).
- `statutory-financial-filing` (c:86): no text change. The name "outside filing service" stays *Proposed* (already so in Purpose) until it is settled whether the one outside tax firm (Finance & Investor Relations 11) also prepares statutory filings.
- `tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry`: open question 5 merges c:162 and mgmt-risk-compliance-b:237 (both settle it from Risk & Compliance 10); b:238 needs no change.
- `treasury-controls-administration` (c:214): the `mgmt.undecided.capital-receipt-not-matched` row is marked *Proposed.* as a whole (undecided class), though its shortfall half rests on Finance & Investor Relations 15. Sources R-02 (open-register-5 BOARD-ANSWERS) and R-13, K-10 (cited by the row as open-register-3 FINAL-SET; K-10 is in CONFIRMATIONS-3.md) added as the row gives them.

### mgmt-human-resources-a (Left as written, marked or noted (fix unclear))

- `mgmt:catalog/contract/bonus-payout`, open question 3 ("the first input rests on the context-map row alone"): out of date (the Product Team contract exists, and Product Team Finance 4 names Profit participation allocation), but the reword is open in the row; text left (source row mgmt-human-resources-a:63).
- `mgmt:catalog/contract/benefits-programme-design`: which precondition or guarantee `benefit-plans-under-federal-law` supports (written plan and fiduciaries, precondition 3) is open; the policy was added to `sources` and Links only, not to Rules enforced (source row mgmt-human-resources-a:53).
- `mgmt:catalog/contract/complaint-investigation`: whether a context-map row exists for the outside employee relations investigator as an external party was not checked; open question 1 now says it has none, as the row gave (source row mgmt-human-resources-a:98).
- `mgmt:catalog/contract/employment-agreements`: open question 1 deleted as the row said; the remaining items keep their numbers 2 to 4 (not renumbered, to keep outside citations valid).

### mgmt-human-resources-a (CHANGES (b) outside this worklist)

- Applied to `ontologies/management/knowledge-catalog/specifications/bonus-payout.feature` (scenarios "Payroll checks the recorded decision, payroll status and total" and "Only a failing item is returned, with reasons").
- Not applied: the bonus-structure-design entry, specification and contract are Product Team files (`ontologies/product-team/knowledge-catalog/{capabilities,specifications,contracts}/bonus-structure-design.*`), not Human Resources' own catalog and not on this worklist. For `pt-finance` to apply: Payroll's check reads "a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15)".

### mgmt-human-resources-b (Other points left as written)

- b:82 (`new-hire-intake`, open question 6): the row asks to mark it "Settled" and drop "is to be widened", but gives no exact text ("Exact text: open"). Left as written.
- CHANGES.md (b), bonus pay K-15: `mgmt:catalog/contract/bonus-payout`, the bonus-payout specification and the bonus-structure-design entry and contract are not on this worklist (they are on mgmt-human-resources-a and -c). Not edited here, to avoid two parts editing the same files.

### mgmt-human-resources-c (Merged rows)

- `talent-acquisition-to-membership-hiring-procedures-and-hires`, Error behaviour, `mgmt.declined.published-condition-not-met`: mgmt-human-resources-c:62 and pt-management-b:161 both rewrite the cell; merged as "The team decides in its own Membership & hiring what to do with its vacancy: the hiring returns to the team's selection among the remaining candidates, and to sourcing if none is left (Product Team steward survey, Management 2)".
- Same contract, open question 5: mgmt-human-resources-c:69 (Business Support row) and pt-management-b:164 (Product Team row) merged; both rows cited.
- Same contract, open question 4: c:68 and pt-management-b:164 applied together (the last sentence dropped).

- `talent-acquisition-to-onboarding-capability-assessment-placed-people`: mgmt-human-resources-c:72, :73, :74 and tech-talent-development:234, :233, :235 rewrite the same three cells (Required "When it is needed", Permitted interactions intro, Shared meaning note). The Technical rows (kind 2, the other side's own terms) were applied; they carry the same settlement as the Management rows.

- `talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`, open question 3: bss-people-enablement:99 and mgmt-human-resources-c:93 merged (the Business Support wording, plus "no row carries anything about them").

### mgmt-human-resources-c (Unclear fixes (text left, term marked proposed))

- `mgmt:catalog/contract/role-competency-definition`, Outputs, "The same competencies, to read" (mgmt-human-resources-c:43): rows to Business Support and the Technical Team exist (Management context map lines 377, 478); whether they reach Onboarding & capability assessment and Advancement & transfer pathways specifically is open. "From" text left; row marked proposed.
- `mgmt:catalog/contract/role-competency-definition`, Open question 3 (was 2; mgmt-human-resources-c:52): restated with the row's own words; exact text was marked open in the finding, for review.

- `mgmt:catalog/contract/workplace-health-and-safety`, open question 6 (mgmt-human-resources-c:156): "Aggregate people-risk reporting has no contract yet; guarantee 5 is stated from this side only" is out of date (the contract exists), but the row's fix is "delete, or check guarantee 5 against that contract: open". Text left for the steward.
- Same contract, open question 5, last sentence ("not the size below which a group is too small"): the error row now cites P-15 (fewer than 5; mgmt-human-resources-c:152), so this sentence may be out of date; no row names it, so it was left.

### mgmt-human-resources-c (CHANGES.md (b), bonus pay)

Not applied in this part: `mgmt:catalog/contract/bonus-payout` is on worklist mgmt-human-resources-a, which applies (b) with the bonus-payout specification and the bonus-structure-design entry and contract, so nothing is done twice.

### mgmt-risk-compliance-a (Left open or unclear)

- `compliance-to-product-engineering-trade-compliance-programme-and-classification`, header `sources`: the retired `mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening` is kept (mgmt-risk-compliance-a:28 says "Open"); it is kept as history because the summary cites it.
- `controller-fraud-outside-investigation`, open question 6: the sentence "how `bss:capability/legal-hold-handling` keeps the notice with Compliance and tells Accounting & financial reporting only what to preserve" is now out of date after mgmt5-012; not changed because no row asked. For the next review.
- `compliance-to-accounting-financial-reporting-fraud-prevention-strategy`, open question 2: two rows (mgmt-finance-investor-relations-c:220 and mgmt-risk-compliance-a:11) gave overlapping texts; merged into one that keeps both points.
- `enterprise-risk-to-governance-risk-appetite-reporting`, open question 4: mgmt-risk-compliance-a:180 and mgmt-strategy-governance-d:146 merged; `mgmt-risk-compliance` agrees to the Governance text.
- `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`, open question 1: mgmt-risk-compliance-a:189 and pt-management-b:156 merged (Risk & Compliance 2 and pt3-047). pt-management-b:156 asked for agreement from `pt-product-development`; not obtained in this apply.
- `enterprise-risk-to-brand-corporate-communications-declared-emergencies`, Permitted interactions (Brand & corporate communications "May not" cell marked proposed): needs agreement from `mgmt-strategy-governance` (its side).
- Partial marks: where a row said only part of a term is proposed, `*Proposed:*` was put before the clause. In `compliance-to-regulatory-compliance-advisory-legal-obligations` Exposed row 1, the cell was split into "When a version is published (...). *Proposed:* only once it is approved"; in `enterprise-risk-to-governance-risk-appetite-reporting` Exposed, the "When" cell now says approval is decided for a position above appetite and proposed for the periodic report.

### mgmt-risk-compliance-b (Judgement calls (for review))

- Added input rows (government-inquiry-response, Capital planning, row :43; lawsuit-and-claim-intake, a financing dispute, row :78): their Personal data cell "Open" is marked *Proposed:*, as for every other open personal-data cell.
- regulatory-filings-and-inspections, disclosure-gate input (row :126): the "how the halves combine" clause was replaced by the settled text (Strategy & Governance 10); because the row is kind 1 for the open gate scope, its Needed? cell is marked *Proposed:* with a pointer to open question 6.
- escalated-chargeback-takeover and lawsuit-and-claim-intake: besides the full role name, "the coordinator" was changed to "the lead" (guarantee 2, an error row, open question 2), and guarantee 2's scenario quote now matches the specification ("The lead may only send the file back for correction").
- enterprise-risk-to-tech-...-emergency-declaration-and-coordination: rows :12 and :16 were merged into one open question 1 (CHANGES.md: tech-team-management-b:152 stands with :12).
- Not changed, because no row asked: outside-counsel-instruction guarantee 2 still cites "graph mode reason, candidate"; obligations-register-publication precondition 2, guarantee 4 and the counsel input still cite "graph mode (reason), candidate", although its open question 3 now records them as settled. A later pass may align the citations.

### mgmt-shared-operations-a (Left open (fix not plain))

- `procurement-to-payables-purchases-for-payment`, Exposed: the vendor-check clearance now appears twice, in the purchase's "Kind of fact" (mgmt-shared-operations-a:169) and as its own row (mgmt-finance-investor-relations-c:225). Both rows were applied as written; the steward may merge them.
- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, Required: what the team's order carries is not recorded (pt-finance-b:116, "row text is open"). The row names the order (pt-085) and marks its kind of fact proposed.
- `joiner-and-leaver-setup`, Inputs, "Access nobody else holds": applied as CHANGES.md R2-9 (Member departure handover, Responsibilities & TMLUs), which replaces mgmt-shared-operations-a:142.
- `service-agreement-management` guarantee 6 and `service-performance-review` guarantee 9: "Needs agreement from `tech-experimentation-innovation` and `bss-service-management`" deleted, because mgmt-076 and tech-081 were The Board's choice (open register FINAL-SET, "Board choice").
- `mandatory-cross-team-change-coordination` guarantee 7 and the `triggers` row: "needs agreement from `tech-experimentation-innovation`" deleted on the basis of the edge in both graphs and the two-way context-map row (mgmt-shared-operations-a:159). No separate record of that agent's agreement was found.
- `procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, Required "Nothing is recorded": withdrawn row mgmt-shared-operations-a:175 not applied (CHANGES.md); pt-finance-b:114 to 116 applied instead.

### mgmt-shared-operations-b (Unclear fixes (text left, term marked proposed))

- standards-exception-and-non-conformance-handling, Inputs row 3: only "advice on a shortfall" is proposed, so only that clause is marked.
- technical-standards-approval, guarantee 7: it already carries "*Proposed* shape". The decided part (recording with reasons) is left unmarked.
- standards-to-product-engineering-exception-requests-and-decisions, role sentence: mgmt-shared-operations-b:84 (settled, R-26) and pt-product-development-b:184 ("may stay parked") disagree. The settled text (R-26) was applied, with pt-product-development's consensus clause added (Product Development 16).

### mgmt-strategy-governance-a (Journey changes (not made here))

- `mgmt:journey/corporate-strategy-cycle` (source row mgmt-strategy-governance-a:166, contract `corporate-performance-measurement`, Related capabilities note): the accepted journey puts the submission to the board at stage 6 and the corporate measures at stage 7. That contradicts Strategy & Governance 2 ("measures precede board submission") and the decided scenario "Measures are decided before board submission". Open: the fix is a journey change for The Board (swap or reorder stages 6 and 7), not contract text. The contract's note was left as written.

### mgmt-strategy-governance-a (Choices made while applying (for checking))

- `above-limit-purchase-decision` sources (row a:29): The Board's D-06 is cited as `ontologies/product-team/domain-models/decisions-steward-survey.md (D-06, second open register, points to confirm)`, because the row calls it "Product Team D-06". If D-06 is recorded in the Management file instead, correct the path.
- `board-membership-changes` guarantee 3 (row a:37): only the word "approved" is marked (`A decided and *Proposed:* approved change ...`), since the guarantee has no separate clause naming the prepared papers.
- `delegated-limit-setting` Inputs "Evidence on the current limits" (row a:203): the decided evidence (recorded price and purchase exceptions; Above-limit price and purchase decision) was added as a separate sentence and source, ahead of the `*Proposed:*` part, so the marker does not cover the decided part.
- `brand-corporate-communications-to-customer-support-emergency-messages` sources (row a:66): `mgmt:catalog/specification/corporate-communications` removed; `mgmt:catalog/capability/corporate-communications` and `mgmt:catalog/contract/corporate-communications` kept (the row did not name them; the Links section still names the corporate-communications contract as the earlier one).

### mgmt-strategy-governance-b (Other contracts (not edited here))

- `brand-corporate-communications-to-customer-support-emergency-messages`: The Board's C-24 makes Emergency communications coordination the one emitter of the approved emergency message, so that contract's source capability (Corporate communications) is out of date. The note in `emergency-communications-coordination`, Links ("written with Corporate communications as its source capability; entry, open question 6"), was left as written: the row says the fix belongs with that contract's review. Source: mgmt-strategy-governance-b:38.

### mgmt-strategy-governance-b (Points left as written, marked or noted)

- `governance-to-existing-investor-relations-disclosure-policy`, open question 3: closed in part with `mgmt-finance-investor-relations`' answer (mgmt-finance-investor-relations-c:224), which asked for Strategy & Governance's consent; consent given in this apply. By which link a report reaches the gate stays open.
- `governance-to-employment-separation-original-tmlus` and `governance-to-talent-acquisition-board-appointees`: every term decided (mgmt-strategy-governance-b:109, :124); wording changes only.
- Open questions removed as settled were renumbered in `emergency-communications-coordination` (5 to 6 became 5), `escalated-deadlock-resolution` (6 to 10 became 5 to 9), `executive-decision-list` (5 became 4) and `governance-to-bss-responsibilities-tmlus-tmlu-procedures` (2 and 3 became 1 and 2). Any outside citation of those numbers would need the same shift; none was checked.
- `governance-to-service-catalog-service-levels-delegated-limits`, Shared meaning "Outside-buying limit": written "Management (also Business Support)" from bss-service-management:107, which is more precise than mgmt-strategy-governance-b:119 ("Management").

### mgmt-strategy-governance-c (Open: fixes not plain from the record)

- `product-cover-arrangement`, Related capabilities, "Team failure determination precedes Product cover arrangement": its reason cites the Team failure determination contract's guarantee 6 ("chooses no response"), which Strategy & Governance 11 appears to contradict. Text left as it was and the row marked *Proposed.*; the Team failure determination contract needs checking in its own review. Source: mgmt-strategy-governance-c:155.

### mgmt-strategy-governance-c (Rows from two sides that disagreed)

- `product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`, Required: mgmt-risk-compliance-b:231 kept "nothing on this row" and called the risk insight back open (mgmt3-051). mgmt-strategy-governance-c:167 replaced it with "Risk insight back", citing Management context-map line 63 ("Product portfolio management | Enterprise risk (both ways) | Product and delivery risk; risk insight back", decided 7 December 2026). Applied :167, because the context-map row is a recorded decision, and changed the header `carries` to match. Open question 2 merges both rows' wording. `mgmt-risk-compliance` should confirm.
- The same contract's "Context-map link realized" table still reads "Product and delivery risk" only, with no "(both ways)". No row asked for a change, so it was left; it is now out of step with the header `carries`.
- mgmt-risk-compliance-b:233 (Permitted interactions, Enterprise risk "May"): the row confirms the cell as correct. Nothing was marked; the form of the risk stays open (open question 3), and the undecided code row is marked.

### mgmt-strategy-governance-c (Other)

- `outside-auditor-arrangement`: `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance` was added to the front matter `sources` and the Links "Rules" line along with the new Rules-enforced bullet (mgmt-strategy-governance-c:138).
- The cover cross-domain contract: added `open-register-2/ (Q-052)` to `sources` (pt-product-evolution-b:202).
- Open questions removed as out of date were renumbered in internal-capability-assessment, internal-corporate-announcements, management-member-complaint-intake, operating-procedure-documentation, product-cover-arrangement, and the venture-envelope, venture-decisions and cover cross-domain contracts. No reference inside any of these contracts used the old numbers. Other files that cite these contracts' open questions by number were not checked.

### mgmt-strategy-governance-d (Catalog entries (not contracts; for the entry's next revision))

- `mgmt:catalog/capability/risk-appetite-setting`, open question 3 ("who accepts a residual risk above the appetite") is settled in part by Strategy & Governance other 18 and Shared Operations 5: a risk above the appetite is never accepted; who decides its treatment for the corporation stays open (`mgmt:journey/risk-treatment`, stage 3). Source row: mgmt-strategy-governance-d:63.

### mgmt-strategy-governance-d (Needs agreement)

- `pt-management`: the input and output rows added to `mgmt:catalog/contract/product-team-rebuilding` for members' objections to a rebuild, and its open question 3. Source row: mgmt-strategy-governance-d:54.

### mgmt-strategy-governance-d (Not on this worklist)

- CHANGES.md R2-1 (mgmt-strategy-governance-d:140, :141) and the line on mgmt-strategy-governance-d:137 name findings rows that are not in this worklist; not applied here.

### mgmt-team-management-b (Other files out of date (for the steward; not edited here))

- `mgmt:catalog/capability/member-tmlu-agreement`, open question 4: still says Governance has not confirmed the version identifier; the event carries it (mgmt-team-management-b:13).
- own-deadlock-handling, guarantee 15 cites "open register mgmt-037", now a work item (register-management.md), not a decision (mgmt-team-management-b:55). Guarantee marked proposed.
- `mgmt:catalog/capability/profit-share-allocation`, open question 3 ("still from Product Teams only"): out of date, the row Team budget & profit-share allocation -> Payroll & benefits exists (mgmt-team-management-b:65).
- `mgmt:catalog/capability/responsibility-allocation`, Exceptions, "A deadlock goes the Management Team's own route": says "the CEO or the CTO decides"; should read "answers by the matter's subject (Own-deadlock handling)" (mgmt-team-management-b:81).
- `mgmt:catalog/capability/responsibility-allocation`, open question 6 ("No context-map row carries that notice yet"): out of date, Management context-map line 140 (mgmt-team-management-b:86).
- `mgmt:catalog/capability/responsibility-deputy-cover`, open question 1: out of date in the same way, the row Payroll & benefits -> Responsibilities & TMLUs exists (mgmt-team-management-b:105).
- `mgmt:catalog/capability/team-spending-decisions`, open question 5: out of date, the row Team budget & profit-share allocation -> Payables exists (mgmt-team-management-b:145).
- team-hiring-within-procedures, open question 3: the graph's mode reason for `mgmt:capability/team-hiring-within-procedures` still says a member carries the offer; a mode point for the tool designs (mgmt-team-management-b:126).

### pt-customer-experience-a (Other teams' or other agents' files)

- `pt:catalog/contract/customer-environment-and-data-migration` (pt-product-development's): its open question 6 should drop its ownership half, since the providing side stewards `customer-onboarding-education-to-devops-data-migration-and-environment` (The Board, round 6; source row pt-product-development-b:187).

### pt-customer-experience-a (Not changed, no row)

- `customer-onboarding`, Outputs row "The training need", still cites `pt:journey/account-expansion`, stage 5; training is stage 6 since pt-079. No findings row covers it; for the steward.
- `customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`, open question 1: accurate, no change (pt-product-evolution-b:213); the contract for the row "The roadmap outcome" is `pt-product-evolution`'s to write.

### pt-customer-experience-b (Left open in the contract text (unclear fix; not changed))

- `pt:catalog/contract/help-content-currency`, Rules enforced bullet 4: the graph governs the capability by `mgmt:policy/disclosure-gate-for-what-leaves-the-company` (`governed_by`), while the contract says the gate "is not applied" (open question 6). Needs agreement from `mgmt-strategy-governance`; no text changed (source row: pt-customer-experience-b:42).
- `pt:catalog/contract/user-guide-and-help-content-authoring`, lead-in "Written for `pt:journey/product-launch`, stage 4": open, since the accepted journey no longer uses the capability there; `pt:journey/release-education-readiness`, stage 2, is a candidate. Not changed (source row: pt-customer-experience-b:165).
- `pt:catalog/contract/stopped-service-customer-handling`, open question 1: whether the now-linked Management contract `revenue-collection-billing-operations-to-customer-support-stopped-service-status` settles how the status is read stays open (source row: pt-customer-experience-b:117).

### pt-customer-experience-b (Partial marks (where only part of a cell or clause is proposed))

- `support-demand-planning`, Error behaviour row 1: `*Proposed:*` is placed at the start of the When cell; only the forecast case is proposed, the comparison case is decided (source row: pt-customer-experience-b:124).

### pt-finance-a (Other teams' files)

- `bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation`: whether it still names Profit participation allocation as the landing point of "team P&L explained" (now Team budget & P&L, bss2-021; Q-089) is for `bss-financial-advisory`. Source: pt-finance-a:79.

### pt-finance-a (Unclear fixes left as written (marked proposed or noted))

- pt-finance-a:71 (outside-service-contracting, Related capabilities): the choice was open; CHANGES.md B3 settled it, so both rows were added (purchase-requirements-definition marked Open per B3; product-purchasing "Stage 5 before stage 6. Mere order; listed for the graph", from the graph edge note).

- pt-finance-a:9 (bonus-structure-design, Inputs "A failing item returned by Payroll & benefits"): applied CHANGES.md (b) wording for Payroll's check. The bonus-structure-design specification scenario "Payroll & benefits returns only a failing item, with reasons" still needs the same wording (specification is not a contract file; left to the steward).
- pt-finance-a:15: exact wording was open; removed the loss clause from the error row and replaced "and the loss case" in open question 4 with the row's own reason (C-04, P-37).

- pt-finance-a:94 (product-purchasing, Related capabilities): adding `product-purchasing` precedes `mgmt:capability/above-limit-purchase-decision` and `architecture-and-framework-selection` precedes `product-purchasing` "listed for the graph", or leaving them out under the section's journey scope, was left open by the row and is not settled in CHANGES.md. No rows added; for the steward.

- pt-finance-a:109 and pt-product-evolution-b:214 (R&D fund contract): both applied. The receiver in Product roadmap & improvement is now written as settled in open question 2 (Product Evolution's own side, resting on the graph and the roadmap-prioritization input), but the "as an input to the prioritization proposal" clause in the Permitted interactions row stays marked *Proposed:* because its basis is a graph edge and a draft contract, not a recorded decision. For the steward to reconcile.
- pt-finance-a:110 (R&D fund contract, Shared meaning "Committed R&D fund"): the row's reason ("not in a glossary") is out of date: the Product Team glossary has "Committed R&D fund" (proposed name), as pt-go-to-market-b:194 found for "Committed marketing fund". Term marked proposed; the Glossary cell "none" and the note were left as written, since no row gives the fix for this contract. Suggested fix, same as the marketing one: "none" -> "Product Team"; note -> "In the glossary; proposed name".

### pt-finance-b (Not applied here)

- CHANGES.md names pt-finance-b:114 to 116 (in place of mgmt-shared-operations-a:175); those rows are not in this worklist (it ends at row 94), so nothing was applied for them in this part.

### pt-go-to-market-b (Other)

- Not on this worklist, seen while applying: `price-setting` open question 1 still says "The Management Team sets the upper dollar cap at the first operating budget (K-18)"; CHANGES (d) words the cap as "set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18)". No row asked for the change, so the text was left.

### pt-management-b (Rows not applied as written)

- `pt-management-b:60` (`responsibilities-tmlus-to-governance-original-tmlu`, Exposed, the original's event id): not marked proposed. The other side's row `mgmt-strategy-governance-d:161` shows the id was agreed (open-register-5/apply/mgmt-human-resources.md line 56, "I agree the Product Team's proposed event id"; Governance's `consumes` entry added, pt5-029). Open question 1 was settled as d:161 gives, and the Exposed cell's "*Proposed* id" remark became "id named by the emitter and agreed, fifth open register, pt5-029". Confirm in consent.

- `tmlu-negotiation`, Open question 1 still says "with the member deciding with the others", which P-27 and K-24 contradict as rows 102 to 106 do. No row asks for it, so the text is left; for the steward or the next round: "by the team's consensus and the member's agreement as a party (the member does not count when the team consents on its side; P-27)".

- `tmlu-record-keeping`, Open question 1 still calls the event id `pt:event/tmlu-record-keeping/tmlu-original-handed-over` "a Proposed id"; it was agreed (pt5-029; see `mgmt-strategy-governance-d:161`). No row asks for it, so the text is left; for the steward or the next round.
- `work-planning`, Outputs row "The planned work" still says "the candidate capability Progress tracking"; round 3 accepted it (as `pt-management-b:131` fixed the same words in `trade-off-reporting`). No row asks for it, so the text is left; suggested: "`pt:capability/progress-tracking`".
- `project-management-to-product-engineering-planned-work`, Required row, also says "the candidate capability Progress tracking"; same point, left as written.

### pt-product-development-a (Open points left in contract text)

- Removed open-question items keep their original numbers on the remaining items (no renumbering), so citations by number stay valid.

- `backup-and-restore-operation`, open question 6 ("Guarantee 5 has no scenario"; pt-product-development-a:65): the row leaves open whether to delete it (guarantee 5 is decided by the accepted entry's Exceptions). Left as written for the steward.

- `customer-data-loss-handling`, new guarantee 8 (pt-product-development-a:101): whether a first report needs the Site reliability engineer's acceptance (guarantee 5) is open; not written into the text.
- `delivery-pipeline-operation`, Inputs "The approval of a pipeline change" and precondition 2 (pt-product-development-a:181, :184): decided only for taking in Technical Team tooling (decided scenario "The team runs the Technical Team's tooling in its own pipeline"); for any other pipeline change proposed. No clause separates the two cases, so the whole term is marked *Proposed.*; the steward may split it.
- `delivery-pipeline-operation`, guarantee 9 (:186): only the clause "as a pipeline change the Delivery engineer approves" is marked; the advice part follows tech4-056.
- `devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration` (pt-product-development-a:196): open, no text given; no change. Which DevOps capability starts the regeneration and which reads the result is not recorded; neither DevOps contract carries the link.
- `live-product-maintenance`, Error row `pt.undecided.vulnerability-notice-handover-not-agreed` and open question 5 (pt-product-development-a:241): the row's fix is conditional ("delete unless the steward reads the row 'Single vulnerability notice' as not covering this notice: open"). Left in place and marked *Proposed.*; the Inputs row now names "Single vulnerability notice" (:240), so open question 5's wording conflicts with it until the steward decides. If deleted, the code may be retired in errors.md.
- `live-product-maintenance` (:245): placeholder items deleted; remaining guarantees keep their numbers (6, 7) in the source text, since other files may cite them by number (open).

### pt-product-development-b (Points left for the steward (no edit made))

- `pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss`, front matter `context_map_link.carries` still reads "Report of actions taken after customer data is lost or corrupted without a security breach"; both context maps now say "First and final report(s) ..." (Management context map line 316; Product Team context map line 258). Not changed: no row named the field.
- `pt:catalog/contract/production-ai-agent-oversight`, precondition 1: only its restriction part is proposed (pt-product-development-b:62). Marked `*Proposed:*` after the number with the clause "(the restriction part is proposed; a restoration is decided)", taken from the findings row; the Rules enforced bullet says the same.
- `pt:catalog/contract/production-ai-agent-oversight`, open question 4: replaced whole by the settled sentence (row pt-product-development-b:68 allowed the rest to be deleted); the legal-hold-notice text it held went with it.

### pt-product-evolution-a (Open points (not applied; for the steward))

- a:204 (`pt:catalog/contract/product-continuity-planning`, front matter `sources`): whether the superseded sources (Management decisions-steward-survey.md, Strategy & Governance 6 and 7; open-register-2 CONFIRMATIONS.md 16) stay listed, are marked superseded, or are dropped. Left listed as they were.
- a:153 (`pt:catalog/capability/new-venture-proposal`, "Starts when"): the accepted entry says the proposed ontology is "reviewed"; the contract now says "approved" (decided scenario). Whether the entry is aligned is an entry change, not made here.
- a:93 (`pt:catalog/contract/key-dependency-tracking`): no row added for the `precedes` edge to `bss:capability/contract-obligation-advice`; it is listed in `bss:catalog/contract/contract-obligation-advice` (line 86).

### pt-product-evolution-b (Applied as given, with a judgement)

- product-handover, Inputs row 11 and Links: the link to `product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms` points to a Management file; its existence was taken from row :206, not checked.
- product-handover, sources: "ontologies/management/domain-models/reviews/open-register-2/ (Q-052)" added as a folder; the exact file is open (row :26).
- retirement-completion contract, sources: "open-register-5/ (pt5-028)" added as a folder; the exact file was not named in row :146.
- product-results report contract (other side, mgmt-strategy-governance-d:156, :157): agreed by this domain (the row asked for agreement from `pt-product-evolution`) and applied; Management decisions-steward-survey (Strategy & Governance 11; Finance & Investor Relations 1) added to its sources.
- proposed-ontology-drafting, Outputs row 3: kind 2 fix to the "To" cell applied, and the row also marked *Proposed.* (row :151), since no scenario returns the outline "with what is to change".

### pt-product-ontology-a (Unclear fixes (left as written, marked or open))

- `catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge`, Shared meaning Note cells: pt-customer-experience-b:177 gave "" and pt-product-ontology-a:110 gave "Product Team glossary"; applied "Product Team glossary" (the same in the grounded-answers contract). For marketing-accurate-positioning, pt-go-to-market-b:193 gave "In the glossary (candidate term)" and pt-product-ontology-a:124 "Product Team glossary"; applied "Product Team glossary". The cartographer or steward may prefer one wording across all three.
- `catalog-stewardship-change-control-to-customer-support-grounded-answers`: pt-customer-experience-b:179 (kind 3, the route back is the drawn row "Recurring questions the approved catalog does not answer, and suspected catalog errors", Product Ontology 11, pt4-062) was applied; pt-product-ontology-a:115 (the "May not" route marked proposed) was therefore not marked, since the route is now named from a recorded row. Links, Decisions: pt-customer-experience-b:180 and pt-product-ontology-a:118 merged; pt-106 is cited as the work item, not as a decision.
- `catalog-stewardship-change-control-to-product-engineering-specifications-for-stories`, Links (pt-product-ontology-a:127): the capability contract named on the Product Ontology side, Capability and specification writing, sits in Contracts & MCP tool catalog, not in the link's `from` subdomain; the from side's approval is Meaning approval (`pt:capability/meaning-approval`). Whether to add `meaning-approval.md` as the from side's capability contract is open; left as written.
- `contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`, Exposed "The MCP catalog" When cell: pt-product-development-b:186 gave "When it is generated (...)" and pt-product-ontology-a:162 the longer text with Product Ontology 7; applied :162. Open question 1 deleted as both rows ask.
- `approved-knowledge-publishing`, open question 2: who decides publication outside the team moved to Links, Decisions; "for what content" kept as a new open question 1 (open, as the row says).
- Approved-knowledge contract, open question 1: whether Product Ontology 14 closes it is open (pt-customer-experience-b:178, pt-product-ontology-a:111); the text was updated and the question kept.

### pt-product-ontology-b (Changes for other files)

None. No row on this worklist needs an error code, graph edge, context-map row or glossary term changed: every Related capabilities fix records edges already in the graphs (pt-product-ontology-b:113's `requires` to `tech:capability/rule-correctness-review-method` is already the graph's edge).

### pt-product-ontology-b (Points to confirm)

- pt-product-ontology-b:136 (`shared-model-registration`, open question 6 marked settled): rests on the Owner text of `tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`; needs agreement from `tech-knowledge-engineering` only if it disputes that text.
- pt-product-ontology-b:135: the decisions were added to Links only; the front matter `sources` was not changed (the row names no source list change).
- Partial terms were marked with `*Proposed:*` before the clause the row names; in mcp-catalog-generation guarantee 5, rag-source-curation precondition 3, guarantee 6 and error row 3, the clause order was changed so the decided clause comes first (no words added beyond "no review is recorded in it" in rag-source-curation guarantee 6).
- pt-product-ontology-b:12 and :92 (`pt.undecided.catalog-entries-on-withdrawn-source`): treated as decided, not marked.

### tech-ai-agent-engineering-a (Left open in the contracts (no plain fix in the record))

- agent-conducted-practitioner-interviews: "Not promised" sentence still says "how consent is obtained or recorded (open question 3)"; open question 3 is now partly decided (P-60) (row :35).
- agent-tooling-fault-notification: open question 7 (row :111).
- agent-tooling-from-methods: open question 4 (row :121).

### tech-ai-agent-engineering-b (Left open (fix not plain from the record))

- `tech:catalog/contract/customer-off-boarding-automation-tooling`, Related capabilities (tech-ai-agent-engineering-b:27): the graph's edges `precedes` `tech:capability/adoption-documentation` and `parallel_with` from `tech:capability/non-production-isolation` are not listed; the section is limited to one journey. Add them or widen the scope line: open, text left.
- `tech:catalog/contract/customer-off-boarding-automation-tooling`, Error behaviour row `tech.undecided.off-boarding-tools-release-and-fault-route` (tech-ai-agent-engineering-b:23): the release route is now carried by recorded rows; the "When" cell fix is open. Row marked *Proposed.*, text left.
- `tech:catalog/contract/generator-fault-notification`, Open questions 7 (tech-ai-agent-engineering-b:47): "Who approves besides the MCP generator maintainer (entry, open question 7)" has no entry question; left as written, open. The Related capabilities row to MCP tool catalog generation ("entry, open question 6") and the "Not reported" sentence ("entry, open question 2") also cite old numbers with no matching entry question (old 6: whether the corrected release depends on the warning; old 2: whether regeneration is required, decided by AI & Agent Engineering 2); left as written, open.
- `tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`, Shared meaning "Rule proposal" (tech-ai-agent-engineering-b:29): marked proposed.
- `tech:catalog/contract/mcp-specification-tracking`, Error behaviour row `tech.undecided.mcp-change-handover-not-agreed` (tech-ai-agent-engineering-b:75): still cites "(entry, open question 5)", now about agent frameworks; whether the row is still needed is open. Row marked *Proposed.*, citation left.
- `tech:catalog/contract/mcp-specification-tracking`, intro "written for" and anchor journey (tech-ai-agent-engineering-b:78): anchor journey open (entry, open question 6); the `triggers` edge is now listed in Related capabilities.
- `tech:catalog/contract/model-integration`, Related capabilities (tech-ai-agent-engineering-b:130): the graph's edges `model-integration` precedes `agent-tooling-from-methods` and `agent-tooling-fault-notification`, and `agent-evaluation-tooling` parallel_with `model-integration`, are not listed; the section is limited to one journey. Add them or widen the scope line: open, text left. The row to the Recommendation and adoption register still says "no row carries the integration to the register"; left for the same review.
- `tech:catalog/contract/model-provider-watch`, Related capabilities (tech-ai-agent-engineering-b:147): the graph's edges `model-provider-watch` precedes `bss:capability/vendor-dependency-advice` and `pt:capability/change-impact-tracing` are not listed; the section is limited to `pt:journey/team-vendor-exit`. Add them or widen the scope line: open, text left.
- `tech:catalog/contract/rule-proposal-for-stewards`, Open questions 4 (tech-ai-agent-engineering-b:33): "(entry, open question 4)" points to the parked role question, not "whether the Agent methods engineer alone approves"; fix open, text left.
- `tech:catalog/contract/rule-proposal-for-stewards`, Error behaviour row `tech.not-found.rule-proposal-method-not-found` (tech-ai-agent-engineering-b:31): only the "read" case rests on nothing decided, but the not-found code covers all three cases; whole row marked *Proposed.*

### tech-architecture-standards-b (Another team's files)

- pt-product-development-b:207: `ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md`, Inputs ("Reference architectures, technical standards proposed, frameworks"), may need "guidance to meet an approved standard" added, now that the row is settled as carrying guidance and advice (Architecture & Standards 5; tech3-047). For `pt-product-development` at its next edit of that contract.

### tech-architecture-standards-b (Left open (not invented))

- Engineering principles: added to sources (and to Rules enforced as a bullet) for reference-architecture-publication, security-policy-incorporation, shared-vendor-selection, standard-billing-integration, standards-check-definition, standards-exception-advice and standards-proposal-drafting. Which term each principle enforces is open in every case, as the rows say.
- CHANGES.md's item on "The terms a risk is to be put in" (gives way to mgmt-risk-compliance-b:243, delete the Required row) concerns the cross-domain contract `architecture-decision-practice-adrs-to-enterprise-risk-technical-risk`, which is not on this worklist; not applied here.

### tech-delivery-practices-tooling-a (Other (exact text open))

- `api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`, Required rows: tech-ai-agent-engineering-b:157 says "Open: not recorded" overstates it (AI & Agent Engineering 4; `mcp-tool-catalog-generation`, guarantees 1 and 2: each operation needs complete documentation and a `permissions.yaml` entry or is left out and reported; each tool takes its description from the API documentation and its permission from `permissions.yaml`); only the file format is unrecorded. Exact text open, so both rows are left as written and marked *Proposed.*
- `ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change`, Error behaviour, `tech.not-permitted.mandatory-change-run-by-technical-team`: "Arranges cover in the Management Team" has no record behind it; the work is each Product Team's (mgmt-shared-operations-b:194). Fix open; row marked *Proposed.*
- Rows asking which term enforces a newly added engineering principle (agent-action-observability, backup-and-recovery-practice, capacity-planning-practice, contract-compatibility-checking, dependency-watch-tooling): open; the rules are listed in Rules enforced without a term.

### tech-delivery-practices-tooling-b (Left as written (not on the worklist; for a later pass))

- mandatory-change-tooling, Inputs row 3: "(*Reselecting the vendor for a shared component*, stage 4)"; the integration is at stage 5 in the journey map. Open question 4 still names the row "pipeline tooling, CI checks" and the Links section the old label.
- monitoring-tooling-provision, Inputs row 2: "(stage 2 to stage 3)"; monitoring tooling provision is at stage 4 now.
- monitoring-tooling-provision, "Not reported" paragraph (row b:72): fix open, text unchanged.
- mcp-catalog-refresh, ontology-check-integration, release-and-roll-back-practice: open questions and Related capabilities still quote "pipeline tooling, CI checks" (only the sections named in the rows were renamed).
- reliability-observability-practices-to-sre-..., open question 5: "Context-map rename and two-way marking are the cartographer's" is now done in both maps.
- incident-practice-guidance and reliability-practice-guidance, open question 3 / 2: "Still needs agreement from `pt-product-development`" for the row rename; pt-product-development agreed (pt-product-development-b:203).
- In "Rules enforced", where a row added an engineering-principles policy, the term it enforces is written as open, as the rows say.

### tech-experimentation-innovation-a (Other files (not edited here))

- Capability entry `tech:catalog/capability/research-agenda-setting`, open question 9 (tech-experimentation-innovation-a:239): still says the context-map rows carry facilitation and escalation "for hiring only"; the Business Support and Management "Consensus decisions & escalation" rows now carry any matter (E-0 to E-3). Out of date; to be fixed in the entry.

### tech-experimentation-innovation-a (Open, contract text left)

- `tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`, Owner (tech-talent-development:244): settled by CHANGES.md B2, steward `tech:role/mentor`; the script sets it. Owner section left as written (it already names Mentoring & skill growth). "Context-map link realized" paragraph 3 (tech-experimentation-innovation-a:139) was already marked *Proposed:*.

- `tech:catalog/contract/adopter-fault-notification`, Links (tech-experimentation-innovation-a:33): the row "packaged reusable assets" now carries the warning; whether the cross-domain contract is amended to carry it is not recorded. Left as written here. The cross-domain contract now carries the fault warning, corrected package and withdrawal notice in its Exposed table (row :173, applied); the adopter-fault-notification Links sentence can be brought in line in a later pass.

- `tech:catalog/contract/innovation-adoption-register`, Inputs row 2 "An adoption" and Outputs row 2 (tech-experimentation-innovation-a:95): the contract does not cite R-28 (the adopting team's Product engineer records an adoption in the register). Whether adoptions still pass through this capability is open; no text given. Left as written; the row's open clause is marked proposed.
- Product Team context map (tech-experimentation-innovation-a:107): only the Technical map was checked for the two-way "innovations discovered locally; adoption report back" row; the Product Team map's matching row should be checked by the cartographer.

done: tech:catalog/contract/adopter-fault-notification, 18 marked proposed, 8 changes
done: tech:catalog/contract/adoption-documentation, 13 marked proposed, 1 changes
done: tech:catalog/contract/adoption-support, 11 marked proposed, 1 changes
done: tech:catalog/contract/cross-context-validation, 11 marked proposed, 11 changes
done: tech:catalog/contract/cross-team-migration-method, 5 marked proposed, 3 changes
done: tech:catalog/contract/innovation-adoption-register, 10 marked proposed, 2 changes
done: tech:catalog/contract/innovation-generalization, 15 marked proposed, 2 changes
done: tech:catalog/contract/innovation-packaging, 12 marked proposed, 0 changes
done: tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments, 8 marked proposed, 3 changes
done: tech:catalog/contract/migration-method-development, 11 marked proposed, 2 changes
done: tech:catalog/contract/non-production-isolation, 6 marked proposed, 4 changes
done: tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets, 4 marked proposed, 11 changes
done: tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components, 6 marked proposed, 4 changes (tech-architecture-standards-b:229 applied, so the Shared meaning row "Reusable component" is not marked proposed: the term is in the Technical glossary, line 244, superseding tech-experimentation-innovation-a:187; b:230 needs no change)
done: tech:catalog/contract/portability-pattern-capture, 11 marked proposed, 2 changes
done: tech:catalog/contract/practical-experimentation, 10 marked proposed, 4 changes (duplicate `tech.declined.data-not-allowed-in-sandbox` rows 7 and 8 merged into row 7; open questions renumbered 1 to 6; whether the two D-11 rows have cross-domain contracts is open)
done: tech:catalog/contract/product-team-innovation-intake, 13 marked proposed, 4 changes
done: tech:catalog/contract/research-agenda-setting, 15 marked proposed, 7 changes

### tech-experimentation-innovation-b (Other notes)

- `technology-portability-migration-methods-to-product-engineering-technology-transfer-support` (row pt-product-development-b:208): the Product Team context-map row cites tech4-060 where the Technical row cites tech4-060 and tech4-073 link 1. Which citation is right is open; both rows are quoted as they stand.
- Consent given as `tech-experimentation-innovation` to tech-architecture-standards-b:232 (Exposed row adds "what the replacement must do") and -b:234 (May not adds the Experimentation & Innovation 10 conditions); both applied. Rows :69 (needs consent of `tech-architecture-standards`) and :78 (needs consent of `mgmt-shared-operations`) were applied as the worklist gives them; CHANGES.md withdraws neither.
- `research-partnership-coordination`, Inputs row "The research agreement" and Open questions 3 still say "signed within the delegated limit or, above it, by the Management Team". After C-02 A (bss-legal-b:152, applied in the cross-domain contract), a research agreement with no purchase is signed by the Management Team. No worklist row names these two places, so they were left; a follow-up row is needed.
- `technical-service-offering` (row :62): whether this contract now emits events on the service-agreements row is open.

### tech-knowledge-engineering-a (Not applied or left for the steward)

- a:156 (coaching contract, Exposed row 3, kind 2 "Open"): see above; no text given, nothing changed beyond the a:155 marking.

### tech-knowledge-engineering-b (Left open (no text given))

- `practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`: the pilot invitation (Exposed) and the team's accept or decline and de-identified findings (Required) are not written in; exact text open, needs consent of `pt-product-ontology` (tech-knowledge-engineering-b:70; pt-product-ontology-b:155).
- `practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`, open questions 1 and 4 (tech-knowledge-engineering-b:36, :37).
- `specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts`, open question 1 (tech-knowledge-engineering-b:112).
- `shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`: whether the two maps word the row alike (pt-product-ontology-b:159).

### tech-talent-development (Other notes)

- tech-talent-development:204 (new-hire-onboarding, Output "The end of onboarding, for mentor assignment"): rests only on the graph role edge text ("Mentor assignment at the end of onboarding"); its timing sits uneasily with Talent Development 8 (the mentor is matched from the assessment, which follows onboarding). Marked *Proposed.*; the role edge label in the Technical graph may need rewording (open, for the steward).

- tech-talent-development:14 (bss member hand-over, open question 1): an open question, not a numbered term; left as written (it already calls the candidate consumers a Proposal).
- pt-management-b:170 (members-available-for-selection, Required "That the team has selected a member", open question 3, Selection note): settled in part on the Product Team side (selection by consensus on the same job-related criteria as an outside hire, P-48 outline; the Membership coordinator tells the Technical Team, spec `technical-team-member-selection`). The row gave no exact text: text left, Required row and Selection row marked *Proposed.*; which row carries the selection is still open.

### tech-team-management-a (Specification headers (round 5c record, not edited here))

- conduct-and-conflict-of-interest-application.feature header still lists whether a member who stood aside may inform the discussion as undecided; P-40 settles it. Source: tech-team-management-a:33.
- emergency-referral-and-response.feature header still lists which role refers as undecided; its decided scenario names the Consensus facilitator. Source: tech-team-management-a:53.

### tech-team-management-b (Points for the steward (no change made beyond the marking))

- **Withdrawing an allocation after passing it on** (`team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations`, Permitted interactions row 1 and Error row 2). mgmt-human-resources-c:187 says the Management side defines it in `bonus-payout` guarantees 8 and 9; tech-team-management-b:64 and :65 say the team's right to withdraw is not settled (profit-share-allocation entry, Exceptions, "Not settled"). Applied both: the cell now cites bonus-payout guarantees 8 and 9 and stays marked *Proposed:*; the error row is marked *Proposed.* The same withdrawal row in `profit-share-allocation` (Error row 14, "Open; see the bonus payout contract") was left as written and marked. Whether the team side is now decided is for the steward.
- **P-08 against P-58** (CHANGES.md (b)). Applied in the bonus-allocations contract (Payroll "May" row, Links; sources now cite K-15 and P-58). `profit-share-allocation`, Error row 11 (`tech.undecided.profit-share-coverage-on-membership-change`), still says the payout side counts calendar days under P-08; CHANGES.md (b) does not name this contract, so it was left as written (row marked *Proposed.*). It should probably read "a leaver is paid pro rata (P-58, K-15)"; for the steward.

## From the main session's watch of the apply

- The open questions some parts renumbered (pt-product-ontology-a, mgmt-strategy-governance-b, mgmt-risk-compliance-b, tech-architecture-standards-b, mgmt-shared-operations-a): check that every "<contract> open question N" cited elsewhere still names the same question.
- pt-management-a: three leftover "any member may escalate" phrases that no row named.
- mgmt-strategy-governance-c applied its row :167 over mgmt-risk-compliance-b:231 on the product and delivery risk contract (context-map line 63); mgmt-risk-compliance to confirm.
- mgmt-strategy-governance-a: row a:166, corporate-strategy-cycle stages 6 and 7, is a journey change, not a contract change.
- bss-financial-advisory: B4's spread to the expense-advice contract and to the context map.
