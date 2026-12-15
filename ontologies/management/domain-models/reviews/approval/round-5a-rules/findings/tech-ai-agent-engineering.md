# tech-ai-agent-engineering: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| tech:catalog/policy/model-providers-watched-in-automation-agent-tooling | tech:role/model-provider-watcher |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| tech:catalog/policy/model-providers-watched-in-automation-agent-tooling | 4 | Statement 1 makes a subdomain act ("CLAUDE.md", Conventions: subdomains are not roles) | Old: "1. The Technical Team's Automation & agent tooling watches AI model providers and tells the teams when a model changes or is ending." New: "1. Watching AI model providers sits in the Technical Team's Automation & agent tooling. The teams are told from there when a model changes or is ending." |
| tech:catalog/policy/model-providers-watched-in-automation-agent-tooling | 5 | `ontologies/technical/domain-models/decisions-steward-survey.md`, row "Architecture & Standards 9" (model dependencies are read from each product's shipped-component record by model provider watch, not kept in the register) | Remove the bullet "How it is known which team depends on which model: ... (gap, `tech:journey/model-change-notice`, stage 2)." Add under Statement or Where it comes from: "Which product depends on which model is read from each product's shipped-component record (Technical decisions, Architecture & Standards 9)." |
| tech:catalog/policy/model-providers-watched-in-automation-agent-tooling | 5 | `ontologies/technical/domain-models/decisions-steward-survey.md`, row "AI & Agent Engineering 7" (L4-25, The Board, 11 December 2026); `ontologies/management/domain-models/decisions-steward-survey.md`, row "Shared Operations 7" | Remove the bullet "Who holds an AI model provider's account and contract (gap, `tech:journey/model-integration-provision`, stage 3)." Add to Where it comes from: "Procurement (Management Team) holds the shared contract with an AI model provider and each team gets its own account under it; the first team holds the account until Procurement lists the vendor as shared; the Technical Team keeps selecting the provider (Technical decisions, AI & Agent Engineering 7; Management decisions, Shared Operations 7)." |

Graph nodes, kind (application policy) and the title are right. Open points left as they are: which providers and models are watched, how much notice is given, whether Technical risk reporting also carries what the watch sees, and law on AI systems. No decision settles these.

No other findings: I consent to the rest.
