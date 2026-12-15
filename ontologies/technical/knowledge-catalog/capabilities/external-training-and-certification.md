---
id: tech:catalog/capability/external-training-and-certification
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/external-training-and-certification]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journey)
  - ontologies/technical/domain-models/domain-map.md (Talent Development, Mentoring & skill growth)
  - ontologies/technical/domain-models/context-map.md (section 3, Training providers to Mentoring & skill growth, "courses, certifications"; section 4, Business Support, Mentoring & skill growth, "coaching")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Payables, Procurement, Governance; Decisions from review, "Who runs workplace technology and buys for the corporation?")
  - tech:catalog/capability/development-planning
  - tech:catalog/capability/experiment-based-learning
  - tech:catalog/capability/learning-effectiveness-review
  - tech:catalog/capability/budget-tracking
  - bss:catalog/capability/external-training-programme-sourcing
  - bss:catalog/capability/vendor-selection-guidance
  - mgmt:catalog/capability/team-purchase-payment
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
---

# External training and certification

Arranges courses and certifications from training providers where mentoring and experiments do not cover a skill.

Decided 7 December 2026 (Technical steward survey, Talent Development 8 as amended in review): paid training is checked against the team's agreed budget in Team budget & profit-share allocation; within an agreed line no new decision is needed, and a change to the budget goes to the team's consensus. Course and certification records stay in the Technical Team's own record (Talent Development 5).

The capability is a proposal in the graph (`basis: proposal`). The Technical context map names the outside party ("Training providers", with "courses, certifications" flowing two ways to Mentoring & skill growth); no domain map names a training capability.

## Where it sits

Mentoring & skill growth subdomain, Talent Development domain, Technical Team: "Mentoring and learning, much of it through real experiments" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.)

- Training providers are an external party and connect through an anti-corruption layer (context-map design rules): a provider's course descriptions, terms and certificates are translated at the edge and never become the Technical Team's model.
- The member's development plan comes from Onboarding & capability assessment, in the same domain ([Development planning](development-planning.md); context-map row "development plans"); the two subdomains may share a model.
- The graph relates the capability to Business Support's Team & individual coaching ("source of coaching to members"), which the context map carries as "coaching", into Mentoring & skill growth. Coaching is not training and is not arranged here.
- Spending the team's budget sits in Team budget & profit-share allocation (Team Management domain), and paying a supplier in the Management Team's Payables. No context-map row links Mentoring & skill growth to either (Open questions, 3).

## Roles

- Accountable: Mentor (`tech:role/mentor`).
- Contributing: Capability assessor (`tech:role/capability-assessor`), "Identification of skills not covered by mentoring or experiments".
- Named in the journey's stages, in other capabilities: People-practice trainer (`bss:role/people-practice-trainer`, stage 2), Sourcing advisor (`bss:role/sourcing-advisor`) and Vendor relationship advisor (`bss:role/vendor-relationship-advisor`, stage 3), Team budget steward (`tech:role/team-budget-steward`) and Payables specialist (`mgmt:role/payables-specialist`, stage 4).
- The member being trained takes part, but no role for a person in development is in any graph (Open questions, 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can find and arrange suitable courses; a role approves each one because it spends budget and the member's time."

*Proposed:* what is approved is a **training arrangement**: one course or certification, from one training provider, for one member, for a skill in the member's development plan. The name is shape only.

## Starts when

A member or a Mentor finds a skill in the member's development plan that mentoring and experiments do not cover (`tech:journey/external-training-and-certification`, trigger; stage 1, "Identification of the uncovered skill", which uses Development planning and Learning effectiveness review). Experiment-based learning's contract points the case "no experiment fits the plan" here (`tech.not-found.no-experiment-fits-plan`); whether it passes the gap on, and how, is not recorded.

## Ends when

The member has completed the training or certification and applies it in experiments (journey outcome; stage 6 uses [Experiment-based learning](experiment-based-learning.md); the journey hands to the mentoring cycle in this domain). This capability's own part ends at stage 5, "Completion and recording of the certification", when the completion is noted for the Mentor and recorded in the Technical Team's own record in Mentoring & skill growth (Talent Development 5).

## Exceptions

Settled by the graph's candidate mode:

- A proposed arrangement is not approved: it takes no effect, and neither budget nor the member's time is committed.

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- A paid arrangement whose cost falls outside every line of the team's agreed budget does not stand until the team agrees a budget change by consensus; within an agreed line no new decision is needed (Talent Development 8 as amended). Needs agreement from `tech-team-management`, which owns Budget tracking.
- A completion or certification is recorded in the Technical Team's own record and not reported to the Management Team (Talent Development 5).
- **The purchase route** (tech-061, open register): within the agreed budget line the team makes the purchase itself without further approval; Business Support's procurement advice is available as advice and not as a gate; a change to the budget goes to the team's consensus. Needs agreement from `bss-procurement-advisory`.
- **No separate limit for paid training** (P-82, The Board, third open register, 10 December 2026; draft policy content): paid training is limited by the team's agreed training budget line; above it the team decides by consensus.
- **Joining an experiment** is a revision of the development plan, agreed by the member and the Mentor in Development planning, and the researcher agrees to host (tech-061).

Settled by the catalog:

- Training or a certification changes nothing about the member's employment, placement, published role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 1).
- The capability pays nothing. Paying suppliers sits in Payables (Management domain map, Payables row; stage 4 uses `mgmt:capability/team-purchase-payment`).

Not settled; each is an open question:

- The member does not complete the course or does not obtain the certification.
- The training provider cannot deliver.
- The member leaves or transfers while an arrangement is open.

## Rules it depends on

- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): training decides nothing about employment.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): point 1; a certification sets no role and no base pay.
- [Buying for the corporation sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): names Product Teams only as buying for themselves; its open question "What the Business Support and Technical Teams buy for themselves, and where, is not stated" is this capability's question too.
- External parties connect through an anti-corruption layer (context-map design rule; no catalog entry).
- The budget check and where records are kept are recorded decisions (Technical steward survey, Talent Development 5 and 8), resting on the Management decisions of 5 December 2026 that a team's budget is self-managed (a check, not an approval). No policy or invariant was written. That the Mentor approves each arrangement rests on the candidate mode only.

## Used by

- `tech:journey/external-training-and-certification`, stage 3, "Choice of training provider and course" (with `bss:capability/vendor-selection-guidance`).
- `tech:journey/external-training-and-certification`, stage 5, "Completion and recording of the certification".

## Specification

[`../specifications/external-training-and-certification.feature`](../specifications/external-training-and-certification.feature)

## Contract

[`../contracts/external-training-and-certification.md`](../contracts/external-training-and-certification.md) (draft). No cross-domain contract was written: the only context-map row is with an external party (Training providers), and no row carries anything from Mentoring & skill growth to Business Support, to Team budget & profit-share allocation or to Payables.

## Personal data

A training arrangement for a member, the member's uncovered skill, and the member's completion or certification are facts about an identifiable employee. They are held in the Technical Team's own record, in Mentoring & skill growth (Talent Development 5), and never in this repository. What, if anything, passes to a training provider about the member is not recorded.

## Evidence

Nothing in the RAG covers employer-arranged training or certification in any jurisdiction. This entry states no law; the points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada).

## Open questions

1. *Closed (Talent Development 8, as amended):* paid training is checked against the team's agreed budget in Team budget & profit-share allocation ([Budget tracking](budget-tracking.md)); within an agreed line no new decision is needed, and a budget change goes to the team's consensus. The edge "requires Budget tracking" is proposed and needs agreement from `tech-team-management`.
2. *Closed (tech-061; P-82, third open register):* the team buys for itself within its agreed training budget line, with procurement advice as advice and not a gate; there is no separate limit, and above the line the team decides by consensus. The journey gap at stage 3 on the limit can be removed (for the Technical steward).
3. **Hand-overs with no context-map row:** to Team budget & profit-share allocation (another domain of the same team), to Payables, to People-practice training & materials (stage 2) and to Vendor management advice (stage 3). Payables' own entry pays purchases of Product Teams only (`mgmt:catalog/capability/team-purchase-payment`, open question 1).
4. *Closed (Talent Development 5):* a completion or certification is recorded in the Technical Team's own record, in Mentoring & skill growth. The journey's stage 5 gap is to be removed from the graph.
5. What follows when the member does not complete the course or obtain the certification, or when the training provider cannot deliver.
6. What happens when the member leaves or transfers while an arrangement is open (`tech:journey/departure-during-development`).
7. Whether evidence from the training reaches Learning effectiveness review (its open question 8) and Readiness review.
8. Role question, parked: no role exists for the member being trained, so the member's agreement to an arrangement cannot be tied to a role.
9. What, if anything, about the member is passed to a training provider, and under which privacy policy (Business Support's Data Management & Security).
10. Whether Business Support's people-practice programmes are offered to the Technical Team at all (stage 2; `bss.undecided.programmes-offered-to-technical-team`), and whether Business Support's vendor selection guidance serves the Technical Team (`bss:catalog/capability/vendor-selection-guidance`, open question 6).
