---
id: mgmt:catalog/capability/offer-of-employment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/offer-of-employment]
sources:
  - "ontologies/management/domain-models/domain-map.md (Decisions from review, \"Who makes the offer to the person a team has selected: the team or the Management Team?\")"
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, "Who makes the offer to the person the team has selected?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/research-note-background-checks
  - mgmt:rag/research-note-employment-eligibility
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
---

# Offer of employment

**Proposal.** This capability is proposed by the Human Resources domain agent to carry a recorded decision; it is a candidate in the graph (`basis: proposal`) and is not agreed. The decision itself is recorded: the Management Team, in Talent acquisition, makes the offer on the team's selection. That the offer is a capability of its own, and where it falls in the order of checks, approval and agreement, are proposals.

Makes the corporation's offer of employment to the person a team has selected, carrying the published role, its base pay and the published conditions of employment, and records whether the person accepts. It does not choose, weigh or replace the person (that is the team's selection), does not approve or decline the hire (that sits in [new-hire intake](new-hire-intake.md)) and is not the employment agreement (that sits in [employment agreements](employment-agreements.md)).

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team, by decision (Management domain map, Decisions from review, 4 December 2026). (A subdomain says where the responsibility lives; it does not act.) The selected person is reached through the external-party link "Recruiters & candidates | Talent acquisition | Sourcing, interviews, offers" (Management context map).

*Proposed:* a capability of its own beside intake, instead of a part of intake or of employment agreements. Reasons: the acceptance of the offer is the moment a recorded decision times employment eligibility verification from, so it needs an output a contract can name; intake's contract is with the team, while the offer is made to the selected person; and the agreement sits in another subdomain (Employment & separation) and, by decision, exists only for an approved hire.

## Roles

Candidates from the graph; none is agreed.

- Accountable (proposed): People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`), the role accountable for intake.
- Contributing (proposed): Employment and separation officer (the offer's terms are the ones the employment agreement will carry).
- In the hiring journey, the team's Membership coordinator (Product Team) hands over the selected hire and does not make the offer.
- Who may make an offer that binds the corporation is a role question and is open (see Open questions).

## How it is done

Proposed. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason: the offer is assembled from what is already published (the role, its rate, the conditions), which is programmable; a role holder approves it before it is made, because it commits the corporation as employer.

## Starts when

A team has handed over the person it has selected for a published role, and intake has received the selected hire.

## Ends when

The selected person has accepted the offer, and intake has been told so; or the person has declined it.

## Order

**Decided (open register mgmt-094, confirmed 9 December 2026): the offer is conditional and comes first.** The order is: new-hire intake receives the selected person; the offer of employment, conditional on the published conditions of employment, and its acceptance; eligibility verification and the background check; hire approval on the published conditions only; the employment agreement; hand-over to the team on the first day. The list below was the earlier proposal (checks and approval, agreement, then eligibility); where it differs from this order, this order holds. The stage numbers of `mgmt:journey/new-hire-employment` are for the Management steward to set (see the notes of this apply).

**Earlier proposal (superseded in the details above, kept for its evidence).** Proposed order for `mgmt:journey/new-hire-employment` (nine stages; today the journey has eight and no offer stage):

1. Receipt of the selected hire from the team.
2. **Offer of employment on the team's selection, conditional on the published conditions of employment, and its acceptance** (new).
3. Checks and approval against the published conditions of employment (the background check where a condition calls for one; the hire is approved on condition that eligibility is verified).
4. Preparation and signature of the employment agreement, for an approved hire only.
5. Verification of employment eligibility, after the offer is accepted and before or at the start of work.
6. Opening of the employee record, including work location.
7. Set-up on payroll, tax withholding and benefits.
8. Provision of devices and accounts.
9. Handover to the team for onboarding.

How it fits the recorded decisions (Management domain map, Decisions from review, 4 December 2026):

- The background check and the approval still come before the employment agreement (stages 3 and 4).
- Employment eligibility is still verified after the offer is accepted and before or at the start of work (stage 5 after stage 2), and the hire is still approved on condition that it is verified (stage 3).
- The approval still tests published conditions only; the offer states those same conditions and adds none.
- The offer is made on the team's selection and does not reopen it.

What the evidence says about the order (evidence, not policy and not legal advice; US federal level only unless stated):

- The federal consumer-reporting rules require a stand-alone written disclosure and the person's written authorization before a background report is obtained, and a copy of the report and a rights summary before a hire is declined on it (`mgmt:rag/research-note-background-checks`, findings 2, 4 and 6). None of those findings requires an offer before the check, so they allow either order. With the offer first, the disclosure and authorization are sought from a person who already holds a conditional offer.
- Medical questions should not be asked before a conditional job offer (same note, finding 12), and some US states bar criminal-history questions until later in hiring (finding 15; no state was surveyed and the states where people work are not listed). An offer made before the check is the order that does not depend on which state the person is in; whether any state requires it is an open question.
- The person may complete the first part of the federal eligibility form any time after accepting the job offer and no later than the first day of work, and the employer's part is due within three business days of the start of work (`mgmt:rag/research-note-employment-eligibility`, findings 5 and 6). An employer taking part in the federal electronic verification programme may not use it to pre-screen applicants (finding 11). These fit eligibility verification after the acceptance.
- Canada (federal): no US-style disclosure and pre-adverse-action sequence was found, and meaningful consent to collection is generally needed (`mgmt:rag/research-note-background-checks`, finding 16); the employer asks for the Social Insurance Number within three days after employment begins (`mgmt:rag/research-note-employment-eligibility`, finding 20). Neither fixes the order of offer and check. Provincial law, which governs most employment, was not researched.
- Beyond the US and Canada the order would need its own check; not researched.

The alternative order (receipt, checks and approval, then an unconditional offer, then the agreement, then eligibility) is not taken (mgmt-094).

## Exceptions

Settled by a recorded decision:

- A published condition of employment is not met after the offer is made: intake declines the hire on that condition and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)), and no employment agreement is prepared. The offer is conditional on the published conditions, so it lapses by its own condition (open register mgmt-095).
- Eligibility is not verified: intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no employment agreement is prepared and nothing is handed to the team. The team is told the hire does not proceed and its hiring journey returns to selection, then sourcing (Product Team route). The legal effect on an offer already accepted is evidence, not decided here (open register mgmt-095).
- Every journey that reaches new-hire intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the offer, the published conditions and eligibility verification. A transfer between teams or a member exchange involves no new employment and uses none of them; it goes through Advancement outcome intake (open register mgmt-093).

Not settled; each is an open question:

- The selected person declines the offer, or does not answer.
- The selected person asks for terms other than the published role, base pay and conditions. The offer still carries the published ones; what happens to the hire is open.
- The team withdraws or changes its selection after the offer is made.
- No condition of employment is published yet when the offer is to be made.

## Rules it depends on

- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft), point 7: the offer.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the offer carries the published role and rate; base pay stays the published rate.
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- [Conditions of employment publication](conditions-of-employment-publication.md) (proposed capability): the conditions the offer states.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team): the offer does not reopen the choice.
- External parties always connect through an anti-corruption layer (context-map design rules): the selected person is an external party until employed.
- "Personal data stays inside this domain" (Management domain map, Human Resources). An offer and its acceptance are personal data and are never stored in this repository.

## Used by

Proposed:

- `mgmt:journey/new-hire-employment`, stage 2 (candidate; the order is proposed above and not decided).
- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment".
- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment" (the Product Team's agent owns that journey; a suggestion).
- The Technical Team's journey map has a stage "Offer and employment within corporate procedures" whose gap asks who makes the offer; the other teams' hiring journeys use intake in the same way. Whether they use this capability is for their agents.

## Specification

[`../specifications/offer-of-employment.feature`](../specifications/offer-of-employment.feature)

## Contract

[`../contracts/offer-of-employment.md`](../contracts/offer-of-employment.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.
- [`mgmt:rag/research-note-employment-eligibility`](../../../management/rag/sources/research-notes/employment-eligibility.md): research note on employment eligibility verification, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered. No evidence was gathered on the offer itself: what an offer must or may state, and whether an accepted conditional offer is itself a binding agreement, in any US state or in Canada.

## Open questions

1. **Closed** (open register mgmt-094): the offer is conditional and comes first; see Order.
2. The decision on order says the employment agreement is signed only for an approved hire "so no agreement exists that might have to be undone". In the decided order an accepted conditional offer exists before the approval. Whether such an offer counts, in law, as an agreement that would have to be undone when a condition is not met is not in the RAG and depends on the US state (and, in Canada, the province). A point for the steward, not resolved here.
3. Whether the offer is a capability of its own (proposed) or part of intake or of employment agreements.
4. Which role may make an offer that binds the corporation. The list of who may sign for or bind the company sits with Governance; a role question (Management domain map, open question 7). Needs agreement from `mgmt-strategy-governance`.
5. What the offer states beyond the published role, base pay and conditions (a start date, the team, the work location, benefits), and how long it stays open.
6. What the team is told and when: that the offer was made, accepted or declined. The acceptance is personal data held in Talent acquisition.
7. What happens when the person declines, does not answer, or asks for other terms, and what then happens to the vacancy and the team's selection.
8. Whether an offer can be made while no condition of employment is published (the same question is open for the approval).
9. **Closed** (open register mgmt-093): every journey that reaches intake for a person new to Durion as an employee uses it; a transfer or member exchange does not.
10. No state model is written: the states of an offer (made, accepted, declined, lapsed) are not recorded.
