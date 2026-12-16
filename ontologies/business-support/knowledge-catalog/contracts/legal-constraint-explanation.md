---
id: bss:catalog/contract/legal-constraint-explanation
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/legal-constraint-explanation
graph_nodes: [bss:capability/legal-constraint-explanation]
sources: [bss:catalog/capability/legal-constraint-explanation, bss:catalog/specification/legal-constraint-explanation, bss:catalog/policy/legal-advice-from-third-party-expert-service, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-120)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)"]
---

# Legal constraint explanation: capability contract

Promises a team that asks which legal constraints apply to something it wants to do an explanation of those constraints and why they apply, given by the third-party expert service and passed on only after the Regulatory advisor has approved it; and promises the team that the explanation informs its decision and never makes it. It sits in Regulatory & compliance advisory.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's question | What the team wants to do, and what it asks about it | The team that asks; in `bss:journey/framework-or-law-change-realignment`, the People-practice trainer (People-practice training & materials) | no in that journey. Open elsewhere (entry, open question 7) | always |
| The changed obligation | Which published obligation changed (Management Team's obligations register) | The team that asks names it, having read Compliance's published register itself (People Enablement 3); the register is Compliance's (Management Team) | no | when the question arises from a changed obligation |
| A method's advertising and consent constraints | The advertising and consent constraints built into a new or changed marketing or analytics method, template or data-use guidance | The method steward in Marketing methods & training or Business analytics methods & training (Marketing & Analytics Enablement 2) | no | when a method, template or guidance carrying such constraints is new or changed |
| The jurisdictions involved | Which US states, and whether Canada, the question touches | The team that asks | no | when known; where it is not, see guarantee 2 |
| The outside service's advice | Which legal constraints apply and why, in the service's own terms | External party: the third-party expert service. Open: whether this is the context map's "External law firms" (entry, open question 1) | no in that journey. Open elsewhere | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The team's question, as needed for the advice | External party: the third-party expert service | no in that journey. Open elsewhere |
| The approved explanation | Which legal constraints apply to what the team wants to do, why, the jurisdiction of each, and any point left open | The team that asked; in that journey, the People-practice trainer and the Candidate screener. Open: no context-map row carries it to People Enablement (open question 2) | no |
| The confirmation of a method's constraints | That the advertising and consent constraints built into a new or changed method, template or guidance are confirmed, or what is wrong with them; and, on request, the explained constraints Marketing methods & training carries in its own training (bss3-041) | The method steward who asked (Marketing & Analytics Enablement 2), on the widened row to Marketing methods & training | no |
| The offer of compliant-path design | That help to design a compliant alternative is available where the preferred path is blocked | The team that asked | no |
| *Proposed.* The record of the approval | That the Regulatory advisor approved the explanation before it was passed on | Regulatory & compliance advisory | no |

## Preconditions

1. A team has asked which legal constraints apply to something it wants to do, and has said what that is (entry, "Starts when"; scenario "A team is told which legal constraints apply, and why"). The request is the team's; nothing obliges a team to ask.
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place (entry, open question 1).
3. Where the question arises from a changed obligation, the change is published in Compliance's obligations register and the asking team names it (`mgmt:capability/obligations-register-publication`; People Enablement 3; scenario "A changed employment obligation is explained only when the trainer asks"). It does not apply to a question that arises any other way. No message carries a changed obligation to Regulatory & compliance advisory: it watches the law itself and passes changes to Compliance, whose register is the single source and is read where it is needed (Legal 14), so `bss.undecided.obligation-change-message` no longer applies (second open register, confirmation 16, 10 December 2026).

## Guarantees

1. The team is told which legal constraints apply to what it wants to do, and why (scenario "A team is told which legal constraints apply, and why").
2. Each constraint names the jurisdiction it comes from. Where the answer depends on a US state that is not recorded, the explanation names that as an open point and no state is chosen for the team (scenario "A jurisdiction that is not known is named as an open point").
3. The constraints stated are those the third-party expert service gave, and no explanation is passed to the team until the Regulatory advisor has reviewed and approved it (scenario "An explanation reaches the team only after the Regulatory advisor has approved it").
4. The explanation is advice: it never approves or refuses the team's plan. A team told that its preferred path is blocked is told why and is offered compliant-path design (scenario "An explanation informs the team's decision and does not make it").
5. It changes nothing but what the team knows: training, materials, screening guides, contracts, policies and the obligations register are changed where they sit (scenario "A changed employment obligation is explained only when the trainer asks").
6. An explanation is given only on request. People-practice training & materials reads Compliance's register directly and asks only when it needs an explanation, and a revision of its materials does not wait for one (People Enablement 3); the screening role checks screening criteria against the published hiring practices and US federal equal-employment rules itself and asks only when unsure (Team Management 2) (scenarios "A changed employment obligation is explained only when the trainer asks" and "The screening role asks only when unsure").
7. When a method steward asks, the advertising and consent constraints built into a new or changed marketing or analytics method, template or data-use guidance are confirmed, after the Regulatory advisor has approved the confirmation; the method steward approves the method itself, and reusing constraints already confirmed needs no second confirmation (Marketing & Analytics Enablement 2; scenarios "New or changed advertising and consent constraints in a method are confirmed" and "Reused confirmed constraints need no second confirmation").
8. For a financing, Legal's contribution is limited to explaining Durion-side constraints (what a contract obliges, a compliant path), on request, through the existing row to Finance & Investor Relations ("legal constraint explanation for a financing, on request"). The capability is neither widened to advice on financing documents nor does it draft them (open register, bss-120 and bss-119; no scenario of its own).

## Error behaviour

Every code below is defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has not said what it wants to do clearly enough to put a question to the outside service | `bss.not-ready.legal-question-not-stated` | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States what it wants to do, then asks again |
| An explanation is asked for and none has been approved | `bss.not-ready.legal-explanation-not-approved` | Nothing has been passed to the team (guarantee 3) | Waits; asks the Regulatory advisor |
| *Proposed.* The Regulatory advisor does not accept what was prepared from the service's advice | `bss.declined.legal-explanation-not-accepted` | The draft does not stand and is not passed on. Open: what happens next (entry, Exceptions) | The Regulatory advisor has it prepared again or goes back to the service |
| The team asks for its plan to be approved or refused | `bss.declined.legal-explanation-is-not-approval` | The plan is neither approved nor refused; the explanation and the offer of compliant-path design stand (guarantee 4) | Decides itself, within the constraints explained |
| *Proposed.* The outside service does not deliver its advice | `bss.provider-unavailable.legal-expert-service-not-delivered` | No explanation is passed on, and none is given in its place (guarantee 3). Open: what happens next | Open (entry, open question 4) |
| *Proposed.* The explanation is to pass to another Business Support domain and no agreed message carries it | `bss.undecided.legal-explanation-handover-message` | Open | Stops and raises the open question (open question 2) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 3 and the provider-unavailable error.
- Context map, design principle 2 ("Enable, don't gate"), and the Regulatory advisor's description ("without holding a veto"): guarantee 4. Not a catalog rule yet (entry, open question 8).
- Repository jurisdiction convention (`CLAUDE.md`: name the jurisdiction of every rule; an unknown US state stays an open question): guarantee 2. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `bss:journey/framework-or-law-change-realignment`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/obligations-register-publication` | precedes | `bss:capability/legal-constraint-explanation` | Stage 1 before stage 2. Not `requires`: precondition 3 holds only for a question that arises from a changed obligation, and this capability is used in journeys with no obligation change |

The three `precedes` edges from this capability to `bss:capability/hiring-and-interviewing-training`, `bss:capability/onboarding-and-feedback-materials` and `bss:capability/screening-criteria-definition` no longer hold: revision does not wait for an explanation (People Enablement 3). They have been removed from the graph.

No edge is reported to `bss:capability/role-and-pay-framework-alignment`: the two share stage 2, and no source says whether they run together or in an order.

## Links

- Capability entry: [`../capabilities/legal-constraint-explanation.md`](../capabilities/legal-constraint-explanation.md)
- Specification: [`../specifications/legal-constraint-explanation.feature`](../specifications/legal-constraint-explanation.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"; "Does the Legal domain run disputes and litigation?"
- Cross-domain contracts it relies on: none exists. The link "obligations", two-way, between Regulatory & compliance advisory and the Management Team's Compliance (both context maps) has no contract; neither has "compliant-path design", two-way, with Product Teams.

## Open questions

1. Whether the third-party expert service is the context map's "External law firms" party, and which capability puts it in place (entry, open question 1). No contract covers the link to the service.
2. The Business Support context map now has a two-way row between People-practice training & materials and Regulatory & compliance advisory (an explanation of a changed obligation, on request only) and a row to Marketing methods & training ("confirmation of new or changed constraints", widened by the third open register, bss3-041, to carry "explained constraints (on request)"; no new row, no separate hand-over message); no row carries an explanation to Candidate screening support or the confirmation to Business analytics methods & training, and no cross-domain contract was written for any of them. `bss.undecided.legal-explanation-handover-message` stays open: People Enablement 3 settles that an explanation is asked on need, not the message (kept as doubtful at the second open register's confirmation 16, 10 December 2026). The one link to a team reads "compliant-path design" (Product Teams, two-way); whether it also carries an explanation is not stated.
3. What the Regulatory advisor's approval covers (entry, open question 5): guarantee 3 says only that it comes first.
4. What happens when the service cannot deliver or the draft is not accepted, and whether any time limit applies.
5. Personal data in a question, in the journeys about one person: which subdomain holds it and what may go to the outside service (entry, open question 7).
6. Outside law on who may give legal advice and on keeping advice confidential when it is passed on: no source in the RAG (US states first, then Canada).
7. Whether an explanation is kept and for how long (entry, open question 9).
