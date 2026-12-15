---
id: tech:catalog/capability/experiment-based-learning
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/experiment-based-learning]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development, Mentoring & skill growth)
  - ontologies/technical/domain-models/context-map.md (Technology research & experiments to Mentoring & skill growth, "learning through experiments"; Onboarding & capability assessment to Mentoring & skill growth, "development plans"; Talent Development and Experimentation & Innovation, partnership)
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/development-planning
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/mentor-matching
  - tech:catalog/contract/practical-experimentation
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Experiment-based learning

Develops members' skills by having them work on real experiments alongside mentors.

The capability rests on the domain map (graph `basis: map`): Mentoring & skill growth holds "Mentoring and learning, much of it through real experiments", and the context map links Technology research & experiments with Mentoring & skill growth both ways: "Members learn by doing experiments, and experiments gain from their learning".

## Where it sits

Mentoring & skill growth subdomain, Talent Development domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The experiments a member works on belong to Technology research & experiments (Experimentation & Innovation), which runs them in the Technical Team's tools-development sandboxes; the two domains are partners (context map, section 2, "People learn through experiments, and experiments gain from their learning"), and only agreed messages cross between them: [`mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`](../contracts/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments.md). The development plan the learning works from comes from Onboarding & capability assessment in the same domain (context-map row "development plans"), and the Mentor from [Mentor matching](mentor-matching.md) in this subdomain.

## Roles

- Accountable: Mentor (`tech:role/mentor`).
- Contributing: no role has a `relates_to` edge to this capability in the graph. The journey names the Technology researcher (`tech:role/technology-researcher`) at stage 1 and the Sandbox steward (`tech:role/sandbox-steward`) at stage 2. Decided that the Technology researcher who owns an experiment agrees to host the member (Talent Development 8); the Sandbox steward's part is not recorded (Open questions, 2).
- The member who learns takes part, but no role for the person in development is in any graph (as in [Mentor matching](mentor-matching.md), open question 8).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: learning happens through a member working with a mentor on real experiments; AI helps with the work but cannot replace the mentoring.

*Proposed:* what is recorded here is the **learning experiment**, a member's taking part in a named experiment of Technology research & experiments, chosen by the Mentor because it fits the member's development plan, and the **evidence of growth** the Mentor gives from the member's work on it.

## Starts when

A member has an agreed development plan and a matched mentor (trigger of `tech:journey/mentoring-and-skill-growth`; `tech:catalog/contract/development-planning`, guarantee 3; `tech:catalog/contract/mentor-matching`, guarantee 3), and there are experiments in Technology research & experiments that members can join ("Comes from: Experimentation & Innovation: experiments that members join").

## Ends when

The member has worked on the chosen experiments alongside the Mentor, and the Mentor's evidence of the member's growth from that work is available to the check of progress against the plan (journey stages 2 and 4; graph edge from `tech:role/mentor` to `tech:capability/learning-effectiveness-review`, "Evidence of skill growth from mentoring and experiments").

## Exceptions

Settled by the graph's candidate mode (no recorded decision settles them):

- Experiments an AI agent suggests as fitting the plan are not a choice: the member is not recorded as working on any of them until the Mentor chooses one.

Settled by a recorded decision (Technical steward survey, 7 December 2026):

- A member joins an experiment only once the Technology researcher who owns it has agreed to host the member (Talent Development 8).
- A member a Product Team hired directly learns here only with a Technical Team mentor, matched on that Product Team's request (Talent Development 10).
- A member who needs access to the experiment's sandbox has it requested as part of Sandbox provisioning; Identity & access management grants it, and this capability grants none (Talent Development other 14; confirmed as settling the question by The Board's confirmation of 10 December 2026, point 16).

Settled by the catalog:

- The member's work on an experiment runs only in a tools-development sandbox, never in production or in a Product Team's sandbox ([Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md)).
- The member's work is not a recommendation; what an experiment found is recorded only in Practical experimentation, on the Technology researcher's confirmation (`tech:catalog/contract/practical-experimentation`, guarantees 2 and 4; [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md)).
- Taking part changes nothing about the member's employment, placement, role or base pay ([Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)).

Not settled; each is an open question:

- No experiment fits the member's plan. A skill that mentoring and experiments do not cover is the case for External training and certification (`tech:capability/external-training-and-certification`, graph description); whether this capability passes the gap on, and how, is not recorded.
- The experiment ends, or is set aside, before the member has shown the growth sought.
- The member leaves, or the placement ends, during the learning (`tech:journey/departure-during-development`).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): where the member's work runs.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): the member's work recommends nothing.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) and [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): learning sets no role, pay or employment.
- [Retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the records of learning experiments and evidence of growth are records Durion holds.
- No rule on learning through experiments is stated in a domain map, a "Decisions from review" row or the operating model, so no policy or invariant was written. That a Mentor chooses the experiment rests on the candidate mode only; that the researcher agrees to host is a recorded decision (Talent Development 8).

## Used by

- `tech:journey/mentoring-and-skill-growth`, stage 1, "Choice of experiments that fit the plan", and stage 2, "Hands-on work on experiments alongside the mentor".
- `tech:journey/innovation-intake-and-experiment`, stage 5, "Running of the experiment".
- `tech:journey/external-training-and-certification`, stage 6, "Application of the new skill in experiments".

Only the first has been taken through phases 5 to 8.

## Specification

[`../specifications/experiment-based-learning.feature`](../specifications/experiment-based-learning.feature)

## Contract

[`../contracts/experiment-based-learning.md`](../contracts/experiment-based-learning.md) (draft)

## Personal data

Which member works on which experiment, the development plan the choice is made from and the Mentor's evidence of the member's growth are facts about identifiable members. They are held where the work sits, in Mentoring & skill growth, and never in this repository. Whether the member is named in an experiment's findings is open.

## Open questions

1. *Closed (Talent Development 8 and tech-061):* the Technology researcher agrees to host, and the member's own agreement is needed. Joining an experiment is a revision of the development plan, so the member and the Mentor agree it in Development planning, and the researcher agrees to host.
2. What the Sandbox steward contributes here, and whether the Technology researcher gets a `relates_to` edge to the capability for the agreement to host. Neither has one.
3. What happens when no experiment fits the plan: whether the gap passes to External training and certification, to Research agenda setting, or to a revision of the plan.
4. What happens when an experiment ends or is set aside before the growth sought is shown.
5. What the Mentor's evidence of growth holds, and how often it is given. The glossary records that what evidence of growth holds is not recorded.
6. Whether time on a learning experiment is a commitment in the member's or the Mentor's TMLU. Team Management has no recorded links inside the team.
7. Whether the member is named in what an experiment records ("experiments gain from their learning"), and who may read it.
8. *Closed (Talent Development 10):* only with a Technical Team mentor matched on the Product Team's request, as a service.
9. No outside evidence has been gathered. Whether any law bears on records of employees' development and learning (US federal law and the states involved, which are not listed; then Canada, federal and provincial) is not in the RAG.
