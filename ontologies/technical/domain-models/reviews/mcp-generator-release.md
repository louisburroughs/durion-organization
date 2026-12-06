---
id: tech:domain-model/review/mcp-generator-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing an MCP tool catalog generator

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mcp-generator-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Where does Agent action trail tooling end and Agent action observability begin (both contracts mark it for the steward)? | A capability's owner: which subdomain builds the trail reader, and whether the two share one built component. |
| `sourcing` | Does Agent action observability sit in stage 5 of the agent and service identity journey, and does agent activity reach Security monitoring? | A journey's stages (bss:journey/agent-and-service-identity-lifecycle) and whether the tooling must hand over to a bought security monitoring application. |
| `sourcing` | What does stage 3 of tech:journey/mcp-generator-release check, and does release wait on it (security-policy-incorporation open question 1)? | A journey's stages and a specification's outcome: whether the generator release is held on a permission-mapping check. |
| `sourcing` | When the shared model registry and the data catalog disagree, which side changes? | A specification's outcome for registry-and-data-catalog-alignment (list only, or change one side). |
| `sourcing` | Who holds a research method pilot's records? | A capability's owner for the records and a specification's outcome (the retention error); it also decides whether piloting stays manual or joins a research repository. |
| `tech-architecture-standards-1` | Stage 3 of tech:journey/mcp-generator-release names Security policy incorporation for a check of a generator's permission mapping against Business Support's security policy, but the capability builds policies into proposed standards and checks no generator. Is the check a new capability (and in which subdomain: Technical standards, MCP tool generation or Business Support's Security policy & risk), is it done through an approved standard the generator must meet, or is the stage removed? Does release wait on it? | The journey's stage 3 (its capabilities, or its existence) and the outcome of tech:catalog/specification/mcp-tool-catalog-generation (precondition 4 of its contract) |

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
| `tech-architecture-standards-1` | bss:subdomain/privacy-data-protection | tech:subdomain/technical-standards | Privacy requirements to build into proposed standards (graph description and context-map note say security and privacy policies; the only row into Technical standards carries security policies; Business Support's privacy requirements row goes to Product Teams only) |
| `tech-architecture-standards-1` | tech:subdomain/mcp-tool-generation | tech:subdomain/technical-standards | A generator version's permission mapping, for the check at stage 3 of tech:journey/mcp-generator-release (no row in section 1 of the Technical context map) |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | bss:subdomain/security-policy-risk | A mapped draft for Business Support's view that nothing was lost or altered (journeys name the Security risk architect at this stage; the row runs one way, into the Technical Team) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | Whether a security standard written in Security policy & risk binds teams before it is incorporated into a technical standard Standards approves: Business Support's policy says security policies bind every team as they are (bss:catalog/policy/security-policies-published-once-for-every-team, points 2 and 4); the Technical and Management domain maps say only approved standards bind. Already open in bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies, open question 1. Would change none of a journey's stages, an owner or a specification's outcome here; park in ontologies/management/domain-models/domain-map.md (Standards). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Agent oversight tooling (trail, confirmation and halt, observability) may move from the sandboxes group to the shared component registry once released as reusable components. | ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components) |
| `sourcing` | Whether contract compatibility checking stays bought depends on what is compared and which changes count as incompatible (its open question 2). | ontologies/technical/domain-models/domain-map.md (Component sourcing) |
| `sourcing` | Help content currency may need the product ontology repository's change notice; no context-map row carries it to the support desk. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Route by which ontology check steps and pipeline tooling reach Product Teams is undecided; needs agreement from tech-knowledge-engineering and pt-product-ontology. | ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling) |
| `tech-architecture-standards-1` | Whether privacy requirements reach Technical standards on a row of their own, or with the security policies row (needs agreement from bss-data-management-security). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What happens to a proposal or approved standard when a security policy it incorporates is revised or retired. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether Business Support (Security risk architect, Privacy officer) confirms an incorporation, and on which row its view comes back. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No cross-domain contract exists for the row 'Technical standards / proposed ⇄ approved standards (Standards)'; it belongs with Standards proposal drafting, which submits the proposal, and was not written here. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | The Technical tools file for Security policy incorporation emits and mirrors no event, so bss:event/security-policy-and-standards/security-policy-published-to-technical-standards has no Technical counterpart; the event id should be mirrored once the inbound side is designed. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | bss:event/security-policy-and-standards/security-policy-retired names only pt:subdomain/product-engineering as counterpart, although withdraw-security-policy sends the notice of retirement to tech:subdomain/technical-standards too (needs agreement from bss-data-management-security). | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | tech:role/mcp-generator-maintainer, named at stage 3 of tech:journey/mcp-generator-release, is a caller of no operation of Security policy incorporation nor of read-security-policy; it can read neither a published policy nor an incorporation. Follows the steward's answer on the stage 3 check already in the review notes. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
