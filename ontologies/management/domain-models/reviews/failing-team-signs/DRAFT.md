---
id: mgmt:review/failing-team-signs
status: draft
owner: mgmt:domain/strategy-governance
version: 0.6.0
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "What are the signs of a failing team?" and "How are the signs of a failing team applied?", 14 December 2026; Organizational well-being)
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
  - ontologies/management/domain-models/reviews/failing-team-signs/check/*-final.md (bss-data-management-security, mgmt-human-resources, mgmt-team-management, pt-management, pt-product-evolution, pt-go-to-market, pt-finance, pt-customer-experience)
---

# The signs of a failing Product Team

## The Board's answer (14 December 2026)

This answer is recorded in the Management domain map, Decisions from review, "What are the signs of a failing team?". It refines P-31 and prevails over this draft wherever they differ. In summary:

- A team is judged on **two kinds of sign, taken together**:
  - **Performance.** Its product underperforms the market, struggles to keep its features up with other offerings, or fails to reach the markets it set out to reach.
  - **Team dynamics.** There are many escalations to the Management Team, and no consensus inside the team even with coaching.
- **Coaching never counts against a team.** Repeated escalations to the Management Team do count, and may call for intervention.
- **Conflict alone is not a reason to step in.** A team in high conflict that performs well is left alone.
- **The Management Team steps in** when the team underperforms in the market, or when the dynamic is clearly unhealthy for the team's members.
- Signs are read from team-level records, never from personal data.

## The Board's answers (14 December 2026)

These answers are recorded in the Management domain map, Decisions from review, "How are the signs of a failing team applied?". They also prevail over this draft.

1. **This file's criteria are for Product Teams.** (Corrected by The Board the same day.) Any team can be found failing. The Management Team is directly in charge of the Business Support and Technical Teams and acts whenever there is an issue there, on different criteria: individuals, hiring and the team's dynamics. Those matters sit in Human Resources and are outside this file; individual matters are never recorded in this ontology. Only for a Product Team is the judgment product performance plus team dynamics, to decide whether the team needs restructuring.
2. A dynamic that is **clearly unhealthy for the team's members** is recognized from **team-level signals**:
   - Organizational well-being's team flag;
   - complaint counts;
   - escalations about conduct;
   - the rate of members leaving.

   "Clearly" means two of these signals together, or one upheld complaint.
3. Market performance is measured against **a benchmark each product names** (comparable offerings and target markets) when it sets its plan.
4. Every Product Team keeps a **minimum decision record**, and member agreements (TMLUs) have a **yearly review**. **No counts of member-agreement status are reported at all.**

Everything else in this file is a **Proposal** from the Strategy & Governance domain agent. Every count and period is **for The Board to set**, and the value given is only a recommendation. Version 0.5.0 applies The Board's answers. It removes the other teams, every TMLU count, and the questions The Board has answered. It keeps what the checks in `check/` agreed.

## The privacy rule for every sign (from `bss-data-management-security`)

Every sign reaches the Management Team only under these rules, on top of its own row.

1. **No small figures.** No figure is shown when it is 1 or 2, or when what is left of the team after it is 1 or 2. Instead, only a yes-or-no state is shown.
2. **No counts in a small team.** A team below a minimum size shows only yes-or-no states. The size is **for The Board to set**; the proposal is 5 members.
3. **A fixed calendar.** The view is reported quarterly. Nothing is reported in a period in which a member joined or left.
4. **Never which one.** A sign shows how many, never which role, responsibility, matter or person.
5. **Who sees it.** The Management Team sees only the view, and the detail stays with the team. Business Support's process history is opened only for escalated matters, and covers steps only.

## 1. What a failing Product Team is

A failing Product Team **underperforms in the market, or has a dynamic clearly unhealthy for its members, or both**. High conflict is not failure if the team performs well and the conflict does not harm its members.

### How the performance signs relate to the failing-product review (P-30)

| | Performance signs of a failing team | Failing-product review (P-30) |
| --- | --- | --- |
| Question | Is the team keeping its product competitive? | What should happen to this product? |
| Measured against | **The benchmark the product names in its plan**: comparable offerings and target markets | **The team's own plan**: losses beyond its approved budget, a declining product health assessment, a key dependency the team cannot cover |
| Outside causes | Largely ruled out by the comparison: if the whole market falls, the team is not behind it | Included: a product can fail for reasons outside the team |
| Result | Stepping in with the team: support, then a review, then a team-failure determination | Improve, transfer, split, cover or retire the product |

**Proposal:** the two reviews share their evidence and may run together, but neither decides the other's outcome. A failing-product review that finds the causes inside the team passes that finding on as a performance sign. A team review that finds outside causes closes on the team and leaves the product to P-30.

## 2. Performance signs

These are read from the results report (`pt:capability/product-results-reporting`, Product roadmap & improvement) against the benchmark the product names in its plan (The Board, answer 3). **Proposal:** a new venture names its benchmark at authorization, beside the figures P-36 sets per venture, and a running product names it in each plan.

| Sign | Record that shows it | Level |
| --- | --- | --- |
| The product's results trail the comparable offerings it named | Results report against the named benchmark | Warning; serious when it lasts (proposal: two quarters in a row) |
| The product's features fall behind other offerings and the gap is not closing | Roadmap and the team's competitive comparison | Warning; serious when a named gap stays open past the team's own date (proposal: two quarters) |
| The product does not reach a target market it named | Target markets in the plan, against results | Warning; serious when a market milestone is missed twice (proposal) |
| Commitments are missed because the decision behind them was not made | Delivery commitments, decision record | Warning; serious if it repeats (proposal: twice in two quarters) |

## 3. Team-dynamics signs

### The core sign (The Board)

| Sign | Record that shows it | Level |
| --- | --- | --- |
| Matters reach the Management Team because the team and facilitation both failed | Escalation record | Serious when it repeats (proposal: 2 escalations in 12 months, or the same matter twice) |
| A Management Team decision that binds the team is not followed | Escalation record, decision record | Serious |
| After the Management Team's input sends a hiring decision back, the team neither reaches consensus nor withdraws the need | Escalation record. Only the fact that a deadlock exists is shown, never the vacancy. | Warning; serious only after a period (proposal: 60 days). Not agreeing on a hire is legitimate under K-04. |

An escalation already means that consensus failed even with facilitation. **Coaching and facilitation are never read or counted.**

### Supporting signs from the decision record

These show whether a conflict is harming how the team decides. **On their own they never justify stepping in**; they count only beside a performance sign or an unhealthy dynamic.

| Sign | Record (team-level only) | Level |
| --- | --- | --- |
| Several decisions stay open past the dates the team set | Decision record | Supporting (proposal: 3 or more, each over 30 days late) |
| The same decision is reversed back and forth with no new evidence | Decision record (reason for reopening) | Supporting (proposal: twice within 90 days) |
| A decision is made by a vote, a majority or a tie-breaker | Decision record | Supporting; a vote is against principle 10 |
| Decisions are made by one member outside a role the team gave | Decision record, shown as a share of decisions and never the role | Supporting |
| Objections are withdrawn without a reason, or not all members were invited | Decision record, under the privacy rule | Supporting |
| Responsibilities the product needs are held by nobody because the team cannot agree | Responsibility coverage: the number uncovered only, under the privacy rule. Planned cover during a long absence is excluded inside the team. | Supporting (proposal: lasting 60 days) |
| The team's yearly review of member agreements was not held | Yes / no for the team (The Board, answer 4). No count of agreed, open or overdue TMLUs. | Supporting |
| The team's own budget check is skipped | The budget check result's reference in the decision record (G-1) | Supporting |
| A purchase, price, credit or refund above the team's limit is not sent on | The above-limit branch (G-2). It can be read only once the dollar limits exist, which waits for the first operating budget. | Supporting; also a matter in its own right for Finance and Governance |
| A decision breaks a binding constraint, or skips advice such a constraint requires | Decision record, compliance findings | Supporting; handled in its own right by Compliance |

### A dynamic clearly unhealthy for the members (The Board, answer 2)

| Signal | Where it sits | What is passed (never more) |
| --- | --- | --- |
| Organizational well-being's team flag | Organizational well-being (Human Resources): aggregate people-risk signals, never individual data | Normal / concern |
| Complaints about conduct or working relations within the team | Human Resources' complaints handling | The number in a period, under the privacy rule; never who or what |
| Escalations about conduct or working relations | Escalation record: the category of the matter, from P1 | A count, under the privacy rule |
| Members leaving the team by their own choice, or asking to move | Employment & separation, and internal transfers | A team-level rate against the company's rate; never names or reasons |

"Clearly" means two signals together, or one upheld complaint (The Board). How each signal is passed is a Proposal: it needs `mgmt-human-resources`, and `bss-data-management-security` for the privacy rule. Complaint handling and the protection of complainants run on their own routes. A team review never pauses them and never receives a complaint's content.

## 4. When the Management Team steps in

| Performance | Dynamic | What happens |
| --- | --- | --- |
| Fine | Conflict, escalations or supporting signs, but not clearly unhealthy | **Not stepping in** (The Board). The team sees its signs, and support is offered if the team wants it. |
| Underperforms (a serious sign) | Any | **Step in**: support first, then a review if the sign persists (proposal: one more quarter) |
| Any | Clearly unhealthy | **Step in** at once: support, Human Resources' routes for the members, and a review |
| Underperforms | Repeated escalations or supporting signs | **Review** straight away |

**Proposal: what happens on stepping in.**

1. **The team sees its signs at the same time.** Project management assembles the team-health view each quarter and the team agrees it (P2). Product Evolution carries it in the results report, in a section kept apart from the product results. The Management Team reads the same view.
2. **Support first, chosen by the team.** Coaching and facilitation come from Business Support's Coaching & Advice. The team asks for them itself, Business Support reports nothing back before an escalation, and coaching never counts against the team.
3. **Who watches.** Product portfolio management (the candidate Portfolio steward role) reads each results report. Monitoring by rule only puts signals before people.
4. **Review.** The team is heard first, and says itself whether it used any support. A review is not an escalation.
5. **Determination and response** by the Management Team's consensus (Strategy & Governance 11): support, cover, rebuilding, transfer or retirement. A determination ends nobody's employment.

## 5. What does not, on its own, mean a failing team

- Conflict, even high conflict, when the team performs well and the conflict does not harm its members (The Board).
- Asking for coaching or facilitation (The Board).
- One escalation that was handled and then followed.
- A hire the team could not agree after escalation, when it then withdraws the need (K-04).
- Poor results the whole market shares. Those belong to the failing-product review (P-30).
- A member leaving, a long absence under planned cover, or membership changes the team decided itself.
- Slow decisions the team chose on purpose and recorded with a reason.
- A team's honest report of its own problems.

## 6. Proposals carried from the checks

- **P1. Minimum decision record** (adopted in principle, The Board, answer 4; the fields are a proposal from `pt-management`). It holds:
  - the matter, and the date set for it;
  - how it was reached;
  - all members invited (yes / no);
  - the reason for any reopening;
  - whether required advice was sought (yes / no);
  - the budget check result's reference, or "none" (G-1);
  - the category of an escalated matter (a business decision, or conduct and working relations).

  It holds no names, no content and no figures.
- **P2. Team-health view**, in two parts (performance and dynamics). Project management assembles it; Product Evolution only carries it, in its own section of the report.
- **P4. A yearly review of member agreements** (adopted, The Board, answer 4). Only whether the review was held is reported.
- **G-1.** A budget check is linked to its decision by P1's reference field.
- **G-2.** An above-limit purchase, price, credit or refund that is not sent on counts as a supporting sign.
- P3 (TMLU status counts) is **dropped** by The Board's answer 4.

## 7. Agents who must still recheck or agree

- **Must recheck, given the narrower scope:**
  - `pt-management`: P1's fields, including the new escalation category; Project management assembling the view; the yes/no yearly-review sign.
  - `mgmt-team-management`: P3 is dropped, and the yearly review (P4, under the TMLU procedures Governance owns) is now the only member-agreement sign.
  - `mgmt-human-resources`: it has not yet checked. It must confirm how the well-being flag, complaint counts and leaving rate are passed.
  - `bss-data-management-security`: the privacy rule applied to the well-being signals, and whether "yearly review not held" points to one person in a small team.
  - `pt-product-evolution` and `pt-go-to-market`: where the product names its benchmark in its plan, and who supplies the competitive comparison.
- **Agreement still needed (unchanged):**
  - `pt-finance`: the budget check reference field (G-1).
  - `pt-customer-experience`: credits and refunds in G-2.
- **No recheck needed:**
  - `bss-coaching-advice`: its points stand, and "coaching never counts" is now The Board's.
  - `pt-finance` on group G.
- `bss-legal`'s question (is a TMLU status count personal data?) falls away, because no counts are reported.

No named conflict remains. None of this changes a journey's stages or a capability's owner. It changes the inputs of `team-failure-determination.feature`, and it needs a context-map row from Organizational well-being to Product portfolio management in the Management context map.

**Still open, with no new question:** the figures and periods marked as proposals, and the privacy rule's minimum team size. All are for The Board to set, and they can be set with P-30's figures.

## 8. Knock-on effects if adopted

- `team-failure-determination.md` and `.feature`: the inputs become the team-health view, the escalation record and the well-being signals. "Not on its product's results" is replaced by The Board's answer. The entry's open question 5 (teams other than Product Teams) is answered: only Product Teams.
- `team-failure-determination-reserved-to-the-management-team.md`: its first open question is answered, apart from the figures.
- Product Team domain map, open question 5: narrowed to the figures. The Consensus decisions & escalation entries gain P1.
- Management domain map, open question 13: the line "the signs of a failing team" is narrowed to the figures.
