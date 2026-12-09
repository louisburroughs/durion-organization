---
id: mgmt:domain-model/review/survey-knock-on/conflicts-apply/bss-coaching-advice
status: draft
owner: Management Team (Governance)
---

# Conflicts 3, 4 and 20 applied by `bss-coaching-advice`

Source of each decision: `../OUTCOME.md` (conflict 3: candidate wording, answer A; conflict 4: candidate wording; conflict 20: candidate wording). Paths below are under `ontologies/business-support/`.

## Changed

| Conflict | File | What changed |
| --- | --- | --- |
| 3 | `knowledge-catalog/capabilities/mediation-suitability-screening.md` | Exception for a check made: Coaching & Advice alone keeps the fact (team, date, result including "not the applicable step"; no person, content or reasons), shown on escalation only. Open questions 1 and 7 closed. Source added |
| 3 | `knowledge-catalog/specifications/mediation-suitability-screening.feature` | Scenario "Nothing of the check is recorded" replaced by two: only the fact of the check is kept, and it is shown on escalation only. Header comment updated |
| 3 | `knowledge-catalog/contracts/mediation-suitability-screening.md` | New output "That a check was made", guarantee 8, error rows (undecided record code replaced by the wall code), related-capabilities note, open questions 1 and 7. Source added |
| 3 | `tools/operations/mediation-suitability-screening.yaml` | Operation record-kind-of-matter: new output, guarantee 8, wall error added, undecided record code removed; read-kind-of-matter set closed; open notes and questions updated |
| 3 | `knowledge-catalog/capabilities/escalation-process-history.md` | The suitability-check fact is one of the steps shown; exception for "not the applicable step" reversed; open question 3 closed. Source added |
| 3 | `knowledge-catalog/specifications/escalation-process-history.feature` | Scenario "A notice ... is not shown" replaced by "The fact of a suitability check is shown, with no person or content" |
| 3 | `knowledge-catalog/contracts/escalation-process-history.md` | New input row, guarantee 2 and error row reworded, new `precedes` row (proposed), open question 3 closed. Source added |
| 3 | `knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md` | Exposed row for the steps lists the suitability-check fact. Source added |
| 3 | `tools/operations/escalation-process-history.yaml` | New conditional input fact for issue-steps-already-taken; notes and open question reworded |
| 4 | `knowledge-catalog/capabilities/escalation-process-history.md` | Consensus facilitation the only step required or reported as required; direct discussion not verified; no escalation blocked. New exception |
| 4 | `knowledge-catalog/specifications/escalation-process-history.feature` | Scenarios "Only consensus facilitation is reported as required" and "No escalation is blocked for want of direct discussion" added |
| 4 | `knowledge-catalog/contracts/escalation-process-history.md` | Output row and new guarantee 2a (consensus facilitation the only required step; nothing blocked); direct-discussion input note |
| 4 | `knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md` | Steps row reworded; open question 2 closed |
| 4 | `tools/operations/escalation-process-history.yaml` | Direct-discussion input note: not verified, nothing waits for it |
| 4 | `knowledge-catalog/capabilities/escalation-readiness-guidance.md` | Wording "Governance expects direct discussion; Business Support does not verify it"; any member may escalate once facilitation failed; reserved matters referred; none blocked. Source added |
| 4 | `knowledge-catalog/specifications/escalation-readiness-guidance.feature` | Scenario "Governance expects direct discussion and Business Support does not verify it" added |
| 4 | `knowledge-catalog/contracts/escalation-readiness-guidance.md` | Guarantee 7 extended with the wording and the no-block rule. Source added |
| 20 | `knowledge-catalog/capabilities/tmlu-commitment-negotiation-support.md` | Consensus read as agreement of those affected (the member and affected colleagues); whole-team consensus only for a dispute; open question 2 reworded. Source added |
| 20 | `knowledge-catalog/specifications/tmlu-commitment-negotiation-support.feature` | Scenario "A negotiation without agreement" reworded to "of those affected"; whole-team consensus only for a dispute |
| 20 | `knowledge-catalog/contracts/tmlu-commitment-negotiation-support.md` | Guarantee 6, error row for no agreement and open question 2 reworded. Source added |

## Graph changes needed

| Conflict | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| 3 | Business Support | Add edge `bss:capability/mediation-suitability-screening` `precedes` `bss:capability/escalation-process-history` (the fact of a check is one of the steps shown on escalation; mere order). Proposed; the contract table already lists it |

## Error codes needed

| Conflict | Team | Code | Meaning |
| --- | --- | --- | --- |
| 3 | Business Support | `bss.undecided.suitability-check-record` | Settled: what is kept of a check is the team, date and result. No file of mine uses it now; retire it when `grep` finds no use outside `errors.md` and the notes |
| 20 | Business Support | `bss.undecided.tmlu-negotiation-without-agreement` | Reword to "agreed by those affected" (the member and affected colleagues; whole-team consensus only for a dispute) |

## Context-map links implied

None.

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 3 | Business Support | Decisions from review, "What is shared on escalation?": the list of steps now also carries the fact of a suitability check (team, date, result; no person, content or reasons), shown on escalation only |

## Other domains' files

| Conflict | Agent | File | What it needs |
| --- | --- | --- | --- |
| 20 | `bss-team-management` | `knowledge-catalog/capabilities/tmlu-record-keeping.md`, its specification and contract | Say a TMLU is recorded only after agreement of those affected, whole-team consensus only for a dispute (the conflict 20 wording) |
| 20 | `tech-team-management` | Technical Team TMLU entries (Team Management 1) | State who counts as an affected colleague in the Technical Team; I stood aside to it |
| 3 | `mgmt-strategy-governance` | Entries and contracts that quote the steps already taken on escalation (for example `escalated-deadlock-resolution`) | Allow that the list may carry the fact of a suitability check; Governance preferred B and can live with A |
| 4 | `mgmt-strategy-governance` | Escalation route entries (S&G 7) | May state that Governance expects direct discussion, and may ask the team about it; Business Support does not verify it |

## Open points

| Conflict | Why it could not be carried through |
| --- | --- |
| 3 | The graph's contributing role for the Consensus facilitator ("Recording that conflict coaching was not the applicable step") applies again; the role description is in the graph, not mine to edit |
| 3 | How the result is worded where the matter was a conduct or wage complaint is not stated; left open in the contract |
| 3 | The two glossaries' "Steps already taken" differ and neither lists the suitability-check fact; glossaries are not mine to edit |
| 4 | `tmlu-commitment-mediation` (open question 1: whether direct discussion and renegotiation are a condition of conflict coaching) is left as written; Coaching & Advice 1 and conflict 4 say information only, but the conflict names escalation, not conflict coaching |
