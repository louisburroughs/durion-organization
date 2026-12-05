---
id: mgmt:catalog/capability/supplier-risk-and-exit-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/supplier-risk-and-exit-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Who runs workplace technology and buys for the corporation?")
  - ontologies/management/domain-models/context-map.md (Technical Team and Procurement; Business Support Team and Procurement; Product Teams and Procurement; Product Teams and Shared services management; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on, stage 2; Exiting or replacing a critical vendor, stages 1 and 4; and the journeys listed under "Used by")
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis "map"; roles and journeys; none agreed)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/contract/enterprise-risk-register
  - tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on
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

Candidates from the graph; none is agreed.

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`; planning of the mandatory cross-team change an exit requires); Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on replacement vendors).
- In *Exiting or replacing a critical vendor*, stage 1, the Vendor relationship advisor (`bss:role/vendor-relationship-advisor`, Business Support Team) works beside the Corporate buyer through Vendor dependency advice (journey map).

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can assess dependency risk and draft exit plans; a role holder must accept each assessment and plan as accountable for continuity.

## Starts when

- In *Contracting a vendor every product depends on*, stage 2: the Technical Team has selected a vendor that every product will depend on (the journey's trigger), and its supplier risk is assessed beside sanctions and export screening and the vendor security requirements.
- In *Exiting or replacing a critical vendor*: a supplier risk review, a vendor failure, a change of price or terms, or the vendor's announcement of an end of service (the journey's trigger).
- In the other journeys under "Used by": when inputs on critical suppliers are gathered, when supplier risk is updated or reported, or when a forcing change is recognised.

## Ends when

The Corporate buyer has accepted a supplier risk assessment for the vendor and, where one is prepared, an exit plan (graph description and mode reason). Carrying out an exit is not part of it: the decision to exit, the evaluation of replacements, the migration of every team and the ending of the contract are other stages of *Exiting or replacing a critical vendor*. Whether an assessment stays current or is repeated at a set interval is open.

## Exceptions

Settled by a recorded decision:

- The vendor is a Product Team's own. Its risk is not assessed here and no exit is planned here: Product Teams manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).
- A replacement for a vendor every product depends on is to be chosen. It is not chosen here: the Technical Team keeps selecting the vendor (Management domain map, Decisions from review).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not accepted the assessment or the plan, or declines it: neither stands.

Following from a recorded gap (not a decision):

- An exit plan is taken as the decision to exit. It is not one: who decides to exit a shared vendor is not set (gap, *Exiting or replacing a critical vendor*, stage 4).

Not settled; each is an open question:

- Whether an accepted assessment is a condition of drafting or signing the contract with a newly selected vendor.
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

[`../contracts/supplier-risk-and-exit-planning.md`](../contracts/supplier-risk-and-exit-planning.md) (draft). No cross-domain contract was written: no context-map row carries supplier risk from Procurement to Enterprise risk, or a request for replacement vendors from Procurement to the Technical Team.

## Open questions

1. Whether an accepted supplier risk assessment is a condition of contracting a newly selected shared vendor. Stage 2 of *Contracting a vendor every product depends on* places the assessment before drafting; no source says drafting or signature waits for it.
2. Who decides to exit a shared vendor (recorded gap, *Exiting or replacing a critical vendor*, stage 4). Until it is set, an accepted exit plan is preparation only.
3. What makes a vendor one the corporation or every product "depends on", and who determines it (the same question as shared vendor contract ownership, open question 2). For a corporate vendor, nothing says which vendors are assessed.
4. What the risk of losing a vendor is measured against, how often an assessment is repeated, and what an exit plan must hold: nothing is recorded.
5. No context-map row carries supplier risk from Procurement to Enterprise risk; the graph has it as an edge and the enterprise risk register's contract stops on `mgmt.undecided.risk-report-link-not-agreed`.
6. No context-map row carries a request to evaluate replacement vendors from Procurement to the Technical Team's Component sourcing; the existing row runs the other way ("Selection of vendors every product depends on", into the Management Team).
7. Whether the Corporate buyer alone accepts an assessment and a plan for a vendor every product depends on, or the Chief technology officer's technical judgement binds. The mode reason names "a role holder"; the roles are candidates.
8. How this capability, shared vendor contract ownership and corporate vendor management divide the work on one vendor (shared vendor contract ownership, open question 8).
9. How Durion's data comes back or is destroyed at exit: no Procurement-side capability exists (gap, *Managing a corporate vendor from selection to exit*, stage 5). Whether an exit plan must cover it is not recorded.
10. Whether Product Teams are told of a shared vendor's risk assessment or exit plan before a mandatory cross-team change is announced. The context-map row to Product Teams from Procurement carries contracts only.
11. Whether any law requires a risk assessment or an exit plan for a vendor (for example for a vendor that holds customers' personal data or payment data). No source is in the RAG; listed as evidence needed (US federal and the states involved, which are not listed; Canada).
12. "Supplier" and "vendor" are used for the same parties (Management glossary, "Vendor").
