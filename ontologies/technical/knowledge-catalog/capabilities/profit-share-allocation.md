---
id: tech:catalog/capability/profit-share-allocation
status: accepted
steward: tech:role/team-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/profit-share-allocation]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/bonus-payout
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-044, mgmt4-009, bss4-044)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-12)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-23)
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
---

# Profit-share allocation

Allocating the Technical Team's agreed percentage of total company profits among its members.

Draft. The entry holds no figure and no member's share: an allocation names people and amounts, and it stays in the team's own records.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Technical Team's **Team Management** domain ("The team's operating budget, and allocating its agreed percentage of total company profits", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains of other teams:

- Product economics & profit participation (Business Support Team): "calculation of profit participation under Management's rules".
- Payroll & benefits (Management Team): "payout of what the team allocates".

## Roles

- **Accountable:** Team budget steward (`tech:role/team-budget-steward`), whose responsibility the graph gives as "preparing the team's consensus allocation of its agreed share of company profits". The role prepares; it does not decide.
- **Contributing:** Consensus facilitator (`tech:role/consensus-facilitator`), "Facilitation of the team's consensus on the allocation".
- **Deciding:** the Technical Team's members, by consensus (outcome of `tech:journey/profit-share-allocation-cycle`: "The team's share is allocated among its members by consensus").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with a deterministic secondary mode; provider **in-house**. Reason given there: "How members share profit among themselves is a matter of fairness and trust they must settle; only the arithmetic is rule-based."

## Starts when

The company's profit participation for a period is calculated and the team's calculated share reaches the team (trigger and stage 1 of `tech:journey/profit-share-allocation-cycle`; the calculation is `bss:capability/profit-participation-calculation`, under the profit participation rules the Management Team sets).

## Ends when

The team has agreed, by consensus, how its share is allocated among its members, and the agreed allocation is ready to be paid out through payroll (outcome of `tech:journey/profit-share-allocation-cycle`; `mgmt:journey/profit-share-bonus-payout`, stage 2). The capability pays nothing itself: paying sits in Payroll & benefits (Management Team), in [Bonus payout](../../../management/knowledge-catalog/capabilities/bonus-payout.md).

## Exceptions

Settled by a recorded decision or a domain-map statement:

- **A prepared proposal is not an allocation.** Only what the team has agreed by consensus is the team's allocation; a majority never decides and no vote or tie-breaker settles it ([Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), as far as the sources extend it to every team; Technical domain map, Consensus decisions & escalation).
- **The size of the share is not the team's to set.** The profit participation rules sit in Accounting & financial reporting and Business Support applies them; the team allocates the share it is given ([Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)).
- **Base pay is untouched.** More than base pay comes only through profit sharing, and base pay stays the published rate for the role ([Which profits a member shares in follows the team the member belongs to](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md), point 1).
- **One route to payout.** Bonus payout in Payroll & benefits takes every team's allocation by one route, with the team's recorded decision; the allocation stays the team's, and nothing is paid while consensus fails (Management decisions from the steward survey, Human Resources 13).
- **A profit-rule change is explained before it applies.** Business Support's Financial Advisory tells every affected team the effect before the effective date, on a modelled figure that states the date, with a calculated participation (Business Support decisions from the steward survey, Financial Advisory 11).
- **A failed consensus** goes to Business Support's consensus facilitation, then to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03; an allocation the team agrees needs no outside approval, so the Management Team decides only when the team and facilitation cannot agree, K-06) (Team Management 3; The Board's escalation answers E-0 and E-2, 10 December 2026, `open-register-3/REVISIT.md`).

Not settled; each is an open question below:

- A person's membership of the team changed within the period, or the person has left the team or Durion.
- The agreed allocation does not add up to the team's calculated share.
- Part of the share is to go to something other than the members.
- The allocation is changed or withdrawn after it has been passed on for payout.

## Rules it depends on

- [Which profits a member shares in follows the team the member belongs to](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md) (Management Team, draft): point 4, the Technical Team allocates an agreed percentage of total company profits; point 1, base pay.
- [Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through [Consensus decision-making](consensus-decision-making.md), which the team's own journey uses at its stage 3.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft).
- The code of conduct and the conflict-of-interest rule Governance sets, applied in [Conduct and conflict-of-interest application](conduct-and-conflict-of-interest-application.md) (stage 3 of the team's own journey). Their content is in no catalog.
- No new rule is written with this entry: nothing in a domain map, a "Decisions from review" row or the operating model states one for how the Technical Team shares among its members.

Law on pay is not stated here. The Management catalog holds two external constraints on a bonus once it is paid (tax withholding on a bonus; a bonus and the regular rate of pay; US federal and Canada federal only), and they bind the payout, not this capability. Whether any law bears on *how* members share (see Open questions, 9) has no source in the RAG.

## Used by

- `mgmt:journey/profit-share-bonus-payout`, "Paying the bonuses a team allocates": stage 2, "Allocation of bonuses by the team".
- `tech:journey/profit-share-allocation-cycle`, "Allocating the team's profit share": stage 2, "Preparation of the allocation proposal". Not yet taken through phase 5.

## Specification

[`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)

## Contract

[`../contracts/profit-share-allocation.md`](../contracts/profit-share-allocation.md) (draft)

## Open questions

1. **The basis for allocating among members is not decided** (gap at stage 2 of `tech:journey/profit-share-allocation-cycle`). No source says what an allocation may or may not rest on, or whether the team agrees a standing basis once or the allocation afresh each period.
2. **What the share may be used for.** The graph and the journeys say "among its members"; the operating model gives the Technical Team's share as "experimentation and shared capability" and does not mention payments to members; the domain map says only "allocating its agreed percentage". A decision exists for the Management Team's share ("whatever the team decides") and for a Product Team's (marketing, bonuses or R&D), and none for the Technical Team's.
3. *Closed (Team Management 3, 7 December 2026):* a failed consensus on the allocation goes to Business Support's consensus facilitation, then to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (E-0 and E-2, 10 December 2026, replacing "returns to the team"). The allocation requires the team's consensus (Team Management 2). *Settled (fourth open register, tech4-044):* an allocation the Management Team set is recorded by the team's Consensus facilitator as its decision and passed on by the same one route, with the basis "Management Team decision, K-03, K-06".
4. **Every member has a personal stake in this matter.** The common consensus contract stops on a personal stake (`mgmt.undecided.personal-stake-in-decision`) and the conflict-of-interest rule's content is not recorded, so nothing says how the rule reads when all members are interested. Technical Team Management 8 is superseded by Management Team Management 10 (declare and stand aside), which does not cover the case; The Board parked it as open (open register 2, confirmation 19).
5. **Whom the allocation covers.** How a part period is counted is set by P-08 (The Board, fourth open register, 11 December 2026; draft): the allocated bonus times the days the person was both employed and a member of the team in the period, over the days in the period, with paid leave counted as days employed; the unpaid rest stays in the team's share. Whether a person who transferred or was in development for part of the period shares, beyond that count, is not recorded (the Management policy's open questions). Whether a new hire placed in the team for onboarding is a member for this purpose is open too.
6. **Whether the allocation must add up to the calculated share**, and what happens to a part left unallocated. The graph calls the arithmetic rule-based and no source gives the rule.
7. **How the agreed allocation reaches Payroll & benefits.** The route is decided (one route to Bonus payout with a recorded decision; Human Resources 13), and the row is drawn on both maps (Technical: "Team budget & profit-share allocation | Bonus allocations"; Management: "Technical Team | Payroll & benefits | Bonus allocations from the team's profit-share allocation"; third open register, tech3-040 and A10). *Closed (fourth open register, mgmt4-009 and tech4-044):* the cross-domain contract `team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` and the event `tech:event/profit-share-allocation/bonus-allocations-agreed` carry the allocation with its stated basis; Bonus payout's side is `mgmt-human-resources`' to align.
8. *Closed (second confirmation cycle, Q-054; fourth open register, bss4-044):* the calculated share reaches the team on the mirror row, under Business Support's cross-domain contract, on `bss:event/profit-participation-calculation/profit-participation-issued`, which Business Support now emits with this subdomain as counterpart.
9. **Outside evidence is missing** on whether any pay-equity or non-discrimination requirement bears on how a team shares profit among its members (US federal and the states involved, which are not listed; then Canada). Nothing is stated until a source is in the RAG.
10. **Who in the team may see each member's allocation**, and how long the record is kept, are not recorded (the retention schedule reaches the records each team keeps itself; no period is set for this record).
11. **The percentage and the period** are not recorded (the Management policy's open questions): how often the cycle runs is not known. *Narrowed (P-12, The Board, 11 December 2026):* the Technical share uses the same base as the Management Team's, company-wide distributable profit measured once before any team's participation is deducted; *Settled in part (P-23, option A, fifth open register, 11 December 2026; draft):* the Technical share is paid once a year after the year-end close and the outside audit, as P-12 says for the Management Team's share. Still open: the percentage, set when the first audited yearly accounts are known.
12. **Role question, parked:** who holds the Team budget steward role, and whether a member who holds it may prepare a proposal that includes the member's own share, is for the Management domain map's open questions.
