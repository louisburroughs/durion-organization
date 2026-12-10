---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/bss-coaching-advice
status: draft
owner: Business Support Team
---

# Second confirmation cycle, step 1: bss-coaching-advice

Step 1 of [`../APPLY-2.md`](../APPLY-2.md), for the Coaching & Advice domain only (Team & individual coaching, Conflict coaching & advice, Consensus facilitation & escalation support, TMLU facilitation). Sources read: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (items and section 3), and [`../CHOICES.md`](../CHOICES.md) for what each option means.

Items that touch this domain: Q-045 (W-42), Q-103 (C-09, W-52), Q-102 (option A, W-51), Q-049 (C-31 item 1), C-11 item 7 (Q-114), Q-115 (W-29), C-02 (one sentence), Q-052 (other side only), Q-116 (parked). Paths are under `ontologies/business-support/` unless stated. Checks were not run: this pass had no shell.

## Changed

| Item | File | Change |
| --- | --- | --- |
| Q-045 (W-42) | knowledge-catalog/contracts/consensus-facilitation.md | Error row "persistent deadlock" (`pt.undecided.persistent-deadlock-criteria`) removed. Guarantee 4: no persistent-deadlock criterion applies; any member may escalate once facilitation has failed (Conflict 4; Coaching & Advice 1). Open question 7 closed for persistent deadlock (a criterion, if ever wanted, is policy content held by Governance with Coaching & Advice) |
| Q-045 | tools/operations/consensus-facilitation.yaml | `record-facilitation-given`: code removed from `errors`; `open_note` reworded |
| Q-045 | knowledge-catalog/capabilities/consensus-facilitation.md | Exceptions and open question 5 reworded: no criteria needed |
| Q-045 (W-42) | knowledge-catalog/contracts/escalation-readiness-guidance.md | Error row "persistent deadlock" removed. Precondition 1: the team's own statement is taken, no criterion applies. Open question 1 closed |
| Q-045 | tools/operations/escalation-readiness-guidance.yaml | `issue-remaining-steps`: code removed from `errors`; the "named steps" note, `open_note` and the first `open_questions` entry reworded |
| Q-045 | knowledge-catalog/capabilities/escalation-readiness-guidance.md | "How it is done", "Starts when", "Rules it depends on" and open question 1 reworded: no criteria needed (the operating model's "To define" is evidence only) |
| Q-045 | knowledge-catalog/specifications/consensus-facilitation.feature, escalation-readiness-guidance.feature | Header comments only: persistent deadlock dropped from "no scenario covers", with the reason. No scenario changed |
| Q-103, C-09 A (W-52) | knowledge-catalog/contracts/consensus-facilitation.md | Error row for `bss.undecided.consensus-facilitation-for-team-without-link` removed. Input row and Links name the drawn rows (Business Support map: Product Teams table, Technical Team table, own Consensus decisions & escalation row, Management Team table). Open question 1 closed; the cross-domain contracts for those rows are still unwritten |
| Q-103, C-09 A | tools/operations/consensus-facilitation.yaml | `record-facilitation-request`: code removed from `errors`; `open_note` and first `open_questions` entry reworded |
| Q-103, C-09 A | knowledge-catalog/capabilities/consensus-facilitation.md | "Contract" sentence and open question 1 reworded: the rows are drawn; the code is retired |
| C-31 item 1 (Q-049) | knowledge-catalog/contracts/consensus-facilitation.md | Related capabilities: a note that `pt:capability/deadlock-escalation` `requires` this capability, replacing this capability `precedes` it, with the round-3 conditions (tried, not succeeded; not a reserved matter; consensus facilitation only, not conflict coaching, mediation or escalation readiness guidance) |
| C-02 A | knowledge-catalog/contracts/consensus-facilitation.md | Guarantee 4: one sentence saying the board's answer binds the team and is held by the escalation capabilities and Governance, not here |
| C-11 item 7 (Q-114) | knowledge-catalog/contracts/escalation-readiness-guidance.md | Error row for `bss.undecided.escalation-readiness-guidance-for-team-without-link` reworded to the confirmed narrowed meaning (Technical Team, Management Team, Business Support Team itself). Input row, Links and open question 2 now say the Product Team row carries the guidance |
| C-11 item 7 | tools/operations/escalation-readiness-guidance.yaml | Request input note, `open_note` and second `open_questions` entry reworded the same way |
| C-11 item 7 | knowledge-catalog/capabilities/escalation-readiness-guidance.md | "Contract" sentence and open question 3 reworded the same way |
| Q-102 option A (W-51) | knowledge-catalog/contracts/anonymised-pattern-sharing.md | Error row now cites `bss.undecided.privacy-check-before-pattern-sharing` (new, split from `privacy-check-required`; the name is the draft example in the source). Open question 3 says it is policy content for Privacy & data protection (a `not-ready` code replaces it if the policy says yes; it retires if no), and gives the reopening condition from Q-102 |
| Q-102 option A | tools/operations/anonymised-pattern-sharing.yaml | `record-anonymised-pattern`: `errors` now lists `bss.undecided.privacy-check-before-pattern-sharing` instead of `bss.undecided.privacy-check-required`; `open_note` reworded |
| Q-102 option A | knowledge-catalog/capabilities/anonymised-pattern-sharing.md | Open question 3 reworded the same way |

Each changed file has the cited source (`ROUND-2-OUTCOME.md (Q-...)`, `ROUND-3-OUTCOME.md (Q-049)` or `BOARD-ANSWERS.md (C-...)`) added to its `sources`.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`), for the Business Support steward:

| Item | Change |
| --- | --- |
| C-31 item 1 (Q-049) | **Remove** the edge `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation` (now near line 25127; its note "for other matters whether it must come first is open" is out of date). Its replacement, `pt:capability/deadlock-escalation` `requires` `bss:capability/consensus-facilitation`, is drawn in the **Product Team** graph (Product Team steward), with basis "precondition 3, guarantee 3 and the error row `pt.not-ready.consensus-facilitation-not-tried` of the `deadlock-escalation` contract; Strategy & Governance 7; Business Support Coaching & Advice 1". Condition for its `basis`: it names consensus facilitation only, not conflict coaching, mediation or `escalation-readiness-guidance` |
| Q-115 (W-29) | `bss:journey/escalation-support`, `props.outcome`: replace "The Management Team knows which earlier steps (direct discussion, renegotiation, conflict coaching) were taken and can decide its next step" with "Governance (Management Team) knows that consensus facilitation took place, and which other earlier steps (direct discussion, renegotiation, conflict coaching) were taken as information only, never their content or whether the people settled, and can take up the escalation." (wording of `round-1/bss-coaching-advice.md`, Q-115; text only) |

No new node, no stage change and no mode change for this domain.

## Error codes needed

All in `ontologies/business-support/knowledge-catalog/contracts/errors.md` (Business Support steward), except the `pt.` code.

| Item | Code | Action |
| --- | --- | --- |
| Q-103, C-09 A | `bss.undecided.consensus-facilitation-for-team-without-link` | **Retire**, no replacement. Reason: Coaching & Advice 4 and the drawn rows (Business Support map, Product Teams and Technical Team tables). No contract or tool design in this domain cites it now. `domain-models/competency-questions.md` may still mention it (flag for retest) |
| Q-045 | `pt.undecided.persistent-deadlock-criteria` | No Business Support contract or tool design of this domain cites it now. Retirement is the Product Team steward's (W-42); Product Team files still citing it are listed under Other domains' files |
| Q-102 A | `bss.undecided.privacy-check-before-pattern-sharing` | **Add**. Meaning: "Whether a privacy check is required before an anonymised pattern is shared inside Business Support is not decided (policy content for Privacy & data protection)." Raised by `bss:catalog/contract/anonymised-pattern-sharing`. Handling: stop and raise the open question. Basis: Q-102 option A (second confirmation cycle, 10 December 2026). The name is the source's example ("for example"), a draft |
| Q-102 A | `bss.undecided.privacy-check-required` | **Narrow**, do not retire: drop "or a vendor or recruiting partner be engaged" (settled by Data Management & Security 12 and People Enablement 10); keep the meaning "whether a planned feature or process may go ahead without a check" for `data-protection-impact-checks` (the condition of `bss-data-management-security`). Raised by stays `bss:catalog/contract/data-protection-impact-checks` only. Its files are `bss-data-management-security`'s |
| C-11 item 7 | `bss.undecided.escalation-readiness-guidance-for-team-without-link`, `bss.undecided.process-history-outside-team-escalation` | Nothing: the narrowed meanings in `errors.md` are what The Board confirmed. Only the "Confirmation 16" wording in each could add "confirmed by The Board, C-11, 10 December 2026" |

## Context-map links implied

None new. Q-103 rests on rows already drawn (Business Support map, Product Teams table "Consensus facilitation on every matter …" and Technical Team table "Consensus facilitation when the Technical Team's own consensus fails on any matter …"). The Product Team map should mirror the Product Teams row; the cartographer may check that it does.

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `pt-management` | `ontologies/product-team/knowledge-catalog/contracts/deadlock-escalation.md` | "Related capabilities" (round 3 says lines 113 and 115): the `consensus-facilitation` row becomes `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`, the request row keeps `precedes`, and "left for the steward" goes from both (Q-049; C-31 item 1) |
| `pt-management` | Product Team files that still cite `pt.undecided.persistent-deadlock-criteria` (found by grep: `contracts/deadlock-escalation.md`, `contracts/consensus-decision-making.md`, `contracts/facilitation-and-mediation-requests.md`, `contracts/member-removal-from-team.md`, `tools/operations/consensus-decision-making.yaml`) | Remove the citations with no replacement (Q-045, W-42); I have not checked which of these still cite the code rather than mention it |
| `pt-management` | `ontologies/product-team/tools/operations/tmlu-negotiation.yaml` | Q-052: add `direction: consumes` for `bss:event/tmlu-commitment-negotiation-support/facilitation-ended` where the team closes its own request record (`pt:operation/tmlu-negotiation/request-facilitation` or a closing operation), never as a required input or precondition of `record-negotiated-commitments`. The emitter side here needs no change |
| `bss-data-management-security` | `knowledge-catalog/contracts/data-protection-impact-checks.md` (error row, line 65) and `tools/operations/data-protection-impact-checks.yaml` | Q-102 A: keep `bss.undecided.privacy-check-required` with its narrowed meaning; the vendor and partner wording in the row's "When" can drop its vendor part if the owner agrees |

## Open points

| Item | Point |
| --- | --- |
| Q-116 (parked, Work) | `errors.md` row `bss.undecided.tmlu-commitment-coaching-for-team-without-link`: its source still names the deleted `bss:capability/tmlu-commitment-mediation` (open question 6). CHOICES.md lists Q-116 under "Parked, not for The Board now", so it stays open here. The re-point is the Business Support steward's when that item is taken up; this domain does not choose the new source |
| Q-102 | The new code's name is the source's example; if the steward or `bss-data-management-security` prefers another, the three files here change with it. Until the steward adds the code to `errors.md`, `validate_catalog.py` and `validate_tools.py` will report it as undefined |
| Q-102 (P) | Whether a privacy check is required before a pattern is shared inside Business Support is policy content for Privacy & data protection (Management open question 13) |
| Q-045 (P) | A persistent-deadlock criterion, if one is ever wanted, is policy content held by Governance with Coaching & Advice |
| Cross-domain contracts | The drawn consensus-facilitation rows (Product Teams, Technical Team, own team, Management Team) still have no cross-domain contract and no event; not asked by any source in this cycle |
| Information | Stage 3 of `bss:journey/consensus-facilitation` still has the gap "independence of the facilitator is not addressed", which the decision of 7 December 2026 and Coaching & Advice 6 settle. Not in this cycle's sources, so not asked here |

## Proposals

None.
