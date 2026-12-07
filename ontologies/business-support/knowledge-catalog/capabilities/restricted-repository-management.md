---
id: bss:catalog/capability/restricted-repository-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/restricted-repository-management]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Records management & retention; Decisions from review, how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (section 1, Identity & access management to Records management & retention, access to restricted records)
  - ontologies/business-support/domain-models/journey-map.md (Keeping and disposing of applicant records, stage 1; Keeping a sensitive record in a restricted repository)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/applicant-record-keeping
  - bss:catalog/capability/access-provisioning
  - bss:rag/research-note-selection-and-applicant-records
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)
---

# Restricted repository management

Provides restricted repositories for sensitive company records and keeps them organised and controlled.

This entry is written for one journey only: keeping and disposing of applicant records (`bss:journey/applicant-record-lifecycle`, stage 1, "Opening of the applicant record with restricted access"). The other journeys that use the capability (custody of a sensitive record, production of records) are not covered here.

A restricted repository is a place where records are held, outside this ontology repository. No record, and no personal data, is ever stored in this repository (`CLAUDE.md`, working agreements).

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team: "Retention rules and restricted repositories for company records" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

Access to what a restricted repository holds is not controlled here. The context map carries "access to restricted records" from Identity & access management to Records management & retention, "Restricted records need controlled access", and the graph names Identity & access management for "control of access to restricted records". Both subdomains are in the same domain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: Access administrator (`bss:role/access-administrator`), "Access control for the restricted repositories".
- This journey's stage 1 names the Candidate screener (`bss:role/candidate-screener`, accountable for Applicant record keeping), the Access administrator and the Records manager.

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: repository structure and access controls are configured rules; a role owns the rules and handles exceptions.

## Starts when

In general: "A team or the Management Team has a sensitive company record that must be kept with restricted access" (trigger of `bss:journey/restricted-record-custody`).

For this journey: decided 7 December 2026 (Business Support steward survey, People Enablement 2) that Candidate screening support holds the applicant record during screening and carries out Records management & retention's rules on it, disposal of a non-hire record included. The applicant record is **not** kept in a restricted repository provided here, so this capability does not start for it.

## Ends when

A restricted repository is provided for the kind of record, organised under the rules the Records manager owns, and the records placed in it are held there with access controlled through Identity & access management. For applicant records nothing is provided here (People Enablement 2).

## Exceptions

Settled by a recorded decision, a context map or a catalog rule:

- Access to records in a restricted repository is granted, reviewed and revoked in Identity & access management under the access policy; no access is granted here ([policy](../policies/access-follows-access-policy.md); context map, "Restricted records need controlled access").
- A record in a restricted repository stays under the retention schedule and within reach of any legal hold: both reach everything Durion holds ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)). Keeping a record here disposes of nothing; disposal sits in Records disposal.
- The repository's structure and controls follow rules the Records manager owns; what the rules do not cover goes to the Records manager (graph mode reason, candidate).
- Original TMLUs for termination cases are held by the Management Team elsewhere, not in a restricted repository provided here (gap text of `bss:journey/restricted-record-custody`, stage 1; `CLAUDE.md`, working agreements).
- Applicant records are not kept in a restricted repository provided here: Candidate screening support holds them and carries out Records management & retention's rules on them, disposal of a non-hire record included (Business Support steward survey, People Enablement 2).

Not settled; each is an open question:

- Which records count as sensitive enough for a restricted repository (recorded gap).
- What the repository rules are, and what the Records manager may decide for a case they do not cover.
- How a record reaches a restricted repository from another domain or team: no context-map row carries it.
- What the law requires on the safekeeping of applicant records: the RAG holds one US federal point only (Open question 7).

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft). The access policy has no content yet.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): an applicant record is personal data; no requirement for it is published.

## Used by

- The graph still uses it at `bss:journey/applicant-record-lifecycle`, stage 1; that use is to be removed (People Enablement 2; a graph change for the Business Support knowledge steward, listed in `bss-people-enablement`'s notes).
- Also, per the graph and not covered by this entry: `bss:journey/restricted-record-custody` (stage 1) and `bss:journey/records-production` (stage 3).

## Specification

[`../specifications/restricted-repository-management.feature`](../specifications/restricted-repository-management.feature)

## Contract

[`../contracts/restricted-repository-management.md`](../contracts/restricted-repository-management.md) (draft)

## Open questions

1. **Is the applicant record kept in a restricted repository provided here?** Decided (People Enablement 2): no. Candidate screening support holds it and carries out Records management & retention's rules on it, so disposal of a non-hire record at stage 6 falls to Non-hire record disposal. Data Management & Security agrees.
2. **Which records count as sensitive enough** for a restricted repository is not defined (gap in `bss:journey/restricted-record-custody`, stage 1). "Company record" is defined nowhere, and whether an applicant record is one is not recorded.
3. **The repository rules are not written**: how a repository is organised, what is recorded about a deposit, and what the Records manager may decide for a case the rules do not cover.
4. **No context-map row** links Records management & retention with Candidate screening support (People Enablement), or with any other team's subdomain, for placing a record in a restricted repository. Inside the domain, the row from Identity & access management carries access only.
5. **The access policy has no content**, so who may see a restricted record has no rule to follow (Access follows access policy, open question 1). Who asks for access to a restricted repository, and whether the Records manager has a say in it, is not recorded.
6. **Which system provides a restricted repository** is not decided (the journey's gap names it for applicant records).
7. **What the law requires.** Evidence, not policy: the research note `bss:rag/research-note-selection-and-applicant-records` (US federal and Canada federal only) records one safekeeping point, finding 5: under the ADA (US federal, covered employers), the results of a medical examination made after an offer must be kept confidential in separate medical files. Whether an applicant record ever holds such results, and whether headcount brings Durion under the statute, are not recorded. The note states no general safekeeping or access-restriction duty for applicant records; US state law and Canadian provincial law were not surveyed. No legal rule is stated in this entry.
8. **A person's own record.** Whether a candidate may see or correct what a restricted repository holds about them is a privacy request (`bss:journey/privacy-request-handling`), outside this capability; no requirement is published.
