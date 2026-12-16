---
id: tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-research-experiments
  to: tech:subdomain/mentoring-skill-growth
  carries: learning through experiments
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/mentoring-skill-growth, tech:subdomain/technology-research-experiments]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/experiment-based-learning
  - tech:catalog/specification/experiment-based-learning
  - tech:catalog/contract/experiment-based-learning
  - tech:catalog/contract/practical-experimentation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-011)
---

# Mentoring & skill growth to Technology research & experiments, learning through experiments: cross-domain contract

Promises Technology research & experiments that a member joins one of its experiments to learn only when a Mentor has chosen the experiment to fit the member's agreed development plan, works on it alongside the Mentor and within the experiment's own sandbox, and that the learning takes nothing of the experiment's purpose, findings or recommendation away from it; and leaves the experiment, its sandbox and its findings to Technology research & experiments.

## Context-map link realized

- Technical Team context map, section 1: "Technology research & experiments | Mentoring & skill growth (both ways) | learning through experiments | Members learn by doing experiments, and experiments gain from their learning" (`ontologies/technical/domain-models/context-map.md`).
- Same map, section 2, between domains: "Talent Development ↔ Experimentation & Innovation | Partnership | People learn through experiments, and experiments gain from their learning."

Only the Technical Team's map shows the link; it is inside one team. The row runs both ways. *Proposed:* this contract covers the half that Mentoring & skill growth exposes (a member taking part in an experiment to learn, and what the member's learning brings to it), so it is named from that side; the front matter keeps the row's direction as the map states it. The other half, the experiments members can join, is Technology research & experiments' own and is described in its capability contract (`tech:catalog/contract/practical-experimentation`); no separate contract for it is written here (Open questions, 1).

## Owner

Mentoring & skill growth (Technical Team, Talent Development) owns the meaning of a member's learning on an experiment: which member, chosen by which Mentor, for which development plan. Technology research & experiments (Technical Team, Experimentation & Innovation) is its partner: the experiment, what it is to prove, its sandbox and its findings remain that subdomain's. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| *Proposed:* The learning experiment | That a member works on a named experiment alongside a Mentor, for the member's development plan | yes: it names a member; held in Mentoring & skill growth. *Proposed:* Whether the experiment's side may record the member's name is open | Once the Mentor has chosen the experiment, the Technology researcher has agreed to host the member, and the member and the Mentor have agreed the joining as a revision of the plan (`tech:catalog/contract/experiment-based-learning`, guarantees 1, 8 and 9) |
| *Proposed.* The member's work on the experiment | What the member does in the experiment, alongside the Mentor | Open: whether the member is named in it | While the learning experiment lasts. When it ends is open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Experiments members can join | An experiment set up with a stated purpose and a ready tools-development sandbox | no | To choose (`tech:catalog/contract/practical-experimentation`, preconditions 2 and 3) |
| Agreement to the member joining | That the Technology researcher who owns the experiment agrees to host the member (Talent Development 8); the member's own agreement, agreed with the Mentor as a revision of the plan, is held in Mentoring & skill growth (open register tech-061) | no | Before the member is shown as learning on the experiment |

## Permitted interactions

An **agreed message between partner domains** inside the Technical Team (context map, design principle 4: "Between domains, only agreed messages cross"). It is not an approval gate on either side's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Mentoring & skill growth (the Mentor role) | Choose an experiment that fits a member's plan; work on it alongside the member; give evidence of the member's growth from the work | Change what the experiment is to prove; confirm or record its findings; recommend anything; run any of it outside a tools-development sandbox |
| Technology research & experiments (the Technology researcher role) | Offer experiments members can join; take what the member's work shows into the findings it confirms | *Proposed:* Assess the member, judge the member's progress or readiness, or record anything about the member's development |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Learning experiment | Technical Team | In the glossary (draft); its note "whether the Technology researcher or the member must agree to it is open" predates Talent Development 8 and tech-061 |
| Development plan | Technical Team | |
| Evidence of growth (through mentoring) | Technical Team | Here from mentoring on experiments |
| Experiment findings | Technical Team | Recorded only in Practical experimentation |
| Lab environment | Technical Team | The tools-development sandboxes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A member is to join an experiment and no Mentor has chosen it for the member's plan | `tech.not-ready.learning-experiment-not-chosen-by-mentor` | Nothing; the member does not join |
| *Proposed.* The experiment named is not recorded | `tech.not-found.experiment-not-found` | Checks which experiment is meant |
| *Proposed.* The experiment has no ready sandbox | `tech.not-ready.experiment-sandbox-not-ready` | Has a sandbox provisioned for the experiment |
| The Technology researcher who owns the experiment has not agreed to host the member (Talent Development 8) | `tech.not-ready.researcher-has-not-agreed-to-host` | The member is not shown as learning on it; Mentoring & skill growth asks the Technology researcher |
| The member has not agreed to join the experiment, or the joining is not agreed by the member and the Mentor as a revision of the plan (open register tech-061) | `tech.not-ready.member-has-not-agreed-to-join-experiment` | The member is not shown as learning on it; the member and the Mentor agree the revision in Development planning |
| *Proposed.* The experiment ends or is set aside while a member is learning on it | `tech.undecided.experiment-ends-during-learning` | Raises the open question |
| Mentoring & skill growth is asked to record findings or a recommendation, *Proposed:* or Technology research & experiments to judge a member | `tech.declined.outside-experiment-based-learning` | Each side keeps to its own part |

## Links

- Capability contracts on each side: [`experiment-based-learning.md`](experiment-based-learning.md); [`practical-experimentation.md`](practical-experimentation.md).
- Specifications: [`../specifications/experiment-based-learning.feature`](../specifications/experiment-based-learning.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical steward survey, Talent Development 8 (the Technology researcher agrees to host); open register, tech-061 (the member's own agreement).

## Open questions

1. The row runs both ways. Whether one contract should cover both halves, or Technology research & experiments should own a second contract for the experiments it offers to members, is not decided; this contract is named from the side that wrote it.
2. *Closed:* the Technology researcher agrees to host (Talent Development 8), and the member's own agreement is needed, agreed with the Mentor as a revision of the plan (open register tech-061); the undecided code for this question is no longer used here (open register 2, tech2-011).
3. Whether the member is named in what the experiment records, and who on the experiment's side may read it (capability entry, open question 7).
4. When a learning experiment ends, and what each side is told (capability entry, open question 4).
5. No event is defined on this contract yet; the learning experiment crosses as a fact the partner reads.
