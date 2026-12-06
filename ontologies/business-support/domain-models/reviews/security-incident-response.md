---
id: bss:domain-model/review/security-incident-response
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a security incident

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/security-incident-response` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Which systems and accounts does Security monitoring watch (products run by Product Teams, corporate systems in Workplace technology & support, AI agent activity in the Technical Team), and by which agreed messages do their security events reach Security operations & incident response? | the outcome of the security-monitoring specification (what is watched) and the context maps of all four teams |
| `bss-data-management-security-1` | Who in Business Support is reachable outside working hours for security, and what happens when nobody answers? | the outcome of the out-of-hours-security-response specification (no scenario says who answers or what follows no answer) |
| `pt-customer-experience-1` | Does a customer's report of a suspected security incident reach Security operations & incident response only through the team's SRE, or also directly from Customer support? | Stage 1 of bss:journey/security-incident-response (who hands to whom) and the outcome of scenario 'Whether a reported incident is a security incident is not decided in Customer support'; a direct route would need a new context-map row and a triggers edge to bss:capability/security-incident-response |
| `pt-customer-experience-1` | Which capability delivers the Management-approved message to the team's customers in a declared emergency: Support request handling or Incident intake and reporting? Both graph descriptions and both specifications carry it. | Which capability's specification holds the outcome (the same scenario is in two specifications); stages 4 and 5 of pt:journey/incident-customer-communication and mgmt:journey/emergency-communications |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | pt:subdomain/sre | bss:subdomain/security-operations-incident-response | Security events from products for Security monitoring; the row 'incident handling' carries incidents, not monitoring data |
| `bss-data-management-security-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/security-operations-incident-response | Security events from corporate systems and accounts for Security monitoring |
| `bss-data-management-security-1` | bss:subdomain/security-operations-incident-response | mgmt:subdomain/workplace-technology-support | Out-of-hours reach for corporate accounts and break-glass access during a security incident (graph relation of bss:capability/out-of-hours-security-response) |
| `bss-data-management-security-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/security-operations-incident-response | AI agent activity for Security monitoring (bss:journey/agent-and-service-identity-lifecycle stage 5 pairs it with Agent action observability, part of this subdomain) |
| `pt-customer-experience-1` | pt:subdomain/sre | pt:subdomain/customer-support | Status of a live incident (graph: Incident coordinator 'Status updates to support during a live incident') and the list of affected customers (pt:journey/incident-customer-communication stage 2, with Customer data loss handling) |
| `pt-customer-experience-1` | pt:subdomain/customer-support | bss:subdomain/security-operations-incident-response | A customer's report of a suspected security incident (bss:journey/security-incident-response stage 1 names the Support specialist; only the route through SRE is on the maps) |
| `pt-customer-experience-1` | bss:subdomain/privacy-data-protection | pt:subdomain/customer-support | The Privacy officer's decision to notify and the notice for customers (pt:journey/security-incident-product-side stage 6); already reported in the Support request handling run |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law limits or requires monitoring of company systems and accounts, including employees' use of work accounts and electronic monitoring notice | US federal; the US states where people work (not listed); Canada federal and provinces | statute or regulator guidance (state electronic monitoring notice laws; OPC guidance on workplace monitoring in Canada) |
| `bss-data-management-security-1` | How long security monitoring data and triage outcomes may or must be kept | US federal and the states involved (not listed); Canada federal | statute or regulator guidance |
| `bss-data-management-security-1` | Working-time, on-call pay and rest rules for people on out-of-hours security duty | US federal (FLSA) and the states where they work (not listed); Canada provinces | statute or labour regulator guidance; an employment matter for the Management Team |
| `pt-customer-experience-1` | Whether any law requires a software provider to tell its customers of a service incident or of customer data lost or corrupted without a security breach, and on what terms | US federal and the customers' states (not listed); then Canada, federal and provincial | Statutes or regulator guidance (FTC; state attorneys general; Office of the Privacy Commissioner of Canada) |
| `pt-customer-experience-1` | What must be kept about customer incident reports and notices, and for how long | US federal and the states involved (not listed); Canada federal and provincial | Records retention law or regulator guidance; Durion retention schedule once published |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | The graph's provider for Security monitoring is in-house, while the Business Support context map's external-party row links Security vendors & incident responders to Security operations & incident response for 'monitoring'; not cross-team, but the Technical Team's sourcing proposal may read either way. |
| `bss-data-management-security-1` | pt:catalog/capability/on-call-and-operating-procedures (open question 6) asks bss-data-management-security what on-call members are given to reach the security route; this run records it as open, not answered. |
| `pt-customer-experience-1` | None across teams. Inside the Product Team, Support request handling (pt:catalog/contract/support-request-handling, guarantee 5, operation issue-emergency-message) and this capability both deliver the approved emergency message; listed for the steward. The Management emergency messages contract names Customer support as receiver without a capability, so it is consistent with either. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | What security monitoring may collect and keep about people's account activity, for how long, and under which privacy requirement; Privacy & data protection and Records management & retention are not linked to Security monitoring. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether monitoring is bought from security vendors (external-party row 'Security vendors & incident responders / monitoring') while the graph's provider is in-house. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Tuning monitoring limits is a person's work, but the AI-autonomous mode allows only unattended commands; the tool design leaves it out. Whether limits are configuration outside the tool design is for the Technical Team. | ontologies/technical/domain-models/domain-map.md |
| `bss-data-management-security-1` | An out-of-hours duty for Business Support members is a Responsibilities & TMLUs matter of the team's own, with employment aspects for the Management Team; not decided. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a customer's report taken by a Product Team's Customer support reaches Out-of-hours security response; raised also in the Product Team's Incident intake and reporting contract (open question 7). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Criteria for when customer reports point to an incident (pt.undecided.incident-recognition-criteria). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | No context-map row carries status updates and affected customers from SRE to Customer support; whether the 'reported incidents' row becomes two-way. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the Customer success partner's direct contact with affected accounts is part of this capability or of Customer success & accounts. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How a customer's report reaches SRE out of hours. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What is kept about reported incidents and notices, who reads it and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether a Product Team's report of a fault in a Technical Team asset (tech:journey/adopter-fault-notification stage 1) is carried by this capability, whose description covers customer reports only. | ontologies/technical/domain-models/domain-map.md |
| `pt-customer-experience-1` | Release notices to customers (pt:journey/production-release stage 3 gap) are not covered by this capability's description. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
