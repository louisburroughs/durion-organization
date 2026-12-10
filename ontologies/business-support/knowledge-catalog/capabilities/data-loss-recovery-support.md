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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4)
---

# Data loss recovery support

Helps a Product Team establish what customer data was lost or corrupted inside its product without a security breach, who owns it and what state it should be restored to, and helps prepare the account of actions taken that goes to the Management Team's Enterprise risk (graph description, candidate).

This entry was first written for *Preparing a team for the loss of a critical vendor* (`bss:journey/vendor-dependency-preparation`, stage 4, "Securing of exit and data-return terms"). It was decided on 7 December 2026 (Business Support decisions from the steward survey, Procurement Advisory 8) that exit and data-return terms at that stage sit in Vendor management advice (renewal and exit advice) with Legal's Contract support, and that **data loss recovery support leaves the stage**. The entry now describes the capability as the sources settle it: help after customer data is lost or corrupted inside a product without a security breach.

No customer data is stored in this ontology repository (`CLAUDE.md`, working agreements).

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team: "Also helping a Product Team when customer data is lost or corrupted without a security breach" (Business Support domain map). The decision from review: "**Data governance & stewardship** leads. **Privacy & data protection** joins when personal data is involved." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to the Product Team's SRE, "restoration of the data; ownership of the incident in its product" (context-map row "Help when customer data is lost or corrupted without a security breach", out to the team, in both teams' maps); to Security operations & incident response, "confirmation that no security incident lies behind the loss, or takeover if one does"; to Privacy & data protection, "participation in the work when personal data is involved, including the check of whether the loss triggers a notification duty"; to the Product Team's Customer support, "notice to the affected customers of what happened"; and to the Management Team's Enterprise risk, "destination of the Product Team's report of the actions taken".

## Roles

Candidates from the graph; none is agreed.

- Accountable: Data steward (`bss:role/data-steward`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), "Confirmation that no security incident lies behind the loss, or takeover if one does"; Privacy officer (`bss:role/privacy-officer`), "Participation when personal data is involved, including the notification-duty check".

## How it is done

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "Each loss differs and needs a person working with the Product Team on ownership and restore state; AI helps reconstruct and draft." So no step runs without a person.

## Starts when

- A Product Team finds customer data lost or corrupted inside its product and asks for help (trigger of `bss:journey/non-breach-customer-data-loss`; context-map row). Establishing what was affected may start before the cause is confirmed (Management steward survey, Risk & Compliance 4).

## Ends when

- What was lost, whose it is and the state to restore it to are established with the Product Team, and the account of actions taken is prepared for the Product Team's report to the Management Team (graph description; decision from review).

## Exceptions

Settled by a recorded source:

- **The Product Team owns the loss and restores the data.** Ownership of customer data lost inside a product sits with "the Product Team, with Business Support, reporting the actions taken back to the Management Team" (Business Support domain map, Decisions from review); restoration and ownership of the incident are the team's SRE's (graph edge). This capability helps; it restores nothing.
- **A security cause moves the case.** If a security incident lies behind the loss, Security operations & incident response takes over (graph edge; journey gap in `bss:journey/non-breach-customer-data-loss`, stage 2). A first report already sent stands; it is not withdrawn because the case moved (third open register, pt3-047 `data-loss-security-cause-handling`, retired with this rule; agreed by `pt-product-development`, `mgmt-risk-compliance` and this domain). Breach notification triggers then pass to Privacy & data protection under Security incident response's guarantee 3.
- **Privacy & data protection joins when personal data is involved**, including the check of whether the loss triggers a notification duty (decision from review; graph edge).
- **The report of actions taken is the Product Team's**; this capability helps prepare it (graph description and edge).
- **Customer data inside a product is recorded as the Product Team's** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 16). So "who owns it" for lost customer data is the Product Team whose product holds it, as recorded in Business data ownership assignment.
- **The duty-to-notify check comes before customers are told** (Management steward survey, Risk & Compliance 4): where personal data is involved, Privacy & data protection's check of whether the loss triggers a notification duty runs before the Product Team tells its customers. A security cause found later passes the case to the security incident journey, and Enterprise risk is still told. The Product Team sends Enterprise risk a first report as soon as the loss is known and a final report at the end.
- **Not part of vendor dependency preparation** (Business Support steward survey, Procurement Advisory 8): exit and data-return terms with a vendor sit in Vendor management advice with Contract support, not here.

Not settled; each is an open question:

- How the account of actions taken reaches Enterprise risk: no context-map row joins Data governance & stewardship and Enterprise risk.

## Rules it depends on

- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft): establishing what was lost draws on the data catalog and takes over no product ontology (*Proposed* reading).
- No other rule is written. The decisions from review on non-breach data loss are recorded in the domain map and not yet as a catalog policy.

## Used by

- Per the graphs: `bss:journey/non-breach-customer-data-loss` (2, 3 and 7), `pt:journey/customer-data-loss` (3), `mgmt:journey/customer-data-loss-risk-report` (1).
- The graph still uses it at stage 4 of `bss:journey/vendor-dependency-preparation`; that use is to be removed (Procurement Advisory 8; a graph change for the Business Support knowledge steward).

## Specification

[`../specifications/data-loss-recovery-support.feature`](../specifications/data-loss-recovery-support.feature)

## Contract

[`../contracts/data-loss-recovery-support.md`](../contracts/data-loss-recovery-support.md) (draft)

## Evidence

Nothing in the RAG covers a business's duties when customer data is lost or corrupted without a breach, or what a contract with a vendor must say about returning data, in the US (federal or the states involved, not listed) or in Canada. This entry states no law.

## Open questions

1. **Its part in vendor dependency preparation.** Decided (Procurement Advisory 8): it leaves stage 4; exit and data-return terms sit in Vendor management advice with Contract support.
2. **The account to Enterprise risk.** The graph makes Enterprise risk the "destination of the Product Team's report"; no context-map row carries the account from Data governance & stewardship, and the Product Team's map has no row to Enterprise risk for it either. Whether the help ends with a draft handed to the team is *Proposed* here.
3. **"Who owns it"** for customer data. Decided (Data Management & Security 16): the Product Team (see Exceptions).
4. **What starts the help**: whether the team must ask, or whether every non-breach loss reported by a team reaches Data governance & stewardship. The context-map row is "Out to the team", a service.
5. **Who approves a restore** during a customer data loss (`pt.undecided.restore-approver-in-incident`, Product Team): outside this capability, but the state to restore it establishes feeds it.
6. **The notice to affected customers** sits in the Product Team's Customer support (graph edge); whether this capability helps draft it is not recorded.
7. **The record of the help**: what is kept, by whom, for how long.
