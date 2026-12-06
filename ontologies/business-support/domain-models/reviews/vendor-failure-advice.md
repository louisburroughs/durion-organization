---
id: bss:domain-model/review/vendor-failure-advice
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advising a team when a vendor fails to deliver

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/vendor-failure-advice` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Who delivers a breach notice to a data protection authority, and who approves one outside a declared emergency: Privacy & data protection (Business Support context map, 'Data protection authorities / Privacy & data protection / notifications, inquiries / Two-way'), or the Management Team's Compliance as single point of contact with its disclosure gate (mgmt policies compliance-leads-every-government-inquiry and disclosure-gate-for-what-leaves-the-company)? | A specification's outcome: Breach notification's delivery and approval scenarios, which could not be written; also the stages of bss:journey/personal-data-breach-notification (stages 4 and 5). |
| `bss-data-management-security-1` | When a security or data incident happens at a team's vendor, who notifies authorities and affected people: the vendor, Durion (Privacy & data protection) or a business customer, and does the team that holds the vendor contract carry any part of it? | A specification's outcome: whether Breach notification prepares notices at all in bss:journey/vendor-failure-advice. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/service-catalog-service-levels (Service request intake) | bss:subdomain/security-operations-incident-response | A team's report of a vendor failure that is, or may be, a security or data incident |
| `bss-data-management-security-1` | external party: the team's failing vendor | bss:subdomain/security-operations-incident-response | The vendor's account of its security incident (the vendor is not the 'Security vendors & incident responders' party) |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | external party: third-party outside legal expertise | An incident's facts and scope for an assessment of notice duties, and the assessment back |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/brand-corporate-communications | Draft breach notices for approval during a declared emergency (graph edge, no context-map row) |
| `bss-data-management-security-1` | mgmt:subdomain/enterprise-risk | bss:subdomain/privacy-data-protection | That an emergency has been declared which the breach is part of (the row with the Management Team is with Security operations & incident response only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Which federal rules and which state laws require notice to authorities and to affected people after a breach of personal data: triggers, recipients, content and time limits, by the state where the affected people live | US (federal and the states involved; states not listed) | State attorneys general and statutes; FTC; sector regulators |
| `bss-data-management-security-1` | Whether and when a breach of security safeguards must be reported to the Office of the Privacy Commissioner of Canada and to individuals, and record-keeping of breaches; any provincial rules | Canada (federal, PIPEDA; provinces involved) | Office of the Privacy Commissioner of Canada (priv.gc.ca); statute and regulations |
| `bss-data-management-security-1` | What law requires of a vendor (service provider) breached while holding Durion's data, and of Durion, including who must notify | US (federal and states) and Canada | Regulators' guidance; statutes |
| `bss-data-management-security-1` | Any duty, beyond notification, that a security incident at a vendor places on Durion (for example evidence preservation or reporting to a regulator) | US (federal and states) and Canada | Regulators; CISA for incident reporting guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Business Support context map connects Data protection authorities to Privacy & data protection ('notifications, inquiries', two-way), while the Management Team's policies have Compliance lead every government inquiry as single point of contact and send anything leaving the company through the disclosure gate in Governance and Compliance (ontologies/business-support/domain-models/context-map.md section 3; ontologies/management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md, which itself asks for agreement from bss-data-management-security; ontologies/management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md). Not resolved; it changes a specification's outcome (who delivers breach notices) and the stages of bss:journey/personal-data-breach-notification. |

## Found while applying the notes

- shared term not in a glossary (bss-data-management-security-1): Incident (pt)

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | How an event is classified as a security incident and rated for severity. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The escalation criteria for an incident that crosses teams or cannot wait for consensus. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | How outside incident responders are engaged and bought, although an external-party row exists. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Evidence preservation during an incident and its link to a legal hold. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What the incident record and the notification decision record hold about people, who may read them and how long they are kept. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Which outside legal expertise assesses breach notice duties: the Legal domain's third-party expert service through Regulatory & compliance advisory, or a separate engagement. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the team may contain a security incident on its own before Security operations takes part, and what it does out of hours (cross-domain contract open question 2). | ontologies/product-team/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a breach decision is reported to the Management Team's Compliance over the 'privacy obligations' row. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Existing code bss.declined.own-cross-team-emergency-not-led-by-team is reused by bss:catalog/contract/security-incident-response and bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling; its 'Raised by' column in errors.md lists only the escalation contract. | ontologies/business-support/knowledge-catalog/contracts/errors.md (main session) |
| `bss-data-management-security-1` | No cross-domain contract was written for the emergency-referral row with the Management Team: it is carried by Security incident escalation, not by the capabilities of this run. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
