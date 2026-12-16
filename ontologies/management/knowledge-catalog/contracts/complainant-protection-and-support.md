---
id: mgmt:catalog/contract/complainant-protection-and-support
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/complainant-protection-and-support
graph_nodes: [mgmt:capability/complainant-protection-and-support]
sources:
  - mgmt:catalog/capability/complainant-protection-and-support
  - mgmt:catalog/specification/complainant-protection-and-support
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/corrective-outcome-decisions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
---

# Complainant protection and support: capability contract

Promises a person who has raised a complaint that a person, not an AI agent, takes up their protection and support in Organizational well-being, follows it up after the outcome, and passes nothing about them outside Human Resources. It does not say which measures exist or when protection ends: neither is decided.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a complaint has been received | A fact about the complaint, so that protection can start | Employment & separation (complaint intake, governance report handling) or, *Proposed:* for a complaint about a Management Team member, Governance. Open: no context-map row carries it from Governance (entry, open question 3) | yes | always |
| The complainant needing protection and support | Who raised the complaint, handed over for protection | Employee relations investigator (graph edge "Hand-off of complainants needing protection from intake and investigation"); *Proposed:* from Governance, Open | yes | always |
| That an outcome has been reached | A fact about the complaint, so that protection is followed up | Corrective outcome decisions (Employment & separation), its contract's guarantee 5 | yes | when an outcome has been reached |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The protection and support record | That protection and support were taken up for the complainant, and their follow-up. Which measures it holds is Open (entry, open question 1) | Organizational well-being; held there | yes |
| *Proposed.* What the complainant is offered | Open (entry, open question 1) | The person who raised the complaint | yes |

## Preconditions

1. A complaint has been received and recorded by the subdomain that takes it in (Employment & separation, or Governance for a complaint about a Management Team member) ("A person takes up protection and support for the person who raised a complaint"; journey stage 1 before stage 2).
2. The person who raised it has been handed over for protection and support (same scenario; graph edge "Hand-off of complainants needing protection from intake and investigation"). From Governance, how is Open (entry, open question 3).
3. For a follow-up after the outcome: Organizational well-being has been told that an outcome has been reached ("Protection and support continue after the outcome is reached"; `mgmt:catalog/contract/corrective-outcome-decisions`, guarantee 5).

## Guarantees

1. *Proposed.* Protection and support are taken up by a person and never by an AI agent, and the record is kept in Organizational well-being ("A person takes up protection and support for the person who raised a complaint"; graph mode, human-only).
2. Protection and support for the person who raised a complaint about a Management Team member sit in Organizational well-being, although the complaint is received in Governance ("The person who raised a complaint about a Management Team member is protected in Organizational well-being"; journey stage 2).
3. Nothing in this capability investigates the complaint, decides or changes its outcome ("The person who raised a complaint about a Management Team member is protected ..."; "Protection and support continue after the outcome is reached"; Decisions from review, employee relations).
4. Protection and support are followed up after an outcome is reached ("Protection and support continue after the outcome is reached"; `mgmt:journey/conduct-complaint`, stage 6).
5. Nothing about the individual complainant is passed to a team, to another domain or to Enterprise risk; Enterprise risk receives people-risk signals only in aggregate ("Nothing about an individual complainant leaves Human Resources"; `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`).
6. Protection starts once, at intake, for anyone intake accepts (employees, former employees, applicants and contractors) and for a person reporting about Governance; it is not started again when an investigation opens ("Protection starts once, at intake"; steward survey Human Resources 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No complaint is recorded as received for the person handed over | `mgmt.not-ready.complaint-not-received` | Nothing is taken up on this contract | Has the complaint taken in first (complaint intake, or Governance for a Management Team member) |
| *Proposed.* The complainant of a complaint received in Governance is to be handed to Organizational well-being | `mgmt.undecided.complainant-handover-from-governance-not-agreed` | Nothing about the complainant is taken from Governance over an assumed route | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Which protection or support measure applies is asked | `mgmt.undecided.protection-measures-not-defined` | The take-up is recorded; no measure is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Protection and support are to be ended | `mgmt.undecided.protection-end-not-defined` | Protection continues; nothing is closed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The person who would protect is named in the complaint, or the complaint is about a C-level executive | `mgmt.undecided.protection-provider-party-to-complaint` | The person named takes nothing up on this contract | Stops and raises the open question (entry, open question 4) |
| A follow-up after the outcome is asked for and no outcome has been reached | `mgmt.not-ready.outcome-not-reached` | Protection continues as before; no follow-up is recorded | Waits for the outcome (corrective outcome decisions) |
| The complainant's protection record is asked for from outside Human Resources | `mgmt.not-permitted.complainant-protection-record-requested` | Nothing about the individual is returned (guarantee 5) | Asks for people-risk signals in aggregate (aggregate people-risk reporting) |
| *Proposed.* The protection and support record is asked for and none exists for the complaint | `mgmt.not-found.protection-record-not-found` | Nothing is returned | Checks which complaint is meant, or has protection taken up |

## Rules enforced

- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`: guarantee 5 and the error row on a request from outside Human Resources.
- The decision on employee relations (Management domain map, Decisions from review; no catalog rule): guarantees 1 and 3.
- The decision on complaints about Management Team members (Decisions from review; no catalog rule): guarantee 2.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Management member complaint intake (`mgmt:capability/management-member-complaint-intake`) | precedes | Complainant protection and support | Precondition 1: the complaint is received at stage 1 before protection at stage 2 of `mgmt:journey/management-member-complaint`. Order only: the hand-over from Governance has no context-map row, so `requires` is not shown |
| Complainant protection and support | parallel_with | Complaint investigation (`mgmt:capability/complaint-investigation`) | Graph description, "during and after its handling"; journey outcome, "the complainant is protected throughout" |
| Corrective outcome decisions (`mgmt:capability/corrective-outcome-decisions`) | triggers | Complainant protection and support | Precondition 3 and guarantee 4: being told an outcome is reached starts the follow-up (`mgmt:catalog/contract/corrective-outcome-decisions`, guarantee 5; `mgmt:journey/conduct-complaint`, stages 5 and 6) |

## Links

- Capability entry: [`../capabilities/complainant-protection-and-support.md`](../capabilities/complainant-protection-and-support.md)
- Specification: [`../specifications/complainant-protection-and-support.feature`](../specifications/complainant-protection-and-support.feature)
- Rules: [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: steward survey Human Resources 5. Management domain map, Decisions from review: "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?"
- Cross-domain contracts it relies on: none. The hand-overs it takes from Employment & separation stay inside Human Resources (shared kernel). No context-map row carries a complainant from Governance to Organizational well-being.

## Open questions

1. Which measures exist and when protection ends (entry, open questions 1 and 2). Guarantees 1 and 4 say protection is taken up and followed up, not what it consists of.
2. The hand-over from Governance to Organizational well-being (entry, open question 3) crosses a domain boundary with no context-map row. Reported, not invented.
3. Where a concern of adverse treatment for complaining goes (entry, open question 5). No input or output carries it.
4. What the law requires (entry, open question 7). No guarantee states a legal duty.
