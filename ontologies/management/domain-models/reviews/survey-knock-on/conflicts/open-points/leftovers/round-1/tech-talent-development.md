---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/tech-talent-development
status: draft
owner: tech-talent-development
---

# Leftovers, round 1: tech-talent-development (L1, L2)

## L1. Which capability records the admission and the decline

**Answer.** No existing Technical capability fits, so I propose a new one in Membership & hiring (proposed id `tech:capability/placed-person-admission`), which records the admission or the decline. It uses `tech:capability/consensus-decision-making` for the consensus itself. Membership & hiring is `tech-team-management`'s subdomain, so the proposal needs agreement from `tech-team-management`, and from `mgmt-human-resources` for the hand-back to `mgmt:capability/technical-team-placement`.

**Basis.**
- Decision P1 (`../../OUTCOME.md`) and Conflict 7 in `/home/user/durion-organization/ontologies/technical/domain-models/decisions-steward-survey.md`: a placed person needs no further selection, and the team admits by consensus with no comparison of people.
- `tech:capability/member-selection` (graph.yaml, Membership & hiring) is "choosing who joins", which is a comparison, so it is the wrong fit. It is for hires the team selects itself.
- `tech:capability/consensus-decision-making` is generic and sits in Consensus decisions & escalation. It makes the decision but does not record an admission or a decline, or hand the decline back.
- `tech:capability/membership-change-handling` covers leaving and being selected away, not joining.
- `tech:journey/graduate-and-developing-employee-placement` stage 3, "Admission to the team", uses only `consensus-decision-making`, so the stage has no capability that records the outcome. Its stage 1 uses `mgmt:capability/technical-team-placement`.
- Talent Development 7 in the same decisions file gives the order: employment, placement proposed, admission by consensus, then `tech:capability/graduate-intake`.

**Proposal.** `tech:capability/placed-person-admission`, in Membership & hiring.
- It records the team's consensus to admit a placed person, or its decline with a team-level reason and no comparison of people.
- On admission it hands the person to `tech:capability/graduate-intake` (graduates) or to the developing employee's onboarding.
- On a decline it hands an uncompleted placement back to `mgmt:capability/technical-team-placement`. No applicant record is created and the person is not put on a Technical journey.
- Proposed mode: ai-assisted, with the consensus itself human-only.
- It would be used by stage 3 of the placement journey, alongside `consensus-decision-making`.
- Graph, catalog entry, contract and context-map changes follow only if adopted.

**What I could not accept.** Using `member-selection` for the admission, because it would put a comparison into a step the decision says carries none. I could also not accept recording the decline only as a generic team decision in `team-decision-record-keeping`, because then nothing would hand the decline back to Talent acquisition.

**Changes in my domain if adopted.** `tech:journey/graduate-and-developing-employee-placement` stage 3 adds the new capability. A decline never starts onboarding or a development plan in my domain: Capability assessment and Development planning begin only after admission. The Technical Team's context-map link to Talent acquisition stays as already recorded.

## L2. Whether a rule limits repeated declines or repeated asks

**Answer.** Yes, as a rule with no number. A further ask for the same person and the same team is allowed only when the team can see that something its recorded reason named has changed, such as mentor capacity or staffing fit. The team records that in the new admission consensus. The decision rests wholly with the Technical Team. The rule limits the asking and not the person: it carries no count and no ranking of people, and the person's employment is unaffected.

**Basis.**
- P1 (`../../OUTCOME.md`): a further placement into the same team is a new admission consensus, not an appeal, and the Technical Team decides whether and when one may be asked. Employment is unchanged, and the team-level reason carries no comparison of people.
- The Technical Team's own staffing checks, `tech:capability/mentor-capacity-monitoring` and `tech:capability/staffing-needs-planning`, are stage 2 of the placement journey. They are where "something changed" would show.
- Nothing in the Technical policies or the Talent Development decisions limits repeated asks (a search of `ontologies/technical/knowledge-catalog/policies/` found none).

**Proposal.**
- Where it sits: as a policy of the Technical Team's Membership & hiring, applied by `placed-person-admission` (L1), with `tech-team-management` as steward. This is not a Talent Development rule.
- Who may ask: the role holder in Talent acquisition. That side of the rule belongs to `mgmt-human-resources`.
- Policy content, left to the owner and not invented here: how long to wait before asking again.

**What I could not accept.** A fixed count or waiting period decided here, because that is policy content. I could also not accept any rule that keeps a record of a person's declines. It would turn into a comparison of people and give the person a second-class standing, which the pipeline safeguard (clear criteria, no permanent holding area) rules out.

**Changes in my domain if adopted.** None in Talent Development's own capabilities. In the transfer pathway (`tech:capability/transfer-candidate-availability`), a person declined by the Technical Team is not marked as unfit. Their development plan continues where they are.

## Cross-team conflicts

None found against `mgmt-human-resources` or `tech-team-management` in the recorded decisions. I did not read the other members' round-1 files. The open item is ownership of the new capability (Technical Membership & hiring) and of the "same team again" rule's two sides (Technical: whether admission is warranted; Management: when to ask again). Answering it would change a capability's owner, so I am not deciding it.
