---
id: tech:catalog/capability/placed-person-admission
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/placed-person-admission]
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/knowledge-catalog/specifications/technical-team-placement.feature
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management, open point 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-070)
  - ontologies/management/domain-models/reviews/open-register/register-technical.md (tech-019)
---

# Placed person admission

Records the Technical Team's admission of a person whom Talent acquisition has placed with it, or its decline, after the team has decided by consensus. A decline is given back with a team-level reason and no comparison of people.

A new candidate capability, decided on 9 December 2026 (leftover L1). The team decides; this capability records the outcome and passes it on.

## Where it sits

Subdomain **Membership & hiring** (Technical Team, Team Management domain). The subdomain says where the responsibility sits; it does not act.

## Roles

- **Accountable:** Membership coordinator (`tech:role/membership-coordinator`).
- **Contributing:** Consensus facilitator (`tech:role/consensus-facilitator`), who supports the team's consensus on the admission; Talent pathway steward (`tech:role/talent-pathway-steward`), for the check of mentor capacity and staffing fit before it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate: mode **human-only**, secondary mode **AI-assisted**; provider **in-house**. Admission is a consensus decision the members must reach themselves; AI may help keep the record and prepare the hand-over, and never consents or records an outcome with no person present.

## Starts when

Talent acquisition has placed a person with the Technical Team (`mgmt:capability/technical-team-placement`; `tech:journey/graduate-and-developing-employee-placement`, stage 3, "Admission to the team"), and the check of mentor capacity and staffing fit has been made.

## Ends when

- **Admitted:** the team has agreed by consensus to admit the person, and the outcome is recorded and passed on to Graduate intake or onboarding (`tech:capability/graduate-intake`), and to first TMLU agreement, as today.
- **Declined:** the team has declined by consensus, its team-level reason is recorded, and the decline is given to Technical team placement as an uncompleted placement.

## Exceptions

Settled by a source (leftovers L1 and L2, confirmed 9 December 2026):

- **The decision is reached through Consensus decision-making** (`tech:capability/consensus-decision-making`). This capability records its outcome; it does not replace it.
- **A placed person needs no further selection.** The role holder decides the placement; the team admits by consensus, with no comparison of people (Team Management open point 1).
- **A decline never starts onboarding or a development plan.** Graduate intake and Capability assessment begin only after an admission (Talent Development). A declined person is not marked unfit, and their development plan continues where they are.
- **The decline record** holds the team-level reason, whether the team would consider another ask and what would have to change, and the date. It is not a profile of the person, and no count of declines is kept.
- **A further ask** for the same person into the same team is a new admission consensus, not an appeal. Talent acquisition does not put the same person to the same team again unless the ask states what has changed against the record (the precondition is on Talent acquisition's side, in `mgmt:capability/technical-team-placement`). The role holder may place the person elsewhere or leave them where they are.
- **The rule limits the asking, not the person.** There is no waiting period: only the settled rule applies, that a further ask must state what changed, and a new assessment counts as a change (The Board, P-73, 10 December 2026, `open-register-3/FINAL-SET.md` section 4; draft). For a person declined at placement, a readiness finding cannot exist, because a readiness review is made only on a Technical Team member (readiness review, precondition 3). The change a further ask states is a new assessment of the person made outside the Technical Team, or any other change measured against what the decline record says would have to change (fourth open register, tech4-068).
- **A decline record is kept 2 years** from the decline, or until 1 year after employment ends if that is later (The Board, P-74, 10 December 2026; draft). The figure is an agent's proposal The Board accepted; the evidence behind it (US federal, the states involved and Canada) is not yet in the RAG. A legal hold overrides the period: the record is kept, unchanged, until the hold is lifted, then disposed of at the later of the hold's end and that date (The Board, P-29, fourth open register; draft; the agent flags that it needs evidence).
- **No applicant record, and no Technical journey on a decline** (Team Management open point 1).

Not settled; open:

- Where the record of a decline is kept (open question 3).

## Rules it depends on

None in the catalog. Recorded decisions: leftovers L1 and L2 (Technical decisions from the steward survey, "What the open points left").

## Used by

`tech:journey/graduate-and-developing-employee-placement`, stage 3, Admission to the team. Also in the graphs: `tech:journey/graduate-intake` (stage 2), `tech:journey/developing-employee-placement` (stage 1), `tech:journey/new-hire-onboarding-and-assessment` (stage 1) and `mgmt:journey/technical-team-placement` (stage 2).

## Specification

[`../specifications/placed-person-admission.feature`](../specifications/placed-person-admission.feature)

## Contract

[`../contracts/placed-person-admission.md`](../contracts/placed-person-admission.md) (draft)

## Personal data

That a person was placed with the team, was admitted or was declined, and the team's reason, are facts about a person. They are held in Membership & hiring and, for a decline, in Talent acquisition once passed on; none is stored in this repository. The team-level reason must not describe the person.

## Open questions

1. *Closed (P-74, 10 December 2026):* a decline record is kept 2 years from the decline, or until 1 year after employment ends if later. The evidence for the figure is still needed (tech-talent-development, tech-team-management, bss-data-management-security).
2. *Closed (P-73, 10 December 2026):* no waiting period before a further ask; the ask must state what changed, and a new readiness finding or assessment counts as a change.
3. Where the record is kept: no source names it. The realization is `build`, in the team register Durion builds, in the same application as the other Membership & hiring capabilities (open register tech-070, confirmed 9 December 2026).
4. *Closed (open register tech-019):* the decline crossing has a cross-domain contract, [`membership-hiring-to-talent-acquisition-declined-placement`](../contracts/membership-hiring-to-talent-acquisition-declined-placement.md).
5. Law on keeping a decline record: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
6. Role question, parked: who holds the Membership coordinator role is a question for the Management domain map's open questions.
