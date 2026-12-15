# pt-product-ontology: round 4b findings

Sources: `ontologies/product-team/domain-models/decisions-steward-survey.md`, rows "Product Ontology n" (PO n). All proposals below are Proposals until The Board confirms them.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| pt:journey/catalog-first-behavior-change | 6 | 1 | PO 7 (MCP catalog generated in the pipeline from OpenAPI.yaml and permissions.yaml after implementation) | Move stage 6 (Regeneration of the MCP tool catalog) after stage 7 (Release to engineering). |
| pt:journey/agent-tool-exposure-request | 4 | 4 | PO 1 (agent tool exposures need team consensus) | On stage 4 add `pt:capability/consensus-decision-making` and `pt:capability/team-decision-record` and role Consensus facilitator. Stage name Old: "Decision on confirmation and halt controls." New: "Team decision on the exposure and its confirmation and halt controls." |
| pt:journey/agent-tool-exposure-request | 3 | 6 | PO 9 (exposure allowed before an AI agent standard is approved, provisionally, after a check against Business Support's security and privacy policies, rechecked once a standard is approved) | Remove the gap "Until AI agent standards are approved, there is nothing to check the exposure against." |
| pt:journey/initial-ontology-establishment | 3 | 4 | PO 15 (bundle recorded as Durion IP by notice after the inventory) | On stage 3 remove `bss:capability/ip-recording`; on stage 4 add `bss:capability/ip-recording` and role IP recorder. |
| pt:journey/initial-ontology-establishment | 17 | 4 | PO 7 (MCP catalog generated after implementation; exposure selects a subset) | On stage 17 remove `pt:capability/mcp-catalog-generation` and `tech:capability/mcp-tool-catalog-generation` and role MCP generator maintainer. Stage name Old: "Generation of the first MCP tool catalog." New: "Selection of the first agent tool exposures." Outcome Old: "contracts, a generated MCP tool catalog and scoped domain agents" New: "contracts, the first agent tool exposures and scoped domain agents". |
| pt:journey/initial-ontology-establishment | 12 | 6 | PO 3 (Model decision record holds each business rule's decision as a DDR) | Remove the gap on Model decision record. |
| pt:journey/initial-ontology-establishment | 13 | 6 | PO 1 (the first model needs team consensus; decision rights agreed in Ontology bundle setup) | Remove the gap "The guidelines do not yet say what agreement a product's model needs...". |
| pt:journey/initial-ontology-establishment | 16 | 6 | PO 7 (access capabilities sit in Permissions catalog maintenance, the lexicon in MCP catalog generation) | Remove the gap "No capability covers access capabilities ... or the generated lexicon". |
| pt:journey/initial-ontology-establishment | 18 | 6 | PO 9 (standards cover the production agent; drafting agents follow guide 7) | Remove the gap on whether AI agent standards apply to drafting agents. |
| pt:journey/existing-product-ontology-build | 13 | 6 | PO 3 | Remove the gap on Model decision record. |
| pt:journey/existing-product-ontology-build | 19 | 6 | PO 7 | Remove the gap "No capability covers access capabilities ... or the generated lexicon". |
| pt:journey/existing-product-ontology-build | 21 | 6 | PO 9 | Remove the gap on whether AI agent standards apply to drafting agents. |
| pt:journey/shared-model-contribution | 3 | 6 | PO 15 (bundle already recorded as Durion IP; the governing team authorizes reuse inside Durion, Intellectual property support advising; needs agreement from `bss-legal`) | Remove the gap "Whether contributing a model to another team needs any IP step is not decided." Needs agreement from `bss-legal`. |
| pt:journey/rule-correctness-review | 1 | 2 | PO 12 (the team picks rules by the method's criteria) | On stage 1 add `tech:capability/rule-correctness-review-method`. |

Not flagged: PO 13 says a catalog correction takes Data governance's approved assessment as input (`pt:journey/catalog-error-correction` stage 2), but I found no accepted capability that is clearly that assessment, so it stays for the team consent round (Business Support's agents may name one).

No other findings: I consent to the rest.
