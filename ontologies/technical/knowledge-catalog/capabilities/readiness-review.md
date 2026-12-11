---
id: tech:catalog/capability/readiness-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/readiness-review]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Advancement & transfer pathways; Decisions from review, "Who decides a transfer?")
  - ontologies/technical/domain-models/context-map.md (Mentoring & skill growth to Advancement & transfer pathways, "readiness")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/journey-map.md (Changing an employee's pay after advancement)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - tech:catalog/contract/transfer-candidate-availability
  - tech:catalog/capability/capability-assessment
  - tech:catalog/capability/technical-skills-framework
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-072)
---

# Readiness review

Judges a member's readiness to advance or transfer against the published criteria, using the growth shown through mentoring. It judges readiness; it decides no advancement and no transfer, and it lists nobody for selection.

## Where it sits

Subdomain **Advancement & transfer pathways**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Mentoring & skill growth** ("source of evidence of readiness"), in the same domain; the Technical context map carries it: "Mentoring & skill growth | Advancement & transfer pathways | readiness | Growth leads to advancement or transfer". Subdomains inside one domain may share a model, so no cross-domain contract applies.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Capability assessor (`tech:role/capability-assessor`).
- **Contributing:** Mentor (`tech:role/mentor`): "Evidence of the member's growth through mentoring".
- **The member concerned.** No role in the graph stands for a member; what part the member takes in the review is not recorded (Open questions 4).
- Decided 7 December 2026 (Technical steward survey, Talent Development 3): the finding is made here by the Capability assessor role with the Mentor role's input. An advancement is then decided by the Technical Team by consensus (Talent Development 1), not in this capability.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "A judgement about a person's readiness needs accountable people; AI can assemble the evidence against the published criteria." Assembled evidence is not a finding.

## Starts when

- Mentoring evidence suggests a member meets the criteria for the next level (`tech:journey/member-advancement`, trigger and stage 1), or the member has shown the growth set out in the development plan, "with evidence that can feed a readiness review" (`tech:journey/mentoring-and-skill-growth`, outcome).
- The transfer journeys start at the review's finding (Talent Development 3): the review comes before them, not as their stage 1. The graph still shows it as stage 1 of `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`.
- **Who may ask, and when** (fourth open register, tech4-072, 11 December 2026): the member; or the member's Mentor, with the member's agreement; or the Talent pathway steward, to renew a ready finding before it lapses (K-22), with the member's agreement. Nobody outside the Technical Team may ask; a selecting team uses Transfer candidate availability. A review may be asked at any time once the member has a development plan and the Mentor has given evidence of growth. After a finding of not ready, a new ask states what has changed, with no waiting period (as P-73).
- A ready member has stayed unselected for a long time and the member's path is reviewed with the member and the mentor (`tech:journey/unselected-ready-member`, stages 2 and 3).
- An earlier finding has lapsed: a lapsed finding needs a new review (Talent Development 3).

## Ends when

The Capability assessor, with the Mentor's input, has judged the member ready, or not ready, to advance or to transfer against the published criteria. A member found ready to transfer can be made available for selection ([Transfer candidate availability](transfer-candidate-availability.md), precondition 1), and the transfer journeys start at that finding. A finding of ready stands for a set period and then lapses (Talent Development 3); the period is 12 months (P-80, third open register, 10 December 2026, draft).

What follows a finding of not ready is outside this capability; `tech:journey/candidate-request-from-receiving-team`, stage 5, has "Plans for members who were close but not ready".

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Being found ready decides nothing.** "Being ready, and being made available for selection, is not a transfer and does not decide one" ([policy](../policies/transfer-needs-selection-by-the-receiving-team.md), point 2). The member remains a member of the Technical Team.
- **No finding without the Capability assessor's judgement.** Evidence assembled by an AI agent or a member is not a finding (graph mode reason; candidate).
- **Readiness is judged against the published criteria and nothing else** (graph description). Where no criteria are published, no finding is given.
- **A finding lapses.** A finding stands for a set period; once it has lapsed the member is no longer a ready member on it, and a new review is needed (Technical steward survey, Talent Development 3). The period is 12 months; the same period makes a listed ready member "unselected for long" (P-80, third open register, draft).
- **A finding stays in the Technical Team.** It is kept in the Technical Team's own record and is not reported to the Management Team; only an advancement or transfer outcome is reported, by name (Talent Development 5). Its restricted store sits in Advancement & transfer pathways, with a named holder under the retention schedule (bss-061, Option C).

Not settled; each is an open question:

- The member disagrees with the finding (Open questions 5).
- The member's part in the review itself (Open questions 4).
- The member leaves, or is selected, before the review ends.

## Rules it depends on

- [A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft), point 2.
- The published criteria come from Advancement criteria definition (`tech:capability/advancement-criteria-definition`: "Defines and publishes clear criteria and paths by which a member advances"), which has no catalog entry. "Clear criteria and paths to advance" is the subdomain's responsibility in the Technical domain map; the operating model's "clear advancement and transfer criteria" is a *proposed* safeguard (evidence, not policy).
- The criteria are measured against the [Technical skills framework](technical-skills-framework.md) (its graph description names "advancement criteria").

Who makes a finding, that it lapses and that the transfer journeys start at it are recorded decisions (Technical steward survey, Talent Development 3); no policy was written. The period after which a finding lapses is 12 months (P-80, The Board, 10 December 2026, draft policy content); no source sets how often a member is reviewed.

## Used by

- `tech:journey/transfer-to-product-team`, "Transferring a member to a Product Team", stage 1 in the graph, Readiness review for transfer. Decided that the journey starts at the finding (Talent Development 3), so the review comes before the journey; the graph is still to change. The specification and contract are written for this use.
- Also, in the graphs, not taken through phase 5: `tech:journey/transfer-to-business-support` (stage 1 in the graph, the same change), `tech:journey/member-advancement` (stage 1), `tech:journey/unselected-ready-member` (stages 2 and 3) and `mgmt:journey/pay-change-after-advancement` (stage 1).

## Specification

[`../specifications/readiness-review.feature`](../specifications/readiness-review.feature)

## Contract

[`../contracts/readiness-review.md`](../contracts/readiness-review.md) (draft)

## Personal data

The evidence of a member's growth, and the finding that the member is or is not ready, are facts about an identifiable member. They are kept in the Technical Team's own record, where the work sits, in Advancement & transfer pathways (the evidence comes from Mentoring & skill growth), and never in this repository; the Management Team is not sent findings (Talent Development 5). What of the evidence a receiving team is later shown is a question for Transfer candidate availability (its open question 3).

No law is stated here. Which rules bear on how an employer documents a judgement that leads to advancement, and on the employee's access to it (US federal law first, then the states involved, which are not listed; Canada differs federally and by province), has no source in the RAG.

## Open questions

1. **No criteria are published yet.** [Advancement criteria definition](advancement-criteria-definition.md) now has an entry; the criteria are agreed by the Technical Team by consensus without Management Team approval (Talent Development 1), but where they are published is not decided (gap, `tech:journey/advancement-criteria-setting`, stage 5). Until criteria are published, no review can give a finding.
2. **Readiness to advance and readiness to transfer.** The description names both; the criteria capability's description says only "by which a member advances". Whether there are separate transfer criteria, or criteria per receiving team, is not recorded.
3. *Closed (Talent Development 3 and 1):* the Capability assessor makes the finding with the Mentor's input; for an advancement, the Technical Team decides by consensus after the review (`tech:journey/member-advancement`, stage 2). How the finding reaches that consensus has no output here yet (Open questions 5 of the contract).
4. *Partly closed (fourth open register, tech4-072, 11 December 2026):* who may ask for a review and when is settled (Starts when). A request from someone not entitled is declined with `tech.declined.readiness-review-asker-not-entitled`; `tech.undecided.readiness-review-conduct-not-defined` is retired here. The register notes the "who" part may be a role question and the "when" part policy; if The Board answers either, its answer governs. **Still open:** what part the member takes in the review itself.
5. **A disputed finding.** No source says what follows when the member disagrees. The same is open for an assessment (`tech.undecided.assessment-disputed-by-person`).
6. **How long a finding stands.** Decided that it lapses after a set period and then needs a new review (Talent Development 3); the period is 12 months (P-80, third open register, draft). Who reviews the period later is not recorded. Whether the reviews in `tech:journey/unselected-ready-member` (stages 2 and 3) are a new readiness review or a different conversation is still open.
7. **What the Mentor's evidence holds** and how it relates to the check of progress against the development plan (`tech:journey/mentoring-and-skill-growth`, stage 4).
8. **What `mgmt:journey/pay-change-after-advancement`, stage 1, asks of this capability.** Decided that findings stay in the Technical Team's own record and the Management Team receives named outcomes only when employment changes (Talent Development 5), so no finding crosses. *Closed (tech-063, Board choice):* this capability leaves stage 1 of `mgmt:journey/pay-change-after-advancement`; stage 1 keeps `mgmt:capability/advancement-outcome-intake` and Advancement and transfer reporting. The edge removal is for the Management graph.
9. **Role question, parked:** who holds the Capability assessor role, and whether a member's own Mentor may also be the assessor, is a role question for the Management domain map's open questions.
