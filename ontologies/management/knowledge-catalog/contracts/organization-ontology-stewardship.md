---
id: mgmt:catalog/contract/organization-ontology-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/organization-ontology-stewardship
graph_nodes: [mgmt:capability/organization-ontology-stewardship]
sources:
  - mgmt:catalog/capability/organization-ontology-stewardship
  - mgmt:catalog/specification/organization-ontology-stewardship
  - mgmt:catalog/contract/operating-procedure-documentation
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - CLAUDE.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
---

# Organization ontology stewardship: capability contract

Promises every team and every agent that reads the organization ontology that what it states as decided was decided, that each change was approved as its kind requires (the Governance rules role for an editorial or generated change, the Management Team's consensus for a scope or responsibility change), that the repository's checks pass on it and that it holds no personal data; and promises every team that no change moves a responsibility between teams without a recorded decision. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed change | What is to change in the repository and why; never a case about a person | A team, an agent or a reviewer (journey trigger; candidate). Open: no context-map row carries a team's proposal | no | when a change starts |
| A recorded decision | A row in a domain map's "Decisions from review" | The steward's answer; in the limits journey, the Management Team's decision on the limits (stage 4) | no | when the change states something as decided |
| A drafted change | A draft; never the organization ontology | The Durion Product Team, which produces the organization ontology (Strategy & Governance 3) | no | always |
| The result of the repository's checks | Pass or fail, per check | The repository's own tooling (`CLAUDE.md`, Checks); methods and validation tooling from the Technical Team's Knowledge Engineering (graph). Open: no context-map row | no | before a change is in the repository |
| The approval, or the return | For an editorial or generated change, the Governance rules role's decision; for a scope or responsibility change, the Management Team's consensus (Strategy & Governance 3) | Governance rules steward (candidate role); Consensus decisions & escalation (Management Team) | no | before a change is in the repository |
| Approval of a guideline | That Standards has approved a product-ontology guideline | Standards (context-map row "Approval of standards"; graph) | no | when a guideline is to be marked Established |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted change, awaiting approval | A draft | Governance rules steward | no |
| The organization ontology, changed | The maps, graphs, catalogs, agents, guidelines and tooling as they stand after the change | Every team and every agent that reads the repository | no |
| The return of a proposed change | That the change was not made, with the reasons | Whoever proposed it | no |
| A question for the steward | That a change would move a responsibility between teams, with the options | The steward. Open: who that is | no |

## Preconditions

1. For a change to state something as decided: the decision is recorded in a "Decisions from review" table ("A proposal is not recorded as a decision"; `CLAUDE.md`, invention rule).
2. For a change to be in the repository: it has been approved, an editorial or generated change by the holder of the Governance rules role and a scope or responsibility change by the Management Team's consensus ("A drafted change that is not approved is not in the organization ontology"; "An editorial or generated change becomes authoritative on the Governance rules role's approval"; "A scope or responsibility change becomes authoritative only on the Management Team's consensus"; Strategy & Governance 3).
3. For a change to be in the repository: the repository's checks pass on it ("A recorded decision is carried into the organization ontology"; `CLAUDE.md`, Checks).
4. For a product-ontology guideline to be marked Established: a recorded decision, the guideline having been proposed by the Technical Team and approved in Standards (`CLAUDE.md`, Product ontology guidelines) (entry, Exceptions).

## Guarantees

1. After an approved change, the organization ontology states what the recorded decision says, with its knock-on effects carried through ("A recorded decision is carried into the organization ontology").
2. A drafted change nobody has approved is never part of the organization ontology ("A drafted change that is not approved is not in the organization ontology").
3. A proposal is never stated as a decision; it stays marked as a proposal or a draft ("A proposal is not recorded as a decision").
4. No change moves a responsibility between teams without a recorded decision; the question goes to the steward ("A change that would move a responsibility between teams waits for a decision").
5. No personal data is kept in the organization ontology ("No personal data is kept in the organization ontology").
6. *Proposed.* Stewardship decides nothing about how Durion is organized: it carries recorded decisions and returns the rest. No scenario; from the entry.
7. A scope or responsibility change never becomes authoritative on one role holder's approval; it needs the Management Team's consensus ("A scope or responsibility change becomes authoritative only on the Management Team's consensus").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-permitted.personal-data-in-organization-ontology` exists; the others were new with this contract. `mgmt.undecided.ontology-change-approver` is no longer used (Strategy & Governance 3).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change states something as decided and no decision is recorded | `mgmt.not-ready.ontology-change-decision-not-recorded` | It stays a proposal or a draft (guarantee 3) | Takes the question to the decision, then records it |
| A drafted change is to be in the repository and it has not been approved as its kind requires (the Governance rules role for an editorial or generated change, the Management Team's consensus for a scope or responsibility change) | `mgmt.not-ready.ontology-change-not-approved` | The repository is unchanged (guarantees 2 and 7) | Takes the draft to the Governance rules role, or to the Management Team's consensus |
| The role holder returns the drafted change | `mgmt.declined.ontology-change-returned` | The repository is unchanged; the reasons are recorded | Drafts again from the recorded decision, or drops the change |
| The repository's checks do not pass on the drafted change | `mgmt.not-ready.ontology-checks-not-passed` | The change is not in the repository. Open: what happens if it was already approved | Corrects the draft and runs the checks again |
| *Proposed.* A change would move a responsibility between teams and no decision moves it | `mgmt.undecided.responsibility-move-between-teams` | The change is not made (guarantee 4) | Stops and puts the question to the steward, with the options |
| A change would name a person or hold a fact about a person | `mgmt.not-permitted.personal-data-in-organization-ontology` | The fact is left out (guarantee 5) | Describes it by kind of fact; the record stays with the subdomain that holds it |
| A guideline is to be marked Established and Standards has not approved it | `mgmt.not-ready.guideline-not-approved-in-standards` | The guideline stays Proposed | Takes the guideline to Standards |

## Rules enforced

- Repository guidance (`CLAUDE.md`: layer flow, invention rule, working agreements, checks, product ontology guidelines; not catalog entries): preconditions 1 to 4, guarantees 1 to 4.
- Operating model, "Management ontology and corporate constitution" ("It holds no personal data"), and `CLAUDE.md` working agreements: guarantee 5.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: a legal obligation is cited from the register, not restated.
- Precondition 2 rests on Strategy & Governance 3.
- No external constraint is enforced.

## Related capabilities

Edges inside `mgmt:journey/delegated-limit-setting`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Organization ontology stewardship | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 1: the limits are recorded as operating rules (stage 6) only once the decision on them (stage 4) is recorded |
| Organization ontology stewardship | parallel_with | Operating procedure documentation (`mgmt:capability/operating-procedure-documentation`) | Both are in stage 6, "Recording of the limits as operating rules"; no source gives an order |
| Delegated limits publication (`bss:capability/delegated-limits-publication`) | precedes | Organization ontology stewardship | Stage 5 comes before stage 6; neither contract takes the other's result as a precondition |

## Links

- Capability entry: [`../capabilities/organization-ontology-stewardship.md`](../capabilities/organization-ontology-stewardship.md)
- Specification: [`../specifications/organization-ontology-stewardship.feature`](../specifications/organization-ontology-stewardship.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, "Responsibilities confirmed in review": "This organization ontology repository (`durion-organization`) and its tooling" sits in Governance; steward survey, Strategy & Governance 3 (the Durion Product Team produces the ontology; who approves which kind of change).
- Cross-domain contracts it relies on: none. The row "Approval of standards" (Governance to Standards) crosses two domains of one team and has no contract yet; no row carries ontology methods and tooling from the Technical Team to Governance.

## Open questions

1. Settled on 7 December 2026 (Strategy & Governance 3): the Governance rules role approves editorial and generated changes, the Management Team's consensus scope and responsibility changes. Where the line between the two kinds falls for a given change is not recorded.
2. The boundary with Operating procedure documentation (entry, open question 3). Until it is settled the two contracts overlap on an operating rule's text.
3. The rules enforced are repository guidance, not catalog rules (entry, open question 2).
4. Nothing is promised about the proposed constitution: its content and how it is ratified are not recorded (entry, open question 4).
5. Guarantee 6 has no scenario.
