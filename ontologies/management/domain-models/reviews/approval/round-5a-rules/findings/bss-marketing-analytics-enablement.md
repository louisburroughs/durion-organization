# bss-marketing-analytics-enablement: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| bss:catalog/policy/marketing-and-analytics-methods-and-training-only | bss:role/analytics-methods-steward |

Reason: the rule covers the whole domain. The analytics methods steward owns two of the three listed capabilities and the live boundary the rule records (reporting definitions that bind only after Standards approves them, Marketing & Analytics Enablement 10).

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| bss:catalog/policy/marketing-and-analytics-methods-and-training-only | 2 | `ontologies/business-support/knowledge-graph/graph.yaml` (accepted capabilities of Marketing methods & training); the rule's own first sentence | **Proposal:** add `bss:capability/marketing-method-library` to `graph_nodes`. It is the marketing counterpart of `bss:capability/analytics-method-library`, which is listed. Its accepted description ("shared marketing methods that Product Teams and the Management Team use to run their own marketing") is the exact boundary the rule states. |
| bss:catalog/policy/marketing-and-analytics-methods-and-training-only | 2 | `decisions-steward-survey.md`, Marketing & Analytics Enablement 10; the rule's "What it does not change", bullet 4 | **Proposal:** add `bss:capability/reporting-standards-definition` to `graph_nodes`. The rule states how reporting definitions bind, and that capability holds them (its accepted description repeats decision 10). |
| bss:catalog/policy/marketing-and-analytics-methods-and-training-only | 4 | `CLAUDE.md`, "Subdomains are not roles" | **Proposal:** a domain is written as acting. Old: "Marketing & Analytics Enablement supplies methods and training." New: "Methods and training for marketing and analytics sit in Marketing & Analytics Enablement." |
| bss:catalog/policy/marketing-and-analytics-methods-and-training-only | 4 | BRIEF.md, "Record" (approval sets `status: accepted`, a version and a `decision` field) | **Proposal:** remove the line that goes out of date on acceptance. Old: "This is a draft. It restates recorded text and is not agreed until the steward approves it." New: "It restates recorded text." |

The three open questions (where method help stops, whether the Technical Team and Business Support's own domains use the methods, one Business Support-wide advisory rule) are not settled by any recorded decision. Marketing & Analytics Enablement 12 adds the Management Team's corporate market intelligence for research methods only, which does not answer the second question, so they stay open.

No other findings: I consent to the rest.
