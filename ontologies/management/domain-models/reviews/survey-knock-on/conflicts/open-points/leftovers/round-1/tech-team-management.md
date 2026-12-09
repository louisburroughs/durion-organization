---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/tech-team-management
status: draft
owner: tech-team-management
---

# Round 1: tech-team-management (L1, L2)

## L1. Which capability records the admission and the decline

**Answer.** No existing Technical capability in Membership & hiring does it, so I propose a new one, `tech:capability/placed-person-admission` (proposed id, does not exist yet), in Membership & hiring. It records the team's admission by consensus and the decline with its team-level reason, and gives the decline to `mgmt:capability/technical-team-placement`.

**Basis.**
- `ontologies/technical/domain-models/decisions-steward-survey.md`, "Open points from the conflicts", point 1: the decline is given from Membership & hiring, with a team-level reason and no comparison of people; no applicant record; no Technical journey on a decline.
- `ontologies/technical/domain-models/context-map.md` line 224: the Membership & hiring row for a declined placement (out to the team).
- Graph: `tech:journey/graduate-and-developing-employee-placement`, stage 3 "Admission to the team", `uses` only `tech:capability/consensus-decision-making`. That capability is the team's general decision-making (Consensus decisions & escalation), so it does not record an admission or a decline.
- `tech:capability/membership-change-handling` covers a resignation and a member leaving or selected elsewhere. It is not admission.
- `tech:capability/graduate-intake` sits in Talent Development's onboarding and starts only after admission, so it cannot hold the decline.
- `ontologies/management/knowledge-catalog/specifications/technical-team-placement.feature`, scenarios "A declined placement returns for a new decision" and "A further placement into the same team is a new admission".

**Proposal.** Create `tech:capability/placed-person-admission` ("Placed person admission"). It does these things:
- It receives the notice of a placement.
- It records the outcome of the team's consensus: admitted or declined.
- On a decline it records a team-level reason only and returns the placement to Talent acquisition.
- On an admission it hands over to graduate intake and first TMLU agreement.

Suggested mode: human-only for the consent, with AI-assisted record keeping. It would be `part_of` the Membership & hiring subdomain and `relates_to` `consensus-decision-making` and `mgmt:capability/technical-team-placement`. Journey stage 3 would `use` it as well. This is a proposal. Adopting it needs a graph change, a catalog entry, a specification and a contract, and The Board's confirmation.

**What I could not accept.** Nothing so far. I would not accept putting the decline in Employment & separation or in a Technical journey, since both are already decided against.

**Changes in my domain if adopted.**
- One new capability node and its `part_of` and `relates_to` edges.
- A new catalog entry, specification, contract and tool design.
- A stage-3 `uses` edge.
- The Technical context-map row (line 224) names the capability.
- The domain map's Membership & hiring capability list gains it.
- `tech-talent-development` is told that graduate intake follows admission only.

## L2. A rule limiting repeated declines or asks

**Answer.** Yes, I propose a rule without a number, a Technical Team policy owned by Membership & hiring and applied inside `placed-person-admission`. A further ask is a new admission consensus, not an appeal. The team decides whether and when it may be asked. It may ask for a stated change of circumstance since the decline, so that the same ask is not repeated unchanged. Any limit, waiting period or count is policy content for the team to set, not for me to invent.

**Basis.**
- Open point 1 decision (`decisions-steward-survey.md`, line 175): "the Technical Team decides whether and when one may be asked", and no comparison of people.
- The placement specification's scenario "A further placement into the same team is a new admission".
- The principle that Product Teams and the Technical Team decide their own membership. The Management side (role holder) decides the placement, not the team's admission.

**Proposal.**
1. The rule: "The Technical Team may require a further ask for the same person and team to state what has changed since the decline. It decides by consensus whether to take it up, and when."
2. The rule sits in the Technical Team's Membership & hiring as a draft policy applied by `placed-person-admission`.
3. The team records only the team-level reason, so repeated declines are not built into a profile of the person. What the team keeps about earlier declines is limited to that reason and the date. Whether to keep even that, and for how long, is an open question that touches retention and personal-data rules. It needs `mgmt-human-resources` and Data Management & Security.
4. The role holder in Talent acquisition keeps its own decision whether to place again. Management does not limit the team's admission decision.

**What I could not accept.**
- A rule that gives Management or Talent acquisition a cap on how many times the team may decline. It would turn admission into an approval gate on the team, against the decision that the team admits by consensus.
- A fixed number or period set now. Nobody has a basis for one.

**Changes in my domain if adopted.**
- One new draft policy in the Technical catalog and its link to the new capability.
- Placement-side wording in `technical-team-placement` ("whether and when") needs no change.
- Possibly a retention rule for decline records.

## Cross-team conflicts

None found against `mgmt-human-resources` or `tech-talent-development` on these two points, but I did not read their round-1 files. Needs agreement from `mgmt-human-resources` on the return of the placement to `mgmt:capability/technical-team-placement`, and from `tech-talent-development` on the hand-over after admission. Neither changes a journey's stages or a capability's owner beyond the new capability, which is mine to propose.
