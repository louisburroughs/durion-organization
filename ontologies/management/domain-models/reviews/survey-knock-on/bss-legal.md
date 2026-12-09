---
id: mgmt:domain-model/review/survey-knock-on/bss-legal
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Legal (Business Support Team)

Decisions are from `ontologies/business-support/domain-models/decisions-steward-survey.md` (the "Legal" rows, and the other domains' rows that touch Legal capabilities). Every file changed keeps `status: draft`. Paths are relative to `ontologies/business-support/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Legal 1, 2 | knowledge-catalog/capabilities/signature-routing.md | Sources. "Ends when": within the limit, a Contract support role on Governance's list of signatories signs. New section on what the survey decided: one check, sitting here and called by the Product Team; a sale's terminations and assignments go straight to Management Team signature; the check confirms only that required results are on record. Open questions 1 and 2 closed, 4 annotated |
| Legal 1, 2 | knowledge-catalog/specifications/signature-routing.feature | Sources. Five scenarios added: signature within the limit by a listed signatory; one check in Contract support; a sale goes straight to the Management Team; the check confirms results are on record and does not judge them; a contract missing a required result is not routed |
| Legal 1, 2 | knowledge-catalog/contracts/signature-routing.md | Inputs added: required results on record, and Governance's list of signatories. Preconditions 4 and 5 added. Guarantee 2 changed. Guarantees 7 and 8 added. Error row for the signature-authority holder replaced by `bss.not-permitted.signing-outside-signature-authority`. "Code needed" row added for a missing required result. Open questions 1 and 2 closed, 9 added. Related-capabilities note added |
| Legal 1, 2 | tools/operations/signature-routing.yaml | Check operation: new input, and its preconditions and guarantees updated. Error `bss.undecided.delegated-signature-authority-holder` removed. Hand-over operation no longer open. Open questions updated |
| Legal 4, 5, 19 | knowledge-catalog/capabilities/contract-drafting.md | Sources. "Ends when": drafting and negotiation alternate. Decided section. Open questions 5 and 8 closed |
| Legal 4, 5, 19 | knowledge-catalog/specifications/contract-drafting.feature | Sources. Procurement scenario reworded. Four scenarios added: the requesting team files until a "shared" rule exists; the final draft follows negotiation; purchase requirements come only with the team's request; drafting goes ahead where no template fits |
| Legal 4, 5, 19 | knowledge-catalog/contracts/contract-drafting.md | Inputs added (purchase requirements, agreed terms, standard template). Preconditions 5 and 6, guarantees 7 to 9. Related-capabilities note. Open question 4 closed |
| Legal 19 | knowledge-catalog/contracts/contract-support-to-procurement-contract-drafting-for-shared-vendors.md | Source added. Open question 5 records the decision |
| Legal 5 | knowledge-catalog/capabilities/contract-negotiation-support.md | Sources. Negotiation starts from a first draft, and agreed terms return for the final draft |
| Legal 5 | knowledge-catalog/specifications/contract-negotiation-support.feature | Scenario added: negotiation starts from a first draft, and agreed terms go back for the final draft |
| Legal 5 | knowledge-catalog/contracts/contract-negotiation-support.md | Guarantee 6 and a related-capabilities note added |
| Legal 4, 14 | knowledge-catalog/capabilities/contract-template-maintenance.md | Sources. Decision stated in the introduction. Exceptions. Open questions 1 and 2 closed |
| Legal 4, 14 | knowledge-catalog/specifications/contract-template-maintenance.feature | Three scenarios added: drafting goes ahead where no template fits; a regulatory-term template is held until the law change is assessed; other templates do not wait |
| Legal 4, 14 | knowledge-catalog/contracts/contract-template-maintenance.md | Input added: the assessment of the law change. Precondition 5, guarantees 7 and 8. "Code needed" row. Open questions 1 and 3 closed, 8 annotated |
| Legal 4, 14 | tools/operations/contract-template-maintenance.yaml | Approve operation: preconditions and guarantees updated. Open questions updated |
| Legal 4, 6, 14 | knowledge-catalog/capabilities/legal-obligation-tracking.md | Introduction rewritten: the capability watches the law and passes changes to Compliance, and the register is the single source. "Ends when". Exceptions. Open questions 1, 2 and 8 |
| Legal 4, 6, 14 | knowledge-catalog/specifications/legal-obligation-tracking.feature | Rewritten, six scenarios |
| Legal 4, 6, 14 | knowledge-catalog/contracts/legal-obligation-tracking.md | Introduction, outputs, preconditions and guarantees rewritten: no own view, no privacy-requirements output, an assessment for templates added. Guarantee 8. Error row for a register that differs from the view removed. Related edges and open questions updated |
| Legal 4, 6, 14 | tools/operations/legal-obligation-tracking.yaml | Removed: the read-obligation-view operation, the legal-requirements-for-privacy event and `mgmt.undecided.register-and-advisory-view-differ`. Propose operation no longer open. Approve operation's outputs reduced to Compliance, the template assessment and the record |
| Legal 14 | knowledge-catalog/contracts/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md | Source added, and a note that the link now states an old position |
| Legal 6, 7, 8 | knowledge-catalog/capabilities/contract-obligation-advice.md | Description widened to customer renewals. "Starts when" (on request only). Exceptions. Open question 10 closed, 11 added |
| Legal 6, 7, 8 | knowledge-catalog/specifications/contract-obligation-advice.feature | Three scenarios added: advice on request only; a dispute passes whole to Disputes & claims; customer renewal advice |
| Legal 6, 7, 8 | knowledge-catalog/contracts/contract-obligation-advice.md | Input wording. Guarantees 6 to 8. Dispute error row replaced by "Code needed". Open question 6 closed |
| Legal 7, 8 | tools/operations/contract-obligation-advice.yaml | Hand-over operation: guarantees updated, and the undecided dispute code removed |
| Legal 7 | knowledge-catalog/capabilities/dispute-case-support.md | "Starts when": an obligation question that became a dispute. Role question at stage 6 parked |
| Legal 7 | knowledge-catalog/specifications/dispute-case-support.feature | Scenario added: an obligation question that became a dispute continues as case support |
| Legal 7 | knowledge-catalog/contracts/dispute-case-support.md | Guarantee 8 |
| Legal 1, 9, 11 | knowledge-catalog/capabilities/contract-ending-and-transfer-support.md | Description widened to a single team vendor's exit and customer non-renewal. "Starts when". Exceptions. Open questions 1 and 4 |
| Legal 1, 9, 11 | knowledge-catalog/specifications/contract-ending-and-transfer-support.feature | Signing scenario limited to endings that are not sales. Three scenarios added: a sale goes straight to Management Team signature; a single team vendor's exit with data return; customer non-renewal notice only where the contract requires it |
| Legal 1, 9, 11 | knowledge-catalog/contracts/contract-ending-and-transfer-support.md | Input "request for an ending" and output "data return obligations" added. Precondition 1, guarantees 4, 7 and 8. Error row for an ending outside a product ending removed. Open question 3 closed |
| Legal 1, 9, 11 | tools/operations/contract-ending-and-transfer-support.yaml | Request input added. Undecided code for an ending outside a product ending removed. Approve operation gains a data-return output, guarantees 7 and 8, and an open note |
| Legal 9, 13 | knowledge-catalog/capabilities/off-boarding-process-development.md | Sources. "Starts when". Exceptions. Open question 1 closed |
| Legal 9, 13 | knowledge-catalog/specifications/off-boarding-process-development.feature | Four scenarios added: the binding parts; a departure with its reason recorded; the process is read at each ending; non-renewal goes to off-boarding |
| Legal 9, 13 | knowledge-catalog/contracts/off-boarding-process-development.md | Guarantees 8 to 10. Departure error row replaced by "Code needed". Open question 7 |
| Legal 13 | tools/operations/off-boarding-process-development.yaml | Publish operation: guarantee 8. Feedback operation: undecided departure code removed and open note updated |
| Legal 13 | knowledge-catalog/contracts/contract-support-to-customer-success-accounts-customer-off-boarding-process.md | Source added. Permitted interactions rewritten (binding constraints, otherwise a service). "Code needed" row. Open question 2 closed |
| Legal 6, 14 | knowledge-catalog/capabilities/legal-awareness-training.md | Sources. Open questions 1 and 4 closed |
| Legal 6, 14 | knowledge-catalog/specifications/legal-awareness-training.feature | "Obligations view" becomes "register". A mandatory change reaches a team only from the Management Team. Scenario added: training is required only where the law requires it and Compliance publishes it |
| Legal 6, 14 | knowledge-catalog/contracts/legal-awareness-training.md | Preconditions 1 and 4, guarantees 3 to 5. Error row for required legal training replaced by `bss.not-permitted.legal-awareness-training-as-a-condition`. Open questions 1 and 3 |
| Legal 6, 14 | tools/operations/legal-awareness-training.yaml | Approved changes now come from `mgmt:subdomain/compliance`. Undecided code for required legal training removed. Open note updated |
| Legal 6; Procurement Advisory 6 | knowledge-catalog/capabilities/open-source-licence-advice.md | Open questions 3 and 9 |
| Legal 6; Procurement Advisory 6 | knowledge-catalog/specifications/open-source-licence-advice.feature | Scenario added: licence advice is never a precondition, and the licence binds without it |
| Legal 6; Procurement Advisory 6 | knowledge-catalog/contracts/open-source-licence-advice.md | Precondition 1, guarantee 6, open question 6 |
| Legal 2, 15 | knowledge-catalog/capabilities/trade-compliance-advice.md | Open question 8 closed, 11 added |
| Legal 2, 15 | knowledge-catalog/specifications/trade-compliance-advice.feature | Classification scenario changed: a team member classifies the product and programme version, and Compliance records it as given. Scenario added: trade advice is given only where Contract support sees a trade question |
| Legal 2, 15 | knowledge-catalog/contracts/trade-compliance-advice.md | Guarantee 4 changed, 8 added. Open question 5 closed |
| Legal 16; People Enablement 17 | knowledge-catalog/capabilities/ip-recording.md | "Ends when". Open question 1 closed |
| Legal 16 | knowledge-catalog/specifications/ip-recording.feature | Scenario added: Durion's IP record is one record, kept in Intellectual property support |
| Legal 16 | knowledge-catalog/contracts/ip-recording.md | Output row. Guarantees 8 and 9. Row for the IP record holder removed. Open question 1 closed |
| Legal 16 | tools/operations/ip-recording.yaml | `mgmt.undecided.ip-record-holder` removed from two operations. Guarantee 9. Open notes and open questions updated |
| Legal 17; People Enablement 17 | knowledge-catalog/capabilities/outside-counsel-engagement.md | "Starts when". Exceptions: outside counsel never stands in, and there is one counsel relationship. Open questions 1 and 4 |
| Legal 17 | knowledge-catalog/specifications/outside-counsel-engagement.feature | Scenario added on capacity |
| Legal 17 | knowledge-catalog/contracts/outside-counsel-engagement.md | Guarantee 7. Capacity error row replaced by "Code needed". Open question 1 closed |
| Legal 17 | tools/operations/outside-counsel-engagement.yaml | Hand-over operation: guarantee 7, capacity-remedy code removed, open note updated |
| Data Management & Security 13 | knowledge-catalog/capabilities/legal-hold-requests.md | Sources. Exception added: the Legal domain lifts only its own holds. "Not settled" list updated. Open questions 2 and 5 |
| Data Management & Security 13 | knowledge-catalog/specifications/legal-hold-requests.feature | Two scenarios added: the Legal domain lifts only its own holds; an urgent hold is requested before the outside service's view and confirmed after |
| Data Management & Security 13 | knowledge-catalog/contracts/legal-hold-requests.md | Guarantees 8 and 9. Provider-unavailable row updated. Lifting row replaced by "Code needed". Open questions 2 and 5 |
| Data Management & Security 13 | tools/operations/legal-hold-requests.yaml | Lifting operation: guarantee 8, and the undecided code for another requester's hold removed. Open notes updated |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| Legal 1 | Product Team | `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing`: one check, which the Product Team calls (not applied: conflicts with Go-to-Market 1 (precedes from signature-routing, replacing parallel_with) and Finance 12 for the same pair; the edge type is for a steward to choose) |
| Legal 1 | Product Team | Confirm the caller from Purchasing & outside services, for example `pt:capability/team-vendor-management`, and add the same `requires` edge (not applied: names no capability for certain ("for example")) |
| Legal 1 | Business Support | `bss:capability/signature-routing` `requires` `mgmt:capability/signing-authority-register` (Governance's list of signatories) (applied) |
| Legal 1 | Business Support | `bss:journey/contract-ending-on-product-retirement-or-sale`, stage 5: for a sale, use `mgmt:capability/above-limit-contract-signature` instead of signature routing (applied) |
| Legal 1 | Business Support | `bss:journey/contract-request-to-signature`, stage 7: the signature within the limit needs a signing capability. `bss:capability/signature-routing` is deterministic and has no human signing step (not applied: no signing capability is named; none exists in the graph (see Open points)) |
| Legal 4, 14 | Business Support | `bss:capability/contract-template-maintenance` `requires` `bss:capability/legal-obligation-tracking`, for templates carrying regulatory terms only (applied) |
| Legal 5 | Business Support | `bss:journey/contract-request-to-signature`: drafting is used again for the final draft after negotiation (stage 5) and before the signature check (stage 6). Add `contract-negotiation-support` `precedes` `contract-drafting` (final draft) (applied: the typed edge; the journey's stage uses were not changed because no stage is named for the final draft) |
| Legal 5 | Product Team | `pt:journey/lead-to-signed-contract`: add a first draft, using `bss:capability/contract-drafting`, before negotiation at stage 3 (applied) |
| Legal 5 | Business Support | `bss:journey/contract-request-to-signature`, stage 4: check whether purchase-requirements definition is used there. If it is, remove it, because requirements come only with the team's request (not checked in this pass) (applied: checked, `bss:capability/purchase-requirements-definition` is not used at stage 4, so nothing to remove) |
| Legal 7 | Business Support | `bss:capability/contract-obligation-advice` `triggers` work in `mgmt:subdomain/disputes-claims` (the claim intake capability) when a question becomes a dispute. Review stage 2 of `mgmt:journey/customer-dispute-claim` and `mgmt:journey/supplier-or-third-party-claim` (applied: to `mgmt:capability/lawsuit-and-claim-intake`, the only claim intake capability of `mgmt:subdomain/disputes-claims`; the two management journeys are not in this graph) |
| Legal 8 | Business Support | `bss:journey/contract-renewal-renegotiation-termination`, stage 2: use `bss:capability/contract-obligation-advice` for customer renewals and remove the gap. Widen the capability's description to customer renewals (applied) |
| Legal 9, 11 | Business Support | Widen the description of `bss:capability/contract-ending-and-transfer-support` to a single team vendor's exit and to customer non-renewal. Hand the data-return obligations to the capability that recovers vendor data (still to be identified) (applied) |
| Legal 14 | Business Support | `bss:capability/legal-obligation-tracking` `triggers` `mgmt:capability/obligations-register-publication`. Rewrite its description: no obligations view of its own, and the register is the single source (applied) |
| Legal 14 | Business Support | Re-route the edge from `legal-obligation-tracking` to `bss:capability/privacy-requirements-publication` so that it runs through the Compliance register (applied) |
| Legal 16 | Business Support | `bss:capability/ip-recording`: the IP record is the one record, kept in Intellectual property support, for `mgmt:subdomain/product-portfolio-management`. Check the `relates_to` reason (applied: checked, the `relates_to` reason "ownership of Durion's intellectual property" still fits) |
| Legal 17; People Enablement 17 | Business Support | `bss:capability/outside-counsel-engagement` `relates_to` `bss:capability/team-capacity-planning`: outside counsel never stands in for capacity (applied) |
| Data Management & Security 13 | Business Support | `bss:journey/legal-hold`, stage 6: the Legal hold requester asks to lift only its own holds. Consider an edge from `legal-hold-requests` to `legal-hold-handling` for the request to lift (not applied: asks to consider an edge; no exact change named) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Legal 2 | Business Support | `bss.not-ready.required-signature-result-not-on-record` (proposed) | A contract is not routed for signature while a required result, such as a security or privacy assessment, is missing from the record (applied) |
| Legal 4, 14 | Business Support | `bss.not-ready.regulatory-template-awaiting-law-assessment` (proposed) | A template that carries regulatory terms is held until the law change has been assessed (applied) |
| Legal 7 | Business Support | `bss.declined.obligation-question-turned-dispute` (proposed; replaces `bss.undecided.obligation-question-turned-dispute`) | The question has become a dispute and passes whole to Disputes & claims (applied) |
| Legal 13 | Business Support | `bss.not-permitted.departure-from-binding-off-boarding-part` (proposed; replaces `bss.undecided.departure-from-off-boarding-process`) | A team departs from a binding part of the off-boarding process (a legal, privacy or security obligation). A departure from any other part is allowed and its reason is recorded (applied) |
| Legal 17 | Business Support | `bss.declined.outside-counsel-as-capacity-stand-in` (proposed; replaces `bss.undecided.outside-counsel-as-capacity-remedy`) | Outside counsel is asked to stand in for missing team capacity (applied) |
| Data Management & Security 13 | Business Support | `bss.not-permitted.lifting-hold-placed-by-another-requester` (proposed; replaces the `bss.undecided` code of the same slug) | Only the requester that placed a hold may ask for it to be lifted (applied) |
| Legal 1 | Business Support | Retire `bss.undecided.delegated-signature-authority-holder` | Decided: a Contract support role on Governance's list signs within the limit (not applied: `bss.undecided.delegated-signature-authority-holder`: still used in competency-questions.md) |
| Legal 9, 11 | Business Support | Retire `bss.undecided.contract-ending-outside-product-ending` | Decided: endings outside a product ending are supported (not applied: `bss.undecided.contract-ending-outside-product-ending`: still used in review notes) |
| Legal 6, 14 | Business Support | Retire `bss.undecided.required-legal-training` | Decided: training is required only where the law requires it, and Compliance publishes it (applied) |
| Legal 14 | Management | Retire `mgmt.undecided.register-and-advisory-view-differ` | Decided: the register is the single source, and there is no advisory view (not applied: still used outside errors.md, so kept: undecided.register-and-advisory-view-differ) |
| Legal 16 | Management | Retire `mgmt.undecided.ip-record-holder` | Decided: the record is kept in Intellectual property support (not applied: still used outside errors.md, so kept: undecided.ip-record-holder) |
| Legal 14 | Business Support | Rename `bss.not-ready.obligation-view-change-not-approved` to drop "view" (for example `bss.not-ready.obligation-change-not-approved`). Operation ids in `tools/operations/legal-obligation-tracking.yaml` that still say "view" would follow | There is no Legal obligations view any more. Not renamed in this pass, because errors.md may not be edited (not applied: `bss.not-ready.obligation-view-change-not-approved`: the row gives only an example name ("for example"), not an exact code; renamed in no file; `bss.not-ready.obligation-change-not-approved`: not defined) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Legal 1 | Sales & customer contracts (Product Team) | Contract support | A contract for the signature-limit check, and signature within the limit | Service (customer–supplier) (applied: business-support) (applied: product-team) |
| Legal 1 | Purchasing & outside services (Product Team) | Contract support | A vendor contract for the signature-limit check, and signature within the limit | Service (customer–supplier) (applied: business-support) (applied: product-team) |
| Legal 1 | Governance (Management Team) | Contract support | The list of signatories within the delegated limits | Published constraint (applied: business-support) (applied: management, already present) |
| Legal 1 | Contract support | Governance (Management Team) | A sale's terminations and assignments, sent straight to Management Team signature | Service (applied: business-support) (applied: management, already present) |
| Legal 7 | Contract support | Disputes & claims (Management Team) | An obligation question that became a dispute, passed whole | Published message (applied: business-support) (applied: management, already present) |
| Legal 8 | Contract support | Customer success & accounts (Product Team) | Widen the existing row to cover advice on customer renewals | Service (applied: business-support) (applied: product-team) |
| Legal 11 | Purchasing & outside services (Product Team) | Contract support | A request for support with a single team vendor's exit | Service (applied: business-support) (applied: product-team) |
| Legal 11 | Contract support | Open (the subdomain that recovers vendor data) | The data-return obligations of an ending vendor contract | Published message (not applied: business-support, the receiving subdomain is open) |
| Legal 14 | Regulatory & compliance advisory | Compliance (Management Team) | Changes in the law, passed for the obligations register | Published message (applied: business-support) (applied: management, already present) |
| Legal 14 | Compliance (Management Team) | Regulatory & compliance advisory | The obligations register, the single source, read for the template assessment and training | Published constraint (applied: business-support) (applied: management, already present) |
| Legal 16 | Intellectual property support | Product portfolio management (Management Team) | Durion's IP record, kept for it | Service (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| Legal 14 | Business Support | The context-map row from Regulatory & compliance advisory to Privacy & data protection, "Legal requirements", now states an old position: the requirements run through the Compliance register (not applied: the text is in context-map.md, not in the domain map; left to the context-map cartographer) |
| Legal 1 | Management | The Management policy wording "A team signs within its limit" now states an old position: within the limit, a Contract support role on Governance's list of signatories signs (not applied: the wording is in a Management catalog policy, not in the domain map) |
| Legal 13 | Product Team | The Product Team off-boarding contract's wording "and no other" (the team runs the process and no other) needs checking against the binding parts the decision sets (not applied: the domain map does not hold that wording (it is in the contract)) |
| Legal 16 | Management | The mode reason on the Management IP capability names an undecided record holder. Closed: the record is kept in Intellectual property support (not applied: not domain-map text; the graph's mode reason on `ip-ownership-and-assignment-approval` already names no undecided record holder) |
| Legal 1, 2 | Business Support | The open question on which subdomain holds the delegated authority within the limits (journey `contract-request-to-signature`, stage 7 gap) is closed (applied: the sentence on the holder of the delegated authority is removed from the stage 7 gap) |
| Legal 8 | Business Support | The gap "No Business Support capability advises on customer renewals" (`contract-renewal-renegotiation-termination`, stage 2) is closed (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Legal 13 | pt-customer-experience | Product Team catalog, customer off-boarding contract (`pt:catalog/contract/customer-off-boarding`) | The binding parts as constraints, the recorded departure reason, and non-renewal routed to off-boarding |
| Legal 16 | mgmt-strategy-governance | Management catalog, IP ownership and assignment approval entry, contract and tool design | Remove `mgmt.undecided.ip-record-holder`, and read the record from Intellectual property support |
| Legal 1 | mgmt-strategy-governance | Management signing-authority register entry, contract and tool design | Publish the list of signatories that Contract support reads. A sale's terminations and assignments come straight to the Management Team |
| Legal 14 | mgmt-risk-compliance | Management catalog, Compliance-to-Regulatory & compliance advisory legal obligations contract; obligations register publication entry, contract and tool design | The register is the single source. Remove `mgmt.undecided.register-and-advisory-view-differ`. Changes in the law arrive from Legal |
| Legal 6, 14 | mgmt-risk-compliance | Management catalog, policy on mandatory cross-team changes declared in Shared services management | Says Shared services management, while the decision says Compliance (see Open points) |
| Legal 15 | mgmt-risk-compliance | Management catalog, trade classification record | Compliance records a team member's classification of the product and programme version as given |
| People Enablement 17; Legal 17 | mgmt-risk-compliance | Management catalog, disputes and outside counsel files | One outside counsel relationship |
| Legal 7 | mgmt-risk-compliance | Management catalog, claim intake capability and journeys `customer-dispute-claim` and `supplier-or-third-party-claim` | Receive a dispute that grew out of an obligation question, passed whole |
| Legal 14 | bss-data-management-security | Business Support catalog, privacy requirements publication, and the privacy side of the legal-requirements contract | Requirements arrive through the Compliance register, not straight from Legal |
| Legal 3 | bss-data-management-security | Business Support catalog, vendor security assessment files, for example `bss.undecided.vendor-assessment-required-before-signature` | Owned by Data Management & Security. Signature routing checks only that the result is on record |
| Legal 1, 9, 10 | pt-go-to-market | Product Team catalog, contract signature routing, sales contract files | Call the one check in Contract support. Customer non-renewal notice is given only where the contract requires it |
| Legal 10, 11 | pt-finance | Product Team catalog, team vendor management and vendor exit files | A single team vendor's exit, with Contract support's help and data-return obligations |
| Legal 12 | pt product evolution agent (Product Team) | Product Team catalog, product retirement execution | Retirement completion sits on its side |
| Legal 6; Procurement Advisory 6 | Technical Team agents (shipped component inventory; open-source licence records) | Technical catalog, shipped component inventory | Licence records are read from it. Licence advice is never a precondition |
| Legal 18, 20 | Owning agents named in the decision rows | Their own catalog files | No Legal file changes. Carried by the owning domains |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| Legal 1 | There is no capability or operation for the human signing step within the limit: signature routing is deterministic and checks and routes only |
| Legal 2 | The list of required results for each contract type is not recorded, so the check cannot name them |
| Legal 11 | Which capability, and which subdomain, recovers a vendor's data is not identified. The data-return output goes to "open" |
| Legal 13 | Where a team records the reason it departs from a non-binding part of the off-boarding process is not stated |
| Data Management & Security 13 | What counts as an urgent hold, and who in the Legal domain judges it, is not decided |
| Legal 7 | The role at stage 6 of lawsuit defence is a role question, parked for the Management domain map |
| Legal 6, 14 | Conflict between files: the decision says Compliance publishes mandatory changes, while the Management policy on mandatory cross-team changes says Shared services management. Left open for the steward. The specification follows the decision, and its header notes the conflict |
| Legal 3, 10, 12, 18, 20 | These decisions change no file Legal owns. They are listed under Other domains' files |
| All | No shell was available, so `validate_catalog.py` and `validate_tools.py` were not run. Codes, preconditions, guarantees, sources and links were checked by reading the scripts' rules and the files. New codes are written as "Code needed" so that no undefined code is cited |

## Pass 2: rows from other domains

Paths are relative to `ontologies/business-support/`. No shell was available, so the validators were not run; the edits were checked by hand against their rules (sources, guarantee numbers, codes cited). Rows marked "already carried" were found in the files from an earlier run and left as they are. The rows were not marked "(applied)" in the other agents' notes, because those are not this domain's files.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-data-management-security | DMS 12 | knowledge-catalog/{capabilities,specifications,contracts}/contract-drafting.* | Already carried: recommended security and privacy terms reach drafting; the team adopts them |
| bss-data-management-security | DMS 13 | knowledge-catalog/{capabilities,specifications,contracts}/legal-hold-requests.*; tools/operations/legal-hold-requests.yaml | Already carried in pass 1 (own holds only; urgent hold; undecided code settled) |
| bss-data-management-security | DMS 15 | knowledge-catalog/{capabilities,specifications,contracts}/off-boarding-process-development.* | Already carried: data rules and privacy check reach Automation & agent tooling inside the process; only the data steps wait for approved rules (guarantees 11 and 12) |
| bss-marketing-analytics-enablement | Marketing & Analytics Enablement 15 | compliant-path-design files | Already carried: referral from method help, alternatives to the asking subdomain, no-path case (guarantees 7 and 8) |
| bss-marketing-analytics-enablement | Marketing & Analytics Enablement 2 | legal-constraint-explanation files | Already carried: confirmation of new or changed constraints on request; confirming is not approving |
| bss-people-enablement | People Enablement 3 | legal-constraint-explanation files | Already carried in text (on request only; nothing waits for it). The three `precedes` edges are a graph change, not this domain's file: not applied here |
| bss-procurement-advisory | Procurement Advisory 8 | contract-drafting entry and contract | Already carried: exit and data-return terms drafted at stage 4 of vendor dependency preparation (entry line on Procurement Advisory 8; contract guarantee) |
| bss-procurement-advisory | Procurement Advisory 10 | contracts/contract-obligation-advice.md | Already carried: conditional input of the incident summary |
| bss-procurement-advisory; tech-architecture-standards | Procurement Advisory 6; Architecture & Standards 7 and 8 | capabilities, specifications, contracts and tools/operations of licence-clearance-recording | Applied: exception and sources; the contract's open question 1 and the entry's open question 2 closed; guarantee 6 and a scenario (two records, this one made on receipt and authoritative on the licence, the Technical Team's linked by component); `bss.undecided.authoritative-licence-clearance-record` removed from the contract's errors and the record operation (guarantee 6 added there; the code is left in `errors.md` for stage B to retire if unused); open notes updated. The `precedes` edge to `tech:capability/licence-clearance-record-keeping` and removing component intake from stage 1 of `bss:journey/open-source-licence-clearance` are graph changes, not applied here |
| bss-service-management | Service Management 1 and 2 | outside-counsel-engagement files; tools/operations/outside-counsel-engagement.yaml | Already carried: purchase from Business Support's own budget; the owning role starts the engagement; a firm that does not deliver returns the matter to the choice of remedy |
| bss-service-management | Service Management 7 | signature-routing files | Already carried: the one limit check, routing is not an approval (guarantee 9) |
| pt-finance | Finance 12, 17 | signature-routing files | Already carried: the signature outcome of a Product Team's vendor contract returns to Outside service contracting (guarantee 10) |
| pt-go-to-market | Go-to-Market 1 | signature-routing files | Not applied: the row says signature routing only checks the draft and returns it, and does not route within-limit signatures; Legal 1 (Business Support, 7 December 2026) says the one check sits in signature routing and a Contract support role on Governance's list signs within the limit. The two decisions conflict, so neither the entry nor the contract was changed. For the steward (see Open points) |
| bss-team-management | TM2 | legal-constraint-explanation files | Already carried: asked only when the screening role is unsure |
| bss-team-management | TM17 to TM20 (Team Management other 19) | ip-recording, licence-clearance-recording, legal-obligation-tracking, signature-routing | Carried through the Legal 16, Legal 14, Legal 1 and Procurement Advisory 6 changes above and in pass 1 (one authoritative register or check per fact). The outside-accounts and usage-report parts name no Legal file |
| mgmt-risk-compliance | Risk & Compliance 12 | contract-drafting entry and contract | Already carried: drafting requires the party's screening result |
| mgmt-risk-compliance | Risk & Compliance 15 | dispute-case-support entry, specification and contract | Already carried: once counsel is instructed, Legal supplies history and earlier advice, not the case analysis; the first reading runs beside intake |
| mgmt-shared-operations | Shared Operations 6 | signature-routing entry and contract | Applied in part: for the Management Team's own purchases the vendor security, privacy and sanctions checks run during vendor assessment and are conditions of signature, so their results are on record before routing (entry exception, contract guarantee 11, sources). Supplier risk, which the decision also names as a condition, is not in Legal 2's list, so it is left open (contract open question 10). No scenario, because the specification covers a team's contract. Needs agreement noted for `bss-data-management-security` and `bss-procurement-advisory`, which applied it in their own files |
| mgmt-strategy-governance | SG13 | ip-registration-preparation files | Already carried in pass 1: registrations approved in Product portfolio management on Legal's advice, a decline recorded, a filing waits for an executed assignment |
| mgmt-strategy-governance | SG13 | ip-recording files | Not applied: the row says Product portfolio management keeps the IP register and Business Support's record becomes an input to it, which would make two records; Legal 16 says Durion's IP record is one record kept in Intellectual property support and no second register is kept (guarantee 9). For the steward (see Open points) |
| pt-product-evolution | PE 12 (Product Evolution 12) | contract-ending-and-transfer-support entry, specification and contract | Applied: a retirement ends a contract only on a prepared, approved and signed notice; what is prepared here reaches Product retirement execution only after signature (entry exception, contract guarantee 9, one scenario, sources). The "hold counts as complete" half was already carried (entry exception, Legal 12) |
| pt-product-ontology | PO 15 | ip-recording files | Already carried: recording by notice after the inventory, updated when the origin changes, reuse authorized by the governing team (guarantees 10 and 11) |
| tech-knowledge-engineering | KE (line naming `bss-legal` in its pass 2 section) | none | No row addressed to this domain: it records that licence and decision records still need agreement from `bss-legal`, covered by the licence-clearance-recording change above |

### Open points from pass 2

| Decision | Why it could not be carried through |
| --- | --- |
| Go-to-Market 1; Legal 1 | Conflict between two recorded decisions on who signs within the delegated limit for a customer contract: Product Team (Sales & customer contracts signs; Business Support's signature routing only checks and returns) and Business Support (a Contract support role on Governance's list signs; one check, in signature routing). Would change a capability's owner (the within-limit signing step). Left for the steward |
| Strategy & Governance 13; Legal 16 | Conflict on where the IP register sits: Product portfolio management keeps it (Management) or Intellectual property support keeps the one record (Legal 16, no second register). Would change a capability's owner. Left for the steward |
| Shared Operations 6; Legal 2 | Whether supplier risk is a condition of signature: Management says yes, Legal 2 does not list it. Left for the steward |
| Procurement Advisory 6; Architecture & Standards 7 and 8 | The route by which the Technical Team's record points to the clearance record has no context-map row |
