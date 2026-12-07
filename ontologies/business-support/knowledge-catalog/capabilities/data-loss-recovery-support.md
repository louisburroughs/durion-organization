---
id: bss:catalog/capability/data-loss-recovery-support
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/data-loss-recovery-support]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Data governance & stewardship and Privacy & data protection; Decisions from review, who owns customer data lost or corrupted inside a product without a security breach, and which Business Support subdomain helps)
  - ontologies/business-support/domain-models/context-map.md (section 4, Product Teams, Data governance & stewardship, "Help when customer data is lost or corrupted without a security breach")
  - ontologies/product-team/domain-models/context-map.md (Business Support Team, SRE, the same row)
  - ontologies/business-support/domain-models/journey-map.md (Preparing a team for the loss of a critical vendor, stage 4; Recovering from customer data loss without a security breach)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/vendor-dependency-advice
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
---

# Data loss recovery support

Helps a Product Team establish what customer data was lost or corrupted inside its product without a security breach, who owns it and what state it should be restored to, and helps prepare the account of actions taken that goes to the Management Team's Enterprise risk (graph description, candidate).

This entry is written for one journey: *Preparing a team for the loss of a critical vendor* (`bss:journey/vendor-dependency-preparation`, stage 4, "Securing of exit and data-return terms"). The graph uses the capability at that stage, beside Contract drafting, with the Data steward. **No source says what the capability does there**: its description, the domain map and the context-map row all concern customer data already lost or corrupted inside a product, not terms for getting data back from a vendor before any loss. This entry therefore describes the capability as the sources settle it, and leaves its part in this journey as the main open question (open question 1).

No customer data is stored in this ontology repository (`CLAUDE.md`, working agreements).

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team: "Also helping a Product Team when customer data is lost or corrupted without a security breach" (Business Support domain map). The decision from review: "**Data governance & stewardship** leads. **Privacy & data protection** joins when personal data is involved." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to the Product Team's SRE, "restoration of the data; ownership of the incident in its product" (context-map row "Help when customer data is lost or corrupted without a security breach", out to the team, in both teams' maps); to Security operations & incident response, "confirmation that no security incident lies behind the loss, or takeover if one does"; to Privacy & data protection, "participation in the work when personal data is involved, including the check of whether the loss triggers a notification duty"; to the Product Team's Customer support, "notice to the affected customers of what happened"; and to the Management Team's Enterprise risk, "destination of the Product Team's report of the actions taken".

## Roles

Candidates from the graph; none is agreed.

- Accountable: Data steward (`bss:role/data-steward`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), "Confirmation that no security incident lies behind the loss, or takeover if one does"; Privacy officer (`bss:role/privacy-officer`), "Participation when personal data is involved, including the notification-duty check".
- At this journey's stage 4, the Contract counsel (`bss:role/contract-counsel`) and the Vendor security liaison (`bss:role/vendor-security-liaison`) are named with the Data steward.

## How it is done

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "Each loss differs and needs a person working with the Product Team on ownership and restore state; AI helps reconstruct and draft." So no step runs without a person.

## Starts when

- As the sources settle it: a Product Team finds customer data lost or corrupted inside its product and asks for help (trigger of `bss:journey/non-breach-customer-data-loss`; context-map row).
- In this journey: stage 4, "Securing of exit and data-return terms". What starts the capability there is not recorded (open question 1).

## Ends when

- As the sources settle it: what was lost, whose it is and the state to restore it to are established with the Product Team, and the account of actions taken is prepared for the Product Team's report to the Management Team (graph description; decision from review).
- In this journey: not recorded (open question 1).

## Exceptions

Settled by a recorded source:

- **The Product Team owns the loss and restores the data.** Ownership of customer data lost inside a product sits with "the Product Team, with Business Support, reporting the actions taken back to the Management Team" (Business Support domain map, Decisions from review); restoration and ownership of the incident are the team's SRE's (graph edge). This capability helps; it restores nothing.
- **A security cause moves the case.** If a security incident lies behind the loss, Security operations & incident response takes over (graph edge; journey gap in `bss:journey/non-breach-customer-data-loss`, stage 2).
- **Privacy & data protection joins when personal data is involved**, including the check of whether the loss triggers a notification duty (decision from review; graph edge).
- **The report of actions taken is the Product Team's**; this capability helps prepare it (graph description and edge).
- **Customer data inside a product is recorded as the Product Team's** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 16). So "who owns it" for lost customer data is the Product Team whose product holds it, as recorded in Business data ownership assignment.

Not settled; each is an open question:

- What the capability does when securing data-return terms with a vendor before any loss (this journey).
- How the account of actions taken reaches Enterprise risk: no context-map row joins Data governance & stewardship and Enterprise risk.

## Rules it depends on

- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft): establishing what was lost draws on the data catalog and takes over no product ontology (*Proposed* reading).
- No other rule is written. The decisions from review on non-breach data loss are recorded in the domain map and not yet as a catalog policy.

## Used by

- `bss:journey/vendor-dependency-preparation`, stage 4, "Securing of exit and data-return terms", beside Contract drafting (`bss:capability/contract-drafting`). Its part there is open.
- Also, per the graphs and not covered by this entry: `bss:journey/non-breach-customer-data-loss` (2, 3 and 7), `pt:journey/customer-data-loss` (3), `mgmt:journey/customer-data-loss-risk-report` (1).

## Specification

[`../specifications/data-loss-recovery-support.feature`](../specifications/data-loss-recovery-support.feature)

## Contract

[`../contracts/data-loss-recovery-support.md`](../contracts/data-loss-recovery-support.md) (draft)

## Evidence

Nothing in the RAG covers a business's duties when customer data is lost or corrupted without a breach, or what a contract with a vendor must say about returning data, in the US (federal or the states involved, not listed) or in Canada. This entry states no law.

## Open questions

1. **Its part in this journey.** The graph places the capability at stage 4 of `bss:journey/vendor-dependency-preparation`, "Securing of exit and data-return terms". Its description covers recovery after a non-breach loss inside a product, not preparing data-return terms with a vendor. Either the stage should use another capability (for example a Data governance & stewardship capability on what data a vendor holds and who owns it, which the graph does not have), or this capability's description should be widened. A *Proposed* reading, not adopted here: at stage 4 the Data steward would help the team establish what customer data the vendor holds, who owns it and what state it should be returned in, for Contract drafting to put into the terms. Needs agreement from `bss-procurement-vendors` and `bss-legal`.
2. **The account to Enterprise risk.** The graph makes Enterprise risk the "destination of the Product Team's report"; no context-map row carries the account from Data governance & stewardship, and the Product Team's map has no row to Enterprise risk for it either. Whether the help ends with a draft handed to the team is *Proposed* here.
3. **"Who owns it"** for customer data. Decided (Data Management & Security 16): the Product Team (see Exceptions).
4. **What starts the help**: whether the team must ask, or whether every non-breach loss reported by a team reaches Data governance & stewardship. The context-map row is "Out to the team", a service.
5. **Who approves a restore** during a customer data loss (`pt.undecided.restore-approver-in-incident`, Product Team): outside this capability, but the state to restore it establishes feeds it.
6. **The notice to affected customers** sits in the Product Team's Customer support (graph edge); whether this capability helps draft it is not recorded.
7. **The record of the help**: what is kept, by whom, for how long.
