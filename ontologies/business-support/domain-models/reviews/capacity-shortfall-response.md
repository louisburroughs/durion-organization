---
id: bss:domain-model/review/capacity-shortfall-response
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a capacity shortfall

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/capacity-shortfall-response` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `bss-legal-1`, `bss-service-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Does External coach engagement cover a shortfall of coaching capacity, or only a need for expertise in-house coaching lacks? The shortfall journey uses it for the first; the graph's reason gives the second. | Stage 4 of bss:journey/capacity-shortfall-response (whether the capability belongs there) and the outcome of the first scenario. |
| `bss-coaching-mediation-1` | Who buys outside coaching and whose budget pays: the Business Support Team's own operating budget, the team coached, or the corporation through the Management Team's purchasing? | The owner of the purchase stage and a precondition of the contract (which capability makes 'a provider is under contract' true); it would touch the Management and Product Team maps. |
| `bss-coaching-mediation-1` | What may be told to an outside coach and what may it report back, given the confidentiality wall? | The outcome of a specification scenario that is not written yet, and the hand-over and hand-back operations. |
| `bss-legal-1` | In a capacity shortfall, can an external law firm stand in for the Legal domain's own roles? Legal advice already comes from a third-party expert service; what runs short is the Business Support roles that instruct it and approve its results. | Whether stage 4 of bss:journey/capacity-shortfall-response uses bss:capability/outside-counsel-engagement at all, and the outcome of the capacity scenario. |
| `bss-legal-1` | Who buys outside legal services: Business Support from its own budget, the requesting team, or the Management Team's Procurement? (Journey gap, bss:journey/outside-counsel-engagement stage 2.) | The capability's scope and owner for selecting and engaging a firm (here, Procurement Advisory, or the Management Team's Procurement), and whether a budget and limit check is a precondition. |
| `bss-service-management-1` | Is Service level performance reporting wanted at all (the graph marks it basis: proposal; the domain map's wording for Service usage & demand reporting covers usage only), and does it sit there or beside Service level definition in Service catalog & service levels? | The capability's owner (Service demand analyst or Service catalog owner) and stage 1 of the journey. |
| `bss-service-management-1` | When does a service level count as slipping? The journey's trigger depends on it and no rule or threshold exists. | The specification's outcome: a scenario for detecting a shortfall cannot be written until it is decided. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/consensus-decisions-escalation | bss:subdomain/team-individual-coaching | The Business Support Team's chosen remedy for a coaching capacity shortfall (outside help), and the status of the engagement back to the team's work coordinator (Project management). Four of the five Team Management subdomains have no recorded links. |
| `bss-coaching-mediation-1` | bss:subdomain/team-individual-coaching | bss:subdomain/sourcing-purchasing | A request for sourcing advice on coaching providers (stage 2 of bss:journey/external-coach-engagement). The only row into Sourcing & purchasing advice from a provider-finding subdomain is from Recruiting partner sourcing. |
| `bss-coaching-mediation-1` | bss:subdomain/team-individual-coaching | bss:subdomain/contract-support | A request for the contract with a coaching provider, with its confidentiality terms (stage 4 of the same journey). No row. |
| `bss-legal-1` | Business Support Team Management (the choice of remedy, bss:journey/capacity-shortfall-response stage 3) | bss:subdomain/regulatory-compliance-advisory (outside-counsel-engagement) | That the team chose outside help as the remedy for a shortfall in the Legal domain. The context map records no link for four of the five Team Management subdomains. |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory (outside-counsel-engagement) | the buyer and payer of the firm's services (not decided: Business Support's own budget, the requesting team, mgmt:subdomain/procurement; payment in the Management Team's Payables) | The engagement of the firm and its fee for payment. No row carries either. |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory (outside-counsel-engagement) | any team outside the Legal domain that needs the advice | The translated advice. The rows with Product Teams and the Management Team name compliant-path design, obligations and dispute case support, not outside counsel's advice. |
| `bss-service-management-1` | bss:subdomain/service-usage-demand-reporting | mgmt:subdomain/shared-services-management | Performance against the service agreements (graph relation); the only row with Shared services management carries 'service agreements' and starts in Service catalog & service levels |
| `bss-service-management-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/project-management | The service level performance report, for the choice of remedy in stage 3 (Team capacity planning); Team Management's subdomains have no recorded links |
| `bss-service-management-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/service-usage-demand-reporting | Response records (when a request was answered); the row 'service usage' carries requests recorded as usage, and no capability records a response. Same domain, shared model; listed because nothing produces the fact |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether any law limits or requires confidentiality terms with an outside coach of employees (a duty to report, disclosure in a dispute, a processor or service-provider agreement for personal data passed to the provider) | US federal and the states where people work (not listed); Canada federal and provincial | Statute or regulator guidance on workplace privacy and on personal data passed to a service provider |
| `bss-coaching-mediation-1` | Whether an outside coach working alongside the team raises a worker-classification or co-employment point for Durion | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance on independent contractors |
| `bss-legal-1` | Whether outside law restricts who may give legal advice, and how a law firm's advice stays protected from disclosure when a role that is not a lawyer translates it and passes it on | US (the states involved, which are not listed); Canada (provinces) | State bar and professional-conduct rules (www.americanbar.org for the model rules); case law or statute on privilege at www.law.cornell.edu |
| `bss-legal-1` | What an engagement with a law firm must contain (scope, fees, conflicts of interest) | US (the states involved, not listed); Canada (provinces) | Professional-conduct rules (www.americanbar.org for the model rules); a Canadian law-society source is a candidate for the allow-list |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The graph's mode reason for bss:capability/external-coach-engagement ('expertise Durion lacks') and its use in bss:journey/capacity-shortfall-response stage 4 (a shortfall of capacity) do not say the same thing. Both are in the Business Support graph; put to the steward because it changes a journey's stage. |
| `bss-coaching-mediation-1` | Buying: the Business Support domain map has Procurement Advisory advise while 'the Product Team buys' and 'the Management Team buys for the corporation'; neither says who buys a service the Business Support Team needs for its own capacity. Files: ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md. Put to the steward (owner of the purchase stage). |
| `bss-legal-1` | Provider of legal advice against the capacity remedy: the Business Support domain map decides legal advice is given by a third-party expert service, while bss:journey/capacity-shortfall-response (graph and ontologies/business-support/domain-models/journey-map.md, stage 4) treats outside counsel as extra capacity for Business Support. Both are Business Support's own files; the answer would change the journey's stage 4. |
| `bss-legal-1` | Who instructs outside counsel is split by subject: disputes and litigation from the Management Team's Disputes & claims (ontologies/management/domain-models/domain-map.md, Decisions from review), everything else from Business Support's Legal domain (graph proposal). The two are consistent as written; who buys and pays in either case is recorded nowhere. Changes no stage today beyond the for_steward question on buying. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Whether published coaching service levels hold under an outside coach, and whether teams are told the coach is from outside. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whose agreement an outside coach needs (the team or colleague coached) and who chooses the provider. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | When an outside coaching engagement ends, who says the need is met, and what is kept of it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether a contract is written for an external-party row of a context map (Training & coaching providers to Team & individual coaching), and by which side; none exists in the Business Support catalog for any external party. | ontologies/technical/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What happens when the outside coaching provider cannot deliver. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The capability is a proposal (basis: proposal), not from the domain map; it stands or falls with the steward's view of the journey bss:journey/external-coach-engagement. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether an external law firm is the same party as the third-party expert service (legal), and whether outside counsel engagement is the capability that puts that service in place for the other Legal capabilities. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No catalog entry in Business Support states as a rule that counsel for disputes and litigation is instructed from Disputes & claims; such a rule would be the Management Team's to write. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Who may ask for outside counsel through this capability beyond the Legal domain's own roles (a Product Team, the Technical Team, the Management Team), or whether a team buys it itself within its limits. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in a brief to a law firm: which subdomain holds it and what may go to the firm. To be reviewed by Data Management & Security. The existing code bss.undecided.personal-data-to-legal-expert-service is reused although it names the expert service. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether a firm's advice and its translation are kept, where and for how long; what happens when a firm cannot deliver. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The journey map names the Business Support work coordinator at stage 4; the graph gives the capability to the Regulatory advisor. Which role engages outside help in a shortfall is a role question. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | The external-party rows for External law firms have no contract (the template allows an external party as 'from'); none was written because the brief limits cross-domain contracts to another domain. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | No service level has a value and Service level definition has no catalog entry; what a level promises, how performance is measured and over what period are undefined. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | No capability records when a request was answered or closed; Service satisfaction measurement records the same gap. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Who outside Service Management may read a service level performance report, and whether teams are shown how a service performed for them. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | The AI summary of misses 'reviewed afterwards' (graph mode reason): who reviews it and against what. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Whether request and response records hold personal data (the person who asked or answered); if so, Data Management & Security must review the contract. Needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | bss:catalog/contract/service-satisfaction-measurement and its capability entry say Service level performance reporting has no catalog entry; it now has one. Not edited here. | ontologies/business-support/domain-models/domain-map.md |
| `bss-service-management-1` | Who holds the Service demand analyst role (role question). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
