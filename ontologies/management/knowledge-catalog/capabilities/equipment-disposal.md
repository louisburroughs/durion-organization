---
id: mgmt:catalog/capability/equipment-disposal
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/equipment-disposal]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support; Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:rag/research-note-background-checks
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
---

# Equipment disposal

Takes old workplace equipment out of use and disposes of it, with company data removed and the disposal recorded.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team (domain map, Decisions from review: "Who plans the company's internal (non-product) systems and disposes of old equipment? **Workplace technology & support** takes both."). A subdomain says where the responsibility lives; it does not act.

The graph relates it to three other places, each a candidate:

- Accounting & financial reporting (Finance & Investor Relations): recording the disposal of the asset in the books. The books are kept there, in [Fixed-asset accounting](fixed-asset-accounting.md); this capability records nothing in the books.
- Security policy & risk (Business Support Team): the security policies that removing company data from equipment works within.
- Procurement (Shared Operations): arranging any outside vendor used for disposal.

It sets no retention period and places or lifts no legal hold: both sit in Business Support's Records management & retention, and the holder of a record carries the rules out ([the retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`), arrangement of any outside disposal vendor; Workplace technology planner (`mgmt:role/workplace-technology-planner`), the retirement schedule from the workplace technology plan.
- In the retention journey, the Records manager (`bss:role/records-manager`, Business Support Team) is named in the same stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: wiping and recording can be automated, but a role holder should confirm data removal and each disposal; may be required by law (jurisdiction to check).

## Starts when

A piece of workplace equipment is to be taken out of use: it falls due under the retirement schedule of the workplace technology plan (graph, Workplace technology planner's contribution), or, in `mgmt:journey/device-lifecycle-and-disposal`, after the refresh decision (stage 4). In `bss:journey/retention-and-disposal-cycle` it is the holder's disposal step (stage 5) for what Workplace technology & support holds.

## Ends when

The equipment is out of use, company data has been removed from it, it has been disposed of, and the disposal is recorded (graph description; `mgmt:journey/device-lifecycle-and-disposal`, outcome: "the disposal recorded in the register and the books").

## Exceptions

Settled by a recorded decision:

- A legal hold covers company data on the equipment: the hold reaches everything Durion holds, and the holder carries it out, so that data is not removed while the hold applies (Business Support and Management domain maps, Decisions from review, "How far do legal holds and the retention schedule reach?").
- Wiping equipment is the disposal of copies, started by the retirement schedule once the records on it are preserved; it waits until they are (Business Support decisions, Data Management & Security 14).
- Legal hold handling in Records management & retention notifies every holder, Workplace technology & support among them; the disposal checks for holds again when it takes effect, so a hold placed after the disposal was put forward still stops it (Data Management & Security 14).

Not settled; each is an open question:

- Company data cannot be removed, or the role holder does not accept that it has been.
- The records on the equipment have not been preserved: the wipe waits (above); how preservation is confirmed and by whom is not recorded.
- An outside disposal vendor does not take the equipment or does not confirm the disposal.
- The equipment is not in the workplace asset register.

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): data removal works within the policies; their content is not in the repository.
- [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): an outside disposal vendor is managed in Procurement.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): workplace equipment is within reach; the holder carries the rules out.
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): the holds checked come from the requesters it names.

## Used by

- `bss:journey/retention-and-disposal-cycle`, stage 5, "Disposal by each holder".
- `mgmt:journey/device-lifecycle-and-disposal`, stages 5 ("Data removal") and 6 ("Disposal through a vendor and recording").

## Specification

[`../specifications/equipment-disposal.feature`](../specifications/equipment-disposal.feature)

## Contract

[`../contracts/equipment-disposal.md`](../contracts/equipment-disposal.md) (draft)

## Evidence

Evidence is not policy. The RAG holds one related US federal source, gathered for background checks: anyone who keeps consumer information (records about an individual that are, or are derived from, a consumer report) for a business purpose must take reasonable measures against unauthorized access when disposing of it, and "disposal" includes the sale, donation or transfer of media holding it (16 CFR 682.1 and 682.3; [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md), claim 9). Whether any workplace equipment holds such information is not recorded.

Still missing: rules on removing data from equipment and on electronic-waste disposal (US federal and the states involved, which are not listed; then Canada, federal and provincial). The device journey records that e-waste rules vary by US state.

## Open questions

1. Decided (Data Management & Security 14): removing company data from equipment is the disposal of copies, once the records are preserved, not the disposal of records under the retention schedule; no retention period has to pass. How preservation is confirmed is not recorded.
2. Decided (Data Management & Security 14): Legal hold handling notifies every holder, and each disposal checks again when it takes effect. The notice and the hold check at disposal reach Workplace technology & support on their own context-map row from Business Support; no cross-domain contract realizes it yet.
3. What evidence of disposal goes back to Records management & retention (retention journey, stage 6 gap), and by what hand-over: no context-map row.
4. How the disposal reaches Accounting & financial reporting for the books: no context-map row between Workplace technology & support and Accounting & financial reporting carries it (also open in `mgmt:catalog/contract/fixed-asset-accounting`).
5. The method of removing company data: the security policies it works within are not in the repository.
6. What follows when data cannot be removed, or when an outside vendor fails.
7. Which state the asset register shows after disposal: no list of asset states is recorded (Management glossary, "Asset state").
8. Which US states' rules apply to disposal (device journey, stage 6 gap), and where Canada differs.
9. Workplace mail and chat disposal runs in Workplace technology & support, but no capability there names it (retention journey, stage 5 gap); it is not covered here, which is about equipment.
