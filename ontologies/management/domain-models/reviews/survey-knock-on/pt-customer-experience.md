---
id: mgmt:domain-model/review/survey-knock-on/pt-customer-experience
status: draft
owner: Management Team (Governance)
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1-14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19; Team Management other 19)
  - ontologies/technical/domain-models/decisions-steward-survey.md (lines 39, 70, 149)
---

# Steward survey knock-on, Pass 1: Customer Experience (Product Team)

Carried by `pt-customer-experience`. All files under `ontologies/product-team/`. Every changed entry stays `status: draft` and cites the decision in its sources. New error codes are written in contracts without backticks as "(proposed; not yet in errors.md)" and left out of the tool designs' `errors:` lists until they are added to `errors.md`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| CE 1, CE 2 | knowledge-catalog/capabilities/customer-onboarding.md | Acceptance is a sign-off against criteria agreed when setup starts; a first non-acceptance returns setup with a defect list; a second refusal goes to Customer success & accounts for a remedy; onboarding ends at acceptance plus first training; setup on an expansion only when it needs configuration, migration or integration, asked by Customer success & accounts, scope confirmed here |
| CE 1, CE 2 | knowledge-catalog/specifications/customer-onboarding.feature | 8 scenarios added, 1 changed |
| CE 1, CE 2 | knowledge-catalog/contracts/customer-onboarding.md | Preconditions 4-6 and guarantees 7-10 added; undecided error rows replaced by proposed codes; edge to customer-training-delivery now `precedes`; open questions 1, 2, 3 and 6 settled |
| CE 1, CE 2 | tools/operations/customer-onboarding.yaml | record-onboarding-plan, record-customer-acceptance and hand-over-to-customer-success: preconditions, guarantees, inputs and outputs aligned; the last two no longer open; undecided codes removed |
| CE 2 | knowledge-catalog/capabilities/account-expansion.md | Exception "Setup for an expansion" added |
| CE 2 | knowledge-catalog/specifications/account-expansion.feature | 1 scenario added |
| CE 2 | knowledge-catalog/contracts/account-expansion.md | Output "The request for setup on an expansion", guarantee 7, `triggers` customer-onboarding row; open question 5 narrowed |
| CE 3, CE 4 | knowledge-catalog/capabilities/customer-account-reviews.md | Recovery actions are review follow-ups checked at the next review; declined review or accepted risk recorded with reasons and the team told; a risk seen in a review is a flag; a support case may be opened with the customer's agreement, marked as raised by Customer success & accounts |
| CE 3, CE 4 | knowledge-catalog/specifications/customer-account-reviews.feature | 5 scenarios added, 1 Given changed |
| CE 3, CE 4 | knowledge-catalog/contracts/customer-account-reviews.md | Precondition 3 changed, 5 added; guarantees 6-8; at-risk-recovery-plan row removed; proposed code for missing customer agreement; edge to support-request-handling now `triggers`; open questions 2 and 3 settled |
| CE 3, CE 4 | tools/operations/customer-account-reviews.yaml | Guarantees updated; `pt.undecided.at-risk-recovery-plan` removed; notes updated |
| CE 4, CE 5, CE 6 | knowledge-catalog/capabilities/support-request-handling.md | Complaint is a request marked as a complaint; the agreed support service design sets AI limits and escalation (until agreed, a person handles every request); service levels read from the contract register |
| CE 4, CE 5, CE 6 | knowledge-catalog/specifications/support-request-handling.feature | 4 scenarios added |
| CE 4, CE 5, CE 6 | knowledge-catalog/contracts/support-request-handling.md | Inputs, complaint-mark output, precondition 5, guarantees 7 and 8; undecided AI-limits row replaced by `pt.not-ready.support-service-design-not-agreed` |
| CE 4, CE 5, CE 6 | tools/operations/support-request-handling.yaml | record-request, record-resolution, hand-over-case aligned; the last two no longer open |
| CE 5 | knowledge-catalog/capabilities/support-performance-measurement.md | Complaints reported separately with remedy or referral |
| CE 5 | knowledge-catalog/specifications/support-performance-measurement.feature | 1 scenario added |
| CE 5 | knowledge-catalog/contracts/support-performance-measurement.md | Output "Complaint results", guarantee 5; undecided row removed; open question 3 settled |
| CE 5 | tools/operations/support-performance-measurement.yaml | Complaint output, guarantee 5; undecided code removed |
| CE 6, Shared Ops other 19 | knowledge-catalog/capabilities/support-service-design.md | Design sets the AI limits, designed against promised service levels; self-service on one source to help centre and in-product help |
| CE 6, Shared Ops other 19 | knowledge-catalog/specifications/support-service-design.feature | 3 scenarios added |
| CE 6, Shared Ops other 19 | knowledge-catalog/contracts/support-service-design.md | Guarantees 6-8; AI-limits and channel rows removed; open questions 1, 2, 5 updated |
| CE 6, Shared Ops other 19 | tools/operations/support-service-design.yaml | Promised service levels from Sales & customer contracts (required); guarantees aligned; two undecided codes removed |
| CE 7 | knowledge-catalog/capabilities/feedback-loop-closure.md | Feedback added to the body of feedback before any reply |
| CE 7 | knowledge-catalog/specifications/feedback-loop-closure.feature | 1 scenario added |
| CE 7 | knowledge-catalog/contracts/feedback-loop-closure.md | Guarantee 6; precondition 2 reworded; `requires` feedback-collection-and-consolidation row |
| CE 8, CE 9 | knowledge-catalog/capabilities/customer-off-boarding.md | Governed directly by the Business Support privacy policy; leaving reasons naming a contact kept in the off-boarding record, passed on with the contact removed, Customer success partner told; on a retirement one case per customer, each closure called for and approved per customer |
| CE 8, CE 9 | knowledge-catalog/specifications/customer-off-boarding.feature | 3 scenarios added |
| CE 8, CE 9 | knowledge-catalog/contracts/customer-off-boarding.md | Precondition 6, guarantees 7 (extended) and 9; proposed code for closures approved as a set; outputs changed |
| CE 8, CE 9 | tools/operations/customer-off-boarding.yaml | Approve operation preconditions and guarantees; reasons output no longer personal data; notice to Customer success partner |
| CE 10, CE 11, GTM 11, Shared Ops other 19 | knowledge-catalog/capabilities/user-guide-and-help-content-authoring.md | Launch reaches it only through release-education-readiness; one source to help centre and in-product help; accessibility checked at approval with Technical Team guidance |
| CE 10, CE 11, GTM 11, Shared Ops other 19 | knowledge-catalog/specifications/user-guide-and-help-content-authoring.feature | 2 scenarios added, 1 changed |
| CE 10, CE 11, GTM 11, Shared Ops other 19 | knowledge-catalog/contracts/user-guide-and-help-content-authoring.md | Guarantees 7 and 8; proposed accessibility code; channel row removed; related-capabilities note |
| CE 10, CE 11, GTM 11, Shared Ops other 19 | tools/operations/user-guide-and-help-content-authoring.yaml | approve-content: accessibility guidance input, output to customers, guarantees aligned, channel code removed; check-release-content-readiness note |
| CE 1, CE 2, CE 11 | knowledge-catalog/capabilities/customer-training-delivery.md | Training follows acceptance; accessibility guidance from the Technical Team |
| CE 1, CE 2, CE 11 | knowledge-catalog/specifications/customer-training-delivery.feature | 1 scenario added |
| CE 1, CE 2, CE 11 | knowledge-catalog/contracts/customer-training-delivery.md | Precondition 4, guarantee 5, proposed code, edge now `precedes` |
| CE 1, CE 2, CE 11 | tools/operations/customer-training-delivery.yaml | Two open notes updated |
| CE 11, Shared Ops other 19 | knowledge-catalog/capabilities/help-content-currency.md | Channel settled; accessibility guidance source named |
| CE 11, Shared Ops other 19 | knowledge-catalog/specifications/help-content-currency.feature | Header comment only |
| CE 11, Shared Ops other 19 | knowledge-catalog/contracts/help-content-currency.md | Channel row removed; accessibility row reworded |
| CE 11, Shared Ops other 19 | tools/operations/help-content-currency.yaml | `pt.undecided.help-content-channel-to-customers` removed; note updated |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| CE 1 | product-team | `pt:journey/customer-onboarding`: remove the gaps at stages 6 and 8 |
| CE 2 | product-team | Replace `pt:capability/customer-onboarding parallel_with pt:capability/customer-training-delivery` with `precedes` |
| CE 2 | product-team | `pt:journey/account-expansion`: split stage 5 into setup (customer-onboarding) and a new stage 6, training (customer-training-delivery) |
| CE 2 | product-team | Add `pt:capability/account-expansion triggers pt:capability/customer-onboarding` |
| CE 3 | product-team | `pt:journey/at-risk-account-recovery`: stage 3 uses customer-account-reviews (gap removed); stage 4 uses customer-account-reviews instead of account-health-monitoring; update the note on the customer-account-reviews `precedes` customer-training-delivery edge |
| CE 4 | product-team | Change customer-account-reviews to support-request-handling from `precedes` to `triggers` |
| CE 5 | product-team | `pt:journey/customer-complaint-resolution`: remove the stage 1 gap |
| CE 7 | product-team | Add `pt:capability/feedback-loop-closure requires pt:capability/feedback-collection-and-consolidation` |
| CE 8 | product-team | Add `pt:capability/customer-off-boarding governed_by` the Business Support privacy policy node (`bss:catalog/policy/privacy-requirements-published-once-for-every-team`), then backtick it in the contract's Rules enforced |
| CE 9 | product-team | Possibly add `pt:capability/product-retirement-execution triggers pt:capability/customer-off-boarding` (to confirm with `pt-product-evolution`) |
| CE 10 | product-team | Remove `pt:journey/product-launch` stage 4 use of user-guide-and-help-content-authoring (reached through release-education-readiness); review its `parallel_with` release-planning-and-rollback and `precedes` campaign-management edges |
| CE 11 | product-team | `pt:journey/help-content-update`: remove the stage 4 gap |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| CE 1 | pt | pt.not-ready.acceptance-criteria-not-agreed | Acceptance recorded with no criteria agreed when setup started |
| CE 1 | pt | pt.declined.setup-not-accepted | First non-acceptance; setup returned with a defect list |
| CE 1 | pt | pt.declined.setup-refused-twice | Second refusal; goes to Customer success & accounts for a remedy |
| CE 1, CE 2 | pt | pt.not-ready.setup-not-accepted | Training or the end of onboarding asked for before acceptance |
| CE 2 | pt | pt.not-ready.expansion-setup-not-requested | Setup on an expansion not asked for by Customer success & accounts, or scope not confirmed |
| CE 4 | pt | pt.not-ready.customer-agreement-to-support-case-missing | Support case opened for a customer without its agreement |
| CE 9 | pt | pt.not-permitted.retirement-closures-approved-as-a-set | One approval offered for several customers' closures |
| CE 11, GTM 11 | pt | pt.not-ready.help-content-accessibility-not-checked | Content approved without the accessibility check |
| CE 4, CE 6 | pt | pt.not-ready.support-service-design-not-agreed (existing) | Meaning to name Support request handling too |
| CE 1-6, CE 11, Shared Ops other 19 | pt | Retire if no other user: customer-acceptance-criteria, customer-onboarding-end-not-defined, expansion-setup-need-not-defined, at-risk-recovery-plan, complaint-not-distinguished-from-request, support-case-limits-for-ai, help-content-channel-to-customers (pt.undecided.*) | No longer used in this domain |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| CE 6 | Sales & customer contracts | Customer support | Service levels promised to each customer (read) | Between domains inside the team; agreed message (needs agreement from `pt-go-to-market`) (not applied: conditional on agreement from pt-go-to-market, not recorded) |
| CE 11 | Technical Team, Design systems & UX practices | Customer onboarding & education | Accessibility practice guidance for help content and training | Open host service; both teams' maps (applied: technical) (applied: product-team) |
| Shared Ops other 19 | Customer onboarding & education | Customers | Help content, one source to help centre and in-product help | External party through an anti-corruption layer (applied) |
| CE 8 | Business Support, Privacy & data protection | Customer success & accounts | Privacy policy governing customer off-boarding | Published constraint; both teams' maps (applied: product-team) (applied: business-support) |
| CE 9 | Product succession & continuity | Customer success & accounts | One off-boarding case per customer on a retirement | Between domains inside the team (applied) |
| CE 9 | Customer success & accounts | DevOps | Per-customer environment closure call | Between domains inside the team; check whether a row exists (applied) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| CE 1, CE 2, CE 3, CE 5, CE 6, Shared Ops other 19 | Product Team | Any open questions on acceptance, expansion setup, at-risk recovery, complaints, AI limits in support and the help-content channel are closed, if listed |
| CE 2 | Product Team | Customer onboarding & education is worded for "new customers"; setup now also covers expansions that need it |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| CE 9 | pt-product-development | customer-environment-closure (contract precondition 1, retirement scenario) | Closure called for and approved per customer |
| CE 9 | pt-product-evolution | product-retirement-execution | Opens one off-boarding case per customer (applied) |
| CE 1 | pt-product-development | DevOps contract using `pt.undecided.failed-migration-or-unaccepted-setup` | The unaccepted-setup half is settled |
| CE 6 | pt-go-to-market | customer-contract-register contract | Customer support as a reader of promised service levels |
| CE 10 | pt-go-to-market | product-launch-coordination entry and contract | Stage 4 uses the release-education-readiness result |
| CE 11 | tech-architecture-standards | accessibility-practice-guidance | Covers help content and training |
| CE 8 | bss-data-management-security | Privacy policy (privacy-requirements-published-once-for-every-team) | Agreement that it governs off-boarding directly |
| PO 13, PO 14 | pt-product-ontology | help-content-currency, support-request-handling | Their decisions touch these files; not carried here (not applied: names no change to Product Ontology's files; the files are Customer Experience's) |
| GTM 11 | pt-go-to-market | none | Already carried in user-guide-and-help-content-authoring; avoid duplicating |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| CE 6 | Support demand planning outcomes are not changed by the decision text; left as is |
| CE 4 | No tool operation added for Customer success & accounts opening a support case (no open operation to extend) |
| CE 11 | When training's accessibility check is made is not stated |
| CE 12, CE 13, CE 14 | "Same as" another decision or answered by another domain; nothing further to carry |
| PO 11, PO 13, PO 14, PD 10 | Need this domain's agreement but are other domains' rows |
| All | Validators could not be run in this session (no shell); references checked by hand; proposed codes left unbackticked until errors.md is updated |
