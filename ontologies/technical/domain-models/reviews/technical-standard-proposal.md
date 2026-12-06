---
id: tech:domain-model/review/technical-standard-proposal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Proposing a new technical standard

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/technical-standard-proposal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-architecture-standards-1`, `tech-architecture-standards-pass2-tech`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Are AI agent requirements and backup and recovery requirements decided in their own approval capabilities or reviewed there and decided in Technical standards approval? | The owner of the decision and the stages of the approving journeys; two capabilities may fold into one. |
| `sourcing` | Which Technical Team method applies at stage 2 of pt:journey/catalog-error-correction: the rule correctness review method, the ontology rule correction method, or both? | The stages of pt:journey/catalog-error-correction. |
| `sourcing` | Is the Roadmap steward's confirmation enough to start a scope change, or is the team's consensus needed first? | The outcome of scenario 'A confirmed scope change starts with the model' and possibly the journey's stages. |
| `sourcing` | Where is the line between Agent requirements drafting and AI agent standards proposal? | Which capability owns submission to Standards, and the stages of the agent-requirements journey. |
| `tech-architecture-standards-1` | Where is the boundary between Standards' publication and versioning (Management) and Standards publication and guidance (Technical): does the Technical side publish the approved text too, or only help to meet it and proposals marked as advice? | Stage 6 of tech:journey/technical-standard-proposal (one capability or two) and which capability owns publishing the approved text; the outcome of the standards-publication-and-guidance specification. |
| `tech-architecture-standards-1` | Does Decision input to standards read the architecture decisions Product Teams record, and if so by what context-map row? | Stage 1 of tech:journey/technical-standard-proposal (whether a recurring Product Team decision can start it) and the outcome of the decision-input-to-standards specification. |
| `tech-architecture-standards-pass2-tech` | When Standards returns a proposed standard (mgmt.declined.standard-proposal-returned), what becomes of the proposal already shown to Product Teams as advice by publish-proposal-as-advice: withdrawn, marked as returned, or left as it is? | The outcome of the standards-publication-and-guidance specification (scenario for a proposal shown as advice) and an operation to withdraw or re-mark advice; ties to stage 4 consultation and stage 5 of tech:journey/technical-standard-proposal. |
| `tech-architecture-standards-pass2-tech` | Does guidance at stage 8 name the testable checks defined at stage 7 (the journey outcome promises teams 'testable checks'), given that the guidance contract takes no check definition as input? | The outcome of the standards-publication-and-guidance specification and an input of its contract; whether stage 8 uses tech:capability/standards-check-definition's output. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `tech:capability/adr-method-and-templates`, `tech:capability/ontology-rule-correction-method`, `mgmt:capability/technical-standards-approval`, `tech:capability/product-ontology-guideline-drafting`, `tech:capability/decision-input-to-standards`, `tech:capability/standards-publication-and-guidance`, `mgmt:capability/ai-agent-standards-approval`, `mgmt:capability/backup-and-recovery-requirements-approval`, `tech:capability/ai-agent-standards-proposal`, `tech:capability/backup-and-recovery-requirements-proposal`, `mgmt:capability/product-ontology-guideline-approval`, `tech:capability/agent-requirements-drafting` | None |
| None | None | `tech:capability/release-and-roll-back-practice`, `tech:capability/monitoring-tooling-provision`, `tech:capability/pipeline-automation` | None |
| None | None | `tech:capability/innovation-generalization`, `tech:capability/reuse-readiness-assessment`, `tech:capability/agent-tooling-fault-notification` | None |
| None | None | `pt:capability/rule-correctness-review`, `pt:capability/scope-change-modeling` | None |
| None | None | `pt:capability/ontology-grounded-answering` | None |
| None | None | `pt:capability/scope-change-initiation` | None |
| None | None | `tech:capability/mcp-catalog-refresh` | None |
| None | None | `tech:capability/shared-model-fault-notification` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `tech:capability/adr-method-and-templates` | buy | method publishing | Proposal: a method and its templates are versioned documents adopted by a person, which a bought publishing application already does. Kept with ADR and DDR practice, which was proposed the same way. | Only a revision the Reference architect adopts is offered; the earlier adopted method stands meanwhile (guarantee 2).<br>No team's architecture decisions are recorded or approved by the Technical Team (guarantee 4).<br>Holds no personal data (guarantee 5). |
| `pt:capability/ontology-grounded-answering` | buy | customer support | Proposal: answering and keeping reusable answers is customer support work a bought support desk does, fed from the product ontology repository by an integration Durion builds. The integration must carry the entry and version each answer rests on. | Each answer records the approved entries and versions it rests on; unanswerable questions are left to the Support specialist (guarantees 1 and 2).<br>After an approved correction, reusable answers on the corrected entry are recomposed or withdrawn (guarantee 4).<br>Never changes the meaning of a catalog entry (guarantee 6). |
| `pt:capability/rule-correctness-review` | build | product ontology | Proposal: the review reads the team's own catalog, graph and evidence and hands findings to Catalog error correction, which sits in the product ontology repository Durion builds. Same group as Catalog error correction. | No outcome stands until the Catalog steward has judged it (guarantee 2).<br>The review corrects, approves and removes nothing in the catalog (guarantee 4).<br>Evidence is not treated as a rule of the product (guarantee 6). |
| `tech:capability/ontology-rule-correction-method` | buy | method publishing | Proposal: a method published in approved versions, like the other ontology methods in the publishing application. Nothing in it touches a team's catalog. | Only an approved method version is offered (guarantee 1).<br>Binds no team until Standards approves it as a guideline (guarantee 4).<br>A team's case reaches the method only by the team's choice (guarantee 5). |
| `mgmt:capability/technical-standards-approval` | buy | standards approval | Proposal: a review and decision workflow on documents that pass straight to Standards publication and versioning, already proposed in the publishing application. Keeping approval and publication together avoids a hand-over between tools. | Nothing is approved or returned on an AI-prepared review alone (guarantee 3).<br>A returned proposal binds no team and leaves standards in force unchanged (guarantee 2).<br>A standard under retirement applies until the retirement is approved (guarantee 4). |
| `tech:capability/release-and-roll-back-practice` | build | delivery tooling | Proposal: the practice carries roll-back tooling Durion builds and tests in its tools-development sandboxes, like Pipeline tooling provision. The practice text itself can sit in the publishing application. | Roll-back tooling is built and tested only in a sandbox; the Technical Team runs nothing in production (guarantee 4).<br>Release decisions stay with the Product Team (guarantee 5).<br>An offered practice binds no team (guarantee 6). |
| `tech:capability/product-ontology-guideline-drafting` | buy | method publishing | Proposal: drafting cited, tagged guideline changes is document work with an approval step, as in Standards proposal drafting. Same publishing application. | Every rule put forward cites its source and is tagged Proposed (guarantees 2 and 3).<br>Only a change the Ontology methodologist approved is put forward (guarantee 1).<br>Drafting changes nothing in any Product Team's ontology (guarantee 4). |
| `tech:capability/innovation-generalization` | build | lab register | Proposal: a generalized innovation is a status in the lab's record of innovations, kept with Technology transfer experiments and the adoption register. Durion builds that register. | Nothing is a generalized innovation until the Innovation generalizer approves it (guarantee 2).<br>A generalized innovation is offered to no team until validated (guarantee 3).<br>Assigns no intellectual property and changes nothing in the origin team's product (guarantees 4 and 5). |
| `tech:capability/reuse-readiness-assessment` | build | lab register | Proposal: the readiness judgement is recorded against the validation result in the same lab register. It must stay separate from the recommendation entries that packaging makes. | A judgement is recorded with its evidence; an AI summary is not a judgement (guarantees 1 and 2).<br>Nothing is judged ready without an approved validation result (guarantee 3).<br>Records nothing in the recommendation and adoption register (guarantee 5). |
| `tech:capability/decision-input-to-standards` | buy | standards proposal | Proposal: input is a published note linked to recorded decisions, for the Standards proposer, so it fits the publishing application with Standards proposal drafting. An AI agent passes input on and a person reviews afterwards. | Each input shows which recorded decisions it rests on, and only recorded decisions are passed on (guarantees 1 and 4).<br>Input proposes no standard and binds no team (guarantee 2).<br>Every input since the last review is in the next review (guarantee 3). |
| `tech:capability/standards-publication-and-guidance` | buy | standards guidance | Proposal: guidance is published next to the approved standards in the same publishing application. Approved standards and advice must be told apart on every page. | Guidance names the standard and version and adds no requirement (guarantees 1 and 2).<br>A proposal shown to teams is marked as advice (guarantee 3).<br>Guidance gates no team's choice and decides no exception (guarantee 6). |
| `mgmt:capability/ai-agent-standards-approval` | buy | standards approval | Proposal: the same review and decision workflow as Technical standards approval, so the same publishing application. Whether it is a separate capability is open. | Nothing is approved or returned without the Standards steward's decision (guarantee 5).<br>Approval leaves each team's agent with the team (guarantee 4).<br>Changes no published security policy or obligation (guarantee 6). |
| `mgmt:capability/backup-and-recovery-requirements-approval` | buy | standards approval | Proposal: the same review and decision workflow as Technical standards approval, in the same publishing application. It runs no backup. | An AI-drafted assessment approves nothing (guarantee 3).<br>Does not set or change the corporate continuity plan (guarantee 4).<br>Changes no published security policy or obligation (guarantee 6). |
| `tech:capability/ai-agent-standards-proposal` | buy | standards proposal | Proposal: submitting approved requirements to Standards is document work with an approval step, like Standards proposal drafting. Same publishing application. | Nothing is submitted before the Standards proposer approves it (guarantee 2).<br>Proposed requirements bind no team (guarantee 4).<br>Oversees, halts or changes no product's agent (guarantee 5). |
| `tech:capability/backup-and-recovery-requirements-proposal` | buy | standards proposal | Proposal: the same proposal workflow as AI agent standards proposal, in the publishing application. It runs no product's backups. | Nothing is submitted before the Standards proposer approves it (guarantee 2).<br>Runs, checks or rehearses no product's backups (guarantee 5).<br>Sets nothing in the corporate continuity plan (guarantee 6). |
| `tech:capability/monitoring-tooling-provision` | build | delivery tooling | Proposal: versions of monitoring tooling are packaged and tested in the sandboxes and offered, like Pipeline tooling provision. The tooling inside may be bought components; that is a separate build-or-buy evaluation. | A version is offered only once the Observability tooling engineer approves it (guarantee 1).<br>The Technical Team installs and operates nothing in a product (guarantee 4).<br>Agent logs follow the retention schedule held by the Product Team (guarantee 5). |
| `mgmt:capability/product-ontology-guideline-approval` | buy | standards approval | Proposal: the same review and decision workflow as Technical standards approval, in the publishing application where the guidelines are published. The decision record must reach a Decisions from review table. | A review is not an approval; only a Standards role holder decides (guarantee 1).<br>Not marked Established until the decision is recorded (guarantee 4).<br>Changes no guideline's wording (guarantee 5). |
| `tech:capability/agent-requirements-drafting` | buy | standards proposal | Proposal: drafting requirements from published policies is document work with a confirmation step. Same publishing application as the proposal it feeds. | No draft goes on until the Agent tooling engineer confirms it (guarantee 1).<br>Applies the published security and privacy policies as published (guarantee 3).<br>Submits nothing to Standards itself (guarantee 5). |
| `tech:capability/pipeline-automation` | build | delivery tooling | Proposal: automation is built and tested in the tools-development sandboxes and handed to pipeline tooling, like Agent tooling from methods. Durion builds it. | No release is handed over until the Agent tooling engineer approves it (guarantee 1).<br>Runs in no team's pipeline and on no product (guarantee 3).<br>Binds no team; it becomes a recommendation only in the register (guarantee 5). |
| `tech:capability/agent-tooling-fault-notification` | build | lab register | Proposal: the notice goes to the adopters the register shows, so it sits with the recommendation and adoption register Durion builds. Corrected versions come from the sandboxes. | Nothing reaches a team until the Agent tooling engineer confirms the fault and approves the notice (guarantee 1).<br>Notices name teams, never a person (guarantee 3).<br>The notice requires nothing of a team (guarantee 5). |
| `pt:capability/scope-change-initiation` | buy | team work planning | Proposal: flagging and confirming a scope change sits next to roadmap work, in the bought team work planning application. The hand-over to modeling crosses into the product ontology repository. | An AI agent's flag alone starts nothing (guarantee 2).<br>A scope change is not placed in the roadmap as an improvement (guarantee 4).<br>Leaves the agreed roadmap and the mandate unchanged (guarantee 5). |
| `pt:capability/scope-change-modeling` | build | product ontology | Proposal: reworking the domain model is done in the product ontology repository Durion builds, with Strategic domain modeling. Agreement is recorded there. | Nothing is the agreed model until the team has agreed it; a vote agrees nothing (guarantees 3 and 4).<br>Nothing is reworked without a confirmed scope change or an approved proposed ontology (guarantee 2).<br>Records nothing in the catalog (guarantee 5). |
| `tech:capability/mcp-catalog-refresh` | build | catalog generation | Proposal: the refresh step wraps the generator Durion builds, like Tool-catalog refresh in pipelines. Same group. | Same inputs and generator version give the same catalog (guarantee 3).<br>Grants no permission the permissions file does not list and is never access control (guarantee 4).<br>The Technical Team runs the step for no team (guarantee 5). |
| `tech:capability/shared-model-fault-notification` | build | semantic model registry | Proposal: warnings go to the adopters recorded in the shared semantic model registry Durion builds, so they are sent from it. Deterministic, by rule. | Every recorded adopting team is warned and the warnings are recorded (guarantee 1).<br>Only the governing team's raising is passed on (guarantee 2).<br>Changes neither the model nor any adopting team's ontology (guarantees 3 and 4). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/architecture-decision-practice-adrs | A Product Team's recorded architecture decisions, for flagging as input to standards (and for technical risk). |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/technical-standards | A team's question on meeting an approved standard (the graph's mode reason has AI answering it; the row 'technical standards' is one-way, out to the team). |
| `tech-architecture-standards-1` | mgmt:subdomain/standards | tech:subdomain/architecture-decision-practice-adrs | Exceptions Standards has granted, so their pattern can inform standards (tech:journey/standards-exception-advice, stage 4; not in this journey's scope). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | What the row 'technical standards' (Technical standards to Product engineering) carries: the Technical graph describes publishing approved standards with help and marking proposals as advice; the Product Team reads it as proposed standards offered as advice (pt:catalog/contract/architecture-and-framework-selection, Inputs), with approved standards arriving only from Standards. Files: ontologies/technical/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md. Would change: the outcome of the standards-publication-and-guidance specification (tied to the stage 6 boundary question for the steward). Needs agreement from pt-product-development and mgmt-shared-operations. |
| `tech-architecture-standards-1` | Two capabilities publish standards to Product Teams on two rows (mgmt:capability/standards-publication-and-versioning on 'approved standards'; tech:capability/standards-publication-and-guidance on 'technical standards'); recorded as a journey gap and as mgmt.undecided.standards-publication-boundary-with-technical-team. Would change a capability's owner and stage 6; listed under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | Whether reusable answers are kept in Customer support or as help content in Customer onboarding & education; it decides whether the support desk or a help-content tool holds them. | ontologies/product-team/domain-models/domain-map.md |
| `sourcing` | Whether roll-back tooling is released by Release and roll-back practice or through Pipeline tooling provision; sourcing is the same either way. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Personal data in rule-review evidence and in what monitoring tooling captures; no privacy requirement is published (US federal and state law, states not listed; Canada federal and provincial). | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Whether monitoring tooling inside a version is bought components; needs its own build-or-buy evaluation. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What makes a recorded decision 'recurring or significant'. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What input to standards holds, and what follows when the after-the-fact review finds input or guidance wrong. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How a team's question on meeting a standard reaches Technical standards (no row). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | When a proposal is shown to teams as advice (tied to the open consultation-before-submission gap, stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Guidance on a new version and how long teams have to move to it. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team's advice needs its own glossary entry or uses Business Support's 'Advice (as opposed to approval)'. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Reference architect and Standards proposer roles. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | No typed edge joins tech:capability/standards-publication-and-guidance to mgmt:capability/standards-publication-and-versioning, nor the latter to mgmt:capability/technical-standards-approval in this journey; 'published' as a precondition of guidance rests on the contract alone. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | tech:role/design-system-steward contributes to and may call the guidance operations but is named in neither stage 6 nor stage 8 of the journey. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-pass2-tech` | No typed edge joins guidance to pt:capability/architecture-and-framework-selection at stage 8 (the contract explains why none is reported). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
