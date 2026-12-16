---
id: tech:catalog/contract/experiment-based-learning
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/experiment-based-learning
graph_nodes: [tech:capability/experiment-based-learning]
sources:
  - tech:catalog/capability/experiment-based-learning
  - tech:catalog/specification/experiment-based-learning
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/mentor-matching
  - tech:catalog/contract/practical-experimentation
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Experiment-based learning: capability contract

Promises a member in development, and the check of progress that works from the result, that the member learns on an experiment only when a Mentor has chosen it to fit the member's agreed development plan, works on it alongside the Mentor and only in a tools-development sandbox, and that the Mentor's evidence of the member's growth is available to the check of progress; and promises the member and every team that the learning changes nothing about employment, records no findings and recommends nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The development plan | The member's agreed development plan | Onboarding & capability assessment (Development planning), by the context-map row "development plans" | yes | always |
| The pairing | That the member has a Mentor, and which Mentor | Mentoring & skill growth (Mentor matching) | yes | always |
| Experiments members can join | An experiment set up in Technology research & experiments, with what it is to prove and its ready sandbox | Technology research & experiments (Practical experimentation; the Technology researcher role), by the context-map row "learning through experiments" | no | always |
| The Mentor's choice | That a person holding the Mentor role has chosen the experiment as fitting the member's plan | Mentor (role) | yes | to record a learning experiment |
| The researcher's agreement to host | That the Technology researcher who owns the experiment agrees to host the member (Talent Development 8) | Technology researcher (role) | yes | to record a learning experiment |
| The member's agreement to join | That the member agrees to join the experiment. Joining is a revision of the development plan, so the member and the Mentor agree it in Development planning (tech-061) | The member (no role in a graph); the Mentor (role) | yes | to record a learning experiment |
| Evidence of growth | What the Mentor observed of the member's growth in the work on the experiment. *Proposed:* Open: what it holds (entry, open question 5) | Mentor (role) | yes | to record evidence |
| Whose learning is asked about | Which member, or which experiment, the learning is read for | Whoever reads; held in Mentoring & skill growth | yes | when learning is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Suggested experiments, awaiting the Mentor's choice | Experiments that may fit the member's plan, prepared with AI help | Mentor (role) | yes |
| The learning experiment | That the member works on a named experiment alongside the Mentor, for the member's plan | Mentoring & skill growth (held there); Technology research & experiments, by the cross-domain contract on "learning through experiments" | yes |
| Evidence of growth | The Mentor's evidence of the member's growth from the work | Mentoring & skill growth: Learning effectiveness review (the Capability assessor role); also available to Capability assessment as a Mentor's observations and, by the context-map row "readiness", to Readiness review | yes |

## Preconditions

1. The member has an agreed development plan, passed to Mentoring & skill growth (`tech:catalog/contract/development-planning`, guarantee 3; specification, "No experiment is chosen without an agreed plan and a matched Mentor").
2. The member has a standing pairing with a Mentor (`tech:catalog/contract/mentor-matching`, guarantee 3; same scenario; journey trigger).
3. To record a learning experiment: the experiment is set up in Technology research & experiments, with a stated purpose and a ready tools-development sandbox (`tech:catalog/contract/practical-experimentation`, preconditions 2 and 3; first scenario).
4. *Proposed.* To record a learning experiment: a person holding the Mentor role has chosen the experiment as fitting the plan ("An experiment an AI agent suggests is not a choice"). Rests on the candidate mode reason.
5. To record evidence of growth: the member has a recorded learning experiment (first scenario).
6. To record a learning experiment: the Technology researcher who owns the experiment has agreed to host the member ("A member joins an experiment only when its researcher agrees to host"; Talent Development 8).
7. To record a learning experiment: the member and the Mentor have agreed the joining as a revision of the development plan in Development planning (`tech:capability/development-planning`; "A member joins an experiment only with the member's own agreement"; tech-061).

## Guarantees

1. *Proposed.* A member is shown as learning on an experiment only once a Mentor has chosen it as fitting the member's agreed development plan; experiments an AI agent suggests are not a choice ("A member learns on an experiment chosen to fit the development plan, alongside the Mentor"; "An experiment an AI agent suggests is not a choice"). Rests on the candidate mode.
2. The member works on the experiment alongside the Mentor; *Proposed:* AI may help with the work but gives no mentoring in the Mentor's place (first scenario; graph mode reason).
3. No experiment is chosen for a member who has no agreed development plan or no matched Mentor ("No experiment is chosen without an agreed plan and a matched Mentor").
4. The member's work on an experiment runs only in a tools-development sandbox, never in production or in a Product Team's sandbox ("The member's work on an experiment stays out of production"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
5. The Mentor's evidence of the member's growth from the work is recorded and available to the check of progress against the plan (first scenario; graph edge from `tech:role/mentor` to `tech:capability/learning-effectiveness-review`).
6. Learning on an experiment never makes, changes or ends the member's employment or placement, sets no published role and no base pay, and is not a readiness finding ("Learning on an experiment leaves employment, role and base pay as the Management Team set them").
7. This capability records no experiment findings and no recommendation: what the member's work adds to an experiment is recorded in Practical experimentation only on the Technology researcher's confirmation (entry, Exceptions; `tech:catalog/contract/practical-experimentation`, guarantees 2 and 4).
8. A member is shown as learning on an experiment only once the Technology researcher who owns it has agreed to host the member ("A member joins an experiment only when its researcher agrees to host"; Talent Development 8).
9. A member is shown as learning on an experiment only once the member and the Mentor have agreed the joining as a revision of the development plan ("A member joins an experiment only with the member's own agreement"; tech-061).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An experiment is to be chosen for a member whose development plan is not agreed | `tech.not-ready.development-plan-not-agreed` (existing) | No experiment is chosen (guarantee 3) | Has the plan drafted and agreed (`tech:capability/development-planning`) |
| An experiment is to be chosen for a member with no standing pairing | `tech.not-ready.member-has-no-mentor` | No experiment is chosen (guarantee 3) | Has a Mentor matched (`tech:capability/mentor-matching`) |
| *Proposed.* A suggested experiment is to be recorded, or read, as the member's learning and no Mentor has chosen it | `tech.not-ready.learning-experiment-not-chosen-by-mentor` | The member is not shown as learning on it (guarantee 1) | Puts the suggestion to the Mentor |
| The experiment named is not recorded in Technology research & experiments | `tech.not-found.experiment-not-found` (existing) | Nothing is recorded | Checks which experiment is meant |
| The experiment has no ready tools-development sandbox | `tech.not-ready.experiment-sandbox-not-ready` (existing) | Nothing of the member's work runs (guarantee 4) | Leaves it to Practical experimentation and Sandbox provisioning; tries again |
| *Proposed.* No experiment that fits the member's plan is available | `tech.not-found.no-experiment-fits-plan` | Nothing is recorded; the plan stands. Open: where the gap goes (entry, open question 3) | Raises the gap with the Capability assessor; a skill experiments do not cover is the case for External training and certification |
| Evidence of growth is to be recorded for a member with no recorded learning experiment | `tech.not-ready.no-learning-experiment-recorded` | Nothing is recorded | Records the learning experiment first |
| The capability is asked to run the work in production, record findings or a recommendation, judge readiness or progress, or change the member's TMLU, role, pay or employment | `tech.declined.outside-experiment-based-learning` | Nothing of it is done (guarantees 4, 6 and 7) | Practical experimentation for findings; Learning effectiveness review for progress; Readiness review for readiness; the Management Team for employment |
| The Technology researcher who owns the experiment has not agreed to host the member | `tech.not-ready.researcher-has-not-agreed-to-host` | The member is not shown as learning on it (guarantee 8) | Asks the Technology researcher |
| The member has not agreed to join the experiment, or the joining is not agreed as a revision of the plan | `tech.not-ready.member-has-not-agreed-to-join-experiment` (existing) | The member is not shown as learning on it (guarantee 9) | Has the member and the Mentor agree the revision in Development planning |
| *Proposed.* The experiment ends or is set aside before the growth sought is shown | `tech.undecided.experiment-ends-during-learning` | The evidence already recorded stands; the plan stands | Stops and raises the open question (entry, open question 4) |
| The member needs access to the experiment's sandbox and Identity & access management has not granted it | `tech.not-ready.lab-access-not-granted` (existing, reused) | No access is granted here; the member's work does not start in the sandbox (guarantee 4) | Has the access requested through Sandbox provisioning, which Identity & access management grants (Talent Development other 14); waits for the grant |
| The member is one a Product Team hired directly and that team has not asked for a Technical Team mentor | `tech.declined.mentoring-not-requested-by-product-team` | No experiment is chosen; with no matched Mentor, guarantee 3 holds (Talent Development 10) | Leaves it to the Product Team to ask for a mentor |
| *Proposed.* The member or the Mentor leaves, or the placement ends, during the learning | `tech.withdrawn.person-left-during-development` (existing) | Open; guarantee 6 still holds | Open (`tech:journey/departure-during-development`) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 3, guarantee 4.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 7.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 6).
- No policy or invariant on learning through experiments exists. Guarantee 1 and precondition 4 rest on the candidate mode only; precondition 6 and guarantee 8 on the Technical steward survey decision of 7 December 2026, Talent Development 8.

## Related capabilities

Edges to other capabilities of `tech:journey/mentoring-and-skill-growth` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Experiment-based learning | requires | Development planning (`tech:capability/development-planning`) | Precondition 1 holds only because an agreed plan passed to Mentoring & skill growth (its guarantee 3; journey trigger) |
| Experiment-based learning | requires | Practical experimentation (`tech:capability/practical-experimentation`) | Precondition 3 holds only because the experiment was set up there with a stated purpose and a ready sandbox (its preconditions 2 and 3; stage 1) |
| Experiment-based learning | parallel_with | Research agenda setting (`tech:capability/research-agenda-setting`) | Both in stage 1, "Choice of experiments that fit the plan". Not `requires`: no source says a learning experiment must be on the agreed agenda |
| Experiment-based learning | parallel_with | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Both in stage 2. The sandbox reaches the learning through the experiment (precondition 3), so the dependency is reported on Practical experimentation |
| Learning effectiveness review (`tech:capability/learning-effectiveness-review`) | requires | Experiment-based learning | Its precondition 2 holds only because the Mentor's evidence of growth was recorded here (guarantee 5; stages 2 and 4). Reported from the other side as well |

No edge is reported to Business Support's coaching (stage 3): coaching is supplementary and at the member's request, and nothing here depends on it or starts it. Mentor matching is outside this journey; precondition 2 depends on it.

## Links

- Capability entry: [`../capabilities/experiment-based-learning.md`](../capabilities/experiment-based-learning.md)
- Specification: [`../specifications/experiment-based-learning.feature`](../specifications/experiment-based-learning.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 8 (the researcher agrees to host). The Technical domain map states "Mentoring and learning, much of it through real experiments".
- Cross-domain contracts it relies on: [`mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`](mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments.md) (Talent Development and Experimentation & Innovation are different domains). The row "development plans" needs none: both subdomains are in Talent Development.

## Open questions

1. *Closed (Talent Development 8 and tech-061):* the Technology researcher agrees to host (precondition 6), and the member's own agreement is needed: joining is a revision of the development plan, agreed by the member and the Mentor (precondition 7). No context-map row yet carries the researcher's agreement from Technology research & experiments.
2. Where a gap goes when no experiment fits the plan (entry, open question 3).
3. What happens when an experiment ends before the growth sought is shown (entry, open question 4). No operation ends a learning experiment.
4. What the Mentor's evidence of growth holds and how often it is given (entry, open question 5). Guarantee 5 names no content or frequency.
5. Whether a learning experiment is a TMLU commitment (entry, open question 6). No output to Responsibilities & TMLUs is promised.
6. Whether the member is named in what an experiment records (entry, open question 7).
7. Whether any law bears on records of employees' development (entry, open question 9). No source is in the RAG.
8. *Closed (Talent Development other 14; The Board's confirmation of 10 December 2026, point 16):* a person's access to a lab sandbox is granted in Identity & access management and requested as part of Sandbox provisioning; this capability grants none. `tech.undecided.sandbox-access-for-a-person` is no longer raised here; `tech.not-ready.lab-access-not-granted` is raised while the grant is awaited.
