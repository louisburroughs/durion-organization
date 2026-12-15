---
id: tech:catalog/capability/advancement-criteria-definition
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/advancement-criteria-definition]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (tech:capability/advancement-criteria-definition; tech:journey/advancement-criteria-setting)
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Advancement & transfer pathways; Decisions from review, "Who decides a transfer?")
  - ontologies/technical/domain-models/context-map.md (Talent Development links; Product Team, Business Support Team and Management Team rows for Advancement & transfer pathways)
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/technical-skills-framework
  - tech:catalog/capability/readiness-review
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/capability/team-decision-record-keeping
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/capability/advancement-outcome-intake
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
---

# Advancement criteria definition

Defines and publishes clear criteria and paths by which a member advances. The criteria describe what a member must show to advance (or, in the journey's wording, to become available for transfer); they name no person, judge nobody's readiness and decide no advancement or transfer.

## Where it sits

Subdomain **Advancement & transfer pathways**, in the Technical Team's **Talent Development** domain ("Clear criteria and paths to advance", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability, through its contributing role, to the [Technical skills framework](technical-skills-framework.md) in Onboarding & capability assessment ("Alignment of criteria with the technical skills framework"). Both subdomains are in Talent Development and may share a model. Judging a member against the criteria sits in [Readiness review](readiness-review.md), in this subdomain.

The capability's basis in the graph is `map`: the domain map names "clear criteria and paths to advance", and the operating model names "clear advancement and transfer criteria" as a *proposed* safeguard (`mgmt:rag/organizational-operating-model`; evidence, not policy).

## Roles

- **Accountable:** Talent pathway steward (`tech:role/talent-pathway-steward`; "keeping the advancement and transfer criteria clear and published").
- **Contributing:** Capability assessor (`tech:role/capability-assessor`; alignment of the criteria with the technical skills framework).
- In the journey: the Membership coordinators of the Product Teams (`pt:role/membership-coordinator`) and of Business Support (`bss:role/bss-membership-coordinator`) at stage 2, consultation; the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) and the Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`) at stage 3; the Consensus facilitator (`tech:role/consensus-facilitator`) at stage 4. None of them is related to this capability in the graph.
- Decided 7 December 2026 (Technical steward survey, Talent Development 1): the views of Product Teams and Business Support are invited inside this capability (no capability of its own carries the consultation), and the Technical Team agrees the criteria by consensus.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Criteria shape people's careers and must be agreed by people who answer for them; AI helps draft and check consistency." A draft prepared by AI is not the criteria.

## Starts when

Criteria are needed for the first time, or the skills framework, role frameworks or reporting show they need to change (trigger of `tech:journey/advancement-criteria-setting`, a candidate journey). Stage 1 drafts the criteria from the skills framework.

## Ends when

The criteria and paths, as the team has agreed them, are published, so that members, Product Teams and Business Support can see them (journey outcome and stage 5, candidate). Once published they are the criteria a [Readiness review](readiness-review.md) is judged against (its precondition 1).

The Management Team does not approve the criteria; it is informed by report (Technical steward survey, Talent Development 1). Where the criteria are published is not decided (gap on stage 5): see Open questions 2.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Criteria decide no transfer.** A member moves to another team only when that team selects the member; being ready under the criteria is not a transfer ([policy](../policies/transfer-needs-selection-by-the-receiving-team.md), points 1 and 2). The criteria cannot bind a Product Team or Business Support to select anybody.
- **Criteria set no role and no base pay.** The Management Team determines the roles and their base pay ([Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 1).
- **No team agreement, no publication.** In the candidate journey the criteria are published (stage 5) only after the team's agreement (stage 4, with [Consensus decision-making](consensus-decision-making.md)). Where the team has not reached consensus, the draft is not published and the criteria stand as last published; the failed consensus follows the team's general route ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), point 3). The order of 5 December 2026 is for hiring decisions only.
- **The team decides; the Management Team is informed.** The Technical Team agrees the criteria by consensus after inviting the views of Product Teams and Business Support; the Management Team does not approve them and is informed by report (Technical steward survey, Talent Development 1). Views given are an input; they decide nothing and bind no team.
- **Publication reads the published role and pay framework.** Criteria are published only once the Management Team's role and pay framework has been published and read; the read is a check, not an approval. The criteria and the role and pay framework are drafted in parallel and neither waits for the other (Technical steward survey, Talent Development 2).

- **A draft that does not match the published role and pay framework is not published** (tech-059, Board choice, Option B). No advancement is decided on it. The Technical Team revises the criteria, or sends a request to the Management Team in the next [Advancement and transfer reporting](advancement-and-transfer-reporting.md) report; the published framework stays as it is until the Management Team changes it. A request for a role that is missing goes to Talent acquisition and the Management Team decides; it does not travel only through the Technical report.
- **The agreed criteria are reported** (tech-063, Board choice, Option B). Advancement and transfer reporting also tells the Management Team of agreed criteria (no member names), and the same report is sent to Talent acquisition's role and pay frameworks.

Not settled; each is an open question:

- Criteria are revised while a readiness finding rests on the earlier ones (Open questions 6).

## Rules it depends on

- [A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft).
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft), point 1.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft; applies through the Technical domain map's Consensus decisions & escalation).
- The criteria are drafted from the [Technical skills framework](technical-skills-framework.md) (journey stage 1; that capability's description names "advancement criteria").
- Who agrees the criteria (the Technical Team by consensus, the Management Team informed by report) and that publication reads the published role and pay framework are recorded decisions (Technical steward survey, Talent Development 1 and 2). No rule on what the criteria contain or how often they are revised is stated anywhere, so no policy or invariant was written.

## Used by

- `tech:journey/advancement-criteria-setting`, "Setting and revising the advancement and transfer criteria": stage 1, Drafting of criteria from the skills framework; stage 5, Publication of the criteria and paths. The specification and contract are written for this journey.
- Also in the graph, not taken through phase 5 for this capability: `tech:journey/unselected-ready-member` (stage 3, Advancement within the Technical Team as an alternative).

## Specification

[`../specifications/advancement-criteria-definition.feature`](../specifications/advancement-criteria-definition.feature)

## Contract

[`../contracts/advancement-criteria-definition.md`](../contracts/advancement-criteria-definition.md) (draft)

## Personal data

None. The criteria and paths describe what a member must show, not any member. Facts about a member measured against them (evidence, findings) sit in Readiness review and Mentoring & skill growth.

## Open questions

1. *Closed (Technical steward survey, Talent Development 1):* the Technical Team agrees the criteria by consensus; the Management Team does not approve them and is informed by report. *Closed (tech-063):* the report is [Advancement and transfer reporting](advancement-and-transfer-reporting.md), which also goes to Talent acquisition's role and pay frameworks. Whether the Management Team must agree the skills framework stays open there (its entry, open question 1).
2. **Where the criteria are published and who may read them** (gap on stage 5; the Technical context map's next steps propose a knowledge-catalog entry for the transfer criteria). The journey's outcome says members, Product Teams and Business Support can see them; no context-map row carries the criteria to those teams. The rows from this subdomain carry "members available for selection" (Product Team, Business Support) and "advancement & transfer outcomes" (Management Team) only.
3. **The read of the role and pay framework** (stage 3). Decided (Talent Development 2): publishing reads the published role and pay framework as a precondition, a check and not an approval, and neither framework waits for the other. *Closed (tech-059):* a draft that does not fit the published framework is not published; the team revises it or sends a request to the Management Team in the next report, and the framework stays as published. Still open: how a level in the criteria relates to a published role. Advancement outcome intake (stage 3 in the graph) receives outcomes, not criteria (its open question 6).
4. *Closed (Talent Development 1):* the views of Product Teams and Business Support are invited inside this capability, before the team's agreement; no capability of its own carries the consultation. How the invitation and the views travel has no context-map row yet.
5. **Advancement and transfer.** The graph description says "by which a member advances"; the journey says "advances or becomes available for transfer". Whether transfer has criteria of its own, or criteria per receiving team, is not recorded (also Readiness review, open question 2).
6. **Revision.** What happens to readiness findings that rest on earlier criteria, and whether earlier versions are kept.
7. **What the criteria hold** (levels, paths, evidence asked for) is not recorded; nothing here assumes it. Whether a valued specialist career inside the Technical Team is one of the paths is undecided (gap on stage 3 of `tech:journey/unselected-ready-member`).
8. **Outside evidence.** Whether any US federal or state rule (states not listed), or Canadian federal or provincial rule, bears on written criteria used for promotion and internal moves (for example equal-employment rules on promotion criteria) is not in the RAG. No legal point is stated here.
9. **Who holds the Talent pathway steward role.** *Closed (R-09, The Board, fifth open register, 11 December 2026):* holding the Talent pathway steward role is a responsibility given to a member in their TMLU after the team's consensus; the TMLU steward (`tech:role/tmlu-steward`) is accountable and the Consensus facilitator (`tech:role/consensus-facilitator`) convenes that consensus. Who may hold it (for example, whether the holder must be an experienced mentor) is policy content no source sets.
