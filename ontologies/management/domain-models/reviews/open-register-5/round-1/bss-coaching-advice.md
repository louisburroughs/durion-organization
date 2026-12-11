---
id: mgmt:domain-model/review/open-register-5/round-1/bss-coaching-advice
status: draft
owner: Business Support Team, Coaching & Advice
---

# Fifth open register, round 1: bss-coaching-advice

Rows answered: the four T rows that name `bss-coaching-advice` as an owning agent (README, "Agents named on T items"). No P or R row names this agent. Rows where this agent only takes part (mgmt5-021, mgmt5-038, tech5-055) are left to their owning agents.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| bss5-034 | Answer | **C. Data protection impact checks** (`bss:capability/data-protection-impact-checks`, Privacy & data protection) holds the stage 4 re-identification check of `bss:journey/anonymised-pattern-sharing`. The Privacy officer checks; the Self-management coach (or Conflict coach) contributes by handing over the pattern **already stripped**, never a theme, note or anything said in coaching. The check covers both destinations already named: Organizational well-being and a kaizen or gemba walk with other teams. Close contract open question 3 on the holder only; the "needs evidence" mark of P-16 (bss5-075) stays. | The check exists because the coach's own judgement is not enough once a pattern leaves Business Support (precondition 5, guarantee 7); A would have the coach check the coach's own judgement. B covers walks only, not Organizational well-being, and would make the Improvement walk host a gate, against guarantee 4 of `kaizen-and-gemba-walk-organization`. The journey map already lists Data protection impact checks and the Privacy officer at stage 4. Inside Business Support no check applies (P-16, guarantee 8), so the check stays only at these two exits. | `bss-data-management-security` (holds the capability; its contract gains an input "a stripped pattern to check" and an output "check passed / not passed", no content kept); `bss-marketing-analytics-enablement` (co-owner of the row) |
| bss5-035 | Answer | **Proposal.** Both capabilities sit in Team & individual coaching, so no context-map row is needed. (1) `kaizen-and-gemba-walk-organization` gains a conditional input "A checked anonymised pattern", from `bss:capability/anonymised-pattern-sharing`, personal data "no", needed "when the Improvement walk host offers a pattern as a theme for the walk"; it carries the fact that the stage 4 check was passed. (2) `propose-walk-plan` takes it as an optional input; no new operation. The walk plan shows it as **a theme from Business Support's coaching practice, not a team's improvement**, so precondition 2 (only what a team offers is shown as its improvement) is untouched. (3) New error, *Proposed* shape: `bss.not-permitted.pattern-not-checked-for-walk`: a pattern without a passed check is not put in the plan; the host sends it to the stage 4 check or leaves it out. (4) New scenario "A pattern is shown at a walk only after the privacy check". Guarantees 5 and 8 of the walk contract stand: nothing said in coaching and no member is shown. | Gives the walk a way in that the consented bss4-063 scope needs, without letting a pattern pass as a team's offer and without a new route across a team boundary. Depends on bss5-034: the check passed is the input's precondition. | `bss-marketing-analytics-enablement` (co-owner); `bss-data-management-security` (the check result it reads) |
| bss5-057 | Answer | **No separate route; four points where it differs.** (1) **Facilitation:** the same as any matter (P-17: no test, any member may ask). It helps the team and the member reach consensus on what the team does about the unfulfilled commitment (for example renegotiation or moving the work); the member's commitment changes only by the member's own agreement in a revised TMLU (K-05), which TMLU facilitation may support. The facilitator holds no TMLU and carries no messages (K-01). (2) **Steps already taken** (`escalation-process-history`): the same output, no new step kind. Renegotiation and conflict coaching are already named information-only steps; consensus facilitation stays the only required one. Nothing of the TMLU itself or its record is given (teams keep their own TMLU records). (3) **The Management Team's decision:** it binds on the team's matter after the team and facilitation have both failed, but it cannot set or change the member's commitments (K-05); where a way through needs a changed commitment, it goes back to the team and the member as a TMLU revision. (4) **Boundary, information only:** a case that may lead to termination leaves this route; that is Employment & separation, with Governance's original TMLUs for termination cases (Management domain map, Governance), not Coaching & Advice. Close `escalation-process-history` open question 5 (the unfulfilled TMLU part) and the matching entry question of `consensus-facilitation` with this text. | K-05 is the one rule that makes the case differ; the escalation path itself is settled and not reopened. The domain map already puts unfulfilled TMLU commitments in Conflict coaching & advice, and the steps-already-taken list already covers renegotiation and conflict coaching. | `bss-team-management` (co-owner; Responsibilities & TMLUs); `mgmt-strategy-governance` (TMLU procedures, escalated decisions); `mgmt-human-resources` for point 4 only |
| bss5-060 | Already settled | The definition exists: Management glossary, "Deadlock (Management Team)": "A matter of the Management Team's own on which the team has sought consensus and not reached it. When a failed consensus counts as a deadlock is not defined." **Proposal** for Business Support: no definition of its own; the Business Support glossary carries a pointer entry with the same wording and a link to the Management entry. As information for `mgmt-team-management` only: for the other teams P-17 sets no test (escalation is open once facilitation was tried and brought no consensus); whether the same holds for the Management Team's own deadlock is the Management agents' to say. | It is the Management Team's own term; Business Support only receives the deadlock for coaching first. The register's "no source defines it" holds only for the Business Support glossary. | `mgmt-team-management`; `knowledge-steward` (glossary entry) |

## P rows

None names `bss-coaching-advice`.

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| (none) | | | | |

## R rows

None names `bss-coaching-advice`.

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| (none) | | | | |

## Cross-team conflicts

1. **Management domain map, "Consensus decisions & escalation" row** (`ontologies/management/domain-models/domain-map.md`, line 78) says that after the CEO or the CTO the matter "goes to The Board, whose answer binds, except on a hiring decision, where it is direction". Against the settled rules: K-03 and the Management glossary ("Direction", read as "input") say "input"; and under the two-boards rule a step in a human team's process must not say "The Board". Touches bss5-060. Not resolved here; for `mgmt-team-management` and the Management steward.
