---
id: pt:domain-model/review/production-environment-establishment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Establishing the product's production environment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/production-environment-establishment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | May a product serve its first customers before the backup and recovery requirements are approved, or when its first recovery rehearsal did not meet them (or before any rehearsal)? | The outcome of stage 4 of pt:journey/production-environment-establishment and the specifications of Backup and restore operation and Recovery exercising (a go-live scenario); the journey's stage 6 gap (no go-live readiness check). |
| `pt-product-development-1` | Is the choice of hosting and providers an architecture choice made and recorded in Architecture and framework selection, or only a purchase? | Whether Architecture and framework selection belongs in stage 1 of pt:journey/production-environment-establishment (its owner, the Product engineer, is not named on the stage). |
| `pt-product-development-1` | Which architecture choices need the whole team's consensus and which the engineers make? | The specification outcome of Architecture and framework selection (who agrees a choice) and stage 3 of pt:journey/architecture-decision. |
| `tech-delivery-practices-tooling-1` | In pt:journey/production-environment-establishment stage 3 (Set-up of monitoring), does Observability pattern adoption only offer practices already adopted, which the team's Site reliability engineer reads, or does it also help the team fit them to its product? The stage names only the Site reliability engineer, while pt:journey/reliability-review stage 3 also names the Observability tooling engineer. | The journey's stage 3 (whether the Technical Team's capability and role belong in it) and the specification's outcome |
| `tech-delivery-practices-tooling-1` | Does Observability pattern adoption provide tooling as well as practices (as the graph description says), or practices only, with all tooling in Monitoring tooling provision (as tech:journey/monitoring-tooling-lifecycle stages 1 and 2 suggest)? | The specification's outcome and which capability owns the tooling half of the row 'observability practices & tooling' |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/sre | mgmt:subdomain/enterprise-risk | The product's recovery results for the corporate continuity plan (graph edge; outcome of pt:journey/backup-and-recovery-assurance) |
| `pt-product-development-1` | mgmt:subdomain/standards | pt:subdomain/devops | The approved backup and recovery requirements (the only 'approved standards' row ends in Product engineering) |
| `pt-product-development-1` | mgmt:subdomain/standards | pt:subdomain/sre | The approved backup and recovery requirements, which SRE fulfils (Management graph edge) |
| `pt-product-development-1` | bss:subdomain/records-management-retention | pt:subdomain/devops | The retention schedule and legal holds the team carries out on its backups (graph edge; bss policy open question 2) |
| `pt-product-development-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Recovery exercise practice and tooling, if the row 'observability practices & tooling' does not cover it |
| `pt-product-development-1` | bss:subdomain/data-governance-stewardship | pt:subdomain/devops | Help to restore customer data lost without a breach (the rows end in SRE; the restore sits in DevOps) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/product-engineering | Observability practices for instrumenting the product code (the Product engineer contributes instrumentation to Reliability monitoring); the row ends in SRE only |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | A team's monitoring need, which triggers tech:journey/monitoring-tooling-lifecycle; no row carries anything back |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Whether law sets how long backups of customer data, including personal data, may or must be kept, and how a deletion request reaches backups | US federal and the states where customers and data are (states not listed); Canada federal (PIPEDA) and provinces | Regulator guidance (FTC; state privacy regulators; Office of the Privacy Commissioner of Canada) |
| `pt-product-development-1` | Whether law or contract requires recovery to be tested, or results reported, for a SaaS product serving US or Canadian business customers | US federal and states (not listed); Canada federal | Regulator guidance or standards body; customer contract terms in Sales & customer contracts |
| `tech-delivery-practices-tooling-1` | What telemetry and logs from a running product may capture about customers or end users, and what notice, minimisation or retention applies to it | US federal and the states where customers and users are (not listed); Canada federal and provincial private-sector privacy law | Regulator guidance (US Federal Trade Commission; state privacy regulators; Office of the Privacy Commissioner of Canada) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Where the architecture decision is recorded (team decision record, an ADR kept with the Technical Team's practice, or both) and how its link to the business decision is kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a team may build to a departure while its exception request is with Standards, and what a refusal means for work already built. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for the row 'Requests for an exception to an approved standard; the decision back'; the meaning of an exception is Standards', so it is the Management Team's to write (mgmt-shared-operations). | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | No approved standard, and no approved backup and recovery requirements, are written in any catalog. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Who approves a restore when SRE leads recovery in an incident or a customer data loss. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a recovery rehearsal may touch production or must run in a copy or one of SRE's non-production environments. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | How often recovery is rehearsed outside the journey triggers, and recovery from loss of service (named in the graph description, covered by no stage or scenario). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No retention period for backups, and how deletion of a customer's data reaches backups. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Personal-data flags on backups and restores not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Architecture and framework selection's accountable role (Product engineer) is not named on stage 1 of the journey, which names the Delivery engineer and the Team purchasing coordinator. | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What 'faithful and practical' is checked against before approval, and whether the Reliability practice engineer's view on fit is needed first | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What follows a team's monitoring need where no observability pattern has been described | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which personal data an observability practice may tell a team to capture, and which Business Support security and privacy policy applies (needs agreement from bss-data-management-security) | ontologies/business-support/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded observability practice; no capability covers retiring monitoring tooling (tech:journey/monitoring-tooling-lifecycle stage 4 gap) | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether any observability requirement is ever proposed as a standard, as backup and recovery requirements are | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Observability tooling engineer role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
