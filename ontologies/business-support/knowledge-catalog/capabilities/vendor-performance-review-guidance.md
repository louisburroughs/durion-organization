---
id: bss:catalog/capability/vendor-performance-review-guidance
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/vendor-performance-review-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/contract-obligation-advice
  - pt:catalog/contract/team-vendor-management
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor performance review guidance

Guidance on how a team tracks and reviews how well its vendors are performing. The guidance is handed to the team; the team applies it, or not, and tracks and reviews its vendors itself.

It is written for the journey *Bringing in an outside people-practice training programme* (`bss:journey/external-training-programme-adoption`, stage 6). `bss:journey/vendor-performance-review` was read for where the capability starts and what it hands over. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Subdomain **Vendor management advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/vendor-management`). The domain map gives the subdomain "Guidance on choosing vendors, on their performance, renewals and exit (including exit and data-return terms), and on the security requirements vendors must meet. On request, supplier-risk guidance and a checklist for a team's own vendor contract; the team makes and keeps its own result". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to one other place:

- **Purchasing & outside services** (Product Team, Finance), "management of its own vendors using the guidance". Both teams' context maps carry one row, "sourcing and vendor advice", out to the team, and it names Sourcing & purchasing advice on the Business Support side. Vendor management advice has one row of its own to a Product Team, "Vendor management advice", but it carries supplier-risk guidance and the checklist only (open register bss-022; cross-domain contract `vendor-management-to-purchasing-outside-services-vendor-management-advice`, second open register bss2-051), not this guidance (Open questions, 3).

In the journey this entry is written for, the vendor is an outside training provider engaged for Business Support's own service, and the role named at stage 6 beside the Vendor relationship advisor is the People-practice trainer (People-practice training & materials, People Enablement). Training providers are reviewed in People Enablement's own training provider review (`bss:capability/training-provider-review`, added in pass 2 of the survey knock-on), held by the People-practice trainer; Vendor management advice helps on request (decisions-steward-survey.md, People Enablement 8 and 9). The graph does not yet relate this capability to that subdomain and no context-map row joins the two yet (Open questions, 4).

## Roles

- **Accountable:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`).
- **Contributing:** Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Vendor review template for the team's own use".
- **On the asking side, at stage 6 of the journey:** the People-practice trainer (`bss:role/people-practice-trainer`). In `bss:journey/vendor-performance-review` the asking side is the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), with Team vendor management.
- **Beside it at stage 6:** Renewal and exit advice, also owned by the Vendor relationship advisor.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Guidance on measures and review cadence is repeatable; AI tailors it and tracking against agreed measures can be programmed." Under this mode the guidance reaches the team without a prior review by a Business Support role, and the accountable role reviews it afterwards. That is a proposal in the graph, not a decision (Open questions, 6). The graph's description is of guidance on how a *team* tracks; whether any tracking is done in Business Support is not recorded (Open questions, 5).

## Starts when

A team that reviews its vendors asks for guidance on how to track and review a vendor's performance. `bss:journey/vendor-performance-review` gives the trigger: "A team reviews its vendors, or a team member raises a concern about one", and its stage 1 is "Provision of the review method and checklist".

In `bss:journey/external-training-programme-adoption` that is stage 6, "Review of the provider's results and renewal or exit", after the programme has been adapted to Durion's practices and frameworks (stage 5).

## Ends when

The team holds guidance on how to track and review the vendor's performance, tailored to its case, and carries out its own review with it. The capability ends with guidance handed to the team: never with a vendor reviewed, rated or judged, an action agreed with the vendor, or a relationship renewed or ended.

## Exceptions

Settled by a recorded source:

- **The team has not said which vendor it is reviewing.** Nothing is tailored; the team states it and asks again. (The team may still read the standing review method and checklist; where they are published is Open questions, 9.)
- **The team sets the guidance aside or reviews its vendor its own way.** The review and what follows from it are the team's and stand as the team decides: a team "manages its own vendors within its limits" (domain map, Procurement Advisory; rule below). The Product Team's contract for Team vendor management says the same from the other side: "Advice about a vendor never approves or refuses anything" (guarantee 4).
- **The capability is asked to review, rate or judge the vendor, or to agree actions with it.** It does not. The review against what was agreed and the agreement of actions with the vendor are the team's own (`bss:journey/vendor-performance-review`, stages 2 and 4, Team vendor management).
- **The vendor is Business Support's own outside training provider.** The People-practice trainer reviews it in Training provider review (People-practice training & materials), and decides fit and buys the programme from the Business Support Team's agreed budget within the Management Team's limits. This capability gives guidance only when the trainer asks; the review is never held here and never waits on it (People Enablement 8 and 9).
- **The review turns on what the signed contract obliges the vendor to do.** A reading of the contract is Contract obligation advice, in Contract support, given by the third-party expert service and approved by the Contract counsel (policy `legal-advice-from-third-party-expert-service`; `bss:journey/vendor-performance-review`, stage 2). This capability gives no reading of its own.

- **The review touches the supplier risk of a team's own vendor.** On request the guidance includes supplier-risk guidance and a checklist for the team's own vendor, as optional advice. The team makes and keeps its own result; no Procurement result is required for the team's own vendor contract and nobody outside the team approves it (open-point decision 2, 9 December 2026, `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`). Procurement (Management Team) produces the result only for the corporation's own purchases and the vendors every product depends on.

Not settled; each is an open question:

- A request that comes neither from a Product Team nor from the People-practice trainer for a training provider (Open questions, 1).
- The content of the standing guidance: no review method, checklist, measure or review cadence is in the repository (Open questions, 2).
- Whether tracking against agreed measures is done anywhere but in the team (Open questions, 5).
- What follows when the review afterwards finds guidance wrong (Open questions, 6).
- How the result of the team's review reaches Renewal and exit advice (Open questions, 7).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; a team "manages its own vendors within its limits".
- [Legal advice from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (`bss:catalog/policy/legal-advice-from-third-party-expert-service`, draft): why this capability gives no reading of the contract.

Not a rule entry, but recorded: teams are not charged for the guidance (domain map, Scope decisions, "Funding").

No new rule is written with this entry. No recorded source states how often, or against what, a team must review a vendor.

## Used by

- `bss:journey/external-training-programme-adoption`, stage 6, "Review of the provider's results and renewal or exit"
- `bss:journey/vendor-performance-review`, stage 1, "Provision of the review method and checklist"
- `bss:journey/vendor-renewal-or-exit-advice`, stage 1
- `bss:journey/external-programme-adoption`, stage 4
- `bss:journey/recruiting-partner-performance-cycle`, stage 2
- `pt:journey/team-vendor-review-and-renewal`, stage 1

The first was examined for this draft; the second and third were read for where the capability starts and what follows it.

## Specification

[`../specifications/vendor-performance-review-guidance.feature`](../specifications/vendor-performance-review-guidance.feature)

## Contract

[`../contracts/vendor-performance-review-guidance.md`](../contracts/vendor-performance-review-guidance.md) (draft). For a Product Team the guidance crosses under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Vendor advice" line is marked Open). No cross-domain contract carries it to People-practice training & materials: no context-map row exists.

## Evidence

Nothing in the Business Support or Management RAG covers how a vendor's performance is measured or reviewed, in any jurisdiction, and this entry states no law and no outside standard. The points are listed as evidence needed in the run's notes.

## Open questions

1. **Which teams may ask.** The domain map scopes the advice to Product Teams. Settled for this journey: the training provider is bought by the People-practice trainer from the Business Support Team's agreed budget, reviewed in People Enablement's Training provider review, and this capability helps on request (People Enablement 8 and 9). `bss:journey/external-programme-adoption` (marketing and analytics) and `bss:journey/recruiting-partner-performance-cycle` use the capability the same way with no decision of their own; for them the question stays (raised as `bss.undecided.advice-for-other-teams`).
2. **The content of the standing guidance.** The graph has "measures and review cadence" as repeatable guidance and a "vendor review template" kept by the Procurement guidance curator; `bss:journey/vendor-performance-review` has a "review method and checklist". None is written, so no measure or cadence can be stated or applied today.
3. **No context-map row carries this guidance from Vendor management advice to a Product Team.** The subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The row "sourcing and vendor advice" names Sourcing & purchasing advice only. Needs agreement from `pt-finance`.
4. **No context-map row joins Vendor management advice and People-practice training & materials.** The Business Support context map has a row from Recruiting partner sourcing to Sourcing & purchasing advice ("partner requirements") and none for training providers. Needs agreement from `bss-people-enablement`.
5. **Tracking.** The graph's mode reason says "tracking against agreed measures can be programmed". Whether that tracking is the team's own, done with a tool the team uses, or something Vendor management advice does for the team, is not recorded. No inventory of each team's vendors is held outside the team (`bss:journey/buying-rule-change-propagation`, stage 4, gap).
6. **The review afterwards.** What the Vendor relationship advisor reviews after the guidance is handed over, how often, and what follows when guidance already given is found wrong, is not recorded.
7. **What passes to Renewal and exit advice.** Stage 6 holds both capabilities, and `bss:journey/vendor-renewal-or-exit-advice` gathers "performance, spend and security standing" (stage 1) before the advice (stage 3). The result of a review is the team's; whether and how it reaches Renewal and exit advice other than by the team stating it is not recorded (the same question is open as `bss.undecided.renewal-advice-facts-handover`).
8. **What "the provider's results" are at stage 6.** For a training programme the results may include how participants fared. Whether any of that is used in the review, and whether it would be personal data, is not recorded; this capability gives guidance only and takes in no results.
9. **Whether the guidance is recorded, where and for how long** (Records management & retention); the service level (service catalog); where the standing method and checklist are published; and the candidate role names.
10. **Partly settled: whether a vendor can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes inputs and outputs here personal data.
