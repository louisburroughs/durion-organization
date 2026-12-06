---
id: tech:domain-model/review/agent-framework-recommendation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recommending an agent framework or automation tool

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/agent-framework-recommendation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `sourcing`, `tech-ai-agent-engineering-1`, `tech-ai-agent-engineering-pass2-tech`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `sourcing` | Is an outside tax firm used to prepare tax returns? The graph says third-party, but the filing cycle's stage 4 reads as in-house work. | The capability's provider and realization (provider hand-over or in-house), and the scenarios for the hand-over and hand-back. |
| `sourcing` | Who holds an AI model provider's account and contract: Procurement, the Technical Team or each Product Team? | Precondition 3 of model integration, and whether the access request goes to Identity & access management or Procurement first. |
| `tech-ai-agent-engineering-1` | May a sandbox trial of a candidate start before the stage 2 checks (vendor and licence assessment, open-source licence advice, vendor security requirements) are done, or must it wait for them? | The journey's stages (whether stage 2 is a precondition of stage 3) and the specification's outcome for a trial requested early. |
| `tech-ai-agent-engineering-1` | Is demonstrating a framework to teams done in Agent framework evaluation (whose graph description says it 'demonstrates') or in Adoption support (stage 6, Packaging & dissemination)? | A capability's owner (Agent tooling engineer or Innovation disseminator) for the demonstration in stage 6. |
| `tech-ai-agent-engineering-pass2-tech` | Which capability decides that an agent framework or automation tool is recommended and enters it in the register at stage 5? The framework evaluation only precedes Build-or-buy evaluation, whose contract takes no framework evaluation as input, and the register's 'A recommendation' input comes from Component sourcing (Sourcing analyst) or Packaging & dissemination. | A capability's owner (the recommendation decision for a framework: Agent tooling engineer, Sourcing analyst or Component maintainer) and the outcome of the register's first scenario for a framework (tech-agent-framework-04). |
| `tech-ai-agent-engineering-pass2-tech` | Does every candidate framework pass through the build-or-buy judgement at stage 4, including an open-source framework that is neither bought nor built, or can stage 4 be skipped? | The journey's stages (whether stage 4 always applies) and whether Agent framework evaluation should 'require' or only 'precede' Build-or-buy evaluation (tech-agent-framework-04). |
| `tech-experimentation-innovation-1` | Does Adoption support cover a recommended agent framework or component that was not packaged in Packaging & dissemination, or does that help sit in Component adoption support (Reusable frameworks & components)? | the owner of stage 6's adoption help in tech:journey/agent-framework-recommendation, and the outcome of adoption-support's first scenario |
| `tech-experimentation-innovation-1` | Must a sandbox trial of a candidate wait for its vendor and licence assessment (and licence clearance), and who may accept a trial-only licence? | the edge between stages 2 and 3 (precedes or requires) and the outcome of the practical-experimentation specification |
| `tech-experimentation-innovation-1` | In stage 3, does Practical experimentation or Agent framework evaluation record the findings of an agent framework trial? | a capability's owner for the trial findings in tech:journey/agent-framework-recommendation |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `bss:capability/marketing-method-library`, `mgmt:capability/emergency-communications-coordination`, `tech:capability/cross-team-migration-method`, `mgmt:capability/standards-publication-and-versioning`, `bss:capability/security-policy-and-standards` | None |
| None | None | `bss:capability/individual-management-coaching`, `bss:capability/quarterly-tmlu-review-facilitation`, `bss:capability/service-level-definition`, `bss:capability/compliant-path-design`, `bss:capability/security-testing` | None |
| None | None | `mgmt:capability/product-cover-arrangement` | None |
| None | None | `mgmt:capability/equipment-disposal` | None |
| None | None | `pt:capability/live-product-maintenance`, `pt:capability/production-ai-agent-oversight`, `pt:capability/release-deployment`, `pt:capability/shipped-component-inventory` | None |
| None | None | `bss:capability/personal-data-inventory`, `bss:capability/privacy-request-handling` | None |
| None | None | `pt:capability/support-request-handling` | None |
| None | None | `bss:capability/legal-hold-requests` | None |
| None | None | `pt:capability/marketing-goal-setting`, `pt:capability/sales-target-setting` | None |
| None | None | `tech:capability/agent-framework-evaluation`, `tech:capability/adoption-support`, `tech:capability/practical-experimentation`, `tech:capability/technology-scouting`, `tech:capability/recommended-component-watch` | None |
| None | None | `tech:capability/mandatory-change-tooling` | None |
| None | None | `mgmt:capability/emergency-declaration-and-coordination`, `mgmt:capability/standards-exception-and-non-conformance-handling` | None |
| None | None | `bss:capability/data-loss-recovery-support` | None |
| None | None | `bss:capability/progress-tracking`, `pt:capability/progress-tracking` | None |
| None | None | `tech:capability/model-integration` | None |
| None | None | `mgmt:capability/statutory-financial-filing`, `mgmt:capability/tax-return-preparation` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `mgmt:capability/product-cover-arrangement` | build | portfolio and product cover record | Recording who keeps a failing team's product running, and when the product is taken back, is Durion's own portfolio logic. It sits with product rebuilding and succession, which are proposed for the same workspace. | Cover is recorded with who covers, from when and on the terms agreed<br>The Product Team is told when cover starts and when it ends<br>Cover ends only when a team is recorded as having taken the product back |
| `bss:capability/individual-management-coaching` | manual | coaching engagement record | Coaching is a person's work; only the fact of the engagement is recorded. This matches team coaching, proposed as manual on the service request desk. | Only the fact of the engagement is recorded, nothing of its content<br>No AI is given what the colleague says until that is decided<br>Whether the team is told of the coaching stays open |
| `bss:capability/quarterly-tmlu-review-facilitation` | manual | facilitation request record | Facilitating a review is a person's work, like TMLU review and mediation, which are proposed as manual. The desk holds the request, the reminder and the fact that support ended. | Only the fact of support is recorded, nothing of the review's content<br>An agenda is offered for the team to use or leave<br>Review dates are held only if that is decided |
| `bss:capability/marketing-method-library` | buy | controlled method publishing | A versioned library with approval before publication and a scheduled review is what a publishing application offers. The analytics method library is proposed the same way. | A method is published only after approval<br>A scheduled review marks each method to keep or revise, for approval<br>Teams pick methods up; nothing is imposed |
| `bss:capability/service-level-definition` | buy | service catalog and service levels | Service levels are published with the one service catalog, which is proposed on the service request desk. A bought desk normally holds service levels beside the catalog. | A level is recorded only as set by the Service catalog owner<br>Levels stay in step with the service agreement in force<br>Levels are published once, with the one service catalog, for every team |
| `mgmt:capability/equipment-disposal` | buy | device life cycle and disposal | Disposal ends a device's life cycle, which device management with an asset inventory already covers. Equipment provisioning and the asset register are proposed in the same group. | A legal hold check comes before any data is removed or equipment disposed of<br>Removal of company data is confirmed by a role holder before disposal<br>The disposal, its date and its route are recorded |
| `pt:capability/live-product-maintenance` | buy | change and maintenance tooling | Drafting, approving and passing fixes to DevOps runs on the team's own engineering and pipeline tooling. The Product Team chooses it within approved standards. | No drafted change or disposal stands without approval<br>Records are disposed of only after their published period and with no legal hold<br>An approved change goes to DevOps as a release |
| `pt:capability/production-ai-agent-oversight` | buy | AI agent observability and control | Action trails, restriction and restoration are offered by bought agent observability and control tooling, configured per product. The restriction switch inside the product is the team's own. | A restriction, restoration, trail disposal or risk report takes effect only once approved<br>Trail entries are disposed of only after their published period and with no legal hold<br>The team's agent risk report goes to Enterprise risk |
| `bss:capability/personal-data-inventory` | buy | personal data inventory | An inventory of personal data kinds by product, process and jurisdiction is a standard feature of data catalog products. It sits beside data classification, proposed in the same group. | Entries record kinds of personal data and jurisdictions, never a person, until decided<br>An incident's scope can be matched to entries, and gaps shown<br>New entries are listed for the Privacy officer's periodic review |
| `bss:capability/privacy-request-handling` | buy | privacy request workflow | Request workflows for individuals and authorities are commonly a module of the same privacy and data catalog products. It reads the personal data inventory to find holders. | Nothing is supplied or answered without approval<br>What was supplied or answered, and any correction or deletion asked of holders, is recorded<br>Identity and applicable law are verified before a response |
| `mgmt:capability/emergency-communications-coordination` | buy | approved outside communications | Drafting, approving and releasing messages to outside audiences is what corporate communications uses, proposed on the publishing application. The emergency link is a reference to the declared emergency's record. | A message is released only after approval and the disclosure gate<br>A withheld message is recorded with reasons<br>Messages to a team's own customers are passed to that Product Team to deliver |
| `pt:capability/support-request-handling` | buy | customer support desk | Intake, triage, AI answers within limits and hand-off to a specialist are what a bought customer support desk offers. No existing group is a support desk. | AI answers only within the set limits; other cases go to the Support specialist<br>Breach and emergency messages are delivered only as approved, not adapted<br>Requests about an individual's personal data are not answered here |
| `bss:capability/legal-hold-requests` | provider_handover | legal hold request hand-over | The graph's provider is third-party: the outside legal service judges what a hold must cover. The hand-back and the approved request are recorded in the legal hold register. | A request goes to Records management & retention only once approved<br>What goes to the outside service about a person is limited as Privacy decides<br>A request to lift is made only once the matter has ended |
| `bss:capability/compliant-path-design` | provider_handover | legal advice hand-over | The graph's provider is third-party: the outside legal service judges what is compliant. The question, the hand-back and the alternatives given are recorded on the service request desk. | Each alternative names the constraints it meets and their jurisdictions<br>Personal data goes to the outside service only as decided<br>The team chooses; the alternatives are advice, not a gate |
| `pt:capability/marketing-goal-setting` | buy | commercial goals and targets | Goals and measures per segment and channel are held in the same customer sales application that reports commercial results against them. Consensus is recorded elsewhere; this only makes the agreed goals stand. | A draft is shown as a draft until the team agrees by consensus<br>Measures follow common metric definitions if that is decided<br>Goals are the team's own; no approval outside the team |
| `pt:capability/sales-target-setting` | buy | commercial goals and targets | Sales targets and their tracking measures are a standard feature of the customer sales application already proposed for opportunities and results. Kept beside marketing goals for one view. | A draft is shown as a draft until the team agrees by consensus<br>Targets name no customer until that is decided<br>Targets are the team's own; no approval outside the team |
| `tech:capability/agent-framework-evaluation` | build | lab evaluation record | Evaluations feed the one register of what the Technical Team recommends, which is proposed as built. Recording trial results and the engineer's judgement is a small part of that register. | A judgement, favourable or not, is recorded with its reasons<br>Trials run only in a tools-development sandbox<br>Only data allowed in a trial is used, once decided |
| `tech:capability/adoption-support` | build | adoption help record | Demonstrations and help given are recorded against the item and the adopting team in the recommendation and adoption register, proposed as built. Routine answers draw on its published guidance. | Help is given only to a team that asked; the team decides whether to adopt<br>Demonstrations and help are recorded by item and team<br>AI answers only the questions decided to be routine |
| `tech:capability/practical-experimentation` | build | lab experiment record | Experiments, their findings and outcomes are lab records that feed generalization and the register. They run in the sandboxes, which are provisioned separately. | Each experiment names what it is to prove and its sandbox<br>Findings are confirmed before the item is put forward or set aside<br>Nothing from an experiment runs in production |
| `tech:capability/technology-scouting` | build | technology watch list | The watch list is the front of the lab register, beside the model provider watch proposed as built. It records findings in Durion's own terms. | Entries are in Durion's own terms, within the scouting scope<br>Entries recorded since the last review are listed for review<br>An entry is a finding, not a recommendation |
| `pt:capability/release-deployment` | buy | deployment pipeline | Deploying an approved release through a pipeline is standard pipeline tooling, chosen by the team within approved standards and the Technical Team's pipeline practice. | Only an approved release is deployed<br>SRE is told of every deployment<br>A mandatory change is deployed only once declared |
| `tech:capability/recommended-component-watch` | build | recommendation watch | The watch acts on the Technical Team's own register of recommendations and adopters, which only Durion holds. Outside advisory feeds are read through an anti-corruption layer. | A recommendation is confirmed, changed or withdrawn only once approved<br>Adopters can be warned through the register<br>Outside notices are read through an anti-corruption layer |
| `tech:capability/mandatory-change-tooling` | buy | shared tooling release | Approved tooling is released to teams like any maintained shared component, through the shared component registry proposed as bought. The Technical Team runs nothing in the teams' products. | Tooling is made available only once approved<br>Tooling is made available to the affected teams and Shared services management, not run for them<br>Each tooling release names the declared change it serves |
| `tech:capability/cross-team-migration-method` | buy | method publishing | A decided method is a document supplied to Shared services management, like adoption documentation on the publishing application. Drafting is AI-assisted inside it. | A method is supplied only once the Portability method steward has decided it<br>Each method names the declared change and its fixed date<br>Whether teams must follow it stays open |
| `mgmt:capability/emergency-declaration-and-coordination` | manual | emergency record | The graph mode is human-only: a person declares and decides. The declaration and binding decisions are recorded in the enterprise risk register, beside continuity planning. | Only a person declares or declines an emergency<br>Each binding decision is recorded with the teams it binds<br>A possibly insured loss is notified to the Enterprise risk officer |
| `pt:capability/shipped-component-inventory` | buy | software bill of materials | Generating a component inventory at each build is a deterministic pipeline step offered by bought tooling. Which Technical Team tooling supplies it stays open. | The inventory is generated at every build<br>It answers whether a named component or version is shipped<br>It is kept for the period the retention schedule sets, once set |
| `mgmt:capability/standards-publication-and-versioning` | buy | controlled document publishing | Publishing approved standards with versions and retirements is controlled-document publishing. Conditions of employment are proposed the same way. | Only approved standards, changes and retirements are published<br>Each change is a new version; retired standards are shown as retired<br>Standards shared services must meet are passed to Shared services management |
| `bss:capability/data-loss-recovery-support` | buy | incident case record | A data loss case can turn into a security incident, so its record sits with the security incident record. The Product Team does the restore; this records the help. | A security cause passes the case to Security operations & incident response<br>The Product Team restores its own data; Business Support helps<br>The account of actions is the Product Team's report |
| `bss:capability/progress-tracking` | buy | work tracking | Gathering status and showing progress against the plan is standard work planning software. The Technical Team's progress tracking is proposed the same way. | AI reads only the work systems and member data decided<br>The tracked outcome is reviewed by the team afterwards<br>Member evidence is readable only by those decided |
| `tech:capability/model-integration` | build | model integration in sandbox | An integration and its anti-corruption layer are code Durion writes in a tools-development sandbox. The sandbox is proposed as provisioned by Durion. | Access to the provider comes through Identity & access management<br>No data class is sent to a provider until decided<br>An integration is available for release only once approved |
| `pt:capability/progress-tracking` | buy | work tracking | Gathering status and showing progress is standard work planning software, beside the team's work planning. Kept consistent with the other teams' progress tracking. | AI reads only the work systems and member data decided<br>The tracked outcome is reviewed afterwards<br>Progress names members only if that is decided |
| `mgmt:capability/statutory-financial-filing` | provider_handover | filing hand-over | The graph's provider is third-party: an outside filing service prepares the filings. Durion's approval, submission and the filing calendar sit in the compliance obligations and filings application. | A filing is submitted only after Durion's approval<br>The hand-over and the hand-back are recorded<br>Which filings are due is stated per jurisdiction |
| `mgmt:capability/tax-return-preparation` | provider_handover | filing hand-over | The graph's provider is third-party: an outside tax firm prepares the returns, though whether one is used is open. Approval, filing and hand-on for payment sit in the compliance obligations and filings application. | A return is filed only after Durion's approval<br>What is due for payment or refund is passed on<br>Which returns are due is stated per jurisdiction |
| `bss:capability/security-testing` | provider_handover | security test hand-over | The graph's provider is third-party: an outside tester does the test. The scope handed over and the findings handed back are recorded on the service request desk, beside security risk assessment. | Findings are rated on a defined scale, once defined<br>Findings hold no personal data unless decided<br>Unfixed findings are accepted only by the role decided |
| `mgmt:capability/standards-exception-and-non-conformance-handling` | buy | exception and non-conformance register | Exceptions and shortfalls are tracked like control findings and their remediation, proposed in the enterprise risk register application. Each decision follows the Technical Team's advice. | An exception is granted or refused only after the Technical Team's advice<br>The team is told of the decision<br>No exception is granted to a standard that embeds a security policy or legal obligation until that is decided |
| `bss:capability/security-policy-and-standards` | buy | controlled document publishing | Drafting, approving, publishing once for every team and retiring policies is controlled-document publishing. Privacy requirements are proposed the same way. | Only an approved policy is published, once for every team<br>A retired policy is no longer given as binding<br>Teams can read the policy that covers a matter |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | tech:subdomain/technology-research-experiments | tech:subdomain/automation-agent-tooling | A candidate agent framework or automation tool from scouting or Product Team innovation intake (stage 1), and the practical experiments behind an evaluation (graph relates_to). |
| `tech-ai-agent-engineering-1` | tech:subdomain/tools-development-sandboxes | tech:subdomain/automation-agent-tooling | A tools-development sandbox ready for a trial (stage 3; Sandbox steward). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/component-sourcing-build-or-buy | The framework evaluation, for the build-or-buy judgement (stage 4). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/reusable-frameworks-components | A favourable evaluation for the register entry, or the reasons for not recommending (stage 5). |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/packaging-dissemination | The evaluation behind demonstration and adoption help (stage 6). |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | tech:subdomain/component-sourcing-build-or-buy | A scouted candidate for vendor and licence assessment (stage 1 to 2), and experiment findings for the build-or-buy judgement (stage 3 to 4) |
| `tech-experimentation-innovation-1` | tech:subdomain/automation-agent-tooling | tech:subdomain/technology-research-experiments | Candidate agent frameworks and model-change signals for scouting (graph contributing roles) |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | tech:subdomain/automation-agent-tooling | Findings of a framework trial shared with Agent framework evaluation (stage 3) |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | Business Support Team and Management Team subdomains (open) | Adoption help for teams that are not Product Teams (graph description 'other teams') |
| `tech-experimentation-innovation-1` | pt:subdomain/product-engineering | tech:subdomain/packaging-dissemination | Confirmation that a team adopted an asset (row is one-way into the Product Team) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | What an evaluation or trial-only licence, or an open-source licence, permits during a sandbox trial, and whether accepting one binds Durion | US (federal; Delaware for the entity; the states involved, not listed), then Canada | Contract and licensing law guidance from a regulator or bar body; Business Support legal research note |
| `tech-experimentation-innovation-1` | Whether reading or recording vendor or community material (terms of use, contact persons) raises a legal duty | US (federal and the states involved, not listed), then Canada | Regulator or legal research note |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | Graph edge tech:capability/adoption-support relates_to pt:domain/product-evolution ('destination of packaged reusable assets'), while ontologies/technical/domain-models/context-map.md and ontologies/product-team/domain-models/context-map.md end the 'packaged reusable assets' row in Product engineering (Product Development). Would change none of a journey's stages, an owner or an outcome; park in ontologies/technical/domain-models/domain-map.md open questions. |
| `tech-experimentation-innovation-1` | Graph description of tech:capability/adoption-support says 'a packaged innovation', while tech:journey/agent-framework-recommendation stage 6 uses it for a recommended framework (possibly third-party) and tech:journey/shared-component-lifecycle stage 3 puts it beside Component adoption support (tech-architecture-standards). Raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `sourcing` | A separate privacy management application, instead of the data catalog and classification application, may suit privacy request handling better; to be weighed with Data Management & Security. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether a customer support desk is its own application or a module of the customer sales and contract application. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether production AI agent oversight should use agent tooling the Technical Team packages (build) instead of bought observability tooling. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether security test findings belong in the security incident record or the service request desk; no group holds security findings today. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether emergency messages need their own record in the enterprise risk register beside the declaration, given the overlap with corporate communications. | ontologies/management/domain-models/domain-map.md (open questions) |
| `tech-ai-agent-engineering-1` | What a candidate is evaluated against (criteria of fit for teams), and whether the Agent methods engineer's view is needed for every candidate. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Where, to whom and by which capability the reasons for not recommending a candidate are published (journey outcome). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Division of stage 3 between Agent framework evaluation and Practical experimentation. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which data may be used in a sandbox trial: Business Support's security and privacy policies, not yet stated (same gap as Providing a tools-development sandbox, stage 4). | ontologies/business-support/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent tooling engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-pass2-tech` | The two stage 3 contracts stop on the same open point (whether a trial waits for the stage 2 checks) with different codes: tech.undecided.trial-before-stage-two-checks (Agent framework evaluation) and tech.undecided.trial-licence-terms-not-defined (Practical experimentation). One code, or a stated difference, is needed once the steward answers. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-pass2-tech` | The graph holds the parallel_with edge between tech:capability/agent-framework-evaluation and tech:capability/practical-experimentation twice, once in each direction (graph.yaml near lines 18190 and 18214); one is redundant. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-pass2-tech` | The journey names the Agent tooling engineer at stage 6, but the role has no relates_to edge to Adoption support or Adoption documentation and is not a caller of any Adoption support operation (follows from the existing question on where demonstration sits). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-pass2-tech` | Build-or-buy evaluation and Vendor and licence assessment are not governed_by tech:policy/one-register-of-recommendations-and-adoptions, although the register's 'A recommendation' input comes from Component sourcing. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-pass2-tech` | The two stage 3 records of a candidate not taken further (the unfit judgement in Automation & agent tooling, the experiment's reason for setting aside in Technology research & experiments) are kept apart and nothing reconciles them; nothing returns the result to the watch list, the origin Product Team or a vendor; no state model for a candidate. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Scope of technology scouting (sources, limits) and who sets it | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What the review afterwards may do to a watch-list entry | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which questions are routine for unattended adoption answers | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How teams learn that a packaged asset or recommendation and help exist (announcement gap) | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No capability publishes the reasons for not recommending a framework (journey outcome) | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Where experiment records and the watch list are kept and for how long | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which data may enter an experiment's sandbox | ontologies/business-support/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Technology researcher and Innovation disseminator roles | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Which part of an experiment the secondary mode (AI-led and human-approved) covers | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
