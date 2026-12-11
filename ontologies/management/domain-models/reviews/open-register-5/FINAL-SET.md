---
id: mgmt:review/open-register-5-final-set
status: draft
owner: Management Team
---

# Fifth open register: final set (11 December 2026)

This file gathers what the fifth open register settled. It has four parts: the team items the agent teams settled by consent, The Board's answers, the decision on the two different boards, and the counts. Part 1 is copied from [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md) (section 2) and [`ROUND-3-OUTCOME.md`](ROUND-3-OUTCOME.md), shortened only; a cut is marked "[text cut]", and the full wording stays in the source named in each row. The questions for The Board are in [`CHOICES.md`](CHOICES.md).

**Confirmed by The Board:** The Board answered all 50 questions on 11 December 2026 ([`BOARD-ANSWERS.md`](BOARD-ANSWERS.md)).

## 1. Team items settled by consent

Rule used: an item is settled when every agent who answered can live with one wording or one option (`ROUND-2-OUTCOME.md`). Conflicts (X) sit under the team of the first agent named. The five items left open after round 2 (mgmt5-012, bss5-047, bss5-060, bss5-061, pt5-061) were settled in round 3 and are at the end of their team's table; the conflicts X3, X8 and X17 are the same questions as bss5-061, mgmt5-012 and bss5-047, and pt5-061, and are settled with them. X19 and X25 were re-kinded and went to The Board as P-16 and R-01.


### Management Team (34 items and 4 conflicts)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| mgmt5-001 | **(a), the widened existing row.** The row "Product portfolio management to Accounting & financial reporting" also carries "The venture envelope set at authorization (amount, time box, milestones)". Event `mgmt:event/new-venture-authorization/venture-envelope-set` (the id `mgmt-finance-investor-relations` names), consumed by `mgmt:capability/funding-envelope-accounting`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-002 | Capital planning (Treasurer) widens the portfolio envelope or returns the case with the room left, and records which; it never resizes a venture envelope itself. Either agent's wording; the one agreed is `mgmt-strategy-governance`'s with its added line: "A widening outside the board-approved budget, or above P-39's line, goes to the board first (P-39)." | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-003 | (b): keep `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope`; change only its "how to resolve" text as in the candidate wording. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-004 | (b): only Product Team ventures have a funding envelope; the other three teams work from their operating budgets. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-005 | **Option A.** The Management Team's own team purchase is recorded in `mgmt:capability/team-spending-decisions` and paid through `mgmt:capability/team-purchase-payment` (Payables), as every team's own purchase. `corporate-purchasing` does not record it. Above the P-31 limit it goes to `above-limit-purchase-decision` (P-05). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-006 | **Option A.** New operation `mgmt:operation/escalated-deadlock-resolution/send-stall-notice`; event `mgmt:event/escalated-deadlock-resolution/escalation-stalled` (candidate wording A). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-007 | Candidate wording as written: `mgmt:capability/break-glass-access-custody` holds the request through `request-emergency-access-use`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-008 | (a), as written: new event `mgmt:event/break-glass-access-custody/emergency-access-used`, emitted by `record-emergency-access-use`; the three emergency-access contract rows become two-way; no credentials, no reason. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-009 | Candidate wording as written, with `mgmt-human-resources`' addition: the leaver notice from Employment & separation carries only the person reference and the leaving date, never the reason. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-010 | (a), a confirmation comes back. `propose-hold-scope` takes in "which records to preserve" as a second input (candidate wording). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-015 | **One team-level row and a separate intake operation.** Draw one team-level row in the Management context map on the bss-064 pattern ("Any team (the subdomain that refers, named in the message) to Compliance: a reserved matter the team refers itself after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated)", into the Management Team). Add [text cut] | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-016 | Option B: `mgmt:operation/trade-compliance-programme/record-referred-trade-matter` (candidate wording B). The referred matter stays off `hand-over-counsel-question`'s input. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-017 | Candidate wording as written (both answers): engagement starts at stage 2 of `mgmt:journey/management-member-complaint-investigation`; new row "Employment & separation to Procurement" (R-02); findings go to the deciding role only. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-020 | Candidate wording for guarantee 9 of `corrective-outcome-decisions.md` as written. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-021 | **Option B.** On a hiring decision still without consensus after the board's direction (or the CEO's or CTO's direction), the matter stays with the Management Team: no vacancy is opened and no candidate is selected or handed over until the team agrees; the team may withdraw the need; no further step. `mgmt.undecided.no-consensus-after-direction` stays; "what the caller does next" becomes [text cut] | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-023 | (a) Approve the contract template unchanged. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-024 | **Option B.** Approve the error scheme with one change: add to `_templates/errors.md`: "The Meaning and What the caller does next columns, and any message a tool returns with a code, name the condition by kind of fact; they never hold personal data, a person's name or a record's value." (`bss-data-management-security`'s wording, which `tech-architecture-standards` prefers.) | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-025 | **Option B.** Approve the 11 node types and 11 edge types without the `props` conventions, and add to `ontologies/_schemas/README.md`: "No node or edge holds personal data in its label, description or `props`. A Concept names a kind of fact, never a fact about a person; an Actor is a role, never a person." | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-026 | Candidate wording as written: the tools go directly from the Technical Team to the Product Teams; widen the Technical context-map row; Shared services management keeps the declared change, the late-tooling notice and readiness tracking. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-027 | (a): use reaches Procurement on the existing row Payables to Procurement; `record-shared-vendor-listing` takes `from: mgmt:subdomain/payables` for use. Condition (`mgmt-shared-operations`, accepted by `bss-procurement-advisory`): use arrives on that row only if a payment record carries the vendor and the kind of service; if not, use is reported on the request row. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-028 | (a): `record-shared-vendor-listing` emits `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` (vendor and kind of service, no personal data) to the Product Teams, to Sourcing & purchasing advice on the row already drawn, and to Component sourcing on a new row. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-029 | **Option B.** Rename to `mgmt.declined.service-agreement-change-not-agreed`; `errors.md` keeps the old id as a retired row "replaced by `mgmt.declined.service-agreement-change-not-agreed` (mgmt5-029)"; change the four citing files. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-030 | (a): keep `mgmt.undecided.emergency-binding-decision-scope`, narrowed as it is. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-031 | (a) Rename: `mgmt:operation/employment-agreements/record-withdrawn-hire-closure`; "close" is not added to the verb list. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-032 | (a) Confirm the use: `agreement-realigned` uses the capability contract as its `cross_domain_contract`; no template extension. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-033 | (a) No cross-domain contract for the two rows to Enterprise risk. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-034 | (a) It repeats, at the interval of mgmt5-051; each request carries only the device id and the overdue flag. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-035 | Every receiving team has `<team>:operation/team-risk-reporting/record-risk-insight`, consuming `mgmt:event/risk-insight-sharing/risk-insight-issued`; add the `pt:` and `mgmt:` operations. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-036 | `mgmt-team-management`'s wording as written (role facts at role level in the existing "residual key-person dependency and continuity input" field). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-037 | (a) New code `mgmt.not-permitted.item-not-on-short-list` (candidate wording). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-038 | (a) Add `mgmt:operation/own-deadlock-handling/request-steps-already-taken` (candidate wording). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-039 | (a) The generator reuses the described bundle's id, adds the new permission and leaves `described: true`. Addition (`tech-ai-agent-engineering`): the run output lists each permission added to a bundle already marked `described: true`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-040 | `mgmt:capability/workplace-technology-planning` sends the corporate adoption, from `approve-system-requirements`. | ROUND-2-OUTCOME 2.1 | consent |
| X7 (pt5-039) | Side A: "is passed to Payables and booked as Period close decides (P-37 does not say where)". The closed product P&L and any participation already paid are not reopened. | ROUND-2-OUTCOME 2.1 | consent |
| X9 (pt5-044) | No split: all three answered B. A reading point only. | ROUND-2-OUTCOME 2.1 | consent |
| X13 (mgmt5-005) | Side A, with a wording change `mgmt-team-management` owns: in `capability-map.md`, the graph relation and `capabilities/team-spending-decisions.md`, replace "Procurement: buying, for the corporation, of what the team decides to purchase" with "Team purchase payment (Payables): payment of the team's own purchases made within its limits". | ROUND-2-OUTCOME 2.1 | consent |
| X23 (pt5-042, tech5-037, mgmt5-006) | Decision event `management-decision-returned`; the board's answer `board-answer-returned`; stall operation `send-stall-notice` with event `escalation-stalled`. See pt5-042. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt5-012 (X8) | Option A as `mgmt-risk-compliance` worded it: the Compliance to Accounting & financial reporting row carries the hold request with the Compliance officer's recorded judgement (R-01). "Where Accounting may be implicated, nothing about the hold travels on this row: not the hold request, not the judgement and not what to preserve. All of it goes to Records management & retention (C-06)." | ROUND-3-OUTCOME | consent (round 3) |

### Business Support Team (28 items and 10 conflicts)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| bss5-034 | **C.** Data protection impact checks (`bss:capability/data-protection-impact-checks`) holds stage 4. The coach hands over the pattern already stripped. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-035 | The Proposal as written (conditional input "A checked anonymised pattern" on `kaizen-and-gemba-walk-organization`; optional input on `propose-walk-plan`; shown as a theme from coaching practice). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-036 | **A.** The retention schedule covers the archive; the owning subdomains keep it; only the retention note of the archive operations changes. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-037 | Candidate wording as written: add `withdraw-retired-standard` and `read-archived-standard` to `reporting-standards-definition.yaml`, with the contract and specification rows. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-038 | Keep the steward's confirmation before effect on every withdraw operation. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-039 | Add `bss.not-ready.notice-period-not-ended` with the candidate wording. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-040 | `bss-data-management-security` prefers B; both options have both agents' consent. **Named: B.** Drop the contract row; keep precondition 3 worded as the journey's stage order (stage 2 search before stage 3 check). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-041 | The Product Team capability that hands the material over does the masking, inside the Product Team's environment, by the method of bss5-063; no Technical or Business Support capability masks. The hand-over states "personal data masked: yes", the method and its version, the date and the confirming role, with no personal data. Wording change (`pt-product-development`): that capability is `pt:capability/sandbox-environment-provisioning`, and the [text cut] | ROUND-2-OUTCOME 2.2 | consent |
| bss5-042 | `bss:capability/contract-obligation-advice`, operation `hand-over-contract-question`, widened as in `bss-legal`'s row. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-043 | `bss:capability/contract-drafting`, new operation `bss:operation/contract-drafting/report-deal-request-count` (Proposal), once per team per period, one fact: the count. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-044 | **B.** Replace "(*by extension of P-62, to confirm*)" in `signature-routing.md` guarantee 15.1, the capability file, open question 4 and policy point 5.1 with "(P-31: a purchase not on standard terms is outside the delegated limit)". | ROUND-2-OUTCOME 2.2 | consent |
| bss5-045 | **A, narrowed** (`bss-legal`): a termination or an assignment other than a sale's is routed as the contract it ends or transfers was routed (within the delegated limit if that contract was, otherwise the Management Team); a termination that adds a payment or a release of claims beyond the contract's own terms is a settlement and goes to the Management Team; a notice on the existing terms is not measured again; a payment the act commits is [text cut] | ROUND-2-OUTCOME 2.2 | consent |
| bss5-046 | Already settled: The Board accepted P-13 A and P-14 A (`open-register-4/FINAL-SET.md`); the "needs agreement" marks come off. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-048 | **B.** Add no guarantee to `delegated-contract-signing`. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-049 | Remove the `uses` edge to `mgmt:capability/team-spending-decisions` at stage 3 of `bss:journey/over-limit-purchase-advice`. Keep `above-limit-purchase-decision` as the decision, and keep `above-limit-contract-signature` beside it as the step that follows (`mgmt-strategy-governance`'s and `bss-procurement-advisory`'s wording). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-051 | Product economics & profit participation works out the figure; Accounting & financial reporting supplies the closed books' total costs and the costs allocated to products, on the existing row widened to "team and corporate books & actuals". | ROUND-2-OUTCOME 2.2 | consent |
| bss5-052 | Add the internal row Product economics & profit participation to Team budget & profit-share allocation ("Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12)"), a fourth `emits` entry of `bss:event/profit-participation-calculation/profit-participation-issued`, and the new contract; P-12 and P-08 both apply. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-053 | **A.** A legal hold pauses the 2-year deletion; `delete-expired-feedback` skips each held piece and declines with `bss.declined.records-under-legal-hold`. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-054 | Return: yes. The bss3-025 row also carries "the agreed terms and the signed partner contract" back to Membership & hiring, as one notice `bss:event/recruiting-partner-engagement-support/partner-contract-signed` carrying a terms summary and the contract record's reference, not the contract text (business documents, no personal data). The Product Team request events stay (`partner-search-requested`, `partner-engagement-help-requested`). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-055 | **A.** Add a two-way row from Recruiting partner sourcing to the Management Team's Membership & hiring (Team Management domain), content as the Product Team row after bss5-054; the request goes out from `mgmt:capability/team-hiring-within-procedures`. Conditions: the row carries advice only and Procurement's supplier risk result stays the one that counts (`mgmt-shared-operations`). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-056 | The row is drawn. Form: **A**, add Mentoring & skill growth to the existing Technical hold-notice row (Business Support context map, "one list of holders per team"). Conditions (`tech-talent-development`): the entry is marked as personal data where the notice names a member, and the Technical row names `record-feedback-legal-hold` as the consumer. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-057 | **Option A:** no separate route; four points where it differs (candidate wording A, `bss-coaching-advice`). | ROUND-2-OUTCOME 2.2 | consent |
| bss5-058 | **Option A**, read this way: security risk is assessed through Security policy & risk (guarantee 7 stands); P-32's heading "security and vendor dependencies" lists it as a summary line that points to that record, with no vulnerability or assessment detail; it is not a rated P-22 team-risk entry. "Security" has one meaning across teams' reports. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-059 | Yes: the rule of bss4-060 applies to the Technical Team as written. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-062 | Edge 1: add `bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget` (props.role "destination of the Management Team's own share"). Edge 2: add `team-risk-reporting` `relates_to` `mgmt:capability/risk-insight-sharing`. | ROUND-2-OUTCOME 2.2 | consent |
| X1 (mgmt5-024, mgmt5-025) | **Option B on both.** See mgmt5-024 and mgmt5-025. | ROUND-2-OUTCOME 2.2 | consent |
| X2 (bss5-058) | **Option A**, read as in bss5-058. | ROUND-2-OUTCOME 2.2 | consent |
| X4 (pt5-064) | **Option A.** See pt5-064. | ROUND-2-OUTCOME 2.2 | consent |
| X5 (bss5-056) | **Option A.** See bss5-056. | ROUND-2-OUTCOME 2.2 | consent |
| X6 (pt5-074) | **Side B:** the cost allocation method is set by Accounting & financial reporting as an accounting policy; `pt-finance` and `bss-financial-advisory` draft the options with it. Which method, driver or figure is chosen is P, for The Board. | ROUND-2-OUTCOME 2.2 | consent |
| X10 (two-boards wording) | The steward corrects wording only: the Management domain map "Consensus decisions & escalation" row reads "goes to the board, whose answer binds, except on a hiring decision, where it is input and the team must still reach consensus" (K-03; `mgmt-team-management`'s wording); `hand-over-outcome` in `escalated-deadlock-resolution.yaml` and the pt5-042 text say "the board's answer" (the board of directors). Ids `board-answer-*` stay. | ROUND-2-OUTCOME 2.2 | consent |
| X11 (bss5-055) | **Option A.** See bss5-055. | ROUND-2-OUTCOME 2.2 | consent |
| X12 | Wording (`mgmt-human-resources`): in the Management context-map row "Business Support Team \| Talent acquisition", replace "Hiring decisions stay with the Product Teams." with "Hiring decisions stay with the team that hires." Make the same change in the `carries` text and the line-34 quote of `knowledge-catalog/contracts/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks.md`, and in footnote 3 of [text cut] | ROUND-2-OUTCOME 2.2 | consent |
| X15 (mgmt5-027) | (a). No split; the point is closed. | ROUND-2-OUTCOME 2.2 | consent |
| X24 | **Side A:** `record-risk-insight` is the only operation name. Bring `contracts/team-risk-reporting.md` open question 7 into line with it. | ROUND-2-OUTCOME 2.2 | consent |
| bss5-047 (X8) | Option B: the existing Business Support / Compliance legal-hold row gets the added wording, and a two-way line "Regulatory & compliance advisory \| Legal's question whether Accounting may be implicated in a hold on finance records ⇄ the Compliance officer's judgement (R-01) \| Two-way", mirrored in the Management map. | ROUND-3-OUTCOME | consent (round 3) |
| bss5-060 | Management glossary "Deadlock (of the Management Team)": option A's entry ("… When a failed consensus counts as a deadlock is not defined."), plus option B's route sentence word for word from `round-1/mgmt-team-management.md`; a pointer entry in the Business Support glossary. Where the route names a board, it is the board of directors. | ROUND-3-OUTCOME | consent (round 3) |
| bss5-061 (X3) | Glossary "Vendor": option A as written ("… Whether a vendor can be one individual is not recorded."), plus "This is an open question for Privacy & data protection; where a vendor is one individual, the privacy requirements apply to the vendor record." | ROUND-3-OUTCOME | consent (round 3) |

### Technical Team (30 items and 3 conflicts)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| tech5-031 | **A.** Write a cross-domain contract for the back direction only (id and content as in candidate wording A). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-032 | **A.** Write the contract (`technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md`). Condition (`tech-architecture-standards`): the contract must not set the method's timing (tech5-068, a P item). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-033 | **A:** write both cross-domain contracts. For (1) Workplace technology & support to Reusable frameworks & components the sending capability is `mgmt:capability/workplace-technology-planning`; for (2) Product engineering to Reusable frameworks & components, the widened row with the adoption record and the shipped-component record (pt4-061). Order: mgmt5-080, then pt5-027. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-034 | **A**, with `record-risk-insight` as the only operation name: contract `mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report` on the two-way row Project management to Enterprise risk; no separate row for agreed treatments. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-035 | **B.** One escalated-matters contract per team, with the same content items worded alike. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-036 | **A.** Apply P-35's six items to the Technical Team as written, in both Technical escalation contracts and in `escalation-to-management`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-037 | **A.** Add a return event: one event for all three teams, emitted by `hand-over-outcome`, consumed by `tech:operation/escalation-to-management/record-escalation-outcome`, saying whether the matter was a hiring decision (input) or not (binding). The id is the one agreed under pt5-042: `mgmt:event/escalated-deadlock-resolution/management-decision-returned`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-038 | **A.** Add `tech:operation/escalation-to-management/withdraw-escalation`, with event `escalation-withdrawn` (candidate wording). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-040 | **A**, with `tech-team-management`'s change: Experimentation & Innovation holds the policy entry `scouted-work-share-of-planned-research.md`, and its `graph_nodes` also lists `tech:capability/team-work-planning`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-041 | **A.** Team Management keeps the decline record in `tech:capability/placed-person-admission`; Talent Development keeps no copy. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-042 | **Part 1:** disposal is confirmed by the existing output of `dispose-decline-record` ("That a decline record has been disposed of", `personal_data: false`); no new event. **Part 2:** the end-of-employment fact (date and person reference only, no reason) is sent by Employment & separation, only for a person the Technical Team declined, not for every leaver. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-043 | **A, the event part only.** Event `tech:event/member-transfer-handover/member-declined-move` (`personal_data: true`), emitted by `hand-over-skills-and-development-needs` when it stops on `tech.withdrawn.member-declined-move`; no new Talent pathway steward operation. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-044 | **A.** Each team asks from its own selection capability with its own events (bss3-028). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-045 | **A.** Widen the K-26 row to two-way; write the cross-domain contract `advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-047 | **A.** Draw both rows inside the Technical Team (Project management to CI/CD practices & pipeline tooling, and to Technology portability & migration methods). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-048 | **A.** Draw both rows. Row (1) as worded. Row (2) with `tech-experimentation-innovation`'s change: "The planned research person-days and the scouted person-days used, from the work plan (P-25)." (drop the "scouted work share used up" state). | ROUND-2-OUTCOME 2.3 | consent |
| tech5-049 | **A.** Draw the partnership row Talent Development and Team Management. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-050 | **A.** Draw the partnership row Experimentation & Innovation and AI & Agent Engineering. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-051 | **A.** Draw the customer-supplier row, Knowledge Engineering upstream: "Registered shared models are packaged for reuse". | ROUND-2-OUTCOME 2.3 | consent |
| tech5-052 | Candidate wording as written: one file per proposal in `ontologies/technical/domain-models/standards-proposals/<slug>.md`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-053 | **A.** No new row; the existing row "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards to Delivery Practices & Tooling" covers it. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-054 | **A.** Draw the customer-supplier row Team Management and the Management Team. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-055 | **A.** Draw the open host service row Business Support to Team Management. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-056 | (1) AI & Agent Engineering and Architecture & Standards: **Partnership**, a new row; (2) Knowledge Engineering to Architecture & Standards: **Customer-supplier**, a new row; (3) no new row, add the back flow to the existing row's Why. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-059 | (A) New operation `tech:operation/semantic-model-registration/record-prefix-entry` (deterministic; approves nothing); the Shared semantic model registry owns the row's contract. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-060 | (B) Rename the label to "Shared model notification"; the id stays; description as in the candidate wording. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-061 | A failed pipeline automation step is a result reported to the Product Team; the team sets whether a failure stops its own pipeline or release. Retire `tech.undecided.pipeline-automation-failure-effect-not-defined`; use `tech.declined.outside-pipeline-automation`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-062 | **A.** tech4-061 covers it; retire `tech.undecided.capacity-usage-metrics-tooling-split` with no replacement. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-063 | **A.** Add `tech.not-ready.release-practice-reliability-input-not-given`; then `publish-release-practice` is `open: false`. | ROUND-2-OUTCOME 2.3 | consent |
| tech5-064 | **A.** Add the row API documentation & contract tooling to Security operations & incident response, with its Business Support mirror. | ROUND-2-OUTCOME 2.3 | consent |
| X20 | Settled as tech5-064 A: these findings reach Security operations & incident response no other way (`bss-data-management-security`). | ROUND-2-OUTCOME 2.3 | consent |
| X21 | No conflict. Both points are P items for The Board: tech5-065 (the sandbox line's amount) and tech5-067 (masking). | ROUND-2-OUTCOME 2.3 | consent |
| X22 | `mgmt:capability/workplace-technology-planning`. No split. | ROUND-2-OUTCOME 2.3 | consent |

### Product Team (26 items and 3 conflicts)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| pt5-039 | **A.** "is passed to Payables and booked as Period close decides (P-37 does not say where)". Finance's files change nothing. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-040 | A separate funding record, not a budget line. Wording (`mgmt-finance-investor-relations`): "Product portfolio management sets and owns the record; Accounting & financial reporting keeps the copy it receives on the mgmt5-001 row and tracks spending against it; the first operating budget cites it by venture." | ROUND-2-OUTCOME 2.4 | consent |
| pt5-042 | **Option A:** all three from `mgmt:capability/escalated-deadlock-resolution`: the Management Team's decision `management-decision-returned` (emitted by `hand-over-outcome`; says whether it binds or, on a hiring decision, is input only), the board's answer `board-answer-returned`, the stall notice `escalation-stalled` (from `send-stall-notice`). In every id and text, "board" means Durion's board of directors. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-044 | **B.** The Product Team sends only the quarterly report of P-40; a new risk goes into the next report under "changes since the last report", or, if it cannot wait, as an emergency referral. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-046 | An input fact, no context-map row (`product-handover` as it reads now). **Option A** named: a precondition of stage 1, "Planning of the handover", of `pt:journey/product-transfer`; the receiving team's `pt:role/consensus-facilitator` records it in that team's Consensus decisions & escalation. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-047 | **A.** Add `pt:journey/backup-and-recovery-assurance` `uses` `pt:capability/recovery-exercising`, stage 8; update `recovery-exercising.md` as in the candidate wording. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-048 | **A.** Stage 9 of `pt:journey/product-retirement` reads roles `["pt:role/retirement-coordinator", "pt:role/team-governance-liaison", "mgmt:role/portfolio-steward"]`. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-049 | **B.** No edge `pt:role/team-purchasing-coordinator` `relates_to` `pt:capability/live-product-maintenance`. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-050 | **B.** Remove the edge `pt:capability/contract-signature-routing` `requires` `bss:capability/delegated-limits-publication`; keep `requires` `bss:capability/signature-routing`. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-051 | Three pairs for `domain-coupling.dot`: (1) Product Evolution and Customer Experience: **customer-supplier**, the existing Customer Experience to Product Evolution edge drawn two-way ("feedback & needs, roadmap outcome"); (2) Product Evolution and Go-to-Market: **Partnership**; (3) Product Ontology and Product Development: **Partnership**, already drawn, no change. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-052 | **A**, with `bss-legal`'s change: add the optional conditional output "a request for compliant alternatives" to `record-prioritization-proposal`; and `compliant-path-design`'s input "The team's plan and what blocks it" names `from: "pt:subdomain/product-roadmap-improvement"` next to `pt:subdomain/marketing`. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-053 | **A.** Accept `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested`; drop the Proposed mark; `above-limit-price-decision` lists it under `consumes`. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-054 | **A.** Accept `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued`; drop the Proposed mark. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-055 | **Option B.** `pt:operation/support-issue-pattern-capture/report-suspected-catalog-error` (Proposal), de-identified per P-67, received by `rule-correctness-review/request-rule-review` as a "signal" (guarantee 9, P-61). Close open question 2 of `support-issue-pattern-capture.md` on B. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-056 | Candidate wording as written (one satisfaction question per resolved case, in the case's own channel, no reminder, monthly totals only); retire `pt.undecided.satisfaction-gathering-not-agreed` once applied. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-057 | Retire `pt.undecided.research-with-non-customers` (P-42 settles it). Replacement: the existing `pt.not-permitted.discovery-research-outside-safeguards`; change row 76 of `customer-discovery-research.md` and its open question 6. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-058 | The capability that recorded the first consent records the fresh, separate consent for a new use: `pt:operation/research-privacy-safeguards/record-new-use-consent` (practitioner research), `pt:operation/customer-discovery-research/record-new-use-consent` (discovery participants), `pt:operation/usability-testing/record-new-use-consent` (usability participants); each references the Consensus facilitator's record of the team's consensus (P-42). | ROUND-2-OUTCOME 2.4 | consent |
| pt5-059 | `pt:capability/sandbox-environment-provisioning`, new operation `pt:operation/sandbox-environment-provisioning/hand-over-product-material` (Proposal). It masks the personal data inside the Product Team's environment by the method from bss5-063, outputs the masking statement set out under bss5-041 (with the masking record id, no personal data), and hands over nothing unmasked. Accountable Site reliability engineer; Product engineer contributing. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-060 | **A.** Each labelled draft proposal states that personal data was masked; wording from `tech-knowledge-engineering`: "Drawn from artifacts recorded as masked (masking record `<id>`); no value copied; items that still looked like personal data are listed as found, not copied." A draft without it is not accepted: `pt.not-ready.draft-proposal-masking-not-stated` (Proposal). | ROUND-2-OUTCOME 2.4 | consent |
| pt5-062 | **A. No.** Records disposed of after the backup was taken are disposed of again before a restore is recorded as taken effect; add as guarantee 9 of `pt:catalog/contract/backup-and-restore-operation`, with a scenario. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-063 | Central billing ends the stopped subscription after P-34's period and sends its existing output "The end of a long-stopped subscription" to Customer success & accounts; the off-boarding carries billing's end date to `record-subscription-end` on the widened row 112, which records the end and never ends it again. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-064 | **Option A.** Business Support writes the entry in Records management & retention's retention schedule (`retention-schedule-management`); it states P-12, P-52 and C-03 for research raw material and consent records, for both the restricted research store and the product research repository. The Product Team contracts cite it by id. No `pt:catalog/policy/...` entry states the periods. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-065 | **A.** Draw the two-way row Records management & retention and Knowledge acquisition & practitioner research ("Retention schedule and legal holds for research records, report that research records were kept or disposed of"), in both maps. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-066 | **A.** Add `pt:operation/team-risk-reporting/record-risk-insight` consuming `mgmt:event/risk-insight-sharing/risk-insight-issued`; accountable role Work coordinator. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-067 | **B.** Keep the older review notes and the retired board contract as dated records, unchanged; reword "mediation" and "direction" only in live files. | ROUND-2-OUTCOME 2.4 | consent |
| X14 (pt5-063) | **Side A:** central billing ends the subscription; `record-subscription-end` records the end. Reword the Management open question in `non-payment-service-stop.yaml` to "and passes it to the Product Team, whose `record-subscription-end` records it", naming the full id of each of the two operations called `record-subscription-end`. | ROUND-2-OUTCOME 2.4 | consent |
| X16 | **One operation:** masking, the masking statement and the hand-over are one Product Team operation (`hand-over-product-material`). No separate masking operation. | ROUND-2-OUTCOME 2.4 | consent |
| X18 (bss5-045) | **Side A (narrowed).** See bss5-045. | ROUND-2-OUTCOME 2.4 | consent |
| pt5-061 (X17) | One operation, `pt:operation/usability-testing/dispose-research-material`, in `pt:capability/usability-testing`, scope "session material, including customer discovery material kept in the product research repository", with a legal-hold check before each disposal and a content-free disposal record. | ROUND-3-OUTCOME | consent (round 3) |

## 2. The Board's answers

The full text of each answer is in [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md). The question wording is in [`CHOICES.md`](CHOICES.md). The Board's answers on 11 December 2026:


### P: figures, periods and rules (33)

| No. | Ids | Answer |
| --- | --- | --- |
| P-01 When the dollar amounts of the claims limit are fixed | mgmt5-041 | A. Recalculate each year. (recommendation) |
| P-02 How the top dollar cap on a team's own spending limit is set | mgmt5-042 | A. Decide later, from the rule. (recommendation) |
| P-03 How the size of the profit reserve is set | mgmt5-043 | A. Decide later. (recommendation) |
| P-04 What share of company-wide profit the Management Team gets, and when it is set | mgmt5-044 | A. Decide later. (recommendation) |
| P-05 Whether anything more is chosen now for the teams' buying, discount and signing limits | mgmt5-045 | A. Nothing more now. (recommendation) |
| P-06 What is set now for the six risk appetite categories | mgmt5-046 | A. Set most now. (recommendation) |
| P-07 What happens to the 0.5% limit for small items the Management Team settles without a collective decision | mgmt5-047 | A. Dollar figure at first budget. (asked one by one) |
| P-08 What each overdue-payment and wind-down notice says, and how it is sent | mgmt5-048 | B. Fixed list, in-app and email. (asked one by one) |
| P-09 Whether lost chargebacks and services revenue count in a product's profit and loss | mgmt5-049 | A. Both count in the product. (recommendation) |
| P-10 Whether pay in high-wage US areas is adjusted | mgmt5-050 | A. Keep deciding later. (recommendation) |
| P-11 Whether an overdue returned-device request is repeated, and how often | mgmt5-051 | B. Same as first flag. (asked one by one) |
| P-12 Whether a refused billing end date may be sent again unchanged | mgmt5-052 | B. Retry yes, wait. (asked one by one) |
| P-13 Whether a request refused because the state is not known may be tried again once it is decided | mgmt5-053 | A. Retry after change. (recommendation) |
| P-14 Which method masks personal data before product material goes to a sandbox or reverse engineering | bss5-063 | A. Remove personal data. (recommendation) |
| P-15 How long the archive keeps a retired method, template, training offer or reporting standard | bss5-064 | A. One period from withdrawal. (recommendation) |
| P-16 Whether the reason goes to Enterprise risk when a confidential-service line is merged | bss5-065 | A. No reason on merge. (recommendation) |
| P-17 Whether revising a TMLU starts a new keeping period | bss5-066 | A. Replaced version starts a period. (recommendation) |
| P-18 How a credit that concerns several products is counted | bss5-067 | A. Split by product. (recommendation) |
| P-19 How the size of the Technical Team's sandbox budget line is set | tech5-065 | A. Team decides at first budget. (asked one by one) |
| P-20 How long each kind of record of a retired sandbox is kept | tech5-066 | A. Keep all until research. (asked one by one) |
| P-21 Whether public data about identifiable people may go into a tools-development sandbox | tech5-067 | A. Keep it out. (recommendation) |
| P-22 Whether the method and tooling for a mandatory change wait for the vendor choice | tech5-068 | A. Do not wait. (recommendation) |
| P-23 When the Technical Team's profit share is paid, and what percentage | tech5-069 | A. Timing set; % later. (recommendation) |
| P-24 How long the Technical Team keeps a member's TMLU after the member leaves | tech5-070 | A. Same as Business Support. (recommendation) |
| P-25 What to do with the figures in the default review for new products | pt5-070 | B. Keep the default. (asked one by one) |
| P-26 What group size counts as aggregated feedback | pt5-071 | A. Minimums for customers and people. (recommendation) |
| P-27 How the six support measures are computed | pt5-072 | A. Monthly, medians, whole team. (asked one by one) |
| P-28 What happens to a profit share or bonus portion that is held back | pt5-073 | A. Carry into next allocation. (recommendation) |
| P-29 Which method splits costs between products | pt5-074 | A. Direct costs only. (recommendation) |
| P-30 When a product is reviewed as failing | pt5-075 | A. Named signals. (recommendation) |
| P-31 When a Product Team is reviewed as failing | pt5-075 | The Board's own words: a failing team is judged on signs of poor decision-making, not on its product's results; which signs count is still open (The Board's own words) |
| P-32 Whether a renegotiated contract is measured against the limits again | pt5-076 | A. Re-measure on changes. (recommendation) |
| P-33 What the profit shares of the three teams are measured on | pt5-078 | A. Company-wide, measured once. (recommendation) |

### R: which role holds it (9)

| No. | Ids | Answer |
| --- | --- | --- |
| R-01 Which role in each team gives its member count | mgmt5-058, bss5-070, tech5-074, pt5-079 | A. Each team's membership role. (recommendation) |
| R-02 Who owns releasing a payment run (Treasurer or Financial controller) | mgmt5-059 | A. Financial controller. (recommendation) |
| R-03 Which role approves a wind-down notice an AI agent prepared | mgmt5-060 | B. Billing operations specialist. (asked one by one) |
| R-04 Which Technical Team role asks Business Support for screening and training | bss5-071 | A. Membership coordinator. (recommendation) |
| R-05 Whether the Financial controller stays at stage 3 of over-limit purchase advice | bss5-072 | A. Remove the controller. (recommendation) |
| R-06 Which role masks personal data before product material is handed over | bss5-073 | A. Product Team role masks. (recommendation) |
| R-07 How the TMLU record keeper and consensus steward roles are held | bss5-074 | A. Chosen by consensus, rotate. (recommendation) |
| R-08 Which role proposes a member for the Mentor role | tech5-072 | A. Talent pathway steward. (recommendation) |
| R-09 Which role gives a member the Talent pathway steward role | tech5-073 | A. TMLU steward. (recommendation) |

### E: research evidence (6)

| No. | Ids | Answer |
| --- | --- | --- |
| E-01 Whether to research the ten items that can start now | bss5-078, bss5-089, bss5-090, bss5-091, tech5-077, tech5-081, tech5-082, tech5-083, pt5-083, pt5-089 | A. Research them now. (recommendation) |
| E-02 How to carry out the licence check on the 26 research notes | bss5-075, bss5-077, bss5-079, bss5-081, bss5-082, bss5-086, tech5-075, tech5-078, tech5-079, tech5-080, pt5-080 | A. Run the check first. (recommendation) |
| E-03 Whether The Board lists the states and provinces where Durion has people and customers | mgmt5-061, mgmt5-062, mgmt5-063, mgmt5-064, mgmt5-065, bss5-080, bss5-083, bss5-084, bss5-085, bss5-087 | C. Park it again. (asked one by one) |
| E-04 What to do with the websites that did not load | bss5-088, pt5-081, pt5-082, pt5-084, pt5-086, mgmt5-066 | A. Keep listed, retry. (recommendation) |
| E-05 How to handle the three items with no stated law or question | bss5-076, tech5-076, pt5-090 | A. Owners state the question. (recommendation) |
| E-06 Who owns the intellectual property in Positivity | mgmt5-067 | A. Keep undecided. (recommendation) |

### C: confirmations (2)

| No. | Ids | Answer |
| --- | --- | --- |
| C-01 When a Management Team matter counts as a deadlock | bss5-060 | A. After direct discussion. (recommendation) |
| C-02 Whether a vendor can be one individual (a sole trader) | bss5-061 | A. Yes, trading name only. (recommendation) |

## 3. The two different boards

Decided by The Board on 11 December 2026 (`CLAUDE.md`, "Two different boards"):

- **The Board** (capitalised) is the user. It exists only for the agent teams: it is where an agent matter ends and who confirms the agents' proposals.
- In the ontology, which describes Durion's human teams, **the board** means Durion's **board of directors**.
- Ontology files that describe a human team's matter going "to The Board" are changed to "the board of directors".
- Decision citations such as "(The Board, 11 December 2026)" stay as they are.
- This file only records the decision. It does not make the changes in the ontology files.

## 4. Counts

| What | Count |
| --- | --- |
| Team items settled by consent (round 2: 113; round 3: 5) | 118 |
| Settled team items, Management Team | 34 |
| Settled team items, Business Support Team | 28 |
| Settled team items, Technical Team | 30 |
| Settled team items, Product Team | 26 |
| Team conflicts settled by consent (round 2: 20; round 3: X3, X8, X17) | 23 |
| Conflicts re-kinded and sent to The Board | 2 (X19 as P-16, X25 as R-01) |
| Questions for The Board (`CHOICES.md`) | 50: 33 P, 9 R, 6 E, 2 C |
| Board answers, P | 33 |
| Board answers, R | 9 |
| Board answers, E | 6 |
| Board answers, C | 2 |
| Answered by taking the recommendation | 39 |
| Asked one by one | 10: P-07, P-08, P-11, P-12, P-19, P-20, P-25, P-27, R-03, E-03 |
| Answered in The Board's own words | 1: P-31 |
| Items still open after the answers | 12: the signs of a failing team (P-31); the decide-later answers P-02, P-03, P-04, P-07, P-10, P-19, P-20, P-23, P-25 (9); E-03, parked; E-06, Positivity IP, undecided |
| Figures The Board still sets, named in the options taken | 8: P-06, P-15, P-16, P-17, P-26, P-27, P-28, P-30 |
