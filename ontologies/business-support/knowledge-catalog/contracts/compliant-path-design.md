---
id: bss:catalog/contract/compliant-path-design
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/compliant-path-design
graph_nodes: [bss:capability/compliant-path-design]
sources:
  - bss:catalog/capability/compliant-path-design
  - bss:catalog/specification/compliant-path-design
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/legal-constraint-explanation
  - bss:catalog/contract/data-protection-impact-checks
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (open register bss-064)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 16 and 23)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-049)
---

# Compliant-path design: capability contract

Promises a team whose preferred path is blocked by a legal constraint compliant alternatives, designed with it by the Regulatory advisor on the third-party expert service's judgement of what is compliant; and promises that the team chooses its path and does its own work on it, with nothing approved or refused here. Written for `bss:journey/method-application-help`, stage 4.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's plan and what blocks it | What the team wants to do (here, how it wants to apply a shared marketing or analytics method) and the legal constraint that blocks it | The team that asks. By the context-map row "compliant-path design", the Product Team's Product roadmap & improvement; in this journey, the team's Marketing or Business analytics, or the Management Team, on the one team-level row "compliant alternatives to a legal question raised in method help", which names the asking subdomain in the message (open register bss-064) | no in this journey. Open elsewhere (open question 5) | always |
| The referral from method help | A legal question raised while a team applies a shared method, referred to Legal | The method steward in Marketing methods & training or Business analytics methods & training (Marketing & Analytics Enablement 15) | no | in `bss:journey/method-application-help` |
| The explanation of the constraints | Which legal constraints apply and why, with their jurisdictions | Regulatory & compliance advisory ([Legal constraint explanation](legal-constraint-explanation.md), guarantees 1, 2 and 4) | no | when the constraint was explained there |
| *Proposed.* The jurisdictions involved | Which US states, and whether Canada, the plan touches | The team that asks | no | when known; where not, see guarantee 4 |
| The outside service's advice on compliant alternatives | What would be compliant, in the service's own terms | External party: third-party legal expert service (policy). Open: whether this is the context map's "External law firms" | no in this journey | always |
| Contract terms that make a path work | Terms a compliant path needs in a contract | Contract counsel (graph, contributing) | no | when a path depends on a contract |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question put to the outside service | The plan, what blocks it, and what is asked | External party: third-party legal expert service | no in this journey |
| The compliant alternatives | One or more ways the team could do what it wants that the outside service judges compliant, each naming the constraints it meets and their jurisdictions, and any open point | The team subdomain that asked, also when the question was referred from method help (Marketing & Analytics Enablement 15), named in the message on the one team-level row to Product Teams and the Management Team (open register bss-064) | no |
| *Proposed.* The record of alternatives given | The alternatives, the service's advice behind them, and to whom they went | Held in Regulatory & compliance advisory (*Proposed* shape) | no |
| That the matter is reserved, and to whom it goes | Where a constraint can be settled only by the Management Team's Compliance: that the matter is reserved, and that it goes to Compliance's `mgmt:capability/obligations-register-publication` (fourth open register, bss4-049) | The team subdomain that asked (third open register, bss3-039) | no |

## Preconditions

1. A team has asked for help and said what it wants to do and what blocks it (scenario "Compliant alternatives are designed with the team on the outside service's judgement", Given). The request is the team's; nothing obliges a team to ask.
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts it in place.

## Guarantees

1. The team is given one or more compliant alternatives, designed with it by a person holding the Regulatory advisor role, and what is compliant in each is the outside service's judgement ("Compliant alternatives are designed with the team on the outside service's judgement"; graph mode reason).
2. The team chooses its path; the alternatives are advice and neither approve nor refuse the team's plan ("The team chooses its path; the alternatives approve or refuse nothing"; graph role description, "without holding a veto").
3. No marketing, analysis or change to the team's plan or product is done here; the team does its own work on the chosen path ("The team carries out its own marketing or analysis on the chosen path"; `bss:journey/method-application-help`, outcome).
4. *Proposed.* Each constraint an alternative meets names its jurisdiction; where a US state (or Canada) is not recorded, it is named as an open point and none is chosen for the team ("A jurisdiction that is not known is named as an open point").
5. The legal constraint itself is not relaxed: the alternatives are help to meet it (context map, design principle 2; no scenario, follows from guarantee 1).
6. *Proposed.* The alternatives given can be read afterwards by the team that asked and the Regulatory advisor (Outputs; *Proposed* shape, no scenario covers it).
7. A legal question the method steward refers from method help is taken up here, and the alternatives go to the team subdomain that asked, not to the method steward (Marketing & Analytics Enablement 15; scenario "A question referred from method help is answered to the team that asked").
8. Where no compliant alternative is found, the team is told so, with Legal's advice on record, and decides its path itself; nothing is approved or refused here, and the legal obligations still bind (Marketing & Analytics Enablement 15; scenario "With no compliant path found, the team decides with Legal's advice on record").
9. Where a constraint can be settled only by the Management Team's Compliance, the team is told that the matter is reserved and that it goes to Compliance. The team refers it itself: a reserved matter is referred, not escalated (Q-046). No referral is made and no gate is kept in Legal (third open register, bss3-039; scenario "A reserved matter is named to the team, which refers it itself"). The receiver is `mgmt:capability/obligations-register-publication`, for every reserved matter a team refers; a sanctions or export-control matter is passed on inside Compliance to `mgmt:capability/trade-compliance-programme` (same subdomain, no new row). Stage 6's use of `mgmt:capability/standards-exception-and-non-conformance-handling` is kept only where the matter is an exception to a standard (fourth open register, bss4-049, 11 December 2026; draft). The team's referral travels on one team-level row to Compliance and is taken in by `mgmt:operation/obligations-register-publication/record-reserved-matter-referral`; a trade matter by `mgmt:operation/trade-compliance-programme/record-referred-trade-matter` (Management Proposals; fifth open register, mgmt5-015 and mgmt5-016, 11 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not said what it wants to do or what blocks it | `bss.not-ready.blocked-path-not-stated` | Nothing is put to the outside service | States the plan and the blocking constraint, or asks for a legal constraint explanation first |
| Alternatives are to go to the team without a person holding the Regulatory advisor role having worked on them | `bss.not-permitted.compliant-path-without-role-holder` | Nothing is given to the team | Puts the work before the Regulatory advisor |
| The team asks for its plan to be approved or refused, or for a path to be chosen for it | `bss.declined.path-choice-stays-with-team` | Nothing is approved, refused or chosen; the alternatives stand (guarantee 2) | Chooses its path itself |
| The capability is asked to carry out the team's marketing, analysis or change | `bss.declined.compliant-path-carried-out-by-team` | Nothing is carried out here (guarantee 3) | Does the work itself, with method help from Marketing & Analytics Enablement where needed |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | No alternative is given in its place | Open (open question 6) |
| *Proposed.* No compliant alternative is found | Code needed: see the survey knock-on notes for `bss-legal`, Pass 2 (proposed *not-found* class; replaces `bss.undecided.no-compliant-path-found` for this capability) | The team is told none was found, with Legal's advice on record; nothing is approved or refused, and the legal obligations still bind (guarantee 8) | Decides its path itself, with the advice on record |
| *Proposed.* The plan involves personal data and something about it is to go to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing identifying a person goes to the service | Stops and raises the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2; guarantee 1; the provider-unavailable error.
- Context map, design principle 2 ("Enable, don't gate"), and the Regulatory advisor's description ("without holding a veto"): guarantees 2 and 5. Not a catalog rule yet.
- Repository jurisdiction convention (`CLAUDE.md`), and the gap in `bss:journey/compliant-path-design`, stage 2: guarantee 4. Not a catalog rule.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Legal constraint explanation (`bss:capability/legal-constraint-explanation`) | precedes | Compliant-path design | A team told its path is blocked is offered compliant-path design (that contract, guarantee 4); `bss:journey/compliant-path-design` orders them stage 2 then stage 4. Not `requires`: the blocking constraint can also come from a data protection impact check |
| Compliant-path design | parallel_with | Data protection impact checks (`bss:capability/data-protection-impact-checks`) | Both are used at stage 4 here and in `bss:journey/compliant-path-design`, where the Privacy officer works beside the Regulatory advisor; no source orders them |

No edge to the stage 2 and 3 capabilities (method advice, the team's own application): the referral at stage 4 follows them in the journey, but no source says the design depends on what they produce.

## Links

- Capability entry: [`../capabilities/compliant-path-design.md`](../capabilities/compliant-path-design.md)
- Specification: [`../specifications/compliant-path-design.feature`](../specifications/compliant-path-design.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design.md`](regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design.md) (written in this run). The team-level row "compliant alternatives to a legal question raised in method help" (open register bss-064; Business Support, Product Team and Management context maps) carries the alternatives to Marketing, Business analytics or the Management Team's asking subdomain; no cross-domain contract is written for it yet. Nothing goes to the method steward.

## Open questions

1. *Closed by Marketing & Analytics Enablement 15 and open register bss-064 (second open register, confirmation 16, 10 December 2026):* the method steward refers the question, and the alternatives go to the team subdomain that asked, on one team-level row to Product Teams and the Management Team that names the asking subdomain in the message; `bss.undecided.compliant-path-handover-message` is retired. Not covered by any decision: a Business Support domain asking about its own plan (inside the team, between domains); no case of it is known in a journey, and it is listed for the steward rather than given a code.
2. *Closed by Marketing & Analytics Enablement 15:* with no compliant path found, the team decides with Legal's advice on record, and legal obligations still bind (guarantee 8).
3. *Closed (fourth open register, bss4-049, 11 December 2026):* the team refers a reserved matter to the Management Team's Compliance (Q-046: referred, not escalated), and this capability tells it that the matter is reserved and that it goes to `mgmt:capability/obligations-register-publication`; a sanctions or export-control matter passes on inside Compliance to `mgmt:capability/trade-compliance-programme` (guarantee 9). `bss.undecided.reserved-matter-referral` is retired, with no replacement.
4. What follows when a team keeps to its blocked path (entry, open question 4).
5. What may go to the outside service when a plan involves personal data (entry, open question 6).
6. What happens when the outside service cannot deliver, and any time limit (entry, open question 7).
7. How the legal alternative and the privacy compliant path are brought together (entry, open question 5).
8. Whether alternatives are kept, where and for how long (entry, open question 9).
