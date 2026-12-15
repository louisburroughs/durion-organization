---
id: mgmt:catalog/capability/conditions-of-employment-publication
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/conditions-of-employment-publication]
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, hire approval)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/research-note-employment-eligibility
  - mgmt:rag/research-note-background-checks
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-089)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
---

# Conditions of employment publication

Keeps the specific conditions of employment a hire must meet, each with its source, and publishes them to the teams with the hiring procedures. It does not decide a hire: the approval against the conditions sits in [new-hire intake](new-hire-intake.md).

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) It sits beside [hiring procedures](hiring-procedures.md), which carry the conditions out to the teams (Management context map, Product Teams and Talent acquisition).

## Roles

- Accountable (proposed): People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing (proposed): Compliance officer (conditions a law requires, with jurisdiction and source); Enterprise risk officer (conditions an insurer or the risk position requires); Privacy officer, Business Support (privacy requirements for what a condition asks of a person).
- The team's Membership coordinator (Product Team) receives the published conditions with the hiring procedures.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Proposed. Mode: AI-led and human-approved. Provider: in-house. Reason: AI can draft each condition from its source and keep the published list current; a role holder approves every condition because a hire can be declined on it.

## Starts when

A source calls for a condition, or changes one: an insurer, the risk position or a law (the three kinds of source the recorded decision names as examples).

## Ends when

The condition is published with its source, where the teams find the hiring procedures.

## Exceptions

Settled by a recorded decision:

- A condition that is not published is not a ground for declining a hire ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)).

Not settled; each is an open question:

- A condition changes while a hire is between selection and approval.
- A condition applies only in some places (a US state, Canada) or only to some roles.

## Rules it depends on

- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- "Hiring must be lawful": Compliance sends employment rules to Talent acquisition (Management context map).
- Insurers connect to Enterprise risk, not to Human Resources (Management context map, external parties). Enterprise risk passes the conditions insurers and the risk position require to Talent acquisition (Management context map).

## Used by

- `pt:journey/member-hiring`, stage 3, "Opening of the vacancy within corporate hiring procedures".
- `mgmt:journey/new-hire-employment`, stages 2 and 3.

## Specification

[`../specifications/conditions-of-employment-publication.feature`](../specifications/conditions-of-employment-publication.feature)

## Contract

[`../contracts/conditions-of-employment-publication.md`](../contracts/conditions-of-employment-publication.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employment-eligibility`](../../../management/rag/sources/research-notes/employment-eligibility.md): research note on employment eligibility verification, with its sources listed in the Management RAG manifest.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. The list of conditions is not defined, and this entry does not define it. Each condition needs its source and, where the source is a law, the jurisdiction (US federal and the states involved first, then Canada). Outside evidence is in the RAG at US federal and Canadian federal level only (see Evidence); no state or provincial rule.
2. Whether the conditions are one published list or a part of the hiring procedures, and where they are published (the company intranet is recorded for roles and pay only).
3. **Closed** (open register mgmt-089): Compliance's obligations register is the single source for any condition required by law; this capability publishes the condition citing its register entry, without restating the legal text, with the graph edge `relates_to` `mgmt:capability/obligations-register-publication`, role "source of a legally required condition". A condition Durion sets itself is published here alone.
4. *Decided (4 December 2026):* an insurer's requirement reaches this capability through Enterprise risk, on the link "Conditions insurers and the risk position require" from Enterprise risk to Talent acquisition (Management context map and domain map, Decisions from review).
5. Whether the hiring procedures, the team budget or the published rate count as conditions (open question 1 of new-hire intake).
6. **Closed** (open register mgmt-093): every journey that reaches new-hire intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the published conditions; a transfer or member exchange involves no new employment and uses none of them (Advancement outcome intake).
7. Whether teams know the conditions before they select or only meet them at intake (open in the policy; the context map sends them out with the procedures).
8. What a condition may ask of a person is limited by privacy and equal-employment law that is not in the RAG; needs agreement from `bss-data-management-security` and `mgmt-risk-compliance`.
9. Which role approves a condition is a candidate only.
