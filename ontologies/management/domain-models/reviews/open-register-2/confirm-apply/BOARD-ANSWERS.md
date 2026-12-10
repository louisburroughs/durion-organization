---
id: mgmt:review/open-register-2-confirm-board-answers
status: draft
owner: Management Team
---

# The Board's answers to CHOICES.md (10 December 2026)

Answered by The Board in forms, choice by choice. Options as worded in [`CHOICES.md`](CHOICES.md).

| Choice | Answer |
| --- | --- |
| C-01 Case notice | A: the member is told when the case starts; the team is told after, in its own message; no routine Governance request |
| C-02 Board answer | A: the board's answer binds the team |
| C-03 Parked asks | A: keep both parked |
| C-04 AI and TMLU | A: AI agents are not allowed readers; the code stays retired |
| C-05 Original op | A: keep the hand-over command as a draft Proposal |
| C-06 New commands | A: confirm all six |
| C-07 Retire codes | A: retire the four recommended codes; the other four stay open |
| C-08 Live codes | B: replace `pt.not-ready.proposed-ontology-not-approved` with `pt.declined.ontology-outline-not-approved`; "not yet approved" has no code |
| C-09 Point 14 | A: retire `bss.undecided.consensus-facilitation-for-team-without-link`, no replacement; reword the "not yet recorded" text |
| C-10 Trial rule | A: the licence-clearance rule applies to every technology trial |
| C-11 Steward reads | A: confirm all seven readings |
| C-12 Branch text | B: Confirmation 25's words |
| C-13 Variants | A: the graph check counts a branch shown only through a stage's `variants` |
| C-14 Risk report | A: add `mgmt:capability/team-risk-reporting` and the Project management to Enterprise risk row |
| C-15 Big purchase | A: add `above-limit-purchase-decision` in Governance |
| C-16 Late change | A: any of the three may give way (never the date when set by law) |
| C-17 Break-glass | A: the two-person rule |
| C-18 Vendor exit | C: the subdomain with the need and the Corporate buyer for a single-subdomain vendor; Management Team consensus for any vendor used more widely; no new gate on Product Teams |
| C-19 Vendor claim | A: adopt, with the Procurement to Disputes & claims row ("Contract facts for a vendor claim") |
| C-20 Lost device | A: Employment & separation decides; remote lock at once, remote wipe only after the legal-hold check clears |
| C-21 Renewal | A: a service agreement between teams renews on a fixed term (the term length stays policy content) |
| C-22 Std change | A: an existing service agreement changes at once when a service standard changes, with `tech-experimentation-innovation`'s condition |
| C-23 Close acct | A: closing a leaver's account needs the Workplace technology administrator's approval before it takes effect |
| C-24 Emergency | A: incident intake and reporting delivers the emergency message; support request handling stops; the second emitter in corporate communications is removed |
| C-25 Release risk | A: stage 7 of `pt:journey/production-release` feeds the team's own risk report (renamed; Work coordinator receives it; Enterprise risk leaves the stage) |
| C-26 Exit edges | Items 1, 2 and 4 confirmed; item 3 (Q-064) held until `bss-legal` agrees |
| C-27 Vendor check | A: the check moves into `vendor-security-requirements`; the five stage links are added |
| C-28 Guidance mode | A: the guidance capability becomes AI-autonomous |
| C-29 Transfers | A: confirm both Proposals; the two codes retire |
| C-30 Journey stages | A: confirm all four stage changes; `pt-go-to-market`'s separate role-and-rename Proposal stays open |
| C-31 Edge proposals | B: confirm both items without `bss-procurement-advisory`'s optional edge |

All 31 choices are answered. With them, The Board confirms the round-2 and round-3 consent of the teams (`ROUND-2-OUTCOME.md`, `ROUND-3-OUTCOME.md`) as decisions.

## Asked during the apply

| Question | Answer |
| --- | --- |
| C-32 Board answer on a hire (raised by `pt-management`: C-02 against the 5 December hiring decisions) | The Board's words: "For most decisions, the board can hand down a finalized decision that the team must abide. For hiring decisions, I don't want the board to force a team member on the team whom some team members do not want. They must reach consensus." So C-02 holds for every matter except hiring: on a hiring decision the board's answer is direction, the team must still reach consensus, and nobody is handed over on the board's answer alone (the 5 December rule stands). |

## Points to confirm after the second apply (10 December 2026)

Raised by the stewards, the cartographer and the domain agents in `apply-2/`. Answered by The Board on 10 December 2026.

| Point | Answer |
| --- | --- |
| D-01 Emergency referral, stage 4 | A: `pt:journey/emergency-referral` stage 4 uses `pt:capability/incident-intake-and-reporting` in place of `pt:capability/support-request-handling` (follows C-24) |
| D-02 Management matter unsettled after the CEO's or the CTO's direction | A: it goes to the board, whose answer binds the team (C-02), except on a hiring decision, where it is direction only (C-32) |
| D-03 C-32 in the journeys | A: the hiring exception is shown in the outcome of `bss:journey/unresolved-issue-escalation` and `tech:journey/unresolved-issue-escalation` |
| D-04 Key-person dependency, stage 5 | A: mirror C-25 in `mgmt:journey/mgmt-key-person-dependency`: stage 5 renamed "Input to the team's risk report"; `mgmt:capability/enterprise-risk-register` and `mgmt:role/enterprise-risk-officer` leave the stage; it hands to Team risk reporting (`mgmt-team-management`'s Proposal) |
| D-05 New operations | All three added: `mgmt:operation/termination-decision/notify-team-of-case-start` (`mgmt-human-resources`, follows C-01), `mgmt:operation/offboarding/record-device-not-returned-decision` (`mgmt-human-resources`, follows C-20), `pt:operation/team-vendor-management/record-vendor-review` (`pt-finance`, Q-053) |
| D-06 Capability links | Both drawn: `pt:capability/product-purchasing` `precedes` `mgmt:capability/above-limit-purchase-decision` (only above the outside-buying limit; `pt-finance`'s Proposal); `mgmt:capability/key-person-dependency-management` `precedes` `mgmt:capability/team-risk-reporting`, `mgmt:capability/team-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register` and `requires` `mgmt:capability/consensus-decision-making` (`mgmt-team-management`'s Proposal) |
| D-07 Above-limit purchase decision in a journey | A: it is used by no journey; `pt-finance` and `mgmt-strategy-governance` propose the stage, and The Board confirms it |
| D-07 (confirmed) Stage for the above-limit purchase decision | A, on `pt-finance`'s Proposal (`apply-2/d-07-stage-proposal.md`): a branch `above-limit-purchase` at stage 4 of `pt:journey/product-purchase-to-payment` (rejoins at stage 5), with a branched `uses` edge to `mgmt:capability/above-limit-purchase-decision` (`adds: true`); no role variant: which Governance role decides stays a gap (Management open question 13) |
| D-13 Above-limit price decision in a journey | A: `mgmt:capability/above-limit-price-decision` is used by no journey either; `pt-go-to-market` and `mgmt-strategy-governance` propose the stage, and The Board confirms it |
| D-13 (confirmed) Stage for the above-limit price decision | A, on `pt-go-to-market`'s Proposal (`apply-2/d-13-stage-proposal.md`): a branch `above-limit-price` at stage 4 of `pt:journey/price-and-plan-change` (rejoins at stage 5), with a branched `uses` edge to `mgmt:capability/above-limit-price-decision` (`adds: true`); no role variant; the deciding Governance role stays a gap (Management open question 13) |
| D-08 Context-map wording | All three accepted: the Management Team's case-start notice is received by Responsibilities & TMLUs; "and Pricing & subscriptions" is dropped from the Product Team mirror of the P&L row; the Membership & hiring row (Product Team and Business Support) reads "screened candidates; the team's request for screening and notice that its hiring has ended" |
| D-09 Billing integration event (Q-122) | A: the specific event `tech:event/component-maintenance-and-release/billing-integration-released` stays |
| D-10 Technical interview code | A: `tech.not-ready.agent-interview-method-not-piloted` retires; `agent-conducted-practitioner-interviews` raises `tech.not-ready.method-version-not-trialled` |
| D-11 Technical findings rows | A: both rows are agreed and drawn (Technology research & experiments to Component sourcing, and to Automation & agent tooling); `experiment-findings-handover-not-agreed` retires |
| D-12 Business Support service-level code (Q-111) | A: `bss.undecided.service-level-without-service-agreement` stays open, for `bss-service-management` to reword later |
