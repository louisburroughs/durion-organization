---
id: mgmt:domain-model/review/survey-knock-on/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Product Development (Product Team)

Decisions carried: Product Team `decisions-steward-survey.md`, Product Development 1 to 16 and other 17 to 20, and the usability-session-material half of Team Management other 19 (Management table, "Answered by the owning domains", left to `pt-product-development`), which is the same as Product Development 15. Every changed file keeps `status: draft` and cites `ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development <n>)`. All paths below are under `ontologies/product-team/`; "the four files" means `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature`, `knowledge-catalog/contracts/<slug>.md` and `tools/operations/<slug>.yaml`.

Not carried, because the row only confirms what the files already say or belongs to another domain: Product Development 3 and 4 (the Technical Team's practices; Product Development 3 only reworded the binding wording in feature implementation and delivery pipeline operation, listed below), other 19 (each owner keeps its own record) and other 20 (in-app help is built and released "like any change", which the files already say).

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Product Development 2 | the four files for `secure-coding` | Precondition 5: Security operations confirms that the hardening closes the cause before release while the incident is open. Guarantee 4 now covers review fixes built through Secure coding. New inputs for the confirmation and the review fixes. New error code. Tool `approve-security-change` takes the confirmation from `bss:subdomain/security-operations-incident-response` and is no longer open. Spec: 2 scenarios added, 1 changed. |
| Product Development 1, 2 | the four files for `incident-response` | Guarantees 7 and 8: a confirmed report goes into triage and triggers Security incident response; the Incident coordinator decides a roll-back and the Delivery engineer carries it out; a declared emergency's binding decisions reach the coordinator through Consensus decisions & escalation and prevail. Spec: 3 scenarios added. Tool `request-security-incident-handling` now cites guarantees [2, 7]. |
| Product Development 1 | the four files for `release-planning-and-rollback` | The Incident coordinator approves a roll-back during an incident (precondition 4). `pt.undecided.roll-back-decision-in-incident` removed. Tool `approve-roll-back` takes its input from `pt:role/incident-coordinator` and is no longer open. Spec: 1 scenario added. |
| Product Development 5, other 17, other 18 | the four files for `production-ai-agent-oversight` | Precondition 5: a halted agent returns to full service only after its rule is corrected and the tools are released, and may run restricted meanwhile. Guarantee 8. Evaluation tooling comes from Automation & agent tooling. Agent activity goes to Security monitoring. New error code. The approve operation stays open because no approver other than the Site reliability engineer is decided. |
| Product Development 5, 7, 15 | the four files for `automated-testing` | Preconditions 4 and 5: the change is approved first, and test data contains no production data. Guarantee 2 rewritten: a failing change is never released, and a broken test is fixed as its own change. Guarantees 6 and 7: evaluation tooling for a model change when it is offered, otherwise the team's own tests with the gap recorded. Errors: the existing `pt.declined.change-failed-automated-tests` and `pt.not-ready.feature-change-not-approved`, and one new code. Two undecided codes removed. Spec: 4 scenarios added, 1 changed. |
| Product Development 3, 7, 9, 14 | the four files for `feature-implementation` | Precondition 5: the tests pass before the change goes to DevOps. Precondition 6: a known accessibility barrier holds the design. Guarantee 5 changed. Guarantees 8 and 9: the build follows a design revised during build, and every change bound for production goes through Release deployment. Technical Team methods and tooling are optional inputs; the two `tech.undecided` binding codes were removed. One new code. Spec: 3 scenarios added, 2 changed. |
| Product Development 3, 8 | the four files for `delivery-pipeline-operation` | A Technical Team check the team adopts becomes one of its pipeline checks, and a failure returns the change (guarantees 6 to 8). Ontology results go to Catalog stewardship & change control. The `tech.undecided.mandatory-change-tooling-use-binding` row was removed. Spec: 3 scenarios added. |
| Product Development 9, 10 | the four files for `customer-integration-building` | Precondition 4: the integration is deployed through Release deployment before hand-back. Guarantees 6 and 7: Customer onboarding & education leads contact with the customer's people, and Product engineering connects to the customer's systems through an anti-corruption layer. Two new codes. `pt.undecided.customer-technical-contact-route` removed. Spec: 2 scenarios added, 1 changed. |
| Product Development 9 | the four files for `release-deployment` | The Product engineer approves every change bound for production, customer integrations and mandatory changes included. Guarantee 6: a change counts as done only once it is deployed. One new code. Spec: 2 scenarios added. |
| Product Development 6 | the four files for `recovery-exercising` | Precondition 3: the rehearsal runs against approved backup and recovery requirements, or until they are approved against the team's own recorded targets. Guarantee 5: no go-live without a passed rehearsal. A new code replaces `pt.undecided.go-live-without-met-recovery-rehearsal`. Spec: 2 scenarios added. |
| Product Development 6, 11 | the four files for `reliability-monitoring` | Publishes the vendor services the product depends on. Sends failure notice to Purchasing & outside services and to Product succession & continuity. Working monitoring is a go-live condition (guarantees 6 and 7). A new code replaces `pt.undecided.vendor-failure-notice-not-agreed`. Spec: 3 scenarios added. |
| Product Development 12 | the four files for `production-infrastructure-operation` | Precondition 4 and guarantee 7: no switch-off until every customer environment closure is confirmed or recorded as an exception, with data under legal hold preserved first. One new code. Spec: 2 scenarios added. |
| Product Development 12 | `knowledge-catalog/capabilities/customer-environment-closure.md`, `knowledge-catalog/contracts/customer-environment-closure.md` | The switch-off waits for every closure (Exceptions; a note on guarantee 5 and the edge row). The spec is unchanged. |
| Product Development 13 | the four files for `product-design-system-upkeep` | The Product designer approves with the Product engineer. A change reaches engineering only after accessibility review, usability testing and alignment, then as planned work through Work planning (precondition 4, guarantees 4 and 6). A clash with the agreed customer experience is settled by consensus; with none agreed, alignment is recorded as not applicable. New code `pt.not-ready.design-system-change-checks-not-done`. `pt.undecided.design-system-change-approver` removed. The approve operation is no longer open. Spec: 4 scenarios added, 2 rewritten. |
| Product Development 14, 15 | the four files for `usability-testing` | Guarantee 4: a design that changes a user workflow is tested before build, otherwise at the team's choice. Guarantee 5: session material is kept in the product research repository with consent, restricted access and its own retention, under Research privacy safeguards, and never in a sandbox. The safeguards input now comes from `pt:subdomain/knowledge-acquisition-practitioner-research`. `pt.undecided.usability-test-before-build` replaced. Spec: 4 scenarios added. |
| Product Development 14 | the four files for `accessibility-design` | Precondition 2 and guarantee 5: a known barrier holds the design. An exception is possible by team consensus only where no legal accessibility obligation applies. The consensus is a new input. `pt.undecided.design-with-standing-accessibility-barrier` replaced by two codes. Spec: 3 scenarios added. |
| Product Development 14 | the four files for `user-experience-design` | Guarantee 6: a design that changes a user workflow goes to usability testing before build. Guarantee 7: a design may be revised during build, and the build follows the latest recorded version. `pt.undecided.usability-test-before-build` replaced. Spec: 2 scenarios added. |
| Product Development 15 | the four files for `sandbox-environment-provisioning` | Precondition 3 and guarantee 6: synthetic or masked data only, never usability session material; any other data needs an exception from Security policy & risk (new input from `bss:subdomain/security-policy-risk`). `pt.undecided.production-or-customer-data-in-sandbox` replaced by `pt.not-permitted.production-data-in-development-store`. Spec: 2 scenarios added. |
| Product Development 16 | the four files for `architecture-and-framework-selection` | Engineers decide choices inside the product. Choices that change cost, vendors or the whole product need team consensus, and the consensus record is the linked business decision (precondition 1, guarantee 7). Hosting and providers are chosen here and then bought in Purchasing & outside services (guarantee 6; new output). `pt.undecided.architecture-choice-decision-scope` removed. Spec: 3 scenarios added. |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| Product Development 2 | product-team | Add `pt:capability/incident-response` `triggers` `bss:capability/security-incident-response`. (applied) |
| Product Development 2 | product-team | Add `pt:capability/secure-coding` `requires` `bss:capability/security-incident-response`, for the hardening confirmation while the incident is open. (applied) |
| Product Development 2 | product-team | Add a stage after the joint review in `pt:journey/security-incident-product-side` that uses `pt:capability/secure-coding` for the review fixes. Add `pt:capability/post-incident-review` `precedes` `pt:capability/secure-coding`. (applied) |
| Product Development 1 | product-team | Add `pt:role/incident-coordinator` `relates_to` `pt:capability/release-planning-and-rollback`, since the coordinator decides a roll-back during an incident. (applied) |
| Product Development 1 | product-team | Add `pt:capability/emergency-referral-and-response` `triggers` `pt:capability/incident-response`, carrying a declared emergency's binding decisions to the Incident coordinator. That this is the right Consensus decisions & escalation capability needs confirmation by `pt-management`. (applied) |
| Product Development other 18, 5 | product-team | Add `pt:capability/production-ai-agent-oversight` `relates_to` `bss:capability/security-monitoring`, for agent activity. (applied) |
| Product Development 7 | product-team | Add `pt:capability/feature-implementation` `requires` `pt:capability/automated-testing` (the tests pass before a change goes to DevOps). (applied) |
| Product Development 9 | product-team | Add `pt:capability/customer-integration-building` `requires` `pt:capability/release-deployment`. (applied) |
| Product Development 6 | product-team | New node `pt:capability/go-live-readiness-check`, label "Go-live readiness check", `part_of` `pt:subdomain/sre`. It `requires` `pt:capability/recovery-exercising` and `pt:capability/reliability-monitoring`. Use it at stage 6 of `pt:journey/production-environment-establishment`. (applied) |
| Product Development 11 | product-team | New node `pt:capability/vendor-data-recovery`, label "Vendor data recovery", `part_of` `pt:subdomain/devops`. (applied) |
| Product Development 11 | product-team | Add `pt:capability/reliability-monitoring` `triggers` `pt:capability/team-vendor-exit-planning` (failure notice). (applied) |
| Product Development 12 | product-team | Add `pt:capability/production-infrastructure-operation` `requires` `pt:capability/customer-environment-closure`. (applied) |
| Product Development 12 | product-team | Add `pt:capability/production-infrastructure-operation` `requires` `bss:capability/legal-hold-handling`. (applied) |
| Product Development 12 | business-support | Name `pt:role/product-engineer` beside the Site reliability engineer on stage 5 of `bss:journey/retention-and-disposal-cycle`. (applied) |
| Product Development 13 | product-team | Add `pt:capability/product-design-system-upkeep` `requires` `pt:capability/accessibility-design`, `pt:capability/usability-testing` and `pt:capability/customer-experience-design`. (applied) |
| Product Development 13 | product-team | Add `pt:capability/product-design-system-upkeep` `precedes` `pt:capability/work-planning`, in a new step before stage 5 of `pt:journey/design-system-upkeep`. (applied: the edge is in; no new step is named, so no stage was added) |
| Product Development 14 | product-team | Add `pt:capability/feature-implementation` `requires` `pt:capability/accessibility-design`. (applied) |
| Product Development 14 | product-team | Change `pt:capability/usability-testing` → `pt:capability/feature-implementation` from `precedes` to `requires` (required for a change to a user workflow). (applied) |
| Product Development 15 | product-team | Add `pt:capability/usability-testing` `requires` `pt:capability/research-privacy-safeguards`. (applied) |
| Product Development 16 | product-team | Add `pt:capability/architecture-and-framework-selection` `precedes` `pt:capability/product-purchasing` and `pt:capability/outside-service-contracting`, for hosting and providers. (applied) |
| Product Development 8 | product-team | Add `pt:capability/delivery-pipeline-operation` `relates_to` `pt:capability/catalog-change-control`, which reads the ontology results. That this is the right capability needs confirmation by `pt-product-ontology`. (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Product Development 2 | pt | `pt.not-ready.hardening-not-confirmed-by-security-operations` | A hardening is to be released while the security incident is open, and Security operations has not confirmed that it closes the cause. (applied) |
| Product Development 5 | pt | `pt.not-ready.agent-correction-not-released` | A halted AI agent is to return to full service before its corrected rule and tools are released. (applied) |
| Product Development 15, 7 | pt | `pt.not-permitted.production-data-in-development-store` | Customer or production personal data, or usability session material, is to enter a sandbox or a development or test store without an exception from Security policy & risk. (applied) |
| Product Development 14 | pt | `pt.not-ready.design-held-for-accessibility-barrier` | A design with a known accessibility barrier, and no recorded exception, is to be built. (applied) |
| Product Development 14 | pt | `pt.not-permitted.accessibility-exception-under-legal-obligation` | An exception is asked for a barrier that a legal accessibility obligation covers. (applied) |
| Product Development 14 | pt | `pt.not-ready.workflow-change-not-usability-tested` | A design that changes a user workflow is to be built and has not been usability-tested. (applied) |
| Product Development 9 | pt | `pt.not-ready.customer-integration-not-deployed` | A customer integration is to be handed back before it is deployed through Release deployment. (applied) |
| Product Development 10 | pt | `pt.not-permitted.customer-contact-led-in-onboarding` | Product engineering would arrange contact with a new customer's people, which Customer onboarding & education leads. (applied) |
| Product Development 9 | pt | `pt.not-ready.change-not-deployed` | A change bound for production is to count as done, or be tracked as delivered, before it is deployed. (applied) |
| Product Development 6 | pt | `pt.not-ready.go-live-recovery-rehearsal-not-passed` | The product is to serve its first customers without a passed recovery rehearsal. (applied) |
| Product Development 6 | pt | `pt.not-ready.go-live-monitoring-not-working` | The product is to serve its first customers without working monitoring. (applied) |
| Product Development 12 | pt | `pt.not-ready.switch-off-before-closures-settled` | The product is to be switched off before every customer environment closure is confirmed or recorded as an exception, or before data under legal hold is preserved. (applied) |
| Product Development 13 | pt | `pt.not-ready.design-system-change-checks-not-done` | An approved design-system change is to reach Product engineering before its accessibility review, usability testing or alignment is done. (applied) |
| Product Development 13 | pt | `pt.not-ready.design-system-change-not-approved` (existing; meaning to change) | Not approved by the Product designer with the Product engineer. Today's meaning names the Product designer only. (applied) |

These codes are no longer used by any contract or tool design and may be retired from `knowledge-catalog/contracts/errors.md`; `domain-models/competency-questions.md` still cites them:
- `pt.undecided.usability-test-before-build`
- `pt.undecided.design-with-standing-accessibility-barrier`
- `pt.undecided.production-or-customer-data-in-sandbox`
- `pt.undecided.architecture-choice-decision-scope`
- `pt.undecided.design-system-change-approver`
- `pt.undecided.roll-back-decision-in-incident`
- `pt.undecided.hardening-confirmation-by-security-operations`
- `pt.undecided.release-over-failed-test`
- `pt.undecided.test-data-from-customer-or-production`
- `pt.undecided.customer-technical-contact-route`
- `pt.undecided.go-live-without-met-recovery-rehearsal`
- `pt.undecided.vendor-failure-notice-not-agreed`

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Product Development 10 | Product Team, Product engineering | External party: customers' systems | Integration with a new customer's systems | Anti-corruption layer (applied) |
| Product Development 11 | Product Team, SRE | Product Team, Purchasing & outside services | Vendor services the product depends on; vendor failure notice | Customer/supplier (between domains) (applied) |
| Product Development 11 | Product Team, SRE | Product Team, Product succession & continuity | Vendor services the product depends on; vendor failure notice | Customer/supplier (between domains) (applied) |
| Product Development 5 | Technical Team, Automation & agent tooling | Product Team, SRE and Product engineering | Agent evaluation tooling ("on its own context-map row") | Into the Product Team, service with help on request (applied: technical) (applied: product-team) |
| Product Development 2 | Business Support, Security operations & incident response | Product Team, Product engineering | Confirmation that a hardening closes the cause, while the incident is open | Published constraint (security policy) (applied: product-team) (applied: business-support) |
| Product Development 8 | Product Team, DevOps | Product Team, Catalog stewardship & change control | Ontology check results from the pipeline | Customer/supplier (between domains) (applied) |
| Product Development 13 | Product Team, Product design & UX | Product Team, Project management | Checked design-system change, as work to plan | Customer/supplier (between domains) (applied) |
| Product Development 13 | Product Team, Product design & UX | Product Team, Customer success & accounts | Alignment of a design-system change with the agreed customer experience | Partnership (between domains) (applied) |
| Product Development other 18, 5 | Product Team, SRE | Business Support, Security monitoring (Security operations & incident response) | Agent activity | Published constraint (security policy) (applied: product-team) (applied: business-support) |
| Product Development 1 | Product Team, Consensus decisions & escalation | Product Team, SRE | A declared emergency's binding decisions, to the Incident coordinator | Customer/supplier (between domains) (applied) |
| Product Development 15 | Business Support, Security policy & risk | Product Team, SRE | Exception for data other than synthetic or masked data in a sandbox | Published constraint (security policy) (applied: product-team) (applied: business-support) |
| Product Development 15 | Product Team, Knowledge acquisition & practitioner research | Product Team, Product design & UX | Research privacy safeguards for usability session material | Customer/supplier (between domains) (applied) |
| Product Development 16 | Product Team, Product engineering | Product Team, Purchasing & outside services | Hosting or provider chosen, to buy | Customer/supplier (between domains) (applied) |
| Product Development 12 | Business Support, Records management & retention | Product Team, DevOps | Legal holds to preserve before a product's switch-off | Published constraint (applied: product-team) (applied: business-support) |

## Domain map

None. No Product Team domain-map open question or text states the old position on these decisions. The journey-map gaps they close are in the generated `journey-map.md` and follow from the graph changes above.

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Product Development 2 | `bss-data-management-security` | `ontologies/business-support/knowledge-catalog/contracts/security-incident-response.md` | An output: the hardening confirmation to Product engineering while the incident is open. An input: the trigger from Incident response in SRE. |
| Product Development other 18, 5 | `bss-data-management-security` | Security monitoring contract (Business Support) | An input: agent activity from SRE. |
| Product Development 15 | `bss-data-management-security` | Security policy & risk contract, and the privacy-policy entries (Business Support) | The sandbox data exception. Agreement on research-repository retention for usability session material. Whether masked data is still personal data. |
| Product Development 12 | `bss-data-management-security` | `ontologies/business-support/knowledge-catalog/contracts/legal-hold-handling.md`, and the retention-and-disposal contracts | The legal-hold hand-over to DevOps before a switch-off; the Product engineer on disposal of product-held records. |
| Product Development 5 | `tech-ai-agent-engineering`, `tech-delivery-practices-tooling` | Automation & agent tooling contracts (Technical Team) | An output: agent evaluation tooling to SRE and Product engineering. |
| Product Development 3, 8 | `tech-delivery-practices-tooling`, `tech-knowledge-engineering` | Pipeline tooling and CI-check contracts (Technical Team) | State that an adopted check is an optional input that the team's pipeline enforces. (applied: tech-knowledge-engineering) |
| Product Development 16 | `tech-architecture-standards` | ADR-practice entries (Technical Team) | An architecture decision links to the team's consensus record as its business decision. |
| Product Development 9, 10 | `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/customer-onboarding*.md`, and customer-setup contracts | Onboarding leads contact with the customer's people; integrations are handed back only after deployment. |
| Product Development 13 | `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/customer-experience-design.md` | Alignment of design-system changes. "Not applicable" when no customer experience is agreed. |
| Product Development 13 | `pt-management` | `ontologies/product-team/knowledge-catalog/contracts/work-planning.md` | An input: a checked design-system change from Product design & UX. (applied) |
| Product Development 1 | `pt-management` | Consensus decisions & escalation contracts | An output: a declared emergency's binding decisions, to the Incident coordinator. (applied: emergency-referral-and-response contract and tool) |
| Product Development 11, 16 | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md`, `product-purchasing.md`, `outside-service-contracting.md` | Inputs: failure notice and published vendor services from SRE; the chosen hosting or provider from Product engineering. |
| Product Development 11 | `pt-product-evolution` | Product succession & continuity contracts | An input: the vendor failure notice and the published vendor services. (applied: product-continuity-planning) |
| Product Development 8 | `pt-product-ontology` | Catalog stewardship & change control contracts | An input: ontology results from Delivery pipeline operation. (applied) |
| Product Development 15 | `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/contracts/research-privacy-safeguards.md` | Its safeguards cover usability session material in the product research repository. (not applied: Product Development 15 does not say Research privacy safeguards covers usability material; recorded there as an open question) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| All | `validate_catalog.py` and `validate_tools.py` were not run because this run had no shell. The catalog check will fail on the 13 new error codes until pass 2 adds them to `errors.md`. `generate_tools.py` must be rerun because operations' inputs, callers, outputs and errors changed. |
| Product Development 6, 11 | The new capabilities Go-live readiness check and Vendor data recovery have no entry, specification, contract or tool design until their graph nodes exist. |
| Product Development 5 | Who besides the Site reliability engineer approves an agent's return to full service is not decided, so the approve operation stays open. |
| Product Development 15 | What counts as masked data, and the content and retention period of the research privacy safeguards, are not recorded. The personal-data flags on test and sandbox data stay `true` until Data Management & Security reviews them. |
| Product Development 14 | Which legal accessibility obligations apply depends on the customers' US states and any Canadian provinces, which are not listed. So where an exception is possible remains open. |
| Product Development 16 | Where architecture decision records and consensus records are kept is not decided. |
| Customer Experience 9 | The per-customer closure call and approval in a retirement is `pt-customer-experience`'s row. Open question 2 in `customer-environment-closure` was left for that agent's pass. |
| Product Evolution 13, 15; Architecture & Standards 2, 6, 15; Delivery Practices & Tooling 5 | Other domains' rows that need `pt-product-development`'s agreement, owned and carried by those agents. Not edited here. |
| Product Development 3, 4, other 19, other 20 | They only confirm what the files say, or they sit on the Technical Team's side. Nothing else to change. |

## Pass 2: rows from other domains

All paths are under `ontologies/product-team/`. An earlier, interrupted run had already carried some rows; those were read and left as they were. `validate_catalog.py` and `validate_tools.py` were not run (no shell in this pass); `generate_tools.py` must be rerun because `live-product-maintenance`, `release-planning-and-rollback` and `shipped-component-inventory` operations changed.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 15 | billing-integration-operation (entry, contract) | Source added; the billing service is a bought product, and Revenue collection & billing operations carries out a non-payment stop in the billing service while this capability applies it in the product. Pricing & subscriptions puts subscriptions in place was already there (Go-to-Market 3). |
| bss-data-management-security | DMS 1, 3 | production-ai-agent-oversight, reliability-monitoring (contracts) | Already carried by the earlier run (forward agreed security events; halt control first, restore on the Security incident responder's agreement). No change. |
| bss-data-management-security | DMS 6 | shipped-component-inventory (entry, contract, specification, tool design) | Adopters of a shared component are found from the team's inventory for Security operations & incident response's single notice: output, guarantee 5 (old 4 renumbered), scenario, tool `check-component-shipped` guarantees [3, 4]. Its context-map row is not yet in the map (listed). |
| bss-data-management-security | DMS 14 | live-product-maintenance (entry, contract) | Not applied as a change: the decision says a named Product Team capability disposes of product records but names none; open question 1 now says so. Which capability is for The Board or the steward. |
| mgmt-finance-investor-relations | Finance & Investor Relations 5 | billing-integration-operation | Already carried by the earlier run (stop or resumption applied automatically and reported back). No change. |
| mgmt-shared-operations | SO1 | recovery-exercising, backup-and-restore-operation (contracts) | Already carried by the earlier run (cites Shared Operations 1). The journey `pt:journey/backup-and-recovery-assurance` is the graph's. No change. |
| mgmt-shared-operations | SO18 | none | Not applied: the row names no file or exact change ("routine confirmations of a fact stand on the role holder alone"). |
| pt-customer-experience | CE 9 | customer-environment-closure (four files) | Already carried by the earlier run (closure called for and approved per customer). No change. |
| pt-customer-experience | CE 1 | customer-environment-and-data-migration (contract, spec, tool, entry) | Contract, specification and tool already settled the unaccepted-setup half. Entry: source added, "customer does not accept" changed from a gap to settled, open question 5 narrowed to the failed migration. `pt.undecided.failed-migration-or-unaccepted-setup` stays for the failed-migration half. |
| pt-finance | Finance 6, 7 | capacity-and-cost-planning | Already carried by the earlier run. No change. |
| pt-finance | Finance other 18 | live-product-maintenance (entry, contract, specification, tool design) | The row names no capability; the capability that already cites the model change notice contract and sits at stages 1 and 2 of `pt:journey/ai-model-change` was used. Added the notice as an input, its passing on to Purchasing & outside services and SRE as outputs, guarantee 7, a scenario, and the tool `propose-live-product-change` input, outputs and guarantee 7. To be confirmed. |
| pt-go-to-market | GTM 3 | billing-integration-operation | Already carried (keeps the integration running only). No change. |
| pt-go-to-market | GTM 6 | none | Not applied for "an SRE capability confirms plan service levels": no SRE capability is named, and `pt-go-to-market`'s own entry records that it is not named. |
| pt-go-to-market | GTM 19 | usability-testing | Not applied: "usability material stays in Product design & UX's store" differs from Product Development 15 (session material in the product research repository, restricted access, its own retention), which the files already carry; the row names no exact change. Findings already carry no personal data. |
| pt-product-evolution | PE 3 | none | Not applied: Product Evolution 3 places the assessment of an imposed change in Product engineering but names no capability, and none of its capabilities describes it. Recorded in `roadmap-prioritization` open question 9 (owned by Product Evolution). Needs a capability named. |
| pt-product-evolution | PE 13 | production-infrastructure-operation | Already carried by the earlier run (switch-off ordered by Product retirement execution, carried out here). No change. |
| pt-product-evolution | PE 20 | billing-integration-operation | Already carried (one standard billing service, revenue collected centrally). No change. |
| pt-product-ontology | PO 3 | architecture-and-framework-selection (entry, contract, specification) | Architecture decision records stay in Product engineering's own ADR set and link both ways to Domain Decision Records: guarantee 8, scenario, entry text, open question 3 narrowed. |
| pt-product-ontology | PO 7 | feature-implementation (entry, contract, specification) | The MCP tool catalog is generated only after implementation: output "implemented operations", guarantee 10, scenario. No tool design change. |
| pt-product-ontology | PO 10, 11 | release-planning-and-rollback (entry, contract, specification, tool design) | The pre-release report is an input the team weighs; it blocks only under an approved standard or an adopted check: input, guarantee 8, scenario, tool input on `propose-release-plan`. |
| pt-product-ontology | PO 14 | release-planning-and-rollback (entry, contract, specification, tool design) | Notice of a roll-back goes to Catalog stewardship & change control; the catalog reverts only if the meaning is withdrawn: output, guarantee 9, scenario, tool output on `approve-roll-back`. Who decides that a meaning is withdrawn is not recorded (open question 5). |
| tech-architecture-standards | A&S 2 | architecture-and-framework-selection | Sharing architecture decision records with the Technical Team is voluntary and feeds Decision input to standards: output, guarantee 9, scenario. I agree. The context-map row is still to be added. |
| tech-architecture-standards | A&S 6 | user-experience-design (contract, tool design) | Already carried by the earlier run (Accessibility practice guidance at stage 3 of feature delivery, as advice). No change. |
| tech-architecture-standards | A&S 15 | release-deployment | Not applied: "each team approves its switch-over release by consensus" conflicts with Product Development 9, which has the Product engineer approve every change bound for production, mandatory changes included. Both are recorded decisions. For The Board. |
| tech-delivery-practices-tooling | DPT 3 | post-incident-review (entry, contract, specification, tool design) | Already carried by the earlier run (lessons go directly to Incident practice guidance). The pt `errors.md` is stage B's. No change. |
| tech-delivery-practices-tooling | DPT 1, 2 | reliability-monitoring, on-call-and-operating-procedures, recovery-exercising, capacity-and-cost-planning | Already carried by the earlier run (renamed row; runbook practice from Reliability practice guidance). No change. |
| tech-delivery-practices-tooling | DPT 5 | release-deployment (entry, contract, specification) | Documentation and permissions checks run in the team's own pipeline after the documentation update and before deployment: guarantee 7, scenario. Whether a result blocks stays with Product Ontology 10. `api-documentation` is `pt-product-ontology`'s file and was not edited. I agree. |

### Open points from pass 2

| Decision | Why it could not be carried through |
| --- | --- |
| DMS 14 | Which Product Team capability disposes of product records is not named. |
| GTM 6 | The SRE capability that confirms a plan's service levels is not named. |
| PE 3 | The Product engineering capability that assesses an imposed change is not named. |
| A&S 15 | Conflicts with Product Development 9 on who approves a switch-over release. |
| GTM 19 | Differs from Product Development 15 on where usability material is kept; no exact change named. |
| DMS 6, A&S 2, PO 10, 11, 14 | The context-map rows are not checked here (the cartographer's pass). |
