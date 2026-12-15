---
id: mgmt:catalog/capability/hiring-procedures
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/hiring-procedures]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - bss:rag/research-note-selection-and-applicant-records
---

# Hiring procedures

Defines and publishes the hiring procedures every team follows when it selects and hires its own members. The procedures are a published constraint that teams hire within; they do not choose the person.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Employment and separation officer (employment-agreement and record steps within the procedures); Management Team membership steward (feedback from the Management Team's own use of the procedures).
- In the hiring journey, the team's Membership coordinator (Product Team) is the role that reads and follows the procedures.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and maintain the procedures; a role holder must approve them because every team is bound by them.

## Starts when

- A change in employment rules, a lesson from a hire or a team's request calls for the procedures to be defined or revised (journey `mgmt:journey/hiring-procedure-maintenance`).
- In the hiring journey, the capability is used, not started: a team that has identified a membership need opens a vacancy within the procedures as published.

## Ends when

Current hiring procedures are published and available to every team, and reflected in Business Support's hiring training and screening criteria.

## Exceptions

- No procedures are published yet. The operating model lists hiring procedures under "To define". What a team does meanwhile is not recorded (open question).
- A team's hire does not fit the procedures. The handling is not recorded (open question).

## Rules it depends on

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft).
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team).
- [Screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md) (Business Support Team).
- Employment rules from Compliance ("Hiring must be lawful", Management context map). No catalog entry yet: see Open questions.

## Used by

- `pt:journey/member-hiring`, stage 3, "Opening of the vacancy within corporate hiring procedures".
- `mgmt:journey/hiring-procedure-maintenance`, stages 2 and 4.
- Also, per the journey maps: the company-wide people strategy journey (Management, stage 6); the Management Team's own member hiring (stage 3); Business Support's training-material and framework-change journeys and its own hiring; the Technical Team's graduate hiring and its own hiring.

## Specification

[`../specifications/hiring-procedures.feature`](../specifications/hiring-procedures.feature)

## Contract

[`../contracts/hiring-procedures.md`](../contracts/hiring-procedures.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. The content of the hiring procedures is not defined (operating model, "To define"; Product Team domain map, open question 3). No scenario states what a procedure requires.
2. Which role approves the procedures, and whether the Management Team agrees them by consensus, is a candidate only (roles are parked: Management domain map, open question 7).
3. Where and how the procedures are published is not recorded. The domain map names the company intranet for roles and base pay, not for the procedures.
4. What "corporate personnel and budget procedures" includes beyond the hiring procedures. *Budget part settled (third open register, P-19, The Board, 10 December 2026):* a team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; no corporate approval; if it does not fit, the vacancy is not opened ([hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md), point 7). The personnel part is still not defined.
5. No capability collects the teams' feedback on the procedures (gap in `mgmt:journey/hiring-procedure-maintenance`, stage 1).
6. No agreed message tells Business Support's People Enablement when the procedures change (gap in the Business Support journey map).
7. Whether the same procedures cover a transfer from the Technical Team or a member exchange, or only an outside hire.
8. Outside evidence was missing; part is now gathered (see Evidence). Original note: outside evidence is missing for the employment rules the procedures must carry (US federal and state first, then Canada): see the phase 5 notes.
