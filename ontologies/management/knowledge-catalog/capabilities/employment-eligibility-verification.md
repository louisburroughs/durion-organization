---
id: mgmt:catalog/capability/employment-eligibility-verification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/employment-eligibility-verification]
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, hire approval)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/research-note-employment-eligibility
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-092)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-093)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
---

# Employment eligibility verification

**Proposal.** This capability is proposed by the Human Resources domain agent to close a gap; it is in the graph as a candidate (`basis: proposal`) and is not agreed.

Verifies that a person a team has selected may lawfully be employed in the jurisdiction where the person will work, where a published condition of employment calls for it, and reports whether the condition is met. It does not approve or decline the hire: that sits in [new-hire intake](new-hire-intake.md).

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (decided, open register mgmt-092: both checks stay in Employment & separation; new-hire intake in Talent acquisition receives the result, met or not met, and does not run them). (A subdomain says where the responsibility lives; it does not act.) The approval itself stays in Talent acquisition, as the recorded decision says. The employee record holds only the outcome (verified, when, and whether each published condition was met); the verification documents are not copied into it and stay in a restricted store inside Human Resources, held by Employment & separation, under the retention schedule of Records management & retention (open register mgmt-090).

## Roles

Candidates from the graph; none is agreed.

- Accountable (proposed): Employment and separation officer (`mgmt:role/employment-and-separation-officer`), the role named on stage 5 of `mgmt:journey/new-hire-employment`.
- Contributing (proposed): People and pay framework steward (receives the result for the approval at intake); Compliance officer (the obligation, its jurisdiction and its reporting).

## How it is done

Proposed. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason: the steps and the record can be programmed, but whether a person must examine the evidence is set by law that is not yet in the RAG (US federal and state first, then Canada), so a role holder does the verification until that is known.

## Starts when

A team has handed over the person it has selected, the person has accepted the [offer of employment](offer-of-employment.md) the Management Team makes on that selection, and a published condition of employment calls for the person's right to work in the jurisdiction to be verified.

## Ends when

Intake has been told whether the condition is met.

## Exceptions

Settled by a recorded decision:

- The condition is not met: intake declines the hire on that condition, and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)).

Not settled; each is an open question:

- The verification cannot be completed (the person does not provide what is needed, or it cannot be confirmed).
- The person's right to work is limited in time or changes after employment starts.

## Rules it depends on

- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Conditions of employment publication](conditions-of-employment-publication.md) (proposed capability): the condition this verification tests.
- "Hiring must be lawful": Compliance sends employment rules to Talent acquisition (Management context map).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Verification records are personal data and are never stored in this repository.
- The retention schedule and legal holds reach everything Durion holds; whoever holds the record carries out the rule (Management and Business Support domain maps, Decisions from review).

## Used by

Proposed:

- `pt:journey/member-hiring`, stage 6, "Hand-over of the selected hire for employment".
- `mgmt:journey/new-hire-employment`, stage 5, "Verification of employment eligibility, after the offer is accepted and before or at the start of work".

## Specification

[`../specifications/employment-eligibility-verification.feature`](../specifications/employment-eligibility-verification.feature)

## Contract

[`../contracts/employment-eligibility-verification.md`](../contracts/employment-eligibility-verification.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employment-eligibility`](../../../management/rag/sources/research-notes/employment-eligibility.md): research note on employment eligibility verification, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. Outside evidence was missing; part is now gathered (see Evidence). Original note: outside evidence is missing: what the law requires of the employer, by whom, when and with what record, in the US (federal, and the states where people work, which are not listed) and then in Canada. Nothing here states it. An earlier gap text in the graph named a US form; no source for it is in the RAG.
2. The right to work is not yet a published condition: the decision gives it as an example only.
3. **Closed** (open register mgmt-092): Employment & separation.
4. Order. **Decided** (open register mgmt-094): conditional offer first. Order: intake receives the selected person; the offer, conditional on the published conditions, and its acceptance; eligibility verification and the background check; hire approval on the published conditions only; the employment agreement; hand-over to the team on the first day. The stage numbers of `mgmt:journey/new-hire-employment` above are the earlier numbering. If eligibility is not verified, intake declines the hire on that published condition and on no other ground; the conditional offer lapses; no agreement is prepared and nothing is handed to the team (mgmt-095).
5. Whether a person must examine the evidence, and whether that can be done remotely for a remote workforce: depends on the law in question 1 and decides the mode.
6. Where the verification record is kept, for how long and who may see it: the retention rule sits in Records management & retention and the privacy rule in Privacy & data protection (Business Support); needs agreement from `bss-data-management-security`.
7. What Compliance tracks and reports about the verifications, and in what form (never individual data in enterprise risk signals).
8. **Closed in part** (open register mgmt-093): a transfer between teams or a member exchange involves no new employment and needs no verification; it goes through Advancement outcome intake. Every journey that reaches intake for a person new to Durion as an employee uses it. A move to another country is not decided.
9. No state model is written: the states of a verification are not recorded.
