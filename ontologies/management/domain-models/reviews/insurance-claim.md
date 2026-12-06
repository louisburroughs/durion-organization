---
id: mgmt:domain-model/review/insurance-claim
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Making an insurance claim

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/insurance-claim` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | Who may declare an emergency and make its binding decisions: the Continuity and emergency coordinator, the CEO (named on stage 2 of mgmt:journey/cross-team-emergency), or the Management Team by consensus with a named fallback? Governance defines the reserved authority and records nothing yet. | The owner and approver in the declaration scenarios (spec 'A referred incident is declared an emergency...' names only 'a person in the Management Team'), and the roles on stage 2 of mgmt:journey/cross-team-emergency. |
| `mgmt-risk-compliance-1` | How is a declared emergency closed and returned to the teams, and by whom? | A closure scenario and outcome in the specification (none is written), and stage 6 of mgmt:journey/cross-team-emergency. |
| `mgmt-risk-compliance-1` | What may a binding emergency decision require of a team, and does it override the team's consensus on its own product for the duration? | The outcome of the scenario 'Binding decisions taken during a declared emergency are recorded with it' (what 'binds' means) and the cross-domain contracts with the three teams. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Any Management domain | mgmt:subdomain/enterprise-risk | An emergency referral (journey trigger of mgmt:journey/cross-team-emergency names 'a Management domain'); no agreed message between Management domains carries it |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/workplace-technology-support | Use of emergency (break-glass) access when the response needs it (graph relates_to edge; journey stage 3) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/enterprise-risk | The definition of the reserved authority the declaration rests on, including who may declare (graph relates_to edge) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/product-portfolio-management | A declared emergency that calls for cover of a product whose team cannot run it (journey 'Leads to' Product cover arrangement; product-cover-arrangement stage 2 uses this capability) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/compliance | A declared emergency that may call for notifying regulators (cross-team-emergency stage 5). Same domain (Risk & Compliance shared kernel), so possibly no row is needed; listed for confirmation |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Whether any law requires Durion to notify a regulator or government agency, or customers, within a set time when an incident of the kind that leads to a declared emergency occurs (beyond security breach notice, which Business Support holds) | US federal, Delaware, and the US states where people and customers are located (not listed); Canada federal and provincial | Statutes and regulator guidance (Cornell LII for US Code and CFR; state codes; Office of the Privacy Commissioner of Canada) |
| `mgmt-risk-compliance-1` | Whether law sets how quickly an insured must notify its insurer of a loss, and what follows late notice | US states (insurance is state-regulated; which states apply is not known); Canadian provinces | State insurance codes or NAIC model laws; provincial insurance acts |
| `mgmt-risk-compliance-1` | Whether a law, an insurer or a customer contract requires a declared-emergency process of a given form | US federal and states; Canada | Statutes; insurance policy terms; customer contract terms (Business Support Contract support) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | Which Product Team subdomain refers an emergency: the Management graph relates mgmt:capability/emergency-declaration-and-coordination to pt:subdomain/sre ('handling of product incidents below that level; referral of those that cross it'), while the Product Team context map (section 4) and the Management context map row carry the referral from pt:subdomain/consensus-decisions-escalation. The cross-domain contract follows the context maps. Changes no journey stage, owner or specification outcome; park in ontologies/product-team/domain-models/domain-map.md. Needs agreement from pt-product-development and pt-management. |
| `mgmt-risk-compliance-1` | Business Support: the Management context map's row is 'Business Support Team / Enterprise risk' and Business Support's map names Security operations & incident response; Business Support's escalation-to-management-team contract notes no row carries a non-security emergency referral from its Consensus decisions & escalation. Not a contradiction, a gap; changes nothing listed; park in ontologies/business-support/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | The criteria for 'crosses teams or cannot wait for consensus' (also bss.undecided.security-incident-escalation-criteria on Business Support's side). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What a notice of a loss from a declared emergency must hold, and whether every declared emergency is checked for an insurable loss. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Limits of the AI-assisted secondary mode (coordination support, summaries, decision log); no operation is designed for it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the emergency record may hold facts about people, under which privacy rule; needs a requirement from bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Stage 1 of mgmt:journey/insurance-claim lists three alternative sources of notice (lawsuit intake, fraud investigation, emergency); no edge was reported between them because they are alternatives, not parallel work. The journey model has no 'alternative' edge. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | No capability names a corporate review of a declared emergency (gap, mgmt:journey/cross-team-emergency stage 7). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The Management glossary entry 'Declared emergency' asks for agreement from mgmt-risk-compliance: agreed as worded, as a proposal; the steward confirms. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Existing codes mgmt.not-ready.emergency-not-declared and mgmt.not-permitted.defence-not-directed-from-enterprise-risk are now also cited by mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies and mgmt:catalog/contract/emergency-declaration-and-coordination respectively; their 'Raised by' columns in errors.md could list them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What kind of matter the Technical Team refers, given it runs nothing in production, and which Technical Team role refers (gap, cross-team-emergency stage 1). | ontologies/technical/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | No event is written for the decision not to declare or for binding decisions reaching the teams; the receiving teams' tool designs consume nothing yet, so the four emitted events will warn as unmirrored. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
