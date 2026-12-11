---
id: mgmt:review/open-register-4-apply-4/bss-data-management-security
status: draft
owner: Business Support Team
---

# Fourth open register, apply step 1: bss-data-management-security

Carried through for the Data Management & Security domain only (Business Support). Sources: `BOARD-ANSWERS.md`, `FINAL-SET.md` (with `ROUND-2-OUTCOME.md` section 6 and `ROUND-3-OUTCOME.md`), and the README's W rows that name this agent. No graph, `errors.md`, context-map table or generated file was edited, except the TODO descriptions in the two assembled tools files, which the brief's W row bss4-011 asks for (edited and marked `described: true`). This agent has no shell, so no script was run. The steward should run `generate_tools.py`, `generate_catalog_index.py` and the eight checks.

## Changed

All paths under `ontologies/business-support/` unless stated.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md` | Point 10 widened to engagement-survey and exit-feedback summaries, plus the merged-line sentence for confidential-service use (C15 left parked). Point 11 gains the conditions under which a copy of a product's application counts as a non-personal artifact. New point 13 (no payment card data: token, last four digits and card type only, where a report needs it) and point 14 (personal data masked before any product material goes to a Technical sandbox or is used for reverse engineering; P-69 stands, pointed to and not restated; no masking method named). Open question 5 settled for card data; open question 6 points to P-21; new open questions 7 (masking method) and 8 (evidence: PCI DSS is the background, not checked). Sources and footnote 11 | mgmt4-047, bss4-057, P-21 (bss4-075), P-19 (bss4-073), C-05, tech4-064 |
| `knowledge-catalog/policies/security-policies-published-once-for-every-team.md` | New points 6 (P-19 card data, same text as privacy point 13) and 7 (a customer's own user accounts at setup are created in the Product Team's Customer environment and data migration under this policy; Identity & access management covers only Durion people's access). Sources and footnote 6 | P-19, pt4-060 |
| `knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md` | Point 2 records P-28 and P-29 as the hold rule applied to particular records; open question 1 settled in part (periods now set, listed in Retention schedule management). Sources | P-18, P-20, P-28, P-29 |
| `knowledge-catalog/capabilities/retention-schedule-management.md` | New Exceptions block "Periods and hold rules The Board set" (fourth register): P-18 unaccepted customer environment (30 days, retry up to 90 in all); P-20 Business Support TMLU record (as P-29); C-03 consent records (material plus 12 months, P-52 follows P-12); P-27 and P-28 (Technical raw feedback: 12 months from collection, a hold pauses deletion); P-29 (a hold overrides disposal of a declined-placement record); P-24 (what retired sandbox records cover). The "Not set" line for the unaccepted environment removed; the P-52 line marks its consent period replaced; open question 12 closed. "Needs evidence" kept where the agents flagged it. Sources | P-18, P-20, P-24, P-27, P-28, P-29, C-03 |
| `knowledge-catalog/capabilities/records-disposal.md` | P-53 line: where the Product Team states it (pt4-059 option A), the disposal record's hold check is against Records management & retention's holds, and P-18's environment uses the same method | pt4-059 (apply note), P-18 |
| `knowledge-catalog/capabilities/legal-hold-handling.md` | Finance-records exception: R-01 (the Compliance officer judges implication and records it in the hold request) and C-06 (the records-to-preserve instruction goes to Records management & retention when the Records manager places the hold). Sources | R-01, C-06 |
| `knowledge-catalog/contracts/legal-hold-handling.md` | New input row "Which records to preserve under a hold on finance records" (from Compliance; no row or operation yet); new guarantee 15 (R-01 and C-06; *Proposed shape*, no scenario); open question 10 updated; new open question 11 (no row, contract or operation names this subdomain as the receiver). Sources | R-01, C-06 |
| `knowledge-catalog/capabilities/access-provisioning.md` | Exceptions: a product's customers' own accounts are not granted here (pt4-060) | pt4-060 |
| `knowledge-catalog/capabilities/privileged-access-register.md` | R-06 recorded: who asks for break-glass access in Business Support and in a Product Team; the register asks for and authorises nothing | R-06 |
| `knowledge-catalog/contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md` | "Shared meaning" table lists the five term ids; "Vendor check" stays open; `vendor` has no definition (Procurement Advisory's) | bss4-064 |
| `knowledge-catalog/contracts/data-protection-impact-checks.md` | New output: the approved result for a recruiting partner as the event `privacy-check-result-approved` (sole trader named by trading name only); open question 1 settled for Recruiting partner sourcing; Related capabilities: the `parallel_with` row now names `vendor-security-requirements` (bss3-021, in the graph), the contract-drafting row is in the graph, the `requires recruiting-partner-search` row is marked "not found in the graph". Sources | bss4-054, bss4-028 |
| `tools/operations/data-protection-impact-checks.yaml` | `approve-privacy-check-result` gains the output to `bss:subdomain/recruiting-partner-sourcing`; new `events:` block emitting `bss:event/data-protection-impact-checks/privacy-check-result-approved` on `bss:catalog/contract/data-protection-impact-checks` (read-only, as bss4-055); open question 1 reworded | bss4-054 |
| `knowledge-catalog/contracts/vendor-security-requirements.md` | Guarantees 13 and 14 name their new scenarios; Related capabilities rows for `vendor-selection-guidance` and `data-protection-impact-checks` changed from "Graph change pending" to "In the graph" | bss4-033, bss4-028 |
| `knowledge-catalog/specifications/vendor-security-requirements.feature` | Three scenarios: self-declaration for a vendor with no personal or restricted data; re-check of a renewal only on change, 24 months or an incident; sign-off by the Security risk architect with the Privacy officer contributing where personal data is involved | bss4-033 (P-13, R-11 of the third register) |
| `knowledge-catalog/contracts/vulnerability-tracking.md` | Input row: the agent-tooling finding's contract named; the MCP generator fault added as an input (event, contract, widened row). Guarantee 11 names its scenarios. Open question 3 settled for the two Technical finding rows. Links: the two Technical contracts relied on. Sources | bss4-028, bss4-031, tech4-052, bss4-033 |
| `knowledge-catalog/specifications/vulnerability-tracking.feature` | Two scenarios for guarantee 11 (a fault that meets a P-14 test is sent once and names no person; a fault the Technical side is unsure about is sent) | bss4-033 |
| `tools/operations/vulnerability-tracking.yaml` | `record-advisory`: new conditional input from `tech:subdomain/mcp-tool-generation`; `events:` now consumes `tech:event/agent-tooling-fault-notification/security-relevant-finding-referred` and `tech:event/generator-fault-notification/security-relevant-finding-referred`, each on its Technical cross-domain contract (both exist now); notes and open question updated | bss4-028, bss4-031, tech4-052 |
| `knowledge-catalog/contracts/security-incident-response.md`, `knowledge-catalog/specifications/security-incident-response.feature` | Two scenarios for guarantee 11 (the team contains at once and tells Security operations, evidence kept; once Security operations takes part, bringing the product back online is the responder's decision, the team uses escalation if it disagrees); guarantee 11 names them | bss4-033 |
| `tools/operations/policy-non-conformance-handling.yaml` | `hand-over-unfollowed-path` `when_not_to_use`: "facilitation and escalation give direction, and the team must still agree" replaced by K-03's rule (the Management Team's decision binds once the team and facilitation have both failed) | K-03 (third register), wording sweep |
| `tools/permissions.yaml` | Descriptions written, `described: true`, for this domain's seven TODO permissions: `breach-notification/approve-breach-notice`, `notify-breach-decision-to-team`, `record-notice-delivery`; `data-catalog-maintenance/approve-catalog-change`; `identity-lifecycle-management/record-agent-identity-suspension`; `policy-non-conformance-handling/record-risk-acceptance`, `hand-over-unfollowed-path` | bss4-011 |
| `tools/access-capabilities.yaml` | Labels and descriptions written, `described: true`, for `bss:access/breach-notification`, `data-catalog-maintenance`, `identity-lifecycle-management`, `policy-non-conformance-handling` | bss4-011 |
| `domain-models/competency-questions.md` | `bss-vendor-failure-03` retested: still partly; gap (3) closed, gaps (1) and (2) stand | bss4-012 |

Checked and not changed: `vendor-security-requirements-guidance.yaml` already consumes `vendor-assessment-result-approved` (bss4-026, this domain's part); the recruiting-partner designs already consume `privacy-check-result-approved` (People Enablement); `finance-system-configuration.yaml` already carries R-01 and C-06 on the Management side.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. **bss4-064.** Five edges from `bss:contract/security-policy-risk-to-purchasing-outside-services-vendor-check`, type `relates_to`, `props.role: "shared-meaning"`, to `bss:term/vendor-security-requirements`, `bss:term/vendor-assessment-result`, `bss:term/vendor-s-evidence`, `bss:term/vendor` and `bss:term/advice-as-opposed-to-approval`. Not to `bss:term/vendor-check-result`.
2. **Duplicate edge.** `bss:capability/vendor-security-requirements` `parallel_with` `bss:capability/data-protection-impact-checks` is drawn in both directions (lines about 28003 and 28009, same basis and note). `parallel_with` is symmetric; keep one (bss3-021 asked for one). Work, not a decision.
3. **Missing edge, not added.** The data-protection-impact-checks contract reports `data-protection-impact-checks` `requires` `recruiting-partner-search` (precondition 3); the graph has no such edge. Either the steward adds it from the contract, or the contract row is dropped. No source in this register decides which; listed under Open points.
4. **C-05 (check only).** If `tech:capability/reverse-engineer-existing-product` and the Technical sandbox capabilities are not yet `governed_by` `bss:policy/privacy-requirements-published-once-for-every-team`, the masking rule (point 14) is a reason to add it. The decision names the rule, not the edge, so this is for the Technical steward to confirm.

Technical graph: **tech4-057** (`tech:capability/agent-action-observability` `relates_to` `bss:subdomain/security-operations-incident-response`, clear the `open_note`) is the Technical steward's; this domain consents and adds nothing.

No new role node is needed. R-01 (`mgmt:role/compliance-officer`) and R-06 (`bss:role/bss-tmlu-record-keeper`, `pt:role/tmlu-steward`, `pt:role/consensus-facilitator`, `pt:role/continuity-steward`) name existing roles; their edges are the owning teams' (Management for R-01; Business Support Team Management and Product Team for R-06).

## Error codes needed

| Code | Action | Reason | Whose |
| --- | --- | --- | --- |
| `bss.undecided.own-tmlu-record-retention-period` | Retire, replacement none (P-20 sets the period). Still cited by `contracts/tmlu-record-keeping.md` (line 106) and `tools/operations/tmlu-record-keeping.yaml` (lines 348, 356), which are `bss-team-management`'s | P-20 (bss4-074) | steward-bss once the citers drop it |
| `pt.undecided.failed-migration-or-unaccepted-setup` | Retire, replacement none (P-18 sets the period). Cited by the Product Team's `customer-environment-and-data-migration` contract and tool design and `customer-onboarding-education-to-devops-data-migration-and-environment.md` | P-18 (bss4-072, pt4-079) | Product Team steward |
| `pt.undecided.customer-access-on-environment-setup` | Retire (pt4-060, as the FINAL-SET row says) | pt4-060 | Product Team steward |
| `tech.undecided.generator-fault-security-referral` | Retire (tech4-052, as the FINAL-SET row says) | tech4-052 | Technical steward |

No new Business Support code is needed for my files. A records-to-preserve operation in Legal hold handling (C-06) would need codes only once an operation is named (Open points).

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Compliance | Records management & retention | Management, Business Support (both maps) | "Which records to preserve under a hold on finance records that the Records manager places, never the matter behind it (C-06)" | C-06, R-01 |
| MCP tool generation | Security operations & incident response | Technical, Business Support (both maps) | Widen the existing row as tech4-052 says (Technical line 239 and its Business Support mirror); the wording is `tech-ai-agent-engineering`'s | tech4-052 |

bss4-054 needs no new row (the row already exists, ROUND-2.md). bss4-038 (split of Business Support line 276 into one row per subdomain) is the cartographer's.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/knowledge-catalog/contracts/compliance-to-accounting-financial-reporting-records-to-preserve.md` | State that when the Records manager places the hold (R-01: implication not ruled out), the receiver is Records management & retention, not Accounting & financial reporting; or write a second contract for that case. C-06 names the subdomain, not which of the two | `mgmt-risk-compliance` |
| `ontologies/management/tools/operations/controller-fraud-outside-investigation.yaml` (or whichever Compliance operation issues the instruction) | Emit the records-to-preserve instruction to `bss:subdomain/records-management-retention` in the C-06 case; then this domain adds the consuming operation | `mgmt-risk-compliance` |
| `ontologies/business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` and `tools/operations/tmlu-record-keeping.yaml` | Cite P-20 (3 years after the member leaves or a new TMLU replaces it, disposal approved by the TMLU record keeper's role, unless a legal hold applies; the marked copy follows it) and drop `bss.undecided.own-tmlu-record-retention-period` | `bss-team-management` |
| `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` (guarantee 8, open question 5, error row) and `tools/operations/customer-environment-and-data-migration.yaml` (two open_notes, two error lists) | Cite P-18 (disposal 30 days after the failure or decline, P-53 method, fresh hold check; written request to retry keeps it until the retry, 90 days at most in all) and drop the narrowed code | `pt-product-development` |
| `ontologies/technical/knowledge-catalog/contracts/reverse-engineer-existing-product.md` (precondition 3, guarantee 8) and its specification (the two P-69 scenarios) | C-05: personal data is masked before product material is used for reverse engineering, in addition to P-69. ROUND-2-OUTCOME C42 names exactly these places | `tech-knowledge-engineering` |
| Technical sandbox files (`sandbox-provisioning` and the sandbox-data entries citing K-21 and P-78; `tech.declined.data-not-allowed-in-sandbox`) | C-05 (mask before material goes to a sandbox) and P-21 (when a copy of a product's application is allowed: code, configuration and schema only; secrets, keys and production addresses removed; no customer or personal data; owning Product Team agreed). tech4-033's scenario can then cite both | `tech-experimentation-innovation` |
| Revenue collection & billing operations to Business analytics contract and event (pt4-028), not yet written | Personal-data review: any fact that identifies a customer account is `personal_data: true` and passes only as the privacy policy allows; no card number, security code or other card authentication data ever (P-19); only a provider token, the last four digits and the card type, where a report needs it. Aggregates with no customer named may be `false` | `pt-go-to-market`, `mgmt-finance-investor-relations` |
| Technical tool designs (bss4-030, tech4-035; the review of tech3-020 carried on) | These still look wrongly marked `personal_data: false`: `graduate-intake.yaml` line 131 "Feedback on graduates"; `tmlu-review.yaml` line 83 (names a member); `new-hire-onboarding.yaml` lines 73 and 120 and `sandbox-provisioning.yaml` lines 103, 116 and 154 (a lab environment for a named person); `practical-experimentation.yaml` line 66 (agreement to host a named learning member); `hiring-within-corporate-procedures.yaml` line 178 "That the hire has not proceeded" (about one hire); `budget-tracking.yaml` line 86 "The cost of a member's paid training" (true unless the member is unnamed); `advancement-and-transfer-reporting.yaml` line 177 (true unless counts only, then P-15 applies); `profit-share-allocation.yaml` line 93 (true if it holds per-member facts). Checked and correct: `member-transfer-handover.yaml`, including its new `mgmt:subdomain/membership-hiring` output and the event `hand-over-made-to-receiving-team` (all `true`); `learning-effectiveness-review.yaml` line 295 (unnamed summary, `false` is right). The flags are the Technical agents' to change | `tech-talent-development`, `tech-team-management`, `tech-experimentation-innovation` |
| Management finance tool designs changed in the third apply (mgmt4-008) | Reviewed and consistent: `finance-system-configuration.yaml` `record-preservation-instruction` (records by class, never who is implicated, `false`); `financial-fraud-investigation.yaml` events (employee findings `true`; loss and risk entry `false`, right if it names nobody); `non-payment-service-stop.yaml` and `refund-and-credit-issuance.yaml` (`true` where a customer account is named). Two points: (1) `due-diligence-support.yaml` `hand-over-counterparty-financial-findings` output is `false`, but the input note says "open where the counterparty is a person"; the output needs the same note, or `true` when the counterparty is a person or the findings name its owners or officers. (2) `refund-and-credit-issuance.yaml` `issue-credit-or-refund` runs `ai_agent: unattended` with personal data; acceptable within published limits, but its AI-agent context must never receive card data (P-19) | `mgmt-finance-investor-relations` |

## W rows done and not done

| Row | Status |
| --- | --- |
| bss4-011 | Done for this domain's seven permissions and four access capabilities |
| bss4-012 | Done for the one question flagged for this domain (`bss-vendor-failure-03`); no other flagged question cites this domain's codes. The questions citing `bss.undecided.privacy-check-before-pattern-sharing` sit with `anonymised-pattern-sharing` (Coaching & Advice) |
| bss4-026 | This domain's part already in place (`vendor-security-requirements-guidance.yaml` consumes the event). The recruiting-partner and `outside-service-contracting` parts are People Enablement's and `pt-finance`'s |
| bss4-028 | Done for this domain: `consumes` in `vulnerability-tracking.yaml`; Related capabilities rows of `vendor-security-requirements.md` and `data-protection-impact-checks.md`. The pricing, P&L and budget-and-limit parts are `bss-financial-advisory`'s |
| bss4-030, tech4-035 | Done as a review (findings above). A full line-by-line pass of every Technical operation was not done; the search covered every input and output whose fact names a person, member, graduate, candidate, hire or similar, plus the five items of the first pass and the new event and output tech4-035 names. AI-agent flags were not changed or found wrong in that set |
| bss4-031 | Done (the contract now exists) |
| bss4-033 | Done: 7 scenarios (3 vendor security requirements, 2 vulnerability tracking, 2 security incident response) |
| mgmt4-008 | Done as a review (findings above) |
| pt4-028 | This domain's review given (above); the contract and event are not written yet |
| bss4-001 | Not this agent's to run (no shell) |

## Open points

1. **C-06 has no route yet.** No context-map row, cross-domain contract or operation carries the records-to-preserve instruction from Compliance to Records management & retention. C-06 names the receiving subdomain only, so no operation was added to `legal-hold-handling.yaml`; guarantee 15 is *Proposed shape* with no scenario.
2. **Masking method (C-05).** No method is named; it is policy content for this domain. Not proposed here. Whether any law sets a standard for de-identified data is evidence row bss4-087 (E-01, waiting on a licence check).
3. **pt4-060 wording.** "Identity & access management covers only Durion people's access" is written as settled. The subdomain also covers the identities of Durion's own services and AI agents (`identity-lifecycle-management`). This domain reads "Durion people" as "Durion's own people, services and agents, as opposed to customers". If The Board meant people only, agent identities would need a home; not raised as a conflict, only flagged.
4. **The `requires recruiting-partner-search` edge** (Graph changes item 3) is in the contract but not the graph; which is right is not decided.
5. **Evidence rows named for this domain** (bss4-082, 084, 086, 087, 091; bss4-090 the list of states) wait on E-01 (licence check) and E-02 (parked). Every period in this apply that carries "needs evidence" stays so; no state or provincial law is checked.
6. **bss4-053 / C10.** Whether Records management & retention covers the methods archive is not decided; if it does, only the archive operations' retention note changes. Nothing done.
7. **mgmt4-059.** This domain's security and privacy check of the three Technical Team proposals was given in round 1 (two conditions: no personal data in error messages, none in any graph node or `props`). It is input to the Standards decision, not applied here.
8. **Scenarios.** Guarantee 15 of `legal-hold-handling` (R-01, C-06) has no scenario.
9. No script was run.
