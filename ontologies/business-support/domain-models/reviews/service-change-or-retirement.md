---
id: bss:domain-model/review/service-change-or-retirement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Changing or retiring a Business Support service

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/service-change-or-retirement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`, `mgmt-shared-operations-pass2-mgmt`, `sourcing`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | When the Shared services agreement owner does not agree to a service change Business Support has decided by consensus, what happens: does Business Support's decision stand, may the Management side keep the agreement as it is, or does it go to escalation? | The outcome of mgmt:catalog/specification/service-agreement-management (no scenario covers it) and possibly a stage of bss:journey/service-change-or-retirement. |
| `mgmt-shared-operations-1` | Must a changed service agreement be checked against the service standards (Service standards alignment) before it is agreed, as the lifecycle journey does at stage 3? | The stages of bss:journey/service-change-or-retirement (a stage using mgmt:capability/service-standards-alignment would be added). |
| `mgmt-shared-operations-1` | Where does a withdrawal or change that would move a responsibility a decision from review assigned to Business Support go (journey gap, stage 2), and may the agreement be withdrawn before the user decides? | The stages of bss:journey/service-change-or-retirement and the withdrawal scenario's outcome. |
| `sourcing` | Dependency watch tooling (Technical, in the team's pipeline) and Vulnerability tracking (Business Support) both match advisories against what a product ships and tell the owning team. Is that one finding sent once, or two notices from two places? | A specification outcome: which capability tells the owning team, and whether Vulnerability tracking reads the tooling's findings or its own matches. |

## Proposal: how the capabilities would be delivered

From the Technical Team's Component sourcing agent. Categories only; no vendor or product. Not a decision.

| Application or service | Proposed | Capabilities | Reason |
| --- | --- | --- | --- |
| None | None | `bss:capability/post-incident-review`, `bss:capability/security-incident-escalation`, `bss:capability/out-of-hours-security-response` | None |
| None | None | `bss:capability/security-monitoring`, `bss:capability/vulnerability-tracking` | None |
| None | None | `mgmt:capability/continuity-plan-exercising` | None |
| None | None | `mgmt:capability/regulatory-requirements-translation`, `mgmt:capability/media-relations`, `mgmt:capability/corporate-brand-stewardship`, `bss:capability/analytics-training-delivery`, `bss:capability/marketing-training-delivery`, `tech:capability/migration-method-development` | None |
| None | None | `mgmt:capability/tax-planning` | None |
| None | None | `mgmt:capability/service-agreement-management` | None |
| None | None | `mgmt:capability/payment-dispute-handling` | None |
| None | None | `mgmt:capability/escalated-chargeback-takeover` | None |
| None | None | `bss:capability/business-data-ownership-assignment` | None |
| None | None | `pt:capability/incident-response`, `pt:capability/post-incident-review`, `pt:capability/customer-data-loss-handling`, `pt:capability/emergency-referral-and-response` | None |
| None | None | `pt:capability/incident-intake-and-reporting` | None |
| None | None | `pt:capability/mandatory-change-planning` | None |
| None | None | `tech:capability/emergency-referral-and-response` | None |
| None | None | `tech:capability/mcp-specification-tracking`, `tech:capability/research-agenda-setting` | None |
| None | None | `tech:capability/component-advisory-and-withdrawal`, `tech:capability/dependency-watch-tooling` | None |

| Capability | Proposed | Category | Reason | Must honour |
| --- | --- | --- | --- | --- |
| `bss:capability/post-incident-review` | buy | security incident management | The review works on the incident's timeline, findings and lessons, which already sit in the security incident record proposed as bought. A review module of that record avoids a second store of incident history. | Nothing drafted by AI is relied on until the Security incident responder approves it (guarantee 1)<br>Lessons go to Security policy & risk and to teams as advice only; the review changes no policy (guarantees 2 and 3)<br>Findings not approved pass to no one (guarantee 5) |
| `bss:capability/security-incident-escalation` | buy | security incident management | A referral is a step on an open security incident and should be recorded on it. The bought security incident record carries the referral and its outcome. | Only the Security incident responder refers; AI may flag and makes no referral (guarantee 2)<br>No emergency is declared and no outside message approved here (guarantees 1 and 5)<br>A referral not declared leaves the incident with Security operations (guarantee 3) |
| `bss:capability/out-of-hours-security-response` | buy | on-call alerting and incident start | Receiving alerts out of hours and reaching a responder is on-call paging plus the incident record, both common bought functions. The record must show that a person, not AI, started the response. | AI receives and triages; only a person starts the response (guarantee 2)<br>A product incident brings in the Product Team's SRE (guarantee 3)<br>No break-glass access is held or used here (guarantee 4) |
| `bss:capability/security-monitoring` | buy | security event monitoring | Watching systems and accounts against set policies and raising alerts is a standard security monitoring product, configured to Durion's policies. Nothing in the contract needs Durion to build it. | An event needing action raises an alert for the Security incident responder; classification stays in incident response (guarantee 1)<br>Events needing no action raise no alert and stay open to review (guarantee 2)<br>Monitoring sets and changes no policy (guarantee 4) |
| `bss:capability/vulnerability-tracking` | buy | vulnerability management | Matching advisories to affected systems and tracking them to closure is a common bought function. It must read the Product Teams' component inventories and the Technical Team's register where they are kept, not copy them. | The fix stays with the owning team; tracking changes nothing in a product (guarantee 2)<br>A vulnerability stays open until every affected item is fixed, mitigated or accepted (guarantee 3)<br>No copy of shipped components or of the register of recommendations is kept (guarantee 6) |
| `mgmt:capability/continuity-plan-exercising` | buy | business continuity | Exercise findings are recorded against the corporate continuity plan, which is proposed in the enterprise risk register application. Holding the exercise is people's work; the tool records findings and passes them on. | Findings are recorded against the plan last approved and do not revise it (guarantee 1)<br>An exercise declares no emergency and decides nothing (guarantee 4)<br>Teams' post-incident reviews are neither held nor approved here (guarantee 5) |
| `mgmt:capability/regulatory-requirements-translation` | buy | standards drafting and approval | The output is a draft working standard that passes to Standards publication and versioning, proposed in the publishing application. A drafting and approval stage there keeps one place for standards. | Nothing passes to publication until the Standards steward approves it (guarantee 2)<br>Only a requirement Compliance has published is translated (guarantee 4)<br>The obligation is not restated or changed, and no law is stated (guarantees 5 and 6) |
| `mgmt:capability/media-relations` | buy | corporate communications | Enquiries, drafted answers and what was said sit beside corporate and emergency communications in the publishing application. The disclosure gate must be a step no answer can skip. | No answer reaches a journalist without passing the disclosure gate (guarantee 2)<br>In a declared emergency only the approved outside message is given (guarantee 3)<br>A product-brand enquiry is referred to the Product Team (guarantee 4) |
| `mgmt:capability/corporate-brand-stewardship` | buy | brand asset management | A versioned brand with an approved current release is what the publishing application already offers. A brand-asset library within it is enough. | Only the last approved version is current (guarantee 1)<br>AI drafts and approves no change (guarantee 2)<br>No product brand is changed here (guarantee 3) |
| `mgmt:capability/tax-planning` | provider_handover | tax advice | The graph's provider is third-party, so the realization stays a hand-over to outside tax expertise. The request, the hand-back and the plan are recorded with the other tax work. | The operations describe the hand-over and hand-back only, not the provider's work<br>Whether an outside adviser is used is not decided; nothing assumes one |
| `mgmt:capability/service-agreement-management` | buy | service agreement management | Service agreements sit next to the service catalog and service levels, proposed in the Business Support service request desk. Agreement versions with two-sided acceptance are a configuration of it. | A draft or one-sided change is never the agreement in force (guarantee 4)<br>The agreement is not changed on a change Business Support has not decided (guarantee 3)<br>Service levels and the catalog are not set or published here (guarantee 5) |
| `mgmt:capability/payment-dispute-handling` | buy | payment dispute handling | Chargebacks are raised, answered and decided through the billing provider, so this is a function of the standard billing service already proposed as bought. Durion's side records the outcome and the hand-back. | Only a chargeback the provider hands back goes to Disputes & claims (guarantees 1 and 2)<br>Nothing in the books is changed here; no refund is issued for a chargeback (guarantees 4 and 5)<br>Asking a Product Team for evidence is a request, never an approval gate (guarantee 6) |
| `mgmt:capability/escalated-chargeback-takeover` | buy | legal matter management | A taken-over chargeback becomes a matter like any other claim, so it belongs in the disputes and claims matter register. The takeover is an intake path into that register. | Nothing stands as a claim before the coordinator accepts it; AI accepts nothing (guarantee 2)<br>A chargeback not handed back is not taken over (guarantee 3)<br>Takeover decides no merits, settles nothing and enters nothing in the books (guarantee 6) |
| `bss:capability/business-data-ownership-assignment` | buy | data governance | Owners and stewards are attributes of the assets in the data catalog, proposed as bought. Recording them there keeps one answer to who owns lost data. | Nothing is recorded without a person and the agreement of those concerned (guarantees 1 and 2)<br>No owner is named on an assumption (guarantee 3)<br>No product ontology is taken over (guarantee 5) |
| `bss:capability/analytics-training-delivery` | buy | training content and delivery | Approved training releases sit with the published methods in the publishing application, as proposed for hiring practice training. A learning-content module of it delivers them. | Only an approved release is delivered (guarantee 2)<br>The team's analysis, goals and targets stay its own (guarantees 1 and 5)<br>Teams' numbers are neither judged nor corrected (guarantee 4) |
| `bss:capability/marketing-training-delivery` | buy | training content and delivery | Same reasoning as analytics training: approved releases of shared methods, delivered from the publishing application's learning-content module. | Only an approved release, and only approved methods, are taught (guarantees 2 and 3)<br>No team's marketing and no corporate communications are produced (guarantee 5) |
| `pt:capability/incident-response` | buy | incident management | Running a product incident sits with on-call, runbooks and monitoring in the product's production operations tooling, all proposed as bought. AI may apply only approved runbook fixes. | A person commands a serious incident; AI applies only approved runbook fixes (guarantee 5)<br>Security incidents are handled jointly with Security operations; no notification duty is decided (guarantee 2)<br>Cross-team incidents are passed on for referral while the team keeps handling (guarantee 3) |
| `pt:capability/post-incident-review` | buy | incident management | The review works from the handled incident in the production operations tooling. A review module there carries findings and committed fixes to Product engineering. | AI-drafted findings are not agreed and no fix committed until people agree (guarantee 2)<br>The review is blameless and names no member (guarantee 3)<br>Binding emergency decisions are neither reviewed nor changed (guarantee 5) |
| `pt:capability/customer-data-loss-handling` | buy | incident management | A data loss is handled as an incident in the product and restored through Backup and restore operation, both in the production operations tooling. Recording findings and the report there keeps one trail. | Restores go through an approved restore; Business Support restores nothing (guarantee 3)<br>No findings or report before the Site reliability engineer accepts them (guarantee 5)<br>No notification duty is decided and no emergency declared (guarantee 6) |
| `pt:capability/emergency-referral-and-response` | buy | incident management | Referral starts from a product incident and must sit on the same record. Decisions received are recorded as such and passed into the team's planned work. | A drafted referral is not a referral; a person refers (guarantee 3)<br>A binding decision is recorded as received, never as the team's consensus (guarantee 5)<br>No emergency is declared and no outside message approved in the team (guarantees 2 and 6) |
| `pt:capability/incident-intake-and-reporting` | buy | customer support | Customer reports and customer notices come through Customer support, proposed in the customer support desk. It hands confirmed reports to the production operations tooling. | Nothing passes to SRE before the Support specialist confirms it (guarantee 2)<br>No security classification, severity or breach decision is made here (guarantees 3 and 4)<br>No notice reaches a customer before a person approves it (guarantee 5) |
| `pt:capability/mandatory-change-planning` | buy | work planning | A declared change becomes part of the team's planned work, which is proposed in the team work planning application. Nothing about it needs a separate tool. | A draft is not the team's plan until the members approve it (guarantee 2)<br>Other work is re-planned only on the team's consensus (guarantee 3)<br>The plan is never submitted to the Management Team for approval (guarantee 4) |
| `tech:capability/emergency-referral-and-response` | build | team decision records | The Technical Team runs no production incident tooling, so the referral and the decisions received are recorded in the team register Durion builds, beside the team's other decisions. | The Technical Team never declares or leads an emergency (guarantee 2)<br>A drafted referral is not a referral; a person refers (guarantee 3)<br>No outside message is approved and no break-glass access used (guarantee 6) |
| `tech:capability/mcp-specification-tracking` | build | technology watch | Watching an outside specification and recording changes in Durion's terms is the same pattern as model provider watch, proposed in the Technical Team lab register Durion builds. | No generator update is released without the MCP generator maintainer's approval (guarantee 2)<br>No Product Team's tool catalog is regenerated and nothing is asked of a team (guarantee 4)<br>Nothing is recorded when the specification cannot be read (guarantee 6) |
| `tech:capability/research-agenda-setting` | build | research management | Candidate topics and the agreed agenda sit with technology scouting and experiments in the Technical Team lab register Durion builds. | An AI ranking is not a choice (guarantee 2)<br>The agenda is agreed only by the team's consensus, never a vote (guarantee 3)<br>A topic is not a recommendation and asks nothing of any team (guarantee 4) |
| `tech:capability/migration-method-development` | buy | method publishing | Decided methods are published like the cross-team migration method, proposed in the publishing application. Each method must show whether a transfer experiment has tried it. | Nothing is a method until the Portability method steward decides it (guarantee 2)<br>An untried method is shown as not yet tried (guarantee 3)<br>A method is not a recommendation and requires nothing of any team (guarantee 5) |
| `tech:capability/component-advisory-and-withdrawal` | buy | component release management | Advisories and withdrawals act on releases in the shared component registry, proposed as bought. The adopting teams are read from the register of recommendations and adoptions. | No advisory is sent until the Component maintainer approves it (guarantee 1)<br>A withdrawn release is available to no team and changes no product by itself (guarantee 5)<br>The Technical Team fixes, deploys and runs nothing in a product (guarantee 6) |
| `tech:capability/dependency-watch-tooling` | buy | dependency scanning | Rule-based matching of an inventory against vulnerability and version data is a common bought scanning function, configured and offered as a shared component that runs in the team's own pipeline. | Matching is by rule with no judgement per case (guarantee 1)<br>It runs in the team's pipeline, changes nothing in a product and requires nothing of the team (guarantees 3 and 4)<br>Nothing is reported as clear when the data cannot be read (guarantee 6) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | bss:subdomain/service-usage-demand-reporting | mgmt:subdomain/shared-services-management | The case for a change (usage, performance and satisfaction, journey stage 1) behind a decided service change; the only row with Shared services management starts in Service catalog & service levels |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Open requests for a service that changes or ends: whether the withdrawn agreement says anything about them (journey gap, stage 4, Business Support's). | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What a service agreement contains and whether it states service levels itself or refers to the published ones. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | First agreements and renewals are not specified; no service agreement is recorded for any service. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The Technical Team row (Service agreements for research, tools and methods) has no cross-domain contract. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How Product Teams, as customers, are heard on the terms and service levels of a service agreement (gap in mgmt:journey/service-agreement-lifecycle stage 4). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The graph names no contributing role for the capability; the journey names bss:role/service-catalog-owner beside the owner. | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-shared-operations-pass2-mgmt` | The two sides describe the service agreement hand-over differently: Management's record-agreed-change emits mgmt:event/service-agreement-management/service-agreement-changed under mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements, while Business Support's service-level-definition tool design consumes no event and says the 'service agreements' row has no cross-domain contract (stale on the Business Support side). Needs agreement from bss-service-management. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-shared-operations-pass2-mgmt` | 'The case for the change' comes from bss:subdomain/service-catalog-service-levels in the tool design (propose-agreement-change) but from Service Management at stage 1 in the contract; align once the row from Service usage & demand reporting (already in the review notes) is decided. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-pass2-mgmt` | Proposal: a withdrawn service agreement states the date the service ends to new requests and the date it ends to open ones, so stage 4 (open requests) has something to work to. Builds on guarantee 2 of the service agreement management contract and the journey outcome; rests on the open-requests point already parked. | ontologies/business-support/domain-models/domain-map.md |
| `sourcing` | Out-of-hours paging for security (Business Support) and on-call for a product (Product Team) could share one bought paging function; whether to share it is a sourcing choice only. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | Whether the publishing application's learning-content module is a module of it or a separate learning product is left open, as for hiring practice training. | ontologies/technical/domain-models/domain-map.md |
| `sourcing` | The Technical Team's emergency referral is proposed in the team register while the Product Team's sits in production operations tooling; the two records differ in place but not in what they hold. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: FAILED
- `validate_tools`: FAILED
- `generate_tools --check`: FAILED
