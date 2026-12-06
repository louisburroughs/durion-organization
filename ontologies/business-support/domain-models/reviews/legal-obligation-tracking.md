---
id: bss:domain-model/review/legal-obligation-tracking
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Tracking a change in the law

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/legal-obligation-tracking` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | How does a change in the law become a mandatory change for teams: does Regulatory & compliance advisory notify teams directly, pass it to Compliance (as in mgmt:journey/obligation-adoption), or to Shared services management? | The stages of bss:journey/legal-obligation-tracking (stage 5 and whether legal-awareness-training belongs in it) |
| `bss-legal-1` | May any legal awareness training be required of a team (by a law, a published obligation or a Management decision), or is it always offered? | The outcome of the specification scenario 'Training is offered and is not a condition of a team's work' |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | Product Teams, Technical Team, Management Team | Legal awareness training and a notice of a change in the law (only 'compliant-path design' with Product Teams and 'obligations' with Compliance exist) |
| `bss-legal-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/regulatory-compliance-advisory | Recurring legal questions that show a training need |
| `bss-legal-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/regulatory-compliance-advisory | Training format and materials practice (graph relation) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/marketing-methods-training | Advertising and consent constraints carried in its own training (graph relation; journey hands_to) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/shared-services-management | A change in the law that may need a mandatory change by teams (stage 5 gap) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Whether any law requires particular legal or compliance training of employees or team members (which would make some training required rather than offered) | US federal and the states involved (not listed); Canada federal and provinces | statute or regulator guidance |
| `bss-legal-1` | Accessibility requirements for internal training material | US federal and the states involved (not listed); Canada federal and provinces | statute, regulation or regulator guidance |
| `bss-legal-1` | Whether teaching legal constraints through a role that is not a lawyer, on content from an outside service, counts as giving legal advice, and how such material is protected from disclosure | US states (not listed); Canadian provinces | state bar rules or court rules; provincial law society rules |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Two routes for telling teams of a change in the law: bss:journey/legal-obligation-tracking stage 5 has the Regulatory advisor notify affected teams directly, while mgmt:catalog/policy/obligations-published-once-for-every-domain says obligations are published once by Compliance and mgmt:journey/obligation-adoption routes a needed change through Compliance to Shared services management (stage 6). Not resolved; affects the journey's stages (see for_steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | No context-map row carries training to any team, recurring questions in, the training format in, or advertising and consent constraints out to Marketing methods & training | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service supplies or checks training content, and whether it is the External law firms or Training & coaching providers party | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens when the outside service cannot deliver or the Regulatory advisor declines its content | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What is recorded about training participants, and which subdomain holds it | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the People-practice trainer's agreement on format is needed before release | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Which US states and Canadian provinces training must cover; accessibility of training material | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
