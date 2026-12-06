---
id: tech:domain-model/review/new-product-ontology-start
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Equipping a new product ontology

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/new-product-ontology-start` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

None reported.

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | Whether consent is needed to record an interview with a practitioner, and from whom (one-party or all-party consent) | US federal and the states where practitioners are (not recorded); Canada federal and provinces if practitioners there are interviewed | Federal and state statutes on recording communications; Canadian federal privacy statute and regulator guidance |
| `tech-knowledge-engineering-1` | Privacy duties toward research participants interviewed with AI help (notice, use of AI transcription or analysis) | US federal and the states involved (not recorded); Canada federal and provinces | Privacy regulator guidance (FTC; Office of the Privacy Commissioner of Canada); state privacy statutes |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Whether the row 'Practitioner research methods / Domain agent methods / interview & observation agents' carries the methods (as the new cross-domain contract reads it) or the built agents; needs agreement from tech-ai-agent-engineering. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No capability notifies Product Teams or Domain agent methods that the interview method changed, and there is no record of which teams use which method (tech.undecided.interview-method-change-notice-not-defined). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What 'attributed evidence' (guide 4, Established) names when personal details stay out of the catalog and the graph (guide 4 Safeguards, Proposed); needs agreement from pt-product-ontology. | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How and when consent is obtained and recorded in an interview; the method only carries the safeguard's request for consent (tech.undecided.consent-recording-not-defined). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The existing cross-domain contract practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods marks 'The interview and observation methods' as Open because no capability contract existed; it can now point to tech:catalog/contract/ai-assisted-interview-method (not edited here: another run's file). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What a method pilot feeds back into the interview method: Research method piloting (tech:capability/research-method-piloting) has no contract. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether guide 4's Established interview practice binds a team or is method offered for adoption; needs agreement from mgmt-shared-operations. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Role question: who holds the Practitioner research methodologist role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
