---
id: bss:catalog/capability/screening-criteria-definition
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/screening-criteria-definition]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:rag/research-note-selection-and-applicant-records, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)]
---

# Screening criteria definition

Agrees with the requesting team the criteria candidates are filtered against before screening starts.

This capability is `basis: proposal` in the graph: no domain map names it. The context map names "screening criteria" as part of the model People Enablement's subdomains share (section 2, "Inside each domain").

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. The screening guides come from People-practice training & materials; the role's requirements come from the requesting team's Membership & hiring. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/candidate-screener`.
- Contributing: `bss:role/people-practice-trainer` ("Screening guides and interviewing practice as the basis for the criteria").
- On the requesting team's side, in `bss:journey/member-hiring` stage 5: `bss:role/bss-membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Criteria are agreed in conversation with the requesting team and need judgement on job-relatedness and fairness; AI drafts and checks them." Before screening starts, the criteria are checked against the published hiring practices and US federal equal-employment rules by the screening role in Candidate screening support, which asks Regulatory & compliance advisory only when unsure (decided 7 December 2026, steward survey Team Management 2). Which publication holds "the published hiring practices" is not named.

## Starts when

A team with an open role has asked Business Support to screen candidates for it, and the role's requirements are available from the team. The request comes straight to Candidate screening support, not through Service request intake (decided 7 December 2026, steward survey People Enablement 1).

## Ends when

The criteria for the role have been agreed with the requesting team and checked against the published hiring practices and US federal equal-employment rules. Screening can then start against them.

## Exceptions

- No request from the team: no criteria are drawn up. Screening is a service a team asks for.
- The criteria are a filter for a preliminary screening. Agreeing them does not select or reject anybody and does not bind the team's hiring decision.
- No agreed criteria: no screening against them. The team may still run its own hiring; screening is not a gate.
- Criteria not checked: no screening against them. Regulatory & compliance advisory is asked only when the screening role is unsure; otherwise the check does not wait for it (Team Management 2).
- The check covers US federal equal-employment rules only; state rules are not covered because the states involved are not listed, and Canada is not covered.
- Not decided, so not specified: a change of the criteria once screening is under way; a change of framework or law while criteria are in use; correction of criteria after a challenged screening.

## Rules it depends on

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft)
- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft): the screening guides the criteria rest on follow the Management Team's role and pay frameworks.
- [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (pt)

## Used by

- `bss:journey/member-hiring`, stage 5, "Preliminary screening of candidates (on request)"
- `bss:journey/candidate-screening-request`, stage 2
- `bss:journey/new-team-hiring-readiness`, stage 3
- `bss:journey/people-practice-materials-upkeep`, stage 4
- `bss:journey/framework-or-law-change-realignment`, stage 3
- `bss:journey/screening-challenge-review`, stage 4
- `mgmt:journey/mgmt-member-hiring`, stage 5
- `mgmt:journey/hiring-procedure-maintenance`, stage 4
- `tech:journey/member-hiring`, stage 5

## Specification

[`../specifications/screening-criteria-definition.feature`](../specifications/screening-criteria-definition.feature)

## Contract

[`../contracts/screening-criteria-definition.md`](../contracts/screening-criteria-definition.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it. US federal and Canadian federal level only; whether the US federal statutes apply depends on headcount, which the repository does not record (research note, finding 14).

- [`bss:rag/research-note-selection-and-applicant-records`](../../rag/sources/research-notes/selection-and-applicant-records.md), US federal: finding 9 (a neutral selection practice that causes a disparate impact on a protected basis is unlawful unless job-related and consistent with business necessity); finding 8 (selection criteria that screen out or tend to screen out people with disabilities must be job-related and consistent with business necessity); finding 3 (age); finding 10 (the Uniform Guidelines' four-fifths measure of adverse impact, and records of impact); finding 7 (pre-employment information limited to what is essential to judge qualification; agency guidance).
- Same note, Canada federal: findings 18 and 19 (the Canadian Human Rights Act covers federally regulated employers; its grounds differ from the US list; most other workplaces fall under provincial law, not researched).

Still missing: the US states and Canadian provinces involved; any current EEOC position specific to software or AI in selection (research note, Gaps).

## Open questions

1. *Decided 7 December 2026 (Team Management 2):* criteria are checked before screening starts against the published hiring practices and US federal equal-employment rules, by the screening role in Candidate screening support (candidate role `bss:role/candidate-screener`), which asks Regulatory & compliance advisory only when unsure. Still open: which publication "the published hiring practices" means; state rules (states not listed); Canada. The gap recorded in `bss:journey/candidate-screening-request`, stage 2, now trails the decision.
2. `bss:journey/candidate-screening-request` stage 2 also uses the Management Team's Role competency definition. Whether criteria must stay within the competencies published for the role is not stated; needs agreement from `mgmt-human-resources`.
3. What happens when the team and Business Support do not agree on criteria. The criteria are the team's requirements, but no source says who has the last word on a criterion Business Support considers unfair.
4. Whether criteria may change once screening is under way, and what then happens to candidates already filtered.
5. Whether the agreed criteria are kept in the applicant record ([applicant record keeping](applicant-record-keeping.md)) and for how long.
6. For the Business Support Team's own hiring, no context-map row links Membership & hiring (Team Management) to Candidate screening support.
7. Does the advisory policy read "the requesting team" for every team? (policy, open question 1)
