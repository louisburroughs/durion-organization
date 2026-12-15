# tech-delivery-practices-tooling: 4 roles, 1 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `tech:role/api-contract-steward` | 3, 5 | `ontologies/technical/domain-models/domain-map.md`, subdomain table (API documentation & contract tooling: "Upkeep of the approved API documentation standard (EP-OPS-06)"); engineering principles approved as standards by The Board, 15 December 2026 (Management domain map, Decisions from review). The description calls the standard "proposed for approval", names technologies (Swagger/OpenAPI, OpenAPI.yaml) and leaves out the permissions file it is accountable for (`tech:capability/permissions-file-tooling`). | Old: "Responsibility for the Swagger/OpenAPI documentation standards proposed for approval, the tooling that generates OpenAPI.yaml, and the contract compatibility checks that teams run in their own pipelines." New: "Responsibility for keeping the approved API documentation standard (EP-OPS-06) current, for the tooling that generates each product's API description and keeps its permissions file beside it, and for the contract compatibility checks that teams run in their own pipelines." Name unchanged. |

No other findings: I consent to the rest.
