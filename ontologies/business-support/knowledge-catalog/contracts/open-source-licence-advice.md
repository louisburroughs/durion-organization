---
id: bss:catalog/contract/open-source-licence-advice
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/open-source-licence-advice
graph_nodes: [bss:capability/open-source-licence-advice]
sources: [bss:catalog/capability/open-source-licence-advice, bss:catalog/specification/open-source-licence-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/domain-models/domain-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-084)"]
---

# Open-source licence advice: capability contract

Promises a team that asks about the licence terms of a third-party or open-source component it wants to use the third-party expert service's advice on what those terms allow and require for the use it stated; and promises the team that the advice informs its decision and never makes it. It sits in Intellectual property support.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for licence advice | That a team asks for advice on a component's licence terms | The team that asks; in `pt:journey/product-purchase-to-payment`, the Sourcing analyst (Component sourcing (build or buy), Technical Team) or the Product engineer (Product engineering, Product Team). Open: no context-map row carries it (open question 1) | no | always |
| The component and its licence terms | Which third-party or open-source component, and the licence terms it is offered under, as its vendor or project publishes them | The team that asks | no. Open where the licensor is one person (entry, open question 10) | always |
| The intended use | What the team wants to do with the component (for example use it in its own work, ship it in a product, embed it in a shared component) | The team that asks | no | always |
| The jurisdictions involved | Which US states, and whether Canada, the use touches | The team that asks | no | when known; where it is not, see guarantee 5 |
| The outside service's advice | What the licence terms allow and require for the intended use, in the service's own terms | External party: the third-party expert service. Open: whether this is the context map's "External law firms" (row "specialist advice", two-way) | no. Open as above | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The licence question as put to the outside service | The component, its licence terms and the intended use, as needed for the advice | External party: the third-party expert service | no. Open as above |
| The licence advice | What the licence terms allow and require for the use the team stated, the jurisdiction of each legal point, and any point left open | The team that asked; in `pt:journey/product-purchase-to-payment`, the Sourcing analyst or the Product engineer. Open: no context-map row carries it (open question 1) | no |
| *Proposed.* The record of the review | That the IP recorder reviewed the advice. Open: whether before or after it reaches the team, and what the review covers (open question 2) | Intellectual property support | no |

Keeping the advice as a record of clearance is not an output of this contract: it sits in `bss:capability/licence-clearance-recording`, in the same subdomain.

## Preconditions

1. A team has asked for advice on the licence terms of a component, and has named the component, its licence terms and the use it intends (entry, "Starts when"; scenario "A team is advised on the licence terms of a component it wants to use"). The request is the team's; nothing obliges a team to ask (Legal 6).
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.

## Guarantees

1. The team is told what the licence terms allow and require for the use it stated (scenario "A team is advised on the licence terms of a component it wants to use").
2. The advice is the third-party expert service's judgement. Where the service has given none, no licence advice is passed to the team and no Business Support role gives a judgement of its own in its place (scenario "Licence advice is the third-party expert service's judgement").
3. The advice is advice: it never approves or refuses the use, the purchase, or the build-or-buy position, which are decided where they sit (scenario "Licence advice informs a build-or-buy position and does not decide it").
4. It changes nothing but what the team knows: it keeps no record of what a product ships, changes no register of recommended components, places no order and accepts no licence terms on anyone's behalf (scenario "Licence advice changes no record of what a product ships").
5. Each legal point names the jurisdiction it comes from. Where the advice depends on a jurisdiction that is not recorded, the advice names that as an open point and none is chosen for the team (scenario "A jurisdiction that is not known is named as an open point").
6. Licence advice is given only on request and is never a precondition of using, shipping or buying a component; the licence binds whether or not advice was asked (Legal 6; scenario "Licence advice is never a precondition, and the licence binds without it").

## Error behaviour

Two codes exist in `errors.md`; the others are new and proposed in this run.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has not named the component, its licence terms or the use it intends | `bss.not-ready.licence-question-not-stated` | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States the component, the licence terms and the intended use, then asks again |
| Licence advice is looked for and none has been passed on for that question | `bss.not-found.no-licence-advice-given` | Nothing is returned in its place (guarantee 2) | Asks, or waits for the service's advice |
| The team asks for the use of a component to be approved or refused | `bss.declined.licence-advice-is-not-approval` | The use is neither approved nor refused; the advice stands (guarantee 3) | Decides itself, or takes the build-or-buy position where it sits |
| *Proposed.* The outside service does not deliver its advice | `bss.provider-unavailable.legal-expert-service-not-delivered` (existing) | No licence advice is passed on, and none is given in its place (guarantee 2). Open: what happens next | Open (entry, open question 7) |
| *Proposed.* It must be known whether a clearance is routine (flows through) or unusual (needs a role holder's approval first), and no limit is recorded | `bss.undecided.routine-licence-clearance-limits` | Open | Stops and raises the open question (open question 2) |
| *Proposed.* The review of advice already passed on finds it wrong | `bss.undecided.licence-advice-found-wrong-at-review` | Open | Stops and raises the open question (open question 2) |
| *Proposed.* The request or the advice is to cross to or from another team's subdomain and no agreed message carries it | `bss.undecided.licence-advice-handover-message` | Open | Stops and raises the open question (open question 1) |
| *Proposed.* The question would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` (existing) | Open | Stops and raises the open question with Privacy & data protection |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 2 and the provider-unavailable error.
- Context map, design principles ("Enable, don't gate"): guarantee 3. Not a catalog rule yet.
- Product Team domain map, Decisions from review ("Who records the third-party and open-source components the product ships?"): guarantee 4. Not a catalog rule in this catalog.
- Repository jurisdiction convention (`CLAUDE.md`): guarantee 5. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `pt:journey/product-purchase-to-payment`.

None reported. No edge is reported to `tech:capability/build-or-buy-evaluation` or `tech:capability/vendor-and-licence-assessment`: the three share stage 2 and no source gives their order. `bss:journey/open-source-licence-clearance` puts Build-or-buy evaluation before the advice and `tech:journey/build-or-buy-decision` puts it after; the Technical graph says Vendor and licence assessment "refers legal doubts on" without saying where to (open question 3).

## Links

- Capability entry: [`../capabilities/open-source-licence-advice.md`](../capabilities/open-source-licence-advice.md)
- Specification: [`../specifications/open-source-licence-advice.feature`](../specifications/open-source-licence-advice.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"; Product Team domain map, Decisions from review, "Who records the third-party and open-source components the product ships?"
- Cross-domain contracts it relies on: none exists, and none could be written: no context-map row links Intellectual property support with a Product Team or the Technical Team. The row "specialist advice", two-way, with External law firms has no contract.

## Open questions

1. No context-map row carries a request for licence advice, or the advice, between Intellectual property support and Product engineering (Product Team), Component sourcing (build or buy) or Reusable frameworks & components (Technical Team); the graph relates the capability to all three (entry, open question 4).
2. The limits for a routine clearance, what makes one unusual, and what the IP recorder's review or approval covers and when (entry, open question 2). Guarantees 1 and 2 do not say whether a Business Support role has seen the advice before the team has.
3. The order of this capability, Build-or-buy evaluation and Vendor and licence assessment in stage 2, and where a legal doubt from the assessment is referred (entry, open questions 1 and 6).
4. Whether the third-party expert service is the "External law firms" party, and which capability puts it in place.
5. What happens when the service cannot deliver, and whether any time limit applies.
6. *Closed by Legal 6:* no team is obliged to ask (guarantee 6).
7. Whether accepting a component's licence terms falls under the delegated signature limits (entry, open question 8).
8. Personal data in a question (entry, open question 10).
9. Outside law on licences, copyright and on who may give legal advice: no source in the RAG (US federal and states first, then Canada).
