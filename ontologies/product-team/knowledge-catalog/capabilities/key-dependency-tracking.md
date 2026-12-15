---
id: pt:catalog/capability/key-dependency-tracking
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/key-dependency-tracking]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Product succession & continuity; Decisions from review, key-person dependency and what is reserved in an emergency)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, break-glass access)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/contract/product-team-rebuilding
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-030)
---

# Key dependency tracking

Managing the team's own key-person dependency: identifying where the product's operation, knowledge or critical access rests with a single holder, and reducing those dependencies before they threaten support of the product.

In the journey *Rebuilding a Product Team* (stage 1, Assessment of what remains) it is where the team's knowledge of what is still covered, and what rests with one holder or with nobody, comes from.

## Where it sits

Subdomain **Product succession & continuity**, in the Product Team's **Product Evolution** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to four other subdomains: Responsibilities & TMLUs (Product Team; "source of who holds which responsibility; reallocation to spread it"), DevOps (Product Team; "source of which production accounts and provider access exist"), Workplace technology & support (Management Team; "break-glass access to the critical accounts identified") and Enterprise risk (Management Team; "destination of the product's continuity risk").

No context-map row carries anything between Product succession & continuity and those four subdomains, or to Product portfolio management for a rebuild. See Open questions, 1.

Settled (open register, pt-030): the residual key-person dependency, as an aggregate with no personal data and no member named, is an input to the team's risk report. The capability `precedes` `pt:capability/team-risk-reporting`, and a row from Product succession & continuity to Project management carries it (drawn by the cartographer).

## Roles

- **Accountable:** Continuity steward (`pt:role/continuity-steward`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`; identification of single-holder production access and operational knowledge).
- **In the journeys, from other roles:** TMLU steward (`pt:role/tmlu-steward`; single holders of responsibilities, and reallocation); Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; break-glass custody of the critical accounts); Enterprise risk officer (`mgmt:role/enterprise-risk-officer`; the dependency reported as risk); Portfolio steward (`mgmt:role/portfolio-steward`; the assessment of what remains in a rebuild).

When a team has lost most of its people, the remaining members speak for it in the assessment; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover (decisions from the steward survey, Product Evolution 11).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with secondary mode **deterministic**; provider **in-house**. Reason given there: "Single-holder access can be listed by rule and knowledge gaps found by AI; a role holder agrees the findings and the remedies."

## Starts when

Not stated as a single trigger by any source. In the journeys it is used when: the team reviews product health and continuity (`pt:journey/product-health-and-continuity-review`, stage 3); the team finds that part of the product's operation, knowledge or access rests with one holder (`pt:journey/key-person-dependency-reduction`, trigger); a member resigns, is absent for long or responsibilities are reallocated; production access is granted or removed; and a Product Team has lost most of its people (`mgmt:journey/product-team-rebuild`, stage 1). Whether it also runs on a schedule is Open (Open questions, 3).

## Ends when

For one dependency: "the dependency is shared or documented, and cover is in place" (outcome of `pt:journey/key-person-dependency-reduction`). The tracking itself does not end: the team manages its own key-person dependency for as long as it has the product.

## Exceptions

Settled by a recorded decision or by the sources:

- **A company-wide view is asked for.** There is none: each team manages its own ([policy](../policies/team-manages-its-own-key-person-dependency.md)).
- **Emergency access to a critical account is sought here.** It is not held here: break-glass access is held by the Management Team, in Workplace technology & support (Management domain map, Decisions from review). This capability identifies the critical accounts; it never holds or uses emergency access.
- **A remedy means reallocating a responsibility, changing a TMLU, changing access or hiring.** None is done here: reallocation and TMLUs sit in Responsibilities & TMLUs, access requests go from DevOps to Business Support (context map, "access requests"), and hiring sits in Membership & hiring (`pt:journey/key-person-dependency-reduction`, stages 2, 4 and 5).
- **Findings the accountable role has not agreed.** They do not stand (the graph's reason for the mode; candidate).
- **The team has lost most of its people.** The remaining members speak for it; if none remain, the role in Product portfolio management that holds the rebuild does (Product Evolution 11).

Not settled; each is an open question:

- The single holder is unavailable or has left before the dependency was reduced.
- Nobody holds the accountable role to agree findings.
- The dependency is on a vendor, not a person (`pt:journey/team-vendor-exit`, stage 1, uses the capability; the graph's description speaks only of a "single holder").
- A remedy is agreed and cannot be carried out (for example nobody is able to take the cover on).

## Rules it depends on

- [The team manages its own key-person dependency](../policies/team-manages-its-own-key-person-dependency.md) (Product Team, draft).
- Break-glass access to critical accounts held by one person or one team is held by the Management Team, in Workplace technology & support: Management domain map, Decisions from review; Product Team domain map, "What is reserved to the Management Team in an emergency?". No catalog entry states it yet; it is the Management Team's to write.
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): who holds which responsibility is read from the team's own records, and no TMLU is changed here.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): where a remedy needs a collective decision of the team, it is made in Consensus decision-making, not here.

## Used by

- `mgmt:journey/product-team-rebuild`, "Rebuilding a Product Team", stage 1, Assessment of what remains.
- Other journeys in the graphs, not taken through phase 5 yet: `pt:journey/key-person-dependency-reduction` (stage 1), `pt:journey/product-health-and-continuity-review` (3), `pt:journey/succession-decision` (1), `pt:journey/ontology-handover-readiness` (1), `pt:journey/responsibility-reallocation` (1), `pt:journey/long-absence-cover` (4), `pt:journey/member-resignation` (3), `pt:journey/production-access` (3), `pt:journey/team-vendor-exit` (1), `mgmt:journey/break-glass-access` (2), `bss:journey/contract-ending-on-product-retirement-or-sale` (2).

## Specification

[`../specifications/key-dependency-tracking.feature`](../specifications/key-dependency-tracking.feature)

## Contract

[`../contracts/key-dependency-tracking.md`](../contracts/key-dependency-tracking.md) (draft)

## Open questions

1. **No agreed message carries what this capability takes in or passes on.** No context-map row links Product succession & continuity with Responsibilities & TMLUs or DevOps (the sources of who holds what), with Workplace technology & support (the critical accounts identified for break-glass), with Enterprise risk (the product's continuity risk; the only risk rows are "delivery risk" from DevOps and the AI-agent risk from SRE) or with Product portfolio management (what remains of the team, which `mgmt:catalog/contract/product-team-rebuilding` takes as an input "always").
2. **What the Portfolio steward is given in a rebuild.** The Management contract names "which responsibilities and product knowledge are still covered, and by how many members", from Product succession & continuity. Whether that is the agreed findings as they stand, a fresh assessment, or something the Portfolio steward gathers, is not recorded; nor is whether it names the remaining members. No scenario states it.
3. **What counts, and when.** What makes an account "critical", when a dependency "threatens support of the product", and whether the tracking runs on a schedule or only on the events the journeys name, are not defined.
4. *Settled (Product Evolution 11):* the remaining members hold the team's side; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover. Who agrees findings when the accountable role has no holder is not recorded.
5. **Whether the team agrees findings and remedies by consensus.** The graph's reason says "a role holder agrees"; `pt:journey/product-health-and-continuity-review` puts "Team agreement and record" after the review (stage 5). Whether the role holder's agreement is enough for a finding to stand is not recorded.
6. **Vendor dependencies.** Whether a dependency on a single vendor or provider is tracked here or only in Purchasing & outside services.
7. **Personal data.** The findings say which member alone holds a responsibility, knowledge or access. Who may see them, how long they are kept, and whether the report to Enterprise risk names a holder are not recorded. No legal point is stated here; no source in the RAG covers what US federal or state law (states not listed) or Canadian law would require for such a record about employees.
8. **Role question, parked:** who holds the Continuity steward role is a role question for the Management domain map's open questions.
