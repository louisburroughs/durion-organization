---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Confirm-apply notes: bss-data-management-security

Step 2 of [`BRIEF.md`](BRIEF.md), for the Data Management & Security domain only (Data governance & stewardship, Privacy & data protection, Records management & retention, Security policy & risk, Security operations & incident response, Identity & access management). Sources: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), the four `lists-*.md` files. Of the points to apply (1, 2, 3, 5, 9, 10, 13, 14, 15, 19, 20), only **5** touches this domain's files; points 1, 2, 3, 9, 10, 13, 14, 19 and 20 touch none of them (checked: no Data Management & Security contract, entry, specification or tool design mentions TMLU custody, the budget-check rule, funding decisions, release deployment, People enablement's notice rows, the four Business Support readings, Technical Team Management 8, or fraud-findings readers). Points 16 and 23 were applied for this domain's codes and events. Nothing invented: one new error code is the declined code a recorded decision implies (below); no Proposal is made (points 8 and 21 are not this agent's). No checks were run by this agent (no shell available): the main session's run of `validate_catalog.py` and `validate_tools.py` will fail on the one new code until the Business Support steward adds it to `errors.md`.

## Changed

All paths under `ontologies/business-support/knowledge-catalog/` (contracts, capabilities, specifications) or `ontologies/business-support/tools/operations/`.

| Point / code | File | What changed |
| --- | --- | --- |
| 5 (mgmt2-034) | `capabilities/legal-hold-handling.md` | Holder bullet: in the outside fraud investigation Compliance holds the hold notice and Accounting & financial reporting is told only what to preserve. Open question 11 marked decided (The Board, point 5), with what stays open (no row to Compliance; who tells Accounting & financial reporting what to preserve) |
| 5 | `contracts/legal-hold-handling.md` | Output "The notice to suspend disposal" names Compliance as holder in an outside fraud investigation; new guarantee 14 (Compliance holds the notice; Accounting & financial reporting is told only what to preserve, never the matter) |
| 5 | `specifications/legal-hold-handling.feature` | New scenario "In an outside fraud investigation Compliance holds the hold notice" (decision text only); source line added to the header |
| 5 | `tools/operations/legal-hold-handling.yaml` | `approve-hold-scope`: new output "The notice to suspend disposal, in an outside fraud investigation" to `mgmt:subdomain/compliance`, guarantee 14 added; open notes and the events open question updated |
| 16 `bss.undecided.legal-hold-notice-handover-message` | `contracts/legal-hold-handling.md`, `tools/operations/legal-hold-handling.yaml` | Error row removed; code removed from `check-legal-hold`, `approve-hold-scope`, `approve-hold-release`; Outputs, Links and open question 2 now name the drawn hold-notice rows (one list of holders per team; Data Management & Security 14, bss-059, mgmt2-027); the missing cross-domain contract stays open |
| 16 `bss.undecided.legal-hold-on-departure` | same two files | Error row removed; the case folded into `bss.not-permitted.legal-hold-requester-not-recognised` ("a departure alone is not a request"; DM row "Who may request a legal hold"); code removed from `propose-hold-scope`; open question 1 updated |
| 16 `bss.undecided.access-requester-not-defined` | `contracts/access-provisioning.md`, `tools/operations/access-provisioning.yaml` | Error row and `request-access` citation removed; input row names the one signal from joiner-and-leaver-setup as the first-access request (Conflict 1); open question 1 updated; further access by request stays open |
| 16 `bss.undecided.leaver-signal-not-defined` | `contracts/identity-lifecycle-management.md`, `tools/operations/identity-lifecycle-management.yaml` | Error row and `withdraw-identity` citation removed; input row and open question 2 name the drawn Workplace technology & support row and Conflict 1; which facts the signal carries stays open |
| 16 `bss.undecided.breach-decision-to-team-handover-message` | `contracts/breach-notification.md`, `tools/operations/breach-notification.yaml` | Error row removed; `notify-breach-decision-to-team` errors now `[]`; output names the drawn row to Customer success & accounts (pt2-019); open question 9 and open note updated (no cross-domain contract yet) |
| 16 `bss.undecided.authority-follow-up-route` | `contracts/privacy-request-handling.md`, `tools/operations/privacy-request-handling.yaml` | Error row removed; follow-ups after a breach notice fall under `bss.not-permitted.privacy-inquiry-answered-through-compliance` (Data Management & Security 7); open question 1 decided; `propose-inquiry-facts` citation and note updated |
| 16 `bss.undecided.single-holder-flag-handover-message` | `contracts/privileged-access-register.md`, `tools/operations/privileged-access-register.yaml` | Error row removed; code removed from `record-privileged-access` and `list-single-holder-access`; flags go to the holding team's Membership & hiring on the drawn rows (bss-058); open question 3 and Links updated |
| 16 `bss.undecided.security-monitoring-scope` | `contracts/security-monitoring.md`, `tools/operations/security-monitoring.yaml` | Error row and citation removed; input names the two drawn rows (Product Teams' SRE; Workplace technology & support); open question 1 narrowed to which events are agreed |
| 16 `bss.undecided.vulnerability-component-records-handover`, `bss.undecided.vulnerability-notice-handover-message` | `contracts/vulnerability-tracking.md`, `tools/operations/vulnerability-tracking.yaml` | Error rows removed; inputs, outputs, precondition 2 and open question 3 name the drawn rows (Data Management & Security 6; bss-057); the register of recommendations is no longer needed to find adopters; codes removed from `check-affected` and `issue-fix-notice` |
| 16 `bss.undecided.security-risk-treatment-and-acceptance` | `contracts/policy-non-conformance-handling.md`, `contracts/security-risk-assessment.md`, `contracts/security-policy-risk-to-enterprise-risk-security-risk.md`, `contracts/vulnerability-tracking.md`; tool designs `policy-non-conformance-handling.yaml`, `security-risk-assessment.yaml`, `vulnerability-tracking.yaml` | Who accepts is decided (Data Management & Security 11); the condition left (the risk appetite is not set) now raises the existing Management code `mgmt.undecided.risk-appetite-not-set`; the cross-domain contract's "May not" and open question 2 updated |
| 16 `bss.undecided.security-policy-exception-route` | `contracts/security-policy-and-standards.md`, `contracts/policy-non-conformance-handling.md` (merged with the row above), `contracts/security-policy-risk-to-product-engineering-security-policies.md`; tool designs `security-policy-and-standards.yaml` (`withdraw-security-policy`: removed, `when_not_to_use` points to the exception route), `policy-non-conformance-handling.yaml` | Replaced by `mgmt.undecided.risk-appetite-not-set` where the appetite is the remaining condition; the cross-domain contract's open question 2 and Decisions line updated |
| 16 `bss.undecided.vendor-non-conformance-handling` | `contracts/policy-non-conformance-handling.md`, `contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md`; tool designs `policy-non-conformance-handling.yaml` (`record-shortfall`), `vendor-security-requirements.yaml` (`approve-vendor-assessment-result`) | Error rows and citations removed (Legal 3: exception, compensating control or not buying; nobody accepts above appetite); open question 3 and open notes updated |
| 16 `bss.undecided.vendor-security-requirements-for-non-vendor-contract` | `contracts/vendor-security-requirements.md`, `tools/operations/vendor-security-requirements.yaml` | Replaced by the new code `bss.declined.vendor-security-requirements-for-vendors-only` (Legal 2: vendor security applies to vendors only); open question 1 decided; `read-vendor-security-requirements` `when_not_to_use` and open questions updated |
| 16 doubtful 16 `bss.undecided.access-change-order-on-move` | `contracts/access-revocation.md`, `tools/operations/access-revocation.yaml` | **Confirmed although listed doubtful**: Product Team steward survey, Product Evolution 15 decides the order (both teams' access held for an overlap, then the former team's revoked), already carried as guarantee 11. Error row and `withdraw-access` citation removed; open question 3 and open note updated |
| 23 | `tools/operations/data-catalog-maintenance.yaml` | Events added on the Technical Team's cross-domain contract (`tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`): emits `bss:event/data-catalog-maintenance/data-asset-retired` from `record-catalog-entry`; consumes `tech:event/registry-and-data-catalog-alignment/alignment-difference-listed` in `approve-catalog-change` (settling a disagreement between two records needs the Data steward, bss-078; only the owner's side changes, Data Management & Security 17); open question rewritten (tech2-051) |
| 23 | `tools/operations/security-incident-response.yaml` | Consumes `pt:event/incident-response/suspected-security-incident-reported` in `record-security-incident`, on `bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling`; closes the Product Team list's warning for `incident-response` |

## Graph changes needed

- None required by these changes. For the stewards to consider with point 5: whether `bss:capability/legal-hold-handling` `relates_to` `mgmt:subdomain/compliance` (as the holder of the notice in the fraud case) is already in the Business Support graph; if not, it would mirror guarantee 14. Not added here.

## Error codes needed

Business Support `errors.md` (Business Support steward):

- retire `bss.undecided.access-requester-not-defined` (DM row 4 Dec 2026 "Where does granting a new employee's access sit"; SS Conflict 1)
- retire `bss.undecided.privacy-check-of-materials` (SS People Enablement 4; no file cites it)
- retire `bss.undecided.identity-retirement-before-access-removed` (SS Data Management & Security 8; no file cites it)
- retire `bss.undecided.leaver-signal-not-defined` (SS Conflict 1; Data Management & Security 8)
- retire `bss.undecided.privileged-access-left-without-holder` (SS Data Management & Security 9; no file cites it)
- retire `bss.undecided.shared-secret-handover-on-departure` (SS Data Management & Security 9; no file cites it)
- retire `bss.undecided.single-holder-flag-handover-message` (SS Data Management & Security 9; bss-058)
- retire `bss.undecided.legal-hold-notice-handover-message` (SS Data Management & Security 14; bss-059) **only once the three other citing files below drop it**
- retire `bss.undecided.legal-hold-on-departure` (DM row "Who may request a legal hold")
- retire `bss.undecided.legal-hold-release-requester` (SS Data Management & Security 13; no file cites it)
- retire `bss.undecided.vendor-assessment-required-before-signature` (SS Legal 2 and 3; Data Management & Security 12; no file cites it)
- retire `bss.undecided.vendor-non-conformance-handling` (SS Legal 3) **once `bss-procurement-advisory` drops it** from `vendor-security-requirements-guidance`
- retire `bss.undecided.vendor-security-requirements-for-non-vendor-contract` (SS Legal 2); replacement below
- retire `bss.undecided.security-risk-treatment-and-acceptance` (SS Data Management & Security 11); replacement `mgmt.undecided.risk-appetite-not-set`
- retire `bss.undecided.security-policy-exception-route` (SS Data Management & Security 11) **once `pt-product-development` drops it** from `pt:secure-coding`; replacement `mgmt.undecided.risk-appetite-not-set`
- retire `bss.undecided.applicant-record-in-restricted-repository` (SS People Enablement 2; the contract already raises `bss.declined.applicant-record-held-in-screening`). `errors.md` shows the code on two rows (536 and 961); the steward should check whether one is a duplicate
- retire `bss.undecided.data-loss-support-in-vendor-preparation` (SS Procurement Advisory 8; no file cites it)
- retire `bss.undecided.authority-follow-up-route` (SS Data Management & Security 7)
- retire `bss.undecided.customer-data-ownership-meaning` (SS Data Management & Security 16; no file cites it)
- retire `bss.undecided.vulnerability-component-records-handover` (SS Data Management & Security 6; bss-057)
- retire `bss.undecided.vulnerability-notice-handover-message` (SS Data Management & Security 6; bss-057). Its row says it mirrors `pt.undecided.vulnerability-notice-handover-not-agreed` (Product Team's to look at)
- retire `bss.undecided.security-monitoring-scope` (SS Data Management & Security 1; rows drawn)
- retire `bss.undecided.non-conformance-path-not-followed` (SS Data Management & Security 11; no file cites it)
- retire `bss.undecided.corporate-data-quality-fix-route` (SS Data Management & Security 16; no file cites it)
- retire `bss.undecided.breach-decision-to-team-handover-message` (SS Data Management & Security 7; row drawn, pt2-019)
- retire `bss.undecided.access-change-order-on-move` (Product Team SS, Product Evolution 15; listed doubtful by the steward, confirmed here)
- **new** `bss.declined.vendor-security-requirements-for-vendors-only`: the requirements are asked for a customer or partner contract whose counterparty is not a vendor; vendor security applies to vendors only (Legal 2); nothing is identified or assessed for that contract. Used by `bss:catalog/contract/vendor-security-requirements`. Retry: no. Source: SS Legal 2. **Needed before the checks pass.**
- Management `errors.md` (Management steward): add `bss:catalog/contract/policy-non-conformance-handling`, `security-policy-and-standards`, `security-risk-assessment`, `vulnerability-tracking`, `security-policy-risk-to-enterprise-risk-security-risk` and `security-policy-risk-to-product-engineering-security-policies` to the "used by" column of `mgmt.undecided.risk-appetite-not-set` (needs agreement from `mgmt-risk-compliance`).

**Rejected match:** `bss.undecided.privacy-check-required` (list 1, row 53). Data Management & Security 12 and People Enablement 10 settle vendors and recruiting partners, and Data Management & Security 18 settles referrals of research work; the question the `data-protection-impact-checks` contract still asks (whether a planned feature or process may go ahead without a check) is not answered. Keep the code; `bss-coaching-advice` decides for `anonymised-pattern-sharing` separately.

**Doubtful codes kept open** (list 1b, owner this agent): `candidate-privacy-requirements`, `privacy-requirement-exception`, `privacy-requirements-handover-message`, `access-on-member-exchange`, `vendor-security-requirements-handover-message`, `security-risk-assessment-required-before-contract`, `no-compliant-path-found`, `records-disposal-handover-message`, `off-boarding-data-rules-handover-message`, `notifying-party-under-contract`, `security-incident-classification`, `security-incident-escalation-criteria`, `data-catalog-coverage-of-other-holders`, `data-catalog-format`, `privacy-inquiry-facts-handover` (the "privacy obligations" row does not say it carries inquiry facts), `out-of-hours-corporate-systems-route` (no row to Workplace technology & support for out-of-hours access). All with the steward's reasons; I agree with each.

## Context-map links implied

- Point 5: **Records management & retention → Compliance (Management Team)**, "the notice to suspend disposal in the outside investigation of suspected financial fraud (Compliance holds it)", in the Business Support table for the Management Team and the Management map's Business Support table (cartographer). Whether Accounting & financial reporting is then told what to preserve by Records management & retention or by Compliance is not decided (see Open points); no row is proposed for it.

## Domain map

- None. Records management & retention's scope already covers holds; point 5 adds no subdomain responsibility.

## Other domains' files

Point 16 (citations of codes settled here, in files this agent does not own):

| Code | File | Owning agent | Change |
| --- | --- | --- | --- |
| `bss.undecided.legal-hold-notice-handover-message` | `ontologies/business-support/knowledge-catalog/contracts/licence-clearance-recording.md`; `tools/operations/licence-clearance-recording.yaml` | `bss-legal` | Remove (hold-notice rows drawn; Data Management & Security 14, bss-059) |
| same | `ontologies/management/knowledge-catalog/contracts/equipment-disposal.md`; `ontologies/management/tools/operations/equipment-disposal.yaml` | `mgmt-shared-operations` | Remove (row to Workplace technology & support drawn) |
| same | `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md`; `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml` | `pt-product-development` | Remove (row to DevOps and Product design & UX drawn) |
| `bss.undecided.security-policy-exception-route` | `ontologies/product-team/knowledge-catalog/contracts/secure-coding.md`; `ontologies/product-team/tools/operations/secure-coding.yaml` | `pt-product-development` | Replace with `mgmt.undecided.risk-appetite-not-set` where the appetite is the remaining condition, or remove |
| `bss.undecided.vendor-non-conformance-handling` | `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements-guidance.md`; `tools/operations/vendor-security-requirements-guidance.yaml` | `bss-procurement-advisory` | Remove (Legal 3 answers it) |
| `bss.undecided.privacy-check-required` | `anonymised-pattern-sharing` (entry, contract, tool design) | `bss-coaching-advice` | No change asked: this agent keeps the code open (see Rejected match) |

Point 23 (events this domain emits that no tool design consumes; the counterpart named in each event is the missing consumer):

| Event | Cross-domain contract | Missing consumer (tool design to add a `consumes`) | Owning agent |
| --- | --- | --- | --- |
| `bss:event/out-of-hours-security-response/product-team-reached` | `security-operations-incident-response-to-sre-incident-handling` | `pt:subdomain/sre`: `pt` `incident-response.yaml` | `pt-product-development` |
| `bss:event/security-incident-response/joint-incident-handling` | same | same | `pt-product-development` |
| `bss:event/policy-non-conformance-handling/open-risk-reported` | `security-policy-risk-to-enterprise-risk-security-risk` | `mgmt:subdomain/enterprise-risk`: `mgmt` `enterprise-risk-register.yaml` | `mgmt-risk-compliance` |
| `bss:event/security-risk-assessment/security-risk-rated` | same | same | `mgmt-risk-compliance` |
| `bss:event/security-incident-escalation/emergency-referral` | `mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination` | `mgmt:subdomain/enterprise-risk`: the Management emergency-declaration tool design | `mgmt-risk-compliance` |
| `bss:event/privacy-requirements-publication/privacy-requirements-published` | `privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements` | `pt:subdomain/knowledge-acquisition-practitioner-research` | `pt-product-ontology` |
| `bss:event/security-policy-and-standards/security-policy-published` | `security-policy-risk-to-product-engineering-security-policies` | `pt:subdomain/product-engineering`: `secure-coding.yaml` or the design that reads policies | `pt-product-development` |
| `bss:event/security-policy-and-standards/security-policy-retired` | same | same | `pt-product-development` |
| `bss:event/security-policy-and-standards/security-policy-published-to-technical-standards` | `security-policy-risk-to-technical-standards-security-policies` | `tech:subdomain/technical-standards` | `tech-architecture-standards` |
| `bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding` | `records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding` | `pt:subdomain/customer-success-accounts`: the off-boarding tool design | `pt-customer-experience` |
| `bss:event/vendor-security-requirements/vendor-security-requirements-published` | `security-policy-risk-to-vendor-management-vendor-security-requirements` | `bss:subdomain/vendor-management`: `vendor-security-requirements-guidance.yaml` | `bss-procurement-advisory` |

Fixed in this domain's files (no other side needed now): `tech:event/registry-and-data-catalog-alignment/alignment-difference-listed` and `bss:event/data-catalog-maintenance/data-asset-retired` (Technical list), `pt:event/incident-response/suspected-security-incident-reported` (Product Team list).

## Open points

- **Point 15, `mgmt.undecided.emergency-closure`**: still mentioned in `ontologies/business-support/domain-models/competency-questions.md` line 2746 (a gap note in a security incident escalation question). Competency questions are outside this step's file scope, and no recorded decision names a replacement code (the other teams' contracts name the decided closure, guarantee 9 and operation `record-emergency-closure`, which is Management's). For The Board or the Business Support steward: replace the mention with that closure, or leave it as history.
- Point 5: the decision does not say who tells Accounting & financial reporting what to preserve (Records management & retention, or Compliance as holder of the notice), or by which row. Needs `mgmt-risk-compliance` and `mgmt-finance-investor-relations`.
- `mgmt.undecided.risk-appetite-not-set` is a Management code now raised in six Business Support contracts; needs agreement from `mgmt-risk-compliance`. Whether a given security policy allows an exception stays open (policy content, open question 13).
- `notify-breach-decision-to-team` now has `errors: []`; whether a "no product customers named" error is needed is not decided.
- Open from before and still open: who tells individuals under a business customer's contract (pt2-019, pt2-020; evidence).
- Not run: `validate_catalog.py`, `validate_tools.py` (no shell in this pass). Expected failure until the new code is defined; the `mgmt.` code is defined.

## Proposals for The Board

None (points 8 and 21 are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`).
