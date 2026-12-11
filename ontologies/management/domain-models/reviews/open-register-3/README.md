---
id: mgmt:domain-model/review/open-register-3
status: draft
owner: Management Team (Governance)
---

# Third open register: everything still unsettled, merged

This is the merge at the end of step 2 of the `settle-open-items` skill, run on 10 December 2026 under [`BRIEF.md`](BRIEF.md). It is the one list of every item still open after the second open register ([`../open-register-2/`](../open-register-2/README.md)) and its confirm-and-apply rounds, sorted by kind: S settled, W work, T team consensus, P policy content, R role question, E evidence, and D duplicate after this merge. This time the policy, role and evidence items are listed in full. It is built from the four team registers: [Management](register-management.md), [Business Support](register-business-support.md), [Technical](register-technical.md) and [Product Team](register-product-team.md). It lists and sorts; it settles nothing and invents nothing. Nothing here has been put to a team yet.

## How the merge was done

- 24 rows were found to repeat a row in another (or the same) register and were changed to kind **D**, with a note starting "duplicate of <kept id>" and the former kind. The row kept is the one in the register of the team whose agent the source names first; where that was unclear the Management row was kept, and where no Management row exists the row in the earlier register (Management, Business Support, Technical, Product Team) was kept. Dropped rows and the row each repeats: mgmt3-089 (kept mgmt3-076), bss3-033 (kept mgmt3-050), bss3-040 (kept mgmt3-054), bss3-066 (kept mgmt3-085), tech3-031 (kept mgmt3-035), tech3-033 (kept mgmt3-040), tech3-050 (kept mgmt3-085), tech3-051 (kept bss3-061), tech3-079 (kept tech3-007), pt3-012 (kept mgmt3-015), pt3-026 (kept bss3-032), pt3-029 (kept bss3-024), pt3-036 (kept bss3-027), pt3-050 (kept mgmt3-056), pt3-051 (kept mgmt3-075), pt3-052 (kept bss3-064), pt3-064 (kept bss3-067), pt3-071 (kept mgmt3-085), pt3-072 (kept mgmt3-076), pt3-073 (kept mgmt3-109), pt3-085 (kept bss3-086), pt3-089 (kept bss3-088), pt3-090 (kept bss3-084), pt3-091 (kept mgmt3-118). Ids never changed; the D rows stay in their registers.
- Two of the dropped rows are the repeats the Product Team register itself pointed to (pt3-051 repeats mgmt3-075, which carries mgmt2-073; pt3-072 repeats mgmt3-076, which carries mgmt2-074; mgmt3-089 says the same).
- Rows that look alike but are each team's own carry-through in its own files were not merged: the retests of competency questions, the TODO descriptions in the generated permission files, the update of each team's hand-kept domain-coupling diagram, the checks run after an apply, and each team's own `consumes` entries and contracts for an event another team emits (for example bss3-015 beside mgmt3-015).
- Rows that overlap only in part were not merged and are listed here so that the next steps can take them together: bss3-049 and pt3-054 (funding for products not yet profitable; pt3-054 also holds the profit definitions); pt3-067 and pt3-068 with mgmt3-075 (measures against the pricing and signature limits, beside the limit values); bss3-030 with mgmt3-056 (the gap waits on the confirmation); mgmt3-070 with pt3-063 (how often, and what, for the corporate bonus rules); mgmt3-072 with bss3-064 (weighty matters in the Management route, beside the persistent-deadlock criterion); mgmt3-088 with mgmt3-118 (the policy waits on the evidence); tech3-016 with mgmt3-040.
- Kinds were not changed except to D. The "Counts:" line at the foot of each register file is the compiler's own and was not edited, so it no longer matches; the counts below replace it.
- Owning agents are copied from each row; support agents named in a note (`research-librarian`, `context-map-cartographer`, the stewards) are not owners.

## Counts after de-duplication

Rows per kind per team (D rows are duplicates and are not items).

| Team register | S | W | T | P | R | E | Items (without D) | D | Rows |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Management Team | 11 | 13 | 40 | 24 | 22 | 7 | 117 | 1 | 118 |
| Business Support Team | 7 | 12 | 27 | 19 | 12 | 9 | 86 | 3 | 89 |
| Technical Team | 9 | 11 | 27 | 16 | 11 | 3 | 77 | 5 | 82 |
| Durion Product Team | 8 | 9 | 28 | 17 | 11 | 4 | 77 | 15 | 92 |
| **All teams** | **35** | **45** | **122** | **76** | **56** | **23** | **357** | 24 | 381 |


## Rows whose kind is in doubt

Kinds were checked against the brief's definitions; none was changed. These are the rows where a different kind may fit better, or where a cited decision may not settle the row. For each, the reason.

### T rows that may be P (a figure, period, list or rule text)

- tech3-046: asks for "the rule for resubmission" of a proposal Standards returned, and the source gives no options; a rule text, so possibly P.
- tech3-047: "the moment a proposal may be shown" is a rule with no options in the sources; possibly P.
- mgmt3-059: option (b) needs a set period, which the row itself calls policy content; the first half (discard or keep) is T and the period is P.
- mgmt3-064: whether a hire may be approved before conditions of employment are published is a rule of the hiring procedure; possibly P.
- mgmt3-062: whether purchase exceptions are evidence for reviewing the outside-buying limit is a rule on the content of a limit; possibly P.
- pt3-044: waits on `bss-data-management-security` and gives no options; the privacy check on personal data is rule text, so possibly P.
- pt3-040, pt3-041, pt3-042: each asks to confirm the narrowing of a Proposal code; the content behind them is already listed as P (pt3-069, pt3-070), so only the code wording is a T question.

### T rows that may be R (who holds the responsibility)

- pt3-038: ends by asking which role confirms a retirement's completion; pt3-083 holds that as R.
- pt3-030: waits on the R row for who decides renewals and exits (pt3-077); it may not be answerable until that row is.
- tech3-025: whether `tech:role/standards-proposer` leaves the roles of a stage is a role question inside a journey stage; T or R.
- mgmt3-031: asks whether a role is named at a stage; T (stage) or R.

### T rows that mix kinds or are not a team question as written

- mgmt3-048: four codes kept open by The Board, a code with no wording, and "who consumes `defence-direction`" (Q-050); the last is a question for The Board or an R.
- mgmt3-063: whether Standards approves three Technical Team proposals unchanged is a Management consensus with the CTO's agreement and a check by Business Support, not one team's design choice.
- mgmt3-030, mgmt3-031: notes say "Needs The Board", although journey-stage changes are T by the brief.
- pt3-043, pt3-046, pt3-047: each lists 14 to 17 doubtful codes with one question per code (retire, replace or keep); the brief says to split mixed items, and the notes say the kinds are on separate rows only where the source gives them. Should be split code by code before a round.
- pt3-045, pt3-048: stay open as contract questions or "wait on named agreements" with no options; they may belong to another row's answer rather than a round.
- bss3-026: the agent does not reword an agreed text, so the steward or The Board's confirmation decides; not a team question as written.
- tech3-041: names no agent and no source says what "the agreed move" is; the question cannot be put until its raiser is found.
- bss3-036: a T row asking for Legal's agreement to the C-26 item 3 edge, while pt3-003 (S) records that `bss-legal` agreed on 10 December 2026 and the edge replaced the `parallel_with`. One of the two is out of date; if pt3-003 is right, bss3-036 is S.

### S rows whose cited decision may not settle them

- mgmt3-009: cites D-05 for the two new operations, but says their events and rows are separate rows; the item is settled only as far as the operations.
- mgmt3-010: shows the row as agreed by Strategy & Governance in the second confirmation cycle from the context map, not from a decision file.
- bss3-006 and tech3-008: record that checks were run on 10 December 2026; that is a result of work (pt3-015 asks again for the Product Team's checks after later edits), not a decision.
- tech3-004: settled by the cartographer widening a label, which is a done change; the decision it rests on is Q-126.
- tech3-007: settled in the files by the Business Support capability, but the Technical domain map still words it as open (a stale-text W); tech3-079 was the repeat and is now D.
- pt3-008: the branches are settled, but who decides above the limit stays open (pt3-073 is D, repeating mgmt3-109).

## The items, by kind

Each list gives the row id, the item and the owning agents. For P, R and E the note says which agent should propose or what the research would answer. D rows are not listed. T rows that need other teams name them in the item. The full wording, source and options are in each team register.

### T: a team can settle by consensus (122)

**Management Team (40)**

- mgmt3-025: Does `mgmt:capability/aggregate-people-risk-reporting` stay at stage 5 of `mgmt:journey/mgmt-key-person-dependency` after D-04? (mgmt-human-resources; mgmt-team-management).
- mgmt3-026: Typed edge `board-reporting` precedes `escalated-deadlock-resolution`: draw it or not? (mgmt-strategy-governance).
- mgmt3-027: Typed edges `precedes` from `insurance-programme-management` and `risk-assessment-and-treatment` to `conditions-of-employment-publication` (only `relates_to` drawn). (mgmt-risk-compliance; mgmt-human-resources).
- mgmt3-028: Typed edge for Q-026: fraud investigation and `enterprise-risk-register`. (mgmt-finance-investor-relations; mgmt-risk-compliance).
- mgmt3-029: Typed edge between `team-purchase-payment` and `above-limit-purchase-decision`. (mgmt-finance-investor-relations; mgmt-strategy-governance).
- mgmt3-030: Stage 4 of `mgmt:journey/vendor-performance-issue` does not `uses` `corporate-vendor-management` or `shared-vendor-contract-ownership` though both now hand over contract facts there (C-19). (mgmt-shared-operations; mgmt-risk-compliance).
- mgmt3-031: Stage 6 of `mgmt:journey/workplace-leaver-recovery` does not name `mgmt:role/employment-and-separation-officer` (C-20). (mgmt-shared-operations; mgmt-human-resources).
- mgmt3-032: Stage 5 of `mgmt:journey/corporate-vendor-lifecycle` is not split by C-18's two deciders (the subdomain with the need and the Corporate buyer; Management Team consensus for a wider vendor). (mgmt-shared-operations).
- mgmt3-033: `relates_to` from the two Procurement capabilities to Disputes & claims, for the C-19 row. (mgmt-shared-operations; mgmt-risk-compliance).
- mgmt3-034: Optional gap on stage 6 of `service-agreement-lifecycle` for C-21 (fixed-term renewal). (mgmt-shared-operations).
- mgmt3-035: Optional `requires` edge from `mcp-tool-catalog-generation` to a Standards capability: `technical-standards-approval` (Shared Operations) or `standards-publication-and-versioning` (Technical)? (mgmt-shared-operations; tech-architecture-standards; tech-ai-agent-engineering).
- mgmt3-036: Does `service-standards-alignment` check an agreement realigned at once under C-22? (mgmt-shared-operations; tech-experimentation-innovation).
- mgmt3-037: Escalation with a vendor every product depends on has no rule (C-18 covers the corporation's other vendors). (mgmt-shared-operations; mgmt-risk-compliance).
- mgmt3-038: Record the agreement of `bss-data-management-security` to C-17 (two-person rule for privileged access) and C-20 (remote lock and wipe). (mgmt-shared-operations; bss-data-management-security).
- mgmt3-039: Record `mgmt-risk-compliance`'s agreement to the C-19 row (Procurement to Disputes & claims). (mgmt-risk-compliance; mgmt-shared-operations).
- mgmt3-040: Context-map row for C-16: 'what gives way back' to the Technical Team from Shared services management (receiver subdomain; also Technical line 290 sender conflict). (mgmt-shared-operations; tech-delivery-practices-tooling; context-map-cartographer).
- mgmt3-041: Context-map row for C-17: the break-glass request from the dependent team to Workplace technology & support. (mgmt-shared-operations; context-map-cartographer).
- mgmt3-042: Context-map row and event for the device-not-returned decision (Employment & separation). (mgmt-human-resources; mgmt-shared-operations).
- mgmt3-043: Context-map row for served papers: Governance corporate records to Disputes & claims (Q-047; code `served-papers-handover-not-agreed`). (mgmt-strategy-governance; mgmt-risk-compliance; context-map-cartographer).
- mgmt3-044: Code `mgmt.undecided.vendor-issue-to-claim-handover`: retire (C-19 said retire) or keep narrowed (still cited by `financial-fraud-investigation`)? (mgmt-risk-compliance; mgmt-shared-operations).
- mgmt3-045: Code `emergency-access-request-and-authorisation`: still cited by `product-cover-arrangement`; replace it, narrow it or retire it (C-17)? (mgmt-strategy-governance; mgmt-shared-operations).
- mgmt3-046: Code `continuity-input-link-not-agreed`: narrow (agent's recommendation) or retire, given three continuity-planning inputs still have no row. (mgmt-risk-compliance).
- mgmt3-047: Code `mgmt.undecided.credit-or-refund-above-pricing-limit`: how to word it after Q-093. (mgmt-finance-investor-relations; pt-customer-experience).
- mgmt3-048: The four codes The Board kept open in C-07, and codes with no wording for `mgmt.undecided.personal-stake-in-decision` (C-03, parked) and `defence-direction`. (mgmt-risk-compliance; mgmt-strategy-governance).
- mgmt3-049: Guarantee 12 of `tmlu-procedure-stewardship` (a copy is never taken as the original) has no error code. (mgmt-strategy-governance).
- mgmt3-050: Event format for one event with several emitters or consumers (Q-054); `condition-required-by-insurer-or-risk-position` keeps a `conditions-of-employment-publication` id prefix though neither emitter is in that capability. (mgmt-strategy-governance; mgmt-risk-compliance; tech-knowledge-engineering).
- mgmt3-051: Does 'risk insight back' go on the rows Standards to Enterprise risk, Enterprise risk and Procurement, and the new Accounting row? (mgmt-risk-compliance; context-map-cartographer).
- mgmt3-052: Does stage 6 of `mgmt:journey/capital-raise` still use `regulatory-filings-and-inspections`? (mgmt-risk-compliance; mgmt-finance-investor-relations).
- mgmt3-053: Confirm the old screening contract is marked `retired` (the programme has its own contract). (mgmt-risk-compliance).
- mgmt3-054: Does the Compliance to Marketing methods & training row get its own cross-domain contract, or keep citing the register's contract with Regulatory & compliance advisory? (mgmt-risk-compliance; bss-marketing-analytics-enablement).
- mgmt3-055: Due diligence support (Q-088): design an operation, guarantee and scenario for financial diligence on a counterparty, and decide whether the same capability answers a counterparty's diligence on Durion. (mgmt-finance-investor-relations).
- mgmt3-056: Second leg of Q-095: does a disputed figure that does not feed pay get corrected in Accounting & financial reporting? `mgmt-finance-investor-relations` has not confirmed. (mgmt-finance-investor-relations; pt-finance; bss-financial-advisory).
- mgmt3-057: Which operations record the withdrawal of a person selected by the Management Team itself, and does it reach `mgmt:subdomain/membership-hiring` (C-06 item 1)? (mgmt-team-management; mgmt-human-resources).
- mgmt3-058: The withdrawal event names one counterpart (`pt:`) but its output also carries `bss:`; Business Support's own hire has no cross-domain contract. (mgmt-human-resources; bss-team-management).
- mgmt3-059: What happens to an employment agreement or eligibility record already started for a person who withdraws. (mgmt-human-resources).
- mgmt3-060: Does `record-tmlu-agreed` read which version of the TMLU procedures was in force when the negotiation opened (Q-050 Proposal)? (mgmt-team-management).
- mgmt3-061: Do commitment matching, coverage review and departure handover read commitment facts from Member TMLU record keeping? (mgmt-team-management; mgmt-human-resources).
- mgmt3-062: Are purchase exceptions evidence for reviewing the outside-buying limit (mgmt2-058 covers prices only)? (mgmt-strategy-governance; pt-finance).
- mgmt3-063: Do the three Technical Team proposals go to Standards as drafted: (1) approve `_templates/contract.md` unchanged, (2) approve the error scheme unchanged, (3) approve the 11 node and 11 edge types without the `props` conventions? (mgmt-shared-operations; tech-knowledge-engineering; tech-architecture-standards).
- mgmt3-064: Can a hire be approved while no condition of employment is published? (mgmt-human-resources; mgmt-risk-compliance).

**Business Support Team (27)**

- bss3-020: `bss.undecided.service-level-without-service-agreement` (Q-111): retire or reword? A: retire. B: reword (a new meaning is needed; none given) (bss-service-management).
- bss3-021: Two typed edges from the guidance capability (`vendor-security-requirements-guidance` `precedes` `vendor-selection-guidance`; `parallel_with` `data-protection-impact-checks`) and the optional edge held by C-31: A: redraw from `vendor-security-requirements`. B: leave in the contract's Related capabilities only. C: drop (bss-procurement-advisory).
- bss3-022: Q-100 says to retire six vendor-check codes; only `bss.declined.vendor-check-result-not-accepted` is cited by nothing. A: retire that one only. B: take the citations out of the five and retire them (bss-procurement-advisory).
- bss3-023: Wording of the graph's mode reason for the vendor read capability (no source gives it) (bss-procurement-advisory).
- bss3-024: The signed-off vendor check result has no event id and no cross-domain contract (Product Team row, Vendor management advice, recruiting-partner capabilities). Which row and which contract carry it? Should the 'vendor security requirements' row also expose it? (bss-data-management-security).
- bss3-025: How the vendor check results travel on to the team that asked for a recruiting partner (`recruiting-partner-search` contract open question 3) (bss-people-enablement).
- bss3-026: C-31 item 2 agreed note says 'Stage 2 before stage 3'. A: keep as agreed (holds for `recruiting-partner-engagement`). B: reword to 'the search's stage before stage 3' so it holds in `recruiting-partner-sourcing-advice` too (bss-people-enablement).
- bss3-027: Hiring ended with nobody selected (Q-113): which end event, and what starts non-hire record retention? Waits on open question 8 of `pt:catalog/contract/member-selection-and-hiring` (bss-people-enablement).
- bss3-028: How the Business Support, Technical and Management Teams' own hiring requests screening or training (Q-112); the line 'Asking for screening or training is not an operation here' in `member-selection.yaml` depends on it (bss-people-enablement).
- bss3-029: Stage 5 gap of `bss:journey/pricing-advice` (what happens when the preferred price falls outside the limit). A: remove it because D-13's above-limit-price branch answers it. B: add a branch as in `pt:journey/price-and-plan-change`. C: keep (bss-financial-advisory).
- bss3-030: Stage 3 gap of `bss:journey/profit-participation-query` (correction request to Accounting & financial reporting) waits on Q-095's second leg: does `mgmt-finance-investor-relations` consent that a disputed figure that does not feed pay may be corrected in Accounting & financial reporting? A: yes. B: no (a narrowed Product Team code stays) (bss-financial-advisory).
- bss3-031: `bss:journey/credit-refund-financial-effect` has no stage for a credit or refund above the limit. A: add a branch as D-07 and D-13 did. B: leave (bss-financial-advisory).
- bss3-032: Cross-domain contract for the two new pricing rows (Q-089 a and b): one contract or two, and the event ids; a proposed product's advice has no event of its own (bss-financial-advisory).
- bss3-034: `bss.undecided.team-budget-handover-to-sourcing`: what of a team's budget passes to Sourcing & purchasing advice, when, and must the team agree (bss-financial-advisory).
- bss3-035: `bss.undecided.results-explanation-for-other-teams`: is product results explanation given to teams that are not Product Teams, and by which row? A: yes, draw a row. B: no (bss-financial-advisory).
- bss3-036: Legal's agreement to add `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` (C-26 item 3, Q-064). A: add the edge and Related capabilities row. B: leave (bss-legal).
- bss3-037: Which Management event carries the decision back to Legal's two operations (Q-107) (bss-legal).
- bss3-038: Whether `contract-drafting` changes for a research agreement (Q-084); once W-18 is drawn, may the inputs name Technology research & experiments as a requester? A: yes. B: no (bss-legal).
- bss3-039: Stage 6 gap of `bss:journey/compliant-path-design`: referral of a legal question only Compliance can settle (Q-046). A: add a referral to Compliance. B: leave (bss-legal).
- bss3-041: How Legal's explained constraints and the published privacy requirements reach Marketing methods & training (`bss.undecided.privacy-requirements-handover-message`, contract open question 1) (bss-marketing-analytics-enablement).
- bss3-042: The consensus-facilitation rows (Product Teams, Technical Team, own team, Management Team) have no cross-domain contract and no event: should they? (bss-coaching-advice).
- bss3-043: No operation records the Business Support Team's referral of a matter to The Board through Governance (the Product and Technical Teams have one, Q-087). Add one? (bss-team-management).
- bss3-044: `bss.undecided.own-team-risk-report-link-not-agreed`: does a row carry Business Support's own team risk report from Project management to Enterprise risk? (the Management code `mgmt.undecided.risk-report-link-not-agreed` is still cited by the Business Support contract) (bss-team-management).
- bss3-045: No cross-domain contract carries usage reports to the Business Support, Technical and Management Teams' Team budget & profit-share allocation; the event `usage-report` names the Product Team only. Optional `relates_to` edges from `team-usage-reporting` to those three subdomains. A: write contracts and edges. B: leave (bss-service-management).
- bss3-046: A first service agreement has no event; only a changed agreement reaches `propose-service-level`. Add an event? (bss-service-management).
- bss3-047: Should a contract request go through Service request intake (`pt-go-to-market` open question 3)? If yes, `service-request-intake.yaml` consumes `pt:event/opportunity-management/contract-request-and-deal-facts` (bss-service-management).
- bss3-048: Narrow `bss.undecided.confidential-service-use-in-usage-report` (Q-110, optional, 'the steward's choice'). A: narrow. B: keep (bss-service-management).

**Technical Team (27)**

- tech3-021: Stage 3 gap of `tech:journey/innovation-generalization-and-validation` (a willing Product Team's sandbox): keep or remove (tech-experimentation-innovation).
- tech3-022: Stage 2 gap of `tech:journey/research-partnership` (Q-084): remove now that the two rows are drawn, or keep (tech-experimentation-innovation).
- tech3-023: Stage 3 gap of `tech:journey/research-partnership` (Q-084): the wording, the stage roles and a `uses` edge to `mgmt:capability/strategic-partnership-planning` (tech-experimentation-innovation).
- tech3-024: Stage 8 gap of `tech:journey/ontology-method-development`: wording and any `uses` edge (tech-knowledge-engineering).
- tech3-025: Whether `tech:role/standards-proposer` leaves the roles of stage 3 of `tech:journey/mcp-generator-release`, and whether the stage name changes (tech-ai-agent-engineering, tech-architecture-standards).
- tech3-026: Stage 1 gaps of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement`: name `standards-proposal-drafting` as the intake (tech-architecture-standards).
- tech3-027: New stage in `tech:journey/unresolved-issue-escalation` for sending the matter to the board through Governance and recording the board's answer (tech-team-management).
- tech3-028: Edge from `monitoring-tooling-provision` to `bss:subdomain/security-operations-incident-response` (finding row of Q-085): draw a `relates_to` edge or not (tech-delivery-practices-tooling).
- tech3-029: Edge from `tech:capability/member-transfer-handover` to `pt:capability/member-exchange` (tech-talent-development).
- tech3-030: Edge from `transfer-candidate-availability` to `mgmt:capability/product-team-rebuilding` (C-29) (tech-talent-development).
- tech3-032: Context-map row that carries another team's request for a standard into Technical standards (Q-123) (tech-architecture-standards).
- tech3-034: Row for a validation run in a willing Product Team's sandbox (the item out, the outcome back) (tech-experimentation-innovation).
- tech3-035: Which capabilities of Reliability & observability practices besides `monitoring-tooling-provision` send findings on the Q-085 row (tech-delivery-practices-tooling).
- tech3-036: Row carrying the ontology rule correction method to a Product Team subdomain (and so an event for `ontology-rule-correction-method`) (tech-knowledge-engineering).
- tech3-037: Receiver subdomain, and source of the fact of the move, for the hand-over of a member moving to the Management Team (or a member exchange) (tech-talent-development).
- tech3-038: Cover and redeployment (Management journeys `product-cover-arrangement` and `collective-separation`): which code or rule covers them now that availability and hand-over codes retired (C-29) (tech-talent-development).
- tech3-039: Q-082 follow-on: contract for the row Automation & agent tooling to Security operations & incident response, and whether the referral output of `agent-tooling-fault-notification` becomes an `emits` event (tech-ai-agent-engineering).
- tech3-040: Whether a row or the event for `profit-share-allocation` already carries the allocation out (Technical map 'Bonus allocations (Out to the team', line 285), so allocation-hand-over-to-payroll-not-defined and open question 5 can close).
- tech3-041: `membership-change-handling`: 'no agreed move' (none named).
- tech3-042: `tech.undecided.catalog-refresh-stale-input-handling-not-defined`: narrow to stale permission entries, or retire (tech-ai-agent-engineering).
- tech3-043: `tech.undecided.migration-method-route-not-agreed`: narrow or retire (tech-experimentation-innovation).
- tech3-044: `tech.undecided.member-does-not-agree-to-hand-over`: narrow to 'the member does not agree with what is to be handed over, or has declined the move; what follows is not decided', keep, or retire (tech-talent-development).
- tech3-045: `tech.undecided.readiness-review-conduct-not-defined`: drop 'or the judgement is to be made by more than the Capability assessor', or keep as is (tech-talent-development).
- tech3-046: `tech.undecided.standard-proposal-resubmission-after-decline`: whether and how a proposal Standards returned is redrafted and submitted again (tech-knowledge-engineering).
- tech3-047: `standards-publication-and-guidance` precondition 2 (Q-004): the moment a standards proposal may be shown (tech-architecture-standards).
- tech3-048: Mode of the operation `record-standard-request` (AI-led, human-approved only because the tool check requires it): keep the mode or change it (tech-architecture-standards).
- tech3-049: `transfer-needs-selection-by-the-receiving-team` point 1 names two receiving teams: add a point for Product portfolio management's selection when it forms or rebuilds a team (C-29) (tech-talent-development).

**Durion Product Team (28)**

- pt3-019: Which Product Team code stands for "above the limit, awaiting Governance's decision" (replacing `bss.undecided.purchase-above-outside-buying-limit` in `product-purchasing.yaml`)? (pt-finance).
- pt3-020: Stage 6 of `pt:journey/price-and-plan-change`: drop `pt:role/delivery-engineer` and rename the stage "Hand-over of agreed prices and plans for configuration in central billing"? (pt-go-to-market).
- pt3-021: Optional Q-089 wording: narrow the `role` text of `operating-budget-planning` `relates_to` Pricing, budgeting & expense advisory to "expense, budget and funding advice" (pt-finance).
- pt3-022: Roadmap steward at stages that sit beside feedback (*Agreeing the product roadmap* stage 2; *Reviewing whether an improvement achieved its aim* stage 3): change the `uses` or the stage wording? (pt-customer-experience; pt-product-evolution).
- pt3-023: Q-140 `list-feedback`: restore the Roadmap steward's read of the feedback output, or keep it removed? (pt-customer-experience).
- pt3-024: Q-140: may `pt:role/business-analyst` read the body of feedback for an improvement review (`list-feedback`)? (pt-customer-experience; pt-go-to-market; pt-product-evolution).
- pt3-025: Q-093: which operation sends the above-limit credit or refund request to Governance, and which event carries Governance's answer? (pt-customer-experience).
- pt3-027: Q-089 (b): is Revenue expectation forecasting's calculation on an unagreed pricing option part of the advice request, and does it need approval? (pt-go-to-market; bss-financial-advisory).
- pt3-028: Q-032: relink the Compliance contract or split it (trade classification and screening) (mgmt-risk-compliance; pt-go-to-market).
- pt3-030: The `vendor-renewal-decision-route` Proposal (`pt.undecided.vendor-renewal-decision-route`) and the unconsumed renewal half of `renewal-and-exit-advice` (pt-finance).
- pt3-031: Add "the decision back" to Product Team context-map line 264 (above-limit purchase row)? (pt-finance; mgmt-strategy-governance).
- pt3-032: Context-map row Purchasing & outside services to DevOps, "the decision to leave the vendor" (C-26) (pt-product-development; pt-finance).
- pt3-033: Q-057 optional input row on `architecture-and-framework-selection` (ADR links from Domain modeling & context mapping) (pt-product-development).
- pt3-034: Q-126: does validation in a Product Team sandbox (Experimentation & Innovation 14) change `sandbox-environment-provisioning`? (pt-product-development).
- pt3-035: Remaining Management events into Membership & hiring (`hiring-procedures-published`, `roles-and-rates-published`, `conditions-published`) have no consumer (pt-management).
- pt3-037: Closure of a declared emergency has no event id (pt-customer-experience).
- pt3-038: Q-139: does the team also agree a product retirement's completion by consensus, and until the Product succession & continuity to Product portfolio management row is used, how does the completion report reach Portfolio? (pt-product-evolution).
- pt3-039: Q-052: what is handed back from cover and by whom, and a hand-over to a buyer outside Durion (pt-product-evolution).
- pt3-040: Proposal `pt.undecided.succession-case-team-agreement` (submit on the team's consensus) (pt-product-evolution).
- pt3-041: Proposal `pt.undecided.innovation-sharing-prior-steps`, narrowed to "whether an innovation must be recorded as Durion IP before it is shared" (pt-product-evolution).
- pt3-042: Proposal `pt.undecided.local-innovation-trial-decision-undefined`, narrowed to what bounds "small scale" (pt-product-evolution).
- pt3-043: `pt.undecided.approver-of-meaning-not-defined` and the other doubtful Product Ontology codes (15 stay open) (pt-product-ontology).
- pt3-044: `personal-data-in-rule-review-evidence`: what privacy check applies to personal data in rule-review evidence (pt-product-ontology).
- pt3-045: `ontology-bundle-setup` open questions 2 and 4 to 7, and `rule-classification-and-state-modeling` open questions 3, 5, 6 ("specification & contract templates" half) and 7 (pt-product-ontology).
- pt3-046: Q-130 doubtful codes of `pt-customer-experience` (17 stay open; Q-093 does not retire `credit-or-refund-against-pricing-limit`) (pt-customer-experience).
- pt3-047: Q-130 doubtful codes of `pt-product-development` (14 stay open, among them `delivery-risk-content` and `agent-risk-report-content`) (pt-product-development).
- pt3-048: Proposals waiting on named agreements: `subscription-change-handover-not-agreed`, `subscription-change-outside-plan-rules`, `billing-and-revenue-data-source-undefined`, `launch-handover-not-agreed` (pt-go-to-market).
- pt3-049: `pt.undecided.profit-share-split-revision`: what is recorded for an allocation already in a pay run (pt-finance; mgmt-human-resources).

### P: policy content (The Board sets it) (76)

**Management Team (24)**

- mgmt3-065: What qualifies an outside investigator in `controller-fraud-outside-investigation`. (mgmt-risk-compliance). Note: Propose: mgmt-risk-compliance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-066: The form in which the risk appetite is stated. (mgmt-risk-compliance). Note: Propose: mgmt-risk-compliance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-067: What a binding emergency decision may cover beyond its duration. (mgmt-risk-compliance). Note: Propose: mgmt-risk-compliance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-068: Delegated limits and the line for a material matter in claims and penalties. (mgmt-risk-compliance). Note: Propose: mgmt-risk-compliance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-069: What the standard software bundle holds. (mgmt-shared-operations). Note: Propose: mgmt-shared-operations (a Proposal, labelled as such); The Board sets the content.
- mgmt3-070: How often the corporate bonus rules are reviewed. (mgmt-strategy-governance). Note: Propose: mgmt-strategy-governance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-071: Whether a member's own TMLU is a personal stake (the content of Governance's conflict-of-interest rule; the code `personal-stake-in-decision` stays under C-03). (mgmt-strategy-governance). Note: Propose: mgmt-strategy-governance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-072: Which matters are 'weighty enough' in the Management Team's own-deadlock route (open question 1). (mgmt-team-management). Note: Propose: mgmt-team-management (a Proposal, labelled as such); The Board sets the content.
- mgmt3-073: Retention period of a Management TMLU record. (mgmt-team-management). Note: Propose: mgmt-team-management (a Proposal, labelled as such); The Board sets the content.
- mgmt3-074: Figure for an optional cap on an unattended first fee. (mgmt-shared-operations). Note: Propose: mgmt-shared-operations (a Proposal, labelled as such); The Board sets the content.
- mgmt3-075: Values of the delegated limits: team pricing, outside buying, delegated signature (includes the outside-buying limit value). (mgmt-strategy-governance). Note: Propose: mgmt-strategy-governance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-076: Cycle, timing and content of a team's risk report, and what follows a report that does not come. (mgmt-risk-compliance). Note: Propose: mgmt-risk-compliance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-077: Set time before a paid-but-not-resumed customer becomes an incident, and the period after which a stopped subscription ends. (mgmt-finance-investor-relations). Note: Propose: mgmt-finance-investor-relations (a Proposal, labelled as such); The Board sets the content.
- mgmt3-078: Periods and amounts at a product's wind-down. (mgmt-finance-investor-relations). Note: Propose: mgmt-finance-investor-relations (a Proposal, labelled as such); The Board sets the content.
- mgmt3-079: Threshold between routine spending and larger items that need the board. (mgmt-shared-operations). Note: Propose: mgmt-shared-operations (a Proposal, labelled as such); The Board sets the content.
- mgmt3-080: Scope of standing aside in decision conflict handling. (mgmt-team-management). Note: Propose: mgmt-team-management (a Proposal, labelled as such); The Board sets the content.
- mgmt3-081: Whether pay adjustment bands apply in high-wage areas of the US (open question 4; to be decided once Durion has products). (mgmt-human-resources). Note: Propose: mgmt-human-resources (a Proposal, labelled as such); The Board sets the content.
- mgmt3-082: How the Management Team's share of corporate profits is set (open question 5, first half; tabled). (mgmt-strategy-governance). Note: Propose: mgmt-strategy-governance (a Proposal, labelled as such); The Board sets the content.
- mgmt3-083: Retention periods and privacy rules for check results and verification records (store and schedule are settled by Human Resources 9). (mgmt-human-resources). Note: Propose: mgmt-human-resources (a Proposal, labelled as such); The Board sets the content.
- mgmt3-084: Size threshold for a reported group in people-risk aggregation (`mgmt.undecided.people-risk-aggregation-level`, Q-044). (mgmt-human-resources). Note: Propose: `mgmt-human-resources`.
- mgmt3-085: Retention of a copy of a TMLU original (Q-033). (mgmt-team-management). Note: Propose: `mgmt-team-management`, with Records management & retention.
- mgmt3-086: When a device counts as not returned (Q-074). (mgmt-shared-operations). Note: Propose: `mgmt-shared-operations`.
- mgmt3-087: Length of a service agreement's fixed term (Q-076, C-21). (mgmt-shared-operations). Note: Propose: `mgmt-shared-operations`.
- mgmt3-088: Policy of recovering a bonus already paid (after the law is known) (Q-130). (mgmt-human-resources). Note: Propose: `mgmt-human-resources`, once the evidence row below is answered.

**Business Support Team (19)**

- bss3-049: Envelope and funding for products not yet profitable (funding-and-phasing options) (bss-financial-advisory). Note: Policy content. The Board sets it; `bss-financial-advisory` may propose a figure or list, labelled a Proposal.
- bss3-050: Length of the notice period for a retired method (Marketing 4) (bss-marketing-analytics-enablement). Note: Policy content. The Board sets it; `bss-marketing-analytics-enablement` may propose a figure or list, labelled a Proposal.
- bss3-051: The scheduled review point for a method, template or training offer (bss-marketing-analytics-enablement). Note: Policy content. The Board sets it; `bss-marketing-analytics-enablement` may propose a figure or list, labelled a Proposal.
- bss3-052: How often feedback is reviewed and how long it is kept (bss-people-enablement). Note: Policy content. The Board sets it; `bss-people-enablement` may propose a figure or list, labelled a Proposal.
- bss3-053: Limits within which Business Support buys outside help and an outside training programme (bss-people-enablement, bss-service-management). Note: Policy content. The Board sets it; `bss-people-enablement` may propose a figure or list, labelled a Proposal.
- bss3-054: Values missing for Procurement Advisory 3 and 4 (bss-procurement-advisory). Note: Policy content. The Board sets it; `bss-procurement-advisory` may propose a figure or list, labelled a Proposal.
- bss3-055: The short fixed set of quote elements (Procurement Advisory 1) (bss-procurement-advisory). Note: Policy content. The Board sets it; `bss-procurement-advisory` may propose a figure or list, labelled a Proposal.
- bss3-056: Which commitment facts beyond capacity and availability count (bss-team-management). Note: Policy content. The Board sets it; `bss-team-management` may propose a figure or list, labelled a Proposal.
- bss3-057: Period meant by 'promptly' in the leaver signal and revocation text (bss-data-management-security). Note: Policy content. The Board sets it; `bss-data-management-security` may propose a figure or list, labelled a Proposal.
- bss3-058: Which results apply on the route of a team's own vendor contract (Signature routing open question 9) (bss-legal). Note: Policy content. The Board sets it; `bss-legal` may propose a figure or list, labelled a Proposal.
- bss3-059: Retention length of the research and assessment repository (conflict 24) (bss-data-management-security). Note: Policy content. The Board sets it; `bss-data-management-security` may propose a figure or list, labelled a Proposal.
- bss3-060: Whether a vendor that receives no personal or restricted data needs a check, and whether a renewal needs a re-check (`bss.undecided.vendor-check-required`, Q-101, Q-067) (bss-data-management-security). Note: Not in the 111 of open question 13 yet; `bss-people-enablement` asks to park it there if `bss-data-management-security` agrees. Proposal from `bss-data-management-security` (Security policy & risk).
- bss3-061: When a fault counts as security-relevant (Q-082) (bss-data-management-security). Note: Proposal from `bss-data-management-security`.
- bss3-062: How counts that could point to one person in a small team are shown in a usage report (Q-110; Data Management & Security 18; `bss.undecided.confidential-service-use-in-usage-report`) (bss-service-management). Note: Proposal from `bss-data-management-security` (data classification).
- bss3-063: Whether a privacy check is required before a pattern is shared inside Business Support (Q-102) (bss-coaching-advice). Note: Policy content for Privacy & data protection; Proposal from `bss-data-management-security`.
- bss3-064: A persistent-deadlock criterion for consensus facilitation (Q-045) (bss-coaching-advice). Note: Governance holds it with Coaching & Advice; Proposal from `bss-coaching-advice`.
- bss3-065: When retention of non-hire applicant records starts, and for how long (`bss.undecided.candidate-record-retention-period`) (bss-people-enablement). Note: Proposal from `bss-data-management-security` (Records management & retention). The legal side is E.
- bss3-067: Content of corporate personnel and budget procedures (`bss.undecided.corporate-budget-procedures-not-defined`) (bss-financial-advisory). Note: Proposal from `bss-financial-advisory`.
- bss3-068: How a service credit or refund enters the amount of profit participation (`bss.undecided.credit-and-refund-effect-on-profit-participation`) (bss-financial-advisory). Note: A rule text. Proposal from `bss-financial-advisory`; the Product Team's measure of the limit (Q-130) is `pt-finance`'s.

**Technical Team (16)**

- tech3-052: How personal data is kept out of drafts made from existing product artifacts (`tech.undecided.artifact-personal-data-handling-not-defined`) (tech-knowledge-engineering). Note: Propose: `bss-data-management-security`.
- tech3-053: Which contexts count as 'beyond an item's origin' and how many must be tried (`tech.undecided.validation-contexts-not-defined`) (tech-experimentation-innovation). Note: Propose: `tech-experimentation-innovation`. Possible overlap with tech3 'number of teams beyond the origin' (second-register tech2-071, `tech-ai-agent-engineering`); the sources do not say.
- tech3-054: What restriction a 'restricted store' carries for a retired sandbox's records, and the sandbox record retention periods (`sandbox-upkeep` open questions 2 to 6) [tech2-046] (tech-experimentation-innovation). Note: Propose: `bss-data-management-security` (Records management & retention and security policy).
- tech3-055: Who may read member feedback, whether it is held with the findings, and for how long (Learning effectiveness review) [tech2-057] (tech-talent-development). Note: Propose: `bss-people-enablement` with `tech-talent-development`.
- tech3-056: Limit or waiting period before a further ask to place a person the Technical Team has declined [tech2-067] (tech-team-management, tech-talent-development). Note: Propose: `tech-team-management`. The rule that a further ask must state what changed is settled (leftovers L2); only the limit or period is open.
- tech3-057: How long decline records are kept (Records management & retention) [tech2-068] (tech-talent-development, tech-team-management). Note: Propose: `bss-data-management-security` (Records management & retention).
- tech3-058: E&I 12: the size of the reserved share (and so `tech.undecided.topic-selection-outside-agreed-agenda`) [tech2-069] (tech-experimentation-innovation). Note: Propose: `tech-experimentation-innovation`.
- tech3-059: E&I 1: upkeep limits for a sandbox (`sandbox-upkeep-limits-not-set`) [tech2-070] (tech-experimentation-innovation). Note: Propose: `tech-experimentation-innovation`.
- tech3-060: AAE 11: the number of teams that counts as use beyond the origin (also the 'enough use' measure of `tech.undecided.method-tooling-selection-not-defined`, if the two are the same) [tech2-071] (tech-ai-agent-engineering). Note: Propose: `tech-ai-agent-engineering`.
- tech3-061: AAE 9: what Business Support's policy allows into a sandbox (`tech.undecided.sandbox-data-rules-not-stated`) [tech2-072] (tech-ai-agent-engineering, tech-experimentation-innovation). Note: Propose: `bss-data-management-security`.
- tech3-062: AAE 3: no approved permission-mapping standard, so the test in MCP tool catalog generation cannot run [tech2-073] (tech-ai-agent-engineering). Note: Propose: `tech-architecture-standards` (the Technical Team proposes, Standards approves).
- tech3-063: TD 3: the set period after which a readiness finding lapses [tech2-074] (tech-talent-development). Note: Propose: `tech-talent-development`.
- tech3-064: TD 6: the team's measure of enough mentors or of persistence [tech2-075] (tech-talent-development). Note: Propose: `tech-talent-development`.
- tech3-065: TD 8: the limit for paid training [tech2-076] (tech-talent-development). Note: Propose: `tech-talent-development` with `bss-procurement-advisory` (the budget line).
- tech3-066: KE 12: the measure of what a technology transfer must preserve [tech2-077] (tech-knowledge-engineering). Note: Propose: `tech-knowledge-engineering`.
- tech3-067: AAE 10: the ambiguity-detection criteria and how the missed-ambiguity test is run [tech2-078] (tech-ai-agent-engineering). Note: Propose: `tech-ai-agent-engineering`.

**Durion Product Team (17)**

- pt3-053: Hiring and transfer procedures, including selecting a member from the Technical Team (domain map open question 3) (pt-management). Note: Content, set by The Board. Proposal by `pt-management` with `tech-talent-development`.
- pt3-054: Profit definitions: distributable profit, cost allocation, losses and reserves, funding for products not yet profitable (domain map open question 4) (pt-finance). Note: Content, set by The Board. Proposal by `pt-finance` with `bss-financial-advisory` and `mgmt-finance-investor-relations`. Partly answered (Financial Advisory 2 and 10).
- pt3-055: The team constitution (domain map open question 6) (pt-management). Note: Content, set by The Board. Proposal by `pt-management`.
- pt3-056: What "ready" means in full for a launch (support and sales readiness) (pt-go-to-market). Note: Content; proposal by `pt-go-to-market` with `pt-customer-experience`.
- pt3-057: Retention periods for usability and research session material, the safeguards and what counts as masked data (pt-customer-experience). Note: Figures and rule text; proposal by `pt-customer-experience` with `bss-data-management-security`.
- pt3-058: Evidence of disposal, method and periods for disposing of product records (pt-product-evolution). Note: Figures and rule text; proposal by `pt-product-evolution` with `bss-data-management-security`.
- pt3-059: Length of the on-call and access overlap in a hand-over (when the transfer overlap ends) (pt-product-development). Note: Figure; proposal by `pt-product-development`.
- pt3-060: Form of a measurable intended result (pt-product-evolution). Note: Rule text; proposal by `pt-product-evolution`.
- pt3-061: Incubation and failure criteria (domain map open question 5) (pt-finance; pt-product-evolution). Note: Content; proposal by `pt-product-evolution` with `mgmt-strategy-governance`.
- pt3-062: Safeguard text for customer discovery research (pt-customer-experience). Note: Rule text; proposal by `pt-customer-experience`.
- pt3-063: Content of the corporate bonus rules (pt-finance). Note: Content; proposal by `pt-finance` with `mgmt-human-resources`.
- pt3-065: Form of practitioner consent and any rule for incentives to practitioners (pt-product-ontology). Note: Rule text; proposal by `pt-product-ontology` with `bss-legal`.
- pt3-066: `rule-review-selection-not-defined`: how rules are selected for review (pt-product-ontology). Note: Rule text; proposal by `pt-product-ontology`.
- pt3-067: `contract-measure-against-signature-limit` and `negotiated-term-against-pricing-limit` (measures) (pt-go-to-market). Note: Figures; proposal by `pt-go-to-market`.
- pt3-068: `pt.undecided.credit-or-refund-against-pricing-limit`: the measure of a credit or refund against the pricing limit (pt-customer-experience). Note: Figure; proposal by `pt-customer-experience` with `pt-go-to-market`.
- pt3-069: Whether recording an innovation as Durion IP must come before sharing it (pt-product-evolution). Note: Rule text, Product portfolio management's; proposal by `pt-product-evolution`.
- pt3-070: What bounds "small scale" in a local innovation trial (pt-product-evolution). Note: Figure or rule text; proposal by `pt-product-evolution`.

### R: role questions (56)

**Management Team (22)**

- mgmt3-090: Separate release role for payments (`issue-payment-run-release` names `financial-controller` only as a candidate caller). (mgmt-finance-investor-relations). Note: Propose the role: `mgmt-finance-investor-relations`. Candidate in `role-map.md`: `mgmt:role/financial-controller`.
- mgmt3-091: Which role instructs financing counsel (also open question 7, open question 11 L5 and mgmt-111). Governance never instructs it. (mgmt-finance-investor-relations). Note: Propose the role: `mgmt-finance-investor-relations`. Candidate: `mgmt:role/treasurer` (stands in as graph owner of `financing-counsel-instruction`, Confirmations point 22).
- mgmt3-092: Role in Enterprise risk that declares and closes an emergency. (mgmt-risk-compliance). Note: Propose the role: `mgmt-risk-compliance`. Candidate: `mgmt:role/enterprise-risk-officer` (not named by a source for this).
- mgmt3-093: Approver role of changes to payroll, finance or billing access. (mgmt-shared-operations). Note: Propose the role: `mgmt-shared-operations`. No role id exists; `mgmt-081` names Identity & access management.
- mgmt3-094: Who reads a Management TMLU record. (mgmt-team-management). Note: Propose the role: `mgmt-team-management`. Candidate: `mgmt:role/management-responsibilities-steward` (owner of the record-keeping capability).
- mgmt3-095: 'Disputes and claims lead' role (relabel or add). (mgmt-risk-compliance). Note: Propose the role: `mgmt-risk-compliance`. Candidate: `mgmt:role/disputes-and-claims-coordinator` (relabel or add).
- mgmt3-096: Outside-counsel role id. (mgmt-finance-investor-relations). Note: Propose the role: `mgmt-finance-investor-relations`.
- mgmt3-097: CEO as owner of `escalated-deadlock-resolution`. (mgmt-strategy-governance). Note: Propose the role: `mgmt-strategy-governance`. Candidate: `mgmt:role/chief-executive-officer`.
- mgmt3-098: Deciding role for corrective outcomes. (mgmt-human-resources). Note: Propose the role: `mgmt-human-resources`.
- mgmt3-099: Who records a Standards consensus decision. (mgmt-shared-operations). Note: Propose the role: `mgmt-shared-operations`. Candidate: `mgmt:role/standards-steward`.
- mgmt3-100: Who agrees the Management Team's share of corporate profits (open question 5, second half). (mgmt-strategy-governance). Note: Propose the role: `mgmt-strategy-governance`.
- mgmt3-101: Who in a team takes a member's resignation (open question 7). (mgmt-human-resources). Note: Propose the role: `mgmt-human-resources`.
- mgmt3-102: How a complaint passes from intake to investigation: who (open question 7). (mgmt-human-resources). Note: Propose the role: `mgmt-human-resources`.
- mgmt3-103: Who in a team asks Standards for an exception, reports its AI agents' risk and takes model-provider notices (open question 7). (mgmt-shared-operations). Note: Propose the role: `mgmt-shared-operations`.
- mgmt3-104: Who carries out a legal hold on records a team holds, and who approves `record-preservation-instruction` (open question 7; the caller `financial-controller` is only a candidate and may be implicated). (mgmt-shared-operations). Note: Propose the role: `mgmt-shared-operations`. Also `mgmt-finance-investor-relations`.
- mgmt3-105: Who feeds adoptions into the Technical Team's register (open question 7). (mgmt-shared-operations). Note: Propose the role: `mgmt-shared-operations`.
- mgmt3-106: Roles of the hold check after stage 4 and of the Technical certification stage of the leaver journey. (mgmt-human-resources). Note: Propose the role: `mgmt-human-resources`.
- mgmt3-107: Accountable role (`owned_by`) of `mgmt:capability/team-risk-reporting` (Q-083); the tool design names the work coordinator as caller only. (mgmt-team-management). Note: Propose: `mgmt-team-management`. Candidate named in the source: work coordinator (not a Management role id).
- mgmt3-108: Accountable role (`owned_by`) of `mgmt:capability/above-limit-purchase-decision` (Q-024); the graph shows none. (mgmt-strategy-governance). Note: Propose: `mgmt-strategy-governance`; candidates named: CEO and corporate secretary (`mgmt:role/corporate-secretary`).
- mgmt3-109: The Governance role that decides an above-limit purchase and an above-limit price, at stage 4 of `pt:journey/product-purchase-to-payment` and `pt:journey/price-and-plan-change` (no role variant, D-07, D-13). (mgmt-strategy-governance; pt-finance; pt-go-to-market). Note: Propose: `mgmt-strategy-governance`. `pt-finance` named the CEO and the corporate secretary; `above-limit-price-decision` is owned by `mgmt:role/chief-executive-officer`.
- mgmt3-110: Roles for the two-person rule (Q-070, C-17). (mgmt-shared-operations). Note: Propose: `mgmt-shared-operations`; the tool design's callers are candidates only.
- mgmt3-111: Who sets the base pay of a successor CEO or CTO role (Q-019). (mgmt-human-resources). Note: Propose: `mgmt-human-resources`. The board appoints the successor (open-register-2 Board answer 1 follow-up); who sets pay is unknown.

**Business Support Team (12)**

- bss3-069: Approver role of `issue-profit-participation` (bss-financial-advisory). Note: `bss-financial-advisory` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-070: Which role holds the Contract support role on Governance's list of who signs within the limit, and which role buys outside counsel (Q-105); candidate `bss:role/delegated-contract-signatory` (bss-legal). Note: `bss-legal` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-071: Who signs financing documents (bss-legal). Note: `bss-legal` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-072: Who marks a method, template or training offer to retire (bss-marketing-analytics-enablement). Note: `bss-marketing-analytics-enablement` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-073: Which role holds Self-management coach, Regulatory advisor and Work coordinator in a service shortfall (bss-service-management). Note: `bss-service-management` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-074: Accountable role for service level performance reporting (bss-service-management). Note: `bss-service-management` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-075: Role named at stage 6 of lawsuit defence (bss-legal). Note: `bss-legal` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-076: Which roles hold the on-call rotation for out-of-hours security response (bss-data-management-security). Note: `bss-data-management-security` proposes the role from `ontologies/business-support/domain-models/role-map.md`; none is agreed.
- bss3-077: Which role marks a provisional service level agreed, and which roles of the Technical, Management and Business Support Teams read usage reports (bss-service-management). Note: `bss-service-management` proposes; Technical, Management and Business Support agents say which of their roles read.
- bss3-078: Who may read the product P&L view outside Financial Advisory, a team included (`bss.undecided.p-l-view-readers`) (bss-financial-advisory). Note: `bss-financial-advisory` proposes.
- bss3-079: Who signs off a vendor check in Security policy & risk (bss-procurement-advisory). Note: `bss-data-management-security` proposes.
- bss3-080: Who holds the Business Support TMLU record keeper and consensus steward roles (bss-team-management). Note: `bss-team-management` proposes from the role map.

**Technical Team (11)**

- tech3-068: Role at stage 3 of `delivery-tooling-fault-response`: `innovation-disseminator` or `observability-tooling-engineer` [tech2-003] (tech-delivery-practices-tooling). Note: Propose: `tech-delivery-practices-tooling`. Candidates named in the source: `innovation-disseminator`, `observability-tooling-engineer`.
- tech3-069: Roles of stages inserted without roles: `off-boarding-automation-release` stages 5, 6 and 8; the new stage in `mgmt:journey/certification-and-external-audit`; stage 3 of `architecture-decision-recording` [tech2-026] (tech-ai-agent-engineering, tech-architecture-standards). Note: Propose: `tech-ai-agent-engineering`.
- tech3-070: Whether the Technology researcher is named at stage 5 of `innovation-generalization-and-validation`; whether a different role approves a withdrawal of a packaged innovation [tech2-045] (tech-experimentation-innovation). Note: Propose: `tech-experimentation-innovation`.
- tech3-071: No role exists for a Technical Team member giving feedback; roles at stage 2 of `talent-practice-review` (`capability-assessor` undecided) [tech2-058] (tech-talent-development). Note: Propose: `tech-talent-development`. Candidate named: `capability-assessor`.
- tech3-072: A&S 3: who writes the 'no business decision' reason; roles in stage 3 of `architecture-decision-recording` [tech2-079] (tech-architecture-standards). Note: Propose: `tech-architecture-standards`.
- tech3-073: A&S 12: who decides between revising and withdrawing a pattern [tech2-080] (tech-architecture-standards). Note: Propose: `tech-architecture-standards`.
- tech3-074: E&I 6: the role that confirms a demonstration honestly shows the value [tech2-081] (tech-experimentation-innovation). Note: Propose: `tech-experimentation-innovation`.
- tech3-075: AAE 9, AAE 12: who judges that a licence allows evaluation use [tech2-082] (tech-ai-agent-engineering). Note: Propose: `tech-ai-agent-engineering`.
- tech3-076: TM 1 to TM 14: approver roles in the tool designs; which role records a match [tech2-083] (tech-team-management). Note: Propose: `tech-team-management`.
- tech3-077: Which Product portfolio management role asks for and reads the view of members available for selection (`list-available-members`) (tech-talent-development). Note: Propose: `tech-talent-development` with `mgmt-strategy-governance`. Candidates in the sources: the CTO (graph: selection of first members with technical skills) and the Portfolio steward (stage 5 of `mgmt:journey/new-venture-to-running-team`).
- tech3-078: Roles that record the board referral and the board's answer in `tech:journey/unresolved-issue-escalation` (`record-board-referral`, `record-board-answer`) (tech-team-management). Note: Propose: `tech-team-management`. Candidate named in the source: `tech:role/consensus-facilitator`.

**Durion Product Team (11)**

- pt3-074: Product Team roles that record the team's consensus, send the team risk report, hold the need's approval; a role id for "a team member as such" (pt-management). Note: `pt-management` proposes; candidate named in source: `pt:role/work-coordinator` for the risk report (Q-135).
- pt3-075: Accountable and approving roles for `go-live-readiness-check` and `vendor-data-recovery`; who besides the Site reliability engineer approves an agent's return to full service (pt-product-development). Note: `pt-product-development` proposes. Accountable roles already settled (Site reliability engineer; Delivery engineer); the further approver stays open.
- pt3-076: Which role confirms the receivers are ready in a product hand-over (Continuity steward or Portfolio steward), and whether receivers must agree (pt-product-evolution). Note: `pt-product-evolution` proposes; the two candidates are named in the source.
- pt3-077: Who decides renewals and exits inside Purchasing & outside services, and who approves the vendor exit plan (pt-finance). Note: `pt-finance` proposes.
- pt3-078: Which role supplies contract evidence for a chargeback (pt-go-to-market). Note: `pt-go-to-market` proposes; where it sits is settled (Sales & customer contracts).
- pt3-079: Whether the approver recorded in Catalog version history is a role, the team or a person (pt-product-ontology). Note: `pt-product-ontology` proposes.
- pt3-080: Who sends a matter to the board and who records the board's answer (Q-086, Q-087) (pt-management). Note: `pt-management` proposes; the step itself is settled (the team sends the matter to Governance).
- pt3-081: Who covers the governance role when its holder is the member concerned (Q-037) (pt-management; mgmt-strategy-governance). Note: `mgmt-strategy-governance` proposes with `pt-management`.
- pt3-082: Callers of the new operations in the Product Team's tool designs (`hand-over-unresolved-matter`, `request-screening`, `request-training`, `record-hire-outcome`, `record-hiring-ended`) (pt-management). Note: `pt-management` proposes; candidate roles only, none agreed.
- pt3-083: Which role confirms a product retirement is complete (Q-139) (pt-product-evolution). Note: `pt-product-evolution` proposes; the Portfolio steward is a caller of `read-product-retirement`.
- pt3-084: `pt.undecided.approver-of-meaning-not-defined`: who approves a rule's meaning (pt-product-ontology). Note: `pt-product-ontology` proposes.

### E: evidence needed (23)

**Management Team (7)**

- mgmt3-112: Legal effect on an offer already accepted when eligibility is not verified (US state or Canadian province). (mgmt-human-resources). Note: Research: US federal then the states involved; Canada by province: does an accepted offer end, and with what effect?
- mgmt3-113: Reporting to an authority from the outside investigation. (mgmt-risk-compliance). Note: Research: US federal and state, Canada differs: is there a duty to report, to whom and when?
- mgmt3-114: What may be disclosed to a blocked party. (mgmt-risk-compliance). Note: Research: US federal sanctions and trade first, Canada second: what may be said to a blocked party? Also `pt-go-to-market`.
- mgmt3-115: Delaware law on required votes and valid IP assignments. (mgmt-strategy-governance). Note: Research: Delaware (entity): what votes does each reserved matter need, and what makes an IP assignment valid?
- mgmt3-116: Which US states' payroll tax registration and new-hire reporting rules apply. (mgmt-human-resources). Note: Research: Federal plus the states where people work (not listed): which registrations and reports? Canada differs.
- mgmt3-117: Who owns the Positivity IP: Durion outright, a licence or a consortium (open question 10; depends on decisions outside Durion). (Management steward (no agent named)). Note: Research: Facts outside Durion; no law question stated.
- mgmt3-118: State wage-deduction law (and Canadian provincial employment standards) on recovering a bonus already paid (Q-130). (mgmt-human-resources). Note: Research: US federal and the states involved; when may a paid bonus be recovered or deducted?

**Business Support Team (9)**

- bss3-081: Whether a US federal or state rule requires separate keeping, or a retention length, for employment eligibility and background-check records (bss-data-management-security). Note: Research question: US federal first, then the states involved (not listed); Canada not checked: does any rule require separate keeping or set a retention length? (`mgmt-090`). `research-librarian` can add a note.
- bss3-082: What de-identification legally requires (bss-data-management-security). Note: Research question: US federal and states involved, then Canada: what is the legal standard for de-identified data? (`pt-014`; `bss-legal` says which law applies). `research-librarian` can add a note.
- bss3-083: Which US state's securities rules apply to a financing offering (bss-legal). Note: Research question: Delaware entity, South Carolina registration and investors' states: which state securities rules apply? (`bss-111`). `research-librarian` can add a note.
- bss3-084: US states and Canadian provinces whose law allows identifiable customer data in analytics data preparation (Marketing 11) (bss-marketing-analytics-enablement). Note: Research question: Which states and provinces allow it, and on what condition? (`bss-108`). `research-librarian` can add a note.
- bss3-085: Other US states and provinces where people and customers are located (bss-data-management-security). Note: Research question: Fact, not law: the locations are not listed in the repository; needed for Data Management & Security and Legal rules (`bss-109`, `bss-110`). `research-librarian` can add a note.
- bss3-086: Who tells individuals when a business customer's contract covers their data (Q-109) (bss-data-management-security). Note: US federal and the states involved, then Canada: who must notify individuals, the customer or Durion? `bss-legal` to say which law applies.
- bss3-087: Which US states and Canadian provinces require a named record of who completed legally required training (Q-106), and named attendance as evidence (bss-legal). Note: Research question: the rule by state and province; where the employer's record sits is for `mgmt-human-resources` and `bss-data-management-security`.
- bss3-088: Advertising and marketing-consent rules (Q-127, Q-131) (bss-marketing-analytics-enablement). Note: US federal first, then the states involved; Canada after: which rules apply to Durion's marketing and consent? Parked, not applied.
- bss3-089: Legal limits on how long non-hire candidate records may or must be kept (bss-people-enablement). Note: US federal and the states involved (not listed), then Canada: the retention rule for applicant records of people not hired.

**Technical Team (3)**

- tech3-080: Which privacy and employment law applies to sharing about a named graduate, by state involved [tech2-053] (tech-talent-development). Note: Research question: what US federal law and the law of the states involved, and Canadian federal and provincial law, say about sharing information on a named graduate. Not in the RAG.
- tech3-081: Whether a given software licence allows evaluation use without anyone signing for Durion (C-10, Q-118) (tech-experimentation-innovation). Note: Research question: US state contract law (state unknown; Delaware for the entity) and, for Canada, provincial law on whether evaluation use under a licence needs a signature. Not in the RAG. `research-librarian` can gather it.
- tech3-082: Personal-data rules for sending members' profiles to a Management subdomain when a team is formed or rebuilt (C-29) (tech-talent-development). Note: Research question: what US federal law and the states involved, and Canadian federal and provincial law, require when profiles are shared inside the company. No state list exists. Also needs the personal-data flag review (W row).

**Durion Product Team (4)**

- pt3-086: Legal side of members' interests (conflict of interest) (pt-management). Note: Research: Delaware law on directors', officers' and members' interests; federal and state rules on employee conflicts; what a team member's own TMLU means as a personal stake. US first, then Canada.
- pt3-087: Accessibility standard that binds in law for training and help content, and accessibility and participant-protection laws for usability sessions (pt-customer-experience). Note: Research: US federal and state, then Canada (federal and provincial); which states and provinces apply.
- pt3-088: Outside law on disposal of product records (pt-product-evolution). Note: Research: retention and disposal rules for product and customer records, US federal then states, then Canada.
- pt3-092: Personal data in rule-review evidence, `practitioner-consent-recording`, `practitioner-recruitment`: consent and incentive law for research with practitioners (pt-product-ontology). Note: Research: consent and participant-protection rules, US federal then states, then Canada; the P part is a separate row.

### W: work with no decision needed (45)

**Management Team (13)**

- mgmt3-012: Retire `mgmt.undecided.persistent-deadlock-criteria`: remove its row from the error table of `contracts/common-consensus-decision-making.md` (the slot's contract), then retire the code. (mgmt-team-management).
- mgmt3-013: Reword guarantee 2 and open question 4 of `member-tmlu-agreement` to say a TMLU is agreed by the team's consensus. (mgmt-team-management).
- mgmt3-014: Check the 'what the caller does next' and retry cells of the seven new Team risk reporting codes, written from each code's meaning. (mgmt-team-management).
- mgmt3-015: Write the cross-domain contract and event for the case-start notice (Employment & separation to Responsibilities & TMLUs). (mgmt-human-resources).
- mgmt3-016: Write the cross-domain contract and event for 'which records to preserve under the legal hold' (Compliance to Accounting & financial reporting). (mgmt-risk-compliance).
- mgmt3-017: Write the contracts and event ids for the Accounting & financial reporting rows to Employment & separation (row 163, Q-025) and to Enterprise risk (Q-026). (mgmt-finance-investor-relations).
- mgmt3-018: Write the events and contracts for Standards to Enterprise risk (C-07), Procurement to Disputes & claims (C-19) and Workplace technology & support to Employment & separation (C-20). (mgmt-shared-operations).
- mgmt3-019: Name `check-legal-hold` in the remote wipe step of `device-provisioning-and-lifecycle` (asked by `bss-data-management-security`). (mgmt-shared-operations).
- mgmt3-020: Update the Management domain map's Project management row for C-14 (it still says the link 'may' exist). (mgmt-team-management).
- mgmt3-021: Retest the Management competency questions that cite retired or narrowed codes (`exception-risk-link-not-agreed`, `vendor-issue-to-claim-handover` and others). (mgmt-risk-compliance; mgmt-shared-operations; mgmt-team-management; mgmt-finance-investor-relations; mgmt-strategy-governance; mgmt-human-resources).
- mgmt3-022: Update the Management domain-coupling diagram (`domain-coupling.dot` and its SVG) for the changes of the second apply. (context-map-cartographer (Management maps)).
- mgmt3-023: Write the TODO descriptions in Management's generated `permissions.yaml` and `access-capabilities.yaml` and mark them `described: true`. (mgmt-* domain agents).
- mgmt3-024: Compare the Talent acquisition rows in the four teams' context maps and list any hand-over with no row (open question 9, remaining part). (context-map-cartographer).

**Business Support Team (12)**

- bss3-008: Write the generated descriptions still TODO in the Business Support tool files (74 warnings from `validate_tools.py`, mostly `access-capabilities.yaml`) (knowledge-steward with the Business Support domain agents).
- bss3-009: Retest the Business Support competency questions flagged for retest because they cite retired codes or removed operations (lines near 373, 877, 886, 1072, 1214, 1392, 1419, 1428, 1429, 2284, 2912 to 3014 of the file, including 3014) (Business Support domain agents (the agent whose domain each question belongs to)).
- bss3-010: Update the Business Support domain-coupling diagram, not updated after the second apply (context-map-cartographer).
- bss3-011: `bss.undecided.tmlu-commitment-coaching-for-team-without-link` cites the deleted `bss:capability/tmlu-commitment-mediation` as its source (Q-116, parked) (bss-coaching-advice (the Business Support steward carries it)).
- bss3-012: Write the `consumes` entry for the TMLU procedures in `record-negotiation-opened` (Q-051 B), then review `bss.undecided.own-tmlu-procedures-not-available` for retirement (bss-team-management).
- bss3-013: Write the `consumes` entry for the hire outcomes (approval, decline, withdrawal) (Q-104) (bss-team-management).
- bss3-014: Write the `consumes` entry for the board's answer (Q-086 B) (bss-team-management).
- bss3-015: Write the `consumes` entry for the case notice (C-01 A) (bss-team-management).
- bss3-016: Stale text: `legal-hold-handling` open question 2 says no row links Records management & retention and Workplace technology & support (bss-data-management-security).
- bss3-017: Stale text: `tmlu-negotiation` contract open question 3 and its tool design say no row carries TMLU facilitation to the team's own Responsibilities & TMLUs (bss-team-management).
- bss3-018: The event `compliant-alternatives-given` has no consumer (Q-052) (bss-legal; the Product Team agent of the asking subdomain adds the consumer).
- bss3-019: Three renamed `consumes` ids in recruiting-partner tool designs warn 'consumed, not emitted' until the emitters exist (bss-people-enablement; pt-management adds the emitters).

**Technical Team (11)**

- tech3-010: Retire `tech.undecided.approved-backup-requirements-route-to-practice` now that the row Standards to Reliability & observability practices is drawn (tech-architecture-standards, tech-delivery-practices-tooling).
- tech3-011: Cross-domain contract `ci-cd-practices-pipeline-tooling-to-devops-...-ci-checks`: add the other tools and the release practice now that the row label is widened (tech-delivery-practices-tooling).
- tech3-012: Scenarios for guarantees 6 (openapi, permissions, compatibility) and 10 (monitoring) and the widened release-practice route (tech-delivery-practices-tooling).
- tech3-013: Write the cross-domain contracts and event ids for the two Q-084 rows (Technology research & experiments with Strategy; with Contract support) (tech-experimentation-innovation).
- tech3-014: Cross-domain contract and event for the new row Advancement & transfer pathways to Product portfolio management (C-29, Q-126) (tech-talent-development).
- tech3-015: Cross-domain contracts and events for the matter sent to the board, the board's answer, the termination-case notice and the original's hand-over (tech-team-management).
- tech3-016: Outcome of the C-16 route: add an input to `mandatory-change-tooling` once the sending subdomain is settled (tech-delivery-practices-tooling).
- tech3-017: Generated descriptions still TODO in the Technical permission and access-capability files (27 warnings) (tech-delivery-practices-tooling (tooling) with each capability's agent).
- tech3-018: Retest the Technical competency questions that cite a retired code (106 'Retest flag' lines and 6 'Retest' lines in `competency-questions.md`) (all seven tech- agents).
- tech3-019: Update the domain-coupling diagram (`domain-coupling.dot`, hand-kept) for the second open register's rows (context-map-cartographer).
- tech3-020: Review of the personal-data flags on Technical operations by Data Management & Security (bss-data-management-security).

**Durion Product Team (9)**

- pt3-009: Match the specification and contract wording of member selection to C-32 (close `member-selection-and-hiring` contract open question 11 and check the member-selection and common-member-selection scenarios) (pt-management).
- pt3-010: Match `technical-team-member-selection` open question 4 (failed consensus on a transfer selection) to Strategy & Governance 7 and C-02 (pt-management).
- pt3-011: Check whether the Product Team `errors.md` "Related" text near line 428 still mentions `bss.undecided.consensus-facilitation-for-team-without-link` (retired by C-09) (pt-management).
- pt3-013: Event for the original's TMLU row (Product Team context map line 285), carried by C-01 (pt-management; mgmt-human-resources).
- pt3-014: Agree an id for the facilitation request `pt:operation/tmlu-negotiation/request-facilitation` with `bss-coaching-advice` and emit it (pt-management; bss-coaching-advice).
- pt3-015: Run `generate_tools.py`, `validate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py --check` for the Product Team after the apply-2 edits (event id change in `billing-integration-operation.yaml`; new `consumes` entries; the old `billing-integration-released` warning should clear) (pt-customer-experience; pt-finance; pt-go-to-market; pt-product-development; pt-product-evolution).
- pt3-016: Retest the Product Team competency questions that cite retired codes (including C-24 and the journey map for emergency referral) (pt-customer-experience; pt-management).
- pt3-017: Update the domain-coupling diagrams (hand-kept) for the Product Team (context-map-cartographer).
- pt3-018: Run `python3 scripts/generate_diagrams.py` again after the stewards finish, and confirm the two points the cartographer flagged (dropping "and Pricing & subscriptions" from the Product Team mirror of the P&L row, line 317) (context-map-cartographer).

### S: settled already (35)

**Management Team (11)**

- mgmt3-001: Journey branches may be used beyond `mgmt:journey/suspected-financial-fraud` (open question 14, first part). (mgmt-strategy-governance).
- mgmt3-002: Whether `validate_graphs.py` counts a branch shown only through stage `variants` (open question 14, second part). (mgmt-strategy-governance).
- mgmt3-003: A Management matter still unsettled after the CEO's or the CTO's direction: does it go to the board and bind? (mgmt-team-management; mgmt-strategy-governance).
- mgmt3-004: Which other decisions belong to the CEO or the CTO (open question 6). (mgmt-strategy-governance).
- mgmt3-005: Which Enterprise risk capability is the source of the conditions insurers require of hires (open question 9). (mgmt-risk-compliance).
- mgmt3-006: Stage 5 of `mgmt:journey/mgmt-key-person-dependency`: rename, role and capability change, and hand-over to Team risk reporting. (mgmt-team-management).
- mgmt3-007: Typed edges `key-person-dependency-management` precedes `team-risk-reporting`, and `team-risk-reporting` requires `consensus-decision-making` (and precedes `enterprise-risk-register`). (mgmt-team-management).
- mgmt3-008: The case-start notice goes to the Management Team's own Responsibilities & TMLUs; Management context-map row. (mgmt-human-resources).
- mgmt3-009: New operations `notify-team-of-case-start` and `record-device-not-returned-decision` (adoption condition left by C-06). (mgmt-human-resources).
- mgmt3-010: Governance's agreement to the Governance to Responsibilities & TMLUs row (Q-050). (mgmt-strategy-governance).
- mgmt3-011: Where the original Management TMLU is kept when the member holds the governance role. (mgmt-team-management).

**Business Support Team (7)**

- bss3-001: Stage 3 of `bss:journey/consensus-facilitation` still has the gap 'independence of the facilitator' (bss-coaching-advice).
- bss3-002: Which Technical subdomain is the party to the 'service catalog' row (bss2-056) (bss-service-management).
- bss3-003: Contract for 'Vendor management advice' and the other entries still saying there is no row (bss2-051) (bss-procurement-advisory).
- bss3-004: Retirement of `bss.undecided.own-hire-handover-message` depends on the Talent acquisition to Membership & hiring row being drawn (bss-team-management).
- bss3-005: Whether C-32's exception (a board answer is direction on a hiring decision) is shown in `bss:journey/unresolved-issue-escalation` (bss-coaching-advice).
- bss3-006: Checks not run in the agents' notes (`validate_catalog.py`, `validate_tools.py`, `generate_tools.py`, `generate_catalog_index.py`) and generated files to regenerate (bss-data-management-security, bss-financial-advisory, bss-people-enablement, bss-service-management, bss-team-management).
- bss3-007: New error codes `bss.not-ready.cost-allocation-method-not-in-force` and `bss.undecided.privacy-check-before-pattern-sharing` not yet in `errors.md` (bss-financial-advisory, bss-coaching-advice).

**Technical Team (9)**

- tech3-001: Q-122: form of the billing-integration release event (tech-architecture-standards).
- tech3-002: `agent-interview-method-not-piloted` beside or in place of `method-version-not-trialled`; third raiser of the new code (tech-ai-agent-engineering).
- tech3-003: Whether the two inside-Technical findings rows are agreed, so that `experiment-findings-handover-not-agreed` can retire (tech-experimentation-innovation).
- tech3-004: `tech.undecided.release-practice-route-to-devops`: retire on the condition that the row label is widened (tech-delivery-practices-tooling).
- tech3-005: Technical findings 'validation-in-product-team-sandbox' and the other Q-126 retirements: whether they stand (tech-experimentation-innovation).
- tech3-006: `tech.undecided.pilot-participation-shortfall-or-withdrawal`: left unchanged (tech-knowledge-engineering).
- tech3-007: Who organizes the kaizen and gemba walks (none named).
- tech3-008: Checks not run in the Technical notes (validators, `generate_tools.py`, `generate_catalog_index.py`, `generate_capability_maps.py`) (tech-architecture-standards, tech-team-management).
- tech3-009: C-32 and the hiring exception for the board's answer; D-03 outcome of `tech:journey/unresolved-issue-escalation` (tech-team-management).

**Durion Product Team (8)**

- pt3-001: Emergency referral stage 4 uses Incident intake & reporting in place of Support request handling (pt-customer-experience).
- pt3-002: `pt:capability/product-purchasing` `precedes` `mgmt:capability/above-limit-purchase-decision`, only above the outside-buying limit (pt-finance).
- pt3-003: C-26 item 3: `vendor-data-recovery` `requires` `contract-ending-and-transfer-support`, held until `bss-legal` agreed (pt-product-development; pt-finance).
- pt3-004: `record-vendor-review` and the consumption of `vendor-performance-review-guidance` (Q-053 row 12) (pt-finance).
- pt3-005: Context-map row Membership & hiring: name the screening request and the hiring-ended notice (pt-management).
- pt3-006: Does a board answer naming a candidate allow the hand-over, or must the team still record a selection (C-02 against the 5 December 2026 hiring decisions)? (pt-management).
- pt3-007: Stage 7 of `pt:journey/production-release` and Delivery risk to Enterprise risk (Product Team domain map open question 8) (pt-product-development).
- pt3-008: Above-limit purchase and above-limit price in the Product Team's journeys: branches `above-limit-purchase` and `above-limit-price` at stage 4 (pt-finance; pt-go-to-market).
