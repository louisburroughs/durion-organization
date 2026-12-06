---
id: pt:domain-model/review/product-incident
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a product incident

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-incident` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `pt-product-development-pass2-pt`, `sourcing`, `tech-delivery-practices-tooling-1`, `tech-delivery-practices-tooling-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Who approves a roll-back during a product incident: the Incident coordinator, who commands the incident and decides its trade-offs, or the Delivery engineer, who owns Release planning and rollback? | The outcome of the scenario 'A roll-back returns production to the prepared way back' and precondition 4; possibly a capability's owner for roll-backs during incidents (stage 4 of pt:journey/product-incident). |
| `tech-delivery-practices-tooling-1` | What does Incident practice guidance do in stage 4 ('Handling and resolution') of a live product incident, given the Technical Team runs nothing in production and no Technical Team role is named there: is it only consulted (and better placed in pt:journey/on-call-arrangement), or does a Technical Team role help during the incident without acting in the product? | The stages of pt:journey/product-incident (stage 4's capabilities and roles) |
| `tech-delivery-practices-tooling-1` | Is how an incident is classified (security, data loss, AI agent, cross-team) offered as a Technical Team incident practice, set by each Product Team, or proposed as a standard? | The stages of pt:journey/product-incident (whether Incident practice guidance is used in stage 3, whose gap this is) |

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
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/customer-support | Notice of what a release changes (graph edge; pt:journey/production-release stage 3); crosses from Product Development to Customer Experience |
| `pt-product-development-1` | pt:subdomain/project-management | pt:subdomain/devops | The planned work a release carries (graph edge); the 'planned work' row lands in Product engineering |
| `pt-product-development-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/devops | Release and roll-back practices (graph edge); the row 'pipeline tooling, CI checks' names tooling and checks, not practices |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | pt:subdomain/sre | Incident handling and post-incident review practices; the only row carries 'observability practices & tooling', and whether it covers incident practices is not recorded. |
| `tech-delivery-practices-tooling-1` | pt:subdomain/sre | tech:subdomain/reliability-observability-practices | Lessons from a Product Team's post-incident review that point to a gap in shared practice or tooling (tech:journey/incident-practice-learning stage 3, gap). |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/security-operations-incident-response | Agreement on incident practices touching security incidents (graph relates_to 'security incident response'); no row. |
| `tech-delivery-practices-tooling-1` | tech:subdomain/reliability-observability-practices | bss:subdomain/data-governance-stewardship | Agreement on incident practices for customer data lost or corrupted without a breach (graph relates_to); no row. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-delivery-practices-tooling-1` | Whether any duty to notify customers, users or authorities of an incident (for example a data breach) bears on what an incident practice may say; the practice states none. | US federal and the states involved (not listed); Canada federal, where it differs | Regulator or statute text (state breach-notification laws; Canadian federal privacy law), via bss-data-management-security and mgmt-risk-compliance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Whether accepting a release plan's deployment risk is the approval for deployment that Release deployment needs (pt:catalog/contract/release-deployment open question 1, already for the steward there). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No capability covers notice of a release to customers themselves (gap, pt:journey/production-release stage 3). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | When a roll-back is chosen over a fix during an incident, and what becomes of data written by a release that is rolled back. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The Delivery engineer is named as the role that accepts deployment risk only because it is the owning role; the graph mode reason says 'a role accepts'. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | Release planning and rollback takes 'A call for a roll-back during an incident' from Incident response, but Incident response's contract lists no such output and the only edge between them is parallel_with; the drafted roll-back's 'to' is open (pt-prodincident-01). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | No input carries a binding decision of a declared emergency into Release planning and rollback, so whether such a decision may order or stop a roll-back is not stated (pt-prodincident-02). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-pass2-pt` | The error pt.not-ready.no-way-back-prepared hands the failure back to Incident response, which has no input for a roll-back that could not be made (pt-prodincident-03). | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | The new group, a product's code repository and delivery pipeline, assumes each Product Team chooses its own within approved standards; whether a shared one is offered by Delivery Practices & Tooling is not decided (needs agreement from pt-product-development and tech-delivery-practices-tooling). | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Where exception advice is kept: with the exception request in the enterprise risk register, or in Technical standards (standards-exception-advice, open question 7). | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Policy non-conformance handling could instead sit in the security incident record or the service request desk; the risk register was chosen because the open risk goes to Enterprise risk. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | A bought campaign tool that lets AI run a campaign within approved spend needs the spend limit taken from the team budget application; no link between the two groups is designed. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Experiment-based learning and learning-effectiveness review hold member development evidence; Data Management & Security has not reviewed the personal-data flags of the talent development workspace. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Legal awareness training: whether the outside service delivers the training itself or only supplies content that Business Support publishes is open. | ontologies/business-support/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which context-map row carries incident practices from Reliability & observability practices to SRE (the existing row carries 'observability practices & tooling'); needs agreement from pt-product-development. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How lessons from a Product Team's post-incident review reach the Technical Team (also pt:catalog/contract/post-incident-review open question 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | How far incident practices reach into security incidents and customer data loss, and on what agreement with Business Support; needs agreement from bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The line between Incident practice guidance and Reliability practice guidance (runbooks); both in Reliability & observability practices. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What is checked before an incident practice is accepted, and the Observability tooling engineer's part. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Withdrawing a superseded incident practice; no capability or operation covers it. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Reliability practice engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | Release planning and rollback (pt:catalog/capability/release-planning-and-rollback and its contract) cites tech:catalog/contract/incident-practice-guidance as a source for 'release and roll-back practices', but Incident practice guidance offers incident handling and post-incident review practices, not release or roll-back practices; the citation should point to CI/CD practices & pipeline tooling only. Needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | No typed edge joins tech:capability/incident-practice-guidance to pt:capability/post-incident-review (stage 7), though one offers blameless review practices and the other carries out reviews; an edge would rest on the lessons route, which is unrecorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | No scenario in the incident-practice-guidance specification covers 'none offered', incident classification or customer data loss, though the contract has error codes for each. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-pass2-tech` | No state model holds where an incident practice stands (drafted, accepted, offered, declined, withdrawn). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
