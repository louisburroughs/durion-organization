---
id: bss:domain-model/review/quarterly-tmlu-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Quarterly TMLU review

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/quarterly-tmlu-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `bss-coaching-mediation-pass2-bss`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | In the quarterly review, who may ask for a member's individual coaching when the review shows a self-management need: only the member, or also the team or its TMLU steward on the member's behalf, and with what agreement of the member? | The outcome of bss:catalog/specification/individual-management-coaching (who starts it) and how stage 4 of bss:journey/quarterly-tmlu-review begins |
| `bss-coaching-mediation-1` | What interval do the TMLU procedures set for a TMLU review (the domain map and operating model say 'quarterly'; no procedure records it), and may TMLU facilitation hold a team's review dates to send reminders? | The trigger and stage 1 of bss:journey/quarterly-tmlu-review, and whether the reminder outcome can be specified for bss:capability/quarterly-tmlu-review-facilitation |
| `sourcing` | Is an outside tax firm used to prepare tax returns? The graph says third-party, but the filing cycle's stage 4 reads as in-house work. | The capability's provider and realization (provider hand-over or in-house), and the scenarios for the hand-over and hand-back. |
| `sourcing` | Who holds an AI model provider's account and contract: Procurement, the Technical Team or each Product Team? | Precondition 3 of model integration, and whether the access request goes to Identity & access management or Procurement first. |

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
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | tech:subdomain/responsibilities-tmlus | Support with a Technical Team member's TMLU review (bss:journey/quarterly-tmlu-review stage 2; tech:journey/tmlu-review-cycle stages 1 and 2) |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | bss:subdomain/responsibilities-tmlus | Support with a Business Support Team member's own TMLU review (bss:journey/quarterly-tmlu-review stage 2) |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | mgmt (Management Team member's TMLU) | Periodic review support for a Management Team member's TMLU (mgmt:journey/mgmt-member-tmlu stage 4); no row and Management TMLUs not ratified |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether a TMLU review, or a facilitator's note of one, is an employment or performance record, and what must be kept or disclosed of it | US federal and the states where members work (not listed); Canada by province | Federal and state employment-records statutes and regulator guidance; provincial employment standards |
| `bss-coaching-mediation-1` | Limits on giving a member's TMLU or coaching content to AI for preparation, and law on AI use in employment matters | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (for example the EEOC) and state AI-in-employment statutes; Canadian privacy commissioner guidance |
| `bss-coaching-mediation-1` | Whether a coach's confidentiality has limits in law, for example a reporting duty for something raised in coaching | US federal and the states involved (not listed); Canada | Statutes and regulator guidance; coaching ethics codes (International Coaching Federation) as practice, not law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The Business Support domain map names 'the quarterly reviews' in TMLU facilitation, while pt:catalog/contract/tmlu-review (pt.undecided.tmlu-review-interval-not-set) and the Technical Team's journey map (tech:journey/tmlu-review-cycle, stage 1 gap) treat the review interval as set by Governance's TMLU procedures and not recorded. Not resolved; needs agreement from mgmt-strategy-governance. |
| `bss-coaching-mediation-1` | The context map carries TMLU facilitation ('TMLU negotiation & reviews') to Product Teams only, while bss:journey/quarterly-tmlu-review stage 2, tech:journey/tmlu-review-cycle and mgmt:journey/mgmt-member-tmlu use quarterly review facilitation for the Technical, Business Support and Management Teams (already raised in ontologies/technical/domain-models/reviews/member-advancement.md). |

## Found while applying the notes

- shared term not in a glossary (bss-coaching-mediation-1): Team Member Letter of Understanding (TMLU) (pt)

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The cross-domain contract tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews exposes negotiation only; review support crosses the same row and should be added to its Exposed table before an event is emitted. Not edited in this run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The existing codes bss.undecided.tmlu-facilitation-note-content, bss.undecided.tmlu-facilitation-of-own-team and bss.undecided.tmlu-facilitation-for-team-without-link were worded for a negotiation and are now raised for a review; their meaning should be widened to all TMLU facilitation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether, and in what words, the TMLU facilitator may suggest coaching to a member or team without passing on anything of the review. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | When an individual coaching engagement ends and what may be kept of it, and whether the fact of coaching may be told to the colleague's team ('agreed outcomes' undefined). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Individual coaching for Technical Team members (a different 'coaching' row), Management Team members (no coaching row) and Business Support Team members (coach and colleague in one team) is not covered. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether requests for individual and team coaching go through pt:capability/facilitation-and-mediation-requests or through Service request intake, or straight to the coach. | ontologies/product-team/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Realization of both tool designs left not_decided for the Technical Team's Component sourcing proposal. | ontologies/technical/domain-models/domain-map.md |
| `bss-coaching-mediation-pass2-bss` | bss:capability/quarterly-tmlu-review-facilitation has the precondition 'TMLU procedures have reached TMLU facilitation' but no requires edge to mgmt:capability/tmlu-procedure-stewardship, unlike bss:capability/tmlu-commitment-negotiation-support and bss:capability/tmlu-procedure-guidance with the same precondition (bss-tmlu-review-01, gap 1). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-pass2-bss` | Four error codes in three teams stand for one missing review interval (bss.undecided.tmlu-review-due-date-not-known, pt.undecided.tmlu-review-interval-not-set, tech.undecided.tmlu-review-interval-not-set, bss.undecided.own-tmlu-review-interval-not-set); one code, or a cross-reference between them, would let the answer to the interval question be carried through once. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-pass2-bss` | Stage 2 of bss:journey/quarterly-tmlu-review names tech:role/tmlu-steward and bss:role/bss-tmlu-record-keeper, but only pt:role/tmlu-steward may call request-review-support in the tool design; follows the open question of a context-map row for those teams (already in the review notes). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-pass2-bss` | pt:catalog/contract/tmlu-review lists the output 'The request for coaching: That the team or a member asks for coaching' while bss:catalog/contract/individual-management-coaching leaves a team's request undecided; the Product Team contract should follow whatever answer the steward gives to the review notes' first question. | ontologies/product-team/domain-models/domain-map.md |
| `bss-coaching-mediation-pass2-bss` | Individual management coaching has no undecided error code and no input source for a Technical Team or Business Support Team member, although the journey's stage 2 includes their reviews and the Technical Team has its own 'coaching' row. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | A separate privacy management application, instead of the data catalog and classification application, may suit privacy request handling better; to be weighed with Data Management & Security. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether a customer support desk is its own application or a module of the customer sales and contract application. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether production AI agent oversight should use agent tooling the Technical Team packages (build) instead of bought observability tooling. | ontologies/technical/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether security test findings belong in the security incident record or the service request desk; no group holds security findings today. | ontologies/business-support/domain-models/domain-map.md (open questions) |
| `sourcing` | Whether emergency messages need their own record in the enterprise risk register beside the declaration, given the overlap with corporate communications. | ontologies/management/domain-models/domain-map.md (open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
