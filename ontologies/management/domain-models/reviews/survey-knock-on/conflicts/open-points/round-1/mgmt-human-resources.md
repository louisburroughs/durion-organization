---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/round-1/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Open points, round 1: Human Resources (`mgmt-human-resources`)

## P1 (from conflict 7): how a declined placement returns, and to where

**Answer.** A declined placement returns to the placement capability in Talent acquisition (`mgmt:capability/technical-team-placement`), which holds the placement, for the role holder to decide again: propose another placement, or leave the person where they are. It does not go to a new selection, and it does not start a vacancy, applicant record or screening.

**Basis.**
- Decision (conflict 7): the role holder decides the placement, the Technical Team admits by consensus and may decline, admission is not a selection (`ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md`; `facilitation.md`, conflict 7; `round-1-collated.md`, conflict 7).
- `ontologies/management/knowledge-catalog/capabilities/technical-team-placement.md`: sits in Talent acquisition; open question 10 is this point.
- Employment record and agreement sit in Employment & separation (same entry, "Where it sits"). In round 2 I wrote "back to Employment & separation"; the placement itself sits in Talent acquisition, so I correct that here. Employment & separation is involved only for the record.
- Invariant "Only the Management Team ends employment" (`ontologies/management/knowledge-catalog/invariants/only-management-ends-employment.md`): a declined placement ends no employment.
- Steward survey Human Resources 8 and 9 (`ontologies/management/domain-models/decisions-steward-survey.md`): no further selection; assessments and plans stay with the team that makes them.
- `tech-team-management` said in round 2 it could live with "back for another proposal"; `tech-talent-development` stood aside (`facilitation.md`).

**Proposal** (labelled; inside Human Resources only).
1. The Technical Team's answer is recorded as a decline of the placement, as a fact with a date. It carries no assessment content about the person and no reason about the person (personal data stays in this domain; Technical Team assessments stay with that team). A team-level reason (for example capacity) may be given if the Technical Team chooses.
2. The person's employment, published role and base pay are unchanged by the decline; the decline is not a finding about the person and not a ground for any employment action.
3. The role holder then decides again: propose another placement of the same person, or leave the person where they are. Each new proposal is again admitted or declined by consensus. No automatic loop: nothing re-proposes without a new decision.
4. Where the person is a new hire not yet handed on, the hand-over waits; the new-hire intake is not undone.
Adopting it needs: The Board's confirmation; agreement from `tech-team-management` (admission) and `tech-talent-development` (receiving side); whether a decline is limited in number is policy content, not set here.

**What I could not accept.** Nothing in the recorded decisions. I would not accept a return to a selection route (vacancy, screening, comparison), which conflict 7 excludes, nor a decline reason that carries assessment content across to Human Resources.

**Changes in my domain if adopted.**
- `technical-team-placement`: entry open question 10 closed and an "Exceptions" line added; the specification gains a scenario "Declined placement returns for a new decision"; the contract gains a guarantee that a decline changes no employment fact; the tool design operations file notes the decline outcome.
- `mgmt:journey/technical-team-placement`: a return path from the admission stage to the placement decision.
- Management domain-map placement row: one sentence on the return.
- Cross-domain contract `talent-acquisition-to-onboarding-capability-assessment-placed-people`: the hand-over does not happen on a decline.

## Cross-team conflicts

- `tech-talent-development` and `tech-team-management` (their files not read for this round, per the brief) may hold wording that has the matter go elsewhere, for example to a Technical Team capability. If so, the answer changes a journey's stages (the return path), so it is for The Board; I have not resolved it.
- The earlier note of mine ("Employment & separation") and the catalog entry (Talent acquisition) differ on where placement sits. This changes a capability's owner only if Employment & separation were to own it; I treat Talent acquisition as the recorded answer and note it for the domain map's open questions if The Board sees it differently.
