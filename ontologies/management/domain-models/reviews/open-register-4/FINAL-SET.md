---
id: mgmt:review/open-register-4-final-set
status: draft
owner: Management Team
---

# Fourth open register: final set (11 December 2026)

This file gathers what the fourth open register settled. It has three parts: the team items the agent teams settled by consent, The Board's answers, and the counts. It copies from [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md), [`ROUND-3-OUTCOME.md`](ROUND-3-OUTCOME.md), [`CHOICES.md`](CHOICES.md) and [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md), and adds nothing. Where an answer is shortened, the full wording is in the source named in the row. Everything stays `status: draft`: none of it is agreed policy until it is carried into the catalog.

**Confirmed by The Board:** The Board accepted all recommendations and answered the five open choices (C-03, C-04, C-05, C-06 and E-04) on 11 December 2026.

## 1. Team items settled by consent

Rule used: an item is settled when every agent who answered can live with one wording or one option (`ROUND-2-OUTCOME.md`). Items marked "already settled" were settled by an earlier decision; the row names the work that is left. The full wording of each item is the row of that id in the source named. Where the answer is an option (A, B or C), the option is the one written for that id in `ROUND-2.md`.

### Management Team (25 items and conflict C39)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| mgmt4-035 | **Option A.** Widen the two existing operations `hand-over-matter-to-board` and `record-board-answer` of `mgmt:capability/own-deadlock-handling` with the input "whose matter" (own, or a team's escalated matter); for a team's matter `record-board-answer` passes the answer to `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`; no new operation. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-036 | **Option A** (preferred by `bss-service-management` and, by lean, `mgmt-shared-operations`; `mgmt-strategy-governance` prefers B; `bss-coaching-advice` takes no side after the facilitation step). E-2 does not apply to guarantee 9. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-037 | P-31 does not bind the corporation's own purchases; P-39 governs them (candidate wording). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-038 | (a) Keep both approvals. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-039 | (a) An event. `bss-service-management`: Service catalog publication need not consume it now; a `consumes` entry on the Business Support side would be a later Proposal. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-040 | **Option B**, joined with the code placement of A (`mgmt-risk-compliance` withdrew its preference for A; `mgmt-team-management` prefers B). Keep `mgmt.declined.team-risk-report-already-received`; cite it in `record-risk-report` (`enterprise-risk-register.yaml`, contract error row) and widen "Raised by" to add `mgmt:catalog/contract/team-risk-reporting`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-041 | One event id: `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `issue-risk-insight`; no personal data; on the existing two-way team-report rows. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-042 | (a) Change the inputs to P-32's list. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-043 | (a) Write `member-selection.yaml` with `request-screening` and `request-training`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-044 | (a) The same budget, with `mgmt-finance-investor-relations`' addition (it includes the corporation's own capital spending, the 5% is taken of its total; it excludes funding envelopes, corporate retained funds and other teams' budgets; registered once in Accounting & financial reporting), accepted by `mgmt-team-management` and `mgmt-shared-operations`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-045 | (b) Add `mgmt:operation/employment-agreements/close-withdrawn-hire-records`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-046 | (a) Keep a bonus revision in the guarantees (guarantee 9 of `bonus-payout.md`); no new operation, no new code. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-047 | (a) Yes: P-15 applies to engagement and exit-feedback aggregates. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-048 | No exception from P-15 for a Management Team under 5. `mgmt-risk-compliance`, `mgmt-strategy-governance` and `mgmt-team-management` can live with either merging form. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-049 | (a) The CEO and the CTO only, with `mgmt-strategy-governance`'s wording change: "the C-level executives (to start, the CEO and the CTO)", so the route still works if the board adds a C-level role. C-suite titles held as team members follow the member route (decision of 6 December 2026). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-050 | (a) `requires`, as drawn. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-051 | **Option A.** Add `mgmt:journey/capital-raise` `uses` `mgmt:capability/outbound-disclosure-compliance-check`, `props.stage: 6`, with the edge note from `mgmt-risk-compliance`: "at stage 6 the check covers what is filed and anything changed since the stage 3 check". `mgmt-risk-compliance` withdrew B (disclosure gate policy points 2 and 3 cover what leaves the company, filings included). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-052 | `mgmt-strategy-governance` adopts `tech-experimentation-innovation`'s input (its option B) as the one wording: "Request for the Management Team's agreement to a research partnership", from `tech:capability/research-partnership-coordination`, with its events (`tech:event/research-partnership-coordination/partnership-agreement-requested` out, `mgmt:event/strategic-partnership-planning/research-partnership-decided` back); the partner is named as an organisation only, so `personal_data: false`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-053 | (a) Keep the existing edge `service-standards-alignment` `precedes` `service-agreement-management`; draw no reverse edge (it would make a loop and say the realignment waits on the check, which mgmt3-036 rules out). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-054 | Write the Management mirror of the hire-outcome contracts, with **B's id**: `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` (preferred by both `mgmt-human-resources` and `mgmt-team-management`, because it matches the Business Support and Technical names). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-055 | (a) Draw the row, one-way, in the Management map and the Technical map: Workplace technology & support to Reusable frameworks & components, "Corporate adoption of a recommended item, recorded in the register (R-28)". Matching input on `tech:capability/recommendation-and-adoption-register`. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-056 | **Row 3** (SRE to Enterprise risk, the results of the team's recovery tests, a report and never a gate, in both teams' maps): agreed by `mgmt-risk-compliance`, `mgmt-shared-operations` and `pt-product-development`. **Row 2**: same in both versions (which critical accounts are held for emergency access, never the credentials). | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-057 | (b) Keep it as one team-level row (bss-064). The cartographer marks it as intentionally drawn to the team as a whole: either the generator draws it to the Management Team node, or it lists the row as "team-level, not drawn"; `bss-legal` and `tech-knowledge-engineering` can live with either. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-058 | Six pairs as proposed by `mgmt-strategy-governance` (Proposal), with one wording condition from `mgmt-human-resources` on pair (4): the bonus allocation to be paid goes to Payroll & benefits (Human Resources 13), so it crosses under pair (3), not to Finance; Finance & Investor Relations translates only the team budget and the cost into accounting terms. | ROUND-2-OUTCOME 2.1 | consent |
| mgmt4-060 | Already settled: C-13 A (10 December 2026) says a branch shown through stage `variants` alone counts; `validate_graphs.py` already does it. Left (work, `mgmt-strategy-governance`): close the second part of Management domain-map open question 14 with a pointer to C-13. | ROUND-2-OUTCOME 2.2 | already settled |
| C39 | Consent; confirmed by The Board as C-08, option A (with pt4-077). Capital planning sets the funding envelope for the whole portfolio (the capital available for ventures and any conditions on its use). Product portfolio management sets each venture's envelope (amount, time box and milestones) within it at the investment decision (P-56). A venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning first. | ROUND-3-OUTCOME (Settled); C-08 | consent |

### Business Support Team (26 items)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| bss4-040 | Yes, the first warning goes at once. `pt-finance` takes the knock-on work: the "when" cell of the warning row in `team-vendor-management.md` line 46 gains "or at once, if the notice date the team states is already fewer than 30 days away". | ROUND-2-OUTCOME 2.1 | consent |
| bss4-041 | A. Add `bss:event/disagreement-mediation/help-ended`. `pt-management` adds a second `consumes` entry beside `bss:event/consensus-facilitation/help-ended` on `record-help-request-closed`; help ended is never a precondition of the team's decision (P-17). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-042 | `mgmt-team-management` adds the matching `consumes` entries and inputs on the `own-deadlock-handling` side (see C1). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-043 | A. Reword to "The Management Team expects direct discussion; Business Support does not verify it." `mgmt-strategy-governance` makes the same change in `escalated-deadlock-resolution.md` line 54 (C2). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-044 | A. One `events` entry per contract, same event id, own contract and counterpart; add the second `emits` entry for `profit-participation-issued` with counterpart `tech:subdomain/team-budget-profit-share-allocation`. `tech-knowledge-engineering` (the Technical agent for the template) has no objection. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-045 | The team states the 12-month credit and refund history with its request; "From" becomes `pt:subdomain/customer-success-accounts`. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-046 | Yes: before a first operating budget, "its budget" means the product's funding envelope (P-01). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-047 | Yes: the Management Team's own share is calculated in Profit participation calculation and confirmed by Accounting & financial reporting. Nothing is calculated until P-42's percentage and the profit definitions (P-49) are set; `mgmt.not-ready.management-profit-share-not-calculated` stands until then. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-048 | B. Retire `bss.undecided.pricing-advice-for-proposed-product`, no replacement. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-049 | `mgmt:capability/obligations-register-publication` receives every reserved matter a team refers; a sanctions or export-control matter passes inside Compliance to `trade-compliance-programme`; retire `bss.undecided.reserved-matter-referral`. Closes C9. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-050 | `bss-legal` says that if the purchase value measure is treated as policy it stands as the Proposal for The Board. Items (2) and (3) follow K-17. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-051 | Add the row for `mgmt.declined.ip-registration-not-approved` after the `mgmt.declined.ip-assignment-not-approved` row; drop the sentence below the table; close open question 4. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-052 | B. Keep both `parallel_with` edges; change only the "Related capabilities" row and open question 1 ("kept `parallel_with` (fourth open register, bss4-052)"). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-053 | A. Design one read-only `query` operation in each of the five tool designs (candidate wording as written). How long the archive keeps an item is policy content (C10) and is not settled here; if Records management & retention covers the archive, only the operations' retention note changes (`bss-data-management-security`, `bss-marketing-analytics-enablement`). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-054 | Yes: `bss:event/data-protection-impact-checks/privacy-check-result-approved`, emitted from `approve-privacy-check-result`; candidate wording as written, with `bss-data-management-security`'s wording: if the partner is a sole trader, the event names the firm's trading name only, so `personal_data: false` stays true. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-055 | A. Keep the `consumes` entries citing `bss:catalog/contract/vendor-security-requirements` (read-only); no new contract. | ROUND-2-OUTCOME 2.1 | consent |
| bss4-056 | Each team's own Membership & hiring gives a member count as a number only, no names; only yes/no ("fewer than 5") enters the report. Which role gives the count is a role question and stays open (`bss-team-management`). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-057 | Consent. Add to the Business Support-wide total of confidential-service use: "The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line." The counts come from service request counts only, never from coaching records. C15 stays parked in the Business Support domain map's open questions. | ROUND-3-OUTCOME (Settled) | consent |
| bss4-058 | A. Yes, a count only, one per team per period, never with deal terms, customer names, values or the request's wording; the request still goes straight to Contract support (bss3-047). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-059 | Yes: The Board's answer reaches the team on the existing row that carries the Management Team's decision back (Business Support context map lines 359 and 392); no new row, none between a team and The Board. `record-escalation-outcome` records it as "The Board's answer, given on the Management Team's referral", apart from the team's own consensus; it binds the team on a decision that belongs to it, and on a hiring decision it is input (K-03, K-04). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-060 | No separate report between quarters: a new risk goes into the next quarterly report under "changes since the last report"; a risk that cannot wait goes as an emergency referral (line 393); a security risk goes through Security policy & risk. If The Board reads it as rule text, the same answer stands as option A of a P row (`bss-team-management`). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-061 | Already settled: the row exists (Business Support context map line 414, two-way; bss3-044, C-14). Left (work): a `consumes` entry in `tools/operations/team-risk-reporting.yaml` now that the event id is named (mgmt4-041), and a cross-domain contract for "risk insight back". | ROUND-2-OUTCOME 2.2 | already settled |
| bss4-062 | Consent; confirmed by The Board as C-07, option A. At stage 7 of `bss:journey/tmlu-commitment-dispute` the sender is the escalating team's own Consensus facilitator (E-3). `bss:role/consensus-facilitator` stays on the stage as a non-sender, because it owns escalation readiness guidance and the process history (steps already taken, never the content of coaching); it does not send, does not record the decision and carries no messages between the sides (K-01). | ROUND-3-OUTCOME (Settled); C-07 | consent |
| bss4-063 | Option (b): move the check to a new stage 4, scoped to patterns that leave Business Support, including the Proposal that a pattern shown in a kaizen or gemba walk with other teams counts as leaving Business Support. Which capability holds the check stays open (contract open question 3). | ROUND-2-OUTCOME 2.1 | consent |
| bss4-064 | Terms named by the four sending domains, from existing glossary entries only, as a `relates_to` edge from each of the ten new contract nodes to an existing term. Nothing is guessed. The terms for each contract are in ROUND-3-OUTCOME.md (section bss4-064). | ROUND-3-OUTCOME (Settled) | consent |
| bss4-065 | A. Rename stage 3 to "Assessment of the effect on costs, product P&L and profit participation"; remove `bss:role/profit-participation-calculator` from stage 3 and keep it at stage 6. | ROUND-2-OUTCOME 2.1 | consent |

### Technical Team (31 items and tech4-074 in part)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| tech4-041 | (a) It stays Governance: `mgmt:capability/escalated-deadlock-resolution` (part of `mgmt:subdomain/governance`) stands for the Management Team's decision. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-042 | (a) Decision 12 is superseded by E-0 and K-03 for the escalation route only; the rest stands (the reserved share for scouted work, P-75 sets 20%; the previous agenda stands while consensus fails). | ROUND-2-OUTCOME 2.1 | consent |
| tech4-043 | (a) Yes, every team: when the holder of the role keeping TMLU originals is the member concerned, the Corporate secretary covers; if one person holds both roles, the team names another member by consensus. `bss-team-management`: nobody keeps the record of their own TMLU; the team still keeps its own records and the Management Team holds originals only for termination cases. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-044 | Proposal as worded (full text in `round-1/tech-team-management.md`): the Management Team's recorded decision reaches Bonus payout by the same one route, stating its basis ("team consensus" or "Management Team decision, K-03, K-06"). | ROUND-2-OUTCOME 2.1 | consent |
| tech4-045 | (a) Add `record-facilitation-request` and `close-facilitation-request` to `tech:capability/escalation-to-management`; Proposal code `tech.not-found.facilitation-request-not-recorded`. Help-ended is never a precondition of the team's decision. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-046 | Destination (a): Contract counsel only (`bss:role/contract-counsel`, `bss:subdomain/contract-support`); Open-source licence advice stays for adoption or shipping. One row per sending subdomain: Automation & agent tooling (`tech-ai-agent-engineering`) and Technology research & experiments (`tech-experimentation-innovation`), same label, two-way, in the Technical and Business Support maps. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-047 | (a) Keep the exception in guarantee 5 of `agent-framework-evaluation`; reword the declined row to "judge a licence for any use other than evaluation". `bss-legal`'s condition (already in R-52): unclear terms go to Contract counsel and the trial waits, and guarantee 9 must keep saying so. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-048 | (a) The adopting team's role records an adoption from its own shipped-component record (`pt:role/product-engineer`; `mgmt:role/workplace-technology-administrator` for a corporate adoption); change the register contract's summary as in the candidate wording. A corporate adoption has no such record, so the administrator enters it directly (row mgmt4-055). | ROUND-2-OUTCOME 2.1 | consent |
| tech4-050 | (b) Keep `props.mode: ai-autonomous`; set `props.mode_secondary: [deterministic, human-only]` on `business-decision-traceability`; add the R-49 sentence to `mode_reason`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-051 | (a) Off-boarding only: R-46's second half applies to stages 5, 6 and 8 of `tech:journey/off-boarding-automation-release`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-052 | (a) Yes. Widen the row (Technical context map line 239) and its Business Support mirror; write the cross-domain contract and event `security-relevant-finding-referred`; retire `tech.undecided.generator-fault-security-referral`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-053 | **Option B**: the rule goes in a comment beside `emits`/`consumes` in `ontologies/_templates/tool-operations.yaml` (carried by tech4-054) and a check rule in `scripts/validate_tools.py`; not in `contract-compatibility-checking`. `tech-ai-agent-engineering` withdrew A; `tech-delivery-practices-tooling` (the deciding agent) can live with B only; `tech-knowledge-engineering` prefers B and can also live with A. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-054 | (a) Reword now, as a template Proposal. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-055 | (a) R-45 is the decision; no separate confirmation. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-056 | (a) Add `issue-fault-warning` to `contract-compatibility-checking.yaml` and `openapi-specification-generation.yaml`, with the two edges at stage 3 and the new code. `pt-product-development` reads the DevOps output as advice: DevOps decides whether to roll back or keep a tooling version. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-057 | Draw the edge from `agent-action-observability` to `bss:subdomain/security-operations-incident-response`, as worded; clear the `open_note`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-058 | **Option B**: widen the existing Technical section 1 row (context map line 90) to both ways, adding "the check definitions of the approved requirements back"; `backup-and-recovery-practice` names the row and its open question 4 closes. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-059 | (a) One cross-domain contract for the late-notice row, `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`; the notice is an output fact and "what gives way" an input fact; no event ids. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-060 | As written in three parts. For part 3 the row label is the one given for tech4-073 link 3 (`tech-delivery-practices-tooling`'s condition, accepted by `tech-experimentation-innovation`): "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready". | ROUND-2-OUTCOME 2.1 | consent |
| tech4-061 | The observability tooling split, as worded: Monitoring tooling provision supplies all observability and monitoring tooling; Observability pattern adoption turns patterns into practices and points to a released version; retire `tech.undecided.observability-tooling-split`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-062 | **Option A**: refresh the rest and flag it. A stale entry is named as a finding in the pre-release report; no tool is made from it; delivery is not stopped unless an approved standard or a check the team adopted makes it blocking; the step never edits or deletes the entry (guarantee 5). | ROUND-2-OUTCOME 2.1 | consent |
| tech4-063 | (a) Widen `tech:capability/shared-model-fault-notification` with the command operation `issue-proposed-version-notice`. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-064 | (b) The rule stays in `reverse-engineer-existing-product` only, for now; the privacy policy may point to P-69 but does not restate it until the evidence row tech4-090 is answered. (a) is also acceptable to `tech-knowledge-engineering` provided it does not restate P-69. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-065 | Split the cases, as worded: stewardship moves to a role id; verification stays `human:<id>`. Condition from `mgmt-shared-operations` (Standards): the reworded guide 8 lines stay marked `Proposed` until Standards approves them with the CTO's agreement; `tech-knowledge-engineering` and `tech-architecture-standards` say guide 8 is not edited until then. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-067 | (a) The sandbox cap is a line of the Technical Team's operating budget, agreed by consensus with the budget; the figure is P-76's (tech4-075). `pt-finance` stands aside: the register named it by mistake (C49). | ROUND-2-OUTCOME 2.1 | consent |
| tech4-068 | (a) No: a readiness finding can never exist for a person declined at placement. If The Board treats it as P, the answer stands as input. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-069 | As worded: consumer `mgmt:operation/new-member-onboarding/read-onboarding-context`; proposed event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`. Both Management agents the item named have confirmed. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-070 | (a) Widen the existing two-way Product Team row (and its mirror) as worded; write the contract `advancement-transfer-pathways-to-membership-hiring-member-hand-over` and the event under tech4-069. `pt-management` agrees the mirror row. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-071 | Split into the two codes as worded (`tech.withdrawn.member-declined-move`; `tech.not-ready.hand-over-content-not-agreed-by-member`; retire `tech.undecided.member-does-not-agree-to-hand-over`), with `pt-management`'s addition to part 2: "...that is its own decision about its selection, taken by its consensus." The register notes the kind may be P. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-072 | As worded: the member, or the Mentor with the member's agreement, or the Talent pathway steward with the member's agreement may ask; no waiting period; new code `tech.declined.readiness-review-asker-not-entitled`. The "who" part may be R and the "when" part may be P; if so The Board's answer governs. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-073 | Links 2 and 3 as written (the row for link 3 is the one of tech4-060 part 3). **Link 1: option A**: widen the Product Team row "technology transfer support" to "technology transfer support; the method for a mandatory change, as help to meet it"; the Management row (Technical line 284) stays. | ROUND-2-OUTCOME 2.1 | consent |
| tech4-074 | Settled part: the four points of `tech-architecture-standards` are accepted by `tech-team-management` as written. (1) Architecture & Standards to Product Teams: open host service, a new table row. (2) Experimentation & Innovation and Architecture & Standards: the existing customer-supplier row (line 134) covers it; no new row. (3) Architecture & Standards to Delivery Practices & Tooling: the existing row (line 133) covers it; no new row. (4) Management Team (Workplace technology & support) to Architecture & Standards: add "and the Management Team, for corporate adoption" to row 1; the existing row (line 136) stays. | ROUND-3-OUTCOME (Partly settled) | partly settled |

### Product Team (34 items)

| Id | Agreed answer | Source | Result |
| --- | --- | --- | --- |
| pt4-037 | (a) Yes: selecting a Technical Team member is a hiring decision; an escalated selection returns to the team with the Management Team's input; no hand-over until the team reaches consensus (K-03, K-04); the member must also consent (C-29). | ROUND-2-OUTCOME 2.1 | consent |
| pt4-038 | `mgmt-strategy-governance`: `escalated-deadlock-resolution` consumes `escalation-withdrawn` and stops; a decision already handed back stands. `bss-coaching-advice`: nothing changes on the Business Support side. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-039 | New operation `pt:operation/responsibility-allocation/request-emergency-access`, as worded; event id confirmed by `mgmt-shared-operations`: `pt:event/responsibility-allocation/emergency-access-requested`. Business Support mirrors it with `bss:operation/responsibility-allocation/request-emergency-access` (`bss-team-management`, Proposal; the caller is The Board's to choose). | ROUND-2-OUTCOME 2.1 | consent |
| pt4-040 | (a) Responsibilities & TMLUs. The row stays as drawn (mgmt3-041); close Product Team domain map open question 9. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-041 | (a) A new query `read-fitting-recruiting-partners` in `pt:capability/member-selection-and-hiring` (`pt-management`'s preference; (b) in `vacancy-definition` is acceptable to `pt-management` and `pt-finance`), with `bss-people-enablement`'s wording change: the query reads the hand-back from `recruiting-partner-search.yaml`, which carries the fitting partners, the sourcing advice and both check results (vendor and privacy), each passed, not passed or not yet done. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-042 | (a) Yes: rows 100 and 112 together carry each subscription's end. Narrow `pt.undecided.subscription-change-handover-not-agreed` to a hand-over or transfer to another team; close domain map open question 10. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-043 | No new row; widen line 245 and line 277 in both teams' maps, as worded. `mgmt-finance-investor-relations` confirms that Revenue collection & billing operations treats a subscription's end as billing data and plan withdrawal as configuration. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-044 | (a) Yes, by its consensus, when the receivers are an existing Product Team; precondition for `product-handover`, as worded. `pt-management` adds: "Any member who moves with the product joins the receiving team only by that team's consensus on membership, which is a hiring decision (K-03, K-04)." `mgmt-strategy-governance` and `pt-product-evolution` note the kind may be P; `pt-product-evolution` says the same text then stands as the recommended option. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-045 | (a) Add the edge `product-retirement-execution` `triggers` `product-succession-and-retirement` carrying **both** props: `props.condition` from `mgmt-strategy-governance` and `props.basis: pt3-038 B, R-43` from `pt-product-evolution` (different keys; each accepts the other's). | ROUND-2-OUTCOME 2.1 | consent |
| pt4-046 | (a) Remove the edge `opportunity-management` `triggers` `service-request-intake`; keep `precedes` `contract-drafting` and the `outside-service-contracting` trigger; `pt-go-to-market` deletes row 95 of the Related capabilities table. See Apply notes for the Business Support graph check. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-047 | (a) Write the policy entry `pt:catalog/policy/launch-ready-means-minimum-lists-met` (`status: draft`) with P-51's two lists and the three `governed_by` edges. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-048 | **Option C**: split by policy. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-049 | (a) Cite P-37 by reference. `pt-finance`'s two files (a guarantee in `purchase-submission-for-payment`; a precondition in `profit-share-allocation`) with `mgmt-finance-investor-relations`' sentence for the booking and one change from it: a later invoice "is passed to Payables and booked as Period close decides (P-37 does not say where)", not "not charged to the product". | ROUND-2-OUTCOME 2.1 | consent |
| pt4-050 | (b) The effect travels with the advice request event; no new query. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-051 | (a) Design the request and adopt the proposed names, with one id correction from `pt-go-to-market`: the policy is `bss:catalog/policy/financial-advice-is-advisory`, not "financial-advisory-is-advisory". `pt-product-evolution`: drop "Proposed" from the contract's output row; `bss-financial-advisory` adds the two `consumes` entries. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-052 | (a) Add `pt:operation/product-purchasing/request-budget-and-limit-guidance`, optional, never a precondition of `check-purchase-fit`. `bss-procurement-advisory`: the receiving subdomain is Sourcing & purchasing advice, so the `consumes` entry is added on `bss:operation/budget-and-limit-guidance/check-fit-within-budget-and-limits` and the note "No operation for the team to make the request" is replaced. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-053 | Use the existing `pt.not-permitted.renewal-beyond-coordinator-authority`. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-054 | (a) Yes: a renegotiated contract or signed amendment that changes price, term, scope or terms is measured against the limits again as a new contract (P-31); candidate wording as written, with `bss-legal`'s and `pt-finance`'s points (signature routing again; above-limit route R-31; P-11 results on record again; a renewal on unchanged terms is not re-measured, R-37). If the steward treats it as P, this is the Proposal, with "no re-check" as the alternative. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-055 | Already settled: `pt.undecided.p-l-reading-handover-not-agreed` is retired in the Product Team `errors.md` (line 563). R-10 bears on `bss.undecided.p-l-view-readers` (C31). | ROUND-2-OUTCOME 2.2 | already settled |
| pt4-056 | (a) Retire `pt.undecided.credit-or-refund-against-pricing-limit` once the Management Team sets the upper dollar cap (K-18; P-31); no replacement. Wording: "once the Management Team sets the dollar cap (K-18; P-31)" (`pt-customer-experience`, `mgmt-finance-investor-relations`; `pt-finance` withdrew its round-1 phrase "once The Board sets"). | ROUND-2-OUTCOME 2.1 | consent |
| pt4-057 | (a) Add the branch `above-limit-credit-or-refund` at stage 4 of `pt:journey/service-credit-or-refund`, with the branched `uses` edge to `mgmt:capability/above-limit-price-decision`, as D-13 did for price. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-058 | (b) Billing integration holds the guarantee; Revenue collection & billing operations counts the 4 hours and raises the incident; Incident response gets no P-33 wording. Closes C38. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-059 | **Option A**: Backup and restore operation states P-53's method once, as a guarantee; Customer environment closure cites it and keeps its own confirmation (production deletion done, backup expiry date) as the record `product-retirement-execution` cites (`pt-product-evolution`'s request); the stage 5 gap clears; `pt.undecided.deletion-from-backups` retires in both contracts. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-060 | Placement as worded: the customer's own user accounts at setup are created in Customer environment and data migration (DevOps), under Business Support's security policy; Identity & access management covers only Durion people's access. Retire `pt.undecided.customer-access-on-environment-setup`. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-061 | Both records go on one widened row, Product engineering to Reusable frameworks & components, as worded. `tech-architecture-standards` confirms the receiving end; `tech-delivery-practices-tooling` stands aside. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-062 | (b) Widen row 134 and retire `pt.undecided.support-patterns-to-catalog-handover-not-agreed` (no replacement). | ROUND-2-OUTCOME 2.1 | consent |
| pt4-063 | Option (b) with the replacement code `pt.not-ready.publication-not-decided-by-team` and the second (licensing) row, as in round 1. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-064 | (a) Draw a two-way row, with **label A** (`pt-product-ontology`'s: "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing"); `tech-knowledge-engineering` is content with A, `pt-product-ontology` can live with B. Follow-up work as in the candidate wording. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-065 | **Option B**: `research-privacy-safeguards` (contract guarantee 4 and tool design) states P-52 for session recordings and masked notes and P-12 for other raw material, cited not set; `pt.undecided.research-records-retention-period` narrows to "a record kind neither P-12 nor P-52 covers"; `usability-testing` states P-52 with P-12 for other raw material. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-066 | (a) Draw the row in both maps with **label A** (`mgmt-strategy-governance`'s: "The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment; never the price or negotiation papers"); `pt-product-evolution` and `bss-legal` prefer A. Carried by a cross-domain contract on the Management side; Product Team context-map line 253 not changed. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-067 | **Answer given in round 2:** the same treatment as mgmt4-057 (b), one team-level row, as bss-064 decided. `pt-management` and `mgmt-strategy-governance` stand aside on the drawing (the cartographer's) and neither objects; `pt-management` could live with the same treatment; `tech-knowledge-engineering` asks that any generator change cover this row too. | ROUND-2-OUTCOME 2.4 | consent |
| pt4-069 | `bss-legal`'s condition is met (the team records its own choice of path in `record-agreed-roadmap`; Legal never chooses). Optional, from `pt-product-evolution` (Proposal): add to `record-prioritization-proposal` a conditional output "A request for compliant alternatives" to `bss:subdomain/regulatory-compliance-advisory`; it can also live with the row without it. | ROUND-2-OUTCOME 2.1 | consent |
| pt4-070 | **Answer given in round 2** by `pt-product-development` (Proposal): the sender is `pt:operation/architecture-and-framework-selection/request-standard-change` in `pt:capability/architecture-and-framework-selection`; kind `command`; callers `pt:role/product-engineer` and `pt:role/team-governance-liaison`; `ai_agent: with_person`; `on_behalf_of: required`; input "the need and the team's reasons" from `pt:subdomain/product-engineering`; output "a team's request for a standard, a revision or a retirement" to `tech:subdomain/technical-standards`, no personal data, no event (the receiver takes it as an input fact); no approval or consensus record is needed first; kept apart from `request-standards-exception`. | ROUND-2-OUTCOME 2.4 | consent |
| pt4-072 | (b) No new Product Team row: questions travel on the explained-P&L row (Business Support context map line 233) and the dispute row (line 268). | ROUND-2-OUTCOME 2.1 | consent |

## 2. Not settled here

| Id | What is not settled |
| --- | --- |
| tech4-074, pairs 1 to 6 | Only the four points of `tech-architecture-standards` are settled (table above). `tech-team-management`'s six Proposals for the pairs that do not touch Architecture & Standards wait for the domains named to agree, and no other agent has answered. They are: (1) Talent Development and Team Management, a partnership row (needs `tech-talent-development`); (2) Experimentation & Innovation and AI & Agent Engineering, a partnership row (needs `tech-experimentation-innovation` and `tech-ai-agent-engineering`); (3) Knowledge Engineering to Experimentation & Innovation, a customer-supplier row (needs `tech-knowledge-engineering` and `tech-experimentation-innovation`); (4) AI & Agent Engineering to Delivery Practices & Tooling, covered by the existing row (line 133), no new row; (5) Team Management and the Management Team, a customer-supplier row (needs `mgmt-human-resources` and `mgmt-strategy-governance`); (6) Business Support to Team Management, an open host service row (needs `bss-coaching-advice`, `bss-people-enablement` and `bss-financial-advisory`). The full proposals are in `ROUND-3-OUTCOME.md`. `tech-team-management` also stands aside on the three pairs that touch Architecture & Standards and are not among the four points; they belong to `tech-architecture-standards` with the domain at the other end. `context-map-cartographer` edits `domain-coupling.dot` only once the pairs are agreed. |
| pt4-068 | Not done. The Product Team's domain-coupling pairs: its named owner, `context-map-cartographer`, draws only what is decided, and `pt-management` and `mgmt-strategy-governance` stand aside; no owner answers. |
| Parked conflicts (19) | C2, C4, C10, C11, C15, C16, C19, C20, C23, C25, C26, C27, C29, C30, C34, C43, C45, C51 and C53 are parked in the domain-map open questions or the wording sweeps named in `ROUND-2-OUTCOME.md` section 3. C15 stays parked (whether P-15's "reason sent to Enterprise risk" also covers the merged line of bss4-057 needs a row from Service usage & demand reporting to Enterprise risk, and only The Board can say it applies). |
| C1 and C50 | Agreed in substance and sent to the steward as specification work (`ROUND-2-OUTCOME.md` section 3). Not a question for The Board. |
| The 5 items left open after round 2 | bss4-057, bss4-062, bss4-064, tech4-074 and pt4-068 (`ROUND-2-OUTCOME.md` section 4). Round 3 settled bss4-057, bss4-062 and bss4-064 (section 1 above), settled tech4-074 in part, and did not take pt4-068. C39, the conflict that was still contested, was also settled (Management table above). |
| mgmt4-059 | A Standards decision, not a team choice and not a question for The Board. It is taken by Management Team consensus with the CTO agent's agreement, after Business Support's security check and Compliance's check, as three separate decisions (the contract template, the error scheme, and the graph types). Until then each stays a Technical Team proposal. |
| Positivity IP (E-04) | The Board answered that it is currently undecided; see section 3. |
| Figures left to the first operating budget | The recommended options for P-01 (dollar figures), P-12 (the percentage) and P-37 (the reserve percentage) fix their figures at the first operating budget or the first audited accounts. Those figures are not set. |
| Evidence | E-01 (research notes) is added only after a licence check, E-02 (list of states and provinces) is parked, and E-03 (five hosts) is kept listed to be read in a later session. Nothing has been added or read yet. |

## 3. The Board's answers

The full text of each answer is in [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md): the section "Answers taken from the recommendations" (64 questions) and the table "Answers to the questions with no recommendation" (5 questions). The question wording is in [`CHOICES.md`](CHOICES.md).

### P: figures, periods and rules (42)

| No. | Ids | Answer |
| --- | --- | --- |
| P-01 Claims limit | mgmt4-061 | A. Percent now, dollars later (recommendation) |
| P-02 Risk areas | mgmt4-062 | A. From the risk register (recommendation) |
| P-03 Dollar cap | mgmt4-063 | A. A rule now (recommendation) |
| P-04 Investigator | mgmt4-064 | A. Compare two firms (recommendation) |
| P-05 Device wait | mgmt4-065 | A. 30 days (recommendation) |
| P-06 Late review | mgmt4-066 | A. Short extension (recommendation) |
| P-07 No-vote | mgmt4-067 | A. A short list (recommendation) |
| P-08 Leaver bonus | mgmt4-068 | A. Calendar days (recommendation) |
| P-09 Stalled | mgmt4-069 | A. At once, then timer (recommendation) |
| P-10 Weighty | mgmt4-070 | A. No test (P-28) (recommendation) |
| P-11 High-wage | mgmt4-071 | A. Decide later (recommendation) |
| P-12 Mgmt share | mgmt4-072 | A. Company-wide profit (recommendation) |
| P-13 Checks | bss4-067 | A. A list per type (recommendation) |
| P-14 Research | bss4-068 | A. Eight points (recommendation) |
| P-15 Quote table | bss4-069 | A. One fixed table (recommendation) |
| P-16 Shared use | bss4-070, C13 | A. Procurement's list (recommendation) |
| P-17 Month's fees | bss4-071, pt4-074, C6, C28 | A. Current monthly fee (recommendation) |
| P-18 Failed setup | bss4-072 | A. 30 days, retry to 90 (recommendation) |
| P-19 Card data | bss4-073 | A. Token, last four, type (recommendation) |
| P-20 TMLU record | bss4-074 | A. As the Management Team (recommendation) |
| P-21 Sandbox copy | bss4-075, C3, C42 | A. Yes, with conditions (recommendation) |
| P-22 Team risk | bss4-076 | A. One shared definition (recommendation) |
| P-23 Upkeep cap | tech4-075 | A. 10% of sandbox line (recommendation) |
| P-24 Retired | tech4-076 | A. A defined list (recommendation) |
| P-25 Research 20% | tech4-077 | A. Planned person-days (recommendation) |
| P-26 Seeded case | tech4-078 | A. Likely to cause harm (recommendation) |
| P-27 Feedback | tech4-079 | A. From collection (recommendation) |
| P-28 Legal hold | tech4-079 | A. Yes, it pauses (recommendation) |
| P-29 Decline | tech4-080 | A. Yes, it overrides (recommendation) |
| P-30 4 weeks | tech4-081 | A. Need for a mentor (recommendation) |
| P-31 Mentor | tech4-081 | A. Holds Mentor role (recommendation) |
| P-32 In training | tech4-081 | A. Open development plan (recommendation) |
| P-33 Versions | tech4-082 | A. Minor adds meaning (recommendation) |
| P-34 Persistent | pt4-075 | A. No separate test (recommendation) |
| P-35 Escalation | pt4-076 | A. Six items (recommendation) |
| P-36 New product | pt4-077 | A. Set per venture (recommendation) |
| P-37 Reserve | pt4-078 | A. Rule now, figure later (recommendation) |
| P-38 Hand-back | pt4-080 | A. Full list (recommendation) |
| P-39 Support | pt4-081 | A. Five plus one (recommendation) |
| P-40 Risk report | pt4-082 | A. As P-32 says (recommendation) |
| P-41 Contracts | pt4-083 | A. By terms, not value (recommendation) |
| P-42 Research use | pt4-084 | A. Consent and consensus (recommendation) |

### R: which role holds it (15)

| No. | Ids | Answer |
| --- | --- | --- |
| R-01 Acct hold | mgmt4-073 | A. Compliance officer (recommendation) |
| R-02 Complaint | mgmt4-074 | A. Management route (recommendation) |
| R-03 Transfer | mgmt4-075 | A. Membership steward (recommendation) |
| R-04 Review date | bss4-077 | A. The item's steward (recommendation) |
| R-05 Credit role | bss4-078 | A. No, remove the link (recommendation) |
| R-06 Break-glass | bss4-079, pt4-088 | A. TMLU record role asks (recommendation) |
| R-07 Tooling | tech4-085 | A. Agent methods engineer (recommendation) |
| R-08 Notice | tech4-086 | A. By task (recommendation) |
| R-09 Release | tech4-087 | A. Pipeline engineer (recommendation) |
| R-10 Researcher | tech4-088 | A. Add as contributor (recommendation) |
| R-11 Partnership | tech4-088, C48 | A. CTO (recommendation) |
| R-12 Escalation | pt4-085, tech4-089, tech4-041, C35 | A. Consensus facilitator (recommendation) |
| R-13 Hand-back | pt4-086 | A. Continuity steward (recommendation) |
| R-14 Budget role | pt4-087 | A. Team finance steward (recommendation) |
| R-15 Ontology | pt4-089 | A. Team consensus (recommendation) |

### E: research evidence (4)

| No. | Ids | Answer |
| --- | --- | --- |
| E-01 RAG notes | 26 rows (listed in CHOICES.md) | A. Add after licence check (recommendation) |
| E-02 States list | 7 rows (listed in CHOICES.md) | A. Park it (recommendation) |
| E-03 Hosts | mgmt4-076, mgmt4-077, mgmt4-079, bss4-093, pt4-091, pt4-096 | A. Keep listed, retry (recommendation) |
| E-04 Positivity | mgmt4-080 | Currently undecided. It stays an open question in the Management domain map. |

### C: confirmations and policy points (8)

| No. | Ids | Answer |
| --- | --- | --- |
| C-01 Terms | C7, C33, bss4-050, P-62, K-17 | A. P-62 rule stays (recommendation) |
| C-02 NDAs | C8, bss4-050 | A. Management signs (recommendation) |
| C-07 Stage 7 | bss4-062 | A. Stays, does not send (recommendation) |
| C-08 Envelope | C39, pt4-077 | A. Both, in two steps (recommendation) |
| C-03 Consent | C44, pt4-065 | Material plus 12 months (P-12). A consent record is kept 12 months longer than the research material it covers; P-52 follows P-12. |
| C-04 Profit | C32, P-49 | Advisory's definition. The product P&L's operating profit less a reserve share, with losses carried forward (Business Support Financial Advisory). |
| C-05 Masking | C3, C42, tech4-090 | Mask before hand-over. A privacy-policy rule is added: personal data is masked before any product material goes to a Technical Team sandbox or is used for reverse engineering. P-69 stands as well. The masking method is not named; it stays a policy item for Data Management & Security. |
| C-06 Hold records | C21, R-27 | The Records manager receives it. When the Records manager places the hold, the contract goes to Records management & retention, not Accounting & financial reporting. |

## 4. Counts

| What | Count |
| --- | --- |
| Team items settled by consent (rounds 2 and 3) | 113 |
| Team items already settled by an earlier decision | 3 (mgmt4-060, bss4-061, pt4-055) |
| Team items settled in part | 1 (tech4-074; its pairs 1 to 6 are not) |
| Team items not settled | 2 (pt4-068; mgmt4-059, which is a Standards decision) |
| Team items in all (119 in round 2) | 116 + 1 + 2 = 119 |
| Settled team items, Management Team | 25 (24 by consent, 1 already settled) |
| Settled team items, Business Support Team | 26 (25 by consent, 1 already settled) |
| Settled team items, Technical Team | 31 (31 by consent, 0 already settled) |
| Settled team items, Product Team | 34 (33 by consent, 1 already settled) |
| Conflict settled in round 3 | 1 (C39, confirmed as C-08) |
| Conflicts parked | 19 |
| Questions for The Board (`CHOICES.md`) | 69: 42 P, 15 R, 4 E, 8 C |
| Answered by accepting the recommendation | 64: 42 P, 15 R, 3 E (E-01 to E-03), 4 C (C-01, C-02, C-07, C-08) |
| Answered one by one | 5: C-03, C-04, C-05, C-06, E-04 |
| Of the 5, left undecided | 1: E-04, the Positivity IP |
