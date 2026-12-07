---
id: bss:catalog/contract/restricted-repository-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/restricted-repository-management
graph_nodes: [bss:capability/restricted-repository-management]
sources:
  - bss:catalog/capability/restricted-repository-management
  - bss:catalog/specification/restricted-repository-management
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/applicant-record-keeping
  - bss:catalog/contract/access-provisioning
  - bss:catalog/contract/records-disposal
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
---

# Restricted repository management: capability contract

Promises whoever has a sensitive company record to keep with restricted access that a restricted repository holds it, organised under rules the Records manager owns; that access to it is granted only through Identity & access management; and that keeping it there neither takes it out of the retention schedule or a legal hold nor disposes of it. Written for one journey: keeping and disposing of applicant records (`bss:journey/applicant-record-lifecycle`, stage 1). It was decided on 7 December 2026 (Business Support steward survey, People Enablement 2) that the applicant record is held in Candidate screening support, not in a restricted repository provided here, so the contract is stated for any other record a restricted repository holds. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The repository rules | For a kind of record: that a restricted repository is provided for it, and how records in it are organised and controlled | Records manager (graph mode reason: "a role owns the rules") | no | always. None is written yet |
| The record put forward | That a record of a named kind is to be kept with restricted access, and the record itself | Open; no context-map row carries it (open question 2). Never an applicant record, which Candidate screening support holds (People Enablement 2) | yes where the record is about a person | to place a record |
| The Records manager's decision on a case the rules do not cover | That the Records manager decided how the case is handled. Open: what may be decided (open question 3) | Records manager | Open | when the rules do not cover the record |
| The access held on the repository | Who holds access to the records in a restricted repository | Identity & access management (context map: "access to restricted records") | yes; held in Identity & access management | to keep the repository controlled |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Whether a restricted repository is provided for a kind of record | That one is provided and under which rules, or that none is | Whoever asks. Open outside the domain (open question 2) | no |
| The record held in the restricted repository | That the record is held there, organised as the rules say | Stays in the restricted repository, in Records management & retention's custody. Open: whether the depositor remains its holder (open question 1) | yes where the record is about a person |
| The record of the deposit | That a record of a kind was placed, when and under which rules. Never the record's content | Held in Records management & retention; the depositor | Open: yes where it names the person the record is about |
| The case for the Records manager | That a record was put forward that the rules do not cover | Records manager | Open, as above |

No record is ever placed in the organization ontology. This file names kinds of fact only and holds no personal data.

## Preconditions

1. To place a record: the Records manager has set the repository rules for the kind of record (scenario "A restricted repository is provided for a kind of sensitive company record", Given). Not yet true: no rule is written (entry, open question 3).
2. To place a record: the record put forward is of a kind the rules cover; otherwise the case goes to the Records manager (scenario "A case the repository rules do not cover goes to the Records manager").
3. For access to a restricted record: the access policy sets it and Identity & access management grants it (`bss:catalog/policy/access-follows-access-policy`; scenario "Access to a restricted record is controlled through Identity & access management"). Not yet true: the access policy has no content.

## Guarantees

1. A record placed in a restricted repository is held there, organised as the repository rules say, and never in the organization ontology ("A restricted repository is provided for a kind of sensitive company record").
2. No access to a restricted record is granted here; access is granted, reviewed and revoked in Identity & access management under the access policy ("Access to a restricted record is controlled through Identity & access management").
3. A record in a restricted repository stays under the retention schedule and within reach of any legal hold ("A restricted record stays under the retention schedule and legal holds").
4. Nothing is disposed of by this capability; disposal at the end of a period sits in Records disposal, or with the record's holder (same scenario; `bss:catalog/contract/records-disposal`).
5. A record the rules do not cover is not placed by rule; the case goes to the Records manager ("A case the repository rules do not cover goes to the Records manager").
6. Whether a restricted repository is provided for a kind of record, and the record of a deposit, can be read afterwards; reading them shows no record's content (Outputs; *Proposed* shape, no scenario covers it).
7. No applicant record is placed in a restricted repository provided here; Candidate screening support holds it during screening and carries out Records management & retention's rules on it, disposal of a non-hire record included ("An applicant record stays with Candidate screening support"; Business Support steward survey, People Enablement 2).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A record is put forward and no repository rules are set for its kind | `bss.not-ready.repository-rules-not-set` (*new*) | Nothing is placed by rule (precondition 1) | Asks the Records manager to set the rules |
| It is asked which restricted repository holds a kind of record and none is provided for it | `bss.not-found.no-restricted-repository-for-record-kind` (*new*) | Nothing is stated as provided | Asks the Records manager; keeps the record where it is held |
| A record is put forward that the rules do not cover | `bss.not-ready.repository-case-awaits-records-manager` (*new*) | The record is not placed by rule; the case is with the Records manager (guarantee 5) | Waits for the Records manager. Open: what may be decided |
| It must be told whether a kind of record is sensitive enough for a restricted repository | `bss.undecided.sensitive-record-kinds-not-defined` (*new*) | No kind is assumed in or out | Stops and raises the open question (entry, open question 2) |
| An applicant record is to be placed in, or is asked for from, a restricted repository | `bss.declined.applicant-record-held-in-screening` (*new*, replaces `bss.undecided.applicant-record-in-restricted-repository`) | The applicant record stays held in Candidate screening support (guarantee 7) | Keeps the record in Candidate screening support, which carries out the retention rules and disposal |
| Access to a restricted record is asked of this capability | `bss.declined.access-not-granted-by-repository-management` (*new*) | No access is granted (guarantee 2) | Asks Identity & access management (Access provisioning) |
| No access policy sets who may see the restricted records | `bss.undecided.access-policy-not-defined` | Nothing is granted by rule | Stops and raises the open question |
| Disposal of a record in a restricted repository is asked of this capability | `bss.declined.repository-management-disposes-of-nothing` (*new*) | Nothing is disposed of (guarantee 4) | Uses Records disposal, or Non-hire record disposal for an applicant record its holder keeps |
| A record, a deposit or its record is to pass to or from a subdomain no context-map row links to Records management & retention for it | `bss.undecided.restricted-repository-handover-message` (*new*) | Nothing is reported as handed over on an unrecorded link | Stops and raises the open question (open question 2) |

`bss.declined.records-under-legal-hold` (existing) is raised by the capabilities that dispose of records, not here.

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: precondition 3; guarantee 2 and its errors.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantees 3 and 4.
- The graph's mode (deterministic, candidate; "a role owns the rules and handles exceptions"): precondition 1; guarantee 5.
- No external constraint is enforced. The RAG's one safekeeping point (US federal, ADA, medical examination results after an offer; `bss:rag/research-note-selection-and-applicant-records`, finding 5) is evidence and is not made a rule here.

## Related capabilities

Edges to capabilities of `bss:journey/applicant-record-lifecycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/restricted-repository-management` | parallel_with | `bss:capability/applicant-record-keeping` | Both are used at stage 1; no source orders them |
| `bss:capability/restricted-repository-management` | parallel_with | `bss:capability/access-provisioning` | Both are used at stage 1; no source orders them. The context-map row carries access to restricted records from Identity & access management |
| `bss:capability/restricted-repository-management` | precedes | `bss:capability/access-review` | Stage 1 before stage 3 |

Not reported, because the sources do not show it: `applicant-record-keeping requires restricted-repository-management` (that contract holds the record in Candidate screening support and names no repository; open question 1); any edge with `bss:capability/records-disposal` or `bss:capability/non-hire-record-disposal` at stage 6, which turns on the same question.

## Links

- Capability entry: [`../capabilities/restricted-repository-management.md`](../capabilities/restricted-repository-management.md)
- Specification: [`../specifications/restricted-repository-management.feature`](../specifications/restricted-repository-management.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md); [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none. The only context-map row is inside the domain (Identity & access management to Records management & retention, "access to restricted records"), where subdomains may share a model. No row links Candidate screening support (open question 2).

## Open questions

1. Whether the applicant record is kept in a restricted repository provided here, and who is then its holder (entry, open question 1). Needs agreement from `bss-people-enablement`.
2. No context-map row carries a record, a deposit or its record between Records management & retention and Candidate screening support or any other team's subdomain (entry, open question 4).
3. The repository rules are not written, and what the Records manager may decide for a case they do not cover is not recorded (entry, open question 3).
4. Which records count as sensitive, and what a "company record" is (entry, open question 2).
5. Who asks for access to a restricted repository, and whether the Records manager has a say (entry, open question 5). The access policy has no content.
6. Which system provides a restricted repository (entry, open question 6).
7. What the record of a deposit records about a person, and who may read it. Privacy & data protection has published no requirement for it.
8. What the law requires on safekeeping, in the US (federal beyond the one point in the RAG, and the states involved, not listed) and in Canada (entry, open question 7).
