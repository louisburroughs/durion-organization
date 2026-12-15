---
id: mgmt:catalog/policy/hire-approval-on-published-conditions
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/new-hire-intake, mgmt:capability/offer-of-employment, mgmt:subdomain/talent-acquisition]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - mgmt:rag/research-note-employment-eligibility
  - mgmt:rag/research-note-background-checks
---

# Hire approval on published conditions only

1. The Management Team approves each hire a team has selected before the person is employed. The approval sits in Talent acquisition, in [new-hire intake](../capabilities/new-hire-intake.md).
2. The approval tests the hire against **specific published conditions of employment** and nothing else.
3. A hire may be declined only where a published condition is not met.
4. The background check and the approval come before the employment agreement: an agreement is prepared and signed only for an approved hire.
5. Employment eligibility is verified after the offer is accepted, and before or at the start of work. The hire is approved on condition that eligibility is verified.
6. Otherwise the Management Team **does not substitute its judgment for the team's**. The choice of person stays with the team ([the team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)).
7. The offer to the selected person is made by the Management Team, in Talent acquisition, on the team's selection. The corporation is the employer; the offer carries the published role, its base pay and the published conditions of employment, and does not reopen the team's choice.

## Where it comes from

Management Team domain map, Decisions from review, "Does new-hire intake approve the hire a team has selected?" "Do the checks and the approval of a hire come before or after the employment agreement?" and "When is employment eligibility verified, given that the other checks come before the employment agreement?", and the matching row in the Product Team domain map (decided 4 December 2026).

Point 7 comes from the same table, "Who makes the offer to the person a team has selected: the team or the Management Team?", and the matching row in the Product Team domain map (decided 4 December 2026). Its place in the order was settled later (mgmt-094): new-hire intake receives the selected person; the offer, conditional on the published conditions, is made and accepted; eligibility verification and the background check follow; then the approval, then the employment agreement.

The decision gives a background check and the right to work in the jurisdiction as examples of conditions that insurance, risk or the law are expected to require. They are examples, not the list: the conditions are still to be defined.

## Classification

`application-policy`: the approval and its limit are Durion's choice. The individual conditions will each have their own kind when they are defined; one that a law requires is an `external-constraint` and needs its source.

## How it fits the design rules

The context-map design rules say interfaces to Product Teams are never routine approval gates, and that the only constraints a team must accept as they are include legal and financial obligations. This approval is limited to published conditions of that kind; it is not a review of the team's choice.

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employment-eligibility`](../../../management/rag/sources/research-notes/employment-eligibility.md): research note on employment eligibility verification, with its sources listed in the Management RAG manifest.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

- The list of conditions, and where each comes from (an insurer, Risk & Compliance, or a law, with the jurisdiction named: US federal and state first, then Canada).
- The checks are candidate capabilities only ([employment eligibility verification](../capabilities/employment-eligibility-verification.md), [pre-employment background check](../capabilities/pre-employment-background-check.md)).
- Whether the conditions are known to the team before it selects (published with the hiring procedures) or only tested at intake. The context-map link carries them out to the teams with the procedures.
- When a hire is declined on a published condition, the conditional offer lapses, no agreement is prepared and the team's hiring journey returns to selection, then sourcing (mgmt-095). What happens to the vacancy itself is not recorded.
