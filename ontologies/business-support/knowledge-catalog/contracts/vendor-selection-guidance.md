---
id: bss:catalog/contract/vendor-selection-guidance
status: accepted
steward: bss:role/vendor-relationship-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/vendor-selection-guidance
graph_nodes: [bss:capability/vendor-selection-guidance]
sources:
  - bss:catalog/capability/vendor-selection-guidance
  - bss:catalog/specification/vendor-selection-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements
  - bss:catalog/contract/vendor-security-requirements
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
---

# Vendor selection guidance: capability contract

Promises a team that asks for it guidance on the criteria and steps for choosing a vendor, tailored to what it is buying and handed back as guidance. It never promises, and never returns, a choice of vendor, a contract, an order, a payment or an approval. Written for `pt:journey/outside-service-contracting`, stage 2, and `bss:journey/recruiting-partner-engagement`, stage 4; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for guidance | That a team asks for guidance on choosing a vendor (entry, "Starts when") | Purchasing & outside services (Product Team). The row "sourcing and vendor advice" is one-way, out to the team, and names Sourcing & purchasing advice; the subdomain's own row "Vendor management advice" carries supplier-risk guidance and the checklist only (Open question 2) | no | always |
| What the team is buying | The need the team has decided to buy for, as the team states it (specification, Background) | Purchasing & outside services (Product Team); the Team purchasing coordinator | no | always |
| The vendors under consideration | Which vendors the team is considering | The team; or *Proposed:* Sourcing & purchasing advice, through the Sourcing advisor's contribution ("Hand-over of the shortlisted vendors and compared quotes"; context-map row "vendors chosen", Open question 3) | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 8) | always |
| *Proposed.* Compared quotes | The vendors' quotes on a like-for-like basis | Sourcing & purchasing advice (`bss:capability/quote-comparison`; what passes over "vendors chosen" is open, Open question 3) | no | when quotes were compared |
| The published vendor security requirements | The security requirements vendors must meet, as published | Security policy & risk, over the row "vendor security requirements" (cross-domain contract exists) | no | when the guidance states security criteria |
| The data classification | The classification of the data the vendor will handle, which sets which vendor security requirements apply (Data Management & Security 12) | Data governance & stewardship (`bss:capability/data-classification`) | no | when the guidance states security criteria or places the checks |
| *Proposed.* The standing selection guidance | The criteria, steps and vendor selection checklist the guidance is tailored from (graph, mode reason; Procurement guidance curator's contribution) | Vendor management advice. None is in the repository (Open question 1) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Vendor selection guidance | The criteria and steps for the team's choice, tailored to what it is buying; guidance the team applies or sets aside | Purchasing & outside services (Product Team) | no (subject to Open question 8) |
| *Proposed.* Record of the guidance | Open (entry, open question 8) | Open | Open |

## Preconditions

1. The team has asked for the guidance. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated what it is buying and the vendors it is considering (specification, Background; `bss:journey/vendor-selection-advice`, trigger).
3. Where the guidance states security criteria: vendor security requirements are published (scenario "Security criteria in the guidance are the published vendor security requirements, unchanged"); made true by Vendor security requirements (`bss:capability/vendor-security-requirements`, Security policy & risk).
4. *Proposed.* Standing selection guidance exists to tailor from (graph, mode reason). *Proposed shape:* no scenario covers its absence, and none is written yet (Open question 1).

## Guarantees

1. The team receives guidance on the criteria and steps for its choice, tailored to what it is buying. Scenario: "A team receives guidance on the criteria and steps for choosing its vendor".
2. Which criteria the team uses and which vendor it chooses stay with the team; no approval from Business Support is needed for the choice. Scenario: "The team chooses its vendor; the guidance chooses nothing and approves nothing".
3. It chooses no vendor, signs no contract, places no order, pays nothing and charges the team nothing for the guidance. Same scenario; domain map, scope decisions "Procurement" and "Funding".
4. Where the team uses criteria of its own or chooses a vendor the guidance did not point to, the vendor is the one the team chose. Scenario: "The team sets the guidance aside and its own choice stands".
5. Security criteria in the guidance are the published vendor security requirements as published; the guidance never sets, changes or waives one. Scenario: "Security criteria in the guidance are the published vendor security requirements, unchanged".
6. Where the data classification makes vendor security requirements apply, the guidance places the vendor security and privacy checks before the team's choice; the choice stays the team's. Scenario: "The guidance places the security and privacy checks before the team's choice". Data Management & Security 12; for a recruiting partner who handles personal data the checks are conditions of engaging the partner (People Enablement 10); for the Management Team's own purchases they are conditions of signature and a failed check returns the purchase to selection (Shared Operations 6).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not stated what it is buying or the vendors it is considering (precondition 2) | `bss.not-ready.vendors-under-consideration-not-stated` | Nothing is tailored; nothing is decided for the team | States both, then asks again |
| The capability is asked to choose the vendor, or to approve or refuse the team's choice | `bss.declined.vendor-choice-stays-with-team` | No vendor is chosen, approved or refused (guarantees 2 and 3) | The team chooses its own vendor, within its limits |
| *Proposed.* The guidance is to state security criteria and no vendor security requirement is published for the matter (precondition 3) | `bss.not-found.no-vendor-security-requirement-published` (existing) | No security criterion is written in place of a published requirement (guarantee 5) | Raises the need with the Security risk architect; the rest of the guidance is still given |
| *Proposed.* No standing selection guidance or checklist is published to tailor from (precondition 4) | `bss.not-found.no-vendor-selection-checklist-published` | No criterion is presented as Durion's standing guidance | Raises the need with the Vendor relationship advisor (Open question 1) |
| *Proposed.* It must be known how the team's vendor reaches sanctions and export screening | `bss.undecided.vendor-sanctions-screening-route` | No screening is carried out, assumed or waived here; the screening is Compliance's | Open: Open question 5 |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: Open question 6 |
| *Proposed.* The review afterwards finds guidance already handed over to be wrong | `bss.undecided.vendor-selection-guidance-found-wrong-at-review` | Open; the team's choice stays its own | Open: Open question 7 |
| *Proposed.* Guidance is looked for and none has been given | `bss.not-found.no-vendor-selection-guidance-given` | Nothing is returned as guidance | Asks for the guidance |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 2, 3 and 4, and the declined error.
- Cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions (Vendor management advice may explain the requirements and may not set, change or waive one): guarantee 5. Not a catalog rule.

## Related capabilities

In `pt:journey/outside-service-contracting`:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/shared-vendor-contract-ownership` | precedes | `bss:capability/vendor-selection-guidance` | Stage 1 ("Check for an existing corporate vendor contract") before stage 2; no output of it is a precondition here (Open question 9 of the entry) |
| `mgmt:capability/corporate-vendor-management` | precedes | `bss:capability/vendor-selection-guidance` | Stage 1 before stage 2 |
| `tech:capability/shared-vendor-selection` | precedes | `bss:capability/vendor-selection-guidance` | Stage 1 before stage 2 |
| `bss:capability/vendor-selection-guidance` | requires | `bss:capability/vendor-security-requirements` | Precondition 3 holds only because that capability published the requirements. Conditional: only where the guidance states security criteria |
| `bss:capability/vendor-selection-guidance` | parallel_with | `bss:capability/security-risk-assessment` | Same stage 2. The checks come before the team's choice (Data Management & Security 12), not before this guidance, so the edge stays; the journey's stage order is for the graph (Open question 4) |
| `bss:capability/vendor-selection-guidance` | precedes | `pt:capability/outside-service-contracting` | Stage 2 before stage 3. Not `requires`: the team may choose and contract without the guidance |

In `bss:journey/recruiting-partner-engagement`:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-selection-guidance` | Stage 2 before stage 4. The fitting partners are the vendors under consideration, but the team may state them itself, so not `requires` |
| `bss:capability/sourcing-options-advice` | precedes | `bss:capability/vendor-selection-guidance` | Stage 2 before stage 4. The hand-over of the vendors under consideration is open and the team may state them itself, so not `requires` |
| `bss:capability/vendor-security-requirements` | precedes | `bss:capability/vendor-selection-guidance` | The check before the team's choice; the result is advice, so not `requires`. Stage 3 before stage 4 (Data Management & Security 12; People Enablement 10). Moved from `vendor-security-requirements-guidance`, which only explains the check (Q-067 rule; third open register bss3-021, 10 December 2026) |
| `bss:capability/data-protection-impact-checks` | precedes | `bss:capability/vendor-selection-guidance` | Stage 3 before stage 4 |
| `bss:capability/vendor-selection-guidance` | parallel_with | `pt:capability/team-vendor-management` | Same stage 4, "Choice of partner by the team" |
| `bss:capability/vendor-selection-guidance` | precedes | `bss:capability/recruiting-partner-engagement-support` | Stage 4 before stage 5. That capability's precondition is the team's choice, which the team makes, not this guidance |

## Links

- Capability entry: [`../capabilities/vendor-selection-guidance.md`](../capabilities/vendor-selection-guidance.md)
- Specification: [`../specifications/vendor-selection-guidance.feature`](../specifications/vendor-selection-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, scope decisions "Procurement" and "Funding"; Decisions from review, "Who buys, and who advises?" and "Who owns trade compliance (sanctions screening, export control, product classification)?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (exists; its "Vendor advice" line is Open); [`security-policy-risk-to-vendor-management-vendor-security-requirements.md`](security-policy-risk-to-vendor-management-vendor-security-requirements.md), over the row "vendor security requirements" (exists). The row "vendors chosen" joins two subdomains of one domain, which may share a model, so no cross-domain contract is written for it.

## Open questions

Questions 1, 5 and 6 are for the steward (the answer would change a stage or a specification outcome); question 4 was settled by the steward survey; the rest are parked.

1. The content of the standing guidance: no criteria, steps or checklist are written (entry, open question 1). Until they are, guarantee 1 has nothing agreed to tailor from.
2. No context-map row carries this guidance from Vendor management advice to a Product Team: the subdomain's one row to a Product Team, "Vendor management advice", carries supplier-risk guidance and the checklist only (open register bss-022; contract written, second open register bss2-051). The guidance travels on the row "sourcing and vendor advice", which names another subdomain, and the team's request travels against a one-way row (entry, open question 2).
3. "Vendors chosen" (context-map row) or "vendors under consideration" (graph) (entry, open question 3).
4. Settled: the vendor security and privacy checks come before the team's choice (guarantee 6; Data Management & Security 12). Stage 2 of `pt:journey/outside-service-contracting` still holds the guidance, the requirements and the security risk assessment together; ordering it is a graph change.
5. How a team's vendor reaches the Management Team's sanctions and export screening (entry, open question 5). Would add a stage to both journeys, or a scenario here.
6. Which teams may ask (entry, open question 6).
7. The review afterwards and what follows when it finds guidance wrong (entry, open question 7).
8. Whether a vendor under consideration can be an individual; if so, inputs and outputs are personal data (entry, open question 10).
9. The record of the guidance, the service level and where the standing guidance is published (entry, open question 8); whether a vendor held in the Management Team's Procurement must be considered first (entry, open question 9).
