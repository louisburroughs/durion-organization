---
id: mgmt:review/open-register-2-confirm-round-1-tech-talent-development
status: draft
owner: tech-talent-development
---

# Round 1: tech-talent-development (Onboarding & capability assessment; Mentoring & skill growth; Advancement & transfer pathways)

The only T item in `QUESTIONS.md` that names this agent is Q-043. Q-117 also names this agent, but it is a **B** item (a reading for The Board), so it isn't answered here. For the record, I can live with `tech-team-management`'s reading: Talent Development other 12 names three readers of a TMLU, and an AI agent is not one of them. Of the four cross-cutting items, only Q-126 covers codes in this domain. Q-014, Q-047 and Q-130 cover none, so they aren't answered.

Decisions checked:

- `ontologies/technical/domain-models/decisions-steward-survey.md`: Talent Development 1 to 6 (lines 111 to 116), and tech-059, tech-063 and tech-064 (lines 214, 218 and 219).
- `ontologies/management/domain-models/decisions-steward-survey.md`: Human Resources 9, 10 and 12 (lines 50, 51 and 53).
- `../CONFIRMATIONS.md` (confirmation 16) and `../FINAL-SET.md` (tech2-055).

Files checked:

- `ontologies/technical/knowledge-catalog/contracts/errors.md` (lines 44, 49, 55, 66, 69, 121 and 138)
- `ontologies/technical/knowledge-catalog/contracts/technical-skills-framework.md` (open question 1, line 106)
- `ontologies/technical/knowledge-catalog/capabilities/technical-skills-framework.md` (line 103)
- `ontologies/technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md` (line 89)
- `ontologies/management/knowledge-catalog/contracts/errors.md` (lines 160 and 235)

## Q-043: `mgmt.undecided.competencies-and-technical-skills-framework` and `mgmt.undecided.individual-or-aggregate-outcome`

**Answer:** agreement given from this side for both retirements. This confirms what `../mgmt-human-resources.md` line 136 already recorded as given. My stage-3 notes did not say it.

- **`mgmt.undecided.individual-or-aggregate-outcome`: retire.** Talent Development 5 settles the question:
  - Advancement and transfer reporting names members only when employment changes (an advancement or a transfer). Otherwise it gives counts.
  - tech-064 makes the report of ready members left unselected for long a count only.
  - Human Resources 9 says the same from the Management side: only role-changing outcomes cross by name.

  No contract table and no tool design uses the code in either team; the remaining mentions are prose saying it is no longer used. The Management steward should set the row at `management/knowledge-catalog/contracts/errors.md` line 235 to `retired`. The deciding records are Human Resources 9 and Talent Development 5. There is no replacement code. The stage 2 gap of `tech:journey/advancement-and-transfer-reporting` is already removed (`stage3-technical.md`, Graph).
- **`mgmt.undecided.competencies-and-technical-skills-framework`: retire.** The code asks two things:
  - **Which prevails?** Human Resources 12 decides this: the skills framework must fit the published competencies. On the Technical side, `tech.not-ready.skills-framework-does-not-fit-competencies` stops a revision that does not fit, and the code is no longer used in any Technical file.
  - **Must the Management Team agree the framework?** No operation in either team stops on this half; no tool design cites the code. The question stays as a question, not as an error code. It is open question 1 of the Technical contract and entry, and open question 6 of Role competency definition.

  The Management steward should set the row at line 160 to `retired`. The deciding record is Human Resources 12. There is no replacement code.

The second half of the code moves a responsibility between teams, so I don't decide it. My position is that the Management Team is informed and does not agree the framework. This rests on Talent Development 1 (the Technical Team agrees its own advancement criteria and the Management Team is informed by report) and on Human Resources 12 ("the skills framework is read"). It needs agreement from `mgmt-human-resources`. If they disagree, it goes to The Board as a cross-team question. What would change my mind: a recorded rule that a framework which a published role depends on needs Management approval, as a Standards matter. The internal question of whether the Technical Team's consensus or the accountable role's approval lets a revision stand stays under `tech.undecided.skills-framework-agreement-not-defined` (errors.md line 49). It is not part of Q-043.

## Q-126: doubtful Technical codes kept open, the ones owned by this agent

The steward's list (`lists-technical.md`, Doubtful, lines 96 to 102) gives six codes for this domain.

- **`tech.undecided.move-notice-to-management-not-defined`: already settled.** It was retired by confirmation 16 on 10 December 2026. The deciding records are Talent Development 4 and 5, with no replacement code (`technical/knowledge-catalog/contracts/errors.md` line 69, status `retired`, and `stage3-technical.md` Applied 1). The steward's "doubtful" entry for it is out of date.
- **`tech.undecided.mentor-sufficiency-not-defined`: not a team question (P).** Talent Development 6 and Team Management other 15 say where the measure is set (by the team's consensus) and where persistence is stated (Mentor capacity monitoring). What is left is the measure itself, a threshold, and that is policy content. Keep the code open until the team records the measure.
- **`tech.undecided.long-unselected-not-defined`: not a team question (P).** tech-064 defines the term and makes the report a count. What is left is the period, which is the P row tech-089. Keep the code open until the period is set.
- **`tech.undecided.readiness-review-conduct-not-defined`: answer, labelled Proposal (narrowing, not retirement).**
  - Talent Development 3 settles who judges: the finding is made by the Capability assessor role with the Mentor role's input. The phrase "or the judgement is to be made by more than the Capability assessor" can therefore be removed from the meaning.
  - Proposed narrowed meaning: "A review is asked for by someone, or at a time, that no source covers; who may ask for a readiness review, and when, is not recorded."
  - Who may ask is partly a role question (R), because roles are candidates. When a review may be asked for (on request, or when a finding lapses) is a design choice for this team, but it should wait for The Board's answer on tech-089-style periods so that I add no policy content.
  - Files the apply would touch: `errors.md` line 138, and the open questions of `readiness-review.md` (contract and entry).
- **`tech.undecided.availability-outside-receiving-teams`: not a team question (cross-team; keep open).** The code asks how members available reach a party that is neither a Product Team nor Business Support. Examples are Product portfolio management forming a new team's first members or rebuilding a team, and cover or redeployment. Answering it means drawing a context-map row to a Management Team subdomain and saying what is shown and who selects. That moves responsibility across teams, and no decision names the row. The Technical domain map's rows "Who decides a transfer?" and "Who forms the first members ...?" don't say how they meet.
  - My position, which needs agreement from `mgmt-strategy-governance` (Product portfolio management) and `pt-management`: Transfer candidate availability serves Product portfolio management the same counts-and-consent view it gives a selecting team, on a new row. Product portfolio management selects, and the member must agree (Human Resources 10).
  - What would change my mind: a decision that forming or rebuilding a team draws only on hiring, not on Technical Team members.
- **`tech.undecided.hand-over-outside-receiving-teams`: not a team question (cross-team; keep open, narrowed).** Human Resources 10 now says that Advancement outcome intake receives every agreed move, including exchanges, rebuilds and moves to the Management Team. So the Management Team's receipt is settled, and the code's meaning can drop "or to whom" for the Management record.
  - What stays open is whether Member transfer handover makes a hand-over for a move that is not a selection by a Product Team or Business Support. That depends on the previous item and on who decides an exchange or a move to the Management Team. Both are cross-team questions.
  - My position: yes. The hand-over runs for every agreed move the member consents to, and its receiver is the team the member joins. This needs agreement from `mgmt-human-resources` and `mgmt-strategy-governance`.

## Cross-team conflicts

None found. Q-043 agrees with `mgmt-human-resources` (`../mgmt-human-resources.md` lines 96, 99 and 136). The two cross-team positions under Q-126 change a capability's reach (availability and hand-over toward Product portfolio management). They should be parked with the Technical domain map's open questions until the Management side answers. They change no journey's stages until a row is drawn.
