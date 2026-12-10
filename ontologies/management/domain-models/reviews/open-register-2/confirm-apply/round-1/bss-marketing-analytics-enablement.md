---
id: mgmt:review/open-register-2-confirm-round-1-bss-marketing-analytics-enablement
status: draft
owner: bss-marketing-analytics-enablement
---

# Round 1: bss-marketing-analytics-enablement (Marketing methods & training; Business analytics methods & training)

T items in `QUESTIONS.md` that name this agent: Q-097 and Q-106. Q-099 also names this agent but is a **B** item (a reading for The Board), so it is not answered here; my reading stands as given in `../bss-marketing-analytics-enablement.md`, Open points 2. Q-014, Q-047, Q-126 and Q-130 cover no code of this domain (they are Management, Technical and Product Team codes), so they are not answered.

Decisions checked: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Legal 14, line 94; Marketing & Analytics Enablement 6, line 106; People Enablement 3, line 123), `../CONFIRMATIONS.md`, `../FINAL-SET.md`. Rows checked: `ontologies/business-support/domain-models/context-map.md` line 332 (Regulatory & compliance advisory, two-way with Compliance) and line 371 (People-practice training & materials reads the register directly).

## Q-097: obligations register for Marketing methods & training (`bss.undecided.obligation-view-handover-message`)

**Answer:** option (a), labelled **Proposal** (no decision names this row; it follows Legal 14 and the People Enablement 3 precedent).

- **Row to draw**, in the Business Support context map's Management Team table, next to the People-practice row at line 371: `Marketing methods & training | The published obligations register (marketing, advertising, consent and privacy obligations), read directly from Compliance | Into Business Support`. The mirror row goes in the Management context map's Business Support table, from Compliance to Marketing methods & training. Asking Regulatory & compliance advisory for an explanation needs no new row: it is the existing method-help referral (Marketing & Analytics Enablement 15).
- **Revision does not wait for an explanation**, as in People Enablement 3: when the register changes, `bss:capability/marketing-compliance-guidance` flags the affected methods and templates (Marketing & Analytics Enablement 3) and asks Legal only where it needs one.
- **Files that follow** once the row is agreed (for the apply; I edit none now): `knowledge-catalog/contracts/marketing-compliance-guidance.md` (error row at line 66 removed; open question 5 closed), `tools/operations/marketing-compliance-guidance.yaml` (the code removed at lines 61 and 155), `knowledge-catalog/capabilities/marketing-compliance-guidance.md` (open question 6 closed), and the stage 1 gap of `bss:journey/marketing-rule-change-update`.
- **Retiring the code is a separate step.** In `errors.md` line 443 the code also names Security policy & risk, Records management & retention (retention schedule) and the Management Team's Standards. This answer covers only the Marketing methods & training part. The Business Support steward should either narrow the meaning to the subdomains still not covered, or retire the code once their owners (`bss-data-management-security`, `mgmt-shared-operations` or whoever owns Standards) confirm their routes. I don't answer for them.
- **Needs agreement from** `mgmt-risk-compliance` (Compliance's side and the Management map row) and `bss-legal`. `bss-legal` has already read Legal 14 the same way (its note, `../bss-legal.md` lines 54 and 108: "Marketing methods & training reads Compliance's register").
- **What would change my mind:** an objection from `mgmt-risk-compliance` that the register is not published for direct reading by subdomains outside Compliance. Then option (b) would be my second choice, a row from Regulatory & compliance advisory carrying the explanation of a changed marketing obligation. Option (c) is the least good, because the code would block the marketing rule-change journey at stage 1.

## Q-106: does Marketing & Analytics Enablement 6 also apply to legal awareness training (`bss.undecided.training-participant-record`)?

**Answer, on my side:** No, not as worded. Marketing & Analytics Enablement 6 (decisions-steward-survey.md line 106) asks about "the people who take marketing or analytics training" and records the count "in the training subdomain", meaning Marketing or Business analytics methods & training. It does not reach `bss:capability/legal-awareness-training`, which is Legal's.

Whether legal awareness training adopts the same rule (a count per team and session, no named participants) is `bss-legal`'s design choice, not mine. I have no objection if it does. If Legal adopts it, that rule needs its own decision row naming Legal's capability; it must not be recorded as an extension of Marketing & Analytics Enablement 6. Whether named attendance records are needed as evidence of training for a legal obligation is a Legal and Compliance point (possibly E), not mine.
