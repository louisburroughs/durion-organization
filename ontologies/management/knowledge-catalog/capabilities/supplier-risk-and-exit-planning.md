---
id: mgmt:catalog/capability/supplier-risk-and-exit-planning
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/supplier-risk-and-exit-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Who runs workplace technology and buys for the corporation?")
  - ontologies/management/domain-models/context-map.md (Technical Team and Procurement; Business Support Team and Procurement; Product Teams and Procurement; Product Teams and Shared services management; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on, stage 2; Exiting or replacing a critical vendor, stages 1 and 4; and the journeys listed under "Used by")
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/enterprise-risk-register
  - tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-060)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-072)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-071)
---

# Supplier risk and exit planning

Assesses the risk of losing a vendor the corporation or every product depends on, and prepares how Durion would leave or replace it.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: Procurement holds the contract and owns the relationship with a vendor every product depends on, "including supplier risk and exit planning"; the Technical Team keeps selecting the vendor and Business Support's Legal drafts (Management domain map, Decisions from review).

What sits elsewhere, by the graph edges of the capability and the same decision:

- The enterprise risk register and the continuity plan, where supplier risk goes: Enterprise risk (Risk & Compliance).
- The evaluation and selection of a replacement for a vendor every product depends on: Component sourcing (build or buy), Technical Team.
- The running of the mandatory cross-team change an exit requires: Shared services management (same domain).
- Holding the contract and ending it: shared vendor contract ownership and corporate vendor management (Procurement), with Business Support's Legal.

## Roles

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`; planning of the mandatory cross-team change an exit requires); Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on replacement vendors).
- In *Exiting or replacing a critical vendor*, stage 1, the Vendor relationship advisor (`bss:role/vendor-relationship-advisor`, Business Support Team) works beside the Corporate buyer through Vendor dependency advice (journey map).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can assess dependency risk and draft exit plans; a role holder must accept each assessment and plan as accountable for continuity.

Decided (decisions-steward-survey.md, Shared Operations 5): for a vendor every product depends on, Procurement prepares the risk assessment and the exit plan and the CTO must agree; the risk is accepted only within the risk appetite; the Management Team decides an exit by consensus, after Enterprise risk has checked the continuity plan. The supplier risk check runs while vendors are assessed and is a condition of signature (Shared Operations 6).

## Starts when

- In *Contracting a vendor every product depends on*, stage 2: the Technical Team has selected a vendor that every product will depend on (the journey's trigger), and its supplier risk is assessed beside sanctions and export screening and the vendor security requirements.
- In *Exiting or replacing a critical vendor*: a supplier risk review, a vendor failure, a change of price or terms, or the vendor's announcement of an end of service (the journey's trigger).
- In the other journeys under "Used by": when inputs on critical suppliers are gathered, when supplier risk is updated or reported, or when a forcing change is recognised.

## Ends when

The Corporate buyer has accepted a supplier risk assessment for the vendor and, where one is prepared, an exit plan, with the CTO's agreement for a vendor every product depends on (graph description and mode reason; Shared Operations 5). Carrying out an exit is not part of it: the decision to exit (the Management Team's, by consensus), the evaluation of replacements, the migration of every team and the ending of the contract are other stages of *Exiting or replacing a critical vendor*. Whether an assessment stays current or is repeated at a set interval is open.

## Exceptions

Settled by a recorded decision:

- The vendor is a Product Team's own. Its risk is not assessed here and no exit is planned here: Product Teams manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2). A team's own vendor contract, within its limits, needs no supplier risk result from Procurement. On request, Procurement Advisory (Business Support) gives the team supplier-risk guidance and a checklist; the team makes and keeps its own result, and nobody outside the team approves it. The risk of a team's vendor reaches Enterprise risk through the team's own risk report (open point 2, decided 9 December 2026).
- A replacement for a vendor every product depends on is to be chosen (conflict 22; open point 4). The Technical Team recommends it and its choice binds on technical fit. Procurement confirms that the vendor checks (this supplier risk assessment and exit plan) are met and contracts with the vendor: it holds the contract and signs, and Legal drafts. Procurement's confirmation is of the checks, not of the Technical Team's choice. A vendor every product depends on that fails the supplier risk assessment, the exit plan or the vendor security and privacy check returns to the Technical Team with the failed check and why; nothing is contracted meanwhile. The Technical Team's recommendation does not fall automatically: it stands as "returned: checks failed" until `tech:capability/build-or-buy-evaluation` either confirms the same vendor once the failure is remedied or approves a changed recommendation, which comes back on the existing selection row and restarts the checks. A failed check, or terms not agreed (see the next point), are the only reasons for a return; Procurement may suggest another vendor only as a candidate for the Technical Team's evaluation, never as a return. This applies only to a vendor every product depends on, not to a Product Team's own vendor (leftover L4, 9 December 2026).
- A vendor every product depends on passes the checks but will not sign on acceptable terms (decided 9 December 2026, mgmt-055 and mgmt-060): this is not a failed check. Procurement records "returned: terms not agreed" with the operation `record-vendor-return` (the same operation records a return for a failed check); no new event and no new Technical Team operation is added. The return goes to the Technical Team on the same existing row as a failed check, and is received by the re-recommendation path of `tech:capability/shared-vendor-selection`; the earlier recommendation stands as "returned" until `build-or-buy-evaluation` confirms or changes it. Nothing is contracted meanwhile.
- For a vendor contract, supplier risk is among the results Procurement records and Signature routing checks only that the results that apply to that route are on record, without judging them; Legal does not judge it, and Enterprise risk does not assess individual vendors (conflict 12). The supplier risk condition covers the corporation's own purchases and the vendors every product depends on, and its result is produced here (open point 2).

- For a vendor every product depends on, the CTO does not agree with the assessment or the plan: it does not stand (Shared Operations 5).
- The assessed risk is above the risk appetite: it is not accepted (Shared Operations 5).
- An exit plan is taken as the decision to exit. It is not one: the Management Team decides an exit by consensus, after Enterprise risk has checked the continuity plan (Shared Operations 5).
- The contract with a newly selected vendor is to be signed and no supplier risk assessment has been accepted: it is not signed; the check is a condition of signature, and a failed check returns the matter to the Technical Team for a vendor every product depends on, to selection for the corporation's own purchase (Shared Operations 6; leftover L4).
- Findings on a shared component's vendor are fed into the Technical Team's recommended component watch (`tech:capability/recommended-component-watch`), whose finding triggers Build-or-buy evaluation, where a changed recommendation is approved (Technical decisions, Architecture & Standards 13).
- In an exit plan for replacing a vendor every product depends on, the new contract is signed before any switch-over, and the old one ends only when every product has switched or has an agreed fallback; each team approves its own release by consensus (Architecture & Standards 15).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not accepted the assessment or the plan, or declines it: neither stands.

Not settled; each is an open question:

- What makes a vendor one the corporation or every product "depends on".
- What the risk is measured against, and what an exit plan must hold.
- The vendor fails suddenly, before any plan exists (the journey leads to an emergency declaration in Risk & Compliance).
- How Durion's data comes back or is destroyed at exit.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): points 1 and 2.
- The decision that Procurement holds the contract and owns the relationship with a vendor every product depends on, including supplier risk and exit planning (Management domain map, Decisions from review). Recorded there, with no catalog entry of its own (the same gap as shared vendor contract ownership, open question 1).
- The decision that the Technical Team keeps selecting such a vendor (same row; cross-domain contract `tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on`).
- No rule on supplier risk itself is recorded: no criteria, no review interval, no content of an exit plan. None can be linked.

## Used by

- `mgmt:journey/shared-vendor-contracting` (*Contracting a vendor every product depends on*), stage 2, "Screening, security and supplier risk".
- Management journey map: *Exiting or replacing a critical vendor*, stage 1 "Assessment of supplier risk" and stage 4 "Decision to exit"; and the stages "Gathering of inputs on critical people, systems, suppliers and cash", "Update of supplier risk" and "Recognition of the forcing change" of three further journeys.
- Per the other teams' journey maps: Business Support, "Separation from vendors every product depends on" (stage 2); Product Team, "Report of supplier risk" (stage 5); Technical Team, "Recognition that the vendor must be replaced" (stage 1).

## Specification

[`../specifications/supplier-risk-and-exit-planning.feature`](../specifications/supplier-risk-and-exit-planning.feature)

## Contract

[`../contracts/supplier-risk-and-exit-planning.md`](../contracts/supplier-risk-and-exit-planning.md) (draft). No cross-domain contract was written: the accepted assessment goes to Enterprise risk on the Enterprise risk and Procurement row (open question 5), with no cross-domain contract yet; no row carries a request for replacement vendors to the Technical Team (a return on a failed check or terms not agreed has its own row).

## Open questions

1. **A condition of contracting.** Decided (Shared Operations 6): the supplier risk check runs while vendors are assessed and is a condition of signature; a failed check returns to selection (for a vendor every product depends on, to the Technical Team, with the failed check and why: leftover L4).
2. **Who decides to exit a shared vendor.** Decided (Shared Operations 5): the Management Team, by consensus, after Enterprise risk has checked the continuity plan against that vendor. An accepted exit plan is preparation only until then. The risk appetite and the continuity check reach Procurement on the existing Enterprise risk to Procurement row (Management context map, row 102); the appetite is the one Governance has set and the board has approved, applied in Enterprise risk's assessment, and Enterprise risk does not originate it (mgmt-071, 9 December 2026). In `mgmt:journey/supplier-exit`, stage 4 "Decision to exit" uses `mgmt:capability/consensus-decision-making`; no edge is drawn between that capability and this one, because `mandatory-cross-team-change-coordination` already requires consensus decision-making (mgmt-072, 9 December 2026).
3. What makes a vendor one the corporation or every product "depends on", and who determines it (the same question as shared vendor contract ownership, open question 2). For a corporate vendor, nothing says which vendors are assessed.
4. What the risk of losing a vendor is measured against, how often an assessment is repeated, and what an exit plan must hold: nothing is recorded.
5. *Settled (second confirmation cycle, 10 December 2026; R3-2 row 65, Q-083):* the accepted supplier risk assessment goes to Enterprise risk on the row Enterprise risk and Procurement; `mgmt.undecided.risk-report-link-not-agreed` is retired and this capability no longer raises it.
6. No context-map row carries a request to evaluate replacement vendors from Procurement to the Technical Team's Component sourcing; the existing row runs the other way ("Selection of vendors every product depends on", into the Management Team).
7. **The CTO's part.** Decided (Shared Operations 5): for a vendor every product depends on, the CTO must agree to the assessment and the exit plan. For a corporate vendor no decision requires it.
8. How this capability, shared vendor contract ownership and corporate vendor management divide the work on one vendor (shared vendor contract ownership, open question 8).
9. How Durion's data comes back or is destroyed at exit: no Procurement-side capability exists (gap, *Managing a corporate vendor from selection to exit*, stage 5). Whether an exit plan must cover it is not recorded.
10. Whether Product Teams are told of a shared vendor's risk assessment or exit plan before a mandatory cross-team change is announced. The context-map row to Product Teams from Procurement carries contracts only.
11. Whether any law requires a risk assessment or an exit plan for a vendor (for example for a vendor that holds customers' personal data or payment data). No source is in the RAG; listed as evidence needed (US federal and the states involved, which are not listed; Canada).
12. "Supplier" and "vendor" are used for the same parties (Management glossary, "Vendor").
13. Decided (9 December 2026, mgmt-055 and mgmt-060): a vendor that passes the checks but will not sign on terms the corporation can accept is returned to the Technical Team as "returned: terms not agreed", recorded by `record-vendor-return`, on the same existing row as a failed check; it is never recorded as a failed check. Closed.
14. The vendor security and privacy check results reach Procurement as two links before the buying choice, from `bss:subdomain/security-policy-risk` (security check) and `bss:subdomain/privacy-data-protection` (privacy check), as advice and not an approval gate; they replace the one row from "Business Support Team" (mgmt-073, 9 December 2026). Supplier-risk and sanctions results stay as they are (Compliance).
