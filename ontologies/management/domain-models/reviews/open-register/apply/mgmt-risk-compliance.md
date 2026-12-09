---
id: mgmt:domain-model/review/open-register/apply/mgmt-risk-compliance
status: draft
owner: Management Team (Risk & Compliance)
---

# Open register apply notes: Risk & Compliance (`mgmt-risk-compliance`)

Items carried: from `FINAL-SET.md` those whose final answer names this agent first, or that change a file of Enterprise risk, Compliance or Disputes & claims (mgmt-056, 061, 065, 066, 071, 080, 087, 089, 099, pt-023, pt-029, pt-038, tech-068, mgmt-068, bss-048); and the W rows naming this agent first (mgmt-033, 034, 041, 047, 051). Paths are under `ontologies/management/` unless stated. Every changed entry, specification and contract carries the source line `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` and keeps `status: draft`. P, R and E points (mgmt-102, mgmt-103, mgmt-112, and the evidence point under pt-023) are not answered. No shell was available, so no check was run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-089 | knowledge-catalog/capabilities/obligations-register-publication.md | The register is the single source for a condition of employment the law requires; Talent acquisition cites the entry and does not restate the legal text; a condition Durion sets itself is published in Talent acquisition alone. Open question 8 closed. |
| mgmt-089 | knowledge-catalog/contracts/obligations-register-publication.md | Output row and guarantee 10 added; open question 6 closed. |
| mgmt-089 | knowledge-catalog/specifications/obligations-register-publication.feature | Scenario "A condition of employment required by law is held once, in the register" added. |
| mgmt-080 | knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md | Owner section: owned by `mgmt:subdomain/enterprise-risk`; Organizational well-being, Compliance and Business Support's pattern sharing are bound, not owners. |
| mgmt-051 | knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md | The supplier-checks open question is closed by Risk & Compliance 12 and Shared Operations 6; the code is no longer named in the file. |
| pt-023 | knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md | Fixed message to a blocked prospect stated; Compliance approves the wording once with Legal advising; what may be disclosed stays an evidence point. |
| pt-023 | knowledge-catalog/capabilities/sanctions-and-export-screening.md | Open question 2 states the fixed message; only the vendor obligation stays open. |
| pt-023 | knowledge-catalog/contracts/sanctions-and-export-screening.md | Guarantee 9 added; open question 2 updated. |
| pt-023 | knowledge-catalog/specifications/sanctions-and-export-screening.feature | Scenario "A blocked prospect is given one fixed message" added. |
| mgmt-087 | knowledge-catalog/capabilities/emergency-declaration-and-coordination.md | When an emergency touches both domains each founder role decides its part and they decide the shared part together, or the board does if they cannot agree in time; Governance tells the board at once; open questions 1 and the "not settled" list updated. |
| mgmt-087 | knowledge-catalog/contracts/emergency-declaration-and-coordination.md | Guarantee 11 added; input row updated; the undecided declaring-authority row replaced by `mgmt.not-permitted.emergency-binding-decision-not-by-founder-role`, `mgmt.declined.emergency-already-open` and `mgmt.not-found.declared-emergency-not-found`; open questions 1, 3 and 9 updated. |
| mgmt-087 | knowledge-catalog/specifications/emergency-declaration-and-coordination.feature | Two scenarios added (decided part by part with the shared part together; shared part to the board); header "not covered" list corrected. |
| mgmt-087, mgmt-041 | tools/operations/emergency-declaration-and-coordination.yaml | `mgmt.undecided.emergency-declaring-authority` removed from three operations; the founder-role refusal added to `record-binding-decision` (guarantee 11); `mgmt.declined.emergency-already-open` added to `record-emergency-declaration`. |
| mgmt-041 | tools/operations/emergency-declaration-and-coordination.yaml | Operations `record-joined-referral` (guarantee 10) and `record-emergency-closure` (guarantee 9) added (Risk & Compliance 2 and 1). |
| mgmt-047 | knowledge-catalog/contracts/enterprise-risk-to-brand-corporate-communications-declared-emergencies.md | Closure is exposed when Enterprise risk closes the emergency; the closure row's undecided code replaced by `mgmt.not-ready.emergency-not-declared`; open question 1 closed; code no longer named. |
| mgmt-041 | tools/operations/government-inquiry-response.yaml | Operations `request-legal-hold-widening`, `request-legal-hold-release` (guarantees 8, 14) and `request-inquiry-counsel` (guarantee 10) added (Risk & Compliance 10, 14); open notes and open questions updated. |
| mgmt-041 | knowledge-catalog/contracts/government-inquiry-response.md | Open questions 2 and 4 point to the three new operations. |
| mgmt-041 | tools/operations/dispute-settlement-and-resolution.yaml | Operations `hand-over-above-limit-settlement` (guarantee 6) and `request-service-credit-decision` (guarantee 7) added (Risk & Compliance 13); open note updated. |
| mgmt-041 | knowledge-catalog/contracts/dispute-settlement-and-resolution.md | Open question 9 states the two operations and the two codes. |
| mgmt-066 | knowledge-catalog/capabilities/risk-appetite-reporting.md | The appetite is set by `mgmt:capability/risk-appetite-setting` (Governance) and approved by the board; this capability `requires` it and stays a report only; open question 1 decided in part. |
| mgmt-066 | knowledge-catalog/contracts/risk-appetite-reporting.md | Input row, precondition 1, a `requires` row in Related capabilities and open question 1 updated. |
| mgmt-066, mgmt-071 | knowledge-catalog/specifications/risk-appetite-reporting.feature | Scenario "The appetite reported against is the one the board has approved" added. |
| mgmt-071 | knowledge-catalog/capabilities/risk-appetite-reporting.md; contracts/risk-appetite-reporting.md | The appetite crossing to Procurement (context-map row 102) is the one Governance set and the board approved, applied in Enterprise risk's assessment; Enterprise risk does not originate it. |
| mgmt-061 | knowledge-catalog/capabilities/enterprise-risk-register.md; contracts/enterprise-risk-register.md | At stage 1 the Product Team's use is Team risk reporting only; Financial risk reporting stays an input to the team report. |
| mgmt-068 | knowledge-catalog/capabilities/enterprise-risk-register.md; contracts/enterprise-risk-register.md | No register of exceptions here: it is the record kept by Standards' exception and non-conformance handling; this register holds only the risk entry each exception creates. |
| pt-029 | knowledge-catalog/capabilities/enterprise-risk-register.md; contracts/enterprise-risk-register.md; specifications/enterprise-risk-register.feature; tools/operations/enterprise-risk-register.yaml | Delivery risk and AI-agent risk join the Product Team's report as periodic inputs; events keep their own route; the content list is policy content (mgmt-103) and is not fixed. One scenario added. |
| tech-068 | knowledge-catalog/capabilities/enterprise-risk-register.md; contracts/enterprise-risk-register.md; specifications/enterprise-risk-register.feature; tools/operations/enterprise-risk-register.yaml | The Technical Team agrees its risk report by consensus before sending it, one approved report per cycle. One scenario added. |
| pt-038 | tools/operations/enterprise-risk-register.yaml | Realization note: Team risk reporting proposed as use of this one application (build in the team register if not bought) with the five conditions; the product, price and vendor are for `build-or-buy-evaluation`; stays a proposal. |
| mgmt-056 | knowledge-catalog/capabilities/outside-counsel-instruction.md | Not widened: kept for disputes and government inquiries only; financing counsel is `mgmt:capability/financing-counsel-instruction` in Capital planning. |
| mgmt-065 | knowledge-catalog/capabilities/controller-fraud-outside-investigation.md (new) | Entry for the new candidate capability. |
| mgmt-065 | knowledge-catalog/specifications/controller-fraud-outside-investigation.feature (new) | 6 scenarios. |
| mgmt-065 | knowledge-catalog/contracts/controller-fraud-outside-investigation.md (new) | Capability contract: 5 inputs, 4 outputs, 4 preconditions, 8 guarantees. |
| mgmt-065 | tools/operations/controller-fraud-outside-investigation.yaml (new) | Tool design: 5 operations (human-only, no AI agent, provider third-party). |
| mgmt-065 | knowledge-catalog/capabilities/fraud-prevention-strategy.md | Open question 9 closed: the new capability runs the investigation under Compliance. |
| bss-048 | none | Already done: `mgmt:capability/government-inquiry-response` and `mgmt:capability/lawsuit-and-claim-intake` each already `triggers` `bss:capability/legal-hold-handling`, and contract guarantee 14 states the lift rule. |
| mgmt-099 | none (rule applied in the error-code rows below) | The rule: a code is retired when no contract or tool design uses it; mentions in competency questions and review notes do not block. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| mgmt-065 | Management | Add node `mgmt:capability/controller-fraud-outside-investigation`, type `Capability`, label "Outside investigation of fraud implicating the Financial controller", description "Has fraud that implicates the Financial controller investigated by an outside investigator, instructed by Compliance, and the findings recorded and handed to those who must act.", `props.status: candidate`, `props.basis: proposal`, `props.mode: human-only`, `props.provider: third-party` (the outside investigator, engaged through Corporate purchasing; the answer names third-party, which takes the place of the default in-house), `props.mode_reason: "Who is investigated and whether the investigator is independent are matters of trust and judgement a person in Compliance decides; no AI agent instructs the investigator or records the findings."`, `sources: ["mgmt:catalog/capability/controller-fraud-outside-investigation", "mgmt:catalog/contract/controller-fraud-outside-investigation"]`. |
| mgmt-065 | Management | Add edge `mgmt:capability/controller-fraud-outside-investigation` `part_of` `mgmt:subdomain/compliance`. |
| mgmt-065 | Management | Add edge `mgmt:capability/controller-fraud-outside-investigation` `owned_by` `mgmt:role/compliance-officer`. |
| mgmt-065 | Management | Add edge `mgmt:capability/controller-fraud-outside-investigation` `requires` `mgmt:capability/corporate-purchasing` (basis: contract guarantee 2, the investigator is engaged before it is instructed). |
| mgmt-065 | Management | Add edge `mgmt:capability/controller-fraud-outside-investigation` `relates_to` `mgmt:capability/financial-fraud-investigation` (role: "replaces it where the suspected person is the Financial controller"). |
| mgmt-065 | Management | Add edges `relates_to` from the new capability to `mgmt:subdomain/employment-separation` ("handling of the conduct outcome"), `mgmt:subdomain/disputes-claims` ("destination of a loss that becomes a claim") and `mgmt:subdomain/enterprise-risk` ("destination of the loss for risk reporting and insurance"). |
| mgmt-065 | Management | In `mgmt:journey/suspected-financial-fraud` add edge `mgmt:journey/suspected-financial-fraud` `uses` `mgmt:capability/controller-fraud-outside-investigation` with `props.stage: 4` and `props.branch: "the suspected person is the Financial controller"`; in that branch the capability replaces `mgmt:capability/financial-fraud-investigation` at stage 4. |
| mgmt-065 | Management | In `mgmt:journey/suspected-financial-fraud`, stages 4 to 6: record in the stage text or `gap` that, in the branch for the Financial controller, `mgmt:role/financial-controller` is removed from the roles and `mgmt:role/compliance-officer` takes them (stage 4 roles: compliance-officer; stage 5: compliance-officer, employment-and-separation-officer, disputes-and-claims-coordinator, enterprise-risk-officer; stage 6: compliance-officer). No new edge or property type is proposed; if the validator allows no `props.branch`, state the branch in the stage `gap` text instead. |
| mgmt-061 | Management | Remove edge `mgmt:journey/enterprise-risk-reporting-cycle` `uses` `pt:capability/financial-risk-reporting` (`props.stage: 1`); keep `uses` `pt:capability/team-risk-reporting` at stage 1. |
| mgmt-089 | Management | Add edge `mgmt:capability/conditions-of-employment-publication` `relates_to` `mgmt:capability/obligations-register-publication`, role "source of a legally required condition" (owner of the first node: `mgmt-human-resources`). |
| mgmt-066 | Management | Add edge `mgmt:capability/risk-appetite-reporting` `requires` `mgmt:capability/risk-appetite-setting` (the node and the other three edges of mgmt-066 are Governance's: `mgmt-strategy-governance`). |
| mgmt-065 | Management | The new capability appears in no other journey. Add the capability id to `mgmt:domain/risk-compliance` `relates_to` only if the graph's convention for new Compliance capabilities requires it (none other does: capabilities are `part_of` their subdomain). |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt-065 | Management | `mgmt.not-permitted.controller-fraud-investigated-in-finance` | An investigation of fraud that implicates the Financial controller is begun in Accounting & financial reporting; nothing is investigated there and the suspicion goes to Compliance by name. Used by `controller-fraud-outside-investigation` (contract, `hand-over-engagement-request`). |
| mgmt-065 | Management | `mgmt.not-ready.outside-investigator-not-engaged` | The outside investigator is to be instructed and no engagement is in place through Corporate purchasing; nobody is instructed. |
| mgmt-065 | Management | `mgmt.provider-unavailable.outside-investigator-not-delivering` | The outside investigator does not deliver its findings; the investigation stays open and nothing is concluded. |
| mgmt-065 | Management | `mgmt.not-found.controller-fraud-investigation-not-found` | An outside investigation is asked for and does not exist; nothing is returned. |
| mgmt-099, mgmt-087 | Management | Retire `mgmt.undecided.emergency-declaring-authority` | No contract or tool design uses it now (the emergency contract and operations no longer raise it; only `errors.md`, `competency-questions.md` and review notes mention it). Keep the row marked retired, citing mgmt-087 and mgmt-099; replacement: `mgmt.not-permitted.emergency-binding-decision-not-by-founder-role` for a decision by the wrong role (the both-domains case is now a rule, not a refusal). The competency question that cites it is flagged for retest. |
| mgmt-099, mgmt-051 | Management | Retire `mgmt.undecided.supplier-checks-before-choice` | No contract or tool design uses it now (the trade-compliance policy no longer names it; only `errors.md`, `competency-questions.md` and review notes mention it). Mark retired citing mgmt-051 and mgmt-099; replacement: `mgmt.not-ready.screening-match-not-decided`. Flag the competency question for retest. |
| mgmt-099, mgmt-047 | Management | Keep `mgmt.undecided.emergency-closure` defined, for now | The Management contracts no longer use it, but the Business Support, Product Team and Technical Team files listed under Other domains' files still use it. Retire it, marking it retired with the replacement "closing is decided: Enterprise risk closes (mgmt-047, Risk & Compliance 1); no replacement code", once those files stop using it. |
| mgmt-087 | Management | `mgmt.undecided.emergency-binding-decision-scope` (unchanged) | Still open (what a binding decision may cover); named for completeness. |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| mgmt-033 | Management, Compliance | External legal counsel (external party) | Reword the link (table and diagram label) to advice only: counsel for disputes and inquiries is instructed from Disputes & claims (Risk & Compliance 14; conflict 26) | anti-corruption layer (reword, no new link) |
| mgmt-034 | Management, Project management (Product Team side already drawn; Management row names the sender "Team Management") | Management, Enterprise risk | Team's one approved risk report: change the sender on the Management row (table and `.dot`) to Project management, keeping the link itself | customer/supplier (reword the sender) |
| mgmt-071 | Management, Enterprise risk | Management, Procurement | Row 102 stays two-way; reword it so the appetite crossing is the one Governance has set and the board has approved, applied in Enterprise risk's assessment, with the accepted assessment going back; Enterprise risk does not originate the appetite | customer/supplier (reword row 102) |
| mgmt-065 | Management, Accounting & financial reporting | Management, Compliance | Named hand-over of a suspicion that implicates the Financial controller (Finance & Investor Relations 9); check whether the row exists; add it if absent (same team, between domains) | customer/supplier |
| mgmt-065 | Management, Compliance | Management, Employment & separation | Findings of an outside investigation, for any conduct outcome. Not drawn today; named so the cartographer can check whether an existing "Compliance and Human Resources" row carries it | customer/supplier (not applied unless the cartographer finds no existing row) |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt-087 | Management | Open question 6 (who decides when both the CEO's and the CTO's domains are touched) closed: each decides the part in their own domain, they decide the shared part together by consensus, the board if they cannot agree in time; Governance tells the board at once. Which role in Enterprise risk declares stays open (question 7, a role question). |
| mgmt-089 | Management | Open question 8, first bullet (how Compliance's register and the published conditions of employment relate) closed: the register is the single source of a legally required condition; the published condition cites it. |
| mgmt-099 | Management | Add the vocabulary rule as an open point of the domain map: an error code is retired when no contract or tool design uses it; mentions in competency questions and review notes do not block; a retired code keeps its row, marked retired, with the deciding record and the replacement; the competency question that cites it is flagged for retest. |
| mgmt-065 | Management | The Compliance row's description of fraud implicating the Financial controller (steward survey Risk & Compliance 15) may name the capability `mgmt:capability/controller-fraud-outside-investigation`. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-065 | `mgmt-finance-investor-relations` | knowledge-catalog/capabilities/financial-fraud-investigation.md; contracts/financial-fraud-investigation.md; tools/operations/financial-fraud-investigation.yaml | In the branch where the suspected person is the Financial controller the investigation is not run here: it is `controller-fraud-outside-investigation` in Compliance (replace "Code to be added" in the contract's error row with `mgmt.not-permitted.controller-fraud-investigated-in-finance`). |
| mgmt-065 | `mgmt-shared-operations` | knowledge-catalog/capabilities/corporate-purchasing.md; contracts/corporate-purchasing.md | Corporate purchasing is the engagement route for the outside investigator (Procurement's Suppliers row); needs agreement from `mgmt-shared-operations`. |
| mgmt-066 | `mgmt-strategy-governance` | knowledge-catalog/capabilities/risk-appetite-setting.md (and its specification, contract, tool design) | The capability this agent's files now name must exist: drafts the appetite from Enterprise risk's input, submits for board approval; `delegated-limit-setting` and `risk-appetite-reporting` `require` it. |
| mgmt-089 | `mgmt-human-resources` | knowledge-catalog/capabilities/conditions-of-employment-publication.md (and contract) | Publish a legally required condition citing its register entry without restating the legal text; the edge named under Graph changes needed. |
| mgmt-068 | `mgmt-shared-operations` | knowledge-catalog/capabilities/standards-exception-and-non-conformance-handling.md | The exceptions register is the record this capability keeps; Enterprise risk holds only the risk entry each exception creates. |
| pt-029, pt-038 | `pt-management` | `pt:capability/team-risk-reporting` entry, contract, tool design (ontologies/product-team/) | Delivery risk and AI-agent risk join the report as periodic inputs; realization stays a proposal with the five conditions. |
| tech-068 | `tech-team-management`, `tech-*` (technical risk reporting) | ontologies/technical/ (`tech:capability/team-risk-reporting`) | The team agrees its report by consensus before sending it. |
| pt-023 | `pt-go-to-market` | `pt:capability/customer-screening-referral` and Sales & customer contracts entries | One fixed message to a blocked prospect, approved once by Compliance with Legal advising; questions referred to Compliance. |
| mgmt-087 | `mgmt-strategy-governance` | knowledge-catalog/capabilities/board-reporting.md | Governance tells the board at once of an emergency touching both founders' domains. |
| mgmt-099 | `bss-*`, `pt-*`, `tech-*` stewards | business-support/knowledge-catalog/capabilities/security-incident-escalation.md, post-incident-review.md; contracts/security-incident-escalation.md, post-incident-review.md; product-team/knowledge-catalog/contracts/emergency-referral-and-response.md and tools/operations/emergency-referral-and-response.yaml; technical/knowledge-catalog/contracts/emergency-referral-and-response.md and tools/operations/emergency-referral-and-response.yaml | They still use `mgmt.undecided.emergency-closure`; closing is decided (Enterprise risk closes, `record-emergency-closure`). Once they stop using it the code can be retired. |
| mgmt-041 | Management steward | tools/permissions.yaml, tools/access-capabilities.yaml, tools/lexicon.yaml | Run `python3 scripts/generate_tools.py` to assemble the 12 new permissions: `emergency-declaration-and-coordination/record-joined-referral`, `.../record-emergency-closure`; `government-inquiry-response/request-legal-hold-widening`, `.../request-legal-hold-release`, `.../request-inquiry-counsel`; `dispute-settlement-and-resolution/hand-over-above-limit-settlement`, `.../request-service-credit-decision`; and `controller-fraud-outside-investigation/` `hand-over-engagement-request`, `issue-investigator-instruction`, `record-investigation-findings`, `hand-over-investigation-findings`, `read-investigation`. |
| mgmt-099 | Management steward | domain-models/competency-questions.md | Flag for retest the questions that cite `mgmt.undecided.emergency-declaring-authority` and `mgmt.undecided.supplier-checks-before-choice` once the codes are marked retired. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| mgmt-065 | The answer says the branch of the journey "replaces" the investigation at stage 4 and moves roles at stages 4 to 6; the graph has no branch type, so the graph change is written with a proposed `props.branch` and a fallback to stage text. The provider is third-party, as the answer says, not the in-house default of the brief. No Component sourcing proposal exists for the new tool design (realization is `manual`, marked not proposed). What qualifies an investigator, who else reads the findings, whether the route covers others in Accounting & financial reporting, reporting to an authority, preserving records and joining HR's investigation remain open (entry, open questions 1 to 5). |
| mgmt-066 | `mgmt:capability/risk-appetite-setting` is not yet in the graph or the catalog (Governance's); this agent's contracts name it by id. The form in which the appetite is stated and the row by which it reaches Enterprise risk stay open. |
| mgmt-087 | Which role in Enterprise risk declares and closes remains a role question. What a binding decision may cover beyond its duration remains open. Where the review of binding decisions afterwards sits remains open. |
| mgmt-089 | The tool design of `obligations-register-publication` has no operation for the new output (the legally required condition cited by Talent acquisition); the operation set was not widened because no exact operation is named. |
| mgmt-041 | RC 13's approver (the "Disputes and claims lead", mgmt-112, a role question) is not needed: the capability is human-only and the new operations name the candidate coordinator as caller only. The delegated limits and the line for a material matter (mgmt-102) are policy content and stay open. |
| pt-023 | What may be disclosed to a blocked party is an evidence question (E); the wording is not fixed. |
| pt-029, mgmt-103 | What the periodic risk report holds, its cycle and what follows a report that does not come are policy content of Enterprise risk (P); not answered. |
| pt-038 | The realization is a proposal; the Technical Team's Component sourcing decides the product. The key-person flag review by Data Management & Security is theirs. |
| mgmt-033, mgmt-034, mgmt-071 | These are context-map rows; they are listed above for the cartographer and were not edited here. |
| mgmt-099 | `mgmt.undecided.emergency-closure` cannot be retired until Business Support, Product Team and Technical Team files stop using it. |
| All | The validators (`validate_catalog.py`, `validate_tools.py`, `generate_tools.py --check`) could not be run in this pass: no shell was available. Operation preconditions and guarantees were chosen from numbers that exist in the contracts; the new operations need their permissions assembled before the tool check passes. |
