---
id: bss:domain-model/review/contract-template-upkeep
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Upkeep of contract templates and clauses

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/contract-template-upkeep` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | What is Business Support's 'current view of the legal obligations that bind Durion' beside the Management Team's obligations register, and which is the source when they differ? The Management policy says other domains keep no version of their own, and the Management cross-domain contract says Regulatory & compliance advisory may not keep its own version of the register. (The same question was put by mgmt-risk-compliance.) | A specification outcome (no scenario is written for a difference), whether bss:capability/legal-obligation-tracking stands as a capability with its own record or becomes the return flow of mgmt:capability/obligations-register-publication (a capability's owner), and stage 1 of bss:journey/contract-template-upkeep, which uses both. |
| `bss-legal-1` | Which capability hands the legal requirements to Privacy & data protection on the context-map row 'legal requirements': legal obligation tracking (read here from its graph edge) or legal constraint explanation? | The outcome of the specification's privacy scenario and the edge between legal obligation tracking and privacy requirements publication (precedes or requires). Needs agreement from bss-data-management-security. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/security-policy-risk | Changed legal obligations that security policies and standards must reflect (bss:journey/security-policy-lifecycle stage 1; bss:journey/legal-obligation-tracking stage 4) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/records-management-retention | Changed legal obligations for the review of the retention schedule (bss:journey/retention-and-disposal-cycle stage 1); the only row carries legal hold requests |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/marketing-methods-training | A changed marketing rule (bss:journey/marketing-rule-change-update stage 1) |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/standards | Regulatory requirements to be translated into standards (mgmt:journey/regulatory-requirement-to-standard stage 1); the subdomain id was not checked |
| `bss-legal-1` | bss:subdomain/privacy-data-protection | bss:subdomain/regulatory-compliance-advisory | A request for the legal requirements on a matter (the row is one-way) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Which laws and regulations bind Durion Support Services as a Delaware software company with a remote US workforce and US customers (no register of obligations is in the RAG) | US: Delaware, federal law and the states involved (not listed); then Canada (federal and provinces, not listed) | Regulators' own sites (FTC, state attorneys general) and Cornell LII; research notes in the Management or Business Support RAG |
| `bss-legal-1` | Privacy law that would be handed to Privacy & data protection as legal requirements | US federal and states (not listed); Canada federal and provincial; EU or UK only if Durion goes beyond the US and Canada | FTC, IAPP comparisons, EUR-Lex; a research note |
| `bss-legal-1` | Law that contract templates must carry as regulatory terms (for example consumer, auto-renewal or trade rules) | US federal and states (not listed); then Canada | FTC, Cornell LII; a research note |
| `bss-legal-1` | Whether outside law restricts who may assess which obligations bind a company, and how that advice is protected when passed on | US states (not listed); then Canada | American Bar Association or state bar rules |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | bss:capability/legal-obligation-tracking is described in ontologies/business-support/knowledge-graph/graph.yaml as 'keeping a current view of the legal obligations that bind Durion', while ontologies/management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md (point 2) says other domains 'do not keep a version of their own' and ontologies/management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md says Regulatory & compliance advisory may not 'publish, change or keep its own version of the register'. Not resolved; put to the steward (would change a specification outcome and possibly a capability's owner). Needs agreement from mgmt-risk-compliance. |
| `bss-legal-1` | Two capabilities claim identification of obligations: mgmt:capability/obligations-register-publication ('identifies ... and publishes') and bss:capability/legal-obligation-tracking (journey stage 'Detection of the change'). Files: ontologies/management/knowledge-graph/graph.yaml and ontologies/business-support/knowledge-graph/graph.yaml. Already reported by mgmt-risk-compliance in ontologies/business-support/domain-models/reviews/framework-or-law-change-realignment.md; same steward question. |
| `bss-legal-1` | Who engages outside counsel for an obligation: the Management context map links external legal counsel to Compliance, while bss:journey/contract-template-upkeep stage 2 uses bss:capability/outside-counsel-engagement. Files: ontologies/management/domain-models/context-map.md and ontologies/business-support/domain-models/journey-map.md. Changes no stage, owner or specification outcome of this capability; park in the Business Support domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | How a change in the law comes to be known: who watches which sources, how often, and whether the third-party expert service watches or only assesses. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Which US states and Canadian provinces the view must cover; the states where Durion's people and customers are located are not listed. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Whether obligations arising from signed contracts belong in the same view as obligations from law, and whether the register holds them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No context-map row from Regulatory & compliance advisory to Security policy & risk, Marketing methods & training, Records management & retention (for the schedule) or Standards, though journeys use the capability for each. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What the Regulatory advisor's approval of a change covers, and what happens when the outside service cannot deliver. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How legal requirements handed to Privacy & data protection relate to the separate two-way row 'privacy obligations' between Privacy & data protection and the Management Team. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The new cross-domain contract to Privacy & data protection, and the privacy contract that relies on the link, were written by different agents; the consuming side does not mirror the event. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
