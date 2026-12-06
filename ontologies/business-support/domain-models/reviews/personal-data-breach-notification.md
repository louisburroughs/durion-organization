---
id: bss:domain-model/review/personal-data-breach-notification
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Notifying a personal data breach

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/personal-data-breach-notification` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-strategy-governance-1`, `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | When a data protection authority asks follow-up questions after a breach notice, are they an inquiry led from Compliance as the single point of contact (graph description of Privacy request handling; mgmt:catalog/policy/compliance-leads-every-government-inquiry), or are they answered from Privacy & data protection under the Business Support context-map row 'Data protection authorities / Privacy & data protection / notifications, inquiries / Two-way'? | The outcome of the specification scenario 'An authority's inquiry is led from Compliance and Privacy & data protection supplies the facts' in this journey, and which capability carries stage 6 (Privacy request handling or Government inquiry response) toward the authority. |
| `mgmt-strategy-governance-1` | Who approves a breach notice when the breach is not part of a declared emergency (gap at stage 4 of bss:journey/personal-data-breach-notification)? The same question as bss.undecided.breach-notice-approval-and-delivery. | the journey's stages (whether Emergency communications coordination is used at stage 4 at all in a breach that is not a declared emergency) |
| `mgmt-strategy-governance-1` | During a declared emergency, is a breach notice to an authority approved in Brand & corporate communications, or is it a dealing with regulators in Compliance, or a notification from Privacy & data protection on the Data protection authorities row? | the specification's outcome (which messages this capability approves) |
| `pt-customer-experience-1` | At stage 3 of Notifying a personal data breach, are the customers whose data it is told through Customer support (Support request handling, Support specialist) or through the account relationship (Customer success & accounts, Customer success partner)? The journey map uses Support request handling but names the Customer success partner. | the journey's stage 3 capabilities and roles, and whether issue-breach-notice belongs to this capability |
| `pt-customer-experience-1` | How does the Privacy officer's decision to notify, and any notice for customers, reach the Product Team? No context-map row runs from Privacy & data protection to a Product Team subdomain. | the specification's outcome for telling a customer of a breach (no scenario can be written until a route exists) and a context-map link in both teams' maps |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | pt:domain/product-development (Product Teams) | bss:subdomain/privacy-data-protection | The declaration of the personal data a product holds, for the personal data inventory (graph edge only) |
| `bss-data-management-security-1` | Management Team subdomains holding corporate processes (for example Human Resources, Talent acquisition) | bss:subdomain/privacy-data-protection | The kinds of personal data a corporate process holds, for the personal data inventory |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/compliance | Facts and records about a privacy matter for an authority's inquiry Compliance leads (the 'privacy obligations' row may or may not cover it) |
| `bss-data-management-security-1` | mgmt:subdomain/compliance | bss:subdomain/privacy-data-protection | The request for facts and records about a privacy matter in an authority's inquiry |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | Product Teams (Live product maintenance) and mgmt:subdomain/workplace-technology-support (Company software administration) | A correction or deletion of a person's data the holder is to carry out |
| `mgmt-strategy-governance-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/brand-corporate-communications | Prepared breach notices for approval when the breach is part of a declared emergency, and the approved notices back for delivery |
| `mgmt-strategy-governance-1` | bss:subdomain/security-operations-incident-response | mgmt:subdomain/brand-corporate-communications | The facts of a security incident that is part of a declared emergency (graph: 'source of the facts') |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | mgmt:subdomain/compliance | Emergency messages for the obligations check (Compliance's half of the disclosure gate) and its outcome back |
| `mgmt-strategy-governance-1` | mgmt:subdomain/brand-corporate-communications | external party: public, press and authorities | Approved outside messages during a declared emergency (no external-party row names an audience for Brand & corporate communications) |
| `pt-customer-experience-1` | bss:subdomain/privacy-data-protection | pt:subdomain/customer-support | The decision to notify and any notice for the team's customers whose data a breach involves (breach journey stage 3) |
| `pt-customer-experience-1` | bss:subdomain/contract-support | pt:subdomain/customer-support | Who notifies the individuals under the customer's contract, from Contract obligation advice (breach journey stage 3); the receiving Product Team subdomain may instead be Customer success & accounts |
| `pt-customer-experience-1` | pt:subdomain/customer-support | bss:subdomain/privacy-data-protection | A customer support request about an individual's personal data, for privacy request handling (Product Team journey map, Resolving a customer support request, Leads to; bss:journey/privacy-request-handling stage 1) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law requires an organization to keep an inventory or record of the personal data it holds, and what it must contain | US federal and the states involved (not listed); Canada federal (PIPEDA) and provinces | statute and regulator guidance (state privacy agencies such as cppa.ca.gov; www.priv.gc.ca) |
| `bss-data-management-security-1` | What a person may ask about their personal data (access, correction, deletion, portability, stopping use), how a request is verified, and the time to answer | US states involved (not listed); Canada federal (PIPEDA) and provinces | statute and regulator guidance (cppa.ca.gov; www.priv.gc.ca; iapp.org comparisons) |
| `bss-data-management-security-1` | Which authorities may inquire into a personal data breach or privacy matter and with what powers (for example state attorneys general or a federal agency in the US; the Office of the Privacy Commissioner in Canada) | US federal and states involved; Canada federal and provinces | regulator sites and statute |
| `bss-data-management-security-1` | What a service provider holding data for a business customer must do when one of the customer's users makes a privacy request | US states involved; Canada federal | statute and regulator guidance |
| `mgmt-strategy-governance-1` | What a personal data breach notice to affected individuals and to authorities must contain, to whom it goes and by when, and whether a review or approval step may delay it. | United States, federal (sector rules) and the states whose residents are affected (not listed); Canada, federal (breach of security safeguards reporting) and provincial | Regulators: US Federal Trade Commission and state attorneys general; Office of the Privacy Commissioner of Canada and provincial commissioners |
| `mgmt-strategy-governance-1` | Whether public statements by a company during an incident are bound by any disclosure rule (for example securities disclosure, once Durion has outside investors). | United States, federal and Delaware; Canada, federal and provincial | US Securities and Exchange Commission; Canadian Securities Administrators |
| `pt-customer-experience-1` | Duties to notify affected individuals, and any authority, after a breach of personal data, and their timing and content | US federal and the US states where the affected people live (not recorded) | Federal regulator guidance and the state statutes or attorney-general guidance for the states involved |
| `pt-customer-experience-1` | Duty of a service provider holding data for a business customer to tell that customer of a breach, and who then notifies the individuals | US federal and the states involved (not recorded); Canada federal and provincial | State breach statutes' service-provider provisions; Office of the Privacy Commissioner of Canada guidance |
| `pt-customer-experience-1` | Reporting and notifying a breach of security safeguards, and keeping records of breaches | Canada, federal (and any province with its own private-sector law) | Office of the Privacy Commissioner of Canada guidance and the federal regulations |
| `pt-customer-experience-1` | Handling a customer's or individual's request about personal data that arrives through customer support | US states involved (not recorded); Canada federal | State privacy statutes and regulator guidance; Office of the Privacy Commissioner of Canada guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Business Support context map (ontologies/business-support/domain-models/context-map.md, section 3: 'Data protection authorities / Privacy & data protection / notifications, inquiries / Two-way') against the Management Team's decision that Compliance always leads a government inquiry, on any subject including privacy, as the single point of contact (ontologies/management/domain-models/domain-map.md, Decisions from review; mgmt:catalog/policy/compliance-leads-every-government-inquiry, whose own open question asks for agreement from bss-data-management-security). The graph description of bss:capability/privacy-request-handling sides with Compliance for inquiries; follow-up questions after a breach notice fall between the two. Not resolved; agents: bss-data-management-security and mgmt-risk-compliance. |
| `mgmt-strategy-governance-1` | Who delivers a breach notice to an authority: the Business Support context map has 'Data protection authorities / Privacy & data protection / notifications, inquiries / Two-way'; the Management Team has Compliance lead every government inquiry, a disclosure gate in Governance and Compliance for anything leaving the company, and this capability's graph relation to Compliance for 'dealings with regulators'. Already reported from Business Support's side (bss:catalog/capability/breach-notification, open question 5). Changes a specification's outcome; listed under for_steward. |
| `pt-customer-experience-1` | Term clash: the Management glossary defines 'Support request' as workplace technology support (mgmt:capability/workplace-user-support); the Product Team uses support request for a customer's request to Customer support. Proposed the distinct term 'Customer support request' for the Product Team glossary. Changes none of a journey's stages, an owner or an outcome; park in ontologies/management/domain-models/domain-map.md. |
| `pt-customer-experience-1` | The Business Support journey map (Notifying a personal data breach, stage 3) names the Customer success partner as the Product Team role with Support request handling, while the Product Team graph makes the Support specialist accountable for the capability. Would change a journey's stages (see for_steward 1). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Whether 'whose data it is' in the personal data inventory means kinds of people, the business customer the data is held for, or both, and whether an entry may ever name a person. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How often the Privacy officer reviews the personal data inventory and what follows an entry found wrong after it was relied on. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a jurisdiction entry in the inventory should wait for the Privacy officer's confirmation before it stands (secondary mode ai-led-human-approved) rather than be reviewed afterwards. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The approving role for a release or deletion in Privacy request handling is read as the Privacy officer; the mode reason says 'a role'. | ontologies/management/domain-models/domain-map.md (open questions on roles) |
| `bss-data-management-security-1` | What a person is told when a legal hold prevents the deletion they asked for. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What the record of a privacy request holds, who may read it and its retention period. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether what Privacy & data protection supplies to Compliance is reviewed for personal data first, and what may go about a person. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Corporate communications (mgmt:capability/corporate-communications) already guarantees the approved outside message in a declared emergency and emits it on the cross-domain contract to Customer support; Emergency communications coordination now does the same. Which capability carries emergency messages, and whether the cross-domain contract's source capability changes, is not recorded. Same subdomain and same accountable role, so no owner changes. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who approves an emergency message: the Brand and communications steward or the Chief executive officer (role question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How the two halves of the disclosure gate combine, and their order with the approval. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What the record of what was said holds, who reads it and how long it is kept; no capability names the post-emergency review on the Management side. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether an emergency message may name a person. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | The set limits within which AI answers customer support requests, and what makes a case escalated, disputed or sensitive (including whether a breach-related request is sensitive) | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether a breach notice may go out under the capability's AI-autonomous mode (unattended, reviewed after the effect) or needs a person before it goes | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What is kept about a customer support request, who may read it and for how long | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | No cross-domain contract exists for the row 'Customer support / SRE / reported incidents' (Customer Experience to Product Development); not used in this journey, so not written | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the team may adapt an approved emergency message for its customers (Management cross-domain contract open question 3, which asks for pt-customer-experience's agreement); this agent's side: no source lets the team change it, so the contract treats it as undecided | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | The graph gives the Customer success partner no edge to Support request handling, though the breach journey (stage 3) and other journeys name that role beside it | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
