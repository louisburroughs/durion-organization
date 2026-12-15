---
id: bss:catalog/capability/external-training-programme-sourcing
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/external-training-programme-sourcing]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 5; 7; 8; 9), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-031), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040)]
---

# External training programme sourcing

Brings in programmes and materials from outside training providers and adapts them to Durion's practices.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Marketing methods & training for "the shared training design approach".

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: none recorded in the graph.
- The people-practice trainer role decides on fit and buys an adopted programme (decided 7 December 2026, steward survey People Enablement 9).
- Named beside it in journey stages, without a graph edge to this capability: `bss:role/sourcing-advisor` (stage 2) and `bss:role/marketing-analytics-trainer` (stage 5) in `bss:journey/external-training-programme-adoption`; `bss:role/marketing-analytics-trainer` and `bss:role/sourcing-advisor` in `bss:journey/external-programme-adoption`, stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**; **in-house**. "A person judges provider quality and fit and deals with providers; AI helps with search, comparison and adapting the material."

## Starts when

One of these, each from a journey map (all candidates):

- "Demand for people-practice training exceeds what in-house material covers, or a gap is found" (`bss:journey/external-training-programme-adoption`, trigger). The gap is stated by the materials feedback and upkeep work and handed to this capability (People Enablement 7).
- "A training need is better met by an outside provider's programme than by in-house training" (`bss:journey/external-programme-adoption`, trigger; marketing and analytics training).
- The Technical Team checks which programmes Business Support already offers before it chooses a training provider of its own (`tech:journey/external-training-and-certification`, stage 2).

## Ends when

"An outside programme is in use, adapted to Durion's practices, or a decision not to adopt it is recorded" (`bss:journey/external-training-programme-adoption`, outcome). Within that journey this capability's own part ends when the adapted programme and materials are with the people-practice training that teams receive (stage 5). The review of the provider's results and renewal or exit (stage 6) sits in a training provider review capability in People-practice training & materials, which mirrors recruiting partner performance review and is held by the people-practice trainer role; Vendor management advice helps on request (decided 7 December 2026, steward survey People Enablement 8 and 9).

## What it covers, by stage

*Decided 7 December 2026 (steward survey People Enablement 7):* External training programme sourcing is two capabilities. Identifying the training gap (stage 1) moves to the work of collecting feedback on the materials and keeping them current (People Enablement 6). This capability keeps:

1. **Providers are searched and compared, and fit is judged** (stage 2): the people-practice trainer judges provider quality and fit (People Enablement 9). The judgment names the provider whose programme fits, or records that none does. It becomes adoption only when the provider's security and privacy checks have passed and the trainer buys at stage 4 (Data Management & Security 12; People Enablement 9); a judgment that none fits is the decision not to adopt (second confirmation cycle, Q-101, 10 December 2026). AI helps with search and comparison (graph, reason for the mode).
2. **The programme is adapted** (stage 5): the provider's programme and materials are put into Durion's practices and frameworks.

## Exceptions

- The capability does not check the provider's security and privacy (stage 3), draft or sign the contract, or set the cost against a budget (stage 4): those stages use other capabilities (`bss:capability/vendor-security-requirements`, which holds the check, and `bss:capability/vendor-security-requirements-guidance`, which explains it (C-27, 10 December 2026); `bss:capability/contract-drafting`, `bss:capability/signature-routing`, `bss:capability/operating-budget-management`). The people-practice trainer role buys an adopted programme from the Business Support Team's agreed budget, within the Management Team's limits; no consensus per programme is needed. The Management Team's Payables pays, and Vendor management advice helps on request (People Enablement 9).
- The provider's terms never become Business Support's model: "Every external interface goes through an anti-corruption layer: an outside party's terms ... are translated at the edge and never become Business Support's model" (context map, section 3). Adaptation is that translation for a training programme.
- What an adapted programme says about roles and pay follows the Management Team's frameworks; where it differs, `bss:capability/role-and-pay-framework-alignment` corrects it (same stage).
- People enablement is "limited to training, materials, preliminary screening and finding recruiting partners" (domain map, Scope decisions). An outside programme changes none of that: hiring, onboarding and feedback stay with the teams.
- The capability holds nothing about an individual. Whether a provider's programme needs facts about the people who take part is not recorded; see Open questions.
- A decision not to adopt is an ordinary ending, not a failure (journey outcome).

## Rules it depends on

- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft)
- [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (mgmt)
- The anti-corruption layer for external parties is a context-map design rule (context map, section 3; `CLAUDE.md`, context-map design rules). No catalog entry states it; none was written here.

No rule is recorded for how providers are compared or what may be changed in a provider's materials. Each is an open question below, not an entry. Who decides to adopt and who buys are decided (People Enablement 9); what counts as a training gap now belongs to the materials feedback capability (People Enablement 7).

## Used by

- `bss:journey/external-training-programme-adoption`, stages 2 and 5 (it left stage 1: People Enablement 7)
- `bss:journey/external-programme-adoption`, stage 1, "Search for a provider and programme"
- `tech:journey/external-training-and-certification`, stage 2, "Check of programmes Business Support already offers"

## Specification

[`../specifications/external-training-programme-sourcing.feature`](../specifications/external-training-programme-sourcing.feature)

## Contract

[`../contracts/external-training-programme-sourcing.md`](../contracts/external-training-programme-sourcing.md) (draft)

## Open questions

1. *Decided 7 December 2026 (People Enablement 7):* two capabilities; gap identification moves to the materials feedback and upkeep work, and this capability keeps search, fit and adaptation.
2. *Decided 7 December 2026 (People Enablement 9):* the people-practice trainer role decides fit, and so adoption or not. *Settled 10 December 2026 (second confirmation cycle, Q-101):* the judgment of fit names the provider to check; adoption is made only once the checks at stage 3 have passed and the trainer buys at stage 4. A judgment that none fits needs no check. The journey's stage order is unchanged.
3. *Decided 7 December 2026 (People Enablement 9):* the people-practice trainer role buys from the Business Support Team's agreed budget within the Management Team's limits; Payables pays. *Decided 10 December 2026 (third open register, P-05):* there is no separate Business Support limit for an outside training programme; the Management Team's outside-buying limit applies, and above it the above-limit route. P-31 sets that limit relative to the team's approved yearly budget (one purchase up to 10%), with an upper dollar cap The Board sets at the first operating budget, not yet set. The same gap in `bss:journey/external-programme-adoption` (marketing and analytics) is not settled here.
4. What counts as a training gap, and how the demand view reaches People-practice training & materials, now belong to [People-practice materials feedback](people-practice-materials-feedback.md) (People Enablement 6 and 7; open register bss-031). *Decided 10 December 2026 (open register bss2-040):* a training gap is defined in the Business Support glossary and is never measured against a member's assessed need.
5. Sourcing options and the quote comparison (stage 2) come from Sourcing & purchasing advice. The context map has a row from Recruiting partner sourcing to Sourcing & purchasing advice ("partner requirements") and none from this subdomain.
6. *Settled in part (Q-101):* the provider's checks come before adoption and before the contract, and so before adaptation (stages 3 and 4 before 5). *Settled (third open register, P-13; carried in the fourth, bss4-022):* a provider that receives no personal or restricted data is checked by a self-declaration only, recorded with the purchase; a renewal is re-checked only on a change in what it receives or reaches, after 24 months or after an incident (held in Security policy & risk, guarantee 13 of `vendor-security-requirements`). The former vendor-check error code is no longer cited here (bss5-014).
7. What a provider permits Durion to change in its programme and materials. Adaptation rewrites another party's material; the terms that allow it would sit in the contract (Contract support, Intellectual property support). No source in the RAG covers the law on adapting another party's material (United States federal first, then Canada).
8. How an adapted programme reaches teams. The people-practice training capabilities take "outside programmes and materials" as an input and release materials on the people-practice trainer's approval; this entry hands the adapted programme to them and releases nothing itself. Whether an adapted outside programme is released as its own thing is not recorded. Publishing and versioning sit in People-practice training & materials (People Enablement 5).
9. Does the capability cover marketing and analytics programmes? `bss:journey/external-programme-adoption` uses it at stage 1 for the search, and adapts with the marketing and analytics training capabilities. The context-map row with Marketing methods & training carries "training approach", not a provider search.
10. The Technical Team's check of "programmes Business Support already offers" (`tech:journey/external-training-and-certification`, stage 2): no context-map row links this subdomain to the Technical Team, and no source says the people-practice programmes are offered to it for technical skills.
11. What happens when an outside training provider cannot deliver (the same open point as `bss:catalog/capability/onboarding-and-feedback-materials`, open question 10).
12. Whether a provider's programme needs personal data about the people who take part, and if so which subdomain holds it and what passes to the provider. No source; it would bring Privacy & data protection into stage 3.
13. The context map names the external party "Training & coaching providers", with "programmes, materials" flowing two ways. What flows out to a provider (the stated gap, Durion's practices) is not listed.
