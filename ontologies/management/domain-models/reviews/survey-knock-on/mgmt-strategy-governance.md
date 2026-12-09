---
id: mgmt:domain-model/review/survey-knock-on/mgmt-strategy-governance
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Strategy & Governance

Decisions are the rows "Strategy & Governance <n>" in `ontologies/management/domain-models/decisions-steward-survey.md`. All files edited keep `status: draft`, and each one cites its decision in its sources. Paths are under `ontologies/management/knowledge-catalog/` (entries in `capabilities/`, specifications in `specifications/`, contracts in `contracts/`) and `ontologies/management/tools/operations/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| SG3, SG6, SG7, other 17 | escalated-deadlock-resolution (entry, specification, contract, tool design) | The order is now direct discussion, then facilitation, then escalation, and any member may escalate. A reserved matter is referred, not escalated. A service complaint between teams uses the same route. The conflict-of-interest check comes first, and a CEO or CTO who is party steps aside. The resolution is the Management Team's consensus and goes back to the team as direction, binding only on a reserved matter. If the Management Team cannot agree, the own-deadlock route applies and the escalating team is told when the matter stalls. The team supplies the steps Business Support never saw. The specification now has 14 scenarios, and the contract has 4 preconditions and 8 guarantees. Two undecided codes were dropped and one code added. One operation was settled. |
| SG1, SG5 | delegated-limit-setting (entry, specification, contract, tool design) | There are only three limits, and drafting waits for the board-approved risk appetite. The limits are published once through Business Support's catalog, and Governance's record governs. Precondition 3 and guarantees 7 to 9 were added, with two new codes. The decision is now taken by Management Team consensus. |
| SG5, SG9, other 16 | above-limit-contract-signature (entry, specification, contract, tool design) | Above-limit signature also covers corporate contracts. A transaction is signed only on the board's resolution and a certified vote, and a failed vote or signature ends it as abandoned. The vendor's security, privacy and sanctions checks are conditions, and other risk findings are advice. The undecided code was dropped and existing codes reused. |
| SG3 | organization-ontology-stewardship (entry, specification, contract, tool design) | The Governance rules role approves editorial and generated changes, and Management Team consensus approves scope and responsibility changes. The undecided approver code was dropped, and the approval operation was settled. |
| SG1, SG3 | operating-procedure-documentation (entry, specification, contract, tool design) | The capability that sets a rule drafts the change, the Management Team agrees it, and it comes into force when it is published here. Reserved rules go to the board. Guarantees 6 and 7 were added, and one operation was settled. |
| SG3, SG4 | tmlu-procedure-stewardship (entry, specification, contract, tool design) | There are interim procedures now. A TMLU is agreed by the member and the colleagues affected, and the team confirms it by consensus. Facilitation is not blocked. In a rebuild, the formed members hold the team's side, and TMLUs are agreed before hiring returns to the team. The undecided code was dropped. |
| SG1, SG8, SG9 | corporate-records-keeping (entry, specification, contract, tool design) | Official mail is routed by rule. A matter about a person is recorded only as "a decision was made". The shareholder register is kept here, with votes certified by the Corporate secretary role. A failed transaction is recorded with its reasons. Guarantees 8 to 11 were added and three undecided codes dropped. |
| SG1, SG8 | signing-authority-register (entry, specification, contract, tool design) | The board approves changes, and a leaver's authority is removed at once. The approver is now the Board member role, and the approve and decline operations were settled. Two undecided codes were dropped. |
| SG1, SG8 | outside-auditor-arrangement (entry, specification, contract, tool design) | The auditor is chosen here, ordered through Procurement, appointed by the board and reports to the board. Governance passes the findings to Compliance. Guarantees 6 and 7 and new related capabilities were added, three undecided codes dropped, and three operations' inputs and outputs re-pointed. |
| SG1, SG9 | corporate-restructuring-and-transactions (entry, specification, contract, tool design) | The board resolves, a required vote is certified, and counterparty diligence is led from Strategy with Due diligence support. Outside counsel advises and drafts. Notices are prepared during negotiation and sent after signing. A failure ends the transaction as abandoned. Precondition 3 was changed, and precondition 6 and guarantees 7 and 8 added, with one new code; two undecided codes were dropped. |
| SG1, SG9, SG13 | product-sale-and-spin-off (entry, specification, contract, tool design) | The same changes as for corporate transactions, applied to a product sale. The IP assignments now wait for the decision to sell and the draft IP clauses. Guarantees 7 to 9 were added, one undecided code dropped, and two operations settled. |
| SG13 | ip-ownership-and-assignment-approval (entry, specification, contract, tool design) | The IP register is kept here, and registrations are approved here, with a decline recorded. Approval ends at "approved", and a listed signatory then signs. A filing waits for an executed assignment. A sale's assignments wait for the decision to sell and the draft IP clauses. A venture's hand-over waits for the assignment of IP from outside Durion. Precondition 4 and guarantees 7 to 9 were added, with two new codes; two undecided codes were dropped. The executed-assignment input now comes from Governance, and the record goes to the IP register. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| SG7, other 17 | mgmt | Add `mgmt:capability/escalated-deadlock-resolution` requires `bss:capability/escalation-process-history`. (applied) |
| SG7 | mgmt | Replace "decision-conflict-handling precedes escalated-deadlock-resolution" with "escalated-deadlock-resolution requires decision-conflict-handling". (applied) |
| SG6 | mgmt | Escalated-deadlock-resolution precedes the Management Team's own-deadlock handling, which is used when the Management Team cannot agree. (applied) |
| SG6 | mgmt | Escalated-deadlock-resolution is owned by the CEO role in the graph, but the resolution is now the Management Team's consensus. Review the owner. (not applied: asks for a review of the owner and names no change) |
| SG9 | mgmt | Above-limit-contract-signature, corporate-restructuring-and-transactions and product-sale-and-spin-off each require board-reporting (the board's resolution). (applied) |
| SG9 | mgmt | Corporate-restructuring-and-transactions requires due-diligence-support, and due-diligence-support is added to `mgmt:journey/company-restructuring-or-transaction`. (applied) |
| SG9 | mgmt | Internal and corporate announcements require the transaction's signature instead of only following it. (applied) |
| SG8 | mgmt | Outside-auditor-arrangement requires corporate-purchasing and board-reporting, and precedes control-remediation-follow-up. In the outside-audit journey, stage 1 drops vendor-sourcing-and-selection. (applied) |
| SG8 | mgmt | Signing-authority-register relates to `mgmt:role/board-member` as approver. (applied) |
| SG3 | mgmt | In `mgmt:journey/operating-rule-revision`, the drafting stage uses the capability that sets the rule, not operating-procedure-documentation, which is used at publication. (applied) |
| SG5 | mgmt | Delegated-limit-setting requires the capability that sets the risk appetite (Enterprise risk). (not applied: no capability that sets the risk appetite exists in the graph; Risk appetite reporting only reports against it) |
| SG13 | mgmt | Ip-ownership-and-assignment-approval requires product-sale-and-spin-off in `mgmt:journey/product-sale-or-spin-off`. (applied) |
| SG13 | pt | `pt:capability/authorized-venture-handover` requires `mgmt:capability/ip-ownership-and-assignment-approval`. (applied: the existing precedes edge replaced by requires) |
| SG13 | bss | The filing capability in `bss:journey/ip-registration` requires `mgmt:capability/ip-ownership-and-assignment-approval`. (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| SG3 | mgmt | `mgmt.not-ready.escalation-conflict-of-interest-check-not-applied` | An escalated deadlock is to be resolved before the conflict-of-interest check has been applied. (applied) |
| SG5 | mgmt | `mgmt.not-ready.delegated-limit-risk-appetite-not-approved` | Limits are to be drafted before the board has approved the risk appetite. (applied) |
| SG5 | mgmt | `mgmt.declined.delegated-limit-not-one-of-three` | A limit other than outside buying, delegated contract signature or team pricing is put forward. (applied) |
| SG9 | mgmt | `mgmt.not-ready.transaction-not-signed-before-announcement` | A notice about a transaction or product sale is to be sent before signature. (applied) |
| SG13 | mgmt | `mgmt.not-ready.ip-assignment-not-executed` | A filing or a venture's hand-over is to go ahead before the assignment it waits for has been executed. (applied) |
| SG13 | mgmt | `mgmt.not-ready.sale-decision-or-ip-clauses-missing` | A sale's IP assignment is put to approval before the decision to sell, or without the draft IP clauses. (applied) |
| SG1, SG3 to SG9, SG13 | mgmt | (undecided codes no longer used) | Update the "used by" entries in errors.md, or retire these codes: escalation codes 2; ontology-change-approver; tmlu-procedure-change-authority; records codes 3; signing-authority-change-approval; authority-removal-timing; auditor codes 3; corporate-transaction-approval; acquirer-due-diligence; product-sale-decision-authority; board-approval-before-signature; ip-record-holder; ip-registration-approval. (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| SG6 | Governance | Consensus decisions & escalation (each escalating team) | The escalation outcome as direction, and notice that the matter has stalled | Published language (applied: product-team) (applied: management, already present) |
| SG7, other 17 | Governance | Coaching & Advice (Business Support) | A request for the steps already taken in facilitation | Customer/supplier (applied: business-support) (applied: management, already present) |
| SG8 | Employment & separation | Governance | A leaver signal, so that signing authority is removed at once | Published language (applied, already present) |
| SG8 | Governance | Procurement | The auditor selection to order, and the order back | Customer/supplier (applied, already present) |
| SG8 | Governance | Compliance | The outside auditor's findings | Published language (applied, already present) |
| SG9 | Governance | Outside counsel (external party) | Advice and drafting for transactions | Anti-corruption layer (applied: management, already present) |
| SG13 | Intellectual property support (Business Support) | Product portfolio management | Registrations for approval, in addition to assignments, and the decision back | Customer/supplier (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| SG5 | Management | The context-map row on pricing, spending and signature limits does not say that the limits are published once through Business Support's catalog or that Governance's record governs. (not applied: the row is in the context map, not the domain map) |
| SG1 | Management | Open question 6 (the CEO and CTO decision list) is affected: everything outside the board's reserved set is decided by Management Team consensus. (applied) |
| SG13 | Management | The row "IP assignments for approval" names assignments only; registrations are now approved too. (applied: the Product portfolio management row now names registrations; the row named in the note is in the context map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| SG13 | `bss-legal` | `ontologies/business-support/knowledge-catalog/` (ip-recording, ip-registration) | Product portfolio management now keeps the IP register. Business Support's own IP record becomes an input to it, and the filing waits for an executed assignment. |
| SG7, other 17 | `bss-coaching-advice` | escalation-process-history (Business Support catalog) | It answers Escalated deadlock resolution's request for the steps already taken. |
| SG8 | `mgmt-risk-compliance` | control-remediation-follow-up (Management catalog) | It receives the outside auditor's findings from Governance. |
| SG8 | `mgmt-shared-operations` | corporate-purchasing (Management catalog) | It orders the auditor that Governance selects. |
| SG13 | `pt-product-evolution` | authorized-venture-handover (Product Team catalog) | The hand-over waits for the assignment of IP from outside Durion. (applied) |
| SG6, SG7 | `mgmt-team-management` | decision-conflict-handling, own-deadlock-handling (Management catalog) | Its own-deadlock route is used when the Management Team cannot agree on an escalated deadlock, and a CEO or CTO who is party steps aside. (applied) |
| SG8 | `mgmt-human-resources` | Employment & separation separation capabilities | A leaver signal to Governance, so that signing authority is removed at once. (applied) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| SG8 | Official mail is routed by rule with no approval, but corporate-records-keeping's primary mode (AI-led and human-approved) makes the validator require an approval on that command. The mode or a secondary-mode rule needs a decision. |
| SG8 | No operation removes a leaver's signing authority without approval: the capability's mode requires one. Adding it needs the same decision on the mode. |
| SG6 | The graph still makes the CEO role accountable for escalated-deadlock-resolution, which is a role question parked in the Management domain map. |
| SG9, SG13 | No evidence on Delaware law (required votes, valid IP assignments) is in the RAG, so no scenario states what the law requires. |
| SG2 | Not carried in this pass: strategic-theme-setting, investor-feedback-intake, vision-and-mission-stewardship, corporate-performance-measurement, business-model-development, strategic-partnership-planning, market-intelligence-gathering. |
| SG10 | Not carried in this pass: disclosure-policy, corporate-communications (`mgmt.undecided.sale-announcement-timing` is now settled by SG9), media-relations, emergency-communications-coordination, corporate-brand-stewardship, brand-usage-rules, industry-and-analyst-relations. |
| SG11 | Not carried in this pass: team-failure-determination, product-cover-arrangement, product-succession-and-retirement, investment-case-management. |
| SG12 | Not carried in this pass: new-venture-authorization, venture-establishment, product-team-rebuilding. |
| SG14 | Not carried in this pass: management-member-complaint-intake. |
| SG1 | Not carried in this pass: reserved-authority-definition, executive-decision-list, board-reporting (`mgmt.undecided.reserved-authority-decision-authority` and `mgmt.undecided.executive-decision-list-board-approval` are settled by SG1). |
| Other 18 to 20 | Not carried in this pass: product-succession-and-retirement, Enterprise risk escalation through Governance, the role-holder approval rule, and per-customer off-boarding steps. |
| All | validate_catalog.py and validate_tools.py were not run, because there was no shell in this session. The six new codes will fail validate_catalog.py and validate_tools.py until pass 2 adds them to errors.md. |

## Pass 2: rows from other domains

The Open points rows for SG1, SG2, SG10, SG11, SG12, SG14 and other 18 to 20 are now carried (see the rows below). Validators were not run (no shell). Undecided codes dropped from contracts and tools, to be retired in errors.md by the knowledge-steward: `bss.undecided.breach-notice-approval-and-delivery`, `bss.not-ready.notification-decision-not-recorded`, `mgmt.undecided.authority-notice-in-emergency`, `mgmt.undecided.disclosure-gate-two-halves`, `mgmt.undecided.disclosure-policy-decision-authority`, `mgmt.undecided.brand-usage-rules-change-approver`, `mgmt.undecided.brand-use-finding-consequence`, `bss.undecided.corporate-brand-in-marketing-methods`, `mgmt.undecided.brand-change-approver`, `mgmt.undecided.communication-approver-by-kind`, `mgmt.undecided.team-failure-decision-authority`, `mgmt.undecided.cover-as-response-to-failing-team`, `mgmt.undecided.technical-team-member-as-cover`, `mgmt.undecided.succession-decision-authority`, `mgmt.undecided.venture-decision-authority`, `mgmt.undecided.venture-proposal-from-other-team`, `mgmt.undecided.chosen-person-handover-not-agreed`, `mgmt.undecided.proposing-team-member-joining-venture`, `mgmt.undecided.team-runs-itself-not-defined`, `mgmt.undecided.team-able-to-hire-again-not-defined`, `mgmt.undecided.management-member-complaint-recipient`, `mgmt.undecided.complaint-about-members-at-several-levels`, `mgmt.undecided.complainant-protection-handover-not-agreed`, `mgmt.undecided.partnership-decision-authority`, `mgmt.undecided.unnamed-matter-outside-product-team`; `mgmt.undecided.sale-announcement-timing` is replaced by `mgmt.not-ready.transaction-not-signed-before-announcement`.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| mgmt-risk-compliance / bss-data-management-security | Data Management & Security 7 | emergency-communications-coordination | Applied: breach notices removed from the contract, tool and spec (approved in Privacy & data protection); guarantee 6 and precondition 4 rewritten. |
| bss-marketing-analytics-enablement | Marketing & Analytics Enablement 9 | brand-usage-rules, corporate-brand-stewardship | Applied: guarantees, scenarios, entry, contract, tool. |
| bss-marketing-analytics-enablement | Marketing & Analytics Enablement 12 | market-intelligence-gathering | Applied: guarantees 5-6, key-account code narrowed. |
| bss-service-management, bss-team-management, pt-management | Service Management 6, Team Management 6, other 18 | escalated-deadlock-resolution | Applied: guarantees 9-12, 3 scenarios, entry sources. Not done: the tool operation's guarantee list is not extended with 9-12. |
| pt-management | other 18, other 19 (role-holder approval) | reserved-authority-definition | Applied: contract guarantee 7, one scenario, retired code removed from contract and tool, open question 4 settled, sources. |
| pt-product-evolution | Product Evolution 4, 11, 17 | none | Not applied: the notes name no exact change. |
| pt-finance | Finance 2, 7, 9, 11 | investment-case-management, product-succession-and-retirement, conflict-of-interest rule | Applied for 7 and 9 (hand-over to billing and accounting; funding request input); 2 and 11 already carried; Finance 3 not applied (no bonus-rules capability exists). |
| bss-coaching-advice | Coaching & Advice 7 | none | Not applied: review interval named, no exact change. |
| bss-team-management, mgmt-team-management, tech-team-management | Team Management 9, 12-14, 17-20; Technical Team Management 7, 10 | none | Not applied: the rows name no exact change in my files (TMLU custody and procedure files not edited). |
| mgmt-risk-compliance | Risk & Compliance 1, 12, 13 | none | Not applied: they ask for changes in cross-domain contracts or journeys not owned by my files. |
| mgmt-shared-operations, tech-knowledge-engineering, pt-go-to-market | Shared Operations 9, Knowledge Engineering 2, Go-to-market 1, 12 | none | Not applied: no exact change for my files. |
| bss-legal | Legal 1, 16 | signing-authority-register | Legal 16 already done in pass 1; Legal 1 not applied (names no exact change). |
| mgmt-human-resources | HR 5 | management-member-complaint-intake | Applied: protection at intake and findings to executives, with the two new rows. |
| tech-team-management | Technical TD11 | strategic-partnership-planning | Applied: guarantees 7-9, entry open questions. |
| bss-people-enablement | People Enablement 13 | venture-establishment, product-team-rebuilding | Applied: TMLUs agreed before hiring returns; hiring-training edges and Used-by link removed. |

Counts: 13 rows applied, 8 not applied, 1 partly (tool guarantee list). Files edited in this pass include the contract, tool, specification and entry of each capability named above.
