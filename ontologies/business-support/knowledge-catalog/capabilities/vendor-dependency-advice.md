---
id: bss:catalog/capability/vendor-dependency-advice
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/vendor-dependency-advice]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - pt:catalog/contract/team-vendor-exit-planning
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor dependency advice

Advising a Product Team on spotting the vendors its product cannot run without and on preparing for the loss of one: a fallback source, the return of its data and a planned way out. The advice is handed to the team; the team decides what to prepare and what to do, and the exit plan is the team's own.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: proposal` in the graph: the capability itself is a proposal, not taken from the domain map). It is written for the journey *Exiting or replacing a team vendor* (`pt:journey/team-vendor-exit`, stage 2). `bss:journey/vendor-dependency-preparation` was read for where the capability starts and what it draws on. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches. Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Vendor management advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/vendor-management`). The domain map gives the subdomain "Guidance on choosing vendors, on their performance and renewals, and on the security requirements vendors must meet"; it does not name dependency or exit preparation, which is why the graph marks the capability a proposal (Open questions, 1). (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to three other places:

- **Purchasing & outside services** (Product Team, Finance), "management of its own vendors; destination of the advice and the decision on what to prepare". Both teams' context maps carry one row, "sourcing and vendor advice", out to the team, and it names Sourcing & purchasing advice on the Business Support side; Vendor management advice has one row of its own to a Product Team for supplier-risk guidance and the checklist (open register bss-022: "Vendor management advice", on request, for a team's own vendor contract, out to the team, carried through this capability with Vendor security requirements guidance for the security part; the row is drawn in both context maps by the cartographer; the existing row "sourcing and vendor advice" is left as it is). The Product Team's contract for Team vendor exit planning takes this advice as an input over that row, "when the team asks for it".
- **Procurement** (Management Team, Shared Operations), "supplier risk and exit planning for vendors every product depends on". No context-map row joins Vendor management advice and Procurement (Open questions, 5).
- **Contract support** (Legal, Business Support), "drafting of the exit and data-return terms in the vendor contract". The Business Support context map's row "vendor contracts" joins Sourcing & purchasing advice and Contract support; no row joins Vendor management advice and Contract support (Open questions, 6).

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`).
- **Contributing:** Sourcing advisor (`bss:role/sourcing-advisor`), "Identification of fallback sources"; Vendor security liaison (`bss:role/vendor-security-liaison`), "Data-return and exit expectations from the security and privacy policies".
- **On the team's side, at stage 2 of the journey:** the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) and the Team finance steward (`pt:role/team-finance-steward`), with Team vendor exit planning. The stage names the Sourcing advisor on the Business Support side and not the Vendor relationship advisor (Open questions, 10).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can map critical vendors and draft fallback and exit plans; judging what a product cannot run without needs a person's review." Under this mode the advice is prepared by AI and reaches the team only after the accountable role has approved it. The approval is of the advice, never of the team's plan or decision. That is a proposal in the graph, not a decision.

The mode reason speaks of drafting "fallback and exit plans". The vendor exit plan itself stands in the team, on the Team purchasing coordinator's approval (`pt:catalog/contract/team-vendor-exit-planning`, guarantee 1). What this capability hands over is advice only; Team vendor exit planning drafts and approves the team's own dependency and exit plans (Product Team decisions-steward-survey.md, Finance 15).

## Starts when

A Product Team asks for advice on a vendor its product depends on. `bss:journey/vendor-dependency-preparation` gives the trigger: "A team takes on a vendor its product depends on, or reviews its dependencies".

In `pt:journey/team-vendor-exit` the trigger is later and harder: "A team vendor fails, announces the end of a service or model, or the team decides not to renew". The capability is used at stage 2, "Activation of the exit plan and choice of replacement", after notice of the failure or service end (stage 1). The graph's description is of preparing for a loss; what the advice covers once the loss has come is taken here only as far as that description reaches: a fallback source, the return of the team's data and a planned way out (Open questions, 3).

## Ends when

The team holds approved advice on the vendor dependency: which vendors its product cannot run without, as far as the team asked, and how to prepare for or meet the loss of one. The capability ends with advice handed to the team: never with an exit plan approved or activated, a replacement chosen or contracted, data returned, a notice given or a contract ended.

## Exceptions

Settled by a recorded source:

- **The team has not said which vendor, or which of its product's dependencies, it asks about.** Nothing is prepared; the team states it and asks again.
- **The team decides otherwise than the advice suggests.** What to prepare and what to do are the team's and stand as the team decides (graph: "the decision on what to prepare"; rule below). The Product Team's contract says the same from the other side: "Advice on dependency or exit never approves or refuses anything; the plan changes only on the Team purchasing coordinator's approval" (`pt:catalog/contract/team-vendor-exit-planning`, guarantee 4).
- **The vendor is one every product depends on.** Its contract and relationship are held in the Management Team's Procurement (Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"), and its supplier risk and exit planning sit there (graph; `pt:catalog/contract/team-vendor-exit-planning`, guarantee 3; `bss:journey/vendor-dependency-preparation`, stage 2, "Separation from vendors every product depends on"). This capability prepares no advice on a fallback or a way out for it. The supplier risk result for those vendors is produced in Procurement (`mgmt:capability/supplier-risk-and-exit-planning`; open-point decision 2, 9 December 2026). If such a vendor fails those checks, the selection returns to the Technical Team (Build-or-buy evaluation) with the failed check and why, and nothing is contracted meanwhile; that rule applies only to a vendor every product depends on, never to a team's own vendor, and this capability only points the team to the Technical Team and Procurement (leftovers decision L4).
- **The vendor is the team's own and the team asks about its supplier risk.** The supplier risk condition covers the corporation's own purchases and the vendors every product depends on; a Product Team's own vendor contract, within the team's limits, needs no Procurement result, and nobody outside the team approves the team's result. On request, this capability gives the team supplier-risk guidance and a checklist (as advice, optional); the team makes and keeps its own result. A team vendor's risk reaches Enterprise risk through the team's own risk report, not through this capability (OUTCOME.md, point 2).
- **The capability is asked to draft exit or data-return terms, to give notice or to end the contract.** It does not. Drafting sits in Contract support (graph); ending the contract and the transfer are Contract ending and transfer support (journey, stage 4).
- **The capability is asked to choose the replacement.** It does not; the choice is the team's, with Sourcing options advice and the Technical Team's Build-or-buy evaluation at the same stage.
- **Advice only.** Business Support hands over advice; the team's dependency assessment and exit plan are drafted and approved in Team vendor exit planning, and stage 5 of `bss:journey/vendor-dependency-preparation` ("Team decision on what to prepare") is the team's (Finance 15).
- **A vendor already failing.** Advice on the way out from a vendor already failing is Renewal and exit advice's (Finance 15); this capability's advice is on spotting dependencies and preparing for a loss.
- **Securing exit and data-return terms with the vendor.** At stage 4 of `bss:journey/vendor-dependency-preparation` that sits in Renewal and exit advice, with Contract support; this capability's advice at stages 1 and 3 feeds the team, not those terms (decisions-steward-survey.md, Procurement Advisory 8).
- **The vendor failure was a security or data incident** (`bss:journey/vendor-failure-advice`, stage 4). The advice draws on a summary of the incident's outcome and the notification decision, never on the incident record (Procurement Advisory 10; needs agreement from `bss-data-management-security`).

Not settled; each is an open question:

- What makes a vendor one the product "cannot run without", and who determines it (Open questions, 7).
- What the advice is prepared from, and how each fact reaches Vendor management advice (Open questions, 8).
- What the security and privacy policies expect on data return and exit (Open questions, 9).
- What follows when the Vendor relationship advisor does not accept the prepared advice (Open questions, 11).
- A request from a team that is not a Product Team (Open questions, 12).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; a team "manages its own vendors within its limits".
- [Buying for the corporation sits in Procurement and is paid through Payables](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, draft): Product Teams manage their own vendors; the corporation's vendors are managed in Procurement.
- [Legal advice from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (`bss:catalog/policy/legal-advice-from-third-party-expert-service`, draft): why this capability drafts no contract terms and reads no contract.

Not rule entries, but recorded: teams are not charged for the advice (domain map, Scope decisions, "Funding"); the contract and relationship with a vendor every product depends on are held in the Management Team's Procurement (Management domain map, Decisions from review).

No new rule is written with this entry. No recorded source states that a team must assess its vendor dependencies, hold a fallback source or keep an exit plan.

## Used by

- `pt:journey/team-vendor-exit`, stage 2, "Activation of the exit plan and choice of replacement"
- `pt:journey/team-vendor-review-and-renewal`, stage 2
- `bss:journey/vendor-dependency-preparation`, stages 1 and 3
- `bss:journey/vendor-failure-advice`, stage 4
- `bss:journey/vendor-security-assessment`, stage 4
- `mgmt:journey/supplier-exit`, stage 1

The first was examined for this draft; the third was read for where the capability starts.

## Specification

[`../specifications/vendor-dependency-advice.feature`](../specifications/vendor-dependency-advice.feature)

## Contract

[`../contracts/vendor-dependency-advice.md`](../contracts/vendor-dependency-advice.md) (draft). The advice crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Vendor advice" line is marked Open).

## Evidence

Nothing in the Business Support or Management RAG covers supplier concentration or exit planning, the return or deletion of data by a vendor when a contract ends, or the ending of a commercial contract, in any jurisdiction. This entry states no law. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada).

## Open questions

1. **Whether the capability exists.** It is `basis: proposal`: the domain map's wording for Vendor management advice does not name dependency, fallback or exit preparation. Until the steward agrees it, everything here is a proposal. Needs agreement from `pt-finance` (whose Team vendor exit planning does the assessing and planning) and `mgmt-shared-operations`.
2. **Settled: advice only.** Business Support hands over advice; Team vendor exit planning drafts and approves the team's own dependency and exit plans (Finance 15).
3. **Settled in part: the way out once the loss has come.** Renewal and exit advice covers a vendor already failing (Finance 15). The graph still uses this capability at stage 2 of `pt:journey/team-vendor-exit` and stage 4 of `bss:journey/vendor-failure-advice`, beside Renewal and exit advice; whether it leaves those stages is a graph change not made here.
4. **Settled: the row from Vendor management advice to a Product Team** (open register bss-022, confirmed 9 December 2026). One row, "Vendor management advice": supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team, carried through this capability (and `bss:capability/vendor-security-requirements-guidance` for the security part). The row "Sourcing & purchasing advice" is left as it is; the Product Team map's receiving row gets the same words (`pt:capability/team-vendor-management`, advice only; `pt-finance` stands aside). The cross-domain contract for the row is [`vendor-management-to-purchasing-outside-services-vendor-management-advice`](../contracts/vendor-management-to-purchasing-outside-services-vendor-management-advice.md) (second open register bss2-051). The rest of this capability's advice (a fallback source, the return of data, a planned way out) still travels on "sourcing and vendor advice".
5. **No context-map row joins Vendor management advice and Procurement (Management Team).** The graph relates the two; how a team, or this capability, learns that a vendor is one every product depends on is not recorded (the same question is open as `bss.undecided.shared-vendor-pointer-source` and `mgmt.undecided.shared-vendor-not-defined`). `mgmt:journey/supplier-exit` uses this capability at its stage 1, for a vendor the Management Team holds; whether the advice is given to Procurement at all is Open question 12. Needs agreement from `mgmt-shared-operations`.
6. **No context-map row joins Vendor management advice and Contract support.** Whether exit and data-return expectations pass to Contract support directly, or only through the team with its own contract request, is not recorded. Needs agreement from `bss-legal`.
7. **What "cannot run without" means.** No source says what makes a vendor critical to a product or who determines it; the graph's mode reason leaves the judgement to "a person's review". The Product Team's contract has the same question open ("What a dependency assessment tests"). The team's SRE and Key dependency tracking hold what the product's reliability depends on; no row carries it here.
8. **What the advice is prepared from.** No context-map row carries the team's vendor record, its contract or its dependency list to Vendor management advice, and "No inventory of each team's vendors is held outside the team" (`bss:journey/buying-rule-change-propagation`, stage 4, gap). Meanwhile the team states them itself.
9. **Data-return and exit expectations.** The Vendor security liaison contributes them "from the security and privacy policies". Which policy states them is not recorded; the context-map row "vendor security requirements" (Security policy & risk to Vendor management advice) carries the published vendor security requirements, and whether they include data return is not recorded. The advice may state a published requirement as published and may not set, change or waive one. Needs agreement from `bss-data-management-security`.
10. **The role at stage 2.** The journey names the Sourcing advisor (a contributing role) and not the Vendor relationship advisor (the accountable role) on the Business Support side.
11. **The approval.** What the Vendor relationship advisor's approval covers, and what follows a refusal beyond preparing the advice again, is not recorded. In `pt:journey/team-vendor-exit` the trigger is a failure; whether an approval before the advice reaches the team suits an urgent case is not recorded either.
12. **Which teams may ask.** The graph's description names a Product Team; `mgmt:journey/supplier-exit` uses the capability for a Management Team vendor. Needs agreement from `mgmt-shared-operations`.
13. **Personal data.** The advice names the kinds of data a vendor holds for the team, never the data. Where those kinds include personal data, what the advice may say about its return is for Privacy & data protection; and whether a vendor can be an individual is not recorded.
14. **Whether the advice is recorded, where and for how long** (Records management & retention); the service level (service catalog); the candidate role names.
