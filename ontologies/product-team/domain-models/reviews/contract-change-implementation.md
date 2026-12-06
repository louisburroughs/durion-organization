---
id: pt:domain-model/review/contract-change-implementation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Implementing a contract or tool catalog change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/contract-change-implementation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-delivery-practices-tooling-1`, `tech-delivery-practices-tooling-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Where does Agent action trail tooling end and Agent action observability begin (both contracts mark it for the steward)? | A capability's owner: which subdomain builds the trail reader, and whether the two share one built component. |
| `sourcing` | Does Agent action observability sit in stage 5 of the agent and service identity journey, and does agent activity reach Security monitoring? | A journey's stages (bss:journey/agent-and-service-identity-lifecycle) and whether the tooling must hand over to a bought security monitoring application. |
| `sourcing` | What does stage 3 of tech:journey/mcp-generator-release check, and does release wait on it (security-policy-incorporation open question 1)? | A journey's stages and a specification's outcome: whether the generator release is held on a permission-mapping check. |
| `sourcing` | When the shared model registry and the data catalog disagree, which side changes? | A specification's outcome for registry-and-data-catalog-alignment (list only, or change one side). |
| `sourcing` | Who holds a research method pilot's records? | A capability's owner for the records and a specification's outcome (the retention error); it also decides whether piloting stays manual or joins a research repository. |
| `tech-delivery-practices-tooling-1` | Which subdomain owns the meaning of the API documentation standards: API documentation & contract tooling (domain map, graph part_of and owner) or Technical standards (context-map row direction, graph relation 'setting and proposal')? And does an approved revision go through Standards proposal drafting or straight to Standards? | The specification's outcome (where an approved revision ends) and possibly the capability's owner; also which side writes the cross-domain contract for the row 'API documentation standards'. |
| `tech-delivery-practices-tooling-pass2-tech` | When no API documentation standard is maintained, does the Product Team's stage 4 go on documenting to guide 5 (tech:catalog/contract/api-documentation-standards, error tech.not-found.api-documentation-standards-not-found) or publish nothing as current (pt:catalog/contract/api-documentation takes 'The documentation tooling', generators and the documentation standard, as an input needed always; pt.provider-unavailable.api-documentation-tooling-unavailable)? The two contracts give different outcomes and the Product Team error does not tell missing standards apart from unavailable generators. | The specification outcome of pt:capability/api-documentation (and its contract input and error) at stage 4 of pt:journey/contract-change-implementation. |
| `tech-delivery-practices-tooling-pass2-tech` | Should pt:journey/contract-change-implementation check the updated API documentation before deployment (for example by using tech:capability/documentation-and-permissions-checks after stage 4)? Today Pipeline ontology checks runs at stage 3, before the documentation is updated, and checks the ontology; no capability of the journey checks documentation, and the Release deployment contract says nothing about it. | The journey's stages (a check stage, or a capability added to stage 4 or 5). |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `tech:capability/ai-assisted-interview-method`, `tech:capability/agent-led-domain-research`, `tech:capability/ambiguity-detection`, `tech:capability/security-policy-incorporation`, `tech:capability/api-documentation-standards`, `tech:capability/standards-proposal-drafting`, `tech:capability/agent-conducted-practitioner-interviews`, `tech:capability/practitioner-observation-method` | None |
| None | None | `tech:capability/ontology-practice-assessment`, `tech:capability/ontology-check-integration`, `tech:capability/ontology-freshness-measurement` | None |
| None | None | `tech:capability/tool-catalog-refresh-in-pipelines`, `tech:capability/contract-compatibility-checking`, `tech:capability/documentation-and-permissions-checks` | None |
| None | None | `tech:capability/agent-action-trail-tooling`, `tech:capability/agent-confirmation-and-halt-controls`, `tech:capability/agent-action-observability`, `tech:capability/pipeline-tooling-provision`, `tech:capability/architecture-demonstration` | None |
| None | None | `tech:capability/innovation-adoption-register` | None |
| None | None | `tech:capability/registry-and-data-catalog-alignment`, `tech:capability/semantic-model-registration` | None |
| None | None | `pt:capability/help-content-currency`, `pt:capability/support-issue-pattern-capture` | None |
| None | None | `pt:capability/catalog-error-correction` | None |
| None | None | `tech:capability/research-method-piloting` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `tech:capability/ai-assisted-interview-method` | buy | method publication | The output is a method and interview guide set by the methodologist, published like the other Technical Team methods. A bought publishing application with drafting help and an approval step is enough. | A guide drafted with AI help is not the method until the Practitioner research methodologist sets it (guarantee 4).<br>The method holds no personal data and no research records (guarantees 5 and 6).<br>The method set before stands when a revision is not set. |
| `tech:capability/agent-led-domain-research` | buy | method publication | A versioned research method published to Product Teams once approved, like the other method capabilities. Nothing here runs research, so no bespoke tool is needed. | A version reaches Product Teams only once the Agent methods engineer approves it (guarantee 4).<br>The approved method binds no team and puts nothing into a team's RAG or catalog (guarantee 5).<br>A declined version does not stand; the earlier approved version is unchanged. |
| `tech:capability/ontology-practice-assessment` | build | ontology quality tooling | The assessment reads the measurements the ontology quality tooling produces, and the drafting and approval belong beside them. Durion builds that tooling already, so the assessment is built with it. | Only an approved assessment starts a method revision (guarantee 1).<br>Each gap names the evidence it rests on; no assumed coverage meaning or quality criterion (guarantee 4).<br>Changes, approves or requires nothing in a team's ontology (guarantee 2). |
| `pt:capability/help-content-currency` | buy | customer support content | Help content is authored and kept in the customer support desk the Product Team would buy; checking its currency and drafting updates is a feature of that application. The currency signal comes from the product ontology repository. | No update to help content stands until the accountable role approves it.<br>No content is brought ahead of the approved catalog.<br>A lagging item names why it lags. |
| `tech:capability/tool-catalog-refresh-in-pipelines` | build | API and tool catalog generation | The step wraps the MCP tool catalog generator Durion builds and runs only a released version of it. It belongs with that generator. | A step runs only a released generator version and says which (guarantee 1).<br>Packaged and tested only in a tools-development sandbox (guarantee 2).<br>The Technical Team runs the step for no team; the regenerated catalog is the team's (guarantee 6). |
| `tech:capability/contract-compatibility-checking` | buy | API and tool catalog generation | Comparing two versions of an API contract for incompatible changes is a common, deterministic function available off the shelf. Buying it fits the OpenAPI generation already proposed as bought. | A release says what it compares and which changes it reports as incompatible (guarantee 1).<br>The same release gives the same findings on the same two versions (guarantee 4).<br>Changes, approves or blocks nothing; findings stay with the team (guarantees 2 and 3). |
| `tech:capability/ambiguity-detection` | buy | method publication | The output is a versioned method for domain agents, published once approved. A publishing application suffices. | A version reaches Product Teams only once the Agent methods engineer approves it (guarantee 5).<br>No gap is filled with a plausible meaning; conflicts are reported without a winner (guarantees 2 and 4).<br>Binds no team and resolves no ambiguity for it (guarantee 6). |
| `tech:capability/security-policy-incorporation` | buy | standards publication | Mapping a published policy into a draft standard is document work with a confirmation step, like standards check definition. The same publishing application serves it. | Only a published security policy is incorporated (guarantee 3).<br>Carried into a proposal only once the Standards proposer confirms nothing was lost or altered (guarantee 1).<br>Keeps no version of a policy and binds no team until Standards approves (guarantees 4 and 5). |
| `tech:capability/ontology-check-integration` | build | ontology quality tooling | The steps package checks Durion builds, so they are built with them. Packaging runs only in the Technical Team's sandboxes. | Packaged steps stand only once the Pipeline tooling engineer approves them (guarantee 1).<br>Nothing is packaged from unreleased checks; each step tests what its check tests (guarantees 2 and 3).<br>No team is required to adopt the steps; the Technical Team runs no team's pipeline (guarantees 4 and 5). |
| `tech:capability/innovation-adoption-register` | build | recommendation and adoption register | It passes recommendations into the one recommendation and adoption register, which is already proposed as a lab register Durion builds. The hand-over is built with that register. | Writes nothing into the register itself; the entry is made by the Recommendation and adoption register.<br>What is passed names teams, never a person.<br>One register of recommendations and adoptions (Technical domain map). |
| `tech:capability/ontology-freshness-measurement` | build | ontology quality tooling | A deterministic measurement over the catalog format Durion defines, like coverage measurement. It is built with the other ontology quality tooling. | A query only: changes no entry and sets no review date.<br>Approves or holds no release; acting on a stale entry is the Product Team's.<br>Runs only in tools-development sandboxes when the Technical Team runs it. |
| `tech:capability/api-documentation-standards` | buy | standards publication | The output is a proposed standard revision put to the API contract steward. A publishing application serves it, as for other standards drafting. | No unapproved standard is binding on any team.<br>Documents no team's API and runs nothing in a team's pipeline.<br>A revision stands only once approved. |
| `tech:capability/standards-proposal-drafting` | buy | standards publication | Drafting and versioning a standard proposal with a proposer's confirmation is document work. The publishing application already proposed for standards serves it. | Every command waits for the Standards proposer before it takes effect.<br>Approves, publishes or retires no standard; Standards' decision is an input fact.<br>Binds no team. |
| `tech:capability/agent-action-trail-tooling` | build | agent oversight tooling | Trail tooling must fit Durion's own MCP tools and permission files, and it is built and approved in the Technical Team's sandboxes, like agent evaluation tooling. Teams then embed it. | Keeps or disposes of no product's trail and sets no retention period.<br>Grants or revokes no identity and halts no agent.<br>Built and tested only in non-production sandboxes. |
| `tech:capability/agent-confirmation-and-halt-controls` | build | agent oversight tooling | The controls hook into Durion's tool designs and permissions, so they are built. They are designed and verified in the sandboxes with the other agent tooling. | AI helps; a person verifies each control before release.<br>Sets no team's autonomy level and confirms, halts or restores no agent itself.<br>Built and tested only in non-production sandboxes. |
| `tech:capability/agent-action-observability` | build | agent oversight tooling | Observability of agent actions reads the same trail as the trail tooling and is built with it. Generic monitoring could be bought later, but the agent-specific part is Durion's. | Keeps no trail and observes, halts or restricts no agent in a product.<br>Requires no team to use the tooling.<br>No provider or product is named. |
| `tech:capability/agent-conducted-practitioner-interviews` | buy | method publication | The output is a versioned method for agent-conducted interviews, completed by the Agent methods engineer. A publishing application suffices; no session is run here. | A version stands only once the Agent methods engineer completes it.<br>Runs no session, recruits nobody, obtains no consent, holds no research records.<br>Touches no personal data. |
| `tech:capability/practitioner-observation-method` | buy | method publication | Like the interview method, the output is a method version set by the methodologist. The same publishing application serves it. | A version stands only once the Practitioner research methodologist approves it.<br>Observes no practitioner and holds no research records.<br>Touches no personal data. |
| `tech:capability/research-method-piloting` | manual | research method piloting | A pilot is a methodologist's judgement on sessions with practitioners, and who holds the pilot's records is open. Until that is decided, a person does the work and records the result. | The pilot result is the Practitioner research methodologist's judgement.<br>No output carries personal data; no pilot records are held until the holder is decided.<br>Offers the method to no team and runs no team's research. |
| `pt:capability/catalog-error-correction` | build | product ontology change control | Correcting a catalog entry is change control on the product ontology, which is proposed as a repository Durion builds. The correction and notice belong there. | Nothing stands and nobody is told until the Catalog steward approves.<br>Regenerates no contract or tool and halts no agent.<br>Emits no event while the cross-domain rows do not carry the notice. |
| `pt:capability/support-issue-pattern-capture` | buy | customer support content | Recurring questions are found in the support requests the customer support desk already holds. Pattern capture is a feature of that bought application. | A pattern is evidence, never a need, a decision or a rule.<br>Recorded unattended and reviewed afterwards.<br>Nothing crosses to Catalog stewardship & change control while no context-map row carries it. |
| `tech:capability/documentation-and-permissions-checks` | build | API and tool catalog generation | The checks test Durion's own documentation rules and permissions file format, alongside the permissions file tooling Durion builds. They are built with the API and tool catalog generators. | Corrects no documentation and decides no permission.<br>Runs no team's pipeline and approves or blocks no release.<br>A drafted rule change stands only once the owning role approves it. |
| `tech:capability/pipeline-tooling-provision` | build | pipeline tooling | Releases of pipeline tooling are prepared and tested in the Technical Team's sandboxes and offered to teams, who run them in their own pipelines. The release packaging is Durion's. | Runs no team's pipeline and deploys nothing for a team.<br>Builds and tests nothing in production.<br>Binds no team to take up a release. |
| `tech:capability/registry-and-data-catalog-alignment` | build | shared semantic model registry | Alignment reads the shared semantic model registry Durion builds and lists differences with the data catalog. It is built with that registry. | Makes or changes no data catalog entry; the entry is an input fact.<br>Changes no registered model's meaning or an asset's owner, steward or classification.<br>Differences are only listed until it is decided which side changes. |
| `tech:capability/semantic-model-registration` | build | shared semantic model registry | Registration is the core write of the shared semantic model registry Durion builds. It belongs in that registry. | Deterministic: the offer is an input fact, never a request to approve.<br>Changes no registered model, team ontology, data catalog or adoption register.<br>The originating team governs its model. |
| `tech:capability/architecture-demonstration` | build | demonstration | A demonstration is built and run only in a tools-development sandbox. It uses the sandboxes Durion provisions. | Nothing is shown to a team until the Reference architect confirms it.<br>Nothing runs outside a tools-development sandbox.<br>Approves, requires or stops no team's adoption and records none in the register. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | tech:subdomain/api-documentation-contract-tooling | tech:subdomain/technical-standards | An approved revision of the API documentation standards, ready to be proposed for standards approval (the only row runs the other way: Technical standards to API documentation & contract tooling, 'API documentation standards') |
| `tech-delivery-practices-tooling-1` | tech:subdomain/api-documentation-contract-tooling | pt:subdomain/product-engineering | The API documentation standards as advice before Standards approves them (approved ones travel on mgmt:catalog/contract/standards-to-product-engineering-approved-standards); also to pt:subdomain/contracts-mcp-tool-catalog |
| `tech-delivery-practices-tooling-1` | pt:subdomain/contracts-mcp-tool-catalog | tech:subdomain/api-documentation-contract-tooling | A team's report of gaps in the API documentation standards (tech:journey/api-documentation-standard-revision trigger) |
| `tech-delivery-practices-tooling-1` | mgmt:subdomain/standards | tech:subdomain/api-documentation-contract-tooling | Whether the API documentation standards are approved, and the published version (the Management row 'proposed ⇄ approved standards' names Technical standards, not this subdomain) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | Within the Technical Team, not across teams: the Technical context map runs 'API documentation standards' from Technical standards (tech-architecture-standards) into API documentation & contract tooling, while the domain map and graph place the standards' maintenance here with the API contract steward as owner. tech:catalog/capability/standards-check-definition open question 4 raised the same point from the other side and asked for agreement from tech-delivery-practices-tooling; this run does not resolve it. Would change the specification's outcome of this capability (where an approved revision goes) and which side writes the cross-domain contract. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Agent oversight tooling (trail, confirmation and halt, observability) may move from the sandboxes group to the shared component registry once released as reusable components. | ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components) |
| `sourcing` | Whether contract compatibility checking stays bought depends on what is compared and which changes count as incompatible (its open question 2). | ontologies/technical/domain-models/domain-map.md (Component sourcing) |
| `sourcing` | Help content currency may need the product ontology repository's change notice; no context-map row carries it to the support desk. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Route by which ontology check steps and pipeline tooling reach Product Teams is undecided; needs agreement from tech-knowledge-engineering and pt-product-ontology. | ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling) |
| `tech-delivery-practices-tooling-1` | No row carries API documentation & contract tooling to or from a Product Team (standards as advice; gap reports); the same gap is already open for OpenAPI generation and permissions file tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the API documentation standards restate, add to or hold guide 5's Established documentation rule. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether documentation that misses the standards is rejected in the pipeline (guide 5 proposed CI control; guidelines rule 14 Proposed). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which OpenAPI specification version the standards follow and how a change reaches them through the anti-corruption layer. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Version and transition rules for a revised API documentation standard (mgmt.undecided.standard-version-and-transition-rules). | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The validators could not be run in this session (no shell); validate_tools.py and validate_catalog.py should be run on the four files, in particular the empty preconditions list on the propose operation. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | No edge ties tech:capability/api-documentation-standards to Standards' approval or publication (mgmt:capability/standards-publication-and-versioning appears only as a contract input), so 'approved by Standards' cannot be followed in the graph. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | A Product Team's gap report has no input in any operation of the API documentation standards tool design (propose-api-documentation-standards-revision takes gaps only from Technical roles). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | 'Only approved standards are binding' is a domain-map decision with no catalog policy; the capability has no governed_by edge. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | Because other agents appended to the same file at the same time, the section for this journey sits between other journeys' sections (lines about 1904 to 1931 when written), not at the very end; its content is whole. | ontologies/technical/domain-models/competency-questions.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
