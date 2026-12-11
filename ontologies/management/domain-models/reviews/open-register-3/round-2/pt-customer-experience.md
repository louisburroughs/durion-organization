---
id: mgmt:review/open-register-3-round-2/pt-customer-experience
status: draft
owner: Product Team (Customer Experience)
---

# Round 2: pt-customer-experience

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-031 | Can live with | A (candidate) | The branch names `mgmt:capability/above-limit-price-decision`, the same Governance capability as my pt3-025 request, so the two sides match (point B4). |
| mgmt3-047 | Can live with | (b), candidate | It is my own answer too. Both sides of the hand-over raise `pt.not-ready.above-limit-item-not-decided` for an above-limit case (Q-093). The "no value" half stays until mgmt3-075 sets the limit. |
| pt3-019 | Can live with | candidate | Using the existing `pt.not-ready.above-limit-item-not-decided` keeps one Product Team code for every above-limit case, credits and refunds included. |
| pt3-022 | Can live with | Stage 2: candidate. Stage 3: A or B | `pt-product-evolution`'s A also says the Roadmap steward is not a role at stage 3, and "feedback ... as stated needs" follows Q-140. The journey is its domain's, so I accept its wording. |
| pt3-023 | Can live with | A, keep removed (candidate) | Q-140: the body of feedback stays inside Customer feedback & discovery and crosses only as stated needs. |
| pt3-024 | Can live with | B only | A keeps a direct read of the body of feedback by a role in Business analytics, which crosses a domain boundary with no agreed message (context-map rule; Q-140). I could live with A if the Business analyst got the feedback evidence through an agreed message from Customer feedback & discovery (the Q-140 fallback event), naming no person unless the privacy check is done. |
| pt3-025 | Can live with | candidate, with one clarification | Clarification (point B4): Governance's decision event is consumed by `approve-credit-or-refund-decision`. The recorded exception then goes to Revenue collection together with the credit or refund, on the existing contract. No event goes straight from Governance to `refund-and-credit-issuance`, so mgmt3-047 (b) holds as written. |
| pt3-037 | Can live with | candidate | This domain sends emergency messages only while an emergency is declared (C-24, Q-141). It needs the closure event to stop doing so. |
| pt3-046 | Can live with | candidate (bundled rows below) | Q-130 kept all 17 codes open. Context-map rows drawn since then let some of them be narrowed or retired. |
| pt3-046 / code 7 | Can live with | Narrow (candidate) | Rows 70 and 124 carry findings to both Product Evolution subdomains. |
| pt3-046 / code 39 | Can live with | Keep | No row carries an expansion or its analysis. |
| pt3-046 / code 40 | Can live with | Narrow (candidate) | The closure of the customer's environment has a row (101). Ending the subscription or billing, and the confirmation back, have none. |
| pt3-046 / code 44 | Can live with | Keep | None of the code's three items has a row. |
| pt3-046 / code 50 | Can live with | Keep | Row 129 carries account health to the roadmap only. |
| pt3-046 / code 56 | Can live with | Keep until the row is drawn, then retire | Row 70 runs one way only. |
| pt3-046 / code 71 | Can live with | Retire, no replacement | Row 109 (Go-to-Market 10) carries the launch-readiness request and the confirmation back. |
| pt3-046 / code 82 | Can live with | Narrow (candidate) | Row 134 carries recurring unanswered questions, not suspected errors. |
| pt3-046 / code 88 | Can live with | Keep | No row carries an account review to Customer success & accounts. |
| pt3-046 / code 90 | Can live with | Keep until the section 3 row is drawn, then retire | Rows 206 and 207 do not carry training. |
| pt3-046 / code 91 | Can live with | Keep | No row links Customer support and Consensus decisions & escalation. |
| pt3-046 / code 38 | Can live with | Keep | An offer that no set plan covers is a pricing question for Go-to-Market. |
| pt3-046 / code 52 | Can live with | Narrow (candidate) | The settled cases are this domain's own design. Whether a former customer may be contacted depends on Business Support's privacy policy. |
| pt3-046 / code 83 | Can live with | Keep | Product Ontology 13 covers answers, not help content. |
| pt3-046 / code 43 | Can live with | Narrow (candidate) | The above-limit case is settled by Q-093. The measure (pt3-068) and the value (mgmt3-075) are policy content. |
| pt3-046 / code 87 | Not a team question (P) | Agree it moves to P | What support measures and how is policy content, and no source states it. The code stays until that P row is answered. |
| pt3-046 / code 51 | Can live with | Keep | It rests on Business Support's privacy and retention policy, which this domain applies but does not write. |
| pt3-047 / `integration-unbuildable-or-unaccepted` | Can live with | Retire, with the Proposal | Deciding with the customer what follows sits in Customer onboarding & education, under Product Development 10. Nothing reaches production, so customers are not affected without being told. |
| pt3-048 / `pt.undecided.subscription-change-outside-plan-rules` | Can live with | Replace with `pt.declined.subscription-change-outside-plan-rules` | A request outside the plan rules becomes a contract change in Customer terms negotiation. Customer success & accounts can pass the request on and does not decide it. |

## Cross-team conflicts

None. Point B4 (bss3-031, pt3-025, mgmt3-047) is resolved by the clarification in pt3-025: Governance's exception reaches Revenue collection together with the credit or refund, as `mgmt-finance-investor-relations` assumes. It changes no journey stage, capability owner or specification outcome beyond what the three candidates already say.
