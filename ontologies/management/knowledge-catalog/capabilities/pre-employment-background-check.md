---
id: mgmt:catalog/capability/pre-employment-background-check
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/pre-employment-background-check]
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, hire approval)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:rag/research-note-background-checks
---

# Pre-employment background check

**Proposal.** This capability is proposed by the Human Resources domain agent to close a gap; it is in the graph as a candidate (`basis: proposal`) and is not agreed.

Has a background check carried out on a person a team has selected, where a published condition of employment calls for one, and reports whether the condition is met. It does not approve or decline the hire: that sits in [new-hire intake](new-hire-intake.md).

## Where it sits

Proposed: Employment & separation subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The alternative is Talent acquisition, beside intake; see Open questions. The approval itself stays in Talent acquisition, as the recorded decision says.

It is not part of Business Support's preliminary candidate screening, which is advisory and happens before the team selects ([screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)). By decision, screening never includes a background check; see Open questions.

## Roles

Candidates from the graph; none is agreed.

- Accountable (proposed): Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing (proposed): People and pay framework steward (receives the result for the approval at intake); Corporate buyer (buys the screening provider for the corporation); Privacy officer, Business Support (privacy requirements for the provider and the result).

## How it is done

Proposed. Mode: AI-led and human-approved. Provider: third-party. Reason: an outside screening provider carries out the check; Durion's part is to order it, read the result against the published condition and have a role holder confirm whether the condition is met.

## Starts when

A team has handed over the person it has selected, and a published condition of employment calls for a background check.

## Ends when

Intake has been told whether the condition is met.

## Exceptions

Settled by a recorded decision:

- The condition is not met: intake declines the hire on that condition, and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)).
- The check turns up something no published condition covers: it is not a ground for declining the hire (same policy).

Not settled; each is an open question:

- The person does not agree to the check, or disputes its result.
- The check cannot be completed, or is late.

## Rules it depends on

- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Conditions of employment publication](conditions-of-employment-publication.md) (proposed capability): the condition this check tests, and what it may cover.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Check results are personal data and are never stored in this repository.
- External parties always connect through an anti-corruption layer (context-map design rules): a screening provider would be a new external party.
- The retention schedule and legal holds reach everything Durion holds; whoever holds the record carries out the rule (Management and Business Support domain maps, Decisions from review).

## Used by

Proposed:

- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment".
- `mgmt:journey/new-hire-employment`, stage 3.

## Specification

[`../specifications/pre-employment-background-check.feature`](../specifications/pre-employment-background-check.feature)

## Contract

[`../contracts/pre-employment-background-check.md`](../contracts/pre-employment-background-check.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. Outside evidence was missing; part is now gathered (see Evidence). Original note: outside evidence is missing: what the law allows and requires for a background check on a person to be employed (what may be checked, the person's part in it, what must happen before a hire is declined on a result), in the US (federal, and the states where people work, which are not listed) and then in Canada. Nothing here states it.
2. A background check is not yet a published condition: the decision gives it as an example only. What a check covers, and for which roles, belongs to the condition and is not defined here.
3. Whether an insurer requires a check, and for which roles: insurers connect to Enterprise risk; needs agreement from `mgmt-risk-compliance`.
4. *Decided (4 December 2026):* a background check sits only here, after selection; Business Support's preliminary screening never includes it (Business Support and Management domain maps, Decisions from review). Whether screening includes a reference check is still open.
5. Where the capability sits: Employment & separation (proposed) or Talent acquisition (beside intake).
6. Order. *Decided (4 December 2026):* the background check and the approval come before the employment agreement; employment eligibility is verified after the offer is accepted and before or at the start of work, and the hire is approved on condition that it is verified. In `mgmt:journey/new-hire-employment` the background check and approval are stage 3, the agreement stage 4 and eligibility verification stage 5 (the offer is a candidate stage 2). *Decided (4 December 2026):* the Management Team, in Talent acquisition, makes the offer on the team's selection (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"). Whether the check comes before or after the offer is still open: that decision leaves the order to the journey. *Proposed:* the check starts after the selected person accepts a conditional offer, which would make the offer stage 2 and the check and approval stage 3 ([Offer of employment](offer-of-employment.md), "Proposed order", with the evidence that bears on it: `mgmt:rag/research-note-background-checks`, findings 2, 4, 6, 12 and 15; US federal only, no state surveyed).
7. The screening provider: who buys it (Procurement buys for the corporation), the vendor security and privacy requirements it must meet, and the new external-party link in the context map. Needs agreement from `mgmt-shared-operations` and `bss-data-management-security`.
8. "Personal data stays inside this domain" as written does not allow for a provider holding the result outside Human Resources; how far the statement reaches is already open (new-hire intake, open question 5).
9. What the team is told when a hire is declined on this condition, given that the result is personal data.
10. Where the result is kept, for how long and who may see it: needs agreement from `bss-data-management-security`.
11. What the person is told and may do when the condition is not met.
12. No state model is written: the states of a check are not recorded.
