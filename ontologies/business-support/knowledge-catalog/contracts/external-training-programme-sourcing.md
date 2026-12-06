---
id: bss:catalog/contract/external-training-programme-sourcing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/external-training-programme-sourcing
graph_nodes: [bss:capability/external-training-programme-sourcing]
sources: [bss:catalog/capability/external-training-programme-sourcing, bss:catalog/specification/external-training-programme-sourcing, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md]
---

# External training programme sourcing: capability contract

Promises the people-practice training that teams receive an outside training provider's programme and materials, adapted to Durion's practices, or a recorded decision not to adopt one. It sits in People-practice training & materials. It checks no provider's security, signs no contract and buys nothing.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training gap | What people-practice training is asked for and in-house material does not cover | People-practice training & materials (`bss:role/people-practice-trainer`). The demand view behind it: Open, no context-map row from Service usage & demand reporting (entry, open question 4) | no | always |
| Sourcing options and comparison of quotes | The sourcing routes open for the need, and the providers' quotes on a like-for-like basis | Open: Sourcing & purchasing advice holds both; no context-map row carries them to this subdomain (entry, open question 5) | no | when providers are compared; nothing requires the advice to be asked for |
| Provider's programmes and materials | What training providers offer, and the programme and materials obtained | Training & coaching providers (external party, through an anti-corruption layer; context map, section 3, "programmes, materials") | no | when providers are compared, and always for adaptation |
| That the programme has been obtained | That the provider's programme and materials are available to Durion to adapt | Open: the buyer is not decided (entry, open question 3) | no | always for adaptation |
| Published role and pay frameworks | The published roles and base pay rates an adapted programme must match | Talent acquisition (Management Team; context map, section 4, "role & pay frameworks") | no | always for adaptation |
| Shared training approach | How training is designed across people and marketing practice | Marketing methods & training (context map, section 1, "training approach", both ways) | no | for adaptation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Stated training gap | The gap as the people-practice trainer stated it | People-practice training & materials. As the need for sourcing advice: Open, no context-map row (entry, open question 5) | no |
| Comparison of providers and programmes | The providers and programmes compared against the gap | People-practice training & materials (`bss:role/people-practice-trainer`) | no |
| Judgment of fit | Whether a provider's programme fits the gap, as the people-practice trainer judged it; or the decision not to adopt | People-practice training & materials. To the capabilities that check, contract and buy: Open, no context-map row | no |
| Adapted programme and materials | The provider's programme stated in Durion's practices and frameworks | People-practice training & materials (the people-practice training capabilities, same subdomain, which release materials) | no |
| Programmes brought in | Which outside programmes have been brought in | People-practice training & materials. To Marketing methods & training and to the Technical Team: Open (entry, open questions 9 and 10) | no |

## Preconditions

1. A training gap that in-house material does not cover has been stated (scenario "An outside programme is adapted to Durion's practices before teams use it"; journey stage 1). What counts as a gap is Open (entry, open question 4).
2. For a judgment of fit: training providers and their programmes have been searched and compared (scenarios "The fit of a provider's programme is judged by a person" and "A decision not to adopt is recorded"; journey stage 2).
3. For adaptation: the people-practice trainer has judged that the provider's programme fits the gap (scenario "An outside programme is adapted to Durion's practices before teams use it"; graph, reason for the mode).
4. For adaptation: the programme and materials have been obtained from the training provider (same scenario; journey stage 4 before stage 5). Who buys is Open (entry, open question 3).
5. For adaptation: the Management Team has published its role and pay frameworks (scenario "What an adapted programme says about roles and pay matches the frameworks"; `mgmt:capability/role-and-pay-frameworks`).

## Guarantees

1. The adapted programme is stated in Durion's practices and is with the people-practice training that teams receive (scenario "An outside programme is adapted to Durion's practices before teams use it").
2. The training provider's terms never become Business Support's own model (same scenario; context map, section 3).
3. What the adapted programme says about roles and pay matches the published frameworks (scenario "What an adapted programme says about roles and pay matches the frameworks").
4. No programme is brought in on a comparison alone: the people-practice trainer has judged the provider's quality and fit (scenario "The fit of a provider's programme is judged by a person").
5. Where no programme fits the gap, a decision not to adopt is recorded and no outside programme is brought into use (scenario "A decision not to adopt is recorded").
6. The capability signs no contract, buys nothing and checks no provider's security or privacy; a judgment of fit commits Durion to nothing (scenario "Searching and comparing commits Durion to nothing").
7. It holds nothing about an individual (entry, Exceptions; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Providers are to be compared, or fit judged, and no training gap has been stated | `bss.not-ready.training-gap-not-stated` | Nothing is compared or judged | States the gap first |
| A programme is to be adapted, or relied on as brought in, and the people-practice trainer has not judged its fit | `bss.not-ready.training-provider-fit-not-judged` | No programme is adapted | Takes the comparison to the people-practice trainer |
| A programme is to be adapted and it has not been obtained from the provider | `bss.not-ready.outside-training-programme-not-obtained` | Nothing is adapted | The check, the contract and the purchase come first (other capabilities) |
| A programme is to be adapted and no framework is published for a role it would describe | `bss.not-ready.frameworks-not-published` | The adapted programme states no role or pay rate the framework does not state | Takes it to Talent acquisition (Management Team) |
| The capability is asked to sign with a provider, to buy the programme or to pay for it | `bss.declined.training-programme-purchase-not-made-here` | The judgment of fit stands; nothing is signed or bought here | Uses the contract, signature and budget capabilities of stage 4 |
| A programme brought in is asked for and none is recorded | `bss.not-found.no-outside-training-programme-recorded` | Nothing is returned | Uses in-house material, or states a gap |
| It must be known who decides that a programme is adopted or not adopted (the people-practice trainer, or the Business Support Team by consensus) | `bss.undecided.outside-training-adoption-decision` | The judgment of fit is recorded as a judgment only | Stops and raises the open question (entry, open question 2) |
| It must be known who buys the programme or whose budget pays | `bss.undecided.outside-training-buyer-and-budget` | Nothing is bought on a guess | Stops and raises the open question (entry, open question 3) |
| It must be known whether something is a training gap and no source defines one | `bss.undecided.training-gap-not-defined` | The gap is recorded as the people-practice trainer stated it | Raises the open question (entry, open question 4) |
| It must be known whether adaptation may start before the provider's security and privacy check | `bss.undecided.vendor-check-required` | No check is made a condition meanwhile | Stops and raises the open question (entry, open question 6) |
| It must be known what the provider permits Durion to change in its programme and materials | `bss.undecided.adaptation-rights-in-provider-materials` | The provider's material is not changed on a guess | Stops and raises the open question (entry, open question 7) |
| A marketing or analytics programme is to be searched for or adapted here | `bss.undecided.outside-programme-beyond-people-practice` | Nothing changes in Marketing methods & training | Stops and raises the open question (entry, open question 9) |
| The Technical Team asks which programmes Business Support already offers | `bss.undecided.programmes-offered-to-technical-team` | Open: no context-map row carries the answer | Raises the open question (entry, open question 10) |
| A provider's programme needs facts about the people who take part | `bss.undecided.participant-data-for-outside-programme` | Nothing about an individual is held here or passed to a provider | Stops and raises the open question (entry, open question 12) |
| The training provider cannot deliver the programme | `bss.undecided.outside-training-programme-not-delivered` | Open: no source covers it | Raises the open question (entry, open question 11) |

## Rules enforced

- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: precondition 5, guarantee 3.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 5 (the Management Team's rule, cited, not restated).
- Guarantee 2 rests on the context-map design rule that external parties connect through an anti-corruption layer (context map, section 3); no policy entry states it.
- Guarantee 6 rests on the journey's stages 3 and 4, which use other capabilities; no policy entry states it.

## Related capabilities

Edges within `bss:journey/external-training-programme-adoption`. This capability is used at stages 1, 2 and 5, so one edge per pair cannot show every order; see Open question 1.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/demand-and-capacity-planning` | Both at stage 1; no source orders them, and no context-map row carries the demand view here |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/sourcing-options-advice` | The gap is stated at stage 1 before the advice at stage 2. Not `requires`: no context-map row carries the need to Sourcing & purchasing advice |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/quote-comparison` | Both at stage 2; no source orders them |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-security-requirements-guidance` | Search and comparison at stage 2 before the provider's check at stage 3 |
| `bss:capability/external-training-programme-sourcing` | parallel_with | `bss:capability/role-and-pay-framework-alignment` | Both at stage 5; no source orders them |
| `bss:capability/external-training-programme-sourcing` | precedes | `bss:capability/vendor-performance-review-guidance` | Adaptation at stage 5 before the review of the provider's results at stage 6 |

Outside this journey: the capability requires `mgmt:capability/role-and-pay-frameworks` (precondition 5).

## Links

- Capability entry: [`../capabilities/external-training-programme-sourcing.md`](../capabilities/external-training-programme-sourcing.md)
- Specification: [`../specifications/external-training-programme-sourcing.feature`](../specifications/external-training-programme-sourcing.feature)
- Rules: [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement" and "Procurement".
- Cross-domain contracts it relies on: none. The row "training approach" (People-practice training & materials and Marketing methods & training, both ways) has no cross-domain contract and names no owner of what is exposed; none was written. The row "role & pay frameworks", Into Business Support, is the Management Team's to write. The row with Training & coaching providers is an external-party link, not a link between subdomains.

## Open questions

1. One capability or three: gap identification, provider search and adaptation (entry, open question 1). The answer would change the journey's stages and these edges.
2. Who decides to adopt or not to adopt (entry, open question 2). Guarantee 5 records the people-practice trainer's judgment that nothing fits; whether that is the decision is not settled.
3. Who buys and whose budget pays (entry, open question 3); the outside-buying limits are not defined.
4. What a training gap is, and how the demand view reaches this subdomain (entry, open question 4).
5. Sourcing advice and the quote comparison reach this subdomain on no context-map row (entry, open question 5).
6. Whether the provider's check and the contract are conditions of adaptation (entry, open question 6). Precondition 4 says only that the programme has been obtained.
7. What the provider permits Durion to change (entry, open question 7). United States federal law first, then Canada; no source in the RAG.
8. How an adapted programme is released to teams (entry, open question 8). Guarantee 1 ends at the hand-over inside the subdomain.
9. Marketing and analytics programmes, and the Technical Team's check (entry, open questions 9 and 10).
10. A provider that cannot deliver; personal data about the people who take part (entry, open questions 11 and 12).
11. Guarantee 7 has no scenario in the specification.
