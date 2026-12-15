---
id: bss:catalog/capability/non-hire-record-disposal
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/non-hire-record-disposal]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:rag/research-note-selection-and-applicant-records, mgmt:rag/research-note-background-checks, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)]
---

# Non-hire record disposal

Retains the records of candidates who were not hired for the period the retention schedule sets and then disposes of them in an evidenced way.

This capability is `basis: proposal` in the graph: no domain map names it. What the domain map does record is the rule it carries out (see Rules it depends on).

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. Candidate screening support holds the applicant record during screening and carries out Records management & retention's rules on it, disposal of a non-hire record included (decided 7 December 2026, steward survey People Enablement 2). The retention schedule, the disposal method and legal holds sit in Records management & retention; the retention rules for candidates' personal data come from Privacy & data protection (both in Data Management & Security). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/candidate-screener`.
- Contributing: none recorded on the capability. In `bss:journey/applicant-record-lifecycle` the retention and disposal stages also list `bss:role/records-manager`.
- On the team's side, in `pt:journey/member-hiring` stage 8: `pt:role/membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, with **AI-led and human-approved** as a secondary mode; **in-house**. "The retention schedule drives retention, disposal and the evidence by rule; a role approves exceptions such as records held for a dispute."

## Starts when

A hiring ends and there are candidates who were not hired (in `pt:journey/member-hiring`, stage 8, after the selected hire is handed over for employment). Retention starts when the team's event `pt:event/member-selection-and-hiring/hiring-ended` arrives, whatever its reason, "given up with nobody selected" included; the team sends it only once its consensus to end the hiring is in its decision record (decided 10 December 2026, third open register bss3-027).

## Ends when

The period the retention schedule sets has passed, the records of the candidates who were not hired have been disposed of, and there is evidence of the disposal.

## Exceptions

- A legal hold covers the records: they are not disposed of while the hold applies. Legal, Disputes & claims and Compliance may each request a hold from Records management & retention (domain map, Decisions from review).
- Records the team keeps itself: the retention schedule and legal holds reach "the records each team keeps itself", and "whoever holds the record carries out the rule". The team disposes of what it holds; Candidate screening support disposes of what it holds.
- The record of the person who was hired is not disposed of here; its hand-over for employment is outside this capability.
- Applicant records are never stored in this repository.

## Rules it depends on

No rule entry of People Enablement's own. The rules belong to the Data Management & Security domain and are recorded in the domain map but not yet written as catalog entries (see Open questions):

- "Retention rules and restricted repositories for company records. The retention schedule and legal holds reach everything Durion holds ...; whoever holds the record carries out the rule." (domain map, Records management & retention)
- "How far do legal holds and the retention schedule reach? Everything Durion holds ... Records management & retention sets the rules and whoever holds the record carries them out." (domain map, Decisions from review)
- "Who may request a legal hold?" (domain map, Decisions from review)
- "Retention follows privacy rules" (context map, section 1, Privacy & data protection → Records management & retention)

And one policy answer from The Board (third open register, P-18, 10 December 2026; draft): records of candidates not hired are kept **2 years** from the start, which is when the hiring ended and never before the decision not to hire, then disposed of, unless a legal hold applies. The 2 years meets the US federal minimum of 1 year (`bss:rag/research-note-selection-and-applicant-records`, findings 15 to 17; `bss:rag/research-note-hiring-and-eligibility-record-keeping`, findings 1 and 2). Still marked "needs evidence" for state rules (none checked, E-03 parked) and for any upper limit, which no note read again confirms.

## Used by

- `pt:journey/member-hiring`, stage 8, "Closing of the applicant record and disposal of unsuccessful candidates' records"
- `bss:journey/applicant-record-lifecycle`, stages 5 and 6
- `bss:journey/applicant-record-legal-hold`, stages 2 and 4
- `bss:journey/retention-and-disposal-cycle`, stage 5
- `bss:journey/member-hiring`, stage 8
- `tech:journey/member-hiring`, stage 8
- `mgmt:journey/mgmt-member-hiring`, stage 8

## Specification

[`../specifications/non-hire-record-disposal.feature`](../specifications/non-hire-record-disposal.feature)

## Contract

[`../contracts/non-hire-record-disposal.md`](../contracts/non-hire-record-disposal.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.
- [`bss:rag/research-note-hiring-and-eligibility-record-keeping`](../../../business-support/rag/sources/research-notes/hiring-and-eligibility-record-keeping.md): research note on hiring, eligibility and background-check record keeping (evidence pass, 11 December 2026), US federal, California and Canada federal.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. *Set 10 December 2026 (third open register, P-18):* 2 years from the end of the hiring, unless a legal hold applies. US federal: the 2 years meets the 1-year minimum, and no federal maximum was found (`bss:rag/research-note-selection-and-applicant-records`, findings 15 to 17; `bss:rag/research-note-hiring-and-eligibility-record-keeping`, findings 1 and 2). Still open: whether a state law sets a different minimum or maximum (evidence item bss3-089; the states involved are not listed, E-03 parked), and whether California or Canada set an upper limit (the note carries those findings and did not read them again).
2. Which system holds applicant records is not decided, so "evidenced disposal" has no defined form.
3. What counts as a non-hire record (applications, screening notes, the team's interview notes, a recruiting partner's shortlist), and whether a recruiting partner must also dispose of its copies, is not stated.
4. Whether a candidate may ask for earlier deletion, or for a copy, is a privacy question for Privacy & data protection and depends on the jurisdiction.
5. Catalog entries for the retention and legal-hold rules above are needed in the Data Management & Security domain; needs agreement from `bss-data-management-security`.
6. No state model is written: the sources describe the rule (retain, then dispose; hold suspends) but not a lifecycle with named states for an applicant record.
7. The capability is a proposal, not in the domain map. Should the Candidate screening support responsibility text mention applicant records? The decision of 7 December 2026 (People Enablement 2) makes Candidate screening support their holder, so the domain map text now trails it.
