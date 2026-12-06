---
id: tech:domain-model/review/mandatory-change-method-supply
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Supplying the method for a mandatory cross-team change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mandatory-change-method-supply` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `pt-product-development-pass2-pt`, `sourcing`, `tech-experimentation-innovation-1`, `tech-experimentation-innovation-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Must a Product Team follow the Technical Team's method and use its tooling for a mandatory change, or only make the change by the fixed date? | The outcome of feature-implementation at stage 6 of tech:journey/mandatory-change-method-supply (an added precondition and scenario), and whether stages 4 and 5 are 'requires' rather than 'precedes' |
| `pt-product-development-pass2-pt` | Does stage 6 of tech:journey/mandatory-change-method-supply ('Planning and carrying out of the change in each product') include deploying the change, so that the journey uses pt:capability/release-deployment as mgmt:journey/mandatory-cross-team-change does at stage 4? As written, the change can be tracked to its date at stage 8 without ever reaching production. | The journey's stages (pt:capability/release-deployment added at stage 6 with a feature-implementation precedes release-deployment edge), and what 'carried out' means for the tracking at stage 8 |
| `tech-experimentation-innovation-1` | Must a method for a mandatory change be tried in Technology transfer experiments before Cross-team migration method supplies it? | The journey's stages (whether the stage 3 trial gates stage 5 publication) and the specification outcomes of Technology transfer experiments and Cross-team migration method; the parallel_with edge would become requires. |
| `tech-experimentation-innovation-1` | What is 'without losing its ontology' measured against? | The specification outcomes of Technology transfer experiments and Portability pattern capture: whether a judged trial or a pattern can ever be shown as preserving the ontology. |
| `tech-experimentation-innovation-1` | Must lessons drawn from one Product Team's transfer be generalized (Generalization & validation) before a portability pattern is approved? | The journey's stages (a generalization stage between support and capture) and the specification outcome of Portability pattern capture. |
| `tech-experimentation-innovation-pass2-tech` | When the trial of a method for a mandatory change has been declined by the Portability method steward, may Cross-team migration method still supply that method at stage 5, and if so marked how? | The specification outcome of Cross-team migration method (a scenario for supplying a method whose trial was declined) and of Technology transfer experiments (whether a declined trial is passed to the capability that supplies the method, not only to the Technology researcher); distinct from the open question of whether a trial is required at all. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `pt:capability/secure-coding`, `pt:capability/feature-implementation`, `pt:capability/automated-testing` | None |
| None | None | `pt:capability/release-planning-and-rollback` | None |
| None | None | `pt:capability/change-impact-tracing` | None |
| None | None | `pt:capability/campaign-management`, `pt:capability/marketing-materials-production`, `pt:capability/product-positioning` | None |
| None | None | `bss:capability/legal-awareness-training`, `bss:capability/marketing-compliance-guidance`, `bss:capability/marketing-template-provision`, `mgmt:capability/brand-usage-rules`, `tech:capability/incident-practice-guidance`, `tech:capability/portability-pattern-capture` | None |
| None | None | `bss:capability/policy-non-conformance-handling`, `tech:capability/standards-exception-advice` | None |
| None | None | `mgmt:capability/service-standards-alignment` | None |
| None | None | `tech:capability/technology-transfer-experiments`, `tech:capability/technology-transfer-support`, `tech:capability/tooling-needs-gathering` | None |
| None | None | `tech:capability/team-decision-record-keeping` | None |
| None | None | `mgmt:capability/progress-tracking`, `mgmt:capability/team-work-planning` | None |
| None | None | `tech:capability/experiment-based-learning`, `tech:capability/learning-effectiveness-review` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `pt:capability/secure-coding` | buy | code repository and delivery pipeline | Drafting, checking and approving code changes is what a bought code repository with pipeline security scanning does. Nothing in it is Durion-specific beyond the approval step and the link to published policies. | No security change stands without the Product engineer's approval (guarantee 1).<br>Checks only against published security policies and approved standards; no team copy (guarantees 2 and 3).<br>Deploys nothing; an approved change leaves only as a release to DevOps (guarantee 4). |
| `bss:capability/policy-non-conformance-handling` | buy | risk and non-conformance register | A shortfall with its open risk and agreed path, followed up until closed, fits a bought risk register, as Management's standards non-conformance handling was proposed. The open risk then reaches Enterprise risk in the same application. | A recorded shortfall never sets the published policy aside and is not an exception (guarantee 2).<br>No shortfall recorded against a draft policy (guarantee 3).<br>Open risk passes to Enterprise risk only from an approved assessment (guarantee 4). |
| `bss:capability/legal-awareness-training` | provider_handover | outside training service with internal release | The graph's provider is third-party, so the training content comes from an outside service and only the hand-over, approval and release are designed. The approved release is published where Business Support's other training is. | Training not supplied or checked by the service, or not approved, is never delivered (guarantee 2).<br>Each constraint taught names its jurisdiction; no US state is chosen when unknown (guarantee 1).<br>Training is offered, never a condition of a team's work (guarantee 3). |
| `pt:capability/release-planning-and-rollback` | buy | release and deployment tooling | Release plans, prepared ways back and roll-backs are standard features of bought deployment tooling. Release deployment was proposed in the same group. | No release plan stands before the deployment risk is accepted (guarantee 1).<br>Every planned release has a prepared way back before deployment (guarantee 2).<br>A roll-back in an incident stays with the team's Incident coordinator (guarantee 4). |
| `tech:capability/incident-practice-guidance` | buy | controlled publishing | Accepting and offering practices once to every Product Team is controlled publishing, as observability pattern adoption was proposed. Nothing is run in production. | A practice is offered only once the Reliability practice engineer has accepted it (guarantee 1).<br>An offered practice binds no team (guarantee 5).<br>The Technical Team handles and decides nothing in a product's incident (guarantee 4). |
| `pt:capability/change-impact-tracing` | build | ontology tooling | Tracing a change of meaning through the product ontology's graph edges and text references depends on Durion's own ontology format. It belongs with the product ontology repository Durion builds. | Tracing changes nothing it finds (guarantee 4).<br>The report is issued without per-link decisions and reviewed afterwards (guarantee 3).<br>The report decides no roadmap order (guarantee 5). |
| `tech:capability/standards-exception-advice` | buy | risk and non-conformance register | The advice attaches to an exception request that Management's standards exception handling was proposed to hold in a bought risk register. Keeping both in one application avoids a second copy of the request. | The advice decides nothing; only Standards grants or refuses (guarantee 2).<br>An AI-prepared analysis is not advice until the Standards proposer gives it (guarantee 4).<br>No advice on a standard that is not approved and published (guarantee 5). |
| `pt:capability/feature-implementation` | buy | code repository and delivery pipeline | Proposing, approving and declining code changes is the review workflow of a bought code repository. The team chooses its own tooling within approved standards. | No built change stands without the Product engineer's approval (guarantee 1).<br>No behaviour is built that the approved catalog and contracts do not describe (guarantee 3).<br>Deploys nothing; an approved change leaves only as a release to DevOps (guarantee 5). |
| `tech:capability/portability-pattern-capture` | buy | controlled publishing | An approved pattern made available to Reference architectures & patterns is controlled publishing, as migration method development was proposed. | No drafted pattern is available before the Portability method steward approves it (guarantee 2).<br>A pattern changes no reference architecture, proposes no standard and records no recommendation (guarantee 3).<br>An approved pattern is available with the transfer records it draws on (guarantee 1). |
| `tech:capability/technology-transfer-experiments` | build | lab record | A judged trial held with the method it tried is a Technical Team lab record, like practical experimentation. The trial itself runs in the tools-development sandboxes. | A trial runs only in a tools-development sandbox (guarantee 1).<br>No trial is judged until the Portability method steward has judged it (guarantee 2).<br>A trial recommends nothing and requires nothing of any team (guarantee 4). |
| `tech:capability/technology-transfer-support` | build | lab record | Support given is recorded with the team and the method, as adoption support was proposed in the lab register. The team's transfer work stays in its own product. | AI-prepared analysis reaches the team only as guidance the steward has given (guarantee 3).<br>Support does no work in any product and runs nothing in production (guarantee 4).<br>Support approves, requires and stops nothing and records no recommendation (guarantee 5). |
| `mgmt:capability/service-standards-alignment` | buy | service management | The check and amendment sit on the service agreement, which Service agreement management was proposed to hold in the Business Support service request desk. | Only approved service standards are applied (guarantee 3).<br>An amendment passes on only once the agreement owner has approved it (guarantee 4).<br>No agreement is checked for a service Business Support has not decided to offer (guarantee 6). |
| `tech:capability/tooling-needs-gathering` | build | lab record | Stated tooling needs feed Research agenda setting as candidate topics, and the agenda and innovation intake were proposed in the lab register. | No AI-drawn need is offered until the Innovation disseminator has recorded it (guarantee 2).<br>Recording a need commits the Technical Team to nothing (guarantee 3).<br>A need the team no longer has leaves the current view (guarantee 4). |
| `tech:capability/team-decision-record-keeping` | build | team register | The other teams' decision records were proposed in the team register Durion builds; consensus-only recording is Durion-specific. | No matter without consensus and no escalation outcome is shown as the team's decision (guarantees 2 and 3).<br>No disposal while a legal hold covers the record (guarantee 4).<br>No disposal before the retention schedule allows it (guarantee 5). |
| `pt:capability/automated-testing` | buy | code repository and delivery pipeline | Running tests on every built change and recording results is what a bought pipeline does; the graph mode is deterministic. | A change whose tests fail is not passed to DevOps as a release (guarantee 2).<br>A drafted test is not run until the Product engineer approves it (guarantee 3).<br>No test checks a drafted, unapproved contract (guarantee 4). |
| `bss:capability/marketing-compliance-guidance` | buy | controlled publishing | Constraints built into published methods and templates are controlled publishing, as the marketing method library was proposed. | No constraint Legal has not explained is stated (guarantee 1).<br>Unapproved constraints are never carried into what teams pick up (guarantee 3).<br>Business Support approves none of a team's own marketing (guarantee 4). |
| `bss:capability/marketing-template-provision` | buy | controlled publishing | Publishing approved templates for teams to adapt is controlled publishing, alongside the marketing method library. | A draft that is not approved is never among the published templates (guarantee 2).<br>No team needs approval to use a published template (guarantee 1).<br>Business Support produces no team's campaign or material (guarantee 4). |
| `mgmt:capability/brand-usage-rules` | buy | controlled publishing | Publishing the corporate brand usage rules sits with corporate brand stewardship in the publishing application; brand use findings are recorded beside them. | No corporate usage rule is applied to a product brand (guarantee 3).<br>The rules change only once a change is approved; AI approves none (guarantees 4 and 5).<br>A check applies the rules current at the time (guarantee 1). |
| `pt:capability/campaign-management` | buy | sales and marketing | Campaign plans, spend and runs fit the bought customer sales and contract application, where marketing goal setting and lead generation were proposed. | No campaign runs and nothing is spent without an approved plan (guarantee 2).<br>A running campaign never spends beyond its approved spend (guarantee 3).<br>A campaign uses only approved material (guarantee 4). |
| `pt:capability/marketing-materials-production` | buy | sales and marketing | Drafting and approving pieces for the team's own campaigns belongs with campaign management in the same application. | A piece that is not approved is never released or used in a campaign (guarantee 2).<br>What a piece says the product does comes only from the approved catalog (guarantee 4).<br>A declined piece does not stand (guarantee 3). |
| `pt:capability/product-positioning` | buy | sales and marketing | The agreed positioning is the reference the team's campaigns and materials draw on, so it is kept in the same application. | A positioning stands only by the team's consensus; no vote settles it (guarantee 2).<br>AI-drafted options are not the positioning (guarantee 3).<br>What it says the product does comes only from the approved catalog (guarantee 4). |
| `mgmt:capability/progress-tracking` | buy | work planning | The other three teams' progress tracking was proposed in the bought team work planning application. | Progress is visible without action per item and reviewed afterwards (guarantees 1 and 3).<br>Tracking changes no plan and no decision (guarantee 4).<br>Shows whether a recorded deadlock outcome has been carried out (guarantee 2). |
| `mgmt:capability/team-work-planning` | buy | work planning | The other teams' work planning was proposed in the bought team work planning application. | A draft or revision binds no member until approved (guarantee 2).<br>Direction from the CEO or CTO on a hiring decision is not planned as the team's decision (guarantee 4).<br>The plan allocates no responsibility (guarantee 5). |
| `tech:capability/experiment-based-learning` | build | talent development | It joins a member's development plan, Mentor and experiments, which development planning and mentor matching were proposed to hold in the talent development workspace Durion builds. | An experiment is a learning choice only once a Mentor chooses it; none without an agreed plan and matched Mentor (guarantees 1 and 3).<br>The member's work runs only in a tools-development sandbox (guarantee 4).<br>Never makes, changes or ends employment, role or base pay (guarantee 6). |
| `tech:capability/learning-effectiveness-review` | build | talent development | Progress findings are checked against the development plan held in the talent development workspace. | A finding is a Capability assessor's judgement; an AI comparison is not a finding (guarantee 2).<br>Nothing said in Business Support coaching is asked for or used (guarantee 5).<br>A finding changes neither the plan, the pairing nor employment (guarantees 4 and 6). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/product-engineering | pt:subdomain/project-management | How far a change (including a mandatory change) has come in the product; the planned-work row runs one way only |
| `pt-product-development-1` | tech:subdomain/technology-portability-migration-methods | pt:subdomain/product-engineering | The method for a mandatory change; no row carries it into any Product Team subdomain (Technical row goes to Shared services management) |
| `pt-product-development-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/product-engineering | The tooling for a mandatory change; the row 'pipeline tooling, CI checks' lands in DevOps, not Product engineering |
| `pt-product-development-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | Planned work that needs behaviour the approved catalog and contracts do not describe, sent back for catalog change |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | The declared mandatory change and its fixed date, as input to transfer trials (already reported for Cross-team migration method) |
| `tech-experimentation-innovation-1` | tech:subdomain/component-sourcing-build-or-buy | tech:subdomain/technology-portability-migration-methods | The replacement vendor or component to trial a transfer against (already reported for Cross-team migration method) |
| `tech-experimentation-innovation-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/technology-portability-migration-methods | Ontology check results after a transfer, for portability pattern capture |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-portability-migration-methods | Migration guidance on a model change from the Model provider watcher, for technology transfer support |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-portability-migration-methods | bss and tech teams (not Product Teams) | Technology transfer support for a team that is not a Product Team making a mandatory change |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | That a mandatory change has closed, so its lessons can be captured (journey outcome) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether the licence terms of a technology permit its use in a trial transfer in a sandbox, and who may accept a trial-only licence | US (contract law of the state governing each licence; states not known); Canada where a licence is governed by a province's law | Licence terms of the technologies concerned and Business Support (Legal) advice; the existing open code tech.undecided.trial-licence-terms-not-defined covers the same gap |
| `tech-experimentation-innovation-1` | Which data may be used in a tools-development sandbox for a trial transfer (for example whether a copy of a product's customer data may) | US federal and state privacy law (states of customers not listed); Canada federal privacy law (PIPEDA) and provincial law where it applies | Business Support's security and privacy policies (not yet stated) and the regulator sources behind them |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | The Management decision and glossary say a mandatory change binds 'every Product Team'; the Technical and Management context-map rows for the method and tooling say 'every team' (existing mgmt.undecided.mandatory-change-team-scope). It decides whether Technology transfer support reaches Business Support and the Technical Team; files: ontologies/management/domain-models/domain-map.md and ontologies/technical/domain-models/context-map.md. Would change a specification's outcome (Technology transfer support). |
| `tech-experimentation-innovation-1` | tech:journey/mandatory-change-tooling-supply stage 6 uses Technology transfer support for 'help for teams that are stuck', while tech:journey/mandatory-change-method-supply stage 8 says a team that cannot finish by the date is a Management Team question (cover arrangement). Within the Technical Team's journeys, but the cover side is the Management Team's (mgmt-shared-operations); no specification outcome here depends on it until the help is defined. Park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Who approves a built change beyond the accountable role, and whether a higher-risk change needs the team's agreement | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-product-development-1` | Discoveries made while building (row 'Product engineering / Local innovation / discoveries') have no cross-domain contract; not written here because the journey does not use the hand-over | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for 'Contracts & MCP tool catalog / Product engineering / contracts, MCP catalog'; the Product Ontology domain owns what is exposed | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Existing code pt.not-permitted.deployment-sits-in-devops names Live product maintenance in its meaning; it is reused here for Feature implementation, so its meaning could be widened to 'a Product engineering capability' | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What follows a missed fixed date (mgmt.undecided.missed-fixed-date-handling) | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | No typed edge joins pt:capability/feature-implementation to pt:capability/work-planning, though the contract's precondition 1 names Work planning as what makes it true; a traversal finds the approved plan only for a mandatory change. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | The requires edge pt:capability/mandatory-change-planning -> mgmt:capability/mandatory-cross-team-change-coordination says 'same stage 6', while tech:journey/mandatory-change-method-supply uses the coordination at stages 1 and 8. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | The Feature implementation contract's Related capabilities says no edge with tech:capability/technology-transfer-support is reported, but the Technical graph and the Technology transfer support contract hold a parallel_with edge to Feature implementation (stages 6 and 7); the contract table is stale. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | The new group, a product's code repository and delivery pipeline, assumes each Product Team chooses its own within approved standards; whether a shared one is offered by Delivery Practices & Tooling is not decided (needs agreement from pt-product-development and tech-delivery-practices-tooling). | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Where exception advice is kept: with the exception request in the enterprise risk register, or in Technical standards (standards-exception-advice, open question 7). | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Policy non-conformance handling could instead sit in the security incident record or the service request desk; the risk register was chosen because the open risk goes to Enterprise risk. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | A bought campaign tool that lets AI run a campaign within approved spend needs the spend limit taken from the team budget application; no link between the two groups is designed. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Experiment-based learning and learning-effectiveness review hold member development evidence; Data Management & Security has not reviewed the personal-data flags of the talent development workspace. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Legal awareness training: whether the outside service delivers the training itself or only supplies content that Business Support publishes is open. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What flows back on the two-way row 'technology transfer support' (proposed: the team's request and what its transfer taught). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What closes a mandatory change so that its lessons are captured, and how this subdomain learns of it. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What is transferred in a trial transfer (a sample application or a copy of a product's) and with what data. | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether advice before a team has decided to transfer sits in Technology transfer support or Migration method development. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether Reference architectures & patterns reports back which portability patterns it uses, and whether a portability pattern is a kind of the Architecture & Standards 'pattern'. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether migration guidance on a model change is part of the model change notice or of Technology transfer support. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What help Technology transfer support gives a team that is stuck or will miss the fixed date, short of doing the work. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Portability method steward role. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | The journey's stage roles do not match the graph's contributing roles: stage 3 names the Model provider watcher, which the graph relates to Technology transfer support, not Technology transfer experiments; stage 7 names the Innovation disseminator, which the graph does not relate to Technology transfer support. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | The Technical graph has tech:capability/technology-transfer-support parallel_with pt:capability/feature-implementation, while the Product Team's Feature implementation contract says that edge is 'Not reported'; needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No Product Team operation mirrors the event tech:event/technology-transfer-support/transfer-guidance-given, and no Reference architectures & patterns operation mirrors tech:event/portability-pattern-capture/portability-pattern-approved. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | Technology transfer experiments takes the declared mandatory change as a conditional input but has no typed edge to mgmt:capability/mandatory-cross-team-change-coordination. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | One role (Portability method steward) is accountable for and sole approver in all three capabilities, so it judges the trial, gives the guidance and approves the pattern drawn from both; whether that concentration is intended is a role question. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-pass2-tech` | No state model holds a method as tried, untried or trial declined. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
