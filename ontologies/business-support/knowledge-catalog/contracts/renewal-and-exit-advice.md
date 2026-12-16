---
id: bss:catalog/contract/renewal-and-exit-advice
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/renewal-and-exit-advice
graph_nodes: [bss:capability/renewal-and-exit-advice]
sources:
  - bss:catalog/capability/renewal-and-exit-advice
  - bss:catalog/specification/renewal-and-exit-advice
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/contract-obligation-advice
  - pt:catalog/contract/team-vendor-management
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-086)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-051)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-091)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-052)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-06, P-13, R-37, pt3-030)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-040)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-022)
---

# Renewal and exit advice: capability contract

Promises a team that asks for it advice on whether and how to renew, renegotiate or end a vendor relationship that has come up for decision, given to the team only after the Vendor relationship advisor has approved it. It never promises, and never returns, a decision, a notice, drafted or negotiated terms, a signature or an approval of what the team decides. Written for `bss:journey/contract-renewal-renegotiation-termination`, stage 2; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for advice | That a team asks for advice on a vendor relationship that has come up for decision (entry, "Starts when") | Purchasing & outside services (Product Team). The row "sourcing and vendor advice" is one-way, out to the team, and names Sourcing & purchasing advice; the subdomain's own row "Vendor management advice" carries supplier-risk guidance and the checklist only (Open question 3) | no | always |
| The vendor relationship and what brings it up | Which vendor relationship it is, and whether its term, a renewal date or the team's changed need brings it up for decision (specification, Background) | Purchasing & outside services (Product Team); the Team purchasing coordinator | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 9) | always |
| The notice date | The date by which the team must give notice under the vendor contract, as the team states it (decisions-steward-survey.md, Procurement Advisory 3) | Purchasing & outside services (Product Team) | no | conditional: when the relationship has a notice date |
| Performance, spend and contract terms of the relationship | What the team holds about how the vendor has performed, what has been spent and what the contract's terms are (graph, mode reason: "terms, spend and options") | *Proposed:* Open: the team states them itself; no context-map row carries them to Vendor management advice (Open question 2) | no (subject to Open question 9) | *Proposed:* Open |
| Alternative sources | A comparison with alternative sources at renewal (graph, Sourcing advisor's contribution) | Sourcing & purchasing advice (same domain) | no | *Proposed:* Open: when alternatives were reviewed |
| The vendor's standing against current security requirements | The result of a re-check of the vendor (graph, Vendor security liaison's contribution) | Security policy & risk (`bss:capability/vendor-security-requirements`), which signs off the result; Vendor management advice only explains it (`vendor-security-requirements-guidance`; second confirmation cycle, Q-100 option (a)) | no | *Proposed:* Open (Open question 5) |
| Contract obligation advice | What the signed contract obliges, as approved by the Contract counsel | *Proposed:* Contract support, through the team that received it. Open: no row to Vendor management advice (Open question 4) | *Proposed:* Open (that contract, open question 3) | *Proposed:* Open (Open question 6) |
| Summary of a vendor incident | A summary of the outcome of a security or data incident at the team's vendor and of the notification decision, without the incident record (decisions-steward-survey.md, Procurement Advisory 10) | Security operations & incident response (Business Support), over the row "summary of a vendor incident's outcome and the notification decision, without the incident record" | no: the record does not cross | conditional: in `bss:journey/vendor-failure-advice` (stage 4), when the failure was such an incident |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed advice | Advice prepared and awaiting approval | Vendor relationship advisor | no (subject to Open question 9) |
| The approved advice | Advice on whether and how to renew, renegotiate or end the vendor relationship; advice the team may follow or not | Purchasing & outside services (Product Team) | no (subject to Open question 9) |
| *Proposed.* The record of the approval | That the Vendor relationship advisor approved, or did not accept, the advice | Vendor management advice | no |
| Advice-not-ready warning | Before the notice date passes, that the advice is not ready; it carries no unapproved advice (Procurement Advisory 3) | Purchasing & outside services (Product Team) | no |
| *Proposed.* Record of the advice | Open (entry, open question 10) | Open | Open |

## Preconditions

1. The team has asked for the advice. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated which vendor relationship it is and what brings it up for decision (specification, Background; journey trigger).
3. Before advice is given to the team: the Vendor relationship advisor has approved it (scenario "Advice reaches the team only after the Vendor relationship advisor has approved it"; decisions-steward-survey.md, Procurement Advisory 3: unapproved advice is not released).

## Guarantees

1. The team receives advice on whether and how to renew, renegotiate or end the vendor relationship. Scenario: "A team receives advice on whether and how to renew, renegotiate or end a vendor relationship".
2. No advice is given to the team until the Vendor relationship advisor has approved it; the approval is of the advice and never of the team's decision. Scenario: "Advice reaches the team only after the Vendor relationship advisor has approved it".
3. Whether to renew, renegotiate or end stays with the team; no approval from Business Support is needed for the decision. Scenario: "The team decides; the advice decides nothing and ends nothing".
4. It gives no notice, drafts and negotiates no terms, signs and ends no contract, and charges the team nothing for the advice. Same scenario; domain map, Legal (Contract support) and scope decisions "Procurement" and "Funding".
5. Where the team decides otherwise than the advice suggests, the relationship is renewed, renegotiated or ended as the team decided. Scenario: "The team decides otherwise than the advice suggests and its decision stands".
6. It gives no reading of what the signed contract obliges; that is contract obligation advice, in Contract support. Scenario: "The advice gives no reading of what the signed contract obliges".
7. Where the team has stated a notice date and the advice is not approved before it, the team is warned, before the date passes, that the advice is not ready; unapproved advice is not released, and the decision and any notice stay the team's. Scenario: "The team is warned before its notice date that the advice is not ready"; decisions-steward-survey.md, Procurement Advisory 3. The warning is the capability's deterministic part: it is sent with no approval before it goes, and the Vendor relationship advisor reviews it after it is sent; guarantee 2 (approval before release of the advice) is unchanged (second open register bss2-052). The warning goes 30 days before the notice date the team stated, and again 7 days before if the advice is still not ready (The Board, third open register P-06, bss3-054 value 1, 10 December 2026). Scenarios: "The team is warned before its notice date that the advice is not ready" (30 days before); "A second warning goes 7 days before the notice date if the advice is still not ready". Where the notice date the team states is already fewer than 30 days away, the first warning goes at once; where it is 7 days away or less, a single warning goes at once (fourth open register bss4-040, settled by consent, 11 December 2026). Scenario: "A notice date stated fewer than 30 days ahead is warned at once".
8. Where the advice follows a vendor incident, it draws on the summary of the incident's outcome and the notification decision and never on the incident record. Scenario: "Advice after a vendor incident draws on a summary, not the incident record"; Procurement Advisory 10.

9. Where a team's vendor is already failing, the advice on the way out is given here, as advice only; the team's own dependency and exit plans are drafted and approved in Team vendor exit planning (`pt:capability/team-vendor-exit-planning`), never here. Product Team decisions-steward-survey.md, Finance 15; confirmed as the reading "also covers a vendor already failing, not only a vendor to be bought" (open register bss-086). Scenario: "A vendor that is already failing is advised on the way out".
10. At stage 4 of `bss:journey/vendor-dependency-preparation`, the advice on securing exit and data-return terms with a team's vendor is given here, as advice only; Contract support drafts and negotiates the terms, and Data loss recovery support takes no part in that stage. Scenario: "Advice on exit and data-return terms is given here and the terms are drafted in Contract support"; Procurement Advisory 8; open register bss-051.
11. Where the contract up for decision is a customer contract, no renewal and exit advice is prepared here; the team is pointed to Contract support, where contract obligation advice is widened to customer renewals. This capability advises on vendor relationships only. Scenario: "A customer contract renewal is pointed to Contract support"; decisions-steward-survey.md, Legal 8.

For Business Support's own outside training providers (`bss:journey/external-training-programme-adoption`, stage 6), the review is People Enablement's Training provider review and this advice is given when the People-practice trainer asks (People Enablement 8 and 9).

At stage 4 of `bss:journey/vendor-dependency-preparation`, advice on securing exit and data-return terms with a vendor sits here, with Contract support drafting the terms (Procurement Advisory 8; guarantee 10). The stage was examined in the open-register apply (bss-051); the guarantees above apply to it as to any use, and one scenario of its own is written.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. The `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not stated which vendor relationship it is or what brings it up for decision (precondition 2) | `bss.not-ready.vendor-relationship-up-for-decision-not-stated` | Nothing is prepared; nothing is decided for the team | States both, then asks again |
| Advice is looked for and the Vendor relationship advisor has approved none (precondition 3) | `bss.not-ready.renewal-and-exit-advice-not-approved` | Nothing has been given to the team (guarantee 2); before a stated notice date the team is warned that the advice is not ready (guarantee 7) | Waits, or decides without the advice before its notice date; asks the Vendor relationship advisor |
| *Proposed.* The Vendor relationship advisor does not accept the prepared advice | `bss.declined.renewal-and-exit-advice-not-accepted` | The advice does not stand and is not given. Open: what happens beyond preparing it again (Open question 7) | The advice is prepared again |
| The capability is asked to decide, or to approve or refuse the team's decision | `bss.declined.renewal-decision-stays-with-team` | Nothing is decided, approved or refused (guarantees 3 and 5) | The team decides, within its limits |
| The capability is asked to give notice, or to draft, negotiate or sign renewal or termination terms | `bss.not-permitted.renewal-terms-and-notice-handled-elsewhere` | No notice is given and nothing is drafted, negotiated or signed (guarantee 4) | The team takes its decision to Contract support with its own contract request |
| The capability is asked to say what the signed contract obliges | `bss.declined.renewal-advice-gives-no-contract-reading` | No reading of the contract is given here (guarantee 6) | Asks Contract support for contract obligation advice |
| *Proposed.* Performance, spend, contract terms or the team's decision are to cross to or from a subdomain no context-map row links to Vendor management advice | `bss.undecided.renewal-advice-facts-handover` | Nothing is taken from or passed to another subdomain by an unrecorded rule | The team states the facts itself, and takes its decision to Contract support itself; the open question stays raised (Open questions 2 and 4) |
| *Proposed.* The request comes neither from a Product Team nor from the People-practice trainer for a training provider | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 8 |
| *Proposed.* Advice is looked for and none has been asked for or prepared | `bss.not-found.no-renewal-and-exit-advice-given` | Nothing is returned as advice | Asks for the advice |

No longer an error (decisions-steward-survey.md, Legal 8): a customer contract up for decision. The team is pointed to Contract support (guarantee 11), so `bss.undecided.renewal-advice-for-customer-contract` is not used here; it is retired (second open register, point 16, confirmed 10 December 2026).

No longer an error here (fourth open register bss4-022): whether a security re-check must come before the advice or the renewal. P-13 (third open register, bss3-060) sets when a renewal needs a re-check, held in Security policy & risk, and bss3-022 keeps the vendor-check codes there; this advice explains a re-check result where one exists and never waits on it (Open question 5). The former vendor-check code is no longer cited here; the steward marks it retired (fifth open register bss5-014).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 3, 4 and 5, and the declined error on the decision.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: guarantee 6 and its declined error.
- decisions-steward-survey.md, Procurement Advisory 3 (unapproved advice is not released): precondition 3 and guarantee 2. Not a catalog rule.
- Secondary mode deterministic (second open register bss2-052): guarantee 7, the warning sent with no approval before it and reviewed after it is sent.

## Related capabilities

Edges within `bss:journey/contract-renewal-renegotiation-termination` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/team-vendor-management` | precedes | `bss:capability/renewal-and-exit-advice` | Stage 1 ("Notice of the upcoming decision") before stage 2. Not `requires`: the team states the relationship itself, however it came to notice |
| `mgmt:capability/renewal-and-licence-tracking` | precedes | `bss:capability/renewal-and-exit-advice` | Stage 1 before stage 2. Whether a vendor the Management Team holds is advised on here is Open question 8 |
| `bss:capability/renewal-and-exit-advice` | parallel_with | `bss:capability/contract-obligation-advice` | Same stage 2; no source orders them (Open question 6) |
| `bss:capability/renewal-and-exit-advice` | precedes | `bss:capability/contract-drafting` | Stage 2 before stage 3. Not `requires`: the team may decide and ask for terms without the advice |

No edge is reported to `pt:capability/renewal-management` (stage 1): it concerns customer renewals, which this capability does not advise on (guarantee 11; Legal 8).

## Links

- Capability entry: [`../capabilities/renewal-and-exit-advice.md`](../capabilities/renewal-and-exit-advice.md)
- Specification: [`../specifications/renewal-and-exit-advice.feature`](../specifications/renewal-and-exit-advice.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?" and "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Vendor advice" line is Open). The row "exit and data-return terms with a team's vendor" joins Vendor management advice and Contract support (both ways); no cross-domain contract is written for it yet.

## Open questions

Question 6 is for the steward (the answer would change a stage or a specification outcome); questions 1, 5 and 11 are settled; the rest are parked.

1. Settled (decisions-steward-survey.md, Legal 8): advice on a customer contract renewal sits in Contract support, by widening contract obligation advice; this capability stays with vendors (guarantee 11). Whether stage 2 also `uses` `bss:capability/contract-obligation-advice` for a customer contract is for the graph (entry, open question 1).
2. What the advice is prepared from, and how performance, spend and contract terms reach Vendor management advice (entry, open question 2).
3. No context-map row carries this advice from Vendor management advice to a Product Team: the subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The advice travels on the row "sourcing and vendor advice", which names another subdomain, and the team's request travels against a one-way row (entry, open question 3).
4. The only row joining Vendor management advice and Contract support carries exit and data-return terms; whether the advice or the team's decision passes on it is not recorded (entry, open question 4).
5. Settled for this capability (fourth open register bss4-022, resting on P-13 and bss3-022): no security re-check is a precondition of the advice or of the team's renewal decision. When a renewal needs a re-check is P-13's, held in Security policy & risk; a re-check result, where one exists, is an input this advice explains (entry, open question 5).
6. Whether this advice waits for contract obligation advice or runs beside it (entry, open question 7). Would order stage 2.
7. What the approval covers and what follows a refusal (entry, open question 8).
8. Which teams may ask, including the Management Team for the vendors it holds (entry, open question 6). Settled for Business Support's own training providers (People Enablement 8 and 9).
9. Whether a vendor can be an individual; if so, inputs and outputs are personal data (entry, open question 11).
10. The record of the advice and the service level (entry, open question 10).
11. Settled: the not-ready warning goes 30 days before the stated notice date, and again 7 days before if the advice is still not ready (guarantee 7; P-06, bss3-054). Also settled (fourth open register bss4-040): where the team states a notice date fewer than 30 days away, the first warning goes at once; where it is 7 days away or less, a single warning goes at once (guarantee 7; entry, open question 12).
12. Settled: who decides in the team. The Team purchasing coordinator renews on unchanged terms within budget and limit; renegotiation, exit and the exit plan are the team's consensus (R-37, pt3-077). The advice is a conditional input to that decision, never a precondition of an order (pt3-030); guarantees 3 and 5 stand unchanged.
13. Question 5 in part: The Board set when a renewal needs a security re-check (P-13, bss3-060: only if what the vendor receives or reaches changed, 24 months passed, or an incident occurred). This advice explains a re-check result where one exists and never makes the team's decision wait on it. The former vendor-check code is dropped from this contract and its tool design (fourth open register bss4-022); the steward marks it retired once no other file cites it (fifth open register bss5-014).
