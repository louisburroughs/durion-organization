---
id: bss:catalog/capability/renewal-and-exit-advice
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/renewal-and-exit-advice]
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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-06, P-11, P-13, R-37, pt3-030)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-040)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-022)
---

# Renewal and exit advice

Advice on whether and how to renew, renegotiate or end a vendor relationship when its term or the team's need comes up for decision. The advice is handed to the team; the team decides, and the renewal, the renegotiation or the exit is the team's own.

It is written for the journey *Renewal, renegotiation or termination of a contract* (`bss:journey/contract-renewal-renegotiation-termination`, stage 2). `bss:journey/vendor-renewal-or-exit-advice` was read for where the capability starts and what it draws on. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Subdomain **Vendor management advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/vendor-management`). The domain map gives the subdomain "Guidance on choosing vendors, on their performance, renewals and exit (including exit and data-return terms), and on the security requirements vendors must meet. On request, supplier-risk guidance and a checklist for a team's own vendor contract; the team makes and keeps its own result". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to two other places:

- **Purchasing & outside services** (Product Team, Finance), "destination of the advice; the decision on renewal". Both teams' context maps carry one row, "sourcing and vendor advice", out to the team, and it names Sourcing & purchasing advice on the Business Support side. Vendor management advice has one row of its own to a Product Team, "Vendor management advice", but it carries supplier-risk guidance and the checklist only (open register bss-022; cross-domain contract `vendor-management-to-purchasing-outside-services-vendor-management-advice`, second open register bss2-051), not this advice (Open questions, 3).
- **Contract support** (Legal, Business Support), "drafting and negotiation of renewal or termination terms". The Business Support context map's row "vendor contracts" joins Sourcing & purchasing advice and Contract support (both ways); no row joins Vendor management advice and Contract support (Open questions, 4).

## Roles

- **Accountable:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`).
- **Contributing:** Sourcing advisor (`bss:role/sourcing-advisor`), "Comparison with alternative sources at renewal"; Vendor security liaison (`bss:role/vendor-security-liaison`), "Re-check of the vendor against current security requirements before renewal".
- **On the team's side:** the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), named at stage 1 of the journey with Team vendor management and at stage 4 ("Team decision") of `bss:journey/vendor-renewal-or-exit-advice`.
- **Beside it at stage 2:** the Contract counsel (`bss:role/contract-counsel`), with Contract obligation advice.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can analyse terms, spend and options, but renegotiating or ending a relationship carries commercial and contractual consequences a role should check." Under this mode the advice is prepared by AI and reaches the team only after the accountable role has approved it. The approval is of the advice, never of the team's decision. That is a proposal in the graph, not a decision. Secondary mode **deterministic** (second open register bss2-052): the warning to the team that the advice is not ready before its notice date is sent by rule, with no approval before it, and reviewed by the Vendor relationship advisor after it is sent; it carries no advice.

## Starts when

A vendor relationship comes up for decision and the team asks for advice. The journey gives the trigger: "A contract's term, a renewal date or a team's changed need brings a contract up for decision"; `bss:journey/vendor-renewal-or-exit-advice` gives "A vendor term approaches its end, or the team's need for the vendor changes". In `bss:journey/contract-renewal-renegotiation-termination` that is stage 2, "Advice on whether and how to renew, renegotiate or end", after stage 1, "Notice of the upcoming decision" (the team's own Team vendor management, among others).

## Ends when

The team holds approved advice on whether and how to renew, renegotiate or end the vendor relationship, and makes its own decision with it. The capability ends with advice handed to the team: never with a relationship renewed, renegotiated or ended, a notice given, terms drafted or negotiated, or a contract signed.

## Exceptions

Settled by a recorded source:

- **The team has not said which vendor relationship is up for decision or what brings it up.** Nothing is prepared; the team states both and asks again.
- **The team decides otherwise than the advice suggests.** The decision is the team's and stands as the team decides: a team "manages its own vendors within its limits" (domain map, Procurement Advisory; rule below). The Product Team's contract for Team vendor management says the same from the other side: "Advice about a vendor never approves or refuses anything" (guarantee 4).
- **The capability is asked to decide, to give notice, or to draft, negotiate or sign terms.** It does not. The decision is the team's; drafting and negotiation of renewal or termination terms sit in Contract support (graph; domain map, Legal); signature is under the delegated authority or the Management Team's (domain map, Contract support).
- **The advice is not ready before the team's notice date.** The team is warned, before the date passes, that the advice is not ready; advice the Vendor relationship advisor has not approved is not released (decisions-steward-survey.md, Procurement Advisory 3). The warning is sent deterministically, with no approval before it goes, and the Vendor relationship advisor reviews it after it is sent; the approval before release of the advice itself is unchanged (second open register bss2-052). The warning goes 30 days before the notice date the team stated, and again 7 days before if the advice is still not ready (The Board, third open register P-06, bss3-054 value 1, 10 December 2026; internal practice, not checked against outside evidence). Where the team states a notice date fewer than 30 days away, the first warning goes at once; where it is 7 days away or less, a single warning goes at once (fourth open register bss4-040, 11 December 2026; Open questions, 12).
- **Exit and data-return terms with a vendor.** At stage 4 of `bss:journey/vendor-dependency-preparation`, securing exit and data-return terms sits here, with Legal's Contract support (Procurement Advisory 8). This capability advises on the terms; Contract support drafts and negotiates them. Data loss recovery support no longer takes part in that stage. The stage was examined for the contract and specification in the open-register apply (bss-051): guarantee 10 and one scenario state it.
- **The vendor failure was a security or data incident** (`bss:journey/vendor-failure-advice`, stage 4). The advice draws on a summary of the incident's outcome and the notification decision, never on the incident record (Procurement Advisory 10; needs agreement from `bss-data-management-security`).
- **A vendor already failing.** Renewal and exit advice covers a vendor that is already failing, not only a vendor still to be bought; the team's own dependency and exit plans are drafted and approved in Team vendor exit planning (Purchasing & outside services), and Business Support hands over advice only (Product Team decisions-steward-survey.md, Finance 15; confirmed as the reading of the decision, open register bss-086).
- **Business Support's own outside training provider.** At stage 6 of `bss:journey/external-training-programme-adoption` the provider is reviewed in People Enablement's Training provider review, held by the People-practice trainer, who decides fit and buys from the Business Support Team's agreed budget; this capability helps on request (People Enablement 8 and 9).
- **A security re-check of the vendor.** No re-check is a precondition of the advice or of the team's renewal decision. When a renewal needs one is P-13's (third open register, bss3-060), held in Security policy & risk; a re-check result, where one exists, is an input this advice explains (fourth open register bss4-022; Open questions, 5).
- **A customer contract that comes up for decision.** Advice on a customer contract renewal sits in Contract support, by widening contract obligation advice to customer renewals; this capability stays with vendors, and the team is pointed to Contract support (decisions-steward-survey.md, Legal 8; contract guarantee 11).
- **The advice touches what the signed contract obliges** (notice, renewal or termination terms). A reading of the contract is Contract obligation advice, in Contract support, given by the third-party expert service and approved by the Contract counsel (policy `legal-advice-from-third-party-expert-service`; that capability's contract, guarantee 2). This capability gives no reading of its own.

Not settled; each is an open question:

- What the advice is prepared from, and how each fact reaches Vendor management advice (Open questions, 2).
- A request from a team that is not a Product Team, including the Management Team's own vendors (Open questions, 6).
- What follows when the Vendor relationship advisor does not accept the prepared advice, beyond preparing it again (Open questions, 8).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; a team "manages its own vendors within its limits".
- [Legal advice from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (`bss:catalog/policy/legal-advice-from-third-party-expert-service`, draft): why this capability gives no reading of the contract.

Not rule entries, but recorded: teams are not charged for the advice (domain map, Scope decisions, "Funding"); contracts within delegated limits are signed under that authority and those above go to the Management Team (domain map, Contract support).

No new rule is written with this entry. No recorded source states when a team must renew, renegotiate or end a vendor relationship, or what it must weigh.

## Used by

- `bss:journey/contract-renewal-renegotiation-termination`, stage 2, "Advice on whether and how to renew, renegotiate or end"
- `bss:journey/vendor-renewal-or-exit-advice`, stage 3
- `bss:journey/vendor-failure-advice`, stage 4
- `bss:journey/buying-rule-change-propagation`, stage 4
- `bss:journey/recruiting-partner-performance-cycle`, stage 3
- `bss:journey/recruiting-partner-exit`, stage 1
- `bss:journey/external-training-programme-adoption`, stage 6
- `bss:journey/vendor-dependency-preparation`, stage 4 (exit and data-return terms; Procurement Advisory 8)
- `pt:journey/team-vendor-exit`, stage 2

The first was examined for this draft; the second was read for where the capability starts.

## Specification

[`../specifications/renewal-and-exit-advice.feature`](../specifications/renewal-and-exit-advice.feature)

## Contract

[`../contracts/renewal-and-exit-advice.md`](../contracts/renewal-and-exit-advice.md) (draft). The advice crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Vendor advice" line is marked Open).

## Evidence

Nothing in the Business Support or Management RAG covers the renewal or ending of a commercial contract (automatic renewal, notice of non-renewal, termination), in any jurisdiction. This entry states no law. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada).

## Open questions

1. **Settled: customer contracts** (decisions-steward-survey.md, Legal 8). Advice on a customer contract renewal sits in Contract support, by widening contract obligation advice; this capability stays with vendors. The graph no longer records a gap at the journey's stage 2, whose roles include the Contract counsel; whether stage 2 also `uses` `bss:capability/contract-obligation-advice` for a customer contract is listed for the Business Support steward (`bss-legal`'s capability).
2. **What the advice is prepared from.** `bss:journey/vendor-renewal-or-exit-advice` gathers "performance, spend and security standing" (stage 1) and reviews alternatives (stage 2); the graph's mode reason names "terms, spend and options". No context-map row carries the team's vendor record, its spend or its contract to Vendor management advice, and "No inventory of each team's vendors is held outside the team" (`bss:journey/buying-rule-change-propagation`, stage 4, gap). Meanwhile the team states them itself.
3. **No context-map row carries this advice from Vendor management advice to a Product Team.** The subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The row "sourcing and vendor advice" names Sourcing & purchasing advice only (that cross-domain contract, open question 2). Needs agreement from `pt-finance`.
4. **No context-map row joins Vendor management advice and Contract support.** The graph relates this capability to Contract support; the row "vendor contracts" names Sourcing & purchasing advice. Whether the advice, or the team's decision, passes to Contract support directly or only through the team with its own contract request is not recorded. Needs agreement from `bss-legal`.
5. **Settled: security re-check before renewal** (fourth open register bss4-022, resting on P-13 and bss3-022). The Vendor security liaison contributes a "Re-check of the vendor against current security requirements before renewal". It is not a precondition of the advice or of the renewal; the former vendor-check code is no longer cited by this capability (retired, fifth open register bss5-014). The Board has since set when a renewal needs a re-check, as policy content held in Security policy & risk: only if what the vendor receives or reaches changed, 24 months passed, or an incident occurred (third open register P-13, bss3-060); and which checks must be on record before a team signs its own vendor contract (P-11, bss3-058, Legal's). Neither makes this advice wait: the re-check result, where one is done, is an input the advice explains. Carrying P-13 into the vendor check and its code is for `bss-data-management-security`.
6. **Which teams may ask.** The domain map scopes the advice to Product Teams; stage 1 of the journey also names the Management Team's Renewal and licence tracking and the Corporate buyer, and other journeys use the capability for Business Support's own vendors. Settled for Business Support's own training providers: the People-practice trainer may ask (People Enablement 8 and 9). Otherwise needs agreement from `mgmt-shared-operations`.
7. **Stage 2 holds this capability and Contract obligation advice together.** No source says whether they run together or in an order, or whether this advice waits for the reading of the contract.
8. **The approval.** What the Vendor relationship advisor's approval covers, and what follows a refusal beyond preparing the advice again, is not recorded.
9. **Settled: who decides in the team.** The Team purchasing coordinator renews on unchanged terms within budget and limit; renegotiation, exit and the exit plan are decided by the team's consensus (The Board, third open register R-37, pt3-077, 10 December 2026). The advice is a conditional input to that decision, never a precondition of an order (pt3-030). It does not change this capability: the advice goes to the team either way. Recording the decision (`record-vendor-renewal-decision`) is the Product Team's (`pt-finance`).
10. **Whether the advice is recorded, where and for how long** (Records management & retention); the service level (service catalog); the candidate role names.
11. **Partly settled: whether a vendor can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes inputs and outputs here personal data.
12. **Settled: a notice date fewer than 30 days away when the team states it** (fourth open register bss4-040, by consent, 11 December 2026). The first warning goes at once; the second still goes 7 days before the date; where the date is 7 days away or less, one warning goes at once. It applies P-06's two dates and sets no new period.
