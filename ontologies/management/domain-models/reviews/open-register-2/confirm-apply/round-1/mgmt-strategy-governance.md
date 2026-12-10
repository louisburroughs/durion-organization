---
id: mgmt:review/open-register-2-confirm-round-1-mgmt-strategy-governance
status: draft
owner: mgmt-strategy-governance
---

# Round 1: `mgmt-strategy-governance`

10 December 2026. These are my answers to the **T** items in [`../QUESTIONS.md`](../QUESTIONS.md) that name `mgmt-strategy-governance`: Q-018, Q-022, Q-030, Q-033, Q-036, Q-038, Q-051, Q-052, Q-066, Q-084, Q-086, Q-087, Q-093, Q-107 and Q-141. I also answer Q-014 and Q-047 where they cover codes in my domain (Strategy, Governance, Product portfolio management, Brand & corporate communications). Q-126 and Q-130 cover no code of mine. Brief: [`../ROUND-1.md`](../ROUND-1.md).

I checked these sources first:

- Management `domain-models/decisions-steward-survey.md` (Strategy & Governance 1 to 14 and other 15 to 20; Conflicts 4 and 11).
- Product Team `decisions-steward-survey.md` (Go-to-Market 7; Management 15).
- Technical `decisions-steward-survey.md` (Talent Development 11).
- [`../../CONFIRMATIONS.md`](../../CONFIRMATIONS.md) and [`../../FINAL-SET.md`](../../FINAL-SET.md).
- The Management context map.
- My step 2 notes, [`../mgmt-strategy-governance.md`](../mgmt-strategy-governance.md).

I read the round-1 files already written by `bss-team-management`, `mgmt-team-management`, `tech-team-management`, `tech-experimentation-innovation`, `pt-customer-experience`, `bss-legal`, `bss-coaching-advice` and `bss-financial-advisory` so that my answers line up with theirs. Material I invented is labelled **Proposal**. I give no policy content: no figures, limits, periods or rule text.

## Summary

| Id | Response | In one line |
| --- | --- | --- |
| Q-018 | Answer (**Proposal**) | Governance passes the appointee, from `board-reporting`, on drawn row 168. `team-hiring-within-procedures` does not. |
| Q-022 | Answer | Option A: do not draw the edge. The contract's precondition 4 and its error code carry the dependency. |
| Q-030 | Answer (**Proposal** for the rows) | Direction returns the matter to the team. It binds only on a legal obligation, a risk above appetite or a reserved matter. |
| Q-033 | Answer (**Proposal**) | Yes, every team keeps a copy. Governance holds the original only. |
| Q-036 | Answer (**Proposal**) | Employment & separation sends the notice, when the member is told. Governance sends no separate request. |
| Q-038 | Answer (**Proposal**) | `pt:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`, with a condition. |
| Q-051 | Answer (my events only) | Code and rule events go to `consensus-decision-making`. Procedures go to `tmlu-procedure-guidance`. Limits go to `delegated-limits-publication`. |
| Q-052 | Answer (my events only) | I name the receiving subdomains. The Product Team agents name the operations. |
| Q-066 | Already settled | FINAL-SET mgmt2-010. The edge is drawn with its condition. Keep it. |
| Q-084 | Answer (**Proposal**) | Strategy agrees, by Management Team consensus, in `strategic-partnership-planning`. The Technical Team runs the partnership. |
| Q-086 | Answer (**Proposal**); binding to be confirmed by The Board | The answer comes back through Governance on the same rows, made two-way. I hold that the board's answer binds. |
| Q-087 | Already settled (route); Answer for Governance's operations (**Proposal**) | The team sends the matter. Governance puts it to the board and returns the answer. |
| Q-093 | Already settled | Yes. I agree with `pt-customer-experience`'s carry-through, and retire `credit-or-refund-above-pricing-limit` with `mgmt-finance-investor-relations`. |
| Q-107 | Answer | Confirm and retire both codes. Widen the contract to registrations (**Proposal** for my operations). |
| Q-141 | Answer | One emitter: `emergency-communications-coordination`. `corporate-communications` drops its event. I agree with `incident-intake-and-reporting` as the receiver. |
| Q-014 | Not a team question (P), parked | My files no longer cite the code. The side question is the content of Governance's conflict-of-interest rule. |
| Q-047 | Answer (my codes) | Keep `ip-assignment-signatory` (R) and `announcement-personal-or-restricted-content` (P). Stand with `mgmt-team-management` on the two deadlock codes. |

## Answers

### Q-018: which capability passes the board's appointee to new-hire intake

**Answer (Proposal): a Governance capability, `mgmt:capability/board-reporting`, on the drawn row 168 of the Management context map (Governance to Talent acquisition). `team-hiring-within-procedures` does not pass the appointee.**

Why:

- Confirmation 1 says the board chooses and appoints, and the appointment sits in Governance. The team's part ends when it has screened and proposed candidates and given its view.
- `board-reporting` "brings back [the board's] oversight and approvals" (graph description).
- My step 2 change already makes `board-reporting` carry the team's proposal to the board (contract guarantee 11). The appointment returns the same way.
- `mgmt:capability/corporate-records-keeping` records the resolution and the register of officers. It does not hand anything over.
- I agree with `mgmt-team-management` (its round-1 file, on Q-018): `hand-over-selected-member` carries the team's own selection, and here the board chooses.

Exact changes, if adopted:

1. Graph (Management): `mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`.
   - props `condition: "Only for the board's appointee as successor CEO or CTO"`
   - props `basis: "open-register-2 CONFIRMATIONS.md (1); Management context map, Governance to Talent acquisition (row 168)"`
   - It is `precedes`, not `requires`, because almost no intake starts this way.
2. `tools/operations/board-reporting.yaml`: add a command `mgmt:operation/board-reporting/hand-over-board-appointment` (draft name, Confirmation 17).
   - `ai_agent: none`.
   - Input: the board's resolution appointing the successor, from the board.
   - Output: the appointee, to `mgmt:subdomain/talent-acquisition`, with personal data.
   - It emits `mgmt:event/board-reporting/board-appointee-handed-over`. `mgmt-human-resources` names the consuming operation in `new-hire-intake`.
3. `board-reporting` contract: add an output row "The board's appointee, for new-hire intake", and a guarantee that nothing is handed over before the resolution is recorded in Corporate records keeping.

On `mgmt-team-management`'s question to me (does the board take the team's view as an input?): yes. The board-reporting contract's input "A matter for the board's approval" already names Membership & hiring's proposal, with the team's view. Whether that view includes the budget check is Q-019 (`mgmt-team-management`, `mgmt-human-resources`). Governance carries whatever the team's view contains.

Needs agreement from `mgmt-human-resources` (the receiving side). To be checked against the founding documents once they are in the RAG (Q-020, E).

### Q-022: edge between `investment-case-management` and `capital-allocation`

**Answer: Option A. Do not draw `investment-case-management` `requires` `capital-allocation`.** The existing `mgmt:capability/capital-allocation` `requires` `mgmt:capability/investment-case-management` stays.

Why:

- The existing edge rests on Strategy & Governance 12 ("a funding envelope requires authorization") and on `capital-allocation` precondition 2. Both are still true.
- The dependency in the other direction is narrower: deciding a team's funding request needs Capital planning's *part* of the answer (Confirmation 9). The contract already carries it:
  - precondition 4 of `investment-case-management`;
  - the code `mgmt.not-ready.funding-request-capital-planning-part-missing`;
  - the input of `record-funding-request-decision` from `mgmt:subdomain/capital-planning`.
- Option B would drop a true dependency to draw a narrower one.
- Option C (`precedes` or `triggers` from `capital-allocation` to `investment-case-management`) makes a reciprocal pair with the existing `requires`. The Technical steward rejected the same kind of pair in Q-121.

**What would change my mind:** if `mgmt-finance-investor-relations` splits Capital planning's funding-request part into its own capability, I would accept `investment-case-management` `requires` that capability. It would not form a cycle.

Needs agreement from `mgmt-finance-investor-relations`.

### Q-030: does Governance's direction on an unagreed risk treatment bind a Product Team, and on which row?

**Answer.** Strategy & Governance other 18, read with Strategy & Governance 6, gives the binding half:

- Governance's direction returns the matter to the team. The team decides the treatment by consensus, with the direction as an input.
- The direction binds only in three cases:
  - **(a)** the treatment meets a legal obligation ("a treatment meeting a legal obligation binds"). Legal obligations are among the constraints a team must accept as they are (CLAUDE.md, context-map rules).
  - **(b)** the risk is above appetite. "A risk above appetite is never accepted" (founder intention: nobody accepts it), so the team may not choose to accept it.
  - **(c)** the matter is a reserved matter (Strategy & Governance 6).
- If the team still cannot agree after the direction, Confirmation 6's route applies: Governance puts the matter to the board.

**Rows (Proposal), for `context-map-cartographer` in both maps:**

- Widen the back half of Management row 293 ("Product Teams | Governance | ... back"): add "and Governance's direction on a risk treatment not agreed with Enterprise risk, binding only on a legal obligation, a risk above appetite or a reserved matter".
- Enterprise risk is told the same direction. The row it travels on is `mgmt-risk-compliance`'s to name: either the Enterprise risk to Governance row made two-way (Q-080), or a widened row 159.

Needs agreement from `mgmt-risk-compliance` and `pt-management`. The existing code `mgmt.declined.risk-treatment-disagreement-to-governance` stays as it is.

### Q-033: does the team keep a copy of the TMLU original it hands to Governance?

**Answer (Proposal): yes, in every team.** The member's team keeps a copy in its own Responsibilities & TMLUs and records the fact of the hand-over. Governance holds the original only.

This brings the four teams into line:

- Management: mgmt2-065 and the note under the FINAL-SET table.
- Technical: Management row 446, "the team keeps a copy".
- Business Support: `bss-team-management`'s round-1 answer.
- Confirmation 2: "Business Support follows the same rule".

Governance needs nothing from the copy and does not forbid it.

What it changes on my side, in `tmlu-procedure-stewardship` (contract, tool design `record-original-custody`): the input note for the original adds "the team keeps a copy". No error code is needed.

Still open, and not mine:

- How long the copy is kept is policy content (P) for Records management & retention.
- What happens to the original after the case is `mgmt.undecided.original-tmlu-after-case` (kept open).

Needs agreement from `pt-management` for the Product Team.

### Q-036: who tells a team that a termination case has started and asks for the original, and on which row

**Answer (Proposal): Employment & separation tells the team. Its notice is also the team's cue to hand the original to Governance. Governance sends no separate request.**

- The Product Team's Management 15 decides that the team learns of every departure from Employment & separation, "in a termination ... when the member is told, never before". Management row 331 already carries it: "Notice of any departure (in a termination, when the member is told)".
- A separate request from Governance would be a second message revealing the same fact. It would also risk breaking Management 15's timing.
- Confirmation 2 says the original comes "from the member's team". Governance only receives it, on rows 334, 408 and 446.
- If the original does not arrive, Governance follows up with the team under the existing `not-held` row of `tmlu-procedure-stewardship`.

Exact changes:

1. Management row 331 (and its Product Team mirror): add "; in a termination, the notice is also the team's cue to hand the member's original TMLU to Governance".
2. Draw the same row for the Business Support Team and the Technical Team, which have none ("Employment & separation | Notice of any departure (in a termination, when the member is told), the team's cue to hand the original TMLU to Governance | Out to the team"). This needs `mgmt-human-resources` and `context-map-cartographer`.
3. `bss-team-management`'s draft input `from: mgmt:subdomain/employment-separation` stays as it is (its round-1 file).

Needs agreement from `mgmt-human-resources`, the sender. See Cross-team conflicts 1 for the tension with Confirmation 2's "when a termination case starts".

### Q-038: typed edge from `pt:capability/tmlu-record-keeping` to Governance

**Answer (Proposal).** The Governance capability is `mgmt:capability/tmlu-procedure-stewardship`. It "holds the original TMLUs for cases that lead to termination", and its operation is `record-original-custody`. The target is not `termination-decision`, which is `mgmt-human-resources`' capability in Employment & separation. Governance passes the original to it on the existing row 84.

The edge, in the Product Team graph:

- `pt:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`
- props `condition: "Only when a termination case concerning the member starts: the team hands the original before Governance records custody"`
- props `basis: "open-register-2 CONFIRMATIONS.md (2); Management context map row 334"`

Why `precedes`:

- Not `requires`: stewardship's procedure work does not depend on it.
- Not `triggers`: the hand-over follows Employment & separation's notice (Q-036). It does not start stewardship.

For consistency, the same edge from `bss:capability/tmlu-record-keeping` and `tech:capability/tmlu-record-keeping`, each in its own team's graph. That needs `bss-team-management` and `tech-team-management`.

The steward's `termination-decision` `governed_by` edge (Q-039) is a B item and is not affected.

Needs agreement from `pt-management`.

### Q-051: Business Support `consumes` rows (Governance's events only)

**Answer.**

- **`code-in-force-for-business-support` and `rule-in-force-for-business-support`:** I can live with `bss-team-management`'s proposal. Both are consumed by `bss:operation/consensus-decision-making/request-team-decision`, on `mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`. It fits Strategy & Governance 3: the deciding team applies the check itself.
- **`tmlu-procedures-in-force`:** I agree with `bss-coaching-advice`: `bss:operation/tmlu-procedure-guidance/check-procedures-received`, on `governance-to-tmlu-facilitation-tmlu-procedures`.
  - On `bss-team-management`'s request for a second event to its Responsibilities & TMLUs: **Proposal:** no second event. The one event gets a second consumer, and Governance adds a cross-domain contract on row 339 ("TMLU procedures, out to the team") for Responsibilities & TMLUs. "Published once, sent to both" is the pattern of Strategy & Governance other 18.
  - Which operation consumes it is `bss-team-management`'s choice.
- **`limits-set`:** the consumer is `bss:capability/delegated-limits-publication`, not `service-catalog-publication`. Strategy & Governance 5 says the limits are published once through the service catalog, and that capability is the one that publishes "the limits the Management Team sets". `bss-service-management` names the operation, on `governance-to-service-catalog-service-levels-delegated-limits`.
- **Other rows** (`service-agreement-changed`, `frameworks-published-for-training`, People Enablement's): **Stand aside.**

### Q-052: Product Team rows with no exact receiving operation (Governance's, Strategy's and Product portfolio management's events only)

**Answer:** I name the receiving subdomain and the capability that fits from my side. The operation is the Product Team agent's to name (Confirmation 23).

| Event | Receiving Product Team capability (agent) |
| --- | --- |
| `mgmt:event/new-venture-authorization/venture-decision-returned` | `pt:capability/new-venture-proposal` (`pt-product-evolution`), on `product-portfolio-management-to-new-product-ontology-proposals-venture-decisions` |
| `mgmt:event/strategic-theme-setting/strategic-themes-published` | `pt:capability/roadmap-prioritization`, Product roadmap & improvement (`pt-product-evolution`) |
| `mgmt:event/product-cover-arrangement/cover-arranged` and `.../product-returned-to-team` | Product succession & continuity (`pt-product-evolution`). Cover hands the product over and back, so `pt:capability/product-handover` fits from my side. |
| `code-in-force-for-product-teams` and `rule-in-force-for-product-teams` | `rule-in-force` to `pt:capability/conflict-of-interest-handling`. `code-in-force` to `pt:capability/consensus-decision-making`, or to conflict-of-interest-handling if `pt-management` prefers one receiver, as Business Support did (`pt-management`) |

Other events in Q-052: **Stand aside.** The emergency message is Q-141.

### Q-066: `pt:capability/price-setting` `precedes` `above-limit-price-decision`

**Already settled:** [`../../FINAL-SET.md`](../../FINAL-SET.md), row mgmt2-010 (Option A, `mgmt-strategy-governance` and `pt-go-to-market`). **Keep it.**

The edge is in the Product Team graph with `basis` (FINAL-SET pt-022; mgmt2-010) and the condition "Only for a price, credit or refund outside the team pricing limit". Nothing to remove or redraw.

### Q-084: research partnership, which Management subdomain agrees, and the two rows

**Answer (Proposal): Strategy agrees.** The decision is the Management Team's consensus: Strategy & Governance 1 makes consensus the default, and a research partnership is not in the board's reserved set. It is recorded in `mgmt:capability/strategic-partnership-planning`. That capability's scope ends "up to the point a partnership is agreed". I accept `tech-experimentation-innovation`'s proposal.

- **No conflict with the domain map.** Line 168 puts *running* a strategic partner out of scope. Under this proposal the Management Team only agrees. Running sits in the Technical Team's Research partnership coordination.
- **Not Governance.** Agreeing to a partnership is not a signature. The research agreement is signed by Contract support within its delegated limit (conflict 10), or above it through `above-limit-contract-signature` in Governance.
- **Rows:** I accept the proposed Technical/Management row, "Technology research & experiments | Strategy | request for agreement; the agreement or the refusal with its reason, back | Two-way". The Contract support row is `bss-legal`'s.
- **Order:** Talent Development 11 requires both the agreement and the research agreement before anything is shared.
- **Graduate feedback** (Talent Development 11 asks for my agreement): I agree that it is given from Talent Development's facts. What it may contain about a person is Business Support's privacy policy (`bss-data-management-security`), not Governance's. The disclosure gate applies only to the corporation's information, not to that feedback.

`strategic-partnership-planning` then gains the input "a request for a research partnership, from Technology research & experiments" and the output "the agreement or refusal". The operation names are draft.

### Q-086: what comes back from the board, and does it bind the team?

**Answer (Proposal), with the binding half for The Board to confirm.**

**Return flow:**

- The board's answer comes back through Governance. `board-reporting` brings it back, as it does every board approval. Governance returns it to the team on the same rows that carried the matter out (Management rows 333, 407 and 449, and their mirrors), made **two-way**: "...; the board's answer back through Governance".
- Governance's operations are given under Q-087.
- What the teams have proposed on their side fits this flow:
  - `bss-team-management` records it as an outcome kind of its own, "the board's answer", never as the team's consensus.
  - `tech-team-management` adds `record-board-answer`.
- No personal data: the members' positions sent out are not repeated in the return.

**Does it bind (my position):**

- The board's answer binds the team on that matter. The team records it as a received decision, not as its consensus.
- Grounds:
  - Confirmation 6 makes the board the last step. No step after it is recorded.
  - FINAL-SET tech-066 lets the status quo stand only while the matter is with The Board.
  - Principle 10 forbids a tie-breaker *inside* a team, not above it.
  - The board already sits above the Management Team, whose direction binds on a reserved matter (Strategy & Governance 6).
- If the answer were direction only, the matter could loop with no end.

This defines the board's own power over a team's matter, which is reserved authority and may turn on the founding documents (`governance/`, drafts, not yet checked). So I ask the main session to put this half to The Board as a confirmation, not to settle it in a team round.

**What would change my mind:** a founding document or a Board answer that limits the board to direction on a team's own matters. Then Governance must name what ends the matter, and I would propose that the status quo stands.

Needs agreement from `pt-management`, `bss-team-management` and `tech-team-management`, so that all three teams use one return flow.

### Q-087: who holds the step "refer an unresolved matter to The Board"

**Already settled (route):** CONFIRMATIONS row 6, "through Governance, which puts the matter to the board". The team's step is only to send the matter to Governance. Putting it to the board is Governance's step.

- Product Team: the sending is a `pt-management` operation in `deadlock-escalation`. It names it.
- Technical: I agree with `tech-team-management`'s rewording of `record-board-referral` (output to `mgmt:subdomain/governance`, not to `mgmt:role/board-member`).

**Answer (Proposal), Governance's operations, in `tools/operations/escalated-deadlock-resolution.yaml`.** This capability already holds the matter's history.

1. `mgmt:operation/escalated-deadlock-resolution/propose-board-referral`
   - Kind: command, `ai_agent: none`.
   - Input: a matter a team still cannot agree after an escalation's outcome returned it, with each member's position, from the team's Consensus decisions & escalation.
   - Output: the matter for the board pack, to `mgmt:operation/board-reporting/propose-board-pack`.
   - Precondition: an outcome was returned to the team earlier. This keeps the route from skipping Governance's direction.
2. `mgmt:operation/escalated-deadlock-resolution/hand-over-board-answer`
   - Kind: command, `ai_agent: none`.
   - Input: the board's answer, from `board-reporting`.
   - Output: the answer, to the team.
   - It emits `mgmt:event/escalated-deadlock-resolution/board-answer-returned` on each team's escalation contract.
   - Consumers: `pt-management`'s operation; `bss:operation/consensus-decision-making/record-consensus-outcome`; `tech:operation/escalation-to-management/record-board-answer`.

Both are draft names (Confirmation 17), and both verbs are on the allowed list. The cross-domain escalation contracts gain the return row.

### Q-093: credit or refund above the team pricing limit

**Already settled: yes, it takes the Go-to-Market 7 route, a request to Governance.**

- Strategy & Governance 5: "credits and refunds under pricing". The Governance subdomain text says the same: "Service credits and refunds fall under the team pricing limit".
- FINAL-SET pt-022: Governance approves "that one price (or credit or refund) as a recorded exception".
- mgmt2-010: the edge's condition names credits and refunds.
- `mgmt:capability/above-limit-price-decision` already decides "a price, service credit or refund above the team pricing limit".

**Carry-through (my side):**

- I confirm that `above-limit-price-decision` takes the request from Customer success & accounts as well as from Price setting.
- I agree with `pt-customer-experience`'s edge `pt:capability/service-credit-and-refund-decisions` `precedes` `mgmt:capability/above-limit-price-decision`, with its condition.
- The `above-limit-price-decision` contract's request input names both senders.
- **Row:** widen Management row 293 from "requests for a price outside the team pricing limit" to "requests for a price, credit or refund outside the team pricing limit". This is one widened row rather than a new one, since the Management map's team rows name the team, not its subdomain. The Product Team side names Customer success & accounts (`context-map-cartographer`).
- **Code:** I agree to retire `mgmt.undecided.credit-or-refund-above-pricing-limit`, replaced in its contract by `pt.not-ready.above-limit-item-not-decided`. Retiring it needs `mgmt-finance-investor-relations`, which owns `refund-and-credit-issuance`.
- The limit's value stays policy content.

### Q-107: the drawn IP rows, and widening the IP assignment contract

**Answer: confirm and retire both codes. I agree with `bss-legal`.**

- `bss.undecided.ip-assignment-decision-return-message` is answered by Management row 342: "IP assignments and registrations for approval, and the decision back". Strategy & Governance 13 makes Product portfolio management approve and record a decline. The decision returns on that row.
- `bss.undecided.ip-record-report-to-owner` is answered by Conflict 11: "the one IP record is kept in Intellectual property support for it. There is no second register." Product portfolio management reads the record where it is kept. Nothing passes as a report.

**Widening to registrations: yes.** Strategy & Governance 13 and Conflict 11 put registration approval with Product portfolio management on the same row 342. One cross-domain contract should cover both. Keep its id and widen its scope and title.

**Proposal, on my side (`tools/operations/ip-ownership-and-assignment-approval.yaml` and its contract):**

- Add `approve-ip-registration` and `decline-ip-registration`, mirroring the assignment pair (approval ends at "approved"; a decline is recorded with its reason).
- They consume the Business Support event for a prepared registration, which `bss-legal` names from `ip-registration-preparation`.
- Remove "approves a registration" from the file's open note. "Keeps an IP register" is settled by Conflict 11, so it comes out of the open note too.
- The signatory stays open (Q-047).

### Q-141: which capability delivers the approved emergency message

**Answer: the one emitter is `mgmt:event/emergency-communications-coordination/emergency-message-approved`.**

- `corporate-communications` stops emitting `mgmt:event/corporate-communications/emergency-message-approved`. Remove it from `corporate-communications.yaml`, and remove that event's row from the cross-domain contract `brand-corporate-communications-to-customer-support-emergency-messages`.
- Why:
  - Strategy & Governance 10 says "in an emergency the approved outside message governs". Emergency communications coordination is the capability that approves what Durion says in a declared emergency.
  - Corporate communications covers ordinary outside communications.
  - Both journeys with an emergency stage use emergency-communications-coordination (`mgmt:journey/emergency-communications` stage 5; `pt:journey/incident-customer-communication` stage 4).
- On the receiver, I agree with `pt-customer-experience`: `pt:capability/incident-intake-and-reporting`, operation `issue-emergency-message`.
- The note in `emergency-communications-coordination.yaml` about the overlap, and contract open question 4, are then settled.
- Both emitters are in my domain (Brand & corporate communications). `mgmt-risk-compliance` (emergency declaration) has no emitter here. I name it only for its agreement that the declared emergency stays its input.

### Q-014: `mgmt.undecided.personal-stake-in-decision`

**Not a team question (P), parked.**

- My files no longer cite the code: it was removed from `new-venture-authorization` and `conflict-of-interest-rule-setting` at step 2.
- Whether a share that every member receives (a profit-share split) is a stake to stand aside from is the content of Governance's conflict-of-interest rule. It is the same kind of question as mgmt2-059 (P), and Confirmation 19 parks it.
- When it is answered, the Management code and `bss.undecided.own-personal-stake-in-decision` should retire together, as `bss-team-management` asks.

### Q-047: codes in my domain kept open

| Code | Answer |
| --- | --- |
| `ip-assignment-signatory` | **Keep: R.** Strategy & Governance 13 says "a listed signatory then signs" but names no one. It is the same role question as `transaction-signatory-not-named` and `above-limit-signatory-not-named` (Management open question 13). Merging the three into one code is for the steward once the role is agreed. |
| `announcement-personal-or-restricted-content` | **Keep: P.** Human Resources 12 covers only the frameworks' announcement. What an internal announcement may hold about a person rests on Business Support's privacy policy. What it may hold of restricted corporate matter is the content of Governance's disclosure policy. Both are rule content. |
| `deadlock-decider-not-set`, `deadlock-decider-party-to-matter` | **Stand with `mgmt-team-management` (keep).** Strategy & Governance 6's step-aside covers the Management Team resolving *another team's* matter. Extending it to the team's own deadlocks would change the route The Board decided (founder intention I-11). That is for The Board, not this round. |
| `management-profit-share-not-set`, `team-budget-not-available-for-spend-report` | **Stand aside** (not my domain). |
| My doubtful list | No change from step 2. The moved codes and the four Strategy & Governance 1 codes are Q-012 and Q-013 (B). |

## Proposals

Each proposal below is labelled at its item. Here is what each builds on, and what would have to be decided to adopt it:

- **Q-018:** `board-reporting` `precedes` `new-hire-intake` and the operation `hand-over-board-appointment`. Built on Confirmation 1 and row 168. Needs `mgmt-human-resources`.
- **Q-030:** the widened rows. Built on Strategy & Governance 6 and other 18. Needs `mgmt-risk-compliance` and `pt-management`.
- **Q-033:** every team keeps a copy. Built on mgmt2-065 and Confirmation 2. Needs `pt-management`.
- **Q-036:** Employment & separation's notice as the cue, and the mirror rows for Business Support and the Technical Team. Built on Product Team Management 15 and Confirmation 2. Needs `mgmt-human-resources`.
- **Q-038:** the edge. Built on Confirmation 2 and row 334. Needs `pt-management`.
- **Q-051:** one TMLU-procedures event with two consumers. Built on Strategy & Governance other 18's pattern. Needs `bss-team-management`.
- **Q-084:** Strategy agrees in `strategic-partnership-planning`. Built on Talent Development 11 and Strategy & Governance 1. Needs `tech-experimentation-innovation`.
- **Q-086 and Q-087:** the return flow, Governance's two operations and the binding answer. Built on Confirmation 6 and FINAL-SET tech-066. The binding half needs The Board.
- **Q-093:** the widened row 293. Built on Strategy & Governance 5 and FINAL-SET pt-022.
- **Q-107:** the registration operations. Built on Strategy & Governance 13 and Conflict 11. Needs `bss-legal`.

## Not in this round (B items that name me), for the record

- **Q-010:** if The Board asks, I take option A. I would rename `decide-funding-request` to `record-funding-request-decision` (same inputs, approval block and event), and keep the standard verb list.
- **Q-012 and Q-013:** my step 2 recommendation stands. Retire the three moved codes. The four further Strategy & Governance 1 codes are The Board's to read.

## Cross-team conflicts

1. **When the original TMLU passes (Q-036).**
   - Confirmation 2 says the original passes "when a termination case starts". Product Team Management 15 (Product Team `decisions-steward-survey.md`) says the team is told of a termination only "when the member is told, never before". Management row 84 says the case "draws on the original".
   - If the case needs the original before the member is told, it cannot have it from the team without breaking Management 15.
   - My proposal keeps Management 15's timing, so the original reaches Governance when the member is told.
   - **Changes a specification's outcome:** when custody passes in `tmlu-procedure-stewardship` and the teams' `tmlu-record-keeping`, and possibly a stage of `mgmt:journey/termination-tmlu-custody`. Goes to the steward with `mgmt-human-resources` and `pt-management`.
2. **Whether the board's answer binds a team (Q-086).**
   - No recorded decision says. My position (binds) matches `bss-team-management` and `tech-team-management`. `pt-management` has not answered yet.
   - **Changes a specification's outcome** (what the teams' escalation contracts guarantee after the board answers) and **a journey's stages** (a return stage in each team's escalation journey). Goes to The Board.
3. **`investment-case-management` / `capital-allocation` (Q-022).**
   - My Option A differs from `mgmt-finance-investor-relations`' proposed `requires`.
   - **Changes none** of a journey's stages, a capability's owner or a specification's outcome: precondition 4 already carries the rule. If not agreed, park it in the Management domain map's open questions.
4. **Research partnership (Q-084).** No conflict on my reading. A research partnership is agreed in Strategy and run in the Technical Team. That fits domain map line 168. **Changes none.**

## Open questions and knock-on effects

- **If Q-018 is adopted:** the Management graph (edge); `board-reporting` contract and tool design; `new-hire-intake` (`mgmt-human-resources`). Then run `generate_tools.py`.
- **If Q-036 and Q-038 are adopted:** Management rows 331 (widened) and two new mirror rows (Business Support, Technical), in both teams' maps; the Product Team graph edge (and the Business Support and Technical ones); then run `generate_diagrams.py`.
- **If Q-086 and Q-087 are adopted:**
  - `escalated-deadlock-resolution.yaml` and its contract (two operations, one event, one precondition);
  - `board-reporting.yaml` (`propose-board-pack` takes the referral);
  - rows 333, 407 and 449 made two-way in all four maps;
  - each team's escalation contract.
- **If Q-107 is adopted:** `ip-ownership-and-assignment-approval` contract and tool design; Business Support `errors.md` (two retirements); `ip-assignment-preparation` and `ip-recording` (`bss-legal`).
- **If Q-141 is adopted:** `corporate-communications.yaml`; the cross-domain emergency-messages contract; `emergency-communications-coordination.yaml` (note and open question 4).
- **Role questions still parked in Management open question 13:**
  - who covers the governance role when its holder is the member concerned (Q-037);
  - who signs an IP assignment;
  - who records the board's appointment.
- **Evidence still needed:** the founding documents, for Confirmation 1 and for the board's power over a team's matter (Q-086).
