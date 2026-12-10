---
id: mgmt:review/open-register-2-confirm-round-1-bss-people-enablement
status: draft
owner: bss-people-enablement
---

# Round 1: bss-people-enablement

People Enablement only (People-practice training & materials, Candidate screening support, Recruiting partner sourcing). Read: [`QUESTIONS.md`](../QUESTIONS.md), [`ROUND-1.md`](../ROUND-1.md), this agent's carry-through notes [`../bss-people-enablement.md`](../bss-people-enablement.md), [`../stage3-business-support.md`](../stage3-business-support.md), [`../stage3-product-team.md`](../stage3-product-team.md), [`../pt-management.md`](../pt-management.md), [`../lists-product-team.md`](../lists-product-team.md), `ontologies/business-support/domain-models/decisions-steward-survey.md` (People Enablement 1, 2, 5, 9, 10; Data Management & Security 12), and the tool designs named below. No decision in `../../CONFIRMATIONS.md`, `../../FINAL-SET.md` or the teams' `decisions-steward-survey.md` settles any of the items below (checked by search for the request, end-of-hiring and framework events).

The T items naming this agent: Q-051, Q-052, Q-101, Q-112, Q-113. Q-114 names this agent but is a B item, so it is not answered here. Of Q-014, Q-047, Q-126 and Q-130, none covers a code in People Enablement.

Paths are under `ontologies/business-support/` unless they say otherwise.

## Answers

### Q-051 [T, BS]: Business Support `consumes` rows needing a choice (this agent's parts only)

**Answer, for `frameworks-published-for-training`:** one `consumes` row in `tools/operations/role-and-pay-framework-alignment.yaml`:

| Field | Value |
| --- | --- |
| id | `mgmt:event/role-and-pay-frameworks/frameworks-published-for-training` |
| direction | consumes |
| fact | "The role and pay frameworks, as published" |
| personal_data | false |
| cross_domain_contract | `mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks` |
| counterpart | `mgmt:subdomain/talent-acquisition` |
| operation | `bss:operation/role-and-pay-framework-alignment/check-materials-alignment` |

Why this capability and operation: `check-materials-alignment` already says to use it "when a framework is published or changed", and bringing the materials into line with the published frameworks is that capability's whole job (`bss:policy/people-practice-materials-follow-management-frameworks`). The Management side emits the event from `approve-framework-revision`, so every approved revision reaches it. Only one consumer is needed. `hiring-and-interviewing-training`, `onboarding-and-feedback-materials` and `external-training-programme-sourcing` read the published frameworks as a standing input and need no event of their own. This agrees with what `mgmt-human-resources` asked (its notes, line 142).

Knock-on effects on this domain's files (wording for the steward to apply, not policy content):

- In the same file, the input "Notice of a framework change" on `check-materials-alignment` (`required: open`) can carry the note "the published frameworks arrive on `mgmt:event/role-and-pay-frameworks/frameworks-published-for-training`, emitted on each approved revision". Whether a separate notice *before* a change takes effect is wanted stays open (contract `role-and-pay-framework-alignment`, open question 1).
- The first `open_questions` line of `role-and-pay-framework-alignment.yaml` ("No cross-domain contract carries the role and pay frameworks into Business Support") and line 3 of `hiring-and-interviewing-training.yaml`'s `open_questions` are out of date: the Management contract exists. They should say that the frameworks arrive under that contract. The referral of a suspected fault back to Talent acquisition still has no contract.

**The other parts of Q-051:** **Stand aside** on Governance's code-of-conduct and conflict-of-interest events, `tmlu-procedures-in-force`, `limits-set` and `service-agreement-changed`, which are not People Enablement's. The "Product Team rows for the `pt:` side of People Enablement's request events" follow from Q-112 below.

### Q-052 [T, PT]: Product Team rows with no exact receiving operation (People Enablement rows only)

The receiving operations are in `pt-management`'s file (`ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`), so the choice is `pt-management`'s. This is what People Enablement needs from it:

| People Enablement event | What this agent needs | Position |
| --- | --- | --- |
| `bss:event/preliminary-candidate-screening/screened-candidates` | A `consumes` row on `pt:operation/member-selection-and-hiring/list-candidates`. That operation already takes "The result of preliminary screening" from `bss:subdomain/candidate-screening-support` (conditional, "when the team asked for screening"). Cross-domain contract `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates`; personal data true. | Recommended; needs agreement from `pt-management`. |
| `bss:event/hiring-and-interviewing-training/current-materials` | Nothing is required for the team to use the materials: it picks them up with the query `read-current-materials`, and reading them is not a condition of interviewing. Under People Enablement 5 the event is how teams are told what changed. If a Product Team operation uses the materials, it consumes the event there. | I can live with either answer: a consumer `pt-management` chooses, or "none meant" recorded in its file's `open_questions`. |
| `bss:event/hiring-and-interviewing-training/training-delivered` | For the team's own information only: training is offered, not required. | I can live with "none meant". |
| The two request events and `end-of-hiring` | See Q-112 and Q-113. | |

The Product Team design's first `open_questions` line says no consuming event is written "until those ids exist". The two Business Support ids above (`screened-candidates`, `current-materials`, `training-delivered`) do exist now.

### Q-101 [T, BS]: Does Data Management & Security 12 put the provider check before the trainer's fit judgment?

**Answer (Proposal):** **No** for the fit judgment. **Yes** for the decision to adopt, which must come after the checks. So the stage order of `bss:journey/external-training-programme-adoption` stays: stage 2 search and fit, stage 3 provider checks, stage 4 contract and purchase, stage 5 adaptation. What changes is the meaning of the stage 2 output.

Reasoning:

- Data Management & Security 12 says the checks "come before the team's choice". When Business Support buys a training programme for itself, the people-practice trainer's adoption is that choice (People Enablement 9). So I read Data Management & Security 12 as covering it. That makes it a vendor choice like any other, and I see no reason to exempt it.
- A provider cannot be checked before it has been found and judged to fit. The fit judgment narrows the search to the provider to be checked. It cannot come after the check.
- People Enablement 9 says the trainer "decides fit and buys". The purchase is at stage 4, after the checks at stage 3. Treating the stage 2 judgment as the *choice of the provider to check*, and adoption as made only when the checks have passed and the trainer buys, keeps both decisions as written.

What would change in this domain's files, if adopted:

- `tools/operations/external-training-programme-sourcing.yaml`, `record-fit-judgment`, `when_to_use`. Replace "The judgment is the decision to adopt or not to adopt" with: "The judgment names the provider whose programme fits, or records that none does. It becomes adoption only when the provider's security and privacy checks have passed and the trainer buys at stage 4 (Data Management & Security 12; People Enablement 9). A judgment that none fits is the decision not to adopt."
- The capability entry `knowledge-catalog/capabilities/external-training-programme-sourcing.md` ("What it covers", item 1; open question 2) and its contract, guarantee 8, get the same wording.
- The edge `external-training-programme-sourcing precedes vendor-security-requirements-guidance` stays. Its note "Search and comparison at stage 2 before the provider's check at stage 3" is still true. If `bss-data-management-security` names a different capability for the check (`bss:capability/vendor-security-requirements`), the edge's target follows its answer.
- On `bss.undecided.vendor-check-required`: this settles only the order. Which requirements apply to a training provider follows the data classification (Data Management & Security 12). Whether a provider that receives no personal or restricted data needs a check at all, and whether a renewal needs a re-check, stay with `bss-data-management-security`. The code stays open until it answers.

Needs agreement from `bss-data-management-security`, whose decision this reads, and `bss-procurement-advisory`, because Vendor management advice helps on request. What would change my mind: if `bss-data-management-security` says Data Management & Security 12 covers only a *Product Team's* vendor choices, not the Business Support Team's own purchases. In that case the stage 2 judgment stays the adoption decision, and the checks at stage 3 become a condition of the purchase only.

### Q-112 [T, BS]: Is a team's request for training or screening an event the Product Team emits, or an input with no event?

**Answer:** **an event the Product Team emits.** The emitting operation and the id are `pt-management`'s. This domain mirrors whatever id it chooses.

Reasoning:

- Screening must not start without a request (`bss.not-ready.screening-not-requested`; People Enablement 1: the request "goes straight to Candidate screening support"). Screening the candidates' personal data begins on that request. A request recorded on the team's side, and received as an agreed message, is the evidence for both. Without it, how a request is recorded stays open in both designs (`preliminary-candidate-screening.yaml` and `hiring-and-interviewing-training.yaml`, first `open_questions` line).
- Between domains only agreed messages cross (context-map design rules). Both cross-domain contracts list the request under Required.
- The reason the Business Support designs give for treating it as an input still holds on this side: a command in an AI-led, human-approved design needs approval before effect, and an approved request would read as a gate on the team. Emitting the request from a Product Team operation avoids that, because the team records its own request and Business Support approves nothing about it.

What this domain does once `pt-management` names the emitter:

- `tools/operations/preliminary-candidate-screening.yaml`: change the `consumes` row's id from `pt:event/preliminary-candidate-screening/screening-request` to the Product Team's id (for example `pt:event/member-selection-and-hiring/screening-requested`, if it sits there; this name is only an illustration). Keep operation `propose-screening-result` and contract `candidate-screening-support-to-membership-hiring-screened-candidates`. Reword the first `open_questions` line to say that the request arrives as the team's event.
- `tools/operations/hiring-and-interviewing-training.yaml`: change `pt:event/hiring-and-interviewing-training/training-request` the same way. Keep operation `record-training-delivered` and contract `people-practice-training-materials-to-membership-hiring-training`, and reword the first `open_questions` line in the same way.
- The Product Team line "Asking for screening or training is not an operation here" (`member-selection-and-hiring.yaml`, `open_questions`) would be removed by `pt-management`. Business Support's own `tools/operations/member-selection.yaml` carries the same line. That is `bss-team-management`'s, for the Business Support Team's own hiring.

Needs agreement from `pt-management`, whose notes (line 82) already expect to add the emitting side once the ids are aligned. What would change my mind: if `pt-management` holds that asking Business Support for a service is not a team decision worth recording on its side. Then I can live with an input with no event: this domain removes the two `consumes` rows, and the team's coordinator is a caller on a Business Support operation that records the request. A Proposal for that operation would be `record-screening-request`, which needs its mode question answered so that it carries no approval. Its approval would still need to be settled.

Knock-on effects outside this item: the Business Support, Technical and Management Teams' own hiring journeys also use screening. Their requests need the same treatment from `bss-team-management`, `tech-team-management` and `mgmt-team-management`. This agent does not answer for them.

### Q-113 [T, BS]: Which Product Team operation tells Candidate screening support that a hiring has ended?

**Answer (what this domain needs; the operation is `pt-management`'s to name):** one event from Membership & hiring when the team's hiring for a vacancy has finally ended. It must cover each way it can end: the selected person has been taken on (the hiring is not returned), nobody is selected and the vacancy is given up, or the vacancy is withdrawn. Business Support consumes it on `bss:operation/non-hire-record-disposal/record-end-of-hiring`, under contract `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates` (its Required row "End of the hiring", now *Proposed*). The id `pt:event/non-hire-record-disposal/end-of-hiring` is then replaced by the Product Team's.

Why not `hand-over-selected-hire`: under Product Team steward survey Management 2, a decline at intake or a withdrawal returns the hiring to the selection and then to sourcing. The screened candidates who were not hired may then still be needed, so a hand-over is not the end of the hiring. The natural emitter is the operation that closes the vacancy: in `pt:capability/vacancy-definition`, which has no tool design yet, or a closing operation in `member-selection-and-hiring`. That choice is `pt-management`'s.

Fallback I can live with, if `pt-management` prefers no new operation: the team's coordinator calls `record-end-of-hiring` directly, since `pt:role/membership-coordinator` is already a caller. This domain then removes the `consumes` row, and the contract row says "the team records the end of the hiring on Business Support's operation". I do not recommend it, because a hiring nobody closes never starts the retention of non-hire records (People Enablement 2).

Nothing here sets a retention period. That is policy content of Records management & retention (`bss-data-management-security`). It depends on US federal record-keeping rules and on the states where candidates are, which are not listed, with Canada after. The code `bss.undecided.candidate-record-retention-period` stays open.

### Q-014 [T, Mgmt]

**Stand aside.** `mgmt.undecided.personal-stake-in-decision` is not cited by any People Enablement file.

### Q-047 [T, Mgmt]

**Stand aside.** None of the listed Management codes, and none on the Management doubtful lists, is in People Enablement.

### Q-126 [T, Tech]

**Stand aside.** No Technical code there is in People Enablement.

### Q-130 [T, PT]

**Stand aside.** No Product Team doubtful code is in People Enablement.

## Positions where agents may differ

| Item | My position | Needs agreement from | What would change my mind |
| --- | --- | --- | --- |
| Q-101 | Fit judgment first; checks before adoption (adoption is at the purchase, stage 4) | `bss-data-management-security`, `bss-procurement-advisory` | Data Management & Security 12 read as Product Team choices only |
| Q-112 | Event emitted by the Product Team | `pt-management` | The team does not want the request recorded on its side |
| Q-113 | Event from the operation that closes the vacancy, not from the hand-over | `pt-management` | A Product Team reading that a hiring ends at the hand-over, with decline handled by reopening a new hiring |
| Q-052 | `screened-candidates` consumed on `list-candidates`; "none meant" acceptable for `current-materials` and `training-delivered` | `pt-management` | None; the choice of consumer is `pt-management`'s |

## Cross-team conflicts

- Q-112: the Product Team design (`ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`, `open_questions`) says the requests belong to Business Support's designs. This domain's designs consume them as Product Team events, and `pt-management`'s notes (line 82) expect to add the emitter. This does not change a journey's stages, a capability's owner or a specification's outcome, so it is parked for this round's consensus rather than for the steward.
- Q-113: it changes no stage or owner, but it does change when the retention of non-hire records can start. That is the outcome of the `non-hire-record-disposal` specification's "a Product Team's hiring has ended" scenario. So it is one to settle in this round.
- Q-101: if the reading is adopted, it changes the outcome of stage 2 of `bss:journey/external-training-programme-adoption`, from adoption to the choice of the provider to check. That is for the steward if `bss-data-management-security` does not agree.
