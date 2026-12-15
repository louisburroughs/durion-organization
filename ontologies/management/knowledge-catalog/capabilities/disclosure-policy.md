---
id: mgmt:catalog/capability/disclosure-policy
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/disclosure-policy]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Existing investor relations)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Existing investor relations; section 2, Finance & Investor Relations to investors and regulators; section 3, External parties)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/product-sale-or-spin-off, stage 7; mgmt:journey/outbound-disclosure-check; mgmt:journey/corporate-communication-release)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
---

# Disclosure policy

Defines what information may leave the company and to whom.

In the journeys the same capability is also where material is checked against the policy: the one disclosure gate, which gives one decision with Compliance's check as an input (Strategy & Governance 10) (`mgmt:journey/outbound-disclosure-check`, stage 2).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Compliance's check against legal and regulatory obligations, an input to the gate's decision, sits in Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). What is said stays where it is written: a corporate communication in Brand & corporate communications, investor reporting in Existing investor relations.

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`; board-level disclosures and official notices); Brand and communications steward (`mgmt:role/brand-communications-steward`; application of the policy to corporate communications).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: deciding what may leave the company weighs confidentiality, investors and legal exposure, so people decide with AI drafting.

## Starts when

- The policy is to be set or changed; or
- material for an outside audience is brought to the disclosure gate. In `mgmt:journey/product-sale-or-spin-off`, stage 7: the announcement of the sale or spin-off of a product is to be made.

## Ends when

- The disclosure policy in force says what information may leave the company and to whom; or
- the material is cleared under the policy, or held back with the reason, as the gate's one decision.

## Exceptions

Settled by the sources:

- Material that has not passed the disclosure gate does not leave the company ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 and 3).
- Internal plans and the portfolio model are never exposed directly (same policy, point 4).
- A draft of the policy is not the policy: people decide (graph, mode reason; candidate).

Not settled; each is an open question:

- No policy is in force, and material is brought to the gate.
- Which material must pass the gate.
- Material has left the company without passing the gate.
- The policy changes while cleared material has not yet been released.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the obligations Compliance's half of the gate checks against.
- The content of the disclosure policy is itself the rule this capability produces. It is not recorded, and no catalog entry states it.

## Used by

- `mgmt:journey/product-sale-or-spin-off`, stage 7, "Announcement".
- Also, in the graph, not taken through phase 5: `mgmt:journey/outbound-disclosure-check` (stage 2), `mgmt:journey/corporate-communication-release` (2), `mgmt:journey/media-enquiry` (3), `mgmt:journey/emergency-communications` (3), `mgmt:journey/company-restructuring-or-transaction` (8), `mgmt:journey/board-reporting-cycle` (3), `mgmt:journey/operating-rule-revision` (2), `mgmt:journey/capital-raise` (3), `mgmt:journey/investor-reporting-cycle` (4), `mgmt:journey/shareholder-vote` (2), `mgmt:journey/regulatory-filing` (3).

## Specification

[`../specifications/disclosure-policy.feature`](../specifications/disclosure-policy.feature)

## Contract

[`../contracts/disclosure-policy.md`](../contracts/disclosure-policy.md) (draft)

## Open questions

1. The content of the disclosure policy: what may leave, to whom, and who is counted as outside. Nothing is recorded.
2. Whether defining the policy and checking material against it are one capability or two. The graph describes the first; the journeys use the capability for the second.
3. Settled (Strategy & Governance 1): the policy is decided by the Management Team's consensus; it is not in the board's reserved set. The graph's accountable role is still a candidate.
4. Which material must pass the gate (journey gap): a contract or due-diligence material sent to a buyer, a board pack (`mgmt.undecided.board-pack-disclosure-gate` exists), a covenant report, a Product Team's own messages to its customers, an internal announcement.
5. Settled (Strategy & Governance 10): there is one gate, in Disclosure policy, giving one decision with Compliance's check as an input; it tells the submitter. Deal material passes before it leaves, and a briefing or media answer a person gives needs nothing more. Needs agreement from `mgmt-risk-compliance`.
6. In the sale journey: what may be said about a sale and when, given the transaction contracts' own terms and the buyer's interests. Nothing is recorded.
7. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
