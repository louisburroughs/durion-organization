---
id: bss:catalog/contract/vendor-dependency-advice
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/vendor-dependency-advice
graph_nodes: [bss:capability/vendor-dependency-advice]
sources:
  - bss:catalog/capability/vendor-dependency-advice
  - bss:catalog/specification/vendor-dependency-advice
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - pt:catalog/contract/team-vendor-exit-planning
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-086)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor dependency advice: capability contract

Promises a Product Team that asks for it advice on a vendor its product depends on and on preparing for that vendor's loss (a fallback source, the return of its data and a planned way out), given to the team only after the Vendor relationship advisor has approved it. It never promises, and never returns, a vendor exit plan, a choice of replacement, drafted terms, a notice, the ending of a contract or an approval of what the team decides. Written for `bss:journey/vendor-dependency-preparation`, stages 1 and 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a Product Team asks for advice on a vendor dependency (entry, "Starts when") | Purchasing & outside services (Product Team). Both rows to a Product Team ("sourcing and vendor advice", and "Vendor management advice" for supplier-risk guidance and the checklist) are one-way, out to the team (Open question 4) | no | always |
| The vendor dependency | Which team vendor it is and what of the product depends on it, as the team states it (specification, Background) | Purchasing & outside services (Product Team); the Team purchasing coordinator | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 11) | always |
| What brings the request | Whether the team is preparing, or the vendor has failed, announced the end of a service or model, or is not being renewed (journey trigger) | Purchasing & outside services (Product Team) | no | *Proposed:* Open (Open question 3) |
| Whether the vendor is one every product depends on | That the vendor's contract and relationship are held in the Management Team's Procurement | *Proposed:* Open: no context-map row joins Vendor management advice and Procurement (Open question 5) | no | always, before advice is prepared |
| The kinds of data the vendor holds for the team | Kinds only, never the data | *Proposed:* The team states them. Open: no context-map row carries them (Open question 7) | *Proposed:* Open: the kinds may include personal data; the advice names kinds only (Open question 11) | *Proposed:* Open |
| Fallback sources | Other providers the team could turn to (graph, Sourcing advisor's contribution) | Sourcing & purchasing advice (same domain; `bss:capability/sourcing-options-advice`) | no | *Proposed:* Open: when a fallback is advised on |
| Data-return and exit expectations | What the security and privacy policies expect of a vendor on the return of data and on exit (graph, Vendor security liaison's contribution) | *Proposed:* Open: which policy states them is not recorded (Open question 8) | no | *Proposed:* Open |
| The team's vendor exit plan | The plan the team holds, where one exists and is being activated | *Proposed:* Purchasing & outside services (Product Team; `pt:capability/team-vendor-exit-planning`). Open: no row carries it; the team states it (Open question 7) | *Proposed:* Open (that contract, question 8) | *Proposed:* Open (Open question 3) |
| Summary of a vendor incident | A summary of the outcome of a security or data incident at the team's vendor and of the notification decision, without the incident record (decisions-steward-survey.md, Procurement Advisory 10) | Security operations & incident response (Business Support), over the row "summary of a vendor incident's outcome and the notification decision, without the incident record" | no: the record does not cross | conditional: in `bss:journey/vendor-failure-advice` (stage 4), when the failure was such an incident |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed advice | Advice prepared and awaiting approval | Vendor relationship advisor | no (subject to Open question 11) |
| The approved advice | Advice on the vendor dependency: a fallback source, the return of the team's data and a planned way out; advice the team may follow or not | Purchasing & outside services (Product Team) | no (subject to Open question 11) |
| *Proposed.* The record of the approval | That the Vendor relationship advisor approved, or did not accept, the advice | Vendor management advice | no |
| *Proposed.* Record of the advice | Open (entry, open question 12) | Open | Open |

## Preconditions

1. The team has asked for the advice. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated which vendor dependency it asks about (specification, Background).
3. The vendor is not one every product depends on (scenario "A vendor every product depends on is not advised on as a team vendor"). How that is known here is Open (Open question 5).
4. *Proposed.* Before advice is given to the team: the Vendor relationship advisor has approved it (scenario "Advice reaches the team only after the Vendor relationship advisor has approved it"; rests on the candidate mode in the graph).

## Guarantees

1. The team receives advice on a fallback source, the return of its data and a planned way out. Scenario: "A team receives advice on a vendor dependency and on preparing for the vendor's loss".
2. *Proposed.* No advice is given to the team until the Vendor relationship advisor has approved it; the approval is of the advice and never of the team's vendor exit plan. Scenario: "Advice reaches the team only after the Vendor relationship advisor has approved it".
3. What to prepare and how to leave the vendor stay with the team; no approval from Business Support is needed for the decision. Scenario: "The team decides what to prepare; the advice plans nothing and ends nothing".
4. It approves and activates no vendor exit plan, chooses no replacement, drafts, signs and ends no contract, gives no notice, and charges the team nothing for the advice. Same scenario; domain map, scope decisions "Procurement" and "Funding"; graph (Contract support drafts the exit and data-return terms).
5. Where the team decides otherwise than the advice suggests, its vendor exit plan is as the team decided. Scenario: "The team decides otherwise than the advice suggests and its decision stands".
6. No advice on a fallback source or a way out is prepared for a vendor every product depends on; the team is told that its supplier risk and exit planning sit in Procurement (Management Team). Scenario: "A vendor every product depends on is not advised on as a team vendor". Where such a vendor fails Procurement's checks, the selection is returned to the Technical Team, whose Build-or-buy evaluation confirms the vendor or approves a changed recommendation; that rule is the Technical Team's and Procurement's (`tech:catalog/contract/shared-vendor-selection`), is not restated here, and does not reach a Product Team's own vendor (guarantee 9). The team is pointed to the Technical Team and Procurement for a returned or replaced selection. Leftovers decision L4.
7. Where the advice follows a vendor incident, it draws on the summary of the incident's outcome and the notification decision and never on the incident record. Scenario: "Advice after a vendor incident draws on a summary, not the incident record"; Procurement Advisory 10.
8. What crosses to the team is advice only, never a draft plan: the team's dependency assessment and exit plan are drafted and approved in Team vendor exit planning (`pt:capability/team-vendor-exit-planning`), and the decision on what to prepare (stage 5 of `bss:journey/vendor-dependency-preparation`) is the team's. Advice on the way out from a vendor already failing is Renewal and exit advice's. Scenario: "The team decides what to prepare; the advice plans nothing and ends nothing". Product Team decisions-steward-survey.md, Finance 15.

9. For a team's own vendor, a Procurement supplier risk result is not needed and nobody outside the team approves the team's result; on the team's request the capability gives supplier-risk guidance and a checklist as advice, and the team makes and keeps its own result. Scenario: "A team asks for supplier-risk guidance on its own vendor". OUTCOME.md, point 2.

It promises nothing about what makes a vendor one the product cannot run without (Open question 6).

## Error behaviour

Codes are defined in an `errors.md` where marked existing; the others are new and in this run's notes. The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not stated which vendor dependency it asks about (precondition 2) | `bss.not-ready.vendor-dependency-not-stated` | Nothing is prepared; nothing is decided for the team | States it, then asks again |
| The vendor is one every product depends on (precondition 3) | `bss.not-permitted.shared-vendor-dependency-stays-with-procurement` | No advice on a fallback or a way out is prepared for it (guarantee 6) | Procurement (Management Team) holds the supplier risk and the exit planning |
| *Proposed.* It must be known whether the vendor is one every product depends on, and no rule or row says | `mgmt.undecided.shared-vendor-not-defined` (existing, Management Team) | Nothing is assumed about who holds the vendor | Open: Open question 5; the team may ask Procurement itself |
| *Proposed.* Advice is looked for and the Vendor relationship advisor has approved none (precondition 4) | `bss.not-ready.vendor-dependency-advice-not-approved` | Nothing has been given to the team (guarantee 2) | Waits; asks the Vendor relationship advisor |
| *Proposed.* The Vendor relationship advisor does not accept the prepared advice | `bss.declined.vendor-dependency-advice-not-accepted` | The advice does not stand and is not given. Open: what happens beyond preparing it again (Open question 9) | The advice is prepared again |
| The capability is asked to decide what the team prepares, to approve, refuse or activate its vendor exit plan, or to choose the replacement | `bss.declined.dependency-preparation-stays-with-team` | Nothing is decided, approved, refused, activated or chosen (guarantees 3, 4 and 5) | The team decides, within its limits |
| The capability is asked to draft exit or data-return terms, to give notice or to end the contract | `bss.not-permitted.exit-and-data-return-terms-handled-elsewhere` | Nothing is drafted, no notice is given and no contract is ended (guarantee 4) | The team takes it to Contract support with its own contract request |
| *Proposed.* It must be said whether a vendor is one the product cannot run without, and no rule says what makes it so | `bss.undecided.critical-vendor-not-defined` | No vendor is declared critical, or not critical, by an unrecorded rule | Open: Open question 6; the judgement stays with the team |
| *Proposed.* The team's vendor record, dependency list or exit plan, the data-return expectations, or the advice itself, are to cross to or from a subdomain no context-map row links to Vendor management advice | `bss.undecided.vendor-dependency-facts-handover` | Nothing is taken from or passed to another subdomain by an unrecorded rule | The team states the facts itself and takes terms to Contract support itself; the open question stays raised (Open questions 4, 5, 7 and 8) |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 10 |
| *Proposed.* Advice is looked for and none has been asked for or prepared | `bss.not-found.no-vendor-dependency-advice-given` | Nothing is returned as advice | Asks for the advice |

No longer an error (Product Team decisions-steward-survey.md, Finance 15; open register bss-086): advice asked for when the vendor has already failed or is ending. No advice on the way out is prepared here; the team is pointed to Renewal and exit advice, which covers a vendor already failing (guarantee 8), and this advice reaches only as far as the description, a fallback source and the return of data. `bss.undecided.dependency-advice-after-vendor-loss` is not used here; it is retired (second open register, point 16, confirmed 10 December 2026). Whether this capability leaves the failure stages is a graph question (Open question 3).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 3, 4 and 5, and the declined error on the decision.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (points 1 and 2) and the Management domain map's decision on vendors every product depends on: precondition 3 and guarantee 6.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: the not-permitted error on drafting terms.
- Graph, candidate mode (AI-led and human-approved): precondition 4 and guarantee 2. Not a catalog rule.

## Related capabilities

Edges within `bss:journey/vendor-dependency-preparation`, and edges the graph still holds from `pt:journey/team-vendor-exit`. Open: the parallel_with rows to `pt:capability/team-vendor-exit-planning` and `bss:capability/sourcing-options-advice` hold in `bss:journey/vendor-dependency-preparation` (stages 1 and 3); the other four rows rest on stages 1 to 3 of `pt:journey/team-vendor-exit`, which no longer uses this capability (round 4b), and whether they stay is a graph change for the steward (with `pt-finance` and `tech-architecture-standards`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/reliability-monitoring` | precedes | `bss:capability/vendor-dependency-advice` | Stage 1 before stage 2 |
| `tech:capability/model-provider-watch` | precedes | `bss:capability/vendor-dependency-advice` | Stage 1 before stage 2 |
| `bss:capability/vendor-dependency-advice` | parallel_with | `pt:capability/team-vendor-exit-planning` | Same stage 2. That capability's contract takes this advice as an input only "when the team asks for it", so not `requires` in either direction |
| `bss:capability/vendor-dependency-advice` | parallel_with | `bss:capability/sourcing-options-advice` | Same stage 2; the Sourcing advisor contributes the fallback sources, and no source orders the two |
| `bss:capability/vendor-dependency-advice` | parallel_with | `tech:capability/build-or-buy-evaluation` | Same stage 2; no source orders them |
| `bss:capability/vendor-dependency-advice` | precedes | `pt:capability/outside-service-contracting` | Stage 2 before stage 3 ("Contracting of the replacement"). Not `requires`: the team may contract a replacement without the advice |

No edge from `pt:capability/key-dependency-tracking`: for a vendor already failing, Renewal and exit advice covers stage 2 (Product Team decisions-steward-survey.md, Finance 15), so the graph has `pt:capability/key-dependency-tracking` precedes `bss:capability/renewal-and-exit-advice` instead (contract-tables review, G1-031).

## Links

- Capability entry: [`../capabilities/vendor-dependency-advice.md`](../capabilities/vendor-dependency-advice.md)
- Specification: [`../specifications/vendor-dependency-advice.feature`](../specifications/vendor-dependency-advice.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?"; Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Vendor advice" line is Open); [`vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](vendor-management-to-purchasing-outside-services-vendor-management-advice.md), over the row "Vendor management advice", for supplier-risk guidance and the checklist (guarantee 9; bss-022, bss2-051). No context-map row joins Vendor management advice and Procurement (Management Team), so no cross-domain contract is written for that hand-over. The row "exit and data-return terms with a team's vendor" joins Vendor management advice and Contract support; it serves Renewal and exit advice at stage 4 of `bss:journey/vendor-dependency-preparation` (Procurement Advisory 8).

## Open questions

Questions 3 and 5 are for the steward (the answer would change a stage, an owner or a specification outcome); question 1 is settled (round 3) and question 2 by the steward survey; the rest are parked.

1. Settled: the capability is accepted (round 3).
2. Settled: advice only (guarantee 8; Finance 15).
3. Settled in part: Renewal and exit advice advises on the way out from a vendor already failing (guarantee 8; Finance 15). The graph still uses this capability at stage 4 of `bss:journey/vendor-failure-advice`, beside Renewal and exit advice (entry, open question 2).
4. Settled in part (open register bss-022; second open register bss2-051): the row "Vendor management advice" carries supplier-risk guidance and the checklist out to the team, under [`vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](vendor-management-to-purchasing-outside-services-vendor-management-advice.md). The rest of the advice still travels on "sourcing and vendor advice", which names Sourcing & purchasing advice, and the team's request travels against a one-way row (entry, open question 3).
5. How it is known that a vendor is one every product depends on, with no row to Procurement (Management Team) (entry, open question 4). Would decide whether precondition 3 can be met and whether stage 2 needs a Management capability before it.
6. What "cannot run without" means and who determines it (entry, open question 6).
7. What the advice is prepared from, and how the team's vendor record, dependency list and exit plan reach Vendor management advice (entry, open question 7).
8. Which policy states the data-return and exit expectations (entry, open question 8); the only row to Contract support carries exit and data-return terms for Renewal and exit advice (Procurement Advisory 8); whether this advice passes on it is not recorded (entry, open question 5).
9. What the approval covers, what follows a refusal, and whether an approval before the advice suits an urgent failure (entry, open question 9).
10. Which teams may ask, including the Management Team for a vendor it holds (entry, open question 10).
11. Personal data: the kinds of data a vendor holds, and whether a vendor can be an individual (entry, open question 11).
12. The record of the advice and the service level (entry, open question 12).
