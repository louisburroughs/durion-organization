---
id: mgmt:domain-model/review/internal-system-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Introducing, running and retiring an internal system

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/internal-system-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Who holds the records in an internal system that is being retired: the function that owns its data (HR/payroll, finance) or Workplace technology & support? | Which capability carries out the disposal at stage 6 (the holder disposes), so the capabilities and roles of the journey's stage 6. |
| `bss-data-management-security-1` | Where do records that must still be kept go when their system is retired, and who holds them afterwards? | A stage or capability of the journey (keeping is named in the outcome and has no capability), and the specification's outcome for kept records. |
| `bss-data-management-security-1` | Who confirms that access to an internal system is still needed, and does access stay or go when nobody confirms? | The access review specification's outcome and the roles of stage 5. |
| `mgmt-shared-operations-1` | What does stage 1 'Requirements with the owning function' produce, and must the owning function (Payroll & benefits, Accounting & financial reporting) accept it before sourcing starts, or does the Workplace technology planner alone approve it? | The specification's outcome (who approves; a second acceptance scenario) and whether vendor sourcing 'requires' and not merely follows this capability. |
| `mgmt-shared-operations-1` | Does a security and data check (Security risk assessment, Data protection impact checks) belong to stage 1 of this journey, as it does to the planning cycle's stage 3? | The journey's stages (stage 1 would use two Business Support capabilities). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/identity-access-management | The accounts held on a running internal system at review time (the one row carries 'the joiner signal and the accounts created') |
| `bss-data-management-security-1` | bss:subdomain/identity-access-management | mgmt:subdomain/workplace-technology-support | The result of an access review of an internal system (the row runs into Business Support only) |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | mgmt:subdomain/workplace-technology-support | The approved disposal method and whether the records of a system being retired may be disposed of |
| `bss-data-management-security-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/records-management-retention | The kinds of record held in a system to be retired, and evidence of their disposal by the holder |
| `mgmt-shared-operations-1` | mgmt:subdomain/payroll-benefits | mgmt:subdomain/workplace-technology-support | What Payroll & benefits needs from a new or replacement HR/payroll system (the context-map row runs the other way, platform administration) |
| `mgmt-shared-operations-1` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/workplace-technology-support | What Accounting & financial reporting needs from a new or replacement finance system (the context-map row runs the other way, platform administration) |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/payroll-benefits | A recorded need about the HR/payroll system's configuration or data, left to its owner (likewise to Accounting & financial reporting and Revenue collection & billing operations) |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The security policies the plan and the system requirements work within |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/team-budget | The capital spending the plan calls for (graph relation, a candidate; Team Management is another domain) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law, industry standard or customer commitment obliges Durion to review access to systems holding personal or financial data, and how often. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator or standards-body text (for example NIST, CIS, PCI SSC, state privacy regulators, the Office of the Privacy Commissioner of Canada) |
| `bss-data-management-security-1` | How records must be destroyed and personal data deleted at the end of retention. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator text on disposal of records and of personal information |
| `bss-data-management-security-1` | How long the financial and tax records held in a finance system must be kept. | United States federal and Delaware, plus the states involved (not listed); then Canada federal and provincial | Tax authority and regulator text |
| `bss-data-management-security-1` | Whether reading a person's use of a system for an access review is limited by privacy or employment law. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator guidance on workplace monitoring |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | The Management context map says staff access to any company system sits in Workplace technology & support (as quoted in bss:catalog/policy/access-follows-access-policy, open question 2), while the Business Support domain map decision of 4 December 2026 puts reviewing access in Identity & access management. Whether a system's administrator access is inside the access review is not reconciled. Its answer would change the scope of the access review specification, not a stage or an owner. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | How often an access review is due, and for which systems. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Who confirms need inside a team without managers (a role question). | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | How an AI agent's access is reviewed (needs agreement from tech-ai-agent-engineering). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether usage may be read for an access review, and what privacy requirement bears on it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The disposal method, what makes disposal controlled, and what an exception is; none is written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What evidence a holder returns after disposal and whether it is checked. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How Records disposal and Non-hire record disposal divide for applicant records. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a retired system's vendor holds copies and who sees to their disposal (needs agreement from bss-legal). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Three access-review operations and possibly one records-disposal operation touch personal data; the flags are to be reviewed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Both entries' Used by lists cover Business Support journeys and the internal-system journey only. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Which function owns an internal system other than the HR/payroll system, the finance system and the billing service. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the billing service counts as an internal system in this journey: stage 1 lists no role of Revenue collection & billing operations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the workplace technology plan must be agreed before requirements are gathered; what follows when requirements do not fit the plan's funding or the plan changes afterwards. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether the corporation may build an internal system and not buy it, and where that is decided (the Technical Team's build-or-buy covers technical components; needs agreement from tech-architecture-standards). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | No catalog rule states that internal-systems planning sits in Workplace technology & support or the split of platform administration from configuration and data; both are in the domain map's Decisions from review only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The capability's other uses (planning cycle, review of systems, device refresh decision, corporate capital spending, the Technical Team's sandbox lifecycle) are not written; this draft covers one internal system's requirements. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | 'System requirements' is a proposed name; the glossary's 'Need for a purchase' already names the workplace technology plan as a source of a need, and the two terms should be related when the glossary is updated. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
