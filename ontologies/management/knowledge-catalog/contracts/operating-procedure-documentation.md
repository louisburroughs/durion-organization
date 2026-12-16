---
id: mgmt:catalog/contract/operating-procedure-documentation
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/operating-procedure-documentation
graph_nodes: [mgmt:capability/operating-procedure-documentation]
sources:
  - mgmt:catalog/capability/operating-procedure-documentation
  - mgmt:catalog/specification/operating-procedure-documentation
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - CLAUDE.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
---

# Operating procedure documentation: capability contract

Promises every team that an operating rule or procedure found in the organization ontology's knowledge catalog was decided, has a named owner who approved its text, and holds no personal data; and promises the capability that set the rule that nothing is published as its rule without that. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A change need raised here | That a rule is due for review, a law has changed, a gap was exposed or a team asks for a change; never a case about a person. Passed on, not taken in: the capability that sets the rule takes it (Strategy & Governance 3) | Governance; Compliance (published obligations, journey stage 1); a team, as a request. Open: no row for a team's request | no | when one is raised here |
| The decided rule or procedure | The change as drafted by the capability that sets the rule (Strategy & Governance 3) | The Governance capability that set it (for example Reserved authority definition, Code of conduct stewardship, Conflict-of-interest rule setting, Disclosure policy, TMLU procedure stewardship) | no | always, for documentation |
| That the rule is decided | That the Management Team has agreed the change (Strategy & Governance 3); for a rule defining reserved authority, the board's approval as well (Strategy & Governance 1) | The Management Team's consensus decision (journey stage 4); Board reporting for a rule in the board's reserved set | no | before publication |
| *Proposed.* The named owner of the rule | Which role owns the rule. Open (entry, open question 1) | Open | no | before the text is approved |
| *Proposed.* The owner's approval of the text | A role holder's decision | The named owner (graph, mode reason; candidate) | no | before the text is authoritative |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The passed-on change need | Which rule it concerns | The Governance capability that sets that rule (Strategy & Governance 3) | no |
| *Proposed.* The written text, awaiting approval | A draft; never the rule | The named owner | no |
| The published rule or procedure, with its named owner | A catalog entry | Every team (the organization ontology); Internal corporate announcements, for the announcement (journey stage 5, same domain) | no |

## Preconditions

1. For a rule to be documented: its decided text exists, from the capability that set it ("A decided rule is documented with a named owner and published").
2. For a rule to be published: a decision on it is recorded ("A rule nobody has decided is not documented as a rule").
3. *Proposed.* For a text to be approved: the rule has a named owner ("A decided rule is documented with a named owner and published"). Open: none is named yet.
4. *Proposed.* For a text to be authoritative: the named owner has approved it ("Text the named owner has not approved is not authoritative").

## Guarantees

1. A published rule or procedure is in the knowledge catalog with its named owner ("A decided rule is documented with a named owner and published").
2. *Proposed.* A text the named owner has not approved is never given as the rule ("Text the named owner has not approved is not authoritative").
3. A draft nobody has decided is never published as an operating rule ("A rule nobody has decided is not documented as a rule").
4. No personal data is documented: the catalog describes kinds of fact only ("No personal data is documented").
5. Documentation decides and changes no rule: the text states the recorded decision (entry).
6. An agreed rule comes into force when it is published here, and not before ("An agreed rule comes into force when it is published"; Strategy & Governance 3).
7. A change need raised here is passed to the capability that sets the rule; nothing is drafted or published on the need alone ("A change need is passed to the capability that sets the rule").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); all are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft is put forward for documentation and no decision on the rule is recorded | `mgmt.not-ready.operating-rule-not-decided` | Nothing is published as a rule (guarantee 3) | Takes the draft to the decision |
| *Proposed.* A written text is to be published and its named owner has not approved it | `mgmt.not-ready.operating-rule-text-not-approved-by-owner` | The text is not authoritative (guarantee 2) | Takes the text to the named owner |
| *Proposed.* The named owner declines the written text | `mgmt.declined.operating-rule-text-not-approved-by-owner` | The text does not stand. *Proposed:* the catalog is unchanged | Writes the text again from the recorded decision |
| *Proposed.* A rule is to be documented and nobody is named as its owner | `mgmt.undecided.operating-rule-owner-not-named` | Nothing is published | Stops and raises the open question (entry, open question 1) |
| The text would name a person or hold a fact about a person | `mgmt.not-permitted.personal-data-in-organization-ontology` | The fact is left out (guarantee 4) | Describes the rule by kinds of fact; the record stays with the subdomain that holds it |
| *Proposed.* A rule or procedure is asked for and none is published | `mgmt.not-found.operating-rule-not-documented` | No draft is given in its place | Asks the capability that sets the rule whether one is in force |
| *Proposed.* A decided rule contradicts an entry already in the catalog and no rule says which stands | `mgmt.undecided.operating-rule-contradicts-catalog` | Open | Stops and raises the open question |

## Rules enforced

- Repository guidance (`CLAUDE.md`, layer flow; not a catalog entry): preconditions 1 and 2, guarantee 3.
- Operating model, "Management ontology and corporate constitution" ("It holds no personal data"), and `CLAUDE.md` working agreements: guarantee 4.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: a legal obligation is cited from the register, not restated.
- Guarantee 2 and preconditions 3 and 4 rest on the graph's mode reason (candidate; the capability itself is a proposal).

## Related capabilities

Edges inside `mgmt:journey/operating-rule-revision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Operating procedure documentation | requires | Reserved authority definition (`mgmt:capability/reserved-authority-definition`) | Precondition 1: the decided text comes from the capability that set the rule (stages 2 and 5) |
| Operating procedure documentation | requires | Code of conduct stewardship (`mgmt:capability/code-of-conduct-stewardship`) | The same |
| Operating procedure documentation | requires | Conflict-of-interest rule setting (`mgmt:capability/conflict-of-interest-rule-setting`) | The same |
| Operating procedure documentation | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 2: a rule is published only once the decision on the revision is recorded (stages 4 and 5) |
| Operating procedure documentation | precedes | Onboarding and feedback training and materials (`bss:capability/onboarding-and-feedback-materials`) | Publication (stage 5) comes before the update of the materials that teach the rule (stage 6) |
| Operating procedure documentation | parallel_with | Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | Both are in stage 5, "Documentation and publication"; no source gives an order |

The `requires` edges to Disclosure policy and TMLU procedure stewardship (the other two rule-setting capabilities of stage 2) are the same in kind; they are not this run's capabilities and are reported in the notes for their contracts.

## Links

- Capability entry: [`../capabilities/operating-procedure-documentation.md`](../capabilities/operating-procedure-documentation.md)
- Specification: [`../specifications/operating-procedure-documentation.feature`](../specifications/operating-procedure-documentation.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Responsibilities confirmed in review: "This organization ontology repository (`durion-organization`) and its tooling" sits in Governance; steward survey, Strategy & Governance 1 and 3.
- Cross-domain contracts it relies on: none. No context-map row carries a published rule as such to another team; each rule travels on its own row (for example "TMLU procedures", "Code of conduct and conflict-of-interest rule").

## Open questions

1. Who the named owner is, and whether the owner's approval and the catalog steward's approval are one act (entry, open questions 1 and 2). Preconditions 3 and 4 cannot be met until then.
2. Settled on 7 December 2026 (Strategy & Governance 3): taking in a change need belongs to the capability that sets the rule; a need raised here is passed on (guarantee 7). Stage 1 of the journey still uses this capability.
3. The graph relates the capability to the Technical Team's Ontology engineering methods and to Standards; no context-map row from the Technical Team carries modelling and cataloguing methods to Governance by that name. Needs agreement from `tech-knowledge-engineering` and `mgmt-shared-operations`.
