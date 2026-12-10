---
id: mgmt:review/open-register-2-confirm-round-3-mgmt-team-management
status: draft
owner: mgmt-team-management
---

# Round 3: `mgmt-team-management`

Item asked of me in [`../ROUND-3.md`](../ROUND-3.md): Q-050, the agreement named by `mgmt-strategy-governance` in round 2 (`ROUND-2-OUTCOME.md`, R3-4): whether the Management Team's Responsibilities & TMLUs consumes `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`, and if so, which operation does.

## Q-050: a Management consumer of `tmlu-procedures-in-force`

**Can live with** the round-2 wording ("`tmlu-procedures-in-force` as a Management consumer is `mgmt-team-management`'s (Responsibilities & TMLUs; format point in Q-051)"). I give the agreement asked of me: a Management consumer is wanted, and it is the following.

- **Consumer:** `mgmt:operation/member-tmlu-agreement/propose-tmlu-draft`. It already takes "The TMLU procedures" from `mgmt:subdomain/governance` as an input (`tools/operations/member-tmlu-agreement.yaml`, line 93; contract `member-tmlu-agreement.md`, Inputs line 45) and already raises `mgmt.not-found.tmlu-procedures-not-in-force`. The event gives that input a source; the input stays `required: open` until the procedures' content is recorded.
- **Format:** Q-051 option B, which has consent: one event, emitted by `mgmt:operation/tmlu-procedure-stewardship/approve-procedure-change`, with a second consumer in the Management Team's Responsibilities & TMLUs (fact text "The TMLU procedures in force"). I can also live with Q-051 option A's second event on `mgmt-strategy-governance`'s condition (same operation, same moment, same fact text). Which form is Governance's to choose; I do not insist on either.
- **Row:** the Management `context-map.md` has no row from Governance to Responsibilities & TMLUs (contract `member-tmlu-agreement.md` open question 3; tool design open question 4). The consumer needs one, between two Management Team domains and not between teams (like row 160 in the other direction): "Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes". Needs agreement from `mgmt-strategy-governance`; drawn by `context-map-cartographer`.
- **Not a consumer:** `record-tmlu-agreed` and the operations of `member-tmlu-record-keeping` consume no event. **Proposal** (builds on Q-051 point 5, where `record-service-level` keeps a fact as an input and consumes no event): `record-tmlu-agreed` reads which version of the procedures was in force when the negotiation opened, as an input fact, so that `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` has something to compare. Adopting it needs only the apply; it is not a condition of my agreement.

What the apply would touch in my domain: `tools/operations/member-tmlu-agreement.yaml` (the input note on line 97 and open question 4, which say no row brings the procedures), contract `member-tmlu-agreement.md` (Inputs line 45, open question 3, the "Cross-domain contracts it relies on" line 111), and the event's consumer list in `tmlu-procedure-stewardship.yaml` (Governance's file).

**Stand aside** on `defence-direction` and `team-capacity-needs-stated` (not my domain) and on the rest of Q-050.

## Objections

None.
