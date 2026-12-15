---
id: bss:catalog/capability/vendor-selection-guidance
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/vendor-selection-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements
  - bss:catalog/capability/vendor-security-requirements
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor selection guidance

Guidance on the criteria and steps a team uses to choose a vendor. The guidance is handed to the team; the team applies it, or not, and chooses its vendor itself.

It is written for two journeys: *Contracting an outside service provider* (`pt:journey/outside-service-contracting`, stage 2) and *Finding and engaging a recruiting partner for a team* (`bss:journey/recruiting-partner-engagement`, stage 4). What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Subdomain **Vendor management advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/vendor-management`). The domain map gives the subdomain "Guidance on choosing vendors, on their performance, renewals and exit (including exit and data-return terms), and on the security requirements vendors must meet. On request, supplier-risk guidance and a checklist for a team's own vendor contract; the team makes and keeps its own result". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to three other places:

- **Sourcing & purchasing advice** (same domain), "hand-over of the vendors under consideration". The Business Support context map carries the row "Sourcing & purchasing advice | Vendor management advice | vendors chosen | Advice follows a vendor from selection into the relationship". The two subdomains are in one domain and may share a model (shared kernel: "Vendor, sourcing option"). The row says "vendors chosen" and the graph "vendors under consideration" (Open questions, 3).
- **Purchasing & outside services** (Product Team, Finance), "destination of the guidance; the choice of vendor". Both teams' context maps carry one row, "sourcing and vendor advice", out to the team, and it names Sourcing & purchasing advice on the Business Support side. Vendor management advice has one row of its own to a Product Team, "Vendor management advice", but it carries supplier-risk guidance and the checklist only (open register bss-022; cross-domain contract `vendor-management-to-purchasing-outside-services-vendor-management-advice`, second open register bss2-051), not this guidance (Open questions, 2).
- **Compliance** (Management Team), "the sanctions and export screening of the parties Durion deals with, vendors included". No context-map row links Vendor management advice and Compliance (Open questions, 5).

## Roles

- **Accountable:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`).
- **Contributing:** Sourcing advisor (`bss:role/sourcing-advisor`), "Hand-over of the shortlisted vendors and compared quotes"; Vendor security liaison (`bss:role/vendor-security-liaison`), "Security criteria in the selection checklist"; Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Upkeep of the vendor selection checklist".
- **On the team's side:** the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), named with this capability at stage 4 of `bss:journey/recruiting-partner-engagement` and at stage 5 of `bss:journey/vendor-selection-advice`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**; provider **in-house**. Reason given there: "Criteria and steps are standing guidance AI can tailor to a case; the team chooses the vendor and a role reviews the guidance periodically." Under this mode the guidance reaches the team without a prior review by a Business Support role, and the accountable role reviews it afterwards. That is a proposal in the graph, not a decision (Open questions, 7).

## Starts when

A team that has decided to buy asks for guidance on choosing a vendor. `bss:journey/vendor-selection-advice` gives the trigger: "A team has more than one candidate vendor, or a single new vendor, for a need it has decided to buy".

- In `pt:journey/outside-service-contracting` that is stage 2, "Vendor selection and security requirements", after the check for an existing corporate vendor contract (stage 1). The journey's trigger is "The team decides to engage an outside service provider that needs a contract".
- In `bss:journey/recruiting-partner-engagement` that is stage 4, "Choice of partner by the team", after the search for suitable partners (stage 2) and the vendor security and privacy check of candidate-data handling (stage 3).

## Ends when

The team holds guidance on the criteria and steps for its choice, tailored to its case, and makes its own choice with it. The capability ends with guidance handed to the team: never with a vendor chosen, ranked as the one to buy from, contracted, ordered from or paid.

## Exceptions

Settled by a recorded source:

- **The team has not said what it is buying or which vendors it is considering.** Nothing is tailored; the team states both and asks again. (The team may still read the standing guidance; where that is published is Open questions, 8.)
- **The team sets the guidance aside or uses criteria of its own.** The choice of vendor is the team's and stands as the team decides (rule below).
- **The capability is asked to choose the vendor.** It does not: "Product Teams place their own orders and manage their own vendors within their limits" (domain map, Scope decisions, "Procurement").
- **The guidance names security criteria.** They are the published vendor security requirements, stated as published; Vendor management advice may "explain them to a team in its guidance" and may not "set, change or waive a requirement" (cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions). Which requirements apply is set by the classification of the data the vendor will handle (decisions-steward-survey.md, Data Management & Security 12).
- **The security and privacy checks come before the team's choice.** The guidance places them before the choice, and their results reach contract drafting as recommended terms the team adopts (Data Management & Security 12). For a recruiting partner who handles personal data the checks are conditions of engaging the partner, with the written risk-acceptance and exception route (People Enablement 10). For the Management Team's own purchases they run during vendor assessment and are conditions of signature, and a failed check returns the purchase to selection (Management decisions-steward-survey.md, Shared Operations 6).

Not settled; each is an open question:

- The content of the standing guidance: no selection criteria, steps or checklist are in the repository (Open questions, 1).
- How a team's vendor reaches the Management Team's sanctions and export screening (Open questions, 5).
- A request from a team that is not a Product Team (Open questions, 6).
- What follows when the review afterwards finds guidance wrong (Open questions, 7).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): advice and guidance only; giving it "chooses no vendor for the team and is never a routine approval of a purchase".

Not rule entries, but recorded: teams are not charged for the guidance (domain map, Scope decisions, "Funding"); security policies are among the only constraints a team accepts as they are, "with an explanation and help to meet them" (context map, design principle 2); Compliance owns the trade-compliance programme and the screening (domain map, Decisions from review, "Who owns trade compliance ...?").

No new rule is written with this entry. No recorded source states what criteria or steps a team must use to choose a vendor.

## Used by

- `pt:journey/outside-service-contracting`, stage 2, "Vendor selection and security requirements"
- `bss:journey/recruiting-partner-engagement`, stage 4, "Choice of partner by the team"
- `bss:journey/vendor-selection-advice`, stage 5
- `bss:journey/vendor-security-assessment`, stage 5
- `bss:journey/recruiting-partner-sourcing-advice`, stage 3
- `bss:journey/external-coach-engagement`, stage 2
- `bss:journey/outside-counsel-engagement`, stage 2
- `mgmt:journey/spend-overview-cycle`, stage 4
- `pt:journey/product-purchase-to-payment`, stage 3
- `tech:journey/external-training-and-certification`, stage 3

The first two were examined for this draft; `bss:journey/vendor-selection-advice` was read for where the capability starts.

## Specification

[`../specifications/vendor-selection-guidance.feature`](../specifications/vendor-selection-guidance.feature)

## Contract

[`../contracts/vendor-selection-guidance.md`](../contracts/vendor-selection-guidance.md) (draft). The guidance crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Vendor advice" line is marked Open). The published security requirements arrive under [`../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md`](../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md) (draft).

## Evidence

Nothing in the Business Support or Management RAG covers how a vendor is chosen, sanctions or export screening of vendors, or conflicts of interest in buying, in any jurisdiction. This entry states no law. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada).

## Open questions

1. **The content of the standing guidance.** The graph has "criteria and steps" as standing guidance and a "vendor selection checklist" kept by the Procurement guidance curator. None is written, so no criterion can be stated or applied today.
2. **No context-map row carries this guidance from Vendor management advice to a Product Team.** The subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The row "sourcing and vendor advice" names Sourcing & purchasing advice only (that cross-domain contract, open question 2). Whether vendor selection guidance crosses on one of those rows, or needs a row of its own, is not recorded. Needs agreement from `pt-finance`.
3. **"Vendors chosen" or "vendors under consideration".** The context-map row from Sourcing & purchasing advice carries "vendors chosen"; the graph and `bss:journey/vendor-selection-advice` stage 1 hand over the vendors under consideration, before any choice. Which is meant is not recorded.
4. **Settled: the checks come before the team's choice** (Data Management & Security 12; People Enablement 10 for recruiting partners; Shared Operations 6 for the Management Team's own purchases). In `pt:journey/outside-service-contracting` selection guidance, the vendor security requirements and a security risk assessment still share stage 2; ordering that stage is a journey change for the graph, not made in this entry.
5. **How a team's vendor reaches sanctions and export screening.** `bss:journey/vendor-selection-advice` stage 5 records the gap: "How a team's vendor reaches Management's screening (request, list, or self-check) is not defined." Neither journey examined here has a screening stage. Needs agreement from `mgmt-risk-compliance`.
6. **Which teams may ask.** The domain map scopes the guidance to Product Teams; Business Support's own buying (`bss:journey/external-coach-engagement`, `bss:journey/outside-counsel-engagement`), the Technical Team (`tech:journey/external-training-and-certification`) and the Management Team (`mgmt:journey/spend-overview-cycle`) appear as users. Needs agreement from `mgmt-shared-operations` and `tech-architecture-standards`.
7. **The review afterwards.** What the Vendor relationship advisor reviews "periodically", how often, and what follows when guidance already given is found wrong, is not recorded.
8. **Whether the help is recorded, where and for how long** (Records management & retention); the service level (service catalog); where the standing guidance and the checklist are published; and the candidate role names.
9. **Stage 1 of `pt:journey/outside-service-contracting`** checks for an existing corporate vendor contract. Whether a vendor every product already depends on, held in the Management Team's Procurement, must be considered or preferred before a team chooses another is not recorded. Needs agreement from `mgmt-shared-operations`.
10. **Partly settled: whether a vendor under consideration can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes inputs and outputs here personal data.
11. **The roles named at stage 2 of `pt:journey/outside-service-contracting`** are all Business Support roles; the stage names no Product Team role, although the choice is the team's.
