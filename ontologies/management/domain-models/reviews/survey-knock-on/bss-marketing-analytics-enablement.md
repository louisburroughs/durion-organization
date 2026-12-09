---
id: mgmt:domain-model/review/survey-knock-on/bss-marketing-analytics-enablement
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Marketing & Analytics Enablement (Business Support Team)

Decisions carried: `ontologies/business-support/domain-models/decisions-steward-survey.md`, Marketing & Analytics Enablement 1 to 15. Not carried here: 16 and 18 were answered by the owning domain's question, and 17, 19 and 20 are "Same as" other domains' questions. Paths below are relative to `ontologies/business-support/` unless they name another team. Everything stays `status: draft`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| 1, 3, 4, 5, 9, 13, 15 | knowledge-catalog/capabilities/marketing-method-library.md | "Settled by decision" block; Ends when (keep, revise or retire); open questions 1 to 5 rewritten; sources |
| 1, 3, 4, 9, 15 | knowledge-catalog/specifications/marketing-method-library.feature | Scenarios added: not published without the compliance check; keep, revise or retire at the review (replaces keep-or-revise); retired method readable for a notice period; changed built-in rule flagged, not withdrawn; corporate brand rules are advice; legal question referred to Legal |
| 1, 3, 4, 5, 9, 13, 15 | knowledge-catalog/contracts/marketing-method-library.md | Inputs (changed constraint, legal question); outputs (retired method, superseded-constraint flag, legal-question referral); precondition 2 includes the passed check; guarantees 6 to 9; undecided retirement, check and corporate-brand codes removed; `bss.not-ready.marketing-constraints-not-approved` for an unpassed check; related edges (requires compliance guidance, parallel_with template provision, service-level-definition requires the library); open questions renumbered 1 to 7 |
| 1, 3, 4, 15 | tools/operations/marketing-method-library.yaml | Propose operations allow retire; review outcome goes to Service catalog & service levels; errors, guarantees and open questions updated |
| 1, 2, 3, 8 | knowledge-catalog/capabilities/marketing-compliance-guidance.md | Settled points and open questions rewritten; sources |
| 1, 2, 3, 8 | knowledge-catalog/specifications/marketing-compliance-guidance.feature | Scenarios added: new or changed constraints confirmed by Privacy & data protection and Regulatory & compliance advisory; reused constraint needs no second confirmation; method not published without the check; flagged then updated |
| 1, 2, 3, 8 | knowledge-catalog/contracts/marketing-compliance-guidance.md | Confirmation inputs; superseded-flag output; precondition 4 with confirmations; guarantees 6 and 7; `bss.not-ready.marketing-constraints-not-confirmed`; method-check-before-publication row removed; related edges (library and template require it; proposed Product Team check requires it); open questions renumbered 1 to 7 |
| 1, 2 | tools/operations/marketing-compliance-guidance.yaml | Approve-constraints takes the two confirmations; new error code; guarantees [1, 2, 3, 5, 6, 7]; open-question numbers fixed |
| 1, 3, 4, 5, 9 | knowledge-catalog/capabilities/marketing-template-provision.md | Settled points (lifecycle stage 5, review stage 2, check before publication); open questions; sources |
| 1, 3, 4, 9 | knowledge-catalog/specifications/marketing-template-provision.feature | Scenarios added: check not passed; keep, revise or retire at review; flagged; brand rules as advice |
| 1, 3, 4, 5, 9 | knowledge-catalog/contracts/marketing-template-provision.md | Precondition 3 (review); guarantees 5 to 7; errors replaced by `bss.not-ready.marketing-constraints-not-approved` and not-found; template reaches Brand & corporate communications; open questions renumbered 1 to 4 |
| 1, 5 | tools/operations/marketing-template-provision.yaml | Propose and read operations closed (`open: false`); Management output and caller added; open question on missing review-mark operations |
| 5, 6, 7, 9, 12 | knowledge-catalog/capabilities/marketing-training-delivery.md | Settled points; open questions; sources |
| 6, 7, 9 | knowledge-catalog/specifications/marketing-training-delivery.feature | Scenarios added: method content not approved; count only; brand rules as advice |
| 5, 6, 7, 9, 12 | knowledge-catalog/contracts/marketing-training-delivery.md | Training delivered is a count held in Marketing methods & training, no personal data; review marks output; guarantees 6 to 8; `bss.not-ready.training-method-content-not-approved`, `bss.not-permitted.named-training-participant`; open questions renumbered 1 to 6 |
| 6, 7 | tools/operations/marketing-training-delivery.yaml | Propose approved by Marketing methods steward (content); trainer approves delivery; record output to Marketing methods & training; two operations closed |
| 5, 6, 7 | knowledge-catalog/capabilities/analytics-training-delivery.md | Settled points; open questions; sources |
| 6, 7 | knowledge-catalog/specifications/analytics-training-delivery.feature | Scenarios added: method content not approved; count only |
| 5, 6, 7 | knowledge-catalog/contracts/analytics-training-delivery.md | Same pattern as marketing training; Analytics methods steward approves content; open questions renumbered 1 to 7 |
| 6, 7 | tools/operations/analytics-training-delivery.yaml | Approvers, count-only output, open-question references (3, 4, 6, 2) |
| 1, 4, 13, 15 | knowledge-catalog/capabilities/analytics-method-library.md | Settled points; open questions; sources |
| 1, 4, 15 | knowledge-catalog/specifications/analytics-method-library.feature | Scenarios added: data-use check; keep, revise or retire; legal referral |
| 1, 4, 13, 15 | knowledge-catalog/contracts/analytics-method-library.md | Precondition 3; guarantees 5 and 6; `bss.not-ready.data-use-guidance-not-approved` for an unpassed check; edges (requires analytics-data-use-guidance; service-level-definition requires the library) |
| 1 | tools/operations/analytics-method-library.yaml | Input "Result of the data-use check"; note that no review operation exists |
| 1, 11 | knowledge-catalog/capabilities/analytics-data-use-guidance.md | Settled points; open questions; sources |
| 1, 11 | knowledge-catalog/specifications/analytics-data-use-guidance.feature | Scenarios added: method check; de-identified data by default |
| 1, 11 | knowledge-catalog/contracts/analytics-data-use-guidance.md | Guarantees 6 and 7; method-check-before-publication row removed |
| 1 | tools/operations/analytics-data-use-guidance.yaml | Approve operation outputs the check result to Business analytics methods & training |
| 4, 10 | knowledge-catalog/capabilities/reporting-standards-definition.md | Settled points; open questions; sources |
| 10 | knowledge-catalog/specifications/reporting-standards-definition.feature | Scenarios added: adopted by choice; binds once Standards approves |
| 4, 10 | knowledge-catalog/contracts/reporting-standards-definition.md | Precondition 3; guarantees 6 and 7; output to Standards; `bss.not-ready.reporting-standard-awaiting-standards-approval`, `bss.undecided.reporting-standard-company-wide-scope`; agreement-route and binding codes removed |
| 10 | tools/operations/reporting-standards-definition.yaml | Publish operation outputs to `mgmt:subdomain/standards` |
| 10 | knowledge-catalog/contracts/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md | Error row and open question 2 |
| 12 | knowledge-catalog/capabilities/market-and-competitor-research-methods.md | Serves Strategy; open questions; sources |
| 12 | knowledge-catalog/specifications/market-and-competitor-research-methods.feature | Scenario added: Management Team gathers its own market intelligence with the methods |
| 12 | knowledge-catalog/contracts/market-and-competitor-research-methods.md | Guarantee 4; Strategy input and output; `bss.undecided.research-methods-for-corporate-market-intelligence` removed |
| 12 | tools/operations/market-and-competitor-research-methods.yaml | Outputs to `mgmt:subdomain/strategy`; read operation closed |
| 3, 4, 5, 6, 8, 15 | knowledge-catalog/contracts/marketing-methods-training-to-marketing-marketing-methods-training.md | Templates, flag, retired method and count-only rows; Product Team checks its own material; open questions |
| 5, 6, 9, 12 | knowledge-catalog/contracts/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md | Templates and count-only rows; brand rules as advice; Strategy row noted; open questions |
| 8, 9, 10 | knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md | "What it does not change": brand advice and no disclosure gate; Product Team's own check; reporting standards adopted by choice |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| 1 | bss | Replace `bss:capability/marketing-compliance-guidance precedes bss:capability/marketing-method-library` with `bss:capability/marketing-method-library requires bss:capability/marketing-compliance-guidance` (applied) |
| 1, 5 | bss | Add `bss:capability/marketing-template-provision requires bss:capability/marketing-compliance-guidance` (applied) |
| 1 | bss | Add `bss:capability/analytics-method-library requires bss:capability/analytics-data-use-guidance` (applied) |
| 5 | bss | `bss:journey/marketing-method-lifecycle`: add stage 5 `uses bss:capability/marketing-template-provision` (applied) |
| 5 | bss | `bss:journey/method-library-review`: add stage 2 `uses` marketing-template-provision, marketing-training-delivery and analytics-training-delivery, with `parallel_with` edges among the stage's capabilities (applied) |
| 13 | bss | Add `bss:capability/service-level-definition requires bss:capability/marketing-method-library` and `requires bss:capability/analytics-method-library` (needs agreement from `bss-service-management`) (applied) |
| 4, 9 | bss | Gap texts: `bss:journey/marketing-method-lifecycle` stage 4 (brand rules settled as advice) and stage 7 (retirement settled; notice period and route stay open) (applied) |
| 4 | bss | Gap text: `bss:journey/analytics-method-lifecycle` stage 6 (retirement settled) (applied) |
| 4 | bss | Gap text: `bss:journey/method-library-review` stage 2 (only the role that marks retire remains) (applied) |
| 10 | bss | Gap texts: `bss:journey/reporting-standard-lifecycle` stages 3 and 4 (adopted by choice; company-wide ones to Standards) (applied) |
| 12 | bss | Add `bss:capability/market-and-competitor-research-methods relates_to mgmt:subdomain/strategy`; description names corporate market intelligence (applied) |
| 8 | pt | New node `pt:capability/marketing-material-compliance-check` ("Marketing material compliance check", `part_of pt:subdomain/marketing`), `requires bss:capability/marketing-compliance-guidance`, used at `pt:journey/marketing-campaign` stage 3 (needs `pt-go-to-market`) (applied) |
| 9 | mgmt | None: the brand-usage-rules edge is already `precedes` (confirmed, no change) (applied: no change needed) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| 2 | bss | `bss.not-ready.marketing-constraints-not-confirmed` | A new or changed constraint lacks confirmation from Privacy & data protection or Regulatory & compliance advisory (applied) |
| 7 | bss | `bss.not-ready.training-method-content-not-approved` | A training's method content has not been approved by the methods steward (applied) |
| 6 | bss | `bss.not-permitted.named-training-participant` | A named participant record is asked for; only a count per team and session is kept (applied) |
| 10 | bss | `bss.not-ready.reporting-standard-awaiting-standards-approval` | A company-wide reporting standard is relied on as binding before Standards approves it (applied) |
| 10 | bss | `bss.undecided.reporting-standard-company-wide-scope` | Who decides that a reporting standard is company-wide is not recorded (applied) |
| 1 | bss | `bss.not-ready.marketing-constraints-not-approved` (exists) | Add raising contracts: marketing-method-library, marketing-template-provision (applied) |
| 1 | bss | `bss.not-ready.data-use-guidance-not-approved` (exists) | Add raising contract: analytics-method-library (applied) |
| 1, 4, 6, 9, 10, 12 | bss | Retire if no other contract uses them: `bss.undecided.method-check-before-publication`, `bss.undecided.corporate-brand-in-marketing-methods`, `bss.undecided.marketing-template-publication-route`, `bss.undecided.training-participant-record`, `bss.undecided.reporting-standard-agreement-route`, `bss.undecided.reporting-standard-binding`, `bss.undecided.research-methods-for-corporate-market-intelligence` | No longer raised by this domain's contracts (`bss.undecided.method-revision-or-retirement` stays: goal-and-measure and research methods still use it) (applied for bss.undecided.reporting-standard-binding; not applied for `bss.undecided.method-check-before-publication`: still used in competency-questions.md, review notes; `bss.undecided.corporate-brand-in-marketing-methods`: still used in a contract or tool design, competency-questions.md, review notes; `bss.undecided.marketing-template-publication-route`: still used in competency-questions.md; `bss.undecided.training-participant-record`: still used in a contract or tool design; `bss.undecided.reporting-standard-agreement-route`: still used in a contract or tool design, competency-questions.md; `bss.undecided.research-methods-for-corporate-market-intelligence`: still used in competency-questions.md, review notes) |

## Context-map links implied

| Decision | From (team, subdomain) | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 12 | Business Support, Marketing methods & training | Management, Strategy | Market and competitor research methods | Open host service (applied: business-support) (applied: management, already present) |
| 10 | Business Support, Business analytics methods & training | Management, Standards | Reporting standards needed for company-wide reporting, for approval | Customer-supplier (applied: business-support) (applied: management, already present) |
| 4 | Business Support, Marketing methods & training; Business analytics methods & training | Business Support, Service catalog & service levels | Review marks (keep, revise, retire) | Shared within team; agreed message (applied) |
| 4, 5 | Business Support, Service usage & demand reporting | Business Support, Marketing methods & training; Business analytics methods & training | Usage evidence for the review | Agreed message (applied) |
| 2 | Business Support, Privacy & data protection; Regulatory & compliance advisory | Business Support, Marketing methods & training | Confirmation of new or changed constraints | Agreed message (applied) |
| 15 | Business Support, Marketing methods & training; Business analytics methods & training | Business Support, Regulatory & compliance advisory | Legal question referral | Agreed message (applied) |
| 5 | Business Support, Marketing methods & training | Product Teams, Marketing; Management, Brand & corporate communications | Existing rows reworded to "marketing methods, templates, training" (both teams' maps) | Open host service (applied: business-support) (applied: product-team) (applied: management, already present) |
| 15 | Business Support, Regulatory & compliance advisory | The team subdomain that asked | Compliant-path design lands in the asking subdomain, not Product roadmap & improvement | Service (applied: business-support, already present) (not applied: product-team: names no exact subdomain ("the team subdomain that asked")) |

## Domain map

None.

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| 8 | `pt-go-to-market` | Product Team catalog: new marketing-material-compliance-check entry, specification, contract, tool design; campaign-management contract | The team's own check of its material using Business Support's guidance |
| 11 | `pt-go-to-market` | Product Team analytics-data-preparation entry, specification, contract | De-identified data by default; identifiable data only where the contract and state or provincial law allow |
| 3 | `pt-go-to-market` | product-positioning and marketing-materials-production contracts | Re-check own material when a method or template is flagged |
| 13, 14 | `bss-service-management` | service-level-definition entry, specification, contract, tool design | Requires an approved review; may publish a provisional level before agreement |
| 15 | `bss-legal` | compliant-path-design files; legal-question intake | Receive referrals from method help; alternatives go to the asking subdomain |
| 2 | `bss-legal` | legal-constraint-explanation files | Confirmation of new or changed marketing constraints |
| 2, 11 | `bss-data-management-security` | privacy-requirements-publication files; privacy policy | Confirmation of constraints; de-identified default for analytics data |
| 9 | `mgmt-strategy-governance` | brand-usage-rules, disclosure-policy and corporate-brand-stewardship files | Brand rules are advice unless approved as a standard; no disclosure gate on product marketing |
| 12 | `mgmt-strategy-governance` | market-intelligence-gathering files | Uses Business Support's research methods |
| 10 | `mgmt-shared-operations` | standards-publication-and-versioning files | Takes company-wide reporting standards for approval |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| 4 | The length of the notice period for a retired method is not decided |
| 3, 4 | The route by which teams are told of a flag, update or retirement is not recorded (`bss.undecided.template-update-notice-to-teams` kept) |
| 4, 5 | No operation records review marks for template provision, the analytics library or the two training deliveries; adding one needs regenerated permissions and access capabilities, outside pass 1 |
| 4 | Goal-and-measure-setting methods not changed: whether retirement applies depends on whether they are published through the library, still open |
| 10 | Who decides that a reporting standard is company-wide is not recorded |
| 11 | Which US states (and Canadian provinces) apply to identifiable analytics data is not known |
| 12 | Whether training in research methods also crosses on the new Strategy row is not stated |
| 1, 2, 6, 7, 10 | `validate_catalog.py` and `validate_tools.py` could not be run in this session (no shell); the five new codes above will fail both until pass 2 adds them to `errors.md` |

## Pass 2: rows from other domains

No other agent's "Other domains' files" section has a row addressed to `bss-marketing-analytics-enablement` (searched every notes file in this folder for the agent name, "marketing" and "analytics"), so nothing was applied and no file was changed.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| None. | | | |
