---
id: bss:catalog/contract/external-training-programme-sourcing
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/external-training-programme-sourcing
graph_nodes: [bss:capability/external-training-programme-sourcing]
sources: [bss:catalog/capability/external-training-programme-sourcing, bss:catalog/specification/external-training-programme-sourcing, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 7; 8; 9), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-031), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-101)]
---

# External training programme sourcing: capability contract

Promises the people-practice training that teams receive an outside training provider's programme and materials, adapted to Durion's practices, or a recorded decision not to adopt one. It sits in People-practice training & materials. It covers the search for providers, the judgment of fit and the adaptation; identifying the training gap is no longer part of it (steward survey People Enablement 7). It checks no provider's security and signs no contract. The purchase of an adopted programme is made by the people-practice trainer role at stage 4, from the Business Support Team's agreed budget, in the budget, contract and signature capabilities (People Enablement 9).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training gap | What people-practice training is asked for and in-house material does not cover | People-practice training & materials: the new capability for feedback on the materials and their upkeep, which identifies gaps (`bss:capability/people-practice-materials-feedback`; People Enablement 6 and 7) | no | always |
| *Proposed.* Sourcing options and comparison of quotes | The sourcing routes open for the need, and the providers' quotes on a like-for-like basis | Open: Sourcing & purchasing advice holds both; no context-map row carries them to this subdomain (entry, open question 5) | no | when providers are compared; nothing requires the advice to be asked for |
| Provider's programmes and materials | What training providers offer, and the programme and materials obtained | Training & coaching providers (external party, through an anti-corruption layer; context map, section 3, "programmes, materials") | no | when providers are compared, and always for adaptation |
| That the programme has been obtained | That the provider's programme and materials are available to Durion to adapt | The people-practice trainer's purchase at stage 4, from the Business Support Team's agreed budget within the Management Team's limits (People Enablement 9) | no | always for adaptation |
| Published role and pay frameworks | The published roles and base pay rates an adapted programme must match | Talent acquisition (Management Team; context map, section 4, "role & pay frameworks") | no | always for adaptation |
| Shared training approach | How training is designed across people and marketing practice | Marketing methods & training (context map, section 1, "training approach", both ways) | no | for adaptation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Comparison of providers and programmes | The providers and programmes compared against the gap | People-practice training & materials (`bss:role/people-practice-trainer`) | no |
| Judgment of fit | The provider whose programme fits the gap, as the people-practice trainer judged it, or that none does. It becomes adoption only when the provider's security and privacy checks have passed and the trainer buys at stage 4; a judgment that none fits is the decision not to adopt (People Enablement 9; Data Management & Security 12; second confirmation cycle, Q-101) | People-practice training & materials. *Proposed:* To the capabilities that check, contract and buy: Open, no context-map row | no |
| Adapted programme and materials | The provider's programme stated in Durion's practices and frameworks | People-practice training & materials (the people-practice training capabilities, same subdomain, which release materials) | no |
| *Proposed.* Programmes brought in | Which outside programmes have been brought in | People-practice training & materials. To Marketing methods & training and to the Technical Team: Open (entry, open questions 9 and 10) | no |

## Preconditions

1. A training gap that in-house material does not cover has been stated by the materials feedback and upkeep work (scenario "An outside programme is adapted to Durion's practices before teams use it"; journey stage 1; People Enablement 7). What counts as a gap belongs to that work (entry, open question 4).
2. For a judgment of fit: training providers and their programmes have been searched and compared (scenarios "The fit of a provider's programme is judged by a person" and "A decision not to adopt is recorded"; journey stage 2).
3. For adaptation: the people-practice trainer has judged that the provider's programme fits the gap (scenario "An outside programme is adapted to Durion's practices before teams use it"; graph, reason for the mode).
4. For adaptation: the programme and materials have been obtained from the training provider (same scenario; journey stage 4 before stage 5), bought by the people-practice trainer role from the Business Support Team's agreed budget (People Enablement 9), after the provider's security and privacy checks at stage 3 have passed (Data Management & Security 12; Q-101).
5. For adaptation: the Management Team has published its role and pay frameworks (scenario "What an adapted programme says about roles and pay matches the frameworks"; `mgmt:capability/role-and-pay-frameworks`).

## Guarantees

1. The adapted programme is stated in Durion's practices and is with the people-practice training that teams receive (scenario "An outside programme is adapted to Durion's practices before teams use it").
2. The training provider's terms never become Business Support's own model (same scenario; context map, section 3).
3. What the adapted programme says about roles and pay matches the published frameworks (scenario "What an adapted programme says about roles and pay matches the frameworks").
4. No programme is brought in on a comparison alone: the people-practice trainer has judged the provider's quality and fit (scenario "The fit of a provider's programme is judged by a person").
5. Where no programme fits the gap, a decision not to adopt is recorded and no outside programme is brought into use (scenario "A decision not to adopt is recorded").
6. The capability signs no contract, places no order and checks no provider's security or privacy; a judgment of fit commits Durion to nothing until the check, the contract and the purchase at stages 3 and 4 (scenario "Searching and comparing commits Durion to nothing").
7. It holds nothing about an individual (entry, Exceptions; no scenario).
8. The people-practice trainer's judgment of fit names the provider whose programme fits, or records that none does; no consensus of the Business Support Team is needed per programme. It becomes adoption only when the provider's security and privacy checks have passed and the trainer buys at stage 4; a judgment that none fits is the decision not to adopt and needs no check. An adopted programme is bought from the Business Support Team's agreed budget, within the Management Team's limits; the Management Team's Payables pays, and Vendor management advice helps on request, never as a gate (scenarios "The people-practice trainer decides adoption and buys within the agreed budget" and "A judgment of fit names the provider to check, not yet an adoption"; People Enablement 9; Data Management & Security 12, which covers the Business Support Team's own purchases, a training provider being a vendor (Legal 2); second confirmation cycle, Q-101).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Providers are to be compared, or fit judged, and no training gap has been stated | `bss.not-ready.training-gap-not-stated` | Nothing is compared or judged | States the gap first |
| A programme is to be adapted, or relied on as brought in, and the people-practice trainer has not judged its fit | `bss.not-ready.training-provider-fit-not-judged` | No programme is adapted | Takes the comparison to the people-practice trainer |
| A programme is to be adapted and it has not been obtained from the provider | `bss.not-ready.outside-training-programme-not-obtained` | Nothing is adapted | The check, the contract and the purchase come first (other capabilities) |
| A programme is to be adapted and no framework is published for a role it would describe | `bss.not-ready.frameworks-not-published` | The adapted programme states no role or pay rate the framework does not state | Takes it to Talent acquisition (Management Team) |
| The capability is asked to sign with a provider, to buy the programme or to pay for it | `bss.declined.training-programme-purchase-not-made-here` | The judgment of fit stands; nothing is signed or bought here | The people-practice trainer buys through the contract, signature and budget capabilities of stage 4; Payables pays |
| *Proposed.* A programme brought in is asked for and none is recorded | `bss.not-found.no-outside-training-programme-recorded` | Nothing is returned | Uses in-house material, or states a gap |
| *Proposed.* It must be known what the provider permits Durion to change in its programme and materials | `bss.undecided.adaptation-rights-in-provider-materials` | The provider's material is not changed on a guess | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A marketing or analytics programme is to be searched for or adapted here | `bss.undecided.outside-programme-beyond-people-practice` | Nothing changes in Marketing methods & training | Stops and raises the open question (entry, open question 9) |
| *Proposed.* The Technical Team asks which programmes Business Support already offers | `bss.undecided.programmes-offered-to-technical-team` | Open: no context-map row carries the answer | Raises the open question (entry, open question 10) |
| *Proposed.* A provider's programme needs facts about the people who take part | `bss.undecided.participant-data-for-outside-programme` | Nothing about an individual is held here or passed to a provider | Stops and raises the open question (entry, open question 12) |
| *Proposed.* The training provider cannot deliver the programme | `bss.undecided.outside-training-programme-not-delivered` | Open: no source covers it | Raises the open question (entry, open question 11) |

## Rules enforced

- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: precondition 5, guarantee 3.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 5 (the Management Team's rule, cited, not restated).
- Guarantee 2 rests on the context-map design rule that external parties connect through an anti-corruption layer (context map, section 3); no policy entry states it.
- Guarantee 6 rests on the journey's stages 3 and 4, which use other capabilities; no policy entry states it.

## Related capabilities

Edges within `bss:journey/external-training-programme-adoption`. This capability is used at stages 2 and 5 (People Enablement 7).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/quote-comparison` | Both at stage 2; no source orders them |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/sourcing-options-advice` | Both at stage 2 once gap identification leaves this capability (People Enablement 7, decided 7 December 2026) |
| `bss:capability/external-training-programme-sourcing` | requires | `mgmt:capability/role-and-pay-frameworks` | Outside this journey: an adapted programme can match the frameworks only once they are published (precondition 5) |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-security-requirements-guidance` | Search and comparison at stage 2 before the explanation of the check at stage 3 |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-security-requirements` | Stage 2 before stage 3 (`external-training-programme-adoption`; stage 1 before stage 2 of `external-programme-adoption`). A judgment that no provider fits needs no check (Q-101), so this is not `requires`. *Confirmed 10 December 2026 (C-27 A, C-31 B); for the graph* |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/role-and-pay-framework-alignment` | Both at stage 5; no source orders them |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-performance-review-guidance` | Adaptation at stage 5 before the review of the provider's results at stage 6 |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/training-provider-review` | Adaptation at stage 5 before the review at stage 6 (People Enablement 8) |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/external-training-programme-sourcing` | The training gap the feedback shows comes before the search for an outside programme (People Enablement 7) |
| *Proposed.* `bss:capability/external-training-programme-sourcing` | precedes | `tech:capability/external-training-and-certification` | Stage 2 (check of programmes Business Support already offers) before stage 3 (choice of provider and course) of the Technical Team's journey; open whether it serves the Technical Team (entry, open question 10) |

Outside this journey: the capability requires `mgmt:capability/role-and-pay-frameworks` (precondition 5).

## Links

- Capability entry: [`../capabilities/external-training-programme-sourcing.md`](../capabilities/external-training-programme-sourcing.md)
- Specification: [`../specifications/external-training-programme-sourcing.feature`](../specifications/external-training-programme-sourcing.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement" and "Procurement".
- Cross-domain contracts it relies on: none. The row "training approach" (People-practice training & materials and Marketing methods & training, both ways) has no cross-domain contract and names no owner of what is exposed; none was written. The row "role & pay frameworks", Into Business Support, is the Management Team's to write. The row with Training & coaching providers is an external-party link, not a link between subdomains.

## Open questions

1. *Decided 7 December 2026 (People Enablement 7):* two capabilities; gap identification moves to the materials feedback and upkeep work. The new capability now has its node, entry, specification, contract and tool design (open register bss-031).
2. *Decided (People Enablement 9):* the people-practice trainer decides adoption (guarantee 8). *Settled 10 December 2026 (second confirmation cycle, Q-101):* the judgment of fit at stage 2 names the provider to check; adoption is made only after the checks at stage 3 have passed, when the trainer buys at stage 4. The stage order of `bss:journey/external-training-programme-adoption` is unchanged.
3. *Decided (People Enablement 9):* the people-practice trainer buys from the Business Support Team's agreed budget. *Decided 10 December 2026 (third open register, P-05):* no separate Business Support limit; the Management Team's outside-buying limit applies (P-31: one purchase up to 10% of the team's approved yearly budget; the upper dollar cap is not yet set), and above it the above-limit route.
4. What a training gap is belongs to the materials feedback capability (entry, open question 4). *Decided 10 December 2026 (open register bss2-040):* it is defined in the Business Support glossary, and `bss.undecided.training-gap-not-defined` is retired; no contract raises it.
5. Sourcing advice and the quote comparison reach this subdomain on no context-map row (entry, open question 5).
6. *Settled in part (Q-101):* the provider's checks come before adoption and before the contract, so before adaptation (precondition 4). *Settled 10 December 2026 (third open register, P-13), carried 11 December 2026 (fourth open register, bss4-022):* a provider that receives no personal or restricted data is checked by a self-declaration only, recorded with the purchase; a renewal is re-checked only if what the provider receives or reaches has changed, 24 months have passed, or an incident has occurred (guarantee 13 of `bss:catalog/contract/vendor-security-requirements`, held in Security policy & risk). The former vendor-check error code is no longer cited here (bss5-014).
7. What the provider permits Durion to change (entry, open question 7). United States federal law first, then Canada; no source in the RAG.
8. How an adapted programme is released to teams (entry, open question 8). Guarantee 1 ends at the hand-over inside the subdomain.
9. Marketing and analytics programmes, and the Technical Team's check (entry, open questions 9 and 10).
10. A provider that cannot deliver; personal data about the people who take part (entry, open questions 11 and 12).
11. *Settled:* guarantee 7 rests on the accepted entry, Exceptions ("The capability holds nothing about an individual"; round 5b).
