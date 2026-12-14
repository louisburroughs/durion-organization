---
id: mgmt:review/failing-team-signs
status: draft
owner: mgmt:domain/strategy-governance
version: 0.4.0
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "What are the signs of a failing team?", 14 December 2026; Organizational well-being)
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
  - ontologies/management/domain-models/reviews/failing-team-signs/check/pt-product-evolution.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/bss-data-management-security.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/pt-management-g1.md
  - ontologies/management/domain-models/reviews/failing-team-signs/check/pt-go-to-market.md
---

# The signs of a failing team

## The Board's answer (14 December 2026)

Recorded in the Management domain map, Decisions from review, "What are the signs of a failing team?". It refines P-31 and prevails over this draft wherever they differ. In summary:

- A team is judged on **two kinds of sign, taken together**:
  - **Performance.** The team's product underperforms the market, struggles to keep its features up with other offerings, or fails to reach the markets it set out to reach.
  - **Team dynamics.** Many escalations to the Management Team, and no consensus inside the team even with coaching.
- **Coaching never counts against a team.** Repeated escalations to the Management Team do, and may call for intervention.
- **Conflict alone is not a reason to step in.** A team in high conflict that performs well is left alone.
- **The Management Team steps in** when the team underperforms in the market, or when the dynamic is clearly unhealthy for the team's members.
- Signs are read from team-level records, never from personal data.

Everything below that section is a **Proposal** from the Strategy & Governance domain agent, unless it cites a recorded decision. Every count and period is **for The Board to set**, and the value given is only a recommendation. Version 0.4.0 restructures the draft around The Board's answer. It keeps what the checks in `check/` agreed:

- the first round: `bss-coaching-advice`, `pt-management`, `mgmt-team-management` and `pt-finance`;
- the second round: `pt-product-evolution`, `bss-data-management-security`, `pt-management` (G-1) and `pt-go-to-market`.

## The privacy rule for every sign (from `bss-data-management-security`)

Every sign in this file reaches the Management Team only under these rules. They apply on top of each sign's own row.

1. **No small figures.** No figure is shown when it is 1 or 2, or when what is left of the team after it is 1 or 2. Subtraction must not reveal one person. In that case only the team-level state is shown, for example "all agreed" or "not all agreed".
2. **No split in a small team.** A team below a minimum size shows only yes-or-no states, never counts or splits. The size is **for The Board to set**; the proposal is 5 members.
3. **A fixed calendar.** The view is reported quarterly, not when something happens. Nothing is reported in a period in which a member joined or left, so a change cannot be pinned on the newcomer or the leaver.
4. **Never which one.** A sign shows how many, never which role, responsibility, matter or person.
5. **Who sees it.** The Management Team sees only the view. The detail stays with the team. Business Support's process history stays limited to escalated matters, and to steps only.

## 1. What a failing team is

A failing team **underperforms in the market, or has a team dynamic that is clearly unhealthy for its members, or both**. High conflict is not failure if the team performs well and the conflict does not harm its members.

### How performance signs relate to the failing-product review (P-30)

Both look at the product, but they ask different questions.

| | Performance signs of a failing team (this file) | Failing-product review (P-30) |
| --- | --- | --- |
| Question | Is the team keeping its product competitive? | What should happen to this product? |
| Measured against | **The market**: comparable offerings, the features they have, and the markets the team planned to reach | **The team's own plan**: losses beyond its approved budget, a declining product health assessment, a key dependency the team cannot cover |
| Outside causes | Largely ruled out by the comparison. If the whole market falls, the team is not behind it. | Included. A product can fail for reasons outside the team. |
| Result | Can lead to stepping in with the team: support, then a review, then a team-failure determination | Improve, transfer, split, cover or retire the product |

**Proposal:** the two reviews share their evidence and may run together, but neither decides the other's outcome. A failing-product review that finds the causes inside the team passes that finding to Team failure determination as a performance sign. A team-failure review that finds outside causes closes on the team and leaves the product to P-30.

## 2. Kind 1: performance signs

These are read from the team's results report (`pt:capability/product-results-reporting`, in Product roadmap & improvement) and from market evidence. Benchmarking against other companies sits in Strategy; product benchmarks come from the team's own Go-to-Market and Product Evolution work.

| Sign | Record that shows it | Level |
| --- | --- | --- |
| The product's results trail comparable offerings | Results report against a market benchmark (growth, retention, share, as the team and Product portfolio management agree for that product) | Warning; serious when it lasts (**for The Board to set**; proposal: below the benchmark for two quarters in a row) |
| The product's features fall behind other offerings and the gap is not closing | The team's roadmap and its own competitive comparison, in its results report | Warning; serious when a gap the team named stays open past the date the team set itself (proposal: two quarters) |
| The product does not reach a market the team set out to reach | Target markets in the team's venture authorization or roadmap, against results | Warning; serious when a market milestone is missed twice (proposal) |
| Commitments are missed because the decision behind them was not made | Delivery commitments, the decision record | Warning; serious if it repeats (proposal: twice in two quarters) |

**Who supplies the records** (needs agreement from `pt-product-evolution` and `pt-go-to-market`): the results report and roadmap come from Product Evolution, and the competitive comparison and market reach come from Go-to-Market. The benchmark is agreed per product. **Proposal:** it is set when the venture is authorized (P-36 already sets a new product's figures per venture) and is revised at the portfolio review.

## 3. Kind 2: team-dynamics signs

### The core sign (The Board)

| Sign | Record that shows it | Level |
| --- | --- | --- |
| Matters reach the Management Team because the team and facilitation both failed | Escalation record | Serious when it repeats (**for The Board to set**; proposal: 2 escalations in 12 months, or the same matter twice) |
| A Management Team decision that binds the team (on the team's own matter, after the team and facilitation both failed) is not followed | Escalation record, decision record | Serious |
| After the Management Team's input sends a hiring decision back, the team neither reaches consensus nor withdraws the need | Escalation record, decision record. Only the fact that a deadlock exists is shown, never the vacancy, so the view cannot point to the candidate or the proposer. | Warning. It becomes serious only after a period (proposal: 60 days). Not agreeing on a hire is legitimate under K-04. |

An escalation already means consensus failed even with facilitation, so "no consensus even with coaching" is read from the escalation record alone. **Coaching and facilitation are never read or counted.** Business Support's process history (the steps taken, never their content) opens only for a matter that has been escalated, never because a review has opened (agreed with `bss-coaching-advice`).

### Supporting signs from the decision record

These help show whether a conflict is harming how the team decides. **On their own they never justify stepping in** (The Board: conflict alone is not enough). They count only beside a performance sign or an unhealthy dynamic (section 4). The checks agreed them with the conditions shown.

| Sign | Record (team-level only) | Level |
| --- | --- | --- |
| Several decisions stay open past the dates the team set | Decision record (matter, date set) | Supporting (proposal: 3 or more at once, each over 30 days past its date) |
| The same decision is reversed back and forth with no new evidence | Decision record (reason for reopening) | Supporting (proposal: twice within 90 days) |
| A decision is made by a vote, a majority, a tie-breaker, or one member outside a role the team gave | Decision record (how it was reached) | Supporting. A vote is against principle 10. |
| Decisions are made without all members invited | Decision record ("all members invited: yes / no", never who) | Supporting |
| Responsibilities the product needs are held by nobody because the team cannot agree | Responsibility coverage. Planned cover during a long absence is excluded, and the reason for an absence is never recorded. | Supporting (proposal: lasting 60 days) |
| TMLUs stay open or overdue | TMLU status as team counts, with small counts shown only as "some open or overdue" | Supporting. A TMLU is agreed only when the member agrees (K-05). |
| The team's own budget check is skipped, or an above-limit purchase or price is not sent on | Budget check linked to the decision (G-1); the above-limit branch (G-2) | Supporting. Breaking the limit is also a matter in its own right for Finance and Governance. |
| A decision breaks a binding constraint (a Management-approved standard, a security or privacy policy, a legal or financial obligation), or skips advice such a constraint requires | Decision record, compliance findings | Handled in its own right by Compliance; supporting here |

### When the dynamic is "clearly unhealthy for the team's members" (Proposals)

The Board's test is harm to the members, not disagreement. It has to be recognized without personal data and without coaching content. **Proposal:** count only aggregate, team-level signals that other domains already hold, and suppress small counts.

| Signal | Where it sits | What is passed (never more) |
| --- | --- | --- |
| Aggregate people-risk signals for the team (for example from well-being programmes or a team pulse survey) | Organizational well-being (Human Resources), which already gives "aggregate people-risk signals ... never individual data" | A team-level flag: normal / concern. Never scores below the suppression size. |
| Complaints about conduct or working relations within the team | Human Resources' complaints handling; Governance for complaints about Management Team members | The number of complaints in a period, shown only above a minimum (proposal: 3). Never who or what. |
| Escalations whose matter is conduct or working relations, not a business decision | Escalation record (a category of matter, chosen by the team when escalating) | A count by category |
| Members leaving the team in a period by their own choice, or asking to move to another team | Employment & separation and internal transfers (Human Resources) | A team-level rate against the company's rate. Never names or reasons. |

**Proposal: "clearly"** means at least two of these signals point the same way in the same period, or one upheld complaint about conduct in the team. The figures are **for The Board to set**. A small-team suppression size is needed, and `bss-data-management-security` must agree it (already pending for TMLU counts).

Organizational well-being's protection of complainants, and Human Resources' handling of a complaint, run on their own routes and are never paused or replaced by a team review. A team review never receives a complaint's content.

## 4. When the Management Team steps in

| Performance | Dynamic | What happens |
| --- | --- | --- |
| Fine | Conflict, escalations or supporting signs, but not clearly unhealthy | **Not stepping in** (The Board). The team sees its signs, and support is offered if the team wants it. Repeated escalations are still recorded, and the Management Team may talk with the team about them. |
| Underperforms (a serious performance sign) | Any | **Step in**: support first, then a review if the sign persists (proposal: one more quarter) |
| Any | Clearly unhealthy for members | **Step in** at once: support, with Human Resources' routes for the members, and a review |
| Underperforms | Repeated escalations or supporting signs | **Review** straight away. Here the dynamic is the likely cause, not a market cause. |

**Proposal: what happens on stepping in.**

1. **The team sees its signs first, or at the same time.** It assembles its own team-health view each period (P2) and sends it in its results report. The Management Team reads the same view.
2. **Support first, chosen by the team.** Coaching for how the team decides, and facilitation for a specific matter, from Business Support's Coaching & Advice. The team asks for this itself, and Business Support reports nothing back before an escalation. Coaching never counts against the team.
3. **Who watches.** Product portfolio management (the candidate Portfolio steward role) reads each results report. Monitoring by rule only puts signals before people.
4. **Review.** The team is heard first. In its report, the team says whether it used any support. A review is not an escalation.
5. **Determination and response** by the Management Team's consensus (Strategy & Governance 11): support, cover, rebuilding, transfer or retirement. A determination ends nobody's employment.

## 5. What does not, on its own, mean a failing team

- **Conflict, even high conflict, when the team performs well** and the conflict does not harm its members (The Board).
- **Asking for coaching or facilitation** (The Board: coaching never counts).
- One escalation that was handled and then followed.
- A hire the team could not agree after escalation, when it then withdraws the need (K-04).
- **Poor results that the whole market shares.** Those belong to the failing-product review (P-30), not to the team.
- A member leaving, a long absence under planned cover, or membership changes the team decided itself.
- Slow decisions the team chose on purpose and recorded with a reason.
- A team's honest report of its own problems. Reporting a sign must never count against a team more than hiding it would.

## 6. Questions for The Board

The Board's answer settles what opens intervention, so the former Q2 is dropped. The former Q3 (the team sees its signs at the same time, in the view it assembles itself) was agreed by every check and is kept as Proposal P2.

**Q1. Which teams can be found failing?**
- A. Product Teams only, as the operating model says.
- B. Every team, Business Support, Technical and Management included. Teams with no product of their own are judged on performance against their service levels instead of the market. **(Recommended.** The checks agreed every team, and the dynamics signs apply to all of them.)
- C. Product Teams now; the others decided later.

**Q2. How is "clearly unhealthy for the team's members" recognized?**
- A. From the aggregate signals in section 3 (well-being flag, complaint counts, conduct escalations, departure rate), with "clearly" meaning two signals together or one upheld complaint. **(Recommended.)**
- B. From Organizational well-being's team-level flag only.
- C. Case by case by the Management Team, with no set signals.

**Q3. What is a team's performance measured against?**
- A. A market benchmark agreed per product when the venture is authorized, and revised at the portfolio review. **(Recommended.)**
- B. One company-wide set of measures for every product.
- C. The Management Team's judgement at each portfolio review.

**Q4. Should every team keep a minimum decision record (P1) and report TMLU status as team counts (P3), and how often should a TMLU be reviewed (P4)?**
- A. Yes to P1 and P3, with a yearly TMLU review. **(Recommended.)**
- B. Yes to P1 and P3, with a review every six months.
- C. P1 only.
- D. None now; park them in the Product Team domain map's open question 5.

## 7. Proposals carried from the checks

- **P1. Minimum decision record** (`pt-management`): the matter; the date set; how it was reached; all members invited (yes / no); the reason for any reopening; whether required advice was sought (yes / no); and, proposed now, the category of an escalated matter (business decision, or conduct and working relations). No names and no content.
- **P2. Team-health view assembled by the team** and sent in its results report (Product roadmap & improvement). It now has two parts: performance and dynamics.
- **P3. TMLU status as team counts**, with small counts shown only as "all agreed" or "some open or overdue".
- **P4. TMLU review at least yearly**, so that "overdue" can be counted.
- **G-1.** A budget check linked to its decision record. **G-2.** Above-limit prices not sent on are counted too.

## 8. Agents who must agree or recheck

- **Recheck for v0.4.0:**
  - `pt-management`: dynamics signs now supporting only, and the new escalation category in P1.
  - `bss-coaching-advice`: the "coaching never counts" wording and stepping in on unhealthy dynamics.
  - `mgmt-human-resources`: the Organizational well-being flag, complaint counts and the departure rate; new in this version.
  - `bss-data-management-security`: the suppression size for every count.
  - `pt-product-evolution` and `pt-go-to-market`: the performance records, the per-product benchmark, and P2.
- **Still pending from v0.3.0:**
  - `pt-go-to-market`: G-2.
  - `pt-management`: G-1.
- `mgmt-team-management` and `pt-finance`: unchanged on P3, group F and group G. A recheck is not needed.

None of these changes a journey's stages or a capability's owner. If HR's signals are adopted, the inputs of `team-failure-determination.feature` change, and a context-map row from Organizational well-being to Product portfolio management would be needed in the Management context map.

## 9. Knock-on effects if adopted

- `team-failure-determination.feature` and its capability entry: the inputs become the team-health view (performance and dynamics), the escalation record and the aggregate well-being signals. The entry's sentence "not on its product's results" is replaced by The Board's answer.
- The policy `team-failure-determination-reserved-to-the-management-team.md`: its first open question is partly answered.
- Product Team domain map, open question 5, and the Consensus decisions & escalation entries, if P1 is adopted.
- Management domain map, open question 13: the line "the signs of a failing team" is narrowed to the figures and Q1 to Q4.
