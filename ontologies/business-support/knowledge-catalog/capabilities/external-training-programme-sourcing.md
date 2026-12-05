---
id: bss:catalog/capability/external-training-programme-sourcing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/external-training-programme-sourcing]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/people-practice-materials-follow-management-frameworks]
---

# External training programme sourcing

Brings in programmes and materials from outside training providers and adapts them to Durion's practices.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Marketing methods & training for "the shared training design approach".

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: none recorded in the graph.
- Named beside it in journey stages, without a graph edge to this capability: `bss:role/service-demand-analyst` (stage 1), `bss:role/sourcing-advisor` (stage 2) and `bss:role/marketing-analytics-trainer` (stage 5) in `bss:journey/external-training-programme-adoption`; `bss:role/marketing-analytics-trainer` and `bss:role/sourcing-advisor` in `bss:journey/external-programme-adoption`, stage 1.

## How it is done

Candidate, from the graph: **AI-assisted**; **in-house**. "A person judges provider quality and fit and deals with providers; AI helps with search, comparison and adapting the material."

## Starts when

One of these, each from a journey map (all candidates):

- "Demand for people-practice training exceeds what in-house material covers, or a gap is found" (`bss:journey/external-training-programme-adoption`, trigger).
- "A training need is better met by an outside provider's programme than by in-house training" (`bss:journey/external-programme-adoption`, trigger; marketing and analytics training).
- The Technical Team checks which programmes Business Support already offers before it chooses a training provider of its own (`tech:journey/external-training-and-certification`, stage 2).

## Ends when

"An outside programme is in use, adapted to Durion's practices, or a decision not to adopt it is recorded" (`bss:journey/external-training-programme-adoption`, outcome). Within that journey this capability's own part ends when the adapted programme and materials are with the people-practice training that teams receive (stage 5). The review of the provider's results and renewal or exit (stage 6) is handled in Vendor management advice.

## What it covers, by stage

*Proposed:* three parts, named after the journey's stages. The grouping is shape only; whether they are one capability or three is an open question.

1. **The training gap is stated** (stage 1): what people-practice training is asked for and in-house material does not cover.
2. **Providers are searched and compared, and fit is judged** (stage 2): the people-practice trainer judges provider quality and fit; AI helps with search and comparison (graph, reason for the mode).
3. **The programme is adapted** (stage 5): the provider's programme and materials are put into Durion's practices and frameworks.

## Exceptions

- The capability does not check the provider's security and privacy (stage 3), draft or sign the contract, or set the cost against a budget (stage 4): those stages use other capabilities (`bss:capability/vendor-security-requirements-guidance`, `bss:capability/vendor-security-requirements`, `bss:capability/contract-drafting`, `bss:capability/signature-routing`, `bss:capability/operating-budget-management`). Payment of the provider is the Management Team's Payables (journey, "Leads to").
- The provider's terms never become Business Support's model: "Every external interface goes through an anti-corruption layer: an outside party's terms ... are translated at the edge and never become Business Support's model" (context map, section 3). Adaptation is that translation for a training programme.
- What an adapted programme says about roles and pay follows the Management Team's frameworks; where it differs, `bss:capability/role-and-pay-framework-alignment` corrects it (same stage).
- People enablement is "limited to training, materials, preliminary screening and finding recruiting partners" (domain map, Scope decisions). An outside programme changes none of that: hiring, onboarding and feedback stay with the teams.
- The capability holds nothing about an individual. Whether a provider's programme needs facts about the people who take part is not recorded; see Open questions.
- A decision not to adopt is an ordinary ending, not a failure (journey outcome).

## Rules it depends on

- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft)
- [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (mgmt)
- The anti-corruption layer for external parties is a context-map design rule (context map, section 3; `CLAUDE.md`, context-map design rules). No catalog entry states it; none was written here.

No rule is recorded for what counts as a training gap, how providers are compared, who decides to adopt, who buys, or what may be changed in a provider's materials. Each is an open question below, not an entry.

## Used by

- `bss:journey/external-training-programme-adoption`, stages 1, 2 and 5
- `bss:journey/external-programme-adoption`, stage 1, "Search for a provider and programme"
- `tech:journey/external-training-and-certification`, stage 2, "Check of programmes Business Support already offers"

## Specification

[`../specifications/external-training-programme-sourcing.feature`](../specifications/external-training-programme-sourcing.feature)

## Contract

[`../contracts/external-training-programme-sourcing.md`](../contracts/external-training-programme-sourcing.md) (draft)

## Open questions

1. Is this one capability or three? It is used at stages 1, 2 and 5 of its own journey, with other teams' and domains' capabilities in between (security check, contracting). Gap identification, provider search and adaptation start and end at different moments.
2. Who decides that an outside programme is adopted, or not adopted? The graph says a person "judges provider quality and fit"; the journey's outcome names "a decision not to adopt". No source says whether the decision is the people-practice trainer's, or the Business Support Team's by consensus because its budget is spent. This entry records the trainer's judgment of fit only.
3. Who buys: "Whether Business Support buys for its own service through its Team budget or through the Management Team's corporate purchasing is not decided" (gap, `bss:journey/external-training-programme-adoption`, stage 4; the same gap in `bss:journey/external-programme-adoption`, stage 1). The outside-buying limits are not defined either.
4. What counts as a training gap, and how the demand view reaches this subdomain. Stage 1 uses `bss:capability/demand-and-capacity-planning`; no context-map row carries anything from Service usage & demand reporting to People-practice training & materials.
5. Sourcing options and the quote comparison (stage 2) come from Sourcing & purchasing advice. The context map has a row from Recruiting partner sourcing to Sourcing & purchasing advice ("partner requirements") and none from this subdomain.
6. Whether adaptation may start before the provider's security and privacy check and the contract. The journey orders the stages (3 and 4 before 5); no rule makes either a condition, and whether a vendor check is required at all is open (`bss.undecided.vendor-check-required`).
7. What a provider permits Durion to change in its programme and materials. Adaptation rewrites another party's material; the terms that allow it would sit in the contract (Contract support, Intellectual property support). No source in the RAG covers the law on adapting another party's material (United States federal first, then Canada).
8. How an adapted programme reaches teams. The people-practice training capabilities take "outside programmes and materials" as an input and release materials on the people-practice trainer's approval; this entry hands the adapted programme to them and releases nothing itself. Whether an adapted outside programme is released as its own thing is not recorded, and publishing and versioning of materials has no capability (gap, `bss:journey/people-practice-materials-upkeep`, stage 5).
9. Does the capability cover marketing and analytics programmes? `bss:journey/external-programme-adoption` uses it at stage 1 for the search, and adapts with the marketing and analytics training capabilities. The context-map row with Marketing methods & training carries "training approach", not a provider search.
10. The Technical Team's check of "programmes Business Support already offers" (`tech:journey/external-training-and-certification`, stage 2): no context-map row links this subdomain to the Technical Team, and no source says the people-practice programmes are offered to it for technical skills.
11. What happens when an outside training provider cannot deliver (the same open point as `bss:catalog/capability/onboarding-and-feedback-materials`, open question 10).
12. Whether a provider's programme needs personal data about the people who take part, and if so which subdomain holds it and what passes to the provider. No source; it would bring Privacy & data protection into stage 3.
13. The context map names the external party "Training & coaching providers", with "programmes, materials" flowing two ways. What flows out to a provider (the stated gap, Durion's practices) is not listed.
