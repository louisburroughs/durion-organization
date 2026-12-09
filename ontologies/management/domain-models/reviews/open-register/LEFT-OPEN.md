---
id: mgmt:domain-model/review/open-register/left-open
status: draft
owner: Management Team (knowledge steward)
---

# Open register apply: what it newly leaves open

9 December 2026. This lists what the apply of the open register ([`FINAL-SET.md`](FINAL-SET.md), notes in [`apply/`](apply/)) left open, was not able to carry through, or did by interpretation. **Nothing here is answered**; each line is a question or a thing to confirm, with the source file. The 84 P, R and E items of the final set are already listed, unanswered, as open question 13 of the Management domain map and are not repeated here. Ids in backticks are register items (`mgmt-…`, `bss-…`, `pt-…`, `tech-…`) or graph and tool ids. "Apply notes" means files in `apply/`.

## To confirm

Answered by The Board on 9 December 2026, see [`CONFIRMATIONS.md`](CONFIRMATIONS.md); points 3 and 12 have follow-up work.

Changes to Technical Team proposals (the checkers and the generator):

- `validate_tools.py` lets an operation name one of its capability's secondary modes (`mode:` on the operation), so the operation is checked against that mode and not the primary one (`mgmt-082`). Source: `apply/mgmt-shared-operations.md`, `apply/mgmt-strategy-governance.md`, `apply/bss-coaching-advice.md`, `apply/stage2-business-support.md`.
- `validate_tools.py` accepts an approver stated in words with no role id (`pt-039`; `approve-commitment-match` has `approver: "the member concerned"`). Source: `apply/pt-management.md`, `apply/stage2-product-team.md`.
- `generate_tools.py` gives an access capability whose capability has no accountable role the operations' calling roles (basis `callers`). Source: main session.
- The tool template and the per-mode approval rule remain a Technical Team proposal; whether an AI-assisted capability keeps its approval blocks (`mgmt-064`) and whether an AI-autonomous capability may show an approval before effect (`bss-078`, `pt-070`) rest on the same rule. Source: `apply/mgmt-team-management.md`, `apply/bss-data-management-security.md`.

Secondary modes added or named by the main session, following the pattern of `mgmt-082` (all proposals):

- `ai-led-human-approved` added as a secondary mode of `mgmt:capability/financial-fraud-controls` (operation `issue-held-transaction-release`), `mgmt:capability/sales-tax-oversight` (`record-sales-tax-difference-decision`, approver stated in words) and `pt:capability/usage-analysis` (`approve-insight-for-decision`; `pt-070`, which the Product Team steward had left as a proposal for the steward).
- `record-official-mail-item` names the `deterministic` secondary mode (`mgmt-083`); `issue-walk-invitation` the `ai-autonomous` secondary mode (`bss-047`, kept primary `ai-assisted`); `approve-irreversible-or-outward-effect` the `ai-led-human-approved` one (`mgmt-082`).
- Tech operation `query-tooling-check-result` was renamed `read-tooling-check-result` (a query verb must be check, list or read). The permission id and any text citing the old name follow it. Source: `apply/stage2-technical.md`.

Interpretations made in stage 2:

- Management steward removed the typed edge `employment-agreements precedes employment-eligibility-verification` because it contradicts the new stage order of `mgmt-094` (the row does not say to remove it). Source: `apply/stage2-management.md`.
- Product Team steward re-pointed `tmlu-negotiation precedes` to `bss:capability/disagreement-mediation` after the folded capability was removed (`bss-085`). Source: `apply/stage2-business-support.md`, `apply/stage2-product-team.md`.
- Cartographer drew `mgmt-074` (confirmation of receipt to Payables) as four rows and four edges, one per named subdomain, though the decision says "one row". Source: `apply/stage2-context-maps.md`.
- Cartographer drew `pt-094` (Customer onboarding & education with the customer's people) as two-way, from the word "contact". Source: `apply/stage2-context-maps.md`.
- `mgmt-065`: the branch of the journey is held as `props.branch` on an edge (the graph has no branch type) and in the stage gaps of stages 4 to 6. Source: `apply/mgmt-risk-compliance.md`, `apply/stage2-management.md`.
- `mgmt-099` was applied as: a code is retired only when no contract, tool design or table row cites it; a mention in prose does not count. Source: `apply/stage2-management.md`.
- Journey stages inserted or renamed without roles because the rows give none: `mgmt-032` (hold check after stage 4; Technical certification stage), `tech-071` (two stages before the fitting stage), `tech-072 (b)`. Source: `apply/stage2-management.md`, `apply/stage2-technical.md`.
- Stage names, roles or edge types that are the owning agent's reading, not named by the decision: `pt-079` (reversed edge `customer-onboarding precedes subscription-order-handling`), `pt-077` (`precedes`), `pt-111` (`triggers`), `bss-103` (purchase at stage 2), `bss-102` (order only, no stage added), `bss-049` (stage readings), `bss-035` (the step to which the secondary mode applies). Source: the agents' apply notes.

New candidate capabilities proposed in the apply (all `status: candidate`, all in the graphs; mode, owner and realization are Proposals, none agreed; checked against the graphs and the tool designs):

- `pt:capability/customer-breach-notice-delivery`: `ai-led-human-approved`, owner `pt:role/customer-success-partner`, realization `not_decided` (`pt-056`).
- `pt:capability/support-launch-readiness-confirmation`: `ai-led-human-approved` with `deterministic`, owner `pt:role/support-specialist`, `not_decided` (`pt-109`; mode and provider are the agent's proposal).
- `pt:capability/sales-readiness-confirmation`: `ai-assisted`, owner `pt:role/account-executive`, `not_decided` (`pt-109`).
- `pt:capability/plan-service-level-confirmation`: `ai-led-human-approved` with `deterministic`, owner `pt:role/site-reliability-engineer`, `not_decided` (`pt-052`).
- `pt:capability/imposed-change-assessment`: `ai-assisted`, owner `pt:role/product-engineer`, `not_decided` (`pt-053`; the entry, specification, contract and tool design were written by the Product Development side, the owner and stage-2 use by Product Evolution).
- `mgmt:capability/controller-fraud-outside-investigation`: `human-only`, third-party, owner `mgmt:role/compliance-officer`, realization `manual` (`mgmt-065`).
- `mgmt:capability/financing-counsel-instruction`: `ai-assisted`, owner `mgmt:role/treasurer` (shown for the `owned_by` edge only; which role instructs is `mgmt-111`), realization `buy` (`mgmt-056`).
- `mgmt:capability/risk-appetite-setting`: `ai-assisted`, owner `mgmt:role/governance-rules-steward`, realization `buy` (`mgmt-066`).
- `mgmt:capability/above-limit-price-decision`: `ai-led-human-approved`, owner `mgmt:role/chief-executive-officer`, realization `buy` (`pt-022`).
- `mgmt:capability/corporate-bonus-rule-setting`: `ai-assisted`, owner `mgmt:role/governance-rules-steward`, realization `buy` (`pt-050`).
- `mgmt:capability/member-tmlu-record-keeping`: `deterministic` with `ai-led-human-approved`, owner `mgmt:role/management-responsibilities-steward`, realization `build` (`bss-035`).
- `bss:capability/delegated-contract-signing`: `human-only`, owner `bss:role/delegated-contract-signatory` (candidate role; the signer is parked as `bss-014`), realization `buy` (`bss-013`).
- `tech:capability/ambiguity-criteria-writing`: `ai-led-human-approved`, owner `tech:role/ontology-methodologist`, realization `build`, not reviewed by Component sourcing (`tech-040`).
- `mgmt:capability/calculated-allocation-confirmation` was completed (mode, secondary, provider as `mgmt-077` and `bss-027` agree) but has no accountable role (see Housekeeping).

## Not applied: no exact change named

One row each: item, what, why, file.

Management steward (`apply/stage2-management.md`):

- `mgmt-065`: add `relates_to` from `mgmt:domain/risk-compliance` to the new capability. The row says only if the convention requires it; capabilities are `part_of` their subdomain.
- `mgmt-077`, `bss-027`: `owned_by` financial-controller and `requires` team-and-consolidated-bookkeeping for `calculated-allocation-confirmation`. No decision names the owner (`bss-028` is a role question) or the edge.
- `mgmt-077`: reword stage 3 gap of `profit-participation-determination`. The row calls the wording a proposal.
- `bss-101`: `yearly-pay-rate-adjustment` stage 2 uses `bss:capability/budget-planning-advice`. The decision names the subdomain, not the capability.
- `mgmt-066`: optional `relates_to` enterprise-risk. Only "if the steward places it".
- `pt-022`: `pt:capability/price-setting precedes above-limit-price-decision`. The row says it is not in the final answer.
- `mgmt-026`: deviation for the founder role in `mgmt-member-hiring`. None of the six deviation kinds fits; the steward chooses (`omit-capability` is proposed).
- `mgmt-028`: set the trigger's hand-over text of `mgmt-code-of-conduct-in-team`. The row names no wording.
- `mgmt-032`: termination stage 6 of the leaver journey. The row names only voluntary separation.
- `bss-035`: retire `management-tmlu-record-keeping-not-modelled`. Its contract and tool design still use it and no row names the replacement edit.
- `mgmt-069`: note in hiring text. That text is in Decisions-from-review rows.
- `mgmt-035`: domain-coupling table and diagram. Cartographer work; not run.
- `mgmt-036`: the 36 codes that stay defined because something cites them. No full list in the notes; the rest is not applied.
- `mgmt-046`: older review notes citing old stage numbers or retired codes. No exact change; the notes are historical.
- `mgmt-054`: "not yet carried through" text. Only in a Decisions row and in `decisions-steward-survey.md`, which are not changed.

Business Support steward (`apply/stage2-business-support.md`):

- `bss-046`: reorder stages 3 and 4 of `bss:journey/new-member-onboarding`. Stage 3 already precedes stage 4; carrying the decision needs a new stage "Identification of the member's needs", which no decision names.
- `bss-087`: operations that Coaching & Advice's decisions need. No row names an exact operation.
- `bss-113`: correct the last Decisions row ("not yet carried through"). A Decisions row; not changed.
- `tech-076`: park the event-forwarding remainder in the Business Support context map's open questions. Cartographer's file.
- `bss-094`: retest the 18 competency questions that cite Team Management 7 or 14 by stage number. The notes give no list of which numbers changed.
- three `errors.md` rows still naming the deleted `tmlu-commitment-mediation` contract in "Raised by" (`bss.undecided.earlier-steps-before-tmlu-commitment-coaching`, `…tmlu-commitment-coaching-outcome-told`, `…unfulfilled-commitment-hand-over-content`). No row retires them.
- `bss-072`: retire the two Product Team codes (`pt.undecided.tmlu-acceptance-procedure`, `pt.undecided.resolution-before-removal`). The Business Support side stopped citing them; retirement is the Product Team steward's (see `pt-125`).

Technical steward (`apply/stage2-technical.md`):

- `tech-040`: new capability `requires` `domain-modeling-and-context-mapping-method`. Marked "drop if the steward prefers"; the contract does not carry it.
- `tech-040`: widen `tech.not-ready.ambiguity-criteria-not-written` to "reading criteria not yet approved". The contract raises `ambiguity-criteria-not-approved` for that case.
- `tech-034`: replace role `innovation-disseminator` with `observability-tooling-engineer` at stage 3 of `delivery-tooling-fault-response`. A role question; the owner's agreement is not recorded.
- `mgmt-053`: `tech:capability/shared-vendor-selection precedes mgmt:capability/vendor-sourcing-and-selection`. No decision in the final set; "draw it or drop it", needing `tech-architecture-standards`.
- `tech-081`, `mgmt-076`: Document node for the service-agreements contract. The contract is not written.
- `tech-028`: list and retire the 39 settled Technical rows. The notes give no codes, replacements or deciding records.
- `tech-027`: retire `ontology-check-failure-effect-not-defined` and `guideline-route-to-standards-not-agreed`. No replacement code named; `pipeline-automation.md` still cites the second.
- `tech-053`: retire `ontology-preservation-measure-not-defined`. Four contracts and tool designs still use it.
- `tech-061`: retire `member-joining-experiment-agreement-not-defined`. A cross-domain contract still uses it.
- `tech-024`: retire `interest-identified-not-declared`. The contract `conduct-and-conflict-of-interest-application` names it; the decision fixes no replacement.
- `tech-037`: reword a Decisions row. Not changed.
- `tech-059` to `tech-064` and others: close open questions in the Technical domain map. The map holds no such text (they are in Decisions rows).
- `tech-070`: note realization as build. The notes say it is a proposal.
- `tech-056`: Business Support side of the new contract. Business Support's file.
- `tech-061`: `budget-tracking` confirm no further approval. A confirmation, no exact change.
- `bss-118`: `tmlu-review` and `tmlu-negotiation` take the consensus-and-mediation rule. The final set does not say the Technical Team takes it.
- `tech-066`: a slot's open question. The Management catalog's.
- `tech-031`: new operations in tool designs (stop-pending-intake on a withdrawal, withdraw operation for reference architecture and observability patterns, `issue-fault-warning` on `ontology-check-integration` and `mandatory-change-tooling`, Knowledge Engineering 3 and 6). No exact operation stated.

Product Team steward (`apply/stage2-product-team.md`):

- `pt-056`: edge `bss:capability/breach-notification precedes` the new capability; `relates_to` its domain. The answer does not state either, and no pattern for the second exists.
- `pt-109`: `support-service-design precedes` the new capability; remove Account executive `relates_to` product-launch-coordination. Implied, not named.
- `pt-032`, `pt-028`: remove `relates_to` consensus-decisions-escalation and reword `financial-risk-reporting`. Neither is named by the decision.
- `pt-034`: `team-vendor-exit` stage 5 still `uses` `mgmt:capability/supplier-risk-and-exit-planning`. No row names its removal.
- `pt-007`: the Technical note's edges (`precedes` method, `parallel_with` error correction). The decision does not name them.
- `pt-016`: remove the older `parallel_with` between `contract-signature-routing` and `bss:capability/signature-routing`. Needs the owner's confirmation that it is superseded.
- `pt-125`: retire `tmlu-acceptance-procedure` and `resolution-before-removal`; `ci-rejection-of-stale-documentation` is still cited by a Technical entry. Business Support contracts and a tool design still cite them.
- `pt-078`: retire `proposed-ontology-not-approved`. Still used by `proposed-ontology-drafting` and a cross-domain contract.
- `pt-129`: last Decisions rows. Left to the main session.
- `mgmt-099`: `emergency-referral-and-response` stops using `mgmt.undecided.emergency-closure`. No replacement wording named for the Product Team side.
- `pt-111`: `team-vendor-exit-planning` and `reliability-monitoring` contract rows. No edge type named.
- `pt-004`, `pt-128`, `pt-130`: rewrite older review notes; retest competency questions. Question-by-question work; flags for retest added only.
- `pt-102`, `pt-088`, `pt-089`, `pt-101`, `pt-070`: operations and permissions. Left to the generator.

Cartographer (`apply/stage2-context-maps.md`):

- `bss-059`: Corporate records keeping and Human Resources as hold-notice holders. Governance and HR confirmation not recorded.
- `bss-064`: compliant alternatives row in the Product Team and Management maps. The decision says to name the receiving subdomain in the message, not the row; question for the owners.
- `bss-003`: reword the joiner/leaver signal row. Not in the final set.
- `bss-035`: Records management to Responsibilities & TMLUs. No decision names it as a row.
- `mgmt-065`: Compliance to Employment & separation named hand-over. No row named by the decision.
- `pt-029`: DevOps to Project management. The decision says "through the existing row"; no such Product Team row was found, and the notes differ.
- `pt-085`: Purchasing to Component sourcing adoption (`pt-finance` row 4). The final set names only the wording change and parks the remainder.

## Open points from the domain agents

Items that several agents raise are merged and name all of them.

### Management Team

`mgmt-finance-investor-relations`
- `mgmt-077`: what the confirmation tests against the books, who confirms as a role, whether a decline carries a reason, and whether the decline needs its own event id. No source.
- `mgmt-040`: `issue-payment-run-release` names `financial-controller` as candidate caller only because no release role id exists (`mgmt-114`, parked).
- `mgmt-056`: which role instructs financing counsel (`mgmt-111`); where the engagement record is kept belongs to whichever subdomain is named for the matter.
- `mgmt-023`: `mgmt.undecided.offering-counsel-engagement` still has its row in `errors.md` (listed as retired by the steward; confirm).

`mgmt-human-resources`
- `mgmt-032`: the Human Resources journeys that hand to the leaver journey (owned by Shared Operations) name no hold-check stage.
- `mgmt-094`: stage names are proposals; old review notes, competency questions and typed-edge notes use the old order.
- `mgmt-095`: legal effect on an offer already accepted (US state or Canadian province) is evidence, not decided.
- `bss-059`, `bss-061`: which Human Resources holders receive a hold notice (Employment & separation, Payroll & benefits) is not decided; joined by `mgmt-strategy-governance`, `bss-data-management-security` (and the exact subdomain names for the cartographer).
- `mgmt-044`: only test-before-effect was missing; the yearly adjustment's operations are outside this capability.
- `mgmt-084`: `access-capabilities.yaml` descriptions may need the `described: true` mark.

`mgmt-risk-compliance`
- `mgmt-065`: what qualifies an outside investigator, who else reads the findings, whether the route covers others in Accounting & financial reporting, reporting to an authority, preserving records, joining HR's investigation (entry questions 1 to 5); no sourcing proposal.
- `mgmt-066`: the form in which the appetite is stated and the row by which it reaches Enterprise risk.
- `mgmt-087`: which role in Enterprise risk declares and closes (role); what a binding decision may cover beyond its duration; where the later review sits. Also no operation tells the board of a shared emergency decision (`mgmt-strategy-governance`).
- `mgmt-089`: `obligations-register-publication` has no operation for the legally required condition cited by Talent acquisition.
- `mgmt-041`: delegated limits and the line for a material matter (`mgmt-102`, P).
- `mgmt-099`: `mgmt.undecided.emergency-closure` stays defined; Product Team and Technical files still use it (see above).
- `pt-023`: what may be disclosed to a blocked party (E; also `pt-go-to-market`).
- `pt-038`: realization is a proposal; key-person flag review by Data Management & Security (also `pt-management`).

`mgmt-shared-operations`
- `mgmt-081`: no role id for the approver of payroll, finance or billing access changes; what the standard bundle holds.
- `mgmt-043`: only operations the decisions name were added; others a contract requires are not named.
- `mgmt-053`: draw or drop the vendor-selection edge; needs `tech-architecture-standards`.
- `mgmt-098`: the three approvals stay proposals until Management's consensus.
- `mgmt-068`: whether an exception has conditions, an end date and a review at lapse.
- `mgmt-060`, `mgmt-082`: index of the new cross-domain contract.

`mgmt-strategy-governance`
- `mgmt-066`: no journey stage named for risk-appetite setting (candidates: stage 2 of `delegated-limit-setting`, stage 4 of `enterprise-risk-reporting-cycle`).
- `mgmt-066`, `pt-022`, `pt-050`: accountable role of each new capability is a role question.
- `pt-050`: who decides the corporate bonus rules and how often they are reviewed (default: Management Team consensus); content is `pt-051` (P).
- `pt-022`: team pricing limit value is `mgmt-101` (P); a recorded count of exceptions was not in the final answer.
- `bss-059`: Corporate records keeping as a holder only if Governance confirms; no confirmation recorded.
- `pt-099`: own-TMLU part (c) stays a Proposal.
- `mgmt-085`: whether the reserved-matters list is policy content (P); also `mgmt-team-management`, where which matters are "weighty enough" stays open.

`mgmt-team-management`
- `mgmt-026`, `mgmt-029`: deviation kind for the board stating the need, defining the vacancy and selecting; optional reword of stage 4 and stage 5 of `mgmt-own-deadlock`.
- `bss-035`: retention period, who reads a record, whether an AI agent may read one, how an original passes to Governance; depends on ratification of members' TMLUs (domain map open question 2).
- `mgmt-037`: names of the three new codes are the agent's derivation from the code scheme.
- `bss-065`: no context-map row for TMLU facilitation was drawn when the entry was written (later drawn by the cartographer; entries still say open).

### Business Support Team

`bss-coaching-advice`
- `bss-046`, `bss-087`: see Not applied.
- `bss-065`: four TMLU facilitation entries still list the missing context-map row among their open questions.
- `bss-047`: `issue-walk-invitation` mode (primary `ai-assisted`, secondary `ai-autonomous`) is a design choice for this agent (now named on the operation; confirm).
- `bss-071`: of 49 codes only two are settled by items carried; the others belong to their items' owners.

`bss-data-management-security`
- `bss-078`: approval before effect for approved kinds of change is stated in contract and specification, not shown as an operation, because of the AI-autonomous rule; needs a way to show it or a secondary mode as for `mgmt-082`.
- `bss-102`: order only; add a stage if The Board wants one.
- `bss-059`, `bss-061`: holders (see `mgmt-human-resources`); who holds the restricted research store is parked (also `pt-product-ontology`, `tech-talent-development`, `pt-010`).
- `mgmt-090`: whether a US federal or state rule requires separate keeping or a retention length for eligibility and background-check records (E; Canada not checked).
- `pt-014`: what de-identification legally requires (E, `bss-legal`).
- `bss-077`: blocked on the Management contract.

`bss-financial-advisory`
- `bss-027`: stage in `profit-participation-calculation` and the typed edge to `calculated-allocation-confirmation` are not stated.
- `bss-081`: approver of `issue-profit-participation` (`bss-028`, R); the consumed event id is the agent's proposal.
- `bss-095`: whether issued profit participation itself reaches Team budget & P&L; the Product Team's side is `pt-finance`'s.
- `bss-053`: needs `pt-finance`; envelope, not-yet-profitable funding and no fitting alternative stay open.
- `bss-101`: edge proposed, not certain.

`bss-legal`
- `bss-013`: role that signs (`bss-014`, parked); what follows if the person on the list does not sign; where the signature record is kept; no cross-domain contract for the signed result to Sales & customer contracts.
- `bss-119`: whether Contract support covers a sale's or spin-off's transaction contracts (possibly settled by `mgmt-057`, Governance's to say); the new code name is narrower than its use.
- `bss-111`, `bss-112`: which US state's securities rules apply (E); who signs financing documents (R).
- `bss-076`: settled in checking: the two competency questions citing `bss.not-ready.obligation-view-change-not-approved` are flagged for retest (Business Support `competency-questions.md`).
- `bss-122`: `errors.md` checked only by search for the financing-counsel code.

`bss-marketing-analytics-enablement`
- `bss-064`: context-map rows (see Not applied).
- `bss-106`: notice period length (P).
- `bss-108`: which US states and Canadian provinces allow identifiable customer data in analytics preparation (E).
- `bss-089`: who marks a method, template or training offer to retire, and the scheduled review point.

`bss-people-enablement`
- `bss-031`: what a training gap is, how often feedback is reviewed, how long kept; no cross-domain contract for feedback.
- `bss-032`: four provider-review error codes named by the contract but not yet in `errors.md` (confirm).
- `bss-031`, `bss-032`: realization `not_decided` for two new tool designs.
- `bss-103`: which stage of `external-programme-adoption` is the purchase (stage 2 proposed).
- `bss-104`: limits for outside buying and training (P).
- `bss-090`: whether `materials-release-under-revision` is raised on read of a release marked under revision.

`bss-procurement-advisory`
- `bss-052`, `bss-105`: values and the short fixed set of quote elements (P).
- `bss-022`: cross-domain contract for "Vendor management advice" waits for the row in both maps; the other vendor-management capabilities still say they have no row.
- `bss-091`: approval before a deadline warning could delay it; steward may prefer a deterministic part.
- `bss-021`: `bss-vendor-exit-02` flagged for retest, not retested.

`bss-service-management`
- `bss-099`: row says "stage split" but names no stage; `bss-100`: stage ids not named, graph rows are wording changes.
- `mgmt-076`: which Technical subdomain is the party.

`bss-team-management`
- `bss-049`: `bss:journey/service-performance-review` does not exist; which stage is meant (stage 4 of `team-process-improvement`; stage 3 of `kaizen-gemba-walk`) needs the steward.
- `bss-050`: Team Management 17 to 20 carried to owning domains; no exact change named.
- `bss-092`: which commitment facts beyond capacity and availability count; Data Management & Security's agreement on an AI agent reading commitment facts only.
- `bss-094`: retest of competency questions (see Housekeeping).

### Durion Product Team

`pt-customer-experience`
- `pt-056`: which law governs telling customers of a breach, who tells individuals under a business customer's contract, the channel and record of delivery.
- `pt-109`: what "ready" means in full (P); mode and provider of the support-readiness capability are proposals.
- `pt-108`: which accessibility standard binds in law (E; also `pt-product-development`).
- `pt-092`: agreement of `pt-go-to-market` not recorded; `promised-service-levels-to-customer-support-not-agreed` stays.
- `pt-126`: five competency questions need retest by their owners.

`pt-finance`
- `pt-123` (also `pt-management`): the revised draft budget goes to consensus, against the 5 December 2026 decision that changing the budget first does not open the vacancy; whether a later check may give "fits" (contract questions 9 to 11); `pt-finance` and the Management steward to confirm the reading.
- `pt-050`: whether `role-and-pay-frameworks` stays in stage 1.
- `pt-085`: no operation places an order under the shared contract through Procurement.
- `pt-089`: no event for `hand-over-agreed-budget` or the funding requests; no cross-domain contract.
- `pt-086`, `pt-087`, `pt-119`: renewal decision route, exit plan approver, profit definitions (R and P).

`pt-go-to-market`
- `pt-022`: no row carries the price request from Pricing & subscriptions to Governance.
- `pt-023`: the blocked-prospect message is marked open pending evidence (E).
- `pt-048`, `pt-049`: accountable role for the marketing-material check (R, parked; "Product marketer" is not an agreed name).
- `pt-109`: how Revenue collection & billing operations' acceptance is carried back; what else makes sales ready; which role confirms; how a launch that does not sell is recognised.
- `pt-052`: detail of the SRE confirmation (`pt-product-development`).
- `pt-057`, `pt-058`: role that supplies chargeback evidence (R); no row carries the request.
- `pt-071`: whether older notes and generated files show the new label "Billing service configuration".
- `pt-110`: competency questions citing the retired code to be flagged.

`pt-management`
- `pt-029`, `mgmt-103`: no typed edge from `production-ai-agent-oversight` or a DevOps capability to `team-risk-reporting`; what the periodic report holds (P).
- `pt-099`: legal side of members' interests without a source.
- `tech-066`: whether the Management Team's outcome on a matter other than a hiring decision binds the team; `escalation-outcome-for-other-matters` and `escalation-procedure-not-defined` stay open.
- `pt-101`: register names stale operation ids (`receive-departure-notice`, `end-cover-after-non-return`); the existing ones are `record-departure-notice` and `record-cover-ended-after-non-return`.
- `pt-016`, `pt-036`: roles that record the team's consensus, send the team risk report, hold the need's approval; role id for "a team member as such" (Management open question 7).

`pt-product-development`
- `pt-044`, `pt-047`, `pt-105`: accountable and approving roles of `go-live-readiness-check` and `vendor-data-recovery`; who besides the Site reliability engineer approves an agent's return to service.
- `pt-011`, `pt-013`, `pt-014`: retention periods, safeguards, what counts as masked (P); accessibility and participant-protection law; which states.
- `pt-052`: mode, provider and roles of the plan-service-level capability are proposals; how the confirmation reaches Pricing & subscriptions.
- `bss-039`: whether agent logs are covered by `backup-and-restore-operation`; evidence of disposal, method, periods, outside law.
- `pt-053`: the row carrying the assessment to Product roadmap & improvement; entry set for the new capability is still to be written by this agent per `pt-product-evolution` (the apply notes disagree on who wrote it).
- `bss-037`: whether `team-vendor-exit` stage 4 uses `vendor-data-recovery`.
- `pt-095`: four of five decisions not checked.

`pt-product-evolution`
- `pt-059`, `pt-060`: which role holds the confirmation (Continuity steward or Portfolio steward); whether receivers must agree.
- `pt-075`: new wording for the journey outcome is a Proposal.
- `pt-076`: graph has no field for "read as an offer".
- `pt-112`, `pt-120`, `pt-012`: on-call and access overlap length, measurable intended result, incubation and failure criteria, safeguard text for customer discovery research (P).
- `pt-078`: reword and graph change for Scope change modeling (`pt-product-ontology`).

`pt-product-ontology`
- `pt-006`: code `catalog-entries-on-withdrawn-source` keeps its `undecided` name.
- `pt-010`: whether the research repository is the restricted research store.
- `pt-081`: needs `bss-legal` before the edge is removed (already no such edge in Business Support's graph).
- `pt-102`, `pt-103`: consent and recruitment operations' personal-data flags not reviewed by Data Management & Security; form of consent and any incentive (P).

### Technical Team

`tech-ai-agent-engineering`
- `tech-038`: 72 unconsumed events listed only from a validator run.
- `tech-093`, `tech-088`, `tech-087`, `tech-086`, `tech-097`: content of ambiguity criteria and missed-ambiguity test, permission-mapping standard, sandbox data policy, use-beyond-origin number, who judges a licence (P and R).
- `tech-034`: stage 2 of `delivery-tooling-fault-response` needs `tech-delivery-practices-tooling`'s agreement.

`tech-architecture-standards`
- `tech-048`: operation `approve-design-system-release` reads wrongly; renaming needs regeneration.
- `tech-042`: drafting operation in `backup-and-recovery-requirements-proposal.yaml` marked, not removed.
- `tech-049`, `tech-095`, `tech-072 (a)`, `tech-094`: who decides revise or withdraw a pattern; role in stage 3 of `architecture-decision-recording` (R).
- `mgmt-055`: exit decision stays open (Management open question 4).
- `tech-036`: competency questions not retested.

`tech-delivery-practices-tooling`
- `tech-033`: whether contract-compatibility checking reaches teams only by the CI/CD row; scope of the approval rule not extended to two designs.
- `tech-075`, `tech-074`, `tech-076`: rows needing another agent's agreement are marked, none treated as agreed.
- `tech-078`: the "same row as for a late method" is not named.
- `tech-027`: three retired-candidate codes still cited outside the agent's files.

`tech-experimentation-innovation`
- `tech-046`: whether a different role approves a withdrawal (R).
- `tech-047`, `tech-085`: what restriction a "restricted store" carries; sandbox retention periods (P).
- `tech-053`: who runs the ontology check in a Technical Team trial; new code `ontology-check-missing` is proposed here, not in the decision.
- `tech-054`: which capability of Generalization & validation generalizes a pattern.
- `tech-073`: stage number depends on Management's insertion.
- `tech-079`, `pt-075`: report of experiment findings (stage 6 gap); whether the Technology researcher is named at stage 5 (R).
- `tech-081`, `mgmt-076`: which subdomain pair is the party for the "service catalog" row.
- `tech-030`: placeholders left with no code proposed (`cross-context-validation`, `cross-team-migration-method`, `practical-experimentation`, `sandbox-provisioning` (2 rows)); four tool designs not updated.

`tech-knowledge-engineering`
- `tech-043`: whether `product-ontology-guideline-drafting` stays related to Standards directly (`tech-architecture-standards`).
- `tech-055`: which Product Team capability records the decision (`pt-management`); practitioner recruitment and withdrawal.
- `tech-056`: the contract names no event ids; knowledge formats and the Data steward's scope.
- `tech-092`: measure of what a technology transfer must preserve (P).

`tech-talent-development`
- `tech-062`: law on sharing about a named graduate (E).
- `tech-089`, `tech-091`, `tech-082`, `tech-083`: lapse period of a finding, paid training limit, declined-placement waiting period, retention of decline records (P).
- `tech-020`: owner's agreement to rewording of three Team Management specifications.
- `tech-063`: no edge between `advancement-criteria-definition` and `advancement-and-transfer-reporting`; the report's second destination has no event, contract or row.
- `bss-038`: who may read member feedback and for how long; no role for a member giving feedback.
- `mgmt-062`: no schema field for a stage note.

`tech-team-management`
- `tech-019`: whether the Management placement contract carries the crossing.
- `tech-070`: realization of the team register is a proposal.
- `tech-029`: `errors.md` text is the steward's.
- `tech-082`, `tech-083`, `tech-098`: limit, retention, recording role (P and R).
- `tech-066`: no operation records a matter being sent to The Board.

## Housekeeping

- Four capabilities have no accountable role (parked role questions): `mgmt:capability/calculated-allocation-confirmation` (`bss-028`), `pt:capability/go-live-readiness-check` (`pt-044`), `pt:capability/marketing-material-compliance-check` (`pt-049`), `pt:capability/vendor-data-recovery` (`pt-047`).
- 178 permission descriptions in `permissions.yaml` and 100 access-capability labels are still `TODO` (generated drafts); descriptions are written by hand and marked `described: true`.
- 241 events no tool design consumes (`validate_tools.py` warning); the Technical Team's 72 are named in `tech-038`.
- Competency questions to retest (flagged "Retest" or not yet flagged): Management Finance & Investor Relations (14 questions citing superseded codes or stage numbers, `mgmt-045`); Business Support (10 flagged, 18 citing Team Management 7 or 14 by stage number not flagged, `bss-094`; `bss-vendor-exit-02`; the two citing `bss-076` codes are flagged); Product Team (five flagged, `pt-126`; lines 401, 556, 587, 618, 628, 765, 766 and 956 of `competency-questions.md`, `pt-128`, `pt-130`; questions citing `pt-110`'s retired code); Technical (two questions for `tech-023`, `tech-036`, `tech-028`; none retested); Management questions citing the retired codes were not flagged.
- Stale review notes and older text citing old stage numbers or retired codes, left as history: Management `mgmt-046`, `mgmt-094`; Product Team `pt-004`, `pt-130`; Technical `tech-036`; the four TMLU facilitation entries' open questions (`bss-065`).
- Generated files: the main session ran `generate_agents.py`, `generate_capability_maps.py`, `generate_catalog_index.py` and `generate_tools.py` after stage 2, and all seven checks pass (the deleted `tmlu-commitment-mediation` permissions are gone).
- `errors.md` rows still defined though their subject is decided or their contract is gone: `mgmt.undecided.emergency-closure` (Product Team file still uses it); the Product Team's `tmlu-acceptance-procedure`, `resolution-before-removal`, `proposed-ontology-not-approved`, `ci-rejection-of-stale-documentation`; Technical's `ontology-preservation-measure-not-defined`, `member-joining-experiment-agreement-not-defined`, `interest-identified-not-declared`, `ontology-check-failure-effect-not-defined`, `guideline-route-to-standards-not-agreed`; `bss.undecided.promised-service-levels-to-customer-support-not-agreed`.
- Decisions-from-review rows that still say "knock-on effects not yet carried through" (`bss-113`, `tech-037`, `pt-129`, `mgmt-054`); not changed because Decisions rows are not edited by the apply.
- No Component sourcing proposal for the new tool designs listed under To confirm (realization `not_decided`, `manual`, `buy` or `build` set by the writing agent).

## Counts

| Section | Rows |
| --- | --- |
| To confirm | 29 (7 checker and mode changes, 8 interpretations, 14 new or completed candidate capabilities) |
| Not applied: no exact change named | 60 |
| Open points from the domain agents | 149 (Management 35, Business Support 40, Product Team 39, Technical 35) |
| Housekeeping | 9 |
