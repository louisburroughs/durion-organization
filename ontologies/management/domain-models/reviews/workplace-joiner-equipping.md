---
id: mgmt:domain-model/review/workplace-joiner-equipping
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Equipping a new joiner

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/workplace-joiner-equipping` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | At stage 6 of Equipping a new joiner, is security guidance a set explanation every joiner receives on the first day, or only answers to questions a joiner asks? | The specification's outcome (a scenario for required first-day content and for its completion) and whether the stage has a defined end. |
| `bss-data-management-security-1` | Is anything recorded about a named person having received security guidance? | The specification's outcome and the tool design's personal-data flags (a record of a person would be personal data held in Security policy & risk). |
| `mgmt-shared-operations-1` | Does setting up a new employee's ordinary company software need a role holder's approval? The graph's primary mode is AI-led and human-approved, but its reason names approval only for changes to access on payroll, finance and billing systems and calls routine administration scriptable. | The specification's outcome for mgmt:capability/company-software-administration (the scenarios 'A new employee gets the company software' and 'Nothing is set up before the set-up is approved') and its tool design (approve and decline operations). |
| `mgmt-shared-operations-1` | Is setting up the company software for a joiner the work of Company software administration (stage 4 of Equipping a new joiner) or of Joiner and leaver setup itself, whose contract already promises that the new employee 'has the company software'? Company software administration is not listed in stage 8 of Employing a person a team has selected. | Stage 8 of mgmt:journey/new-hire-employment (whether the capability is added) and which capability's specification carries the software outcome. |
| `mgmt-shared-operations-1` | May company software be set up for a new employee before a licence is available, or does the set-up wait until Procurement has bought one? | The specification's outcome for company software administration and the edge with renewal and licence tracking (parallel_with now; requires if the set-up waits). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | Security guidance and approved awareness material for a new joiner in first-day support (the Business Support context map sends security policies to Product Teams and the Technical Team; to the Management Team only security risk) |
| `bss-data-management-security-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/security-policy-risk | A new joiner's question about a security policy, or the signal that a joiner is in first-day support |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The security and access policies that company software administration and workplace user support work within (already reported for joiner setup; still no row to the Management Team). |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/identity-access-management | A request for access raised in a support request or during software set-up. The one row between the two carries the joiner signal and the accounts created only. |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/security-operations-incident-response | A security incident suspected from a workplace support request (Management journey map, Resolving a workplace support request, stage 3). |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | Security awareness guidance for a new employee, given beside first-day support in stage 6 (no row says how the two meet). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law, regulation or customer commitment requires security awareness training for staff, and whether a record of it must be kept | US federal and the US states involved (not listed); Canada federal and provinces | Regulator or standards-body text (for example a state data-security statute or a recognised control framework); none is in the RAG |
| `mgmt-shared-operations-1` | Whether any law limits what an employer may keep about, or see while resolving, an employee's support request on a company device or account (monitoring and privacy of employees' use of workplace technology). | US federal and the states where people work (not listed); Canada federal and provinces | statute or regulator guidance; a regulator site would be a candidate for the research allow-list |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | No contradiction, but a gap on both sides: the Management policy mgmt:catalog/policy/workplace-technology-within-security-and-access-policies says workplace technology is run within Business Support's security policies, while the Business Support context map has no row carrying security policies to the Management Team (only 'security risk'). Changes no journey stage, capability owner or specification outcome; park in the Business Support and Management domain maps' open questions. Needs agreement from mgmt-shared-operations. |
| `mgmt-shared-operations-1` | None new. The earlier conflict on where granting access sits was decided on 4 December 2026 (split) and these files follow it. Note for bss-data-management-security: stage 6 lists Security awareness guidance beside Workplace user support and no source says how they meet; the Management files claim nothing about it (changes no stage, owner or outcome; park in the Management domain map). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Who gives the guidance at stage 6: the stage names only the Workplace support agent (Management Team), no Business Support role. A role question. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether 'security and privacy policies are non-negotiable; Business Support explains them and helps teams meet them' (context map, section 2) becomes a catalog policy; it is not in a Decisions from review row, so none was written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | No security policy content is in the repository, so precondition 2 of the contract is not yet true. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Where a question no published policy covers goes after the Security risk architect, and what the review of outcomes covers and how often. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The secondary mode (approval of new awareness material) has no operation: the validator's rule for ai-autonomous makes every command unattended, which an approve operation can never be. A method question for the Technical Team's tool-design proposal. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The three context-map rows from Workplace technology & support to Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations (platform administration; staff accounts and access to the billing provider's console) have no cross-domain contract. None was written in this run: no source says a new employee's set-up uses them. They belong with mgmt:journey/hr-payroll-system-change, mgmt:journey/finance-system-change and mgmt:journey/corporate-system-access-request. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Which company software a new employee gets (the same for all, by published role, or by responsibilities held in the team). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a licence use is reported to the tracking directly or read from the asset register, and whether the tracking names the person or only counts: the journey has tracking at stage 4 and the register at stage 5, while the graph has licence use come 'from the asset register'. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How a licence need becomes an order: who states the need to Corporate purchasing, and whether a confirmed budget is needed first (already open in the purchasing contract). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The limits within which AI resolves a support request on its own, and who sets them; Workplace service management has no catalog entry. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What first-day support adds to an ordinary support request, how a new employee reaches support when the device or accounts do not work, and whether a request closes without the person's confirmation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What is kept about a support request and for how long; the retention schedule reaches everything Durion holds and no rule for support records exists. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | No catalog rule states the split of platform administration from configuration and data (HR/payroll, finance, billing); it is in the domain map and the context map only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Renewal notices, the renewal decision, release of a leaver's licences and non-software contracts are outside these drafts; the leaver side and day-to-day running of company software likewise. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
