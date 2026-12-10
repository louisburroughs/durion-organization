---
id: mgmt:domain-model/review/open-register-2/confirm-apply/lists-product-team
status: draft
owner: Product Team steward (knowledge-steward)
---

# Step 1 lists for the Product Team (prefix `pt`)

Prepared on 10 December 2026 for [`BRIEF.md`](BRIEF.md) Step 1, from `ontologies/product-team/knowledge-catalog/contracts/errors.md`, the Product Team `domain-map.md` (Decisions from review) and every row of the four `decisions-steward-survey.md` files that bear on a Product Team code. Citations were found by searching `ontologies/` for the exact code (10 December 2026). **These are proposals for the owning agents to confirm; no file other than this one was changed, and nothing is retired here.** Where a decision settles only part of a code's question, or names no row or role, the code is in the doubtful list, not the settled one. Agent names are those of `.claude/README.md`, by the domain of the capability whose contract or tool design cites the code.

Scope note: the file holds 429 `pt.undecided.*` rows; 85 are already marked retired, leaving 344 not retired. Of those 344, 47 are listed as settled (list 1a), 91 as doubtful (list 1b), 2 as kept by an explicit decision (list 1c) and the rest are not answered by any recorded decision (not listed; most are policy content, a role question, evidence outside the repository, or a context-map row nobody decided).


## List 1: Point 16, settled codes

### 1a. Codes whose question a recorded decision answers

Columns: code (all `pt.undecided.` unless stated); the decision; why it answers the code; citing contracts (`pt` unless prefixed with a team; the contract tables and the `errors` lists of tool designs); citing tool designs; other citing files; owning agent.

| # | Code | Decision | Why it answers the code | Contracts citing it | Tool designs citing it | Other files citing it | Owning agent |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `pt.undecided.persistent-deadlock-criteria` | Management Strategy & Governance 7 (Management `decisions-steward-survey.md`, line 108); Product Team `decisions-steward-survey.md`, second open register, pt2-039 | Direct discussion and consensus facilitation must come before escalation and any member may escalate once facilitation has failed; the failed facilitation is the criterion for a deadlock that goes up. The code also asks for the escalation procedure. | `business-support:consensus-facilitation`, `business-support:escalation-readiness-guidance`, `consensus-decision-making`, `deadlock-escalation`, `facilitation-and-mediation-requests`, `member-removal-from-team` | `business-support:consensus-facilitation`, `business-support:escalation-readiness-guidance`, `consensus-decision-making`, `deadlock-escalation`, `facilitation-and-mediation-requests`, `member-removal-from-team` | 3 review, notes or competency-question files | `pt-management` |
| 2 | `pt.undecided.personal-stake-in-decision` | Product Team `decisions-steward-survey.md`, open register, pt-099; Finance 2; Management other 18; Management `decisions-steward-survey.md` Team Management 10 | The decision states the shape (declare, stand aside; a stake every decider shares is declared and does not stop the decision). The code's own meaning text already is the decided wording: it is a rename or retirement, not a new answer. Pt-099 (c), a member's own TMLU not being a stake, is still a Proposal. | `conflict-of-interest-handling`, `consensus-decision-making`, `member-removal-from-team`, `tmlu-review` | `consensus-decision-making`, `member-removal-from-team` | `management/knowledge-catalog/capabilities/conflict-of-interest-rule-setting.md`, `product-team/domain-models/decisions-steward-survey.md`, `product-team/knowledge-catalog/capabilities/conflict-of-interest-handling.md`; 16 review, notes or competency-question files | `pt-management` |
| 3 | `pt.undecided.product-receivers-readiness` | Product Team `decisions-steward-survey.md`, open register, pt-059; Product Evolution 14 | `pt:capability/product-handover` records a person's confirmation on the four conditions of Product Evolution 14. Which role holds the confirmation stays a parked role question. | `product-handover` | `product-handover` | 1 review, notes or competency-question files | `pt-product-evolution` |
| 4 | `pt.undecided.capacity-plan-budget-commitment` | Product Team `decisions-steward-survey.md`, Finance 7 | Plans that shape spending stand on the accountable role's approval; only the budget and its changes are agreed by consensus; nothing commits spend until the agreed budget holds it. | `technical:capacity-planning-practice` | `technical:capacity-planning-practice` | `technical/knowledge-catalog/capabilities/capacity-planning-practice.md`; 2 review, notes or competency-question files | `pt-product-development` |
| 5 | `pt.undecided.original-tmlu-custody` | Technical `decisions-steward-survey.md`, Team Management 10 (line 140); Management `decisions-steward-survey.md`, mgmt2-065 (line 307) and second-register confirmation 2 (line 320); `open-register-2/CONFIRMATIONS.md` point 2 | Custody of an original passes to Governance only when a termination case opens, from the member's team, and the team keeps a copy. The code asks when and how custody passes. | `tmlu-record-keeping` | `tmlu-record-keeping` | 2 review, notes or competency-question files | `pt-management` |
| 6 | `pt.undecided.signed-vendor-contract-handover-not-agreed` | Product Team `decisions-steward-survey.md`, Finance 12; Conflict 10 | The signature result goes to Outside service contracting and a provider becomes a team vendor in Purchasing & outside services only once signed. No decision names a context-map row; the cartographer's table is separate. | `team-vendor-management` | `team-vendor-management` | 1 review, notes or competency-question files | `pt-finance` |
| 7 | `pt.undecided.catalog-history-in-product-transfer` | Product Team `decisions-steward-survey.md`, Product Evolution 15 | During a transfer the whole catalog history passes to the receiving team with its holds. The code's own text already cites it. | `catalog-version-history` | `catalog-version-history` | 2 review, notes or competency-question files | `pt-product-ontology` |
| 8 | `pt.undecided.continuity-plan-agreement` | Product Team `decisions-steward-survey.md`, Product Evolution 1; open register pt-111 (Option B) | The periodic continuity-plan review needs the team's consensus; the Continuity steward updates the plan between reviews without waiting and the next review takes the change to consensus. A disagreement follows the consensus-failure route. | `product-continuity-planning` | `product-continuity-planning` | 1 review, notes or competency-question files | `pt-product-evolution` |
| 9 | `pt.undecided.on-call-cover-during-product-transfer` | Product Team `decisions-steward-survey.md`, Product Evolution 15 and 14 | During a transfer both teams hold on-call duty and access for an overlap; handover requires receiving members on call with production access. | `on-call-and-operating-procedures` | `on-call-and-operating-procedures` | 1 review, notes or competency-question files | `pt-product-development` |
| 10 | `pt.undecided.production-access-and-accounts-on-product-transfer` | Product Team `decisions-steward-survey.md`, Product Evolution 15 and 14 | Both teams hold access for an overlap and Identity & access management grants and revokes under Business Support's policy. Which team's Delivery engineer approves, and the exact moment of removal, are not stated: owner to confirm. | `production-infrastructure-operation` | `production-infrastructure-operation` | none | `pt-product-development` |
| 11 | `pt.undecided.version-in-force-not-defined` | Product Team `decisions-steward-survey.md`, Product Evolution 16 | A version is recorded at approval, before publishing, and is in force from release. | `technical:ontology-rule-correction-method` | `technical:ontology-rule-correction-method` | `technical/knowledge-catalog/capabilities/ontology-rule-correction-method.md`; 3 review, notes or competency-question files | `pt-product-ontology` |
| 12 | `pt.undecided.financial-risk-report-handover-not-agreed` | Product Team `decisions-steward-survey.md`, What the open points left, L3; open register pt-031, pt-032 | The financial risk report is an input to the team's risk report (Team budget & P&L to Project management); `financial-risk-reporting` no longer goes to Enterprise risk on its own. | `financial-risk-reporting` | `financial-risk-reporting` | 2 review, notes or competency-question files | `pt-finance` |
| 13 | `pt.undecided.retirement-step-ownership` | Product Team `decisions-steward-survey.md`, Product Evolution 13; Customer Experience 9 | Product retirement execution holds the plan and orders the switch-off, DevOps carries it out, Work planning schedules steps only, and off-boarding is one case per customer in Customer success & accounts. | `customer-off-boarding`, `product-retirement-execution` | `customer-off-boarding`, `product-retirement-execution` | 1 review, notes or competency-question files | `pt-customer-experience`, `pt-product-evolution` |
| 14 | `pt.undecided.billing-service-configuration-split` | Product Team `decisions-steward-survey.md`, Go-to-Market 5; open register pt-071 | The team agrees and publishes prices and plans and hands them over; Revenue collection & billing operations configures the billing service without re-checking the price. | `billing-integration-operation` | `billing-integration-operation` | none | `pt-product-development` |
| 15 | `pt.undecided.facilitation-request-route-not-agreed` | Product Team `decisions-steward-survey.md`, Management 11; Product Team `context-map.md` line 316 (Consensus decisions & escalation, two-way) | Every request for help in a disagreement goes through Facilitation and mediation requests; the row to Business Support facilitation exists. | `facilitation-and-mediation-requests` | `facilitation-and-mediation-requests` | 1 review, notes or competency-question files | `pt-management` |
| 16 | `pt.undecided.vendor-exit-handover-not-agreed` | Product Team `decisions-steward-survey.md`, Product Development 11; Finance other 18; open register pt-054; What the open points left, L3 | Reliability monitoring publishes vendor services and sends the failure notice to Purchasing & outside services and Product succession & continuity; the model change notice goes Product engineering to Purchasing & outside services and SRE; the team vendor's risk goes into the team's risk report. Whether each row is drawn is for the cartographer. | `team-vendor-exit-planning` | `team-vendor-exit-planning` | 1 review, notes or competency-question files | `pt-finance` |
| 17 | `pt.undecided.escalation-procedure-not-defined` | Management `decisions-steward-survey.md`, Strategy & Governance 6 and 7 (lines 107, 108); Technical Team Management 3 (line 133); Product Team `decisions-steward-survey.md`, second open register, pt2-039 ("Already settled, Option B") | Direct discussion and facilitation first; any member may escalate once facilitation has failed; the Management Team's outcome is direction that returns the matter to the team; a team that still cannot agree goes to The Board (confirmation 6). Also named in point 15 (list 2). | `consensus-decisions-escalation-to-governance-escalations`, `deadlock-escalation` | `deadlock-escalation` | 7 review, notes or competency-question files | `pt-management` |
| 18 | `pt.undecided.who-decides-to-escalate` | Management `decisions-steward-survey.md`, Strategy & Governance 7 (line 108); Product Team second open register pt2-039 | Any member may escalate once facilitation has failed. | `deadlock-escalation` | `deadlock-escalation` | 1 review, notes or competency-question files | `pt-management` |
| 19 | `pt.undecided.data-migration-at-vendor-exit` | Product Team `decisions-steward-survey.md`, Product Development 11; second open register pt2-051 | Recovering data from a leaving vendor is its own DevOps capability (`vendor-data-recovery`), used at stage 4 of `team-vendor-exit` instead of customer environment and data migration. | `customer-environment-and-data-migration` | `customer-environment-and-data-migration` | 1 review, notes or competency-question files | `pt-product-development` |
| 20 | `pt.undecided.vendor-failure-notice-not-agreed` | Product Team `decisions-steward-survey.md`, Product Development 11 | Reliability monitoring in SRE publishes the vendor services the product depends on and sends failure notice to Purchasing & outside services and Product succession & continuity. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 21 | `pt.undecided.p-l-reading-handover-not-agreed` | Product Team `decisions-steward-survey.md`, Product Evolution 19 (as amended in review) | The team's P&L reaches Product roadmap & improvement as an agreed message from Team budget & P&L, its one landing point. | `product-p-l-review` | `product-p-l-review` | 1 review, notes or competency-question files | `pt-finance` |
| 22 | `pt.undecided.architecture-choice-decision-scope` | Product Team `decisions-steward-survey.md`, Product Development 16 | Engineers decide choices inside the product; choices that change cost, vendors or the whole product need team consensus. | none | none | 1 review, notes or competency-question files | `pt-product-development` |
| 23 | `pt.undecided.roadmap-item-content-not-defined` | Product Team `decisions-steward-survey.md`, Product Evolution 18 | Every roadmap item states a measurable intended result when handed on. | `roadmap-item-handoff` | `roadmap-item-handoff` | none | `pt-product-evolution` |
| 24 | `pt.undecided.release-approval-not-defined` | Product Team `decisions-steward-survey.md`, Product Development 7 and 9; Conflict 14 | The Product engineer role approves a change before it passes to DevOps; a switch-over release needs the team's recorded consensus to switch. How a higher-risk release is agreed is not stated: owner to confirm. | `release-deployment`, `release-planning-and-rollback`, `technical:release-and-roll-back-practice` | `release-deployment`, `release-planning-and-rollback`, `technical:release-and-roll-back-practice` | 1 review, notes or competency-question files | `pt-product-development` |
| 25 | `pt.undecided.breach-notice-route-to-customers` | Product Team `decisions-steward-survey.md`, open register pt-056 | `customer-breach-notice-delivery` delivers the approved notice only through the Customer success partner and Customer support. | `incident-intake-and-reporting`, `support-request-handling` | `incident-intake-and-reporting` | none | `pt-customer-experience` |
| 26 | `pt.undecided.security-incident-referral-route` | Product Team `decisions-steward-survey.md`, Product Development 2 | Incident response in SRE carries a confirmed report into triage and triggers Security incident response. | `emergency-referral-and-response` | `emergency-referral-and-response` | none | `pt-management` |
| 27 | `pt.undecided.hardening-confirmation-by-security-operations` | Product Team `decisions-steward-survey.md`, Product Development 2 | While a security incident is open, Security operations confirms that a hardening closes the cause before release. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 28 | `pt.undecided.marketing-compliance-check-before-release` | Product Team `decisions-steward-survey.md`, open register pt-048 | `marketing-material-compliance-check` exists and the Product marketer approves release; this answers who checks. What the advertising and consent rules are stays policy content: owner to confirm. | `campaign-management`, `marketing-material-compliance-check`, `marketing-materials-production` | `campaign-management`, `marketing-material-compliance-check`, `marketing-materials-production` | 1 review, notes or competency-question files | `pt-go-to-market` |
| 29 | `pt.undecided.roll-back-decision-in-incident` | Product Team `decisions-steward-survey.md`, Product Development 1 | During a product incident the Incident coordinator role decides a roll-back and the Delivery engineer role carries it out. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 30 | `pt.undecided.release-over-failed-test` | Product Team `decisions-steward-survey.md`, Product Development 7 | A failing change is never released; a broken test is fixed as its own change. | none | none | 1 review, notes or competency-question files | `pt-product-development` |
| 31 | `pt.undecided.contract-template-binding` | Product Team `decisions-steward-survey.md`, Product Development 3 | A Technical Team practice is an optional input; only Management-approved standards bind. | `contract-definition`, `technical:capability-and-cross-domain-contract-method`, `technical:specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates` | `contract-definition`, `technical:capability-and-cross-domain-contract-method` | `technical/knowledge-catalog/capabilities/capability-and-cross-domain-contract-method.md`; 1 review, notes or competency-question files | `pt-product-ontology` |
| 32 | `pt.undecided.design-with-standing-accessibility-barrier` | Product Team `decisions-steward-survey.md`, Product Development 14 | A known accessibility barrier holds the design; an exception by consensus only where no legal accessibility obligation applies. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 33 | `pt.undecided.production-or-customer-data-in-sandbox` | Product Team `decisions-steward-survey.md`, Product Development 15; open register pt-014 | Sandboxes receive synthetic or masked data only; anything else needs an exception in Security policy & risk. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 34 | `pt.undecided.usability-session-privacy-safeguards` | Product Team `decisions-steward-survey.md`, Conflict 24; Product Development 15 | Usability material is kept in the product research repository with consent, restricted access, only aggregates leaving it, retention under the records schedule. | `usability-testing` | `usability-testing` | none | `pt-product-development` |
| 35 | `pt.undecided.usability-test-before-build` | Product Team `decisions-steward-survey.md`, Product Development 14 | Usability testing for any change to a user workflow, otherwise at the team's choice. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 36 | `pt.undecided.help-content-accessibility-check` | Product Team `decisions-steward-survey.md`, Go-to-Market 11; Customer Experience 11; open register pt-108 | Accessibility is checked in Customer onboarding & education when content is approved, with the Technical Team's accessibility guidance. | `help-content-currency`, `user-guide-and-help-content-authoring` | `help-content-currency`, `user-guide-and-help-content-authoring` | none | `pt-customer-experience` |
| 37 | `pt.undecided.practitioner-consent-recording` | Product Team `decisions-steward-survey.md`, Product Ontology 5 | Research privacy safeguards, including recording consent, come before the method choice. | `practitioner-interviews-and-observation`, `research-privacy-safeguards` | `practitioner-interviews-and-observation` | `product-team/knowledge-catalog/capabilities/practitioner-interviews-and-observation.md`; 4 review, notes or competency-question files | `pt-product-ontology` |
| 38 | `pt.undecided.practitioner-recruitment` | Product Team `decisions-steward-survey.md`, Product Ontology 5 | Recruitment and any incentive sit in Practitioner interviews and observation. | `practitioner-interviews-and-observation` | `practitioner-interviews-and-observation` | `technical/knowledge-catalog/contracts/errors.md` | `pt-product-ontology` |
| 39 | `pt.undecided.bundle-licence-advice` | Product Team `decisions-steward-survey.md`, Product Ontology 15; open register pt-080 | The ontology bundle is recorded as Durion IP by notice after the inventory, with Intellectual property support advising. | `ontology-bundle-setup` | `ontology-bundle-setup` | 2 review, notes or competency-question files | `pt-product-ontology` |
| 40 | `pt.undecided.graph-validation-fault-handling` | Product Team `decisions-steward-survey.md`, Product Development other 17; Product Ontology 10 | A validation fault blocks only where an approved standard says so. | `knowledge-graph-authoring` | `knowledge-graph-authoring` | none | `pt-product-ontology` |
| 41 | `pt.undecided.customers-told-of-wrong-answers` | Product Team `decisions-steward-survey.md`, Product Ontology 13 | Support request handling tells affected customers. | `ontology-grounded-answering` | `ontology-grounded-answering` | 1 review, notes or competency-question files | `pt-customer-experience` |
| 42 | `pt.undecided.rule-review-selection-not-defined` | Product Team `decisions-steward-survey.md`, Product Ontology 12 | The team picks rules by the method's criteria and may review without it, recording that it did. | `technical:rule-correctness-review-method` | `technical:rule-correctness-review-method` | `technical/knowledge-catalog/capabilities/rule-correctness-review-method.md`; 3 review, notes or competency-question files | `pt-product-ontology` |
| 43 | `pt.undecided.customer-technical-contact-route` | Product Team `decisions-steward-survey.md`, Product Development 10 | Customer onboarding & education arranges contact with a new customer's people; Product engineering connects to the customer's systems on its own external-party row through an anti-corruption layer. | none | none | 1 review, notes or competency-question files | `pt-product-development` |
| 44 | `pt.undecided.design-system-change-approver` | Product Team `decisions-steward-survey.md`, Product Development 13 | A design-system change is approved by the Product designer role with the Product engineer role. | none | none | 2 review, notes or competency-question files | `pt-product-development` |
| 45 | `pt.undecided.customer-research-privacy-safeguards` | Product Team `decisions-steward-survey.md`, Product Evolution 9 (as amended in review) | Research into a new product idea, including non-customers, sits in Customer feedback & discovery, which applies the Research privacy safeguards widened to cover it. | `customer-discovery-research` | `customer-discovery-research` | `product-team/knowledge-catalog/capabilities/research-privacy-safeguards.md`; 2 review, notes or competency-question files | `pt-customer-experience` |
| 46 | `pt.undecided.research-with-non-customers` | Product Team `decisions-steward-survey.md`, Product Evolution 9 | Research including non-customers sits in Customer feedback & discovery with the safeguards widened. | `customer-discovery-research` | `customer-discovery-research` | `product-team/knowledge-catalog/capabilities/usability-testing.md`; 2 review, notes or competency-question files | `pt-customer-experience` |
| 47 | `pt.undecided.market-study-for-new-product-idea` | Product Team `decisions-steward-survey.md`, Product Evolution 8 | A market study is used where one exists but is not a condition of the opportunity assessment. | `market-and-competitor-analysis` | none | 1 review, notes or competency-question files | `pt-go-to-market` |

Settled codes by owning agent (a code citing contracts of two agents counts once for each): `pt-customer-experience` 6, `pt-finance` 4, `pt-go-to-market` 2, `pt-management` 7, `pt-product-development` 17, `pt-product-evolution` 4, `pt-product-ontology` 8.

### 1b. Doubtful: a decision bears on the code but does not answer all of it

Left out of 1a. Each line names the decision nearest the code and what it leaves unanswered. The owning agent is the domain of the contract that raises the code (from `errors.md`, "Raised by").

| # | Code | What the decision gives and what stays open | Owning agent |
| --- | --- | --- | --- |
| 1 | `pt.undecided.hire-budget-procedures-undefined` | Management 2 says corporate procedures bind at intake only once published as conditions; the procedures themselves are still not defined (Product Team domain map open question 3). | `pt-finance` |
| 2 | `pt.undecided.bonus-portion-remainder` | Finance 3 (Payroll checks the total is within the bonus portion) and Finance 4 (nil allocation reported as 'nothing allocated', share held) answer only part: remainders and a loss period are not stated. | `pt-finance` |
| 3 | `pt.undecided.corporate-bonus-rules-undefined` | Finance 3 and pt-050 say Governance sets the rules and add `corporate-bonus-rule-setting`; the rule content is policy (pt-051), so the code's question remains. | `pt-finance` |
| 4 | `pt.undecided.membership-return-point` | Management 5 and the domain map put rebuilds with Product portfolio management; no decision says at what point membership decisions pass back. | `pt-management` |
| 5 | `pt.undecided.funding-of-unprofitable-product` | Finance 9, pt-055 and Product Evolution 6 cover the funding request and trials; funding of a product not yet profitable is policy (bss2-022, P). | `pt-product-evolution` |
| 6 | `pt.undecided.new-product-scope-boundary` | Product Evolution 2 splits Strategic domain modeling from Scope change modeling; where the line falls is not stated. | `pt-product-evolution` |
| 7 | `pt.undecided.discovery-findings-handover` | Product Evolution 7 and 8 name discovery evidence for an opportunity assessment; no decision names the row. | `pt-customer-experience` |
| 8 | `pt.undecided.proposal-model-agreement` | Product Evolution 1 and Management 6 need consensus to submit a proposal; whether the draft division needs it first is not stated. | `pt-product-ontology` |
| 9 | `pt.undecided.key-dependency-report-not-agreed` | pt-030 draws Product succession & continuity to Project management for the residual key-person dependency; the code also names Workplace technology & support, which no decision answers. | `pt-product-evolution` |
| 10 | `pt.undecided.product-handover-scope` | Product Evolution 14 and 15 and pt-059 cover plan, history, runbooks, on-call and access; contracts, vendors, budget and personal data are not stated. | `pt-product-evolution` |
| 11 | `pt.undecided.tmlu-procedures-undefined` | Management 8 settles how a TMLU is agreed; the procedures' content is Governance's and unrecorded. | `pt-management` |
| 12 | `pt.undecided.forecast-handover-not-agreed` | Finance 6 routes inputs into the forecast; where the forecast goes (capital allocation, succession, pricing) is not stated. | `pt-finance` |
| 13 | `pt.undecided.hand-back-on-return-not-defined` | Management 16 settles return and non-return; a partial, contested or changed-duty hand-back is not stated. | `pt-management` |
| 14 | `pt.undecided.budget-input-from-matching` | Finance 6 routes people inputs through Revenue and cost forecasting; the code asks what stage 2 of the budget journey takes from matching. | `pt-management` |
| 15 | `pt.undecided.capacity-cost-tracking-source-undefined` | Finance 8 says actuals come back from the books; the code asks about the provider's own figures against spend reported back. | `pt-product-development` |
| 16 | `pt.undecided.budget-comparison-handover-not-agreed` | Finance 9, pt-031 and L3 route financial risk to the team report; advisors are not covered. | `pt-finance` |
| 17 | `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` | Finance 9 and pt2-027 (confirmation 9) give the funding decision back; the code also names capacity received. | `pt-product-evolution` |
| 18 | `pt.undecided.trade-off-budget-effect-handover` | Conflict 16 removes trade-off reporting from budget revision; no row for the budget effect is named. | `pt-management` |
| 19 | `pt.undecided.profit-share-split-revision` | Finance 4 covers a correction before payment; revision after allocations are sent or funds committed is not stated. | `pt-finance` |
| 20 | `pt.undecided.profit-share-split-without-distributable-profit` | Finance 4 covers a nil allocation; the nil or loss period for the split is not stated. | `pt-finance` |
| 21 | `pt.undecided.profit-share-use-or-remainder-undefined` | Finance 1 names the three portions; another use or an unallocated remainder is not stated. | `pt-finance` |
| 22 | `pt.undecided.contract-measure-against-signature-limit` | Conflict 10 puts the one limit check in Signature routing; what is compared (price, term, value) is not stated. | `pt-go-to-market` |
| 23 | `pt.undecided.negotiated-term-against-pricing-limit` | Finance 11 and Go-to-Market 6 and 7 cover limits and price consent; a discount or non-standard term is not named. | `pt-go-to-market` |
| 24 | `pt.undecided.opportunity-won-not-defined` | Go-to-Market 3 and 15 end an opportunity on signature and change; 'won' is not defined. | `pt-go-to-market` |
| 25 | `pt.undecided.vendor-contract-handover-not-agreed` | Finance 12, 13 and 18 route signature, shared vendors and purchase; the request, draft and build-or-buy position rows are not all named. | `pt-finance` |
| 26 | `pt.undecided.vendor-renewal-decision-route` | Finance 13 and 15 and pt-111 cover exit planning and the start of an exit; who decides a renewal or renegotiation is not stated. | `pt-finance` |
| 27 | `pt.undecided.removal-referral-not-agreed` | Management 12 and 15 cover removal and departures; no decision names the row to Employment & separation. | `pt-management` |
| 28 | `pt.undecided.known-stakes-not-defined` | Management other 18 and Team Management 10 define the declaring shape; what counts as a known stake and where held is not stated. | `pt-management` |
| 29 | `pt.undecided.undeclared-or-late-stake` | Team Management 10 (anyone may raise a stake; handled only if disputed) answers part; a late discovery after the decision is not stated. | `pt-management` |
| 30 | `pt.undecided.approver-of-meaning-not-defined` | Product Development other 17 and Product Ontology 1 name approval under agreed decision rights; what is recorded as the approver is not stated. | `pt-product-ontology` |
| 31 | `pt.undecided.production-change-approval-scope` | Product Development 9 requires approval of every change bound for production; an automatic adjustment of production is not named. | `pt-product-development` |
| 32 | `pt.undecided.published-language-in-product-transfer` | Product Evolution 15 passes the whole catalog history; what Approved knowledge publishing does for the receiving team is not stated. | `pt-product-ontology` |
| 33 | `pt.undecided.customer-data-use-in-analysis` | Go-to-Market 19 keeps personal data to the minimum and aggregate; whether a finding may name a customer is not answered. | `pt-go-to-market` |
| 34 | `pt.undecided.screening-referral-handover-not-agreed` | Go-to-Market 2 and pt-023 say Sales receives the result and Compliance answers questions; the row is not named. | `pt-go-to-market` |
| 35 | `pt.undecided.subscription-change-handover-not-agreed` | Go-to-Market 14 and 15 and Customer Experience 9 route changes and endings; the row to Pricing & subscriptions is not named. | `pt-go-to-market` |
| 36 | `pt.undecided.subscription-change-outside-plan-rules` | Go-to-Market 15 sends a negotiated expansion through Sales & customer contracts; a change outside the plan's rules is not named as that case. | `pt-go-to-market` |
| 37 | `pt.undecided.tmlu-review-conduct-not-defined` | Management 8 and 10 set the route; who takes part and a member's disagreement with the result stay open (`tmlu-review` open question 6, confirmation 19). | `pt-management` |
| 38 | `pt.undecided.expansion-beyond-set-plans` | Go-to-Market 15 and Customer Experience 2 give the expansion route; an offer no set plan covers is not named. | `pt-customer-experience` |
| 39 | `pt.undecided.expansion-handover-not-agreed` | Go-to-Market 15 and Customer Experience 2 name Sales and setup; the row for the analysis behind it is not named. | `pt-customer-experience` |
| 40 | `pt.undecided.off-boarding-handover-not-agreed` | The domain map and Customer Experience 9 name who does each step; no decision states the cross-domain message. | `pt-customer-experience` |
| 41 | `pt.undecided.succession-case-team-agreement` | Product Evolution 1 needs consensus for the periodic continuity-plan review; the succession case is not named. | `pt-product-evolution` |
| 42 | `pt.undecided.billing-and-revenue-data-source-undefined` | Finance 8 and 10 bring actuals back from the books for the budget; the commercial results report is not named. | `pt-go-to-market` |
| 43 | `pt.undecided.credit-or-refund-against-pricing-limit` | The domain map and Finance 11 put credits under the team pricing limit and above-limit decisions with the Management Team; the limit has no value (policy). | `pt-customer-experience` |
| 44 | `pt.undecided.credit-or-refund-handover-not-agreed` | Finance 10 and pt-056 cover the credit's cost and the decision limit; the contract and limit reads are not named. | `pt-customer-experience` |
| 45 | `pt.undecided.failed-migration-or-unaccepted-setup` | Customer Experience 1 covers an unaccepted setup; a migration failing part-way is not stated. | `pt-product-development` |
| 46 | `pt.undecided.customer-access-closure-scope` | Customer Experience 9 and the domain map have DevOps close the customer's environment; whether Identity & access management revokes users' access is not stated. | `pt-product-development` |
| 47 | `pt.undecided.innovation-sharing-prior-steps` | Product Evolution 5 and pt2-054 define the hand-over; prior trial or IP recording is not stated. | `pt-product-evolution` |
| 48 | `pt.undecided.planned-work-handover-not-agreed` | Management 17 and Product Evolution 13 route work to Work planning; the retirement plan to Project management is not named. | `pt-management` |
| 49 | `pt.undecided.work-plan-approval-by-members` | Management 6 (a member's own planned work needs no consensus) and Finance 7 (accountable role) answer parts only. | `pt-management` |
| 50 | `pt.undecided.account-health-handover-not-agreed` | Product Evolution 19 and pt-096 draw the aggregated row to Product roadmap & improvement; the evidence from Business analytics and the row to Product succession & continuity are not covered. | `pt-customer-experience` |
| 51 | `pt.undecided.customer-feedback-personal-data` | Go-to-Market 19 and Customer Experience 7 and 8 cover minimum data and leaving reasons; an item naming a person is not stated. | `pt-customer-experience` |
| 52 | `pt.undecided.feedback-reply-content` | Customer Experience 7 and 8 cover feedback added before a reply and leaving reasons; the reply's content is not stated. | `pt-customer-experience` |
| 53 | `pt.undecided.intended-result-form-not-defined` | Product Evolution 18 requires a measurable intended result; its form is not stated (the roadmap item content code, in list 1, rests on the same decision). | `pt-product-evolution` |
| 54 | `pt.undecided.r-d-commitment-beyond-r-d-portion` | Product Evolution 6 and Finance 1 settle the R&D share and operating-budget use for trials; a commitment above the portion is not stated. | `pt-finance` |
| 55 | `pt.undecided.marketing-commitment-beyond-marketing-portion` | Go-to-Market 13 settles the fund and operating-budget use for campaigns; a commitment above the portion is not stated. | `pt-finance` |
| 56 | `pt.undecided.roadmap-outcome-handover-not-agreed` | Product Evolution 19 and pt-096 route feedback outcomes through Customer success & accounts and Customer support, never directly from Product roadmap & improvement; the code names Customer feedback & discovery. | `pt-customer-experience` |
| 57 | `pt.undecided.delivery-risk-content` | pt-029 (Option A) sends delivery risk to the team report; what it holds is Enterprise risk's policy content (mgmt-103). Confirmation 10 retires `devops-to-enterprise-risk-delivery-risk` (a cross-domain contract name, not an error code). | `pt-product-development` |
| 58 | `pt.undecided.licence-advice-before-shipping` | Customer Experience other 14 and pt-084 say licence advice is an input to purchasing and sourcing, never a gate beyond the licence obligation; shipping is not named. | `pt-product-development` |
| 59 | `pt.undecided.shipped-component-inventory-handover-not-agreed` | Customer Experience other 14 and Product Evolution 17 say two records linked by component; the row for the inventory's answer is not named. | `pt-product-development` |
| 60 | `pt.undecided.agent-return-to-service-approver` | Product Development 5 says a halted agent returns only after its rule is corrected and tools released; who agrees is not stated. | `pt-product-development` |
| 61 | `pt.undecided.agent-risk-report-content` | pt-029 sends AI-agent risk to the team report; content is Enterprise risk's policy. | `pt-product-development` |
| 62 | `pt.undecided.action-pending-emergency-declaration` | The domain map keeps incident handling below the emergency level; what the team may do while a referral waits is not stated. | `pt-management` |
| 63 | `pt.undecided.containment-decision-side` | Product Development 2 sets the SRE and Security operations hand-over; who decides containment is not stated. | `pt-product-development` |
| 64 | `pt.undecided.incident-referral-handover-not-agreed` | Product Development 1 routes a declared emergency's decisions through Consensus decisions & escalation; the referral row is not named. | `pt-product-development` |
| 65 | `pt.undecided.data-loss-security-cause-handling` | Product Development 2 covers a security incident; a cause found during data-loss handling is not stated. | `pt-product-development` |
| 66 | `pt.undecided.campaign-plan-consensus` | Finance 7 (plans that shape spending stand on the accountable role) could answer it, but no decision applies it to a campaign plan. | `pt-go-to-market` |
| 67 | `pt.undecided.test-data-from-customer-or-production` | Product Development 15 covers sandboxes; tests are not named. | `pt-product-development` |
| 68 | `pt.undecided.api-documentation-differs-from-contract` | Product Ontology 8 defines 'stale' against the capability contract or the OpenAPI document; which is the documentation's source is not stated. | `pt-product-ontology` |
| 69 | `pt.undecided.change-of-meaning-or-fix` | Product Development other 17 says substantive new or changed meaning needs consensus; who rules on a disputed case is not stated. | `pt-product-ontology` |
| 70 | `pt.undecided.launch-handover-not-agreed` | Go-to-Market 10, pt-109 and Customer Experience 10 route readiness; the other launch rows are not named. | `pt-go-to-market` |
| 71 | `pt.undecided.launch-readiness-handover-not-agreed` | Customer Experience 10 sends launch readiness through release education readiness; the Marketing to Customer onboarding & education row is not named. | `pt-customer-experience` |
| 72 | `pt.undecided.local-innovation-trial-decision-undefined` | Product Evolution 1 and 6 cover consensus where a result commits the team and trial funding; what is tried is not stated. | `pt-product-evolution` |
| 73 | `pt.undecided.conflicting-rule-sources` | Product Ontology 17 lists conflicts between code and documents as gaps for the steward, only for an existing product's ontology. | `pt-product-ontology` |
| 74 | `pt.undecided.permissions-record-route-to-product-engineering` | Product Ontology 7 settles generation from OpenAPI.yaml and permissions.yaml; the row for the handover is not named. | `pt-product-ontology` |
| 75 | `pt.undecided.pipeline-regeneration-handover-not-agreed` | Product Ontology 7 and 19 place generation in the pipeline; the DevOps trigger row is not named. | `pt-product-ontology` |
| 76 | `pt.undecided.reusers-consultation-before-change` | Product Ontology 15 and 16 cover authorizing reuse and notifying adopters; consulting reusers before a change is not stated. | `pt-product-ontology` |
| 77 | `pt.undecided.shared-asset-status-not-defined` | Product Ontology 16 says faulty or withdrawn models stay findable with a warning; no registry status list is given. | `pt-product-ontology` |
| 78 | `pt.undecided.shared-model-versioning-convention` | Product Evolution 16 records a version at approval; the naming convention is not stated. | `pt-product-ontology` |
| 79 | `pt.undecided.stories-and-specifications-link` | Product Ontology 17 treats stories as evidence for an existing product; the row is not named. | `pt-product-ontology` |
| 80 | `pt.undecided.technical-choice-destination` | Product Ontology 3 keeps ADRs with Product engineering linked both ways; the destination of a set-apart choice is not stated. | `pt-product-ontology` |
| 81 | `pt.undecided.tool-confirmation-not-decided` | Product Ontology 1 and 9 require consensus for tool exposure; which actions need a person's confirmation is not stated (Conflict 15 covers charges only). | `pt-product-ontology` |
| 82 | `pt.undecided.support-patterns-to-catalog-handover-not-agreed` | Product Ontology 11 and 13 route findings to the pre-release report; the Customer support to Catalog stewardship row is not named. | `pt-customer-experience` |
| 83 | `pt.undecided.customers-told-of-corrected-content` | Product Ontology 13 covers wrong answers and 14 rewrites help content; telling customers who relied on help content is not stated. | `pt-customer-experience` |
| 84 | `pt.undecided.domain-model-reading-not-agreed` | Product Ontology 13 and Product Evolution 1 and 2 route remodeling as a scope change; the read across is not named. | `pt-product-evolution` |
| 85 | `pt.undecided.personal-data-in-rule-review-evidence` | Product Ontology 4 and Go-to-Market 19 limit personal data; rule review evidence is not named. | `pt-product-ontology` |
| 86 | `pt.undecided.rule-review-outcome-record-not-defined` | Product Ontology 12 says the team records that it reviewed without the method; where outcomes are recorded is not stated. | `pt-product-ontology` |
| 87 | `pt.undecided.support-measures-undefined` | Customer Experience 5 settles reporting complaints separately; the measures are not defined. | `pt-customer-experience` |
| 88 | `pt.undecided.account-review-handover-not-agreed` | Customer Experience 3 and 6 name the review and the contract register read; the rows are not named. | `pt-customer-experience` |
| 89 | `pt.undecided.integration-unbuildable-or-unaccepted` | Customer Experience 1 covers setup acceptance; an integration is not named. | `pt-product-development` |
| 90 | `pt.undecided.training-route-to-customers` | Customer Experience 1 and 10 place training; the row to Customers is not named. | `pt-customer-experience` |
| 91 | `pt.undecided.support-design-to-team-decision-handover-not-agreed` | Customer Experience 6 says the agreed design is an input to request handling; the row to Consensus decisions & escalation is not named. | `pt-customer-experience` |

### 1c. Answered by a decision that keeps the code

| Code | Decision | Citing contracts and tool designs |
| --- | --- | --- |
| `pt.undecided.catalog-entries-on-withdrawn-source` | second open register pt2-057 (Option A): the id stays `undecided` by decision; its row already points to the route of pt-006 | contracts: `evidence-handoff`, `rag-source-curation`; tool designs: `evidence-handoff`, `rag-source-curation` |
| `pt.undecided.team-side-without-members` | open register pt-111 states that `pt.undecided.team-side-without-members` stays (Product Evolution 11 gives who speaks for a team that lost its people, but the Board's Option B keeps the code) | contracts: `key-dependency-tracking`, `product-continuity-planning`, `product-handover`, `team-rebuild-cooperation`, `tmlu-negotiation`; tool designs: `product-continuity-planning`, `team-rebuild-cooperation`, `tmlu-negotiation` |

## List 2: Point 15, codes to retire now

Point 15 of `LEFT-OPEN.md` names three codes of this team: (d) `pt.not-ready.proposed-ontology-not-approved`, (e) `pt.undecided.ci-rejection-of-stale-documentation`, and, under "also still defined and cited, not retired", `pt.undecided.escalation-procedure-not-defined`. (a), (b), (c), (f) and (g) belong to the Management and Technical Teams; (a) is cited by one Product Team file and is listed in the appendix below.

### `pt.not-ready.proposed-ontology-not-approved`

- Why it was kept and what the notes say: `apply/pt-product-ontology.md` (pt2-009) and `apply/stage2-product-team.md` line 89: retire once the citing files stop citing it; Product Evolution 2 makes it obsolete (the outline reaches Strategic domain modeling). The register row names it `pt.undecided.…`; the code in `errors.md` is `pt.not-ready.…`.
- Replacement: no replacement named. Notes ask `pt-product-evolution` to stop citing it, with no exact wording.
- Citing files, with the owning agent of each:
  - `ontologies/product-team/knowledge-catalog/contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md`: `pt-product-evolution` (cross-domain contract; its first-named subdomain is New product & ontology proposals)
  - `ontologies/product-team/knowledge-catalog/contracts/proposed-ontology-drafting.md`: `pt-product-evolution`
  - `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml`: `pt-product-evolution`
  - History only (review notes, open-register files, competency questions: 6 files; not edited by the retirement): `mgmt/…/reviews/open-register-2/LEFT-OPEN.md`, `mgmt/…/reviews/open-register-2/apply/pt-product-ontology.md`, `mgmt/…/reviews/open-register-2/apply/stage2-product-team.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-business-support.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-technical.md`, `mgmt/…/reviews/open-register/apply/pt-product-ontology.md`

### `pt.undecided.ci-rejection-of-stale-documentation`

- Why it was kept and what the notes say: `apply/pt-management.md` line 56 and `apply/stage2-product-team.md` line 59 (pt2-008): retirable, settled by Product Ontology 8 and 10; `pt-product-ontology` did not agree. Confirmation 15 (B) now overrides the wait.
- Replacement: no replacement named (`pt-management`'s note: "keep the row, marked retired", no replacement).
- Citing files, with the owning agent of each:
  - `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md`: `tech-delivery-practices-tooling`
  - History only (review notes, open-register files, competency questions: 11 files; not edited by the retirement): `mgmt/…/reviews/open-register-2/LEFT-OPEN.md`, `mgmt/…/reviews/open-register-2/apply/pt-management.md`, `mgmt/…/reviews/open-register-2/apply/stage2-product-team.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-business-support.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-technical.md`, `mgmt/…/reviews/open-register-2/register-product-team.md`, `mgmt/…/reviews/open-register/apply/pt-management.md`, `mgmt/…/reviews/open-register/register-product-team.md`, `mgmt/…/reviews/survey-knock-on/README.md`, `mgmt/…/reviews/survey-knock-on/pt-product-ontology.md`, `product-team/domain-models/reviews/pre-release-ontology-check.md`

### `pt.undecided.escalation-procedure-not-defined`

- Why it was kept and what the notes say: `apply/pt-management.md` line 86 and `apply/stage2-product-team.md` line 68 (pt2-039): not applied because the knock-on names Strategy & Governance 6 only; Strategy & Governance 7 settles it (list 1a). Confirmation 6 (route to The Board through Governance).
- Replacement: no replacement named for the Product Team. For the Business Support equivalent the notes name `bss.not-ready.own-consensus-facilitation-not-tried` (`apply/bss-team-management.md` line 71); no note names a Product Team counterpart, so none is chosen here.
- Citing files, with the owning agent of each:
  - `ontologies/product-team/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md`: `pt-management` (cross-domain contract; its first-named subdomain is Consensus decisions & escalation)
  - `ontologies/product-team/knowledge-catalog/contracts/deadlock-escalation.md`: `pt-management`
  - `ontologies/product-team/tools/operations/deadlock-escalation.yaml`: `pt-management`
  - History only (review notes, open-register files, competency questions: 7 files; not edited by the retirement): `mgmt/…/reviews/open-register-2/LEFT-OPEN.md`, `mgmt/…/reviews/open-register-2/apply/pt-management.md`, `mgmt/…/reviews/open-register-2/apply/stage2-product-team.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-business-support.md`, `mgmt/…/reviews/open-register-2/confirm-apply/lists-technical.md`, `mgmt/…/reviews/open-register-2/round-1/pt-management.md`, `mgmt/…/reviews/open-register/apply/pt-management.md`

### Appendix: other teams' point 15 codes cited by Product Team files

Searched in `ontologies/product-team/` outside review notes (10 December 2026). Only these hits; none is a tool-design or contract error row.

| Code | Product Team file | How it is cited | Owning agent |
| --- | --- | --- | --- |
| `mgmt.undecided.emergency-closure` (a) | `knowledge-catalog/contracts/emergency-referral-and-response.md` lines 41 and 125 | prose naming the closure input and "Closed (open register 2, pt2-011)"; no error row now | `pt-product-development` |
| `mgmt.undecided.emergency-closure` (a) | `domain-models/competency-questions.md` line 1955 and `domain-models/decisions-steward-survey.md` (pt2-011 row) | history: question text and decision text | none (history) |
| `bss.undecided.consensus-facilitation-for-team-without-link` (not point 15; LEFT-OPEN 14(d)) | `knowledge-catalog/contracts/errors.md` row 428 context and `knowledge-catalog/contracts/facilitation-and-mediation-requests.md` line 81 | prose in an error row naming the Business Support code | `pt-management` |

Not cited by any Product Team file: `mgmt.undecided.management-tmlu-not-ratified`, `tech.undecided.standards-consultation-before-submission`, `tech.undecided.tmlu-negotiation-not-concluded`, `tech.declined.too-few-members-to-select`, `tech.undecided.ontology-preservation-measure-not-defined`, `bss.undecided.promised-service-levels-to-customer-support-not-agreed`, `bss.undecided.data-catalog-format`. The Product Team's own `pt.undecided.promised-service-levels-to-customer-support-not-agreed` is already marked retired (pt2-023).

## List 3: Point 23, events with no other side

Source: `python3 scripts/validate_tools.py`, run 10 December 2026 (691 tool designs, 537 warnings in all). For the Product Team's files it gives **42 event warnings** (41 "no tool design consumes it" and 1 "no tool design emits it") and 100 other warnings, all "label or description still TODO" in `tools/permissions.yaml` and `tools/access-capabilities.yaml` (not events; left to the TODO clean-up, point 17 of the housekeeping list). The id names the emitter's team and capability; the other side is taken from the `counterpart` subdomain the tool design itself records on the event, and its agent from that subdomain's domain. Where the counterpart is a Product Team subdomain the other side is in this team.

### `pt-customer-experience` (6)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `customer-need-synthesis` | `pt:event/customer-need-synthesis/need-stated` | no tool design consumes it (emits) | `pt:subdomain/product-roadmap-improvement` | Product Team (same team) | `pt-product-evolution` |
| `customer-onboarding` | `pt:event/customer-onboarding/setup-request` | no tool design consumes it (emits) | `pt:subdomain/devops` | Product Team (same team) | `pt-product-development` |
| `customer-onboarding` | `pt:event/customer-onboarding/integration-request` | no tool design consumes it (emits) | `pt:subdomain/product-engineering` | Product Team (same team) | `pt-product-development` |
| `feedback-collection-and-consolidation` | `pt:event/feedback-collection-and-consolidation/feedback-consolidated` | no tool design consumes it (emits) | `pt:subdomain/product-roadmap-improvement` | Product Team (same team) | `pt-product-evolution` |
| `incident-intake-and-reporting` | `pt:event/incident-intake-and-reporting/reported-incident` | no tool design consumes it (emits) | `pt:subdomain/sre` | Product Team (same team) | `pt-product-development` |
| `service-credit-and-refund-decisions` | `pt:event/service-credit-and-refund-decisions/decided-credit-or-refund` | no tool design consumes it (emits) | `mgmt:subdomain/revenue-collection-billing-operations` | Management Team | `mgmt-finance-investor-relations` |

### `pt-finance` (9)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `bonus-structure-design` | `pt:event/bonus-structure-design/bonus-allocations-agreed` | no tool design consumes it (emits) | `mgmt:subdomain/payroll-benefits` | Management Team | `mgmt-human-resources` |
| `bonus-structure-design` | `pt:event/bonus-structure-design/bonus-structure-agreed` | no tool design consumes it (emits) | `pt:subdomain/responsibilities-tmlus` | Product Team (same team) | `pt-management` |
| `budget-tracking-and-variance` | `pt:event/budget-tracking-and-variance/extra-funding-requested` | no tool design consumes it (emits) | `mgmt:subdomain/product-portfolio-management` | Management Team | `mgmt-strategy-governance` |
| `marketing-fund-allocation` | `pt:event/marketing-fund-allocation/marketing-fund-committed` | no tool design consumes it (emits) | `pt:subdomain/marketing` | Product Team (same team) | `pt-go-to-market` |
| `operating-budget-planning` | `pt:event/operating-budget-planning/draft-budget-for-advice` | no tool design consumes it (emits) | `bss:subdomain/pricing-budgeting-expense-advisory` | Business Support Team | `bss-financial-advisory` |
| `operating-budget-planning` | `pt:event/operating-budget-planning/budget-advice-received` | no tool design emits it (consumes) | `bss:subdomain/pricing-budgeting-expense-advisory` | Business Support Team | `bss-financial-advisory` |
| `operating-budget-planning` | `pt:event/operating-budget-planning/extra-funding-requested` | no tool design consumes it (emits) | `mgmt:subdomain/product-portfolio-management` | Management Team | `mgmt-strategy-governance` |
| `purchase-submission-for-payment` | `pt:event/purchase-submission-for-payment/purchase-for-payment` | no tool design consumes it (emits) | `mgmt:subdomain/payables` | Management Team | `mgmt-finance-investor-relations` |
| `r-d-fund-allocation` | `pt:event/r-d-fund-allocation/r-d-fund-committed` | no tool design consumes it (emits) | `pt:subdomain/product-roadmap-improvement` | Product Team (same team) | `pt-product-evolution` |

### `pt-go-to-market` (6)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `customer-contract-register` | `pt:event/customer-contract-register/promised-service-levels` | no tool design consumes it (emits) | `pt:subdomain/sre` | Product Team (same team) | `pt-product-development` |
| `new-account-handover` | `pt:event/new-account-handover/new-account-handed-over` | no tool design consumes it (emits) | `pt:subdomain/customer-success-accounts` | Product Team (same team) | `pt-customer-experience` |
| `opportunity-management` | `pt:event/opportunity-management/contract-request-and-deal-facts` | no tool design consumes it (emits) | `bss:subdomain/contract-support` | Business Support Team | `bss-legal` |
| `revenue-expectation-forecasting` | `pt:event/revenue-expectation-forecasting/revenue-expectations-approved` | no tool design consumes it (emits) | `pt:subdomain/team-budget-pl` | Product Team (same team) | `pt-finance` |
| `subscription-order-handling` | `pt:event/subscription-order-handling/billing-data` | no tool design consumes it (emits) | `mgmt:subdomain/revenue-collection-billing-operations` | Management Team | `mgmt-finance-investor-relations` |
| `usage-analysis` | `pt:event/usage-analysis/usage-insights-reported` | no tool design consumes it (emits) | `pt:subdomain/product-roadmap-improvement` | Product Team (same team) | `pt-product-evolution` |

### `pt-management` (6)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `deadlock-escalation` | `pt:event/deadlock-escalation/issue-escalated` | no tool design consumes it (emits) | `mgmt:subdomain/governance` | Management Team | `mgmt-strategy-governance` |
| `emergency-referral-and-response` | `pt:event/emergency-referral-and-response/emergency-referred` | no tool design consumes it (emits) | `mgmt:subdomain/enterprise-risk` | Management Team | `mgmt-risk-compliance` |
| `mandatory-change-planning` | `pt:event/mandatory-change-planning/progress-reported` | no tool design consumes it (emits) | `mgmt:subdomain/shared-services-management` | Management Team | `mgmt-shared-operations` |
| `member-departure-handling` | `pt:event/member-departure-handling/team-members-resignation` | no tool design consumes it (emits) | `mgmt:subdomain/employment-separation` | Management Team | `mgmt-human-resources` |
| `member-selection-and-hiring` | `pt:event/member-selection-and-hiring/selected-hire-handed-over` | no tool design consumes it (emits) | `mgmt:subdomain/talent-acquisition` | Management Team | `mgmt-human-resources` |
| `work-planning` | `pt:event/work-planning/planned-work` | no tool design consumes it (emits) | `pt:subdomain/product-engineering` | Product Team (same team) | `pt-product-development` |

### `pt-product-development` (4)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `customer-data-loss-handling` | `pt:event/customer-data-loss-handling/report-of-actions-taken` | no tool design consumes it (emits) | `mgmt:subdomain/enterprise-risk` | Management Team | `mgmt-risk-compliance` |
| `incident-response` | `pt:event/incident-response/suspected-security-incident-reported` | no tool design consumes it (emits) | `bss:subdomain/security-operations-incident-response` | Business Support Team | `bss-data-management-security` |
| `production-ai-agent-oversight` | `pt:event/production-ai-agent-oversight/ai-agent-risk-reported` | no tool design consumes it (emits) | `mgmt:subdomain/enterprise-risk` | Management Team | `mgmt-risk-compliance` |
| `release-deployment` | `pt:event/release-deployment/delivery-risk-reported` | no tool design consumes it (emits) | `mgmt:subdomain/enterprise-risk` | Management Team | `mgmt-risk-compliance` |

### `pt-product-evolution` (6)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `innovation-sharing` | `pt:event/innovation-sharing/innovation-shared` | no tool design consumes it (emits) | `tech:subdomain/technology-research-experiments` | Technical Team | `tech-experimentation-innovation` |
| `new-venture-proposal` | `pt:event/new-venture-proposal/venture-proposal-submitted` | no tool design consumes it (emits) | `mgmt:subdomain/product-portfolio-management` | Management Team | `mgmt-strategy-governance` |
| `product-results-reporting` | `pt:event/product-results-reporting/product-results-reported` | no tool design consumes it (emits) | `mgmt:subdomain/product-portfolio-management` | Management Team | `mgmt-strategy-governance` |
| `proposed-ontology-drafting` | `pt:event/proposed-ontology-drafting/proposed-ontology-approved` | no tool design consumes it (emits) | `pt:subdomain/domain-modeling-context-mapping` | Product Team (same team) | `pt-product-ontology` |
| `roadmap-item-handoff` | `pt:event/roadmap-item-handoff/roadmap-items-handed-off` | no tool design consumes it (emits) | `pt:subdomain/project-management` | Product Team (same team) | `pt-management` |
| `scope-change-initiation` | `pt:event/scope-change-initiation/scope-change-handed-over` | no tool design consumes it (emits) | `pt:subdomain/domain-modeling-context-mapping` | Product Team (same team) | `pt-product-ontology` |

### `pt-product-ontology` (5)

| Tool design | Event id | Warning | Counterpart recorded in the design | Team whose agent is the other side | Agent that would be the other side |
| --- | --- | --- | --- | --- | --- |
| `approved-knowledge-publishing` | `pt:event/approved-knowledge-publishing/published-language-for-grounded-answers` | no tool design consumes it (emits) | `pt:subdomain/customer-support` | Product Team (same team) | `pt-customer-experience` |
| `approved-knowledge-publishing` | `pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning` | no tool design consumes it (emits) | `pt:subdomain/marketing` | Product Team (same team) | `pt-go-to-market` |
| `approved-knowledge-publishing` | `pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge` | no tool design consumes it (emits) | `pt:subdomain/customer-onboarding-education` | Product Team (same team) | `pt-customer-experience` |
| `contract-definition` | `pt:event/contract-definition/contract-approved` | no tool design consumes it (emits) | `pt:subdomain/product-engineering` | Product Team (same team) | `pt-product-development` |
| `mcp-catalog-generation` | `pt:event/mcp-catalog-generation/mcp-tool-catalog-generated` | no tool design consumes it (emits) | `pt:subdomain/product-engineering` | Product Team (same team) | `pt-product-development` |

### Other teams' files that warn about a `pt:` event

The id names the Product Team as the emitting side, and no Product Team tool design emits the event. These four warnings sit in Business Support tool designs; the agent in the last column is the Product Team domain of the `counterpart` the Business Support design records.

| Business Support tool design | Event id | Warning | Counterpart | Product Team agent that would emit it |
| --- | --- | --- | --- | --- |
| `business-support/budget-planning-advice` | `pt:event/operating-budget-planning/budget-advice-request` | no tool design emits it (consumes) | `pt:subdomain/team-budget-pl` | `pt-finance` |
| `business-support/hiring-and-interviewing-training` | `pt:event/hiring-and-interviewing-training/training-request` | no tool design emits it (consumes) | `pt:subdomain/membership-hiring` | `pt-management` |
| `business-support/non-hire-record-disposal` | `pt:event/non-hire-record-disposal/end-of-hiring` | no tool design emits it (consumes) | `pt:subdomain/membership-hiring` | `pt-management` |
| `business-support/preliminary-candidate-screening` | `pt:event/preliminary-candidate-screening/screening-request` | no tool design emits it (consumes) | `pt:subdomain/membership-hiring` | `pt-management` |

One pair is a likely id mismatch rather than a missing side: the Product Team design `operating-budget-planning` emits `pt:event/operating-budget-planning/draft-budget-for-advice` and consumes `.../budget-advice-received`, while Business Support's `budget-planning-advice` consumes `.../budget-advice-request` and emits `bss:event/budget-planning-advice/budget-advice`. Whether they are the same facts under different ids is for `pt-finance` and `bss-financial-advisory`; nothing is decided here.

## Counts

| List | Count |
| --- | --- |
| 1a settled codes | 47 |
| 1b doubtful codes | 91 |
| 1c answered by a decision that keeps the code | 2 |
| 2 codes to retire (point 15, this team) | 3 (plus 1 appendix row of another team's code cited in prose) |
| 3 event warnings in Product Team tool designs | 42 (pt-customer-experience 6, pt-finance 9, pt-go-to-market 6, pt-management 6, pt-product-development 4, pt-product-evolution 6, pt-product-ontology 5) |
| 3 event warnings in other teams' files naming a `pt:` event | 4 |
