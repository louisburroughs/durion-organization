# tech-delivery-practices-tooling: round 4b findings

All rows are Proposals. "Survey" = `ontologies/technical/domain-models/decisions-steward-survey.md`; owners are the `owned_by` edges in the graphs.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| tech:journey/pipeline-tooling-development | 1 | 3 | owner of `tech:capability/tooling-needs-gathering` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/pipeline-tooling-development | 4 | 2 | `tech:capability/cross-context-validation` (owner `tech:role/innovation-generalizer`, already on the stage) | Add capability `tech:capability/cross-context-validation`. Needs agreement from `tech-experimentation-innovation`. |
| tech:journey/pipeline-tooling-development | 6 | 6 | Survey, Experimentation & Innovation 4 (delivery-tooling faults are warned "using the one register"); Technical domain map, Reusable frameworks & components | Remove the gap. |
| tech:journey/pipeline-tooling-adoption | 1 | 3 | owner of `tech:capability/technical-service-offering` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/pipeline-tooling-adoption | 4 | 2 | Survey, Experimentation & Innovation 2 (Innovation adoption reporting reports on packaged innovations to their origin team); pipeline tooling is not a packaged innovation (Experimentation & Innovation 4) | Remove `tech:capability/innovation-adoption-register` from the stage. |
| tech:journey/pipeline-tooling-adoption | 4 | 6 | Technical domain map, Reusable frameworks & components ("the one register"); Survey, Experimentation & Innovation 4 | Remove the gap. |
| tech:journey/documentation-and-permissions-check-rollout | 3 | 3 | owner of `tech:capability/practical-experimentation` | Add role `tech:role/technology-researcher`. |
| tech:journey/documentation-and-permissions-check-rollout | 4 | 3 | owner of `tech:capability/adoption-documentation` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/mandatory-change-tooling-supply | - | 4 | Survey, Delivery Practices & Tooling 6 (the tooling is optional; a team may declare the change with its own proof) | Description. Old: "Gives every Product Team the pipeline tooling to make a declared mandatory change in its own product by the fixed date and to show that it is done." New: "Offers every Product Team optional pipeline tooling to make a declared mandatory change in its own product by the fixed date and to show that it is done." |
| tech:journey/mandatory-change-tooling-supply | 6 | 3 | owner of `tech:capability/adoption-support` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/mandatory-change-tooling-supply | 6 | 6 | Management domain map, Decisions from review ("Who keeps a product running when its Product Team cannot?" and "Which Management subdomain arranges cover…"); Survey, Experimentation & Innovation 4 | Remove the gap. It only restates these decisions. |
| tech:journey/api-documentation-standard-revision | - | 5 | Technical domain map, API documentation & contract tooling ("the approved API documentation standard (EP-OPS-06)"); EP-OPS-06 names no technology | Name. Old: "Revising the API documentation standards". New: "Revising the API documentation standard". |
| tech:journey/api-documentation-standard-revision | - | 5 | same | Description. Old: "Keeps the Swagger/OpenAPI documentation standards current by proposing revisions through the standards path and updating the tooling to match." New: "Keeps the approved API documentation standard (EP-OPS-06) current by proposing revisions through the standards path and updating the tooling to match." |
| tech:journey/api-documentation-standard-revision | 1 | 3 | owner of `tech:capability/tooling-needs-gathering` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/api-documentation-standard-revision | 5 | 3 | owner of `tech:capability/standards-publication-and-guidance` | Add role `tech:role/standards-proposer`. |
| tech:journey/openapi-generation-onboarding | - | 5 | Technical domain map ("generating each product's API description from its code"); capability label "API description generation" | Name. Old: "Setting up OpenAPI generation for a product". New: "Setting up API description generation for a product". (Id unchanged.) |
| tech:journey/openapi-generation-onboarding | - | 5 | same | Description. Old: "Helps a Product Team generate OpenAPI.yaml and keep permissions.yaml from its API source, so the contract and MCP generation have reliable inputs." New: "Helps a Product Team generate its API description and keep its permissions file from its code, so the contract and MCP generation have reliable inputs." |
| tech:journey/openapi-generation-onboarding | 1 | 3 | owner of `pt:capability/api-documentation` | Add role `pt:role/contract-and-tool-curator`. |
| tech:journey/contract-compatibility-check-lifecycle | 5 | 3 | owner of `tech:capability/tooling-needs-gathering` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/release-and-rollback-practice-adoption | 2 | 3 | owner of `tech:capability/architecture-demonstration` | Add role `tech:role/reference-architect`. |
| tech:journey/reliability-practice-adoption | 1 | 3 | owner of `tech:capability/technical-service-offering` | Add role `tech:role/innovation-disseminator`. |
| tech:journey/agent-action-observability-provision | 3 | 2 | Accepted `bss:capability/retention-schedule-management` and `bss:capability/legal-hold-handling` (Records management & retention, owner `bss:role/records-manager`); Technical domain map, "How far do legal holds and the retention schedule reach?" (AI agent logs included) | Add both capabilities and role `bss:role/records-manager`. The gap ("no … capability id was confirmed") is then closed: remove it. Needs agreement from the Business Support agent that owns Records management & retention. |
| tech:journey/component-inventory-and-dependency-watch | 2 | 3 | owner of `pt:capability/shipped-component-inventory`; Survey, Delivery Practices & Tooling other 8 (the inventory sits in Product engineering) | Add role `pt:role/product-engineer`. |
| tech:journey/component-inventory-and-dependency-watch | 3 | 3 | owner of `bss:capability/open-source-licence-advice` | Add role `bss:role/ip-recorder`. |
| tech:journey/delivery-tooling-fault-response | 1 | 6 | Survey, Experimentation & Innovation 4 (the gap quotes the decision) | Remove the gap. |

Not flagged, because no decision settles them: stage 4 of the check rollout (whether a check is mandatory or only offered; EP-OPS-06 settles it only for API descriptions), stage 2 of the contract compatibility checks (versioning a deliberate break), stage 2 of reliability practice adoption (who sets service-level targets), and stage 4 of monitoring tooling (retiring tooling).

No other findings: I consent to the rest.
