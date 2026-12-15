# Recheck notes: Product Ontology (pt:domain/product-ontology, class core)

Reviewed 14 December 2026 against the buy-or-build criteria. All values are recommendations; the Product Team may go another way and record why.

| capability | was | now | reason |
| --- | --- | --- | --- |
| actor-role-and-journey-modeling | build | build | Distinctive core modeling; no platform does it. |
| agent-tool-exposure | build | build | The product's own distinctive behaviour; open-source protocol libraries inside it. |
| api-documentation | buy | open_source | Deterministic; open-source generator in the product's own pipeline, no subscription. |
| approved-knowledge-publishing | build | open_source | Open-source publishing platform; Durion adds the release rule. |
| bounded-context-mapping | build | build | Distinctive core modeling. |
| bundle-indexing-and-competency-testing | build | open_source | Open-source graph store and query engine. |
| capability-and-specification-writing | build | build | Distinctive core behaviour. |
| catalog-change-control | build | open_source | Open-source version control and review workflow, plus Durion's checks. |
| catalog-error-correction | build | open_source | Same workflow as change control. |
| catalog-version-history | build | open_source | Version control already keeps history. |
| change-impact-tracing | build | open_source | Open-source graph store with standard queries. |
| contract-definition | build | build | Distinctive core behaviour. |
| domain-agent-scoping | build | build | Distinctive; uses Technical Team agent methods. |
| evidence-handoff | build | build | Small piece, cheaper to build than adapt. |
| existing-knowledge-inventory | build | build | Small piece, cheaper to build than adapt. |
| glossary-drafting | build | build | Distinctive vocabulary work. |
| knowledge-graph-authoring | build | open_source | Open-source graph formats, validators and store; Durion adds types and checks. |
| mcp-catalog-generation | build | build | Small distinctive generator from the product's own contracts. |
| meaning-approval | build | open_source | Open-source review workflow; Durion adds decision-rights rules. |
| model-decision-record | build | open_source | Plain documents in version control with an open decision-record format. |
| ontology-bundle-setup | build | build | Small scaffold of the product's own layers. |
| permissions-catalog-maintenance | build | build | Product's own catalog feeding the MCP catalog; not an identity service. |
| practitioner-interviews-and-observation | buy | open_source | A full SaaS would hold practitioner data and add a subscription; run an open-source platform instead. |
| rag-source-curation | build | open_source | Open-source document store and index; Durion adds manifest and licence rules. |
| research-privacy-safeguards | buy | provider_handover | Privacy and consent rules need legal judgement; outside expert through Legal. |
| rule-classification-and-state-modeling | build | build | Distinctive core behaviour. |
| rule-correctness-review | build | build | Distinctive core behaviour. |
| scope-change-modeling | build | build | Distinctive core modeling. |
| shared-asset-dependency-tracking | build | open_source | Edges in an open-source graph store. |
| shared-model-registration | build | build | Small; the registry itself is the Technical Team's. |
| strategic-domain-modeling | build | build | The most distinctive core behaviour. |

Counts: before 28 build, 3 buy. After 17 build, 13 open_source, 1 provider_handover.

## Questions for The Board

None.

## Cross-team points

- Several open_source choices (graph store, version control and review workflow, publishing) rest on one shared platform with the Technical Team's tooling (`tech-knowledge-engineering`); they should be chosen once, not per capability. Needs agreement from `tech-knowledge-engineering`.
- research-privacy-safeguards: the outside privacy expert is instructed through Business Support Legal (`bss-legal`); research-consent records are kept as The Board decided on 11 December 2026. Needs agreement from `bss-legal`.
- shared-model-registration depends on the Technical Team's shared semantic model registry.

## Proposals

- Proposal: pick one graph store and one repository workflow for the whole product ontology bundle, so the 13 open_source capabilities share it and add no new subscription. Builds on the criteria's "open-source adopt" outcome; adopting it needs the Technical Team's agreement.
