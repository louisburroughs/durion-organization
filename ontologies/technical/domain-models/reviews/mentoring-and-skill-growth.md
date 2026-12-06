---
id: tech:domain-model/review/mentoring-and-skill-growth
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Growing a member's skills through mentoring and experiments

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mentoring-and-skill-growth` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-talent-development-1`, `tech-talent-development-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | Must the Technology researcher who owns an experiment (and the member) agree before a member joins it as a learning experiment, or is the Mentor's choice enough? | The outcome of the first scenario of tech:catalog/specification/experiment-based-learning, and possibly a stage-1 condition of tech:journey/mentoring-and-skill-growth. |
| `tech-talent-development-1` | Who approves an adjustment to a member's learning approach: the Talent pathway steward (graph contributing edge 'Adjustment of mentoring approach and mentor matching'), the Capability assessor (accountable), or nobody beyond Development planning's and Mentor matching's own agreements? | The outcome of the third scenario of tech:catalog/specification/learning-effectiveness-review and the approver in the tool design. |
| `tech-talent-development-pass2-tech` | Stage 5 of tech:journey/mentoring-and-skill-growth, 'Revision of the development plan', has no operation that revises a plan (tech:capability/development-planning covers only the first plan; its contract open question 4 and tools file), and no triggers or precedes edge runs from tech:capability/learning-effectiveness-review to Development planning. Is a plan revision part of Development planning (needing a revise operation and a specification scenario there), or is it carried by the review's approved adjustment, so that stage 5 should use the review rather than Development planning? | Which capability stage 5 uses (a journey's stages), and a new outcome in tech:catalog/specification/development-planning (a revised plan) or in tech:catalog/specification/learning-effectiveness-review. |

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

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether any law gives employees access to, or limits the keeping of, records of their development, progress findings and mentors' evidence of growth (personnel-file access and retention). | US federal and the states where members work (not listed); Canada federal and provincial | Statutes or regulator guidance on employee access to personnel records and on employee privacy |
| `tech-talent-development-1` | Whether any law bears on assigning employees to learning work or on recording their participation in experiments (for example time recorded as training). | US federal (wage and hour) and the states involved (not listed); Canada federal and provincial | Regulator guidance on training time and employee records |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Direction of the coaching link differs between the two maps: the Technical context map has 'Mentoring & skill growth / coaching / Into the Technical Team', the Business Support context map has 'Team & individual coaching / coaching / Two-way' (ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md). Affects stage 3 of tech:journey/mentoring-and-skill-growth only as wording; changes no stage, owner or specification outcome. Park in the Technical domain map's open questions; consult bss-coaching-advice. |
| `tech-talent-development-1` | bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall draws the wall towards Product Teams and the Management Team; its open question 2 asks whether it reads the same towards the Technical Team. The learning effectiveness review assumes it does (guarantee 5). Changes no stage or owner; would change scenario 5 of the review only if the wall were narrower. Park in the Business Support domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | The new group, a product's code repository and delivery pipeline, assumes each Product Team chooses its own within approved standards; whether a shared one is offered by Delivery Practices & Tooling is not decided (needs agreement from pt-product-development and tech-delivery-practices-tooling). | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Where exception advice is kept: with the exception request in the enterprise risk register, or in Technical standards (standards-exception-advice, open question 7). | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Policy non-conformance handling could instead sit in the security incident record or the service request desk; the risk register was chosen because the open risk goes to Enterprise risk. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | A bought campaign tool that lets AI run a campaign within approved spend needs the spend limit taken from the team budget application; no link between the two groups is designed. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Experiment-based learning and learning-effectiveness review hold member development evidence; Data Management & Security has not reviewed the personal-data flags of the talent development workspace. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Legal awareness training: whether the outside service delivers the training itself or only supplies content that Business Support publishes is open. | ontologies/business-support/domain-models/domain-map.md |
| `tech-talent-development-1` | What happens when no experiment fits a member's plan (to External training and certification, to Research agenda setting, or a plan revision). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What happens when an experiment ends or is set aside while a member is learning on it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What the Mentor's evidence of growth holds and how often it is given; what counts as showing the planned growth and when a check is due. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a periodic Capability assessment and the learning effectiveness review are one check or two in stage 4. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether time on a learning experiment is a TMLU commitment of the member or the Mentor. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a member is named in an experiment's records, and who may read learning records and progress findings, for how long. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What may be recorded of confidential conversations about stalled growth; what follows a disputed progress finding. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a progress finding itself passes to Readiness review, or only the Mentor's evidence by the row 'readiness'. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The 'learning through experiments' row runs both ways; whether Technology research & experiments should own a second cross-domain contract for the experiments it offers members, or the one written here (named from Mentoring & skill growth, with the row's direction kept in front matter) covers both halves. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Role question: no role exists in any graph for the member in development, so the member's agreement and part cannot be tied to a role. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | No contributing role edges exist for tech:capability/experiment-based-learning, although the journey names the Technology researcher (stage 1) and the Sandbox steward (stage 2). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-pass2-tech` | The cross-domain contract on 'learning through experiments' flags 'Agreement to the member joining' as not personal data, while tech:catalog/contract/experiment-based-learning flags the same input as personal data; the two should agree. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-pass2-tech` | The tool design's read-learning operation lets tech:role/technology-researcher read which members are learning and their evidence of growth, ahead of the open question whether the member is named on the experiment's side and who there may read it (cross-domain contract open question 3). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-pass2-tech` | The pairing precondition of Experiment-based learning (Mentor matching, guarantee 3) has no requires edge in the graph because Mentor matching is outside this journey; the dependency is visible only in the contract text. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-pass2-tech` | When an approved adjustment changes the choice of experiments, no operation ends the current learning experiment. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
