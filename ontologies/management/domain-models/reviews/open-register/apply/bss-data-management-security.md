---
id: mgmt:domain-model/review/open-register/apply/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Open register: Data Management & Security (Business Support Team)

Items carried: bss-003, bss-039, bss-041, bss-048, bss-057, bss-058, bss-059, bss-060, bss-061, bss-075, bss-077, bss-078, bss-097, bss-102, bss-113, mgmt-073, mgmt-090, tech-042, tech-047, tech-052, tech-076, pt-014, pt-038, pt-056, pt-074, pt-082. Each decision is the item's row in `FINAL-SET.md` (W rows: the register row). The P, R and E items (bss-002, bss-045, bss-107, bss-109) are not answered. Source line added to every entry changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. I have no shell; the checks were not run.

## Changed

| Item | File | What changed |
|---|---|---|
| bss-078 | `ontologies/business-support/knowledge-catalog/capabilities/data-catalog-maintenance.md` | Exceptions: the Data steward's approval read narrowly (settles a disagreement between two records, or changes an asset's owner, classification or meaning); routine additions and refreshes stay AI-autonomous with sampling afterwards; open question 9 closed |
| bss-078 | `ontologies/business-support/knowledge-catalog/specifications/data-catalog-maintenance.feature` | Two scenarios added: an approval-gated change waits for the Data steward; a routine addition or refresh stands without approval |
| bss-078 | `ontologies/business-support/knowledge-catalog/contracts/data-catalog-maintenance.md` | Guarantee 1 limited to routine changes; guarantee 8 states the narrow reading; open question 8 closed |
| bss-078 | `ontologies/business-support/tools/operations/data-catalog-maintenance.yaml` | `record-catalog-entry` cites guarantee 8; open note states the decision and why no approve operation is added (see Open points) |
| bss-003 | `ontologies/business-support/knowledge-catalog/contracts/access-revocation.md` | Input row names Joiner and leaver setup as the one sender and the existing context-map row; code row `bss.undecided.team-move-signal-not-defined` removed; open question 1 closed; "Cross-domain contracts" line corrected |
| bss-003 | `ontologies/business-support/knowledge-catalog/capabilities/access-revocation.md` | Open question 1 closed (Human Resources publishes to Joiner and leaver setup, which sends the one signal; row exists); the old graph relation to Employment & separation flagged for the graph steward |
| bss-003 | `ontologies/business-support/tools/operations/access-revocation.yaml` | `bss.undecided.team-move-signal-not-defined` removed from `withdraw-access` errors; open note updated |
| bss-003 | `ontologies/business-support/knowledge-catalog/capabilities/identity-lifecycle-management.md` | Open question 2: the leaver-signal row is no longer open |
| pt-074 | `ontologies/business-support/knowledge-catalog/capabilities/access-revocation.md` | Open question 1 states that the team's handover precedes revocation and the team sends no leaver signal; stage 5 uses Joiner and leaver setup and Access revocation (graph rows below) |
| bss-048 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-requests.md` | Open question 2 states the decision: the one existing `triggers` edge covers placing and lifting; no second edge; Management lifts go straight to Legal hold handling |
| bss-048, bss-097 | `ontologies/business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md` | Open question 1 closed: only the placing requester may ask to lift (DMS 13); the "does not state" sentence corrected. This is the file the register calls a Management policy; it sits in the Business Support catalog and no Management copy exists |
| bss-048 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-handling.md` | Source line added |
| bss-059, bss-039 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-handling.md` | "Every holder is told": holders by team (list per team, not one link per record) and `pt:capability/backup-and-restore-operation` named for product records |
| bss-039 | `ontologies/business-support/knowledge-catalog/capabilities/records-disposal.md` | Product Team capability named (`backup-and-restore-operation`, DevOps, fresh hold check; closed customer's data stays in `customer-environment-closure`) |
| bss-039 | `ontologies/business-support/knowledge-catalog/contracts/records-disposal.md` | Guarantee 9: the capability named |
| bss-039, mgmt-090, bss-061, tech-047 | `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md` | Product-record disposal capability named; new bullet "Restricted stores kept under the schedule" (named holder; check documents stay in Human Resources under Employment & separation and are not copied into the employee record) |
| tech-047 | `ontologies/business-support/knowledge-catalog/capabilities/records-disposal.md` | The retired sandbox's record store sits in Tools-development sandboxes, restricted where personal data is in it |
| bss-041, mgmt-073 | `ontologies/business-support/knowledge-catalog/capabilities/vendor-security-requirements.md` | Where it sits: two links into Procurement (security check from Security policy & risk, privacy check from Privacy & data protection) as advice, replacing the Business Support Team row; same sender in "People Enablement 10" |
| bss-041, mgmt-073 | `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements.md` | Open question 2 narrowed to the teams still without a row; Procurement decided |
| bss-102 | `ontologies/business-support/knowledge-catalog/capabilities/vendor-security-requirements.md` | Order stated: classification first, security and privacy checks before the team's choice, results reach drafting as recommended terms |
| bss-057 | `ontologies/business-support/knowledge-catalog/capabilities/vulnerability-tracking.md` | The single notice goes to Reusable frameworks & components through `tech:capability/component-advisory-and-withdrawal` |
| bss-058 | `ontologies/business-support/knowledge-catalog/capabilities/privileged-access-register.md` | The single-holder flag goes to Membership & hiring in the three teams; break-glass reader is Workplace technology & support (open question 8) |
| bss-060 | `ontologies/business-support/knowledge-catalog/capabilities/data-quality-management.md` | Owning subdomains named: Payroll & benefits, Accounting & financial reporting, DevOps; product ontologies not a target |
| bss-061, pt-014, pt-038 | `ontologies/business-support/knowledge-catalog/capabilities/data-protection-impact-checks.md` | Where each team's restricted store sits and who sends the referral; the test-and-sandbox flag rule (review before set false, masked stays true, only synthetic false until the legal test is recorded); the key-person flag reviewed before a product is chosen |
| pt-014, tech-042, tech-076 | `ontologies/business-support/knowledge-catalog/capabilities/security-policy-and-standards.md` | Open question 9 partly closed; new open question 10 records the review of the Technical backup and recovery requirements draft and the security-event format constraint |
| tech-076, tech-052 | `ontologies/business-support/knowledge-catalog/capabilities/security-monitoring.md` | Event-forwarding row decided (published constraint, no run-time forwarding by Technical tooling, triage stays here); MCP tool generation referral row |
| tech-052 | `ontologies/business-support/knowledge-catalog/capabilities/identity-lifecycle-management.md` | Row from MCP tool generation carrying `permissions.yaml` and the access capabilities |
| pt-056, pt-082 | `ontologies/business-support/knowledge-catalog/capabilities/breach-notification.md` | Receiving capability `pt:capability/customer-breach-notice-delivery`, service credits in `service-credit-and-refund-decisions`; incident-outcome summary as a conditional input to `team-vendor-management` with a row to Purchasing & outside services |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| pt-074 | Business Support (`bss`) | In `bss:journey/person-access-lifecycle`, stage 5 "Leaver signal and revocation": remove the use of `pt:capability/member-departure-handling`; it uses `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation` |
| pt-074 | Business Support (`bss`) | Add the edge `pt:capability/member-departure-handling` `precedes` `bss:capability/access-revocation` (the team's handover comes first; the team sends no leaver signal) |
| bss-003 | Business Support (`bss`) | Reword the `relates_to` edge from `bss:capability/access-revocation` to Employment & separation ("source of leaver signals"): `mgmt:capability/joiner-and-leaver-setup` is the one trigger source |
| bss-048 | Business Support (`bss`) | None: the edge `bss:capability/legal-hold-requests` `triggers` `bss:capability/legal-hold-handling` exists and covers placing and lifting; draw no second edge |
| bss-102 | Business Support (`bss`) | In `bss:journey/contract-request-to-signature`, stage 3: add the use of `bss:capability/data-classification` before `bss:capability/vendor-security-requirements`, so that the classification is applied first; no stage added, no stage reordered |
| bss-078 | Business Support (`bss`) | None: `bss:capability/data-catalog-maintenance` keeps `mode: ai-autonomous`, `mode_secondary: deterministic` |
| bss-057 | Business Support (`bss`) | Add the edge `bss:capability/vulnerability-tracking` `triggers` `tech:capability/component-advisory-and-withdrawal`, read as an offer of one notice, passed on inside the team |

## Error codes needed

| Item | Team | Code | Meaning |
|---|---|---|---|
| bss-003 | Business Support | `bss.undecided.team-move-signal-not-defined` | Retire by the rule of mgmt-099: no contract or tool design uses it now (removed from `access-revocation` contract and tool design); keep its row marked retired, replaced by `bss.not-ready.team-move-not-confirmed`, citing open register bss-003; flag the competency question that cites it (`ontologies/business-support/domain-models/competency-questions.md`, line 487) for retest |
| bss-075 | Business Support | none | The 53 codes marked "(new)" in the Data Management & Security contracts are all defined in `contracts/errors.md`; no "Code to be added" placeholder remains in them |
| bss-077 | Business Support | `bss.undecided.breach-notice-approval-and-delivery` | Not retired: `ontologies/management/knowledge-catalog/contracts/emergency-communications-coordination.md` still cites it (Management's row mgmt-048). Retire once that contract and its tool design stop citing it |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| bss-057 | Business Support, Security operations & incident response | Technical, Reusable frameworks & components | The single vulnerability notice, through `tech:capability/component-advisory-and-withdrawal`; passed on inside the team | Customer-supplier; draw in both maps and diagrams |
| bss-058 | Business Support, Identity & access management | Product Team, Membership & hiring | The single-holder flag from `privileged-access-register` | Published language, to the team's side of a departure |
| bss-058 | Business Support, Identity & access management | Technical, Membership & hiring | Same | Same |
| bss-058 | Business Support, Identity & access management | Management, Membership & hiring (Responsibilities & TMLUs side of departures, as the Management map names it) | Same | Same |
| bss-058 | Business Support, Identity & access management | Management, Workplace technology & support | Reading of the register for break-glass | Reader of a published record |
| bss-059 | Business Support, Records management & retention | Product Team, DevOps | Notice to suspend disposal, as one list of holders per team | Customer-supplier; list change adds a holder |
| bss-059 | Business Support, Records management & retention | Product Team, Product design & UX | Same | Same |
| bss-059 | Business Support, Records management & retention | Management, Workplace technology & support | Same (an existing row already carries it to Workplace technology & support: check, do not duplicate) | Same |
| bss-059 | Business Support, Records management & retention | Management, Procurement | Same | Same |
| bss-059 | Business Support, Records management & retention | Management, Corporate records keeping | Same, only if Governance confirms it as a holder | Same; conditional |
| bss-059 | Business Support, Records management & retention | Technical, Tools-development sandboxes | Same | Same |
| bss-059 | Business Support, Records management & retention | Technical, Automation & agent tooling | Same | Same |
| bss-060 | Business Support, Data governance & stewardship | Management, Payroll & benefits | Quality expectations and the assessment for HR/payroll data | Customer-supplier |
| bss-060 | Business Support, Data governance & stewardship | Management, Accounting & financial reporting | Same for financial records | Customer-supplier |
| bss-060 | Business Support, Data governance & stewardship | Product Team, DevOps | Same for customer data inside the product | Customer-supplier |
| bss-061 | Technical, Onboarding & capability assessment | Business Support, Privacy & data protection | Privacy referral (one row; the development-plan and readiness stores in Mentoring & skill growth and Advancement & transfer pathways are named in the row's text) | Referral that does not stop the work |
| bss-061 | Management, Payroll & benefits (HR/payroll system; Employment & separation records employment facts) | Business Support, Privacy & data protection | Privacy referral | Same |
| bss-061 | Product Team, Knowledge acquisition & practitioner research | Business Support, Privacy & data protection | Privacy referral | Same |
| mgmt-073 | Business Support, Security policy & risk | Management, Procurement | Vendor security requirements and the assessment result before the buying choice, as advice, not a gate | Replaces the existing row from "Business Support Team" |
| mgmt-073 | Business Support, Privacy & data protection | Management, Procurement | The privacy check result, same terms | Same |
| bss-041 | Business Support, Security policy & risk (and Privacy & data protection for the privacy check) | Management, Procurement | Name the sender in the row "People Enablement 10" (a recruiting partner's check before signature) | Same row, sender named |
| tech-052 | Technical, MCP tool generation | Business Support, Security operations & incident response | "Referral of a mapping that grants more than permissions.yaml allows" | Customer-supplier |
| tech-052 | Technical, MCP tool generation | Business Support, Identity & access management | `permissions.yaml` and the access capabilities | Customer-supplier |
| tech-076 | Business Support, Security operations & incident response (content with Security policy & risk) | Technical, Reliability & observability practices | The security-event format as a published constraint, and a practice naming where a security cause passes to Security operations; no run-time forwarding by Technical tooling | Published language, constraint, between domains |
| pt-056 | Business Support, Privacy & data protection | Product Team, Customer success & accounts | The breach notification decision, which `pt:capability/customer-breach-notice-delivery` requires | Customer-supplier |
| pt-082 | Business Support, Security operations & incident response and Privacy & data protection | Product Team, Purchasing & outside services | Summary of an incident's outcome and the notification decision, without the incident record, a conditional input to `team-vendor-management` | Customer-supplier |
| bss-003 | Management, Workplace technology & support (Joiner and leaver setup) | Business Support, Identity & access management | Row at line 281 of the Business Support map: reword so that Joiner and leaver setup is the one sender; Human Resources publishes to it and has no direct row | Existing row, reworded |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
|---|---|---|
| bss-113 | Business Support | Row "What are the answers to the steward survey's questions for this team?" (line 162): the sentence "Their knock-on effects ... are not yet carried through" states an old position; the knock-on effects were carried through (survey-knock-on README, conflicts and open points, 9 December 2026). Add that the open register of 9 December 2026 was carried by this apply. Do not change the Decisions-from-review rows already added |
| bss-078, bss-048, bss-003 | Business Support | None needed: the domain map holds no open question on these points |
| tech-076 | Business Support | Park any remainder of the event-forwarding point in the Business Support context map's open questions, as `ROUND-3.md` says |

## Other domains' files

| Item | Agent | File | What it needs |
|---|---|---|---|
| pt-074 | `pt-management` | Product Team graph and `pt:capability/member-departure-handling` entry | The edge `member-departure-handling` `precedes` `access-revocation` is added; the team sends no leaver signal |
| bss-057 | `tech-architecture-standards`, `tech-delivery-practices-tooling` | `tech:capability/component-advisory-and-withdrawal` entry and contract | Receives the one vulnerability notice from Security operations & incident response |
| bss-058 | `pt-management`, `tech-team-management`, `mgmt-team-management` | Membership & hiring entries (handover) | The handover names sole-held access, and a single-holder flag arrives from Identity & access management |
| bss-059 | `pt-product-development`, `tech-experimentation-innovation`, `tech-ai-agent-engineering`, `mgmt-shared-operations`, `mgmt-strategy-governance`, `mgmt-human-resources` | Holder entries | Each holder lists its holding subdomains once in the hold-notice routing; Corporate records keeping and Human Resources await `mgmt-strategy-governance` and `mgmt-human-resources` |
| bss-060 | `mgmt-human-resources`, `mgmt-finance-investor-relations`, `pt-product-development` | Payroll & benefits, Accounting & financial reporting, DevOps entries | Receive the data quality expectations for the data they own |
| bss-061 | `tech-talent-development`, `mgmt-human-resources`, `pt-product-ontology` | Entries for Onboarding & capability assessment, Payroll & benefits and Knowledge acquisition & practitioner research | Name the holder of each restricted store and send the privacy referral |
| mgmt-073, bss-041 | `mgmt-shared-operations`, `bss-people-enablement` | Procurement entries; the "People Enablement 10" contract | Receive the security and privacy check results before the buying choice; name Security policy & risk and Privacy & data protection as the senders |
| mgmt-090 | `mgmt-human-resources` | Employee record and Employment & separation entries | The employee record holds only the outcome of the checks; documents and reports stay in the restricted store of Employment & separation (bss-data-management-security checked the retention side, in `retention-schedule-management`) |
| tech-052 | `tech-ai-agent-engineering` | MCP tool generation entry | Two referral rows to Business Support (Security operations & incident response, Identity & access management) |
| tech-076 | `tech-delivery-practices-tooling` | Reliability & observability practices entry | Follows the security-event format constraint and names where a security cause passes; forwards nothing at run time |
| tech-042 | `tech-architecture-standards` | Backup and recovery requirements entries | Drafted in Reliability & observability practices and reviewed by Records management & retention and Security policy & risk before Standards |
| tech-047 | `tech-experimentation-innovation` | `sandbox-upkeep` withdraw operation | Outputs the records to Tools-development sandboxes as a restricted store under the schedule |
| pt-014, pt-038 | `pt-product-development`, `pt-management` | Test and sandbox data flags; `team-risk-reporting` tool design | A flag may be set false only after a recorded Privacy & data protection review; the key-person flag is reviewed before a product is chosen |
| pt-056 | `pt-customer-experience` | `customer-breach-notice-delivery` (new, theirs) | Requires the new row from Privacy & data protection |
| pt-082 | `pt-finance` | `team-vendor-management` | Takes the incident-outcome summary as a conditional input, never a precondition |
| bss-039 | `pt-product-development` | `backup-and-restore-operation` | Runs only the retention schedule, re-checks legal holds when each disposal takes effect, and reports the disposal back to `bss:capability/records-disposal` |

## Open points

| Item | Why it could not be carried through |
|---|---|
| bss-078 | The tool-design validator allows an AI-autonomous command only as unattended with review after the effect, and never an unattended approve operation. The approval before the effect for the approved kinds of change is therefore stated in the contract and specification and not shown as an operation. The Technical Team's tool-design proposal needs a way to show an approval before effect inside an AI-autonomous capability, or the capability needs a secondary mode that does (as mgmt-082 does for other capabilities); this would change a tool design, not the decision |
| bss-102 | The decision names an order, not a stage. The change written is the smallest one that states the order (a use of `bss:capability/data-classification` at stage 3, no stage added). "The team's choice" happens before this journey (in vendor selection advice); if The Board wants a stage added, say so |
| bss-059 | Corporate records keeping and Human Resources as holders await `mgmt-strategy-governance` and `mgmt-human-resources`; the context-map row for Corporate records keeping is conditional |
| bss-061 | Management's holder is given as Human Resources under Payroll & benefits with Employment & separation recording employment facts; the cartographer should check the exact subdomain names in the Management map before drawing |
| mgmt-090 | Whether a federal or state rule requires separate keeping or a retention length for eligibility and background-check records is not recorded (evidence, not invented; US federal and state law, states not listed; Canada not checked) |
| pt-014 | What de-identification legally requires is an evidence question (E, `bss-legal`); US federal and state law differ and the states involved are an open question |
| bss-077 | Blocked on the Management contract (see Error codes needed) |
| bss-075 | Already done: nothing to define |
| bss-002, bss-045, bss-107, bss-109 | P, R and E items, left open and unanswered |
