---
id: mgmt:domain-model/review/operating-rule-revision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Revising an operating rule

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/operating-rule-revision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who decides an operating rule (the code of conduct, the conflict-of-interest rule, the definition of reserved authority): the Management Team's consensus alone, the CEO and the CTO, or with the board's approval? The journey's own gap: 'Which rules need board approval is not decided.' | Stage 4 of mgmt:journey/operating-rule-revision (whether Board reporting is added) and the outcome of three specifications (each now says only 'decided' or 'agreed'). |
| `mgmt-strategy-governance-1` | Is checking a particular person or decision against the conflict-of-interest rule (a board nominee, who decides a deadlock, who investigates a complaint) part of setting the rule, a capability of its own in Governance, or the applying team's? | The capability used at mgmt:journey/board-membership-change stage 2, escalated-deadlock-resolution stage 5 and management-member-complaint-investigation stage 2, and its owner. |
| `mgmt-strategy-governance-1` | Is the intake of a change need (stage 1) part of Operating procedure documentation, or of the capability that sets the rule concerned? | Stage 1 of mgmt:journey/operating-rule-revision and the specification of operating-procedure-documentation (no intake scenario was written). |
| `mgmt-strategy-governance-1` | Which recorded list is the definition of reserved authority: the six decisions of the Product Team context map's design rule 4, or the longer table in the operating model (a working draft), plus later decisions? | The outcome of reserved-authority-definition's first two scenarios for matters such as replacing the product mandate or abandoning a product. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/consensus-decisions-escalation | The code of conduct and the conflict-of-interest rule, for the Management Team's own decisions (rows exist for the other three teams only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | Feedback from applying the conflict-of-interest rule in the Management Team's own decisions (graph role edge) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/compliance | mgmt:subdomain/governance | The legal obligations the code of conduct must reflect (graph edge) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | bss:subdomain/people-practice-training-materials | The code of conduct, for inclusion in training and onboarding materials (graph edge; journey stage 6) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | bss:subdomain/consensus-facilitation-escalation-support | The conflict-of-interest rule, for facilitation of decisions in which it comes into play (graph edge) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | pt:subdomain/consensus-decisions-escalation | The definition of reserved and delegated decisions, and a team's question whether a matter is its own to decide (graph edge; pt:journey/consensus-decision stage 1); the same for bss and tech Consensus decisions & escalation |
| `mgmt-strategy-governance-1` | tech:subdomain/ontology-engineering-methods | mgmt:subdomain/governance | The methods for modelling and cataloguing that operating procedure documentation writes to (graph edge) |
| `mgmt-strategy-governance-1` | pt:subdomain/consensus-decisions-escalation | mgmt:subdomain/governance | A team's request to change an operating rule (journey trigger 'a team asks for a change'); the same for the other teams |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether any law requires or shapes a code of conduct for a private Delaware corporation with a remote US workforce (for example anti-harassment policy, whistleblower protection or anti-retaliation notice requirements). | United States (federal, and the states where employees work, which are not listed) | Federal and state regulator guidance (equal employment and labour agencies) |
| `mgmt-strategy-governance-1` | Where Canadian law would add to a code of conduct (for example workplace harassment and violence policy duties). | Canada (federal and the province involved) | Federal and provincial employment and occupational health and safety regulators |
| `mgmt-strategy-governance-1` | What the law says about a director's or officer's interest in a transaction or decision, and whether it bears on a conflict-of-interest rule for consensus decisions. | United States (Delaware, for the entity) | Delaware General Corporation Law (official state code); the corporate documents, not in the RAG |
| `mgmt-strategy-governance-1` | Which decisions the law or the corporate documents reserve to the board or to shareholders, so that the definition of reserved authority cannot delegate them. | United States (Delaware, for the entity); Canada if an entity is registered there | Delaware General Corporation Law; certificate of incorporation and bylaws, not in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | The Management context map's design rules list the only constraints a team must accept as they are (Management-approved standards, Business Support's security and privacy policies, legal and financial obligations); the Management domain map's decision says every team applies the code of conduct and the conflict-of-interest rule Governance sets. The maps do not say whether the code and the rule are a fourth kind. Would change no stage, owner or outcome; park in the Management domain map. |
| `mgmt-strategy-governance-1` | Journeys in three other teams (bss:journey/consensus-decision, bss:journey/consensus-facilitation, pt:journey/member-removal, tech:journey/team-consensus-decision, tech:journey/conflict-of-interest-declaration) use the Management capabilities that set the code and the rule at the stage where a team applies them; the Technical and Management Teams have their own applying capabilities. Setting and applying are different owners. Would change those journeys' stages if the applying capability replaces the setting one. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | The content of the code of conduct and of the conflict-of-interest rule is not recorded anywhere; every team's conflict handling waits on it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who the named owner of each operating rule is, and whether the owner's approval and the catalog steward's approval are one act (role question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The three cross-domain contracts to the teams' Consensus decisions & escalation carry a team prefix in the file name because the three subdomains share a slug; the naming is proposed, for the Technical Team's contract method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The code of conduct and the conflict-of-interest rule are applied by every team but are not in the context-map design rules' list of constraints a team must accept as they are. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Operating procedure documentation is used at stage 1 (intake) and stage 5 (publication); its requires edges to the stage 2 capabilities hold for stage 5 only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The same requires edge holds from operating-procedure-documentation to disclosure-policy and tmlu-procedure-stewardship (the other stage 2 capabilities, already written); not reported as edges because their contracts are not this run's. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether 'everything else is the team's to decide by consensus' holds for the Business Support and Technical Teams as it does for Product Teams. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The mode rule for ai-led-human-approved puts three approvals on documenting one rule (write, owner's approval, publish); for the Technical Team's tool-design method. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
