---
id: pt:review/failing-team-signs-check-pt-management
status: draft
owner: pt:domain/management
checks: ontologies/management/domain-models/reviews/failing-team-signs/DRAFT.md (v0.1.0)
---

# Check by `pt-management` (Product Team Management)

Scope: Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management. Read only the draft and `ontologies/product-team/domain-models/domain-map.md`.

**Overall: agree with the approach, object to five rows, agree with Q1 to Q3 with one wording fix.** Everything under "Proposals" is invented and needs a decision.

## 1. Can each sign be read from records the team keeps, without personal data?

| Group | Verdict | Reason |
| --- | --- | --- |
| A. Not made or late | Agree, with a condition | Readable only if the decision record holds a due date. No recorded rule says what a decision record holds (the draft says so too). See Proposal P1. |
| B. Reversed or ignored | Agree | Readable from the decision record if it holds the reason for reopening. B4 (a binding Management decision not followed) is readable from the escalation record the Consensus facilitator already keeps (domain map, open question 2). |
| C1, C2. Facilitation before escalation | **Object** | These rows read Business Support's process history before any escalation. The draft's own recommendation on Q4 (B) rules that out, so C1 and C2 would have no record. Drop them, or keep them only if Q4 is answered A. |
| C3. Repeated escalations | Agree | Escalation record, kept by the team. |
| C4. Hiring decision still without consensus after the Management input | **Object** | Under K-04 this is a designed, legitimate outcome: no vacancy is opened and the team may withdraw the need. Counting it as serious punishes the route working as decided. Make it a warning, and serious only if the team neither reaches consensus nor withdraws the need within a period **for The Board to set**. |
| D1. Not every member had the chance to take part | Agree, with a change | "Who was asked" names people. Record only "all members invited: yes / no", never names or what anyone said. |
| D2. Advice not sought | **Object** | As written it turns Business Support's advice into a required step, which is a routine gate (context-map rule: Business Support enables, never gates). Limit it to advice that a Management-approved standard, a security or privacy policy, or a legal or financial obligation requires. Otherwise it is not a sign. |
| D3. Constraint broken | Agree | |
| E1. Vote or tie-breaker | Agree | Principle 10. |
| E2. One member decides for the team | Agree | Readable only if the decision record says how a decision was reached and the team's role records say which roles it gave. |
| E3. Objections withdrawn without reason | Agree, with a change | Count only, at team level. Never record whose objection. |
| F1. A member's TMLU not agreed or overdue | **Object to the per-member wording** | In a small team, "a member's TMLU is overdue" identifies the person. Report only team counts: number agreed, open, overdue. A TMLU is not agreed until the member agrees (K-05), so an open TMLU can be one member's choice, not a team failure: keep it a warning only. |
| F2. Responsibilities held by nobody | Agree, with an exclusion | Readable from responsibility coverage, kept in Responsibilities & TMLUs. Exclude responsibilities under planned cover during a member's long absence (domain map, Decisions from review: long absence is split, cover planning sits with the team). Never record why a member is absent; leave administration stays in Payroll & benefits. |
| F3. TMLUs repeatedly not agreed after facilitation | Agree, with a change | Team counts only, for the same reason as F1. |
| G. Budget check skipped | Agree | The budget check is the team's own self-managed check, not an approval (decided 5 December 2026), so reading whether it was done is not a gate. G2 (above-limit purchase or price) is outside my domain (`pt-finance`). |

**Gate check, section 4:** support is offered, not imposed, and the team chooses (step 2). Monitoring never determines (step 3). Neither is a gate. The only gate-like row is D2 (above).

## 2. Thresholds

- A2 (3 or more open, over 30 days past the team's own date): agree.
- B2 (reversed twice in 90 days): agree.
- C2 (4 facilitations in 6 months): object (see C1, C2). It also conflicts with section 3, which says asking for help is a sign of a working team.
- C3 (2 escalations in 12 months, or the same matter twice): agree.
- E2 ("most of a quarter's decisions"): agree.
- F2 (60 days): agree, with the long-absence exclusion.
- Review on warnings that persist for two periods after support: agree.

## 3. Questions 1 to 3

- **Q1: B (every team).** Agree. The signs are about consensus, which every team uses. How the Management Team's own team is judged sits with `mgmt-team-management` and `mgmt-strategy-governance`, not with me.
- **Q2: B.** Agree.
- **Q3: B.** Agree, but section 4 step 1 says the team sees the signs "before anyone else", which matches option A, not B. Fix one of the two. Proposal P2 below makes B work in practice.
- **Q4** is not in my focus. I note only that C1 and C2 depend on it.

## Proposals (invented; need a decision)

- **P1. What a team's decision record holds** (builds on the domain map's Consensus decisions & escalation row and open question 2). Minimum fields: the matter, the date the team set for it, how it was reached (consensus, or the outcome of an escalation), all members invited (yes / no), the reason for any reopening, and advice sought where an accepted constraint requires it. No names, no content of discussion. Needs: a decision recording it. If it is not taken up now, park it in the Product Team domain map's open question 5.
- **P2. The team assembles its own team-health view** in Project management, alongside the risk report it already agrees by consensus each cycle (L3), and it goes out in the results report. The team then sees its signs as it agrees them, which makes Q3 option B safe. Needs: agreement on where the results report sits (outside my domain; needs agreement from `pt-finance`), and a decision.
- **P3. TMLU status as team counts in the results report** (agreed, open, overdue), never per member. This answers the draft's note that whether a team reports TMLU status is not recorded. Needs agreement from `mgmt-team-management` and `mgmt-strategy-governance` (they own the TMLU procedures).

## Open questions and knock-on effects

- The period for C4 and the definition of "period" in section 4 are for The Board.
- If P1 is adopted: the Product Team domain map (open question 5), the Consensus decisions & escalation capability entries and specifications change.
- None of my objections changes a journey's stages or a capability's owner. They change the inputs of `team-failure-determination.feature` only.
