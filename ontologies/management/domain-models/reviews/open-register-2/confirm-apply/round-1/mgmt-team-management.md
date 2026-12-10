---
id: mgmt:review/open-register-2-confirm-round-1-mgmt-team-management
status: draft
owner: mgmt-team-management
---

# Round 1: `mgmt-team-management` (Team Management, Management Team)

These are my answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name me (Q-001, Q-019, Q-021, Q-083), plus Q-014 and Q-047 where they cover codes in my domain. Q-126 and Q-130 cover Technical and Product Team codes only, so I stand aside on them. I checked the decisions in `ontologies/management/domain-models/decisions-steward-survey.md`, `../../CONFIRMATIONS.md`, `../../FINAL-SET.md` and the Management domain map. Nothing here is a decision. Proposals are labelled.

## Q-001: `mgmt.undecided.management-tmlu-not-ratified` (point 15 b)

**Answer: option (a).** The code is removed with no replacement, and precondition 1 is restated as met.

- **Why:** Management domain map open question 2 is resolved: Management Team members have TMLUs, agreed by consensus, with a record-keeping capability in Responsibilities & TMLUs (steward survey Coaching & Advice 13, 7 December 2026). That decision removes the condition the code guards; it doesn't move it anywhere. Confirmation 15 (B) says to retire codes and replace their citations. Here there is nothing to replace them with, and the condition can no longer arise.
- **Exact changes in my domain** (all under `ontologies/management/`):
  - Remove the code's row from the contract tables of `commitment-matching`, `member-departure-handover`, `member-tmlu-agreement`, `member-tmlu-record-keeping`, `new-member-onboarding`, `responsibility-allocation` and `responsibility-coverage-review`.
  - Remove it from the `errors` lists of the same seven tool designs (`tools/operations/<slug>.yaml`).
  - Remove the prose mention in `knowledge-catalog/capabilities/member-tmlu-agreement.md`.
  - Precondition 1 of `contracts/member-tmlu-agreement.md` and `contracts/member-tmlu-record-keeping.md` changes from "Not true today" to: "Management Team members have TMLUs, agreed by the team's consensus (steward survey Coaching & Advice 13); met."
  - In `contracts/errors.md`, retire the code with "no replacement: the condition no longer arises (Coaching & Advice 13); Confirmation 15".
- **Not a replacement:** a member whose TMLU the team has not yet agreed is already covered by `mgmt.not-ready.member-tmlu-not-agreed-by-team` (Strategy & Governance 4, already applied in Step 2). I am not proposing to widen it further.
- **What I need from others:**
  - `mgmt-strategy-governance`: remove the mention in the `tmlu-procedure-stewardship` contract prose.
  - `bss-coaching-advice`: reword the Related note of `bss.undecided.tmlu-commitment-coaching-for-team-without-link` so it no longer cites the retired code. That code's own fate is theirs to decide.

## Q-014: `mgmt.undecided.personal-stake-in-decision`

**Answer: keep it, with its meaning narrowed to two cases.** Retire it only when both cases are answered.

1. **`profit-share-allocation`:** a stake that every member shares in a profit-share split. Confirmation 19 parks this side question as open.
2. **`decision-conflict-handling`:** what standing aside covers. This rests on policy content kept open: mgmt2-078, the scope of standing aside, and mgmt2-059, the content of Governance's conflict-of-interest rule. Both are in Management domain map open question 13, kind P.

A stake held by one member or some members is already handled by Team Management 10: declare it and stand aside, and the item is still decided by consensus. Step 2 applied this, which is why the code was taken out of `corporate-capital-spending-planning` and `team-spending-decisions`. The rewording of the code's meaning in `errors.md` is: "A personal stake that Team Management 10 does not settle: a stake every member shares in a profit-share split (Confirmation 19, parked), or a question about what standing aside covers (mgmt2-078)."

`tech-team-management` decides Technical `profit-share-allocation`, not me. Its use of the code rests on the same parked side question, so I see no conflict.

## Q-019: Do the team's budget check and a vacancy apply to a successor CEO or CTO? (Confirmation 1)

**Answer (Proposal):**

- **Budget check:** yes, it takes part, but as information for the team's view, not as a gate.
  - The Management Team's own operating budget check (`mgmt:capability/operating-budget-planning`, which fills the common budget-check slot) runs on the successor role.
  - Its result goes into the view the team gives the board by consensus. A result of "does not fit" is stated in that view. It does not stop or bind the board's choice and appointment, which sit in Governance.
- **Vacancy:** the role is described through `mgmt:capability/vacancy-definition`, and that is the "describes the role" step of Confirmation 1. The team does not open a vacancy on its own consensus.
  - The role description and the stated need go to the board with the team's proposal of candidates.
  - Point 6 of `policies/hiring-within-corporate-procedures.md` ("the budget-check result binds the vacancy") therefore does not apply to this case, because no team vacancy is opened.

**What this builds on:**

- Team Management 14 said that the team "checks the hire against its operating budget and gives the board its view". Board answer 1 corrected only the wording that a founder is hired (`../../BOARD-ANSWERS.md`, row 1), and Confirmation 1 doesn't mention the budget check.
- Team Management 15 says that a stated need goes straight to the team's own budget check in every team.
- The domain map says the Management Team's operating budget sits in Team budget & profit-share allocation.

**What would change my mind:** if The Board reads Confirmation 1's list of assisting steps as complete, the budget check drops out. That would change only wording, not stages:

- open question 4 of `operating-budget-planning`;
- precondition 1 and open question 6 of the `team-hiring-within-procedures` contract.

Board answer 1 says there is no founder-role branch, variant or deviation in `mgmt:journey/mgmt-member-hiring`.

**What I need from others:**

- `mgmt-strategy-governance`: does the board's appointment take the team's view, including the budget result, as an input?
- `mgmt-human-resources`: does Talent acquisition source the candidates the team screens? Point 6 is its policy, so it should also confirm the reading above.

**On Q-018 (not named to me, but it involves my capability):** I don't think `team-hiring-within-procedures` should pass the appointee to intake. Its hand-over (`hand-over-selected-member`) carries the team's own selection, and here the board chooses. My view, for the owners to decide: the appointment is passed on from Governance. If the owners choose my capability anyway, `hand-over-selected-member` would need a second trigger, "the board's appointment", in place of the team's selection. That needs agreement from `mgmt-strategy-governance` and `mgmt-human-resources`.

## Q-021: The Management Team's profit share (domain map open question 5)

**Answer: keep the wording as applied.** Both halves stay open.

- **Why:**
  - The second open register files the two halves separately, and both are kept open in domain map open question 13: mgmt2-080 (P: how the share is set) and mgmt2-087 (R: who agrees the share, a role question parked until roles are agreed).
  - The recorded decisions say only that the Management Team is in profit sharing and that its share is used for whatever the team decides, with the board's approval (domain map, Decisions from review; subdomain row "Team budget & profit-share allocation"). The board approves the allocation. Approving how the share is used is not the same as agreeing the share itself.
  - No row I can find decides who agrees the share. `mgmt-finance-investor-relations`'s note (line 46 and line 68 of `../mgmt-finance-investor-relations.md`) cites no decision.
- **What would change my mind:** a Decisions from review row, or a row in a `decisions-steward-survey.md` file, that names who agrees the Management Team's share. If one exists, I would accept narrowing the open question to "how the share is set" and closing mgmt2-087.

## Q-047: Matched codes the owning agents rejected and kept open (Management)

These are my rows only.

| Code | Answer |
| --- | --- |
| `management-profit-share-not-set` | **Keep.** It rests on mgmt2-080 (P) and mgmt2-087 (R); see Q-021 |
| `deadlock-decider-not-set` | **Keep.** The route is decided (domain map: Business Support coaching, then the CEO or the CTO by subject; the subjects are settled by mgmt-085), but "weighty enough" is policy content, mgmt2-061 (P). The meaning is already narrowed to that |
| `deadlock-decider-party-to-matter` | **Keep**, see my position below |
| My doubtful list: `hire-outside-procedures-budget-or-rate`, `own-hire-conflict-of-interest`, `decision-record-naming-a-person`, `executive-outcome-recording`, `resignation-recipient-not-named`, `tmlu-facilitation-for-management-team`, `no-consensus-after-direction` | **Keep all.** No recorded decision settles them on my reading: `hire-outside-procedures-budget-or-rate` rests on pt2-065 (P); `own-hire-conflict-of-interest` on mgmt2-059 (P); `resignation-recipient-not-named` on mgmt2-088 (R); `no-consensus-after-direction` is the open question in CLAUDE.md's Known gaps ("what happens if a team still cannot reach consensus after an escalation returns the matter to it"). Confirmation 6 covers a team that still cannot agree after Governance's direction; it does not reach the Management Team's own route, where the direction comes from the CEO or the CTO. I would accept retiring it only if The Board reads Confirmation 6 as covering the Management Team too |

**My position on `deadlock-decider-party-to-matter`:**

- Strategy & Governance 6 has a CEO or CTO who is a party step aside for the other. It covers only another team's escalated matter that falls into the own-deadlock route.
- Applying the same rule to the Management Team's own matter would change a route The Board decided (domain map row "How are the Management Team's own deadlocks resolved?", founder intention I-11).
- It would also leave no decider when both executives are parties. Under the termination row, a matter they decide together has no tie-breaker and goes to the board.

So I don't propose an answer here. **What would change my mind:** The Board saying that Strategy & Governance 6's step-aside rule applies to the team's own matters too, and naming who decides when both executives are parties. With that, I would retire the code.

## Q-083: The Management Team's own risk report to Enterprise risk

**Answer (Proposal), needs agreement from `mgmt-risk-compliance`:** do what the other three teams do.

- **Capability:** add the candidate capability `mgmt:capability/team-risk-reporting` ("Team risk reporting": assembling the Management Team's one risk report for each cycle, "no risk" when there is none, agreeing it by the team's consensus and sending it to Enterprise risk). It is `part_of` `mgmt:subdomain/project-management`, the subdomain where `bss:`, `tech:` and `pt:capability/team-risk-reporting` all sit.
- **Edges:**
  - `mgmt:capability/key-person-dependency-management` `precedes` `mgmt:capability/team-risk-reporting`, the residual-dependency input. This mirrors `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting`.
  - `mgmt:capability/team-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk`.
- **Journeys:**
  - `mgmt:journey/enterprise-risk-reporting-cycle` `uses` it beside the other three teams' fillers.
  - `mgmt:journey/mgmt-key-person-dependency` stage 5 `uses` it, which closes the gap Step 2 reworded there.
- **Context-map row** (subdomain links table, between two domains of the Management Team): Project management (Team Management) to Enterprise risk (Risk & Compliance). Message: "One approved risk report per cycle from the team's Project management ('no risk' when none), with key-person dependency and continuity input; risk insight back". Two-way, the same wording as the three team rows in `context-map.md`.
- **Error code and approval:** no new error code. An approval of the report by consensus follows Strategy & Governance other 19 (what a team reports outward needs its consensus).

**What it builds on:**

- Risk & Compliance 5: "A context-map row runs from each team's Team Management ... to Enterprise risk; each team pushes one approved report per cycle".
- Risk & Compliance 7.
- The three existing rows at `context-map.md` lines 317, 394 and 441.

**What would have to be decided:**

- `mgmt-risk-compliance` agrees the leaving subdomain and the receiving capability (`enterprise-risk-register` `record-risk-report`).
- The steward accepts one more candidate capability.
- The accountable role is a role question; it is parked under open question 13, kind R, and I propose none.
- The cycle and the content of the report are policy content (mgmt2-074, P).

This changes a capability's owner list (a new candidate capability) and a journey's stages (stage 5 of `mgmt-key-person-dependency`).

## Q-126, Q-130

**Stand aside:** they cover Technical and Product Team codes only.

## Cross-team conflicts

None new. The Q-021 disagreement with `mgmt-finance-investor-relations` is inside the Management Team, and I have stated my position above. Its answer changes neither a journey's stages, a capability's owner nor a specification's outcome: it changes only the wording of Management domain map open question 5. It stays parked there.
