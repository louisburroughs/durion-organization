---
id: mgmt:review/failing-team-signs
status: draft
owner: mgmt:domain/strategy-governance
version: 0.3.0
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (P-31, P-30, Strategy & Governance 11)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md ("The signs of a failing team")
  - ontologies/management/knowledge-catalog/capabilities/team-failure-determination.md
  - ontologies/management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md
  - ontologies/management/knowledge-catalog/specifications/team-failure-determination.feature
  - ontologies/product-team/domain-models/domain-map.md (Consensus decisions & escalation; Product succession & continuity; open question 5)
  - ontologies/business-support/domain-models/domain-map.md (Consensus facilitation & escalation support)
  - ontologies/management/domain-models/reviews/failing-team-signs/check/bss-coaching-advice.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/pt-management.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/mgmt-team-management.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/pt-finance.md
---

# The signs of a failing team

**Everything in this file is a Proposal** from the Strategy & Governance domain agent, written at The Board's request. Nothing here is decided until it is recorded in a "Decisions from review" table. Where a count or a period is needed, it is marked **for The Board to set**, with a recommended value that is only a proposal.

Version 0.2.0 took in the checks by Coaching & Advice and Product Team Management. Version 0.3.0 takes in the checks by Management Team Management and Product Team Finance (all in `check/`). Every objection has been met, and no cross-team conflict is left. The agreements still needed are listed in section 7.

## 1. A failing team is not a failing product

What is recorded (The Board, P-31, fifth open register, 11 December 2026): "Need to differentiate between a failing team and a failing product. A failing team shows classic signs of poor decision-making. A failing product could have internal or external reasons." Which signs count was not stated. This file proposes them.

- **A failing team** is a team that can no longer make, keep or carry out its own decisions the way Durion's model needs: by consensus, with the right people and evidence, and within its own rules (its TMLUs, its budget check, its commitments). It is about *how the team decides*, not about what its product earns.
- **A failing product** (P-30) is a product whose results are poor: sustained losses beyond the approved budget, a declining health assessment, or a key dependency the team cannot cover. Its causes may be inside the team or outside it (the market, a supplier, a law). It has its own review, and The Board sets its figures and periods.

The two can happen together, but one never proves the other. A good team can run a product the market does not want. A struggling team can, for a while, run a profitable product.

## 2. The signs of poor decision-making

Every sign must be visible in **team-level records**, never in records about a person. A record shows counts and yes-or-no facts. It never shows names, whose objection was raised, why a member is absent, or what anyone said. The records are:

- **The team's decision record**, kept by its Consensus facilitator (in the Business Support Team, by its consensus steward). It is readable only if it holds the minimum fields in Proposal P1 (section 6).
- **The escalation record**: the matters that went to the Management Team after the team and facilitation both failed, and their outcome.
- **Business Support's process history**, which lists the steps taken but never the content of coaching, and **only for a matter that has been escalated**. It is never read before an escalation (the Business Support domain map's recorded rule).
- **TMLU status as team counts**: the number of TMLUs agreed, open and overdue (Proposal P3). Never a status for one member, and the TMLUs themselves stay with the team. Where a count would be 1 or 2, the team reports only "all agreed" or "some open or overdue", with no number, because a small count can point to one member (pending agreement from `bss-data-management-security`). "Overdue" can be counted only once a TMLU review period is set (Proposal P4). Until then, only "agreed" and "open" are reported.
- **Responsibility coverage**: the team's own status of which responsibilities are held.
- **The team's own budget checks and above-limit decisions**, supplied by the team's Finance (Team budget & P&L; Purchasing & outside services), and its delivery commitments.
- **Its results report** (`pt:capability/product-results-reporting`, in Product roadmap & improvement, Product Evolution), which carries the team-health view.

"Warning" means the team should look at the sign and may choose support. "Serious" means the sign can open a review (section 4). No sign on its own is a determination.

### A. Decisions not made, or made late

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A decision the team needs stays open past the date the team set for it | Decision record (matter, date set) | Warning |
| Several decisions stay open at once past their dates | Decision record | Serious when the count is reached (**for The Board to set**; proposal: 3 or more at once, each over 30 days past its date) |
| A commitment is missed because the decision behind it was not made | Delivery commitments; results report | Warning; serious if it repeats (**for The Board to set**; proposal: twice in two quarters) |

### B. Decisions reversed or ignored

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A recorded decision is reopened with no new evidence or change in circumstances | Decision record (reason for reopening) | Warning |
| The same decision is reversed back and forth | Decision record | Serious (**for The Board to set**; proposal: reversed twice within 90 days) |
| A recorded decision is not carried out, and the team does not record why | Decision record against delivery commitments | Warning; serious if it repeats |
| A Management Team decision that binds the team (on the team's own matter, after the team and facilitation both failed) is not followed | Escalation record; decision record | Serious |

### C. Matters the team cannot settle itself

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A matter the team recorded as settled is reopened, again and again | Decision record (reopenings) | Warning |
| Matters reach the Management Team because the team and facilitation both failed | Escalation record | Serious if it repeats (**for The Board to set**; proposal: 2 escalations in 12 months, or the same matter twice) |
| After the Management Team's input sends a hiring decision back, the team neither reaches consensus nor withdraws the need | Escalation record; decision record | Warning. It becomes serious only when the deadlock lasts beyond a period (**for The Board to set**; proposal: 60 days). Not reaching consensus on a hire is a legitimate result under K-04: no vacancy is opened, and the team may withdraw the need. |

Asking Business Support for coaching or facilitation is never counted. It is how the model is meant to work.

### D. Decisions made without the people or evidence they need

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A decision is recorded as made without all members being invited, where the team's own rules require it | Decision record ("all members invited: yes / no"; never who) | Warning; serious if it repeats |
| A decision is made without the advice that a Management-approved standard, a security or privacy policy, or a legal or financial obligation requires | Decision record ("required advice sought: yes / no") | Warning. Advice that no such constraint requires is the team's choice and is never a sign. |
| A decision breaks one of those constraints | Decision record; compliance findings | Serious |

### E. Consensus replaced by one voice or by voting

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A decision is recorded as made by a vote, a majority or a tie-breaker | Decision record (how it was reached) | Serious (principle 10: consensus, never a vote) |
| Decisions are recorded as made by one member for the team, outside a role the team gave that member | Decision record; the team's role records | Warning; serious if it is the pattern (**for The Board to set**; proposal: most of a quarter's decisions) |
| Objections are recorded as withdrawn without a reason, again and again | Decision record (a count only, never whose objection) | Warning |

### F. TMLUs not agreed or not kept

| Sign | Record that shows it | Level |
| --- | --- | --- |
| TMLUs are open, or past their review date once P4 sets one | TMLU status as team counts (agreed, open, overdue; small counts reported as "some open or overdue") | Warning only. A TMLU is not agreed until the member agrees (K-05), so an open TMLU can be one member's choice, not a team failure. |
| Responsibilities the product needs are held by nobody, because the team cannot agree who holds them | Responsibility coverage (status). Responsibilities under planned cover during a long absence are excluded, and the reason for an absence is never recorded. | Serious if it lasts (**for The Board to set**; proposal: 60 days) |
| TMLUs stay open or overdue over a long period | TMLU status as team counts | Serious if it lasts (**for The Board to set**; proposal: two periods in a row) |

### G. The team's own budget check skipped

| Sign | Record that shows it | Level |
| --- | --- | --- |
| A spending or hiring decision is made with no team budget check on record | The budget check's result linked to the decision record by the decision's reference (Proposal G-1) | Warning |
| A purchase above the team's limit is made, or a price above the limit is set, without being sent on as the limit requires | The above-limit branch of the buying or pricing journey: whether it was followed, recorded by Finance (purchases) and Go-to-Market (prices; Proposal G-2) | Serious. It can be read only once the dollar limits exist, which waits for the first operating budget. |
| Budget checks are skipped as a habit | Budget check record | Serious (**for The Board to set**; proposal: three in a quarter) |

The budget check is the team's own check, not an approval, so reading whether it was done is not a gate.

## 3. What does not, on its own, mean a failing team

- **Poor product results.** Losses, low sales or a falling health assessment belong to the failing-product review (P-30).
- **Outside causes**: a competitor, a change in law, a supplier's failure, a downturn.
- **Asking for coaching or facilitation, or one hard disagreement settled that way.** That is a sign of a working team.
- **One escalation** that was handled and then followed.
- **A hiring decision the team could not agree after escalation**, when it then withdraws the need (K-04).
- **A member leaving**, a member's long absence under planned cover, or the team changing its members by its own decisions.
- **Slow decisions the team chose on purpose** and recorded with a reason (for example, waiting for evidence).
- **A team's honest report of its own problems.** Reporting a sign must never count against a team more than hiding it would.

## 4. What happens on the signs

1. **The team assembles and sees its signs.** The team draws up its own team-health view from its records each period (Proposal P2) and agrees it, so it sees every sign as it assembles them. The view goes out in its results report, which already reaches the portfolio review (Strategy & Governance 11). The team and the Management Team receive the same view at the same time (Q3 B).
2. **Support first, chosen by the team.** On warnings, the team may ask Business Support's Coaching & Advice for help: Team & individual coaching for how the team decides, and consensus facilitation for a specific matter it cannot settle. The team asks for this itself. Product portfolio management may point the team to the service catalog, but it does not refer the team or tell Business Support about its warnings. Business Support reports nothing back before an escalation.
3. **Who watches.** Product portfolio management (the candidate Portfolio steward role) reads the team-health view in each results report. Monitoring by rule only puts signals before people. It never determines anything (specification, "Monitoring of signals does not determine").
4. **Review.** A review opens on one serious sign, or on warnings that persist for two periods (**for The Board to set**). The team is heard before any determination; today the hearing is only a proposal (`mgmt:journey/failing-team-response`, stage 2). In the results report, the team itself says whether it used any support. A review is not an escalation, so Business Support's process history opens only for matters that were already escalated, never because a review has opened.
5. **Determination.** The Management Team decides by consensus whether the team is failing, and chooses the response by consensus (Strategy & Governance 11): support, cover, rebuilding, transfer or retirement. A determination ends nobody's employment.

## 5. Questions for The Board

Both checking agents agreed with recommendation B on the former Q4 (facilitation history is read only after an escalation), and the draft now follows it. It is no longer a question.

**Q1. Which teams can be found failing?**
- A. Product Teams only, as the operating model says.
- B. Every team, including Business Support and Technical, using the same signs. **(Recommended**; the checks agree. The signs are about consensus, which every team uses.)
- C. Product Teams now; the others decided later.

**Q2. What opens a review?**
- A. Any one serious sign.
- B. One serious sign, or warnings that persist for two periods. **(Recommended**; both checks agree.)
- C. Only several serious signs together.

**Q3. When does the team see its signs?**
- A. One period before the Management Team.
- B. At the same time, in the team-health view it assembles itself for its results report (P2). **(Recommended**; `pt-management` and `pt-finance` agree.)
- C. Only when a review opens.

**Q4. Should every team keep a minimum decision record (P1) and report TMLU status as team counts (P3), and how often should a TMLU be reviewed (P4)?**
- A. Yes to P1 and P3, with a yearly TMLU review, so that "overdue" can be counted. **(Recommended.** Without P1 and P3, groups A, B, D, E and F cannot be read.)
- B. Yes to P1 and P3, with a review every six months.
- C. P1 only. TMLU status stays inside the team and no review period is set.
- D. None of them now; park all three in the Product Team domain map's open question 5.

## 6. Proposals carried from the checks

- **P1. Minimum decision record** (from `pt-management`): the matter; the date the team set for it; how it was reached (consensus, or the outcome of an escalation); all members invited (yes / no); the reason for any reopening; and whether advice a binding constraint requires was sought (yes / no). It never holds names or the content of discussion. It needs a decision (Q4).
- **P2. Team-health view assembled by the team** in its Project management, beside the risk report it already agrees each cycle. It is sent in its results report (`pt:capability/product-results-reporting`, Product roadmap & improvement, Product Evolution). Finance supplies the figures for group G.
- **P3. TMLU status as team counts** (agreed, open, overdue) in the results report. A count of 1 or 2 is reported only as "all agreed" or "some open or overdue". `mgmt-team-management` agrees on those conditions, and the Management Team reports its own counts the same way.
- **P4. A TMLU review period** (Governance owns the TMLU procedures). Proposal: each TMLU is reviewed at least once a year, and is "overdue" after that. **For The Board to set** (Q4).
- **G-1. A budget check linked to its decision** (from `pt-finance`): a check counts as "on record" when its result is linked to the decision record (P1) by the decision's reference, so no second register is needed.
- **G-2. Above-limit prices counted** (from `pt-finance`): group G row 2 also counts a price above the limit that was not sent on.

## 7. Agreements still needed

- **P2:** `pt-product-evolution`, because the results report sits in Product roadmap & improvement, not in Finance. `pt-finance` agrees.
- **P3's small-count threshold:** `bss-data-management-security`, which owns privacy policy. Pending.
- **G-1:** `pt-management` (decision record), once P1 is adopted.
- **G-2:** `pt-go-to-market` (prices).
- **P1:** a decision by The Board (Q4). `pt-management` proposed it.

None of these changes a journey's stages or a capability's owner. They change the inputs of `team-failure-determination.feature` only.

## 8. Knock-on effects if adopted

- `team-failure-determination.feature` and the capability entry: the inputs become the team-health view and the escalation record, not "product results and risk signals" (scenario 1 and the graph description). None of this changes a journey's stages or a capability's owner.
- Product Team domain map, open question 5 (failure criteria), and the Consensus decisions & escalation entries, if P1 is adopted.
- No change to Business Support's recorded rule "What is shared on escalation?"; this draft keeps to it.
