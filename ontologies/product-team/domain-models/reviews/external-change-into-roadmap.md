---
id: pt:domain-model/review/external-change-into-roadmap
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Taking an imposed change into the roadmap

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/external-change-into-roadmap` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-ontology-1`, `pt-product-ontology-pass2-pt`, `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-ontology-1` | Does Change impact tracing, whose graph description is 'what a change of meaning affects', assess an imposed change (a mandatory cross-team change, a retired standard, an ending AI model) that changes no meaning in the catalog? Guide 3 limits knowledge-first change control to changes in business meaning. If not, which capability assesses the effect on the product at stage 2 of pt:journey/external-change-into-roadmap (for example one in Product engineering, where the notice and approved standards arrive)? | The journey's stage 2 capabilities, and the stage's roles: the journey names the Product engineer, Site reliability engineer and Roadmap steward, none of whom has an edge to this capability, while the Catalog steward who owns it is not named. |
| `pt-product-ontology-1` | May a change of meaning be traced before it is approved, to inform the approval, or only after the catalog is updated (guide 3 order)? | The specification's outcome: a scenario would state either that a proposed change is traced or that it is not, and precondition 1 would change. |
| `pt-product-ontology-pass2-pt` | When the imposed change is an ending AI model or a retired standard (not declared mandatory), how does it reach stage 5 of pt:journey/external-change-into-roadmap? Mandatory change planning refuses it (mgmt.not-ready.mandatory-change-not-declared, 'it can still enter the roadmap as ordinary work'), so only Roadmap item handoff remains, and nothing records whether such a change carries a date that binds the team. | The journey's stage 5 capabilities (whether Mandatory change planning applies to one trigger only and Roadmap item handoff to the other two) and the outcome of the Mandatory change planning specification for non-declared imposed changes. |
| `pt-product-ontology-pass2-pt` | Is the impact report an input to Roadmap prioritization (and to Mandatory change planning) in this journey? Its contract lists no such input, and the graph has only 'precedes' from tracing to prioritization. | The specification outcome of Roadmap prioritization (a scenario where the assessed effect informs the proposed order) and the typed edge (precedes or requires). |
| `tech-architecture-standards-1` | In pt:journey/external-change-into-roadmap, stage 4 ('Request for an exception, where needed'): when the imposed change is a mandatory cross-team change or an ending AI model rather than an approved standard, is an exception (or a later date) asked of Standards at all, and does the Technical Team advise on it? An exception to a retirement is described nowhere. | The journey's stages (whether stage 4 applies to two of the three triggers, or another capability is needed) and the advice specification's outcome. |
| `tech-architecture-standards-1` | Is the Technical Team's exception advice given to a team before it asks Standards (pt:journey/standards-exception, stage 2, before team agreement and submission), or only to Standards on a request already made (graph description; domain-map decision)? | The stages of pt:journey/standards-exception and the advice specification's outcome (who receives the advice). |
| `tech-architecture-standards-1` | Does the Technical Team advise Standards on a reported shortfall against an approved standard (Management graph, mgmt:journey/standard-non-conformance stage 2; Management contract guarantee 4), although the capability's description and the context-map row name advice on requests only? | The advice specification's outcome (a shortfall scenario) and the stages of mgmt:journey/standard-non-conformance. |
| `tech-architecture-standards-pass2-tech` | In pt:journey/external-change-into-roadmap, does stage 5 (Mandatory change planning, Roadmap item handoff) wait for Standards' decision when an exception was requested at stage 4, or does planning go ahead on the approved standard and change only if the exception is granted? No edge joins mgmt:capability/standards-exception-and-non-conformance-handling to either stage 5 capability. | The journey's stages (whether stage 5 depends on stage 4's outcome) and the outcome of the Mandatory change planning and Roadmap item handoff specifications (a scenario for a pending or refused exception). |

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
| `pt-product-ontology-1` | pt:subdomain/project-management | pt:subdomain/catalog-stewardship-change-control | A declared mandatory cross-team change, received from Shared services management, to be assessed for its effect on the product (pt:journey/external-change-into-roadmap, stages 1 to 2). |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | A model-change notice or a retired approved standard, received from the Technical Team or Standards, to be assessed for its effect (stages 1 to 2). |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-roadmap-improvement | The impact report, as an input to the re-prioritization of the roadmap (stages 2 to 3). |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-engineering | The impact report's findings on code (graph description: 'across contracts, code, help content and positioning'). The domain-level coupling is a partnership; no subdomain row carries it. |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | Text references in code read for tracing. Also help content (Customer onboarding & education) and positioning (Marketing): the rows to those subdomains run outward only and carry the published language. |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/technical-standards | What the requesting team says about its requested exception ('talk with the team' in the graph mode reason); and, in pt:journey/standards-exception stage 2, advice to the team before it asks Standards |
| `tech-architecture-standards-1` | mgmt:subdomain/standards | tech:subdomain/technical-standards | The team's request for an exception, passed on for advice; the Technical-to-Standards row is one-way, into the Management Team |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | mgmt:subdomain/standards | Advice on a shortfall against an approved standard (mgmt:journey/standard-non-conformance stage 2); the row names advice on requests only |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | bss:subdomain/security-policy-risk | Advice used in bss:journey/policy-non-conformance stage 3; no row between Technical standards and Business Support for it |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | pt:journey/standards-exception (Product Team graph) stages the Technical Team's advice before the team asks Standards, with the Product engineer; the Technical graph description and both domain maps' decision make it advice to Standards on a request already made. Not resolved. |
| `tech-architecture-standards-1` | The Management graph (mgmt:journey/standard-non-conformance stage 2) and mgmt:catalog/contract/standards-exception-and-non-conformance-handling guarantee 4 use this capability for advice on shortfalls; the Technical graph description and both context maps name advice on requests only. Not resolved. |
| `tech-architecture-standards-1` | bss:journey/policy-non-conformance stage 3 uses this capability for a breach of a Business Support security or privacy policy; no context-map row and no description covers it. Not resolved; needs agreement from bss-data-management-security. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-ontology-1` | What follows when the review afterwards finds a missed link or a wrong impact report (a new report; who is told). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What the impact report says of a part that cannot be read, and whether a partial report is issued. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the rows 'accurate positioning' (to Marketing) and 'approved knowledge' (to Customer onboarding & education) also carry an impact report, or a new row is needed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who holds the Catalog steward role; whether the Product engineer, Site reliability engineer or Roadmap steward contribute to tracing. | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | The other eleven journeys that use Change impact tracing were not examined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Which part of tracing is the deterministic secondary mode; no operation of its own was designed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-pass2-pt` | Competency questions pt-imposed-change-01 to 03 only cover the Product Team's stage 2 capability; stage 4 (exception requests) was not tested from the Product Team's side. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-pass2-pt` | Production AI agent oversight takes the model change notice as an input but gives no output that assesses the effect on the product; whether it should, beside or instead of Change impact tracing, is not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | The new group, a product's code repository and delivery pipeline, assumes each Product Team chooses its own within approved standards; whether a shared one is offered by Delivery Practices & Tooling is not decided (needs agreement from pt-product-development and tech-delivery-practices-tooling). | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Where exception advice is kept: with the exception request in the enterprise risk register, or in Technical standards (standards-exception-advice, open question 7). | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Policy non-conformance handling could instead sit in the security incident record or the service request desk; the risk register was chosen because the open risk goes to Enterprise risk. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | A bought campaign tool that lets AI run a campaign within approved spend needs the spend limit taken from the team budget application; no link between the two groups is designed. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Experiment-based learning and learning-effectiveness review hold member development evidence; Data Management & Security has not reviewed the personal-data flags of the talent development workspace. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Legal awareness training: whether the outside service delivers the training itself or only supplies content that Business Support publishes is open. | ontologies/business-support/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the requesting team also receives the advice, or only Standards' decision. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the advice holds and by when; Standards waits for it without limit. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How advice is kept for later revision of a standard; no register of granted exceptions (tech:journey/standards-exception-advice stage 4 gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team advises on the technical effect when the standard embeds a security policy or a legal obligation, beside Business Support's security view. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Requests for exceptions from the Business Support Team or the Technical Team itself; for the latter, the Technical Team would advise on its own request. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Reference architect's assessment is needed for every request. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The retirement side of the cross-domain contract (what a proposal holds, successor, how a team's ask reaches Technical standards) waits for tech:capability/standards-proposal-drafting. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No edge from Standards' receipt of the request to the advice: receipt and decision are one Management capability, so the edge would loop with the requires edge reported. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Event alignment: the Management capability names no event for receiving tech:event/standards-exception-advice/exception-advice-given. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | mgmt:catalog/contract/standards-exception-and-non-conformance-handling, Links, still says no contract exists for the Technical Team's advice, though tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice is now written; a catalog wording update for the Management side. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | Whether and how a team may ask Standards again after mgmt.declined.exception-refused, and whether the Technical Team advises again on a changed request. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | No scenario in the Technical advice specification covers a refused exception or an imposed change that is not an approved standard (tech.undecided.exception-to-imposed-change-not-a-standard); add one once the route is decided. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
