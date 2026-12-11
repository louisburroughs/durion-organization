---
id: bss:catalog/capability/legal-awareness-training
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/legal-awareness-training]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management, bss:catalog/capability/legal-obligation-tracking, bss:catalog/contract/legal-obligation-tracking, mgmt:catalog/capability/mandatory-cross-team-change-coordination, pt:catalog/capability/mandatory-change-planning, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)"]
---

# Legal awareness training

Teaches teams the legal constraints that recur in their work, so they recognise them before asking for advice (graph description, candidate).

The capability is a proposal of the domain agent (graph, `basis: proposal`); the domain map does not name it. It is help to meet a constraint, not a constraint itself: legal obligations "come with an explanation and help to meet them, which is Business Support's work, not part of the publication" ([Management policy](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md), point 4).

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

The graph also relates it to People-practice training & materials ("source of the training format and materials practice") and to Marketing methods & training ("the advertising and consent constraints, carried in its own training").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`).
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Recurring contract topics for the training"; IP recorder (`bss:role/ip-recorder`), "Recurring IP and licence topics for the training".
- Also named in `bss:journey/legal-awareness-training`: the People-practice trainer (`bss:role/people-practice-trainer`) at stage 2, "Preparation of materials"; the Service demand analyst (`bss:role/service-demand-analyst`) at stages 1 and 4, through other capabilities.
- Recipients, not roles of this capability: the teams taught. No graph role stands for a team member as such.

## How it is done

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Training content states legal constraints, so the outside service supplies or checks it; a role holder approves before teams are taught." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- "Recurring questions, a change in the law, or a team's request show a training need" (`bss:journey/legal-awareness-training`, trigger).
- In `bss:journey/legal-obligation-tracking`, stage 5, "Notice to affected teams": a change in the law has been assessed and stands in the obligations view (`bss:catalog/contract/legal-obligation-tracking`, guarantee 2), and the teams it affects are to know of it.

## Ends when

"Teams have current training on recurring legal constraints" (`bss:journey/legal-awareness-training`, outcome): the Regulatory advisor has approved a training release and it has been delivered to the teams (stage 3, "Delivery to teams"). Whether the training had an effect on recurring questions is reviewed elsewhere (stage 4, Service satisfaction measurement).

In `bss:journey/legal-obligation-tracking` it ends when the affected teams have been told of the change; that "team advice reflect[s] it" is part of that journey's outcome.

## Exceptions

Settled by a recorded source:

- **The legal content is the outside service's; a release stands only once the Regulatory advisor has approved it.** Training that is not approved is not delivered; the last approved release stays the one teams take ([policy](../policies/legal-advice-from-third-party-expert-service.md); graph mode reason).
- **Training is offered, never a gate.** Interfaces to Product Teams carry advice, options and services; even non-negotiable legal constraints "come with an explanation and help to meet them" (Business Support context map, design principles 1 and 2). The Regulatory advisor holds the responsibility "without holding a veto" (graph, role description).
- **Training states no obligation of its own.** Obligations are published once by the Management Team's Compliance, and other domains "do not keep a version of their own" ([Management policy](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md), points 1 and 2). A change in the law is taught only once it stands in the obligations view ([legal obligation tracking contract](../contracts/legal-obligation-tracking.md), guarantee 2).
- **A notice of a change in the law declares no mandatory change.** Compliance declares a change that comes from a legal obligation; Shared services management (Management Team) publishes it, tracks progress and takes later-date requests, and the change and its date reach teams from there (conflict 13, answer B; Legal advice alone never makes a change mandatory; the Management Team brings its policy into line: [Management policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 and 4).

Not settled; each is an open question:

- How a legal change becomes a mandatory change for teams (gap in `bss:journey/legal-obligation-tracking`, stage 5).
- Whether any training may be required of a team, for example because a law or a published obligation requires it.
- The outside service cannot deliver, or the Regulatory advisor does not accept what it supplies.
- What is recorded about the people who took part, and where.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team, draft), points 1, 2 and 4.
- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft), points 1 and 4.
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"). No catalog entry states the principles yet.
- No rule on the accessibility of training material is recorded.

## Used by

- `bss:journey/legal-obligation-tracking`, "Tracking a change in the law", stage 5, "Notice to affected teams".
- Also, per the graph (not taken through phase 5 here): `bss:journey/legal-awareness-training`, stages 2 ("Preparation of materials") and 3 ("Delivery to teams").

## Specification

[`../specifications/legal-awareness-training.feature`](../specifications/legal-awareness-training.feature)

## Contract

[`../contracts/legal-awareness-training.md`](../contracts/legal-awareness-training.md) (draft). No cross-domain contract: no context-map row carries legal awareness training or a notice of a change in the law from Regulatory & compliance advisory to any team (open question 2).

## Evidence

The repository holds no source on laws that require particular training of team members or employees, on the accessibility of training material, or on whether teaching legal constraints by a role that is not a lawyer counts as giving legal advice (US federal and the states involved, which are not listed; then Canada). This entry states no law.

## Open questions

1. *Closed by Legal 14 and conflict 13:* Compliance declares a mandatory change that comes from a legal obligation, from its obligations register; Shared services management publishes it, tracks it and takes later-date requests; stage 5's notice is not training given here.
2. No context-map row carries the training, or a notice of a change in the law, from Regulatory & compliance advisory to Product Teams, the Technical Team or the Management Team; the rows that exist are "compliant-path design" (Product Teams, two-way) and "obligations" (Compliance, two-way). Whether "compliant-path design" covers training is not recorded.
3. No row carries recurring questions from Service usage & demand reporting, or the training format from People-practice training & materials. *Closed for Marketing methods & training (third open register, bss3-041, 10 December 2026):* the advertising and consent constraints reach it as "explained constraints (on request)" on the existing, widened row from Regulatory & compliance advisory; no new row and no separate hand-over message. The privacy half travels on `privacy-requirements-published` (Data Management & Security's).
4. *Closed by Legal 6:* training is required only where the law requires it and Compliance publishes it; otherwise it is offered on request. The specification adds that case.
5. Whether the third-party expert service supplies the content, checks content drafted in-house, or both (the mode reason says "supplies or checks"), and whether it is the same party as the context map's External law firms or the Training & coaching providers.
6. What happens when the outside service cannot deliver, or the Regulatory advisor declines its content.
7. *Closed (second confirmation cycle, 10 December 2026, Q-106):* only a count of participants per team and session is recorded, held in Regulatory & compliance advisory, with no named participants; it is not personal data. Which US states and Canadian provinces require a named record of who completed required training is evidence still needed; such a record would be an employer's record, not kept here.
8. Whether the People-practice trainer's agreement on format is needed before release.
9. Which US states, and whether Canada, the training must cover: the states where Durion's people and customers are located are not listed.
10. Accessibility requirements for training material (law not evidenced in the RAG).
