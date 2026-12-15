# Recheck notes: Knowledge Engineering (core), 14 December 2026

Before: 13 buy, 13 build, 1 manual. After: 22 open_source, 4 build, 1 manual.

| capability | was | now | reason |
| --- | --- | --- | --- |
| adr-and-ddr-practice | buy | open_source | Published practice; open-source publishing platform, Durion writes content; no SaaS in a core domain. |
| ai-assisted-interview-method | buy | open_source | Same: published method. |
| ambiguity-criteria-writing | build | open_source | Published method like the others; one shared publishing platform, no build needed. |
| capability-and-cross-domain-contract-method | buy | open_source | Published method. |
| domain-modeling-and-context-mapping-method | buy | open_source | Published method. |
| gherkin-acceptance-criteria-method | buy | open_source | Published method. |
| knowledge-graph-and-catalog-method | buy | open_source | Published method. |
| model-adoption-record | build | open_source | Open-source RDF store holds records; Durion adds the behaviour. |
| model-reuse-compatibility-assessment | build | build | Judging meaning compatibility is distinctive; no platform does it. |
| ontology-consistency-checking | build | open_source | Open-source SHACL and RDF libraries plus Durion's own shapes (as the repository already does). |
| ontology-coverage-measurement | build | open_source | Open-source query engine plus Durion's queries. |
| ontology-freshness-measurement | build | open_source | Open-source store and scheduler plus Durion's rules. |
| ontology-method-coaching | buy | open_source | Draws on published methods; coaching is Durion's own; no subscription. |
| ontology-practice-assessment | build | build | Distinctive assessment against Durion's method; no platform fits. |
| ontology-rule-correction-method | buy | open_source | Published method. |
| pipeline-ontology-checks | build | open_source | Open-source CI runner and validators; Durion supplies the scripts. |
| practitioner-observation-method | buy | open_source | Published method. |
| practitioner-research-safeguards | buy | open_source | Published method; consent records stay under Business Support policies. |
| product-ontology-guideline-drafting | buy | open_source | Markdown guidelines in the repository, published on the same platform. |
| registry-and-data-catalog-alignment | build | open_source | Open-source data catalog or RDF store with standard exports; Durion adds the mapping. |
| research-method-piloting | manual | manual | Small, rare, human judgement; no component worth adding. |
| reverse-engineer-existing-product | build | build | Distinctive Durion behaviour, no fitting platform; built on open-source graph tools. |
| rule-correctness-review-method | buy | open_source | Published method. |
| semantic-model-registration | build | open_source | Open-source RDF store holds models; the building team still governs its model. |
| shared-model-adoption-support | build | build | Distinctive AI-autonomous guidance over the registry. |
| shared-model-fault-notification | build | open_source | Plain rule over the open-source store plus an open-source notification component. |
| story-to-capability-decomposition-method | buy | open_source | Published method. |

## Questions for The Board

None. The criteria settled every line.

## Cross-team points

- Fourteen methods share one open-source publishing platform (one component, per the recheck being read per application). Its choice sits with Component sourcing in `tech-architecture-standards`.
- The registry lines (open_source) depend on the same open-source RDF store used by the quality tooling (the repository already uses Oxigraph, rdflib and pySHACL); a shared choice with `tech-architecture-standards`.
- Practitioner research safeguards touch consent records, governed by Business Support's policies (`bss-data-management-security`); nothing here changes them.

## Proposals

- Proposal: treat "publishing platform" and "RDF store plus validators" as two named shared components, so a build-or-buy record is written once for each rather than 22 times. Builds on the criteria's note that a decision is made per component. Needs agreement from `tech-architecture-standards`.
