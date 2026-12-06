---
id: bss:domain-model/review/agent-and-service-identity-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Giving an AI agent or service an identity and access

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/agent-and-service-identity-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Do the Technical Team's agent safeguards (trail tooling, confirmation and halt controls) also serve AI agents and services in corporate systems, which the journey covers ('in a product or in corporate systems'), or only a Product Team's agent, as the graph describes them? | The specification's outcome of both capabilities (a scenario for corporate agents, and who operates the controls), and whether stage 3 applies to corporate agents in bss:journey/agent-and-service-identity-lifecycle |
| `tech-ai-agent-engineering-1` | In a security incident, is an AI agent stopped by its team's halt control or by revoking its access in Identity & access management (or both, in which order)? | The journey's stages (a link between stage 3 controls, stage 5 monitoring and stage 6 revocation) and the outcome of the halt-controls specification's fifth scenario |
| `tech-ai-agent-engineering-1` | How is a tool's confirmation requirement declared: in permissions.yaml (so Permissions catalog maintenance and Permissions file tooling carry it at stage 2) or elsewhere? | Whether halt controls requires the stage 2 capabilities (a typed edge and a precondition) and the specification's outcome on applying controls to the tool catalog |
| `tech-delivery-practices-tooling-1` | Where does the line run between Agent action observability (Reliability & observability practices) and Agent action trail tooling (Automation & agent tooling): which records the agent's action trail and which observes it? | Which capability owns the trail tooling, and this specification's outcome (and the gap on stage 2 of tech:journey/agent-action-observability-provision). |
| `tech-delivery-practices-tooling-1` | In stage 5 of Giving an AI agent or service an identity and access, does agent activity a Product Team observes with this tooling reach Security monitoring (and by which row), or does this capability belong instead with the controls in stage 3? | The journey's stage 5 (its capabilities and roles: no Technical or Product Team role is named there) and whether Security monitoring requires this capability. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/sre | Approved agent action trail tooling, and verified confirmation and halt controls, for the team to keep the trail and operate the controls on its own agent |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/contracts-mcp-tool-catalog | Verified confirmation and halt controls, for the team to apply to the tools its agent may call |
| `tech-ai-agent-engineering-1` | pt:subdomain/sre | tech:subdomain/automation-agent-tooling | A Product Team's need for a trail of, or controls on, its agent |
| `tech-ai-agent-engineering-1` | bss:subdomain/records-management-retention | tech:subdomain/automation-agent-tooling | The retention schedule and legal-hold rules for AI agent logs that the trail tooling must allow for |
| `tech-ai-agent-engineering-1` | tech:subdomain/reliability-observability-practices | tech:subdomain/automation-agent-tooling | The monitoring tooling the trail is fitted to (cross-domain inside the Technical Team; no section-1 row) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/security-operations-incident-response | How agent activity observed with the offered tooling is made available to Security monitoring (stage 5 of bss:journey/agent-and-service-identity-lifecycle; bss:catalog/contract/security-monitoring open question 1). The activity itself would come from the Product Team's SRE, for which no row exists either. |
| `tech-delivery-practices-tooling-1` | bss:subdomain/records-management-retention | tech:subdomain/reliability-observability-practices | The retention and legal-hold rules for AI agent logs that the tooling must allow a holder to carry out (graph relates_to). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/reliability-observability-practices | The agent frameworks the tooling observes, and the agent action trail tooling it is fitted to (graph relates_to; tech:journey/agent-action-trail-tooling-release stage 3). Inside the Technical Team, between two domains; only the domain coupling (customer–supplier) is recorded. |
| `tech-delivery-practices-tooling-1` | tech:subdomain/technical-standards | tech:subdomain/reliability-observability-practices | The AI agent requirements for how agents are checked (graph relates_to). Inside the Technical Team, between two domains; no subdomain row. |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | A Product Team putting an agent into production, as a trigger for the tooling (tech:journey/agent-action-observability-provision trigger); the existing row is one-way, out to the team. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether keeping a trail of an AI agent's actions, how long, and with what content (including personal data a user gives the agent) is required or limited by law | US federal and the states involved (not listed); Canada federal (and provinces involved) | Regulator guidance and statute on automated systems and record keeping; privacy regulator guidance on logs holding personal information |
| `tech-ai-agent-engineering-1` | Whether human oversight of, confirmation before, or a means to halt an AI agent's actions is required by law or by a standard Durion must meet | US federal and the states involved (not listed); Canada federal; EU (AI Act) only if Durion goes beyond the US and Canada | Statute and regulator guidance; NIST AI RMF (www.nist.gov) and OWASP LLM Top 10 'excessive agency' (owasp.org) as standards-body evidence, not law |
| `tech-delivery-practices-tooling-1` | Whether any law requires, limits or sets a period for keeping logs of an AI agent's actions in a product | US federal and the states where customers and data are located (not listed); Canada federal and provincial | Statutes and regulator guidance on AI systems and on record keeping |
| `tech-delivery-practices-tooling-1` | What personal data an AI agent's action trail may capture about customers or users, and on what terms | US federal and the states involved (not listed); Canada federal (and provinces where applicable) | Privacy statutes and regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | The graph description of tech:capability/agent-action-observability ('keeps a trail of its product AI agent's actions') overlaps tech:capability/agent-action-trail-tooling ('records what a product's agent did'), owned in a different domain (AI & Agent Engineering, tech-ai-agent-engineering); the Technical journey map records the split as a gap. Reported, not resolved; same-team, cross-domain. |
| `tech-delivery-practices-tooling-1` | bss:catalog/contract/security-monitoring says AI agent activity is 'observed as the Technical Team's practices set out', but neither the Technical nor the Business Support context map carries anything between Reliability & observability practices and Security operations & incident response (bss-data-management-security). Would change stage 5 of bss:journey/agent-and-service-identity-lifecycle. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | No context-map row carries agent tooling (trail tooling, controls) from Automation & agent tooling to a Product Team, nor a team's need back; same gap as agent evaluation tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Where agent action trail tooling ends and agent action observability begins (graph gap on tech:journey/agent-action-observability-provision stage 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which wrong actions halt an agent automatically; this domain is asked for a proposal by pt:capability/production-ai-agent-oversight open question 2, and it goes through the standards path. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which autonomy levels exist and what a complete trail contains, while no AI agent requirement is approved. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How the retention schedule and legal holds for AI agent logs reach the Technical Team, and what period applies (bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything open questions 1 and 2). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The row 'Automation & agent tooling / access requests / Two-way' with Identity & access management exists, but nothing records whether it carries anything for an agent's or service's identity; not relied on here. | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the Agent tooling engineer alone verifies and approves, or the MCP generator maintainer or Agent methods engineer also do; who holds the role. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No review of the personal-data flags by Data Management & Security; a product's trail may hold what a user asked the agent, and a confirmation may name the person who confirmed. | ontologies/business-support/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether tooling may be built and offered against proposed, not approved, AI agent requirements. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The line between Agent action observability and Monitoring tooling provision (same subdomain). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What the approval checks ('a complete trail') and whether the Reliability practice engineer's view is needed first. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Personal data in an agent's action trail and which Business Support security and privacy policy applies; no policy specific to agent identities or logs is written (gap on stage 2 of the identity journey). | ontologies/business-support/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the tooling must support legal holds and retention for agent logs, given no row brings the rules to Reliability & observability practices. | ontologies/business-support/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Observability tooling engineer role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
