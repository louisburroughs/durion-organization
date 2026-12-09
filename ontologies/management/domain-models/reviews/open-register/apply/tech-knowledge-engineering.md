---
status: draft
agent: tech-knowledge-engineering
---

# Applying the open register: tech-knowledge-engineering

Source line added to every entry changed: `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. No W row of the four registers names this agent first; the items below are those of `FINAL-SET.md` that name it or change a file its subdomains own. P, R and E items were not answered (tech-092, tech-089, tech-091, tech-094, tech-095 stay open).

## Changed

Paths are under `ontologies/technical/` unless shown.

| Item | File | What changed |
| --- | --- | --- |
| tech-040 | `knowledge-catalog/capabilities/ambiguity-criteria-writing.md` | New capability entry (draft): writes the ambiguity criteria; role (Ontology methodologist) and mode (ai-led-human-approved) marked Proposals, as the condition requires; stage 2 use of `domain-agent-method-release`. |
| tech-040 | `knowledge-catalog/specifications/ambiguity-criteria-writing.feature` | New specification, 5 scenarios (approved criteria available; declined not used; no method version approved without criteria; criteria decide no meaning; test not extended, per tech-041). |
| tech-040 | `knowledge-catalog/contracts/ambiguity-criteria-writing.md` | New capability contract, modelled on `product-ontology-guideline-drafting`: 6 guarantees, 4 new error codes, edge `ambiguity-detection` requires it. |
| tech-040 | `tools/operations/ambiguity-criteria-writing.yaml` | New tool design: propose (ai-led, approval before effect), approve, decline, read; verbs follow the allowed list; approver `tech:role/ontology-methodologist`. Realization `build` marked proposed, not reviewed by Component sourcing. |
| tech-043 | `knowledge-catalog/capabilities/product-ontology-guideline-drafting.md` | Open question 1 closed: `tech:capability/standards-proposal-drafting` submits; Technical-map-only row drawn. |
| tech-043 | `knowledge-catalog/contracts/product-ontology-guideline-drafting.md` | Open question 1 closed in the same words. |
| tech-043 | `tools/operations/product-ontology-guideline-drafting.yaml` | Two open notes reworded: route and submitting capability decided; hearing of stewards stays open. |
| tech-053 | `knowledge-catalog/capabilities/ontology-coverage-measurement.md` | Open question 2 closed: measure applies only to a product's catalog and graph before transfer; trial or sample-application result is marked "ontology check missing". |
| tech-053 | `knowledge-catalog/contracts/ontology-coverage-measurement.md` | Same, in open question 2. |
| tech-055 | `knowledge-catalog/capabilities/research-method-piloting.md` | A pilot is an open invitation on the existing two-way row, accepted or declined by the Product Team's own consensus, no gate; open question 1 narrowed. |
| tech-055 | `knowledge-catalog/contracts/research-method-piloting.md` | Input "A willing Product Team's research" and open question 1 reworded; recording capability left to `pt-management`. |
| tech-055 | `knowledge-catalog/specifications/research-method-piloting.feature` | Scenario "A pilot is an open invitation that a Product Team may decline" added. |
| tech-055 | `tools/operations/research-method-piloting.yaml` | New command `request-pilot-host` (verb request, no approval; caller the Practitioner research methodologist); two notes reworded. |
| tech-056 | `knowledge-catalog/contracts/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md` | New cross-domain contract (draft) for the row "data catalog, stewardship": Business Support Data governance & stewardship to the registry, message "Data asset retired"; governing-team and retirement notices land in Domain modeling & context mapping over the existing "shared model registry" row. |
| tech-056 | `knowledge-catalog/capabilities/registry-and-data-catalog-alignment.md` | Open questions 1 and 5 closed or narrowed; contract link added. |
| tech-056 | `knowledge-catalog/contracts/registry-and-data-catalog-alignment.md` | Same; "Cross-domain contracts it relies on" now names the new contract. |
| tech-056 | `tools/operations/registry-and-data-catalog-alignment.yaml` | Open questions reworded; no event added (the contract names no event ids). |
| tech-057, tech-058 | `knowledge-catalog/capabilities/adr-and-ddr-practice.md` | Relabelled "DDR practice" (id unchanged) with the decided description; ADR-DDR link carries identifiers only; open question 1 narrowed. |
| tech-057, tech-058 | `knowledge-catalog/contracts/adr-and-ddr-practice.md` | Title relabelled; guarantee 7 added (identifiers only, neither practice changes the other's records); input and open question 1 reworded. |
| tech-057, tech-058 | `tools/operations/adr-and-ddr-practice.yaml` | Header, one input note and one open question reworded. |
| pt-007 | `knowledge-catalog/capabilities/ontology-rule-correction-method.md` | Use moved from stage 2 to stage 5 ("Correction of the entry") of `pt:journey/catalog-error-correction`, optional kept; "Starts when" and "Used by" updated. |
| pt-007 | `knowledge-catalog/contracts/ontology-rule-correction-method.md` | Related-capabilities rows redrawn: review `precedes` the method; method `parallel_with` catalog error correction (both stage 5). |
| pt-007 | `tools/operations/ontology-rule-correction-method.yaml` | Scope comment and `read-method` text say stage 5. |
| pt-076 | `knowledge-catalog/capabilities/semantic-model-registration.md` | Exception added: the harvested ontology goes by an offer edge, not an obligation; "Used by" names `pt:journey/product-retirement`. |
| pt-076 | `knowledge-catalog/contracts/semantic-model-registration.md` | Related-capabilities row added: `pt:capability/innovation-sharing` triggers registration, read as an offer. |

## Graph changes needed

| Item | Team graph | Change |
| --- | --- | --- |
| tech-040 | technical | Add node: id `tech:capability/ambiguity-criteria-writing`, type `Capability`, label "Ambiguity criteria writing", description "Writes the criteria by which domain agents recognize ambiguous or conflicting terms and rules, from the ontology engineering methods.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-led-human-approved`, `props.provider: in-house`, `props.mode_reason: "AI can draft criteria from the ontology engineering methods and past open questions; a role holder approves them, since criteria that miss a kind of ambiguity make the detection method miss it too."`, `sources: ["tech:catalog/capability/ambiguity-criteria-writing", "tech:catalog/contract/ambiguity-criteria-writing"]`. Role and mode are Proposals (condition of the decision). |
| tech-040 | technical | Add edges: `tech:capability/ambiguity-criteria-writing` `part_of` `tech:subdomain/ontology-engineering-methods`; `tech:capability/ambiguity-criteria-writing` `owned_by` `tech:role/ontology-methodologist`; `tech:role/agent-methods-engineer` `relates_to` `tech:capability/ambiguity-criteria-writing`. |
| tech-040 | technical | Add edge `tech:capability/ambiguity-detection` `requires` `tech:capability/ambiguity-criteria-writing`. |
| tech-040 | technical | In `tech:journey/domain-agent-method-release`, add a `uses` of `tech:capability/ambiguity-criteria-writing` at stage 2 ("Alignment with the knowledge-engineering lifecycle"). (The new stage after stage 4 for the missed-ambiguity test is tech-071 change 4, owned by `tech-ai-agent-engineering`.) |
| tech-040 | technical | Add `Document` nodes `tech:spec/ambiguity-criteria-writing` and `tech:contract/ambiguity-criteria-writing` with `documented_by` edges from the capability, in the form used for `product-ontology-guideline-drafting`; then run `generate_tools.py` for the four new permissions (`tech:permission/ambiguity-criteria-writing/propose-ambiguity-criteria`, `approve-ambiguity-criteria`, `decline-ambiguity-criteria`, `read-ambiguity-criteria`). |
| tech-043 | technical | Add edge `tech:capability/product-ontology-guideline-drafting` `precedes` `tech:capability/standards-proposal-drafting` (the draft is handed to it). `needs agreement from tech-architecture-standards`. |
| tech-058 | technical | Change `tech:capability/adr-and-ddr-practice`: label "DDR practice" (id unchanged), description "Maintains the practice for recording domain decisions (DDRs) alongside specifications; ADR practice sits in Architecture decision practice (ADRs)." |
| tech-058 | technical | Rename stage 5 of `tech:journey/product-technology-transfer-support` to "Check of the product ontology after the transfer is released"; the uses of `tech:capability/ontology-coverage-measurement` and `tech:capability/ontology-consistency-checking` stay. |
| tech-056 | technical | Add `Document` node `tech:contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship` (kind contract, `contract_kind: cross-domain`, sources `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`), with `documented_by` edges from `tech:subdomain/shared-semantic-model-registry` and `bss:subdomain/data-governance-stewardship`, in the form of the existing cross-domain contract nodes. |
| pt-007 | product-team | In `pt:journey/catalog-error-correction`, move the optional `uses` edge to `tech:capability/ontology-rule-correction-method` from stage 2 to stage 5 ("Correction of the entry"), keep `props.optional: true`, no new node. |
| pt-007 | product-team | Capability edges reported in the method's contract: `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method`; `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction`; replace the old `parallel_with` with the review and `precedes` to error correction. |
| pt-076 | product-team | Add edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration`, in `pt:journey/product-retirement` at its harvest stage, no new stage; `props.note: "an offer, not an obligation"` if the schema allows, else in the stage description. |
| pt-076 | technical | None: the edge is the Product Team's; the Technical node is unchanged. |
| tech-041 | technical | None beyond the tech-040 edge; the stage 5 gap wording of `domain-agent-method-release` (option A) is carried by `tech-ai-agent-engineering` in tech-071 change 4. |

## Error codes needed

| Item | Code | Meaning |
| --- | --- | --- |
| tech-040 | `tech.not-ready.ambiguity-criteria-not-approved` | Criteria are used, or a method version is approved on them, before the Ontology methodologist has approved them; nothing uses the criteria. |
| tech-040 | `tech.not-found.ambiguity-criteria-not-found` | Criteria to approve, decline or read are not found; nothing changes. |
| tech-040 | `tech.declined.ambiguity-criteria-draft-not-accepted` | The Ontology methodologist declines a drafted version; the draft goes nowhere and earlier approved criteria stand. |
| tech-040 | `tech.declined.outside-ambiguity-criteria-writing` | The criteria are asked to resolve an ambiguity, change a team's ontology, or serve as the test of another method; nothing of that is done. |

## Context-map links implied

| Item | Link | Change |
| --- | --- | --- |
| tech-043 | Ontology engineering methods to Technical standards (customer-supplier), Technical map only | Draw the row (tables and diagram), message "product ontology guideline proposals, handed to the submitting capability". `context-map-cartographer`; the existing row at line 59 named in round 2 is the Business Support/other row and not this one: cartographer to check it is not a duplicate. |
| tech-057 | Specification & contract methods and Architecture decision practice (ADRs), two-way, Technical-internal | Draw, or confirm if present, the row for the ADR-DDR link, message "identifiers only (id and status of the ADR or DDR, and for a DDR the ADR it should be read with), no text". `needs agreement from tech-architecture-standards`. |

## Domain map

| Item | Change |
| --- | --- |
| tech-058 | Technical domain map, Knowledge Engineering, Specification & contract methods: replace "ADR and DDR practice" by "DDR practice" (the practice for recording domain decisions; ADR practice sits in Architecture decision practice (ADRs)); do not change the Decisions-from-review rows. |
| mgmt-098 | Technical domain map open questions, Technical Team's proposals to Standards: record that `tech-knowledge-engineering` checked that the 11 node types and 11 edge types in `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` are the same lists, so the graph types can go to Standards after that check; the `props` conventions are not checked (the schema leaves them open). |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-041, tech-071 | `tech-ai-agent-engineering` | `ontologies/technical/knowledge-catalog/capabilities/ambiguity-detection.md` and its contract, specification and tool design | State that the method `requires` `ambiguity-criteria-writing` (open question 1 closed), that the missed-ambiguity test applies to this capability only, and write the new stage after stage 4 and the stage 5 gap wording of `domain-agent-method-release`. |
| tech-055 | `pt-management` | Product Team entries for the decision on a pilot invitation | Name the capability that records the team's accept or decline (`pt:capability/team-decision-record` or `pt:capability/consensus-decision-making`). |
| tech-055 | `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/capabilities/` for Knowledge acquisition & practitioner research and `research-privacy-safeguards` | Receive the open invitation on the existing two-way row; hosting team keeps recordings and transcripts. |
| tech-056 | `bss-data-management-security` | Business Support `data-catalog-maintenance` contract and context-map row | Agree and mirror the Business Support side of the new cross-domain contract; "Data asset retired" message. |
| tech-057 | `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/capabilities/adr-method-and-templates.md` and `business-decision-traceability` | State the ADR side of the identifiers-only link; the ADR's link to its business decision stays in `business-decision-traceability`. |
| tech-043 | `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/capabilities/standards-proposal-drafting.md` | Name `product-ontology-guideline-drafting` as the source of the drafts it submits. |
| pt-007 | `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/capabilities/catalog-error-correction.md` | Say the method is offered at stage 5 (moved from stage 2). |
| pt-076 | `pt-product-evolution` | `ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md` and the product-retirement journey text | State the offer edge to `tech:capability/semantic-model-registration`, an offer and not an obligation. |
| tech-053 | `tech-experimentation-innovation` | `portability-pattern-capture`, `technology-transfer-experiments` and `pattern-catalog-curation` entries, contracts and tool designs | Mark a sample-application or trial result "ontology check missing"; where they still say the point is open, close it by citing tech-053. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-031 | The W row (KE 3 direct tools route to Catalog stewardship; KE 6 shared non-adoption) names `tech-delivery-practices-tooling` first and states no exact operation; not applied. |
| tech-027, tech-028 | Retiring Technical error codes under the mgmt-099 rule is the steward's, and the codes named belong first to other agents; none of the four codes this agent's contracts add or use was retired. |
| tech-040 | The realization `build` for the new tool design is the agent's proposal, not reviewed by Component sourcing; the permission entries for the four new operations and for `request-pilot-host` need `generate_tools.py` (a steward step). |
| tech-043 | The graph still relates `product-ontology-guideline-drafting` to Standards directly; whether that relation is replaced by the Technical standards route needs agreement from `tech-architecture-standards`. |
| tech-055 | Which Product Team capability records the decision is for `pt-management`; practitioner recruitment and withdrawal (contract open question 3) stay open. |
| tech-056 | The contract names no event ids, so the tool check's event warnings for this row are unchanged; knowledge formats and the Data steward's scope (open questions 2, 3) stay open. |
| bss-061, pt-006 | Nothing in this agent's files changes: Practitioner research methods holds no restricted store (tech-055), and Knowledge Engineering takes part in a withdrawn-source case only if the source sits in the registry. |
| tech-092 | P item (the measure of what a technology transfer must preserve) stays open; not answered. |
