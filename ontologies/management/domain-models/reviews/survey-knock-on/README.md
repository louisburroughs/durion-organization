---
id: mgmt:domain-model/review/survey-knock-on
status: draft
owner: Management Team (Governance)
---

# Survey knock-on: what is still open

This folder holds the working notes from carrying the 544 steward-survey decisions, confirmed by The Board on 7 December 2026, into the catalogs, graphs, context maps, error vocabularies and tool designs (`BRIEF.md` is the brief; one notes file per domain agent). This README is the single list of what is still open, for The Board and the stewards. It only compiles the notes' "Open points" sections, every row marked `(not applied: ...)` or `(applied in part: ...)`, and the "Pass 2: rows from other domains" sections with their "left open" tables. Nothing here is resolved or invented, and everything is draft. In the notes, `(applied)` marks a row carried through and `(not applied: <reason>)` a row that was not; a reason of "names no exact change" means the decision did not name a capability, stage, role, subdomain or wording. Notes files are cited as `<file>` without the `.md` ending; "row" numbers are the decision numbers the notes use (CA = Coaching & Advice, DMS = Data Management & Security, FA = Financial Advisory, SO = Shared Operations, SG or S&G = Strategy & Governance, TM = Team Management, A&S = Architecture & Standards, E&I = Experimentation & Innovation, TD = Talent Development, HR = Human Resources, PO = Product Ontology, GTM = Go-to-Market, PE = Product Evolution, PD = Product Development).

Common to every notes file: the pass 1 agents had no shell, so their own checks were done by reading the scripts' rules. The main session ran the seven checks afterwards (they pass, per the brief of this task), so the "validators not run" lines in the notes are history and are not repeated below.

## 1. Conflicts between decisions

Each is a disagreement between recorded decisions that no agent could resolve. None was settled; the notes say what each side's files currently say. All need the steward or The Board.

| # | The point | Decisions on each side | Where it bites | Done meanwhile |
| --- | --- | --- | --- | --- |
| 1 | Who sends the joiner and leaver signal to Identity & access management | HR 2, 6 (Employment & separation and Talent acquisition publish it) against DMS 2, 8 and the existing row (Business Support receives it from Workplace technology & support) | Business Support context-map rows from Human Resources; `mgmt-human-resources` graph/context rows | Not applied (`mgmt-human-resources` context-map rows for HR 2 and HR 6) |
| 2 | Access revoked at once, or after the handover | SO 14 (revoked at once; closures, licence release and wiping wait for the hold check; sole-held account to break-glass custody first) against DMS 8 (handover first) | `access-revocation` (contract guarantee 12), `joiner-and-leaver-setup`, `offboarding`; the leaver journey's stage order | SO 14 carried; "how 'at once' sits with 'handover first'" is stated as not settled (`bss-data-management-security` Pass 2) |
| 3 | What is kept of a mediation suitability check | FA other 17, Procurement Advisory other 11, S&G other 17 (fact and result kept as process history, shown on escalation) against GTM 19 (nothing kept); also pass 1's reading of CA 2 | Specifications of mediation suitability screening and escalation process history; `bss.not-permitted.coaching-content-behind-confidentiality-wall` | CA 2 reading applied; the widening to "not the applicable step" notices is held (`bss-coaching-advice` Pass 2 open points) |
| 4 | Steps required before escalation | S&G 7 (direct discussion and consensus facilitation first) against CA 1 (only consensus facilitation required; other earlier steps are information) | Escalation readiness guidance specification outcome | Follows CA 1 (`bss-coaching-advice`) |
| 5 | Whether Financial Advisory receives the spend report | F&IR 1 and other 17 (one spend report to the team and to Financial Advisory) against FA 7 (it reads nothing directly; no standing link from Payables) | `team-spend-reporting` guarantees 7 and 8, `budget-planning-advice` guarantee 8, a Payables to Pricing, budgeting & expense advisory context-map row | Neither side changed in pass 2; the F&IR side already carried in the Management notes (`bss-financial-advisory`, `mgmt-finance-investor-relations`) |
| 6 | Where a team's agreed budget is registered | PT Finance 8, 10 (Accounting & financial reporting) against FA 8 (Payables) | Product Team side specification outcome; context-map row FA 8; budget planning advice entry "Ends when" | Finance 8 carried; FA 8 row applied on the Product Team side only, not in Management (`bss-financial-advisory`) |
| 7 | A placed person and team selection | HR 8 (a placed person needs no further team selection; a role holder decides the placement) against TD 7 (the Technical Team admits a placed person by consensus) | `technical-team-placement`, `talent-acquisition-to-onboarding-capability-assessment-placed-people`, `new-hire-onboarding`, two Technical journeys, domain-map row on placement; code `tech.undecided.placement-or-own-selection` | HR 8 kept in Management files; TD 7 carried in Technical files; the domain-map row not changed (`tech-talent-development`, `mgmt-human-resources`) |
| 8 | Whether team decision recording folds into consensus | Management TM 1 (fold `team-decision-recording` into `consensus-decision-making`) against PT Management 7 and the Finance and GTM rows (the Team decision record stays; it also holds received binding decisions) | Management graph (retire a capability that has entry, specification, contract and tool design); Product Team catalog | Not applied on either side (`mgmt-team-management`, `pt-go-to-market` Pass 2) |
| 9 | Matching approval | Technical TM 4 (the member's agreement is the approval) against PT Finance 7 as carried by `pt-finance` (the accountable role approves matching) | `commitment-matching`, `responsibility-cover-planning` in Technical, Product Team and Business Support | Applied for Technical; not for the Product Team (`tech-team-management`; open question 4 in `commitment-and-capacity-matching`) |
| 10 | Who signs within the delegated limit, where the limit check sits, and the edge type | GTM 1 (Contract signature routing checks the limit; Signature routing only checks the draft; edge `precedes`) against Legal 1 and Service Management 7 (one check in Signature routing; a Contract support role on Governance's list signs; edge `requires` from the Product Team side); Finance 12 also touches the pair | Edge between `pt:capability/contract-signature-routing` (and `outside-service-contracting`) and `bss:capability/signature-routing`; owner of the within-limit signing step; Management policy wording "A team signs within its limit" | No edge applied for the pair; GTM files keep GTM 1; Legal and Service Management carry Legal 1 (`bss-legal`, `pt-go-to-market`, `bss-service-management`, `pt-finance`) |
| 11 | Where the IP register sits | S&G 13 (Product portfolio management keeps it) against Legal 16 (Intellectual property support keeps the one record, no second register) | Owner of the IP capability; `mgmt.undecided.ip-record-holder` | Legal 16 applied in `bss-legal`; S&G side not changed |
| 12 | Whether supplier risk is a condition of signature | SO 6 (yes, with the vendor checks) against Legal 2 (not in its list of required results) | `signature-routing` contract open question 10 | Applied in part: only the vendor checks (`bss-legal`) |
| 13 | Who publishes mandatory cross-team changes | Legal 6, 14 (Compliance publishes) against the Management policy on mandatory cross-team changes (Shared services management) | Specification header; the Management policy | Specification follows the decision and notes the conflict (`bss-legal`) |
| 14 | Who approves a switch-over release | A&S 15 (each team approves by consensus) against PD 9 (the Product engineer approves every change bound for production, mandatory changes included) | `release-deployment` | Not applied (`pt-product-development`) |
| 15 | Card charge with no person present | SO 15 (a person confirms irreversible or outward effects) against GTM 4, 5 (a self-service first fee by card runs unattended) | `workplace-user-support` mode; `billing-service-configuration`, `billing-operations` | GTM 4, 5 applied; SO 15 given a secondary mode on workplace user support; whether a card charge counts as outward is open (`mgmt-finance-investor-relations`) |
| 16 | Budget-revision stage 4 | Finance 9 (replace team-spending-decisions with investment-case-management; remove product-results-reporting and the gap) against Team Management 17 (stage 4 uses only capital-allocation) and the Finance 9 pass 2 note (funding stage leaves the journey) | `pt:journey/budget-revision` stage 4 | Not applied (`pt-finance`) |
| 17 | Graduate-intake stage 4 | E&I 11 (remove the use of research-partnership-coordination) against E&I 11 / TD 11 as carried by Talent Development (keep it where a recorded research partnership exists) | `tech:journey/graduate-intake` stage 4 | Graph unchanged until the two agree (`tech-experimentation-innovation`, `tech-talent-development`) |
| 18 | Journey `catalog-error-correction` | SO 20 (rule correctness review, then rule correction method) against PO 12 (rule correction method is optional coaching) | `pt:journey/catalog-error-correction` stages | Applied in Technical (`tech-knowledge-engineering`); not in Product Team (`mgmt-shared-operations`, `pt-product-ontology`) |
| 19 | Evidence handoff before team agreement | PO 2 (move the evidence-handoff stage before the team agrees the model) against PO 1 (meaning is approved only after the team's agreement) | `pt:journey/initial-ontology-establishment` | Not applied (`pt-product-ontology`) |
| 20 | Consensus before recording a TMLU | CA 12 (consensus before recording) against Technical Team Management 1 (agreement of those affected; whole-team consensus only for a dispute) | `tmlu-record-keeping`; `bss.undecided.tmlu-negotiation-without-agreement` | Not applied in Technical (`tech-team-management` Pass 2) |
| 21 | Folding standards approval capabilities | A&S 4 (fold into Standards' one approval capability) against SO 1 (AI agent and backup and recovery reviews stay as steps before technical standards approval) | `mgmt:journey/technical-standard-approval` | Fold not applied; SO 1 stands; Management files already carry "one approval capability, others are review steps" (`tech-architecture-standards`, `mgmt-shared-operations`) |
| 22 | Who selects a vendor every product depends on | SO 7 (build-or-buy is a recommendation; licence records may merge) against the earlier decision that the Technical Team selects such a vendor | Domain-map decision row "Who holds the contract ..."; `corporate-vendor-management`; `shared-vendor-contract-ownership` | Not reconciled; the domain-map row not changed (`mgmt-shared-operations`) |
| 23 | People's assessments in the Management employee record | PE 17 against HR 9 and TD 5 | `mgmt-human-resources` files | Not applied (`mgmt-human-resources` Pass 2) |
| 24 | Where usability material is kept | GTM 19 against PD 15 | `research-privacy-safeguards` | Left open; no exact change named (`pt-product-development`, `bss-data-management-security`) |
| 25 | Leaver journey stage order | DMS 14 (each disposal re-checks holds) against the leaver journey (revocation before preservation) | Leaver journey stages (graph) | Not changed (`bss-data-management-security`, `mgmt-shared-operations`) |
| 26 | Outside counsel and a fraud case | RC 14 routes counsel through Disputes & claims for disputes and inquiries only, while F&IR 2, 14 need counsel for financing documents and offering filings | Engagement route for financing counsel | Open; no outside-counsel role id exists (`mgmt-finance-investor-relations`) |

## 2. New capabilities proposed, not yet written

Checked against the graphs on 9 December 2026. "Node" means the Capability node exists with `status: candidate`; mode, provider and owner are the capability's graph properties.

| Capability | In graph | Mode / provider / owner | Catalog entry | Notes |
| --- | --- | --- | --- | --- |
| `mgmt:capability/calculated-allocation-confirmation` | Node, `part_of` accounting-financial-reporting | None / none / none | No | Added from FA 9 with label and `part_of` only; contracts name it in text (`bss-financial-advisory`, `mgmt-finance-investor-relations`) |
| `bss:capability/people-practice-materials-feedback` | Node, `part_of` people-practice-training-materials, `owned_by` `bss:role/people-practice-trainer` | None / none | No | Entry, specification, contract and tool design to be written (`bss-people-enablement`, People Enablement 6, 7) |
| `bss:capability/training-provider-review` | Node, `part_of` people-practice-training-materials, `owned_by` `bss:role/people-practice-trainer` | ai-autonomous (secondary deterministic) / in-house, mirrored from Recruiting partner performance review | No | People Enablement 8 (`bss-people-enablement`) |
| `pt:capability/vendor-data-recovery` | Node, `part_of` devops | None / none / none | No | PD 11; which subdomain recovers vendor data is itself open (Legal 11) (`pt-product-development`, `bss-legal`) |
| `pt:capability/go-live-readiness-check` | Node, `part_of` sre | None / none / none | No | PD 6 (`pt-product-development`) |
| `pt:capability/marketing-material-compliance-check` | Node, `part_of` marketing | None / none / none | Yes: entry, specification and contract; no tool design | Tool design not written because the node has no mode or provider (`pt-go-to-market` Pass 2) |

Capabilities the notes ask for that have no node (ids, labels, modes, providers and owners all unset):

| Capability | Asked for by | Why not added |
| --- | --- | --- |
| Management TMLU record-keeping (`mgmt:capability/member-tmlu-record-keeping`, `part_of` responsibilities-tmlus) | CA 13, FA 19, TM13, Legal other 20 | No decision sets its mode, provider or owner; tied to ratification of members' TMLUs, which CA 13 does not state (`bss-coaching-advice`, `mgmt-team-management`) |
| Investigation of fraud that implicates the Financial controller, under Compliance with an outside investigator | RC 15 | No id or label named (`mgmt-risk-compliance`) |
| Capability that sets the risk appetite (Enterprise risk) | SG 5 | None in the graph; Risk appetite reporting only reports (`mgmt-strategy-governance`) |
| Governance capability for corporate bonus rules | Finance 3 | None in any graph; rules' content not recorded (`pt-finance`) |
| Human signing step within the delegated limit | Legal 1 | Signature routing is deterministic (`bss-legal`) |
| Capability that recovers a vendor's data in Business Support or Contract support | Legal 11 | Subdomain not identified (`bss-legal`) |
| Tooling-fault correction (`tech:capability/agent-tooling-fault-correction`) | AAE 2 | No id, label or `part_of` given (`tech-ai-agent-engineering`) |
| Capability that writes the ambiguity-detection criteria (Knowledge Engineering) | AAE 10 | "Once named" (`tech-ai-agent-engineering`) |
| Capability that admits a member to membership | TD 7 | For `tech-team-management` to name; still unnamed (`tech-talent-development`, `tech-team-management`) |
| Technical Team's own capability for member feedback | PE 6 / People Enablement 6 | None named (`bss-people-enablement`) |
| Capability that disposes of product records (Product Team) | DMS 14 | Not named (`bss-data-management-security`, `pt-product-development`) |
| SRE capability that confirms a plan's service levels | GTM 6 | Not named (`pt-go-to-market`, `pt-product-development`) |
| Product engineering capability that assesses an imposed change | PE 3 | Not named (`pt-product-evolution`, `pt-product-development`) |
| Product engineering capability that passes the model change notice | Finance 18 | Not recorded (`pt-finance`) |
| Product Team capability that sends the funding request | Finance 9 | Operating-budget-planning and budget-tracking-and-variance carry it for now (`pt-finance`) |
| Customer success capability that tells customers of a breach; service-credit capability in Customer success & accounts | DMS 7; RC 13 | Not named (`pt-customer-experience`, `mgmt-risk-compliance`) |
| Supply of contract evidence for a chargeback (own capability or an operation of Customer contract register) | GTM 16 | For the graph to decide (`pt-go-to-market`, `mgmt-finance-investor-relations`) |
| Business Support capability that places the order and confirms the spend | Service Management 1 | Reading of `operating-budget-management` needs confirmation (`bss-service-management`) |
| Security subdomain/capability that holds the vendor security check | People Enablement 10; SO 6 | To be named by `bss-data-management-security` (`bss-people-enablement`, `mgmt-shared-operations`) |
| Testing before a loaded pay rate takes effect | HR 11 | No capability covers it (`mgmt-human-resources`) |
| Register of exceptions | SO 3 | None exists (`mgmt-shared-operations`) |
| Capability holding the review after a build-or-buy outcome is withdrawn; Packaging & dissemination capability that corrects or withdraws a packaged innovation; record store for a retired sandbox's records | A&S 8; E&I 3; E&I 1 | Not named (`tech-architecture-standards`, `tech-experimentation-innovation`) |
| Capability that confirms the receivers are ready in a hand-over | PE 14 | Role or capability not decided (`pt-product-evolution`) |

Roles are parked in the Management domain map's open questions, not here: the "Disputes and claims lead" (RC 13), the role that holds Self-management coach, Regulatory advisor and work coordinator (Service Management 2), an outside-counsel role id and a separate release role for payments (F&IR 2, 4), the accountable role for service level performance reporting (Service Management 4), the deciding role for corrective outcomes (HR 5), the CEO as owner of escalated-deadlock-resolution (SG 6), the role at stage 6 of lawsuit defence (Legal 7), the role that holds delegated signature authority (GTM 1), the role that confirms a demonstration (E&I 6), who records a Standards consensus decision (SO 1).

## 3. Decisions that name no exact change

Rows not applied because no capability, stage, role, subdomain or wording is named. One line each.

**Business Support**
- Reorder stages 3 and 4 of `bss:journey/new-member-onboarding` (CA 5; `bss-coaching-advice`).
- Review the mode of `kaizen-and-gemba-walk-organization` for unattended invitations (CA 9; `bss-coaching-advice`).
- Consider an edge from `legal-hold-requests` to `legal-hold-handling` for lifting a hold (DMS 13 via Legal; `bss-legal`).
- Journey stage-level changes for `bss:journey/service-performance-review` and the kaizen sharing journey (TM 14; `bss-team-management`).
- TM 17 to 20 rows for other domains' files (`bss-team-management`).
- Technical Team's own member-feedback capability; the move of "team feedback" at `mgmt:journey/hiring-procedure-maintenance` stage 1 (People Enablement 6; `bss-people-enablement`).
- Procurement Advisory 8 (renewal and exit advice contract in `vendor-dependency-preparation`) not examined; Procurement Advisory 3 and 4 values missing (`bss-procurement-advisory`).
- FA 5 (funding and phasing options precondition) not changed; the decision names only budget and expense advice (`bss-financial-advisory`).
- Budget-and-limit guidance review by a person (Finance other 16): belongs to Procurement Advisory and would change a graph mode (`bss-financial-advisory`, `bss-procurement-advisory`).
- Pricing-limit half of FA 11: no recorded link between a team pricing limit and the operating budget or profit share (`bss-team-management`).

**Management**
- Reword or review the CEO owner of escalated-deadlock-resolution (SG 6) and the delegated-limit-setting edge to risk appetite (SG 5; `mgmt-strategy-governance`).
- SG 1, 2, 10, 11, 12, 14 and other 18 to 20 were listed as "not carried in this pass" in pass 1 and later noted as carried; pass 2 counts 13 rows applied, 8 not applied (`mgmt-strategy-governance`).
- Add Responsibility allocation to `mgmt:journey/mgmt-member-hiring` stage 1 ("consider") and record the founder-role case as a deviation (TM 5, 6, 14; `mgmt-team-management`).
- Own-deadlock journey description; stage 2 change of the code-of-conduct journey (TM 2, 8; `mgmt-team-management`).
- Check the Employment & separation domain-map row on a complaint about a Governance member (HR 5), and review the in-house provider of `well-being-programmes` (HR 18; `mgmt-human-resources`).
- Relabel or add a role for Disputes and claims lead; the fraud capability; branch of `mgmt:journey/suspected-financial-fraud` (RC 13, 15; `mgmt-risk-compliance`).
- "Risk appetite to Procurement" (SO 5): the row names no message (`mgmt-risk-compliance` Pass 2).
- Supplier-exit journey edge from consensus to the exit (SO 5; `mgmt-shared-operations`).
- Standing-aside scope (TM 10) is Governance rule content (`mgmt-team-management`).

**Product Team**
- Wording for descriptions and mode reasons of `vacancy-definition`, `work-planning`, `facilitation-and-mediation-requests`, `team-governance-liaison`, `customer-screening-referral`, `billing-service-configuration` (relabel), `channel-performance-analysis`, `usage-analysis` (Management 1, 3, 6, 11, 17; GTM 2, 5, 6, 8, 9; `pt-management`, `pt-go-to-market`).
- Stage 5 roles and gap of `lead-to-signed-contract`; stage 2 gap of the self-service sign-up journey; stage 1 gap of `marketing-campaign` (GTM 1, 2, 4, 13).
- Possible `precedes` between deadlock-escalation and tmlu-review (Management 10); the `person-access-lifecycle` stage 5 question (Management 15; `pt-management`).
- Journey stages for `local-innovation-sharing`, the retirement journey harvest, `external-change-into-roadmap` and `product-transfer` (PE 5, 10, 3, 16; `pt-product-evolution`, `pt-product-ontology`).
- Open question on funding route and open question 4 of campaign funding do not exist in the Product Team domain maps (Finance 9; GTM 13).
- PO 18 and PO 20: no domain-map text named (`pt-product-ontology`).

**Technical Team**
- Innovation-path stages added to `off-boarding-automation-release`; stage 2 gap of `generator-fault-correction`; stage 1 use in `agent-evaluation-tooling-release`; trial and missed-ambiguity test in `domain-agent-method-release` (AAE 8, 11, 2, 5, 10; `tech-ai-agent-engineering`).
- Roles in stage 3 of `architecture-decision-recording`; a stage between 4 and 5 of `certification-and-external-audit`; the journeys in which `component-maintenance-and-release` is replaced (A&S 2, 6, 10; `tech-architecture-standards`).
- Stage before stage 5 of `shared-vendor-reselection` (E&I 8; `tech-experimentation-innovation`).
- Whether `readiness-review` stays in stage 1 of `pay-change-after-advancement` (TD 1; `tech-talent-development`).
- Relabel `adr-and-ddr-practice` to "DDR practice" ("consider"); wording of stage 5 of the product technology transfer journey (KE 10, 12; `tech-knowledge-engineering`).
- Edge type between `commitment-matching` and `team-work-planning` ("precedes or triggers") (TM 5; `tech-team-management`).
- Release questions not applied to five tooling capabilities (DPT 4; `tech-delivery-practices-tooling`); release-and-roll-back lessons (DPT 3).

**Other domains' rows with no file** (listed so nothing is lost): CE 11, 12 to 14 (`pt-customer-experience`); Finance 14, 16, 17, 19, 20 (`pt-finance`); GTM 11, 15, 17, 18, 20; Management other 19, 20 (`pt-management`); SG 12 (`mgmt-team-management`); Legal 3, 10, 12, 18, 20 (`bss-legal`); TM 8, 11 (`tech-team-management`).

## 4. Context-map links not drawn

Rows in the "Context-map links implied" sections that were not applied, with the reason. Rows that were applied on one team's side only are listed under the side that was missed. All Pass 2 stage A cartographers' results are in the context maps, not in these notes.

| Row | From / to | Reason | Notes file |
| --- | --- | --- | --- |
| DMS 6 | Security operations & incident response to the Technical Team (single vulnerability notice) | No Technical Team subdomain named | `bss-data-management-security` |
| DMS 9 | Identity & access management to the holding team (single-holder flags) | Technical, Product Team and Management subdomains not named | `bss-data-management-security` |
| DMS 14 | Records management & retention to every holder (suspend disposal) | Technical and Product Team subdomains not named | `bss-data-management-security` |
| DMS 16 | Data governance & stewardship to the Management owner of corporate data; to Product Teams | Owning subdomains not named | `bss-data-management-security` |
| DMS 18 | Privacy referral from the Technical Team and Management Team | Subdomains not named; where each team's restricted store sits needs four agents' agreement | `bss-data-management-security` |
| CA 11 | Security policy & risk or Privacy & data protection to Team & individual coaching | Source names two possible subdomains | `bss-coaching-advice` |
| FA 8 | Team budget & P&L to Management (Payables or Accounting & financial reporting) | Conflicts with Finance 8, 10 (conflict 6 above) | `bss-financial-advisory` |
| Legal 11 | Contract support to the subdomain that recovers vendor data | Receiving subdomain open | `bss-legal` |
| Marketing 15 | Regulatory & compliance advisory to "the team subdomain that asked" (Product Team) | No exact subdomain | `bss-marketing-analytics-enablement` |
| People Enablement 10 | Security subdomain that holds the vendor check to Recruiting partner sourcing | Subdomain not yet named | `bss-people-enablement` |
| HR 2, HR 6 | Employment & separation and Talent acquisition to Identity & access management | Conflict 1 above | `mgmt-human-resources` |
| RC 5 | Each team's Team Management to Enterprise risk (one approved risk report) | No Product Team subdomain named (Technical applied) | `mgmt-risk-compliance` |
| SO 6 | Data Management & Security (subdomain to be confirmed) to Procurement | Subdomain to be confirmed | `mgmt-shared-operations` |
| SO 9 | Requesting subdomain to Payables (confirmation of receipt) | Requesting subdomain only an example | `mgmt-shared-operations` |
| SO 11 | Shared services management to the providing team | No Technical or Business Support subdomain named | `mgmt-shared-operations` |
| CE 6 | Sales & customer contracts to Customer support (service levels promised) | Needs agreement of `pt-go-to-market`, not recorded | `pt-customer-experience`, `pt-go-to-market` |
| PE 6 | Trial funding to Local innovation | Source named as Profit participation allocation or Team budget & P&L | `pt-product-evolution` |
| AAE 3 | MCP tool generation to Data Management & Security | Business Support subdomain to be confirmed | `tech-ai-agent-engineering` |
| A&S 4 | Specialist subdomain to Technical standards (backup and recovery requirements) | Subdomain not named | `tech-architecture-standards` |
| DPT 7 | Reliability & observability practices to Security operations & incident response | No coupling pattern agreed; needs agreement of `bss-data-management-security` | `tech-delivery-practices-tooling` |

Also open, without a row: TMLU facilitation for the Management Team and the Technical Team (CA 13); walks to the Business Support Team's own Project management (CA 6, 9); Business Support's own hand-overs of the applicant record (People Enablement, Management 3); the Technical Team's service agreements row (SO 10); evidence request between Sales & customer contracts and Revenue collection & billing operations (GTM 16); the Technical record pointing to the licence clearance record (Procurement Advisory 6, A&S 7, 8); where an explained change lands in the Technical, Business Support and Management Teams (FA 11); Product engineering's external-party and customer-contact rows (PD 10); the Compliance link to external legal counsel should read as advice only (RC 14, context map text); context-map text "agreed outcomes cross the wall" and "Four of the five Team Management subdomains have no recorded links" (CA 2, TM 5, 8, 9, 11); the rows for FA 11 and for Legal 14 "Legal requirements" (`bss-coaching-advice`, `mgmt-team-management`, `bss-legal`). These are text in `context-map.md`, left to the cartographers.

Note, not found in the notes themselves and taken from the brief of this compilation: the domain-coupling tables and diagrams were not updated for new cross-domain pairs.

## 5. Error codes

Counts are of `Error codes needed` rows marked "not applied", computed from the notes (the number of codes can be higher where one row names several codes).

- **Codes the decisions settle but that are still defined because something still cites them.** Business Support 49 rows: 36 cited in `competency-questions.md`, 15 in review notes, 14 in a contract or tool design (rows can carry more than one reason); Technical 39 rows, 33 of them cited in competency questions or review notes; Management 36 rows, which `errors.md` keeps because they are "still used outside `errors.md`" (mainly the Management catalog's contracts and tool designs, two in competency questions); Product Team 3 rows (`pt.undecided.tmlu-acceptance-procedure` and `pt.undecided.resolution-before-removal` in Business Support contracts; `pt.undecided.ci-rejection-of-stale-documentation` in a Technical entry).
- **Stewards differed** on whether a mention in `competency-questions.md` or review notes blocks retirement: Technical, Business Support and Management kept such codes; the Product Team marked them retired and kept the rows (for example `pt-product-ontology`, `pt-management`, `pt-product-development` on codes the Product Team's `competency-questions.md` still cites). A rule is needed (steward question).
- **Codes added or proposed with no contract raising them yet.** The notes do not give a count. Named cases: three Business Support codes from TM 14, TM 6, TM 9 (`bss-team-management`: "no exact code named", no contract cites a placeholder); `bss.undecided.training-gap-not-defined` kept for a contract that does not exist (`bss-people-enablement`); three Management codes with no name (TM 2, 4, 8, 9; `mgmt-team-management`); the failed vendor-check code (People Enablement 10); the code for a decision taken before the team's own budget check (TM 9); `tech.not-ready.pilot-success-criteria-not-written` (KE 8); `tech.not-ready.agent-interview-method-not-piloted` (AAE 10); the new Product Team and Business Support codes that appear in contracts as "Code to be added" (several notes: `pt-go-to-market` 14 new codes, `pt-product-development` 13, `bss-data-management-security` 15, `tech-experimentation-innovation`).
- Narrowing rows not applied for want of wording: `mgmt.undecided.deadlock-decider-not-set` and `mgmt.undecided.executive-outcome-carrying-out` (TM 2); rename of `bss.not-ready.obligation-view-change-not-approved` (Legal 14); `tech.not-found.no-team-risk-to-report` text (`tech-team-management`).
- Retire candidates found in pass 2 that need a `grep`: `tech.undecided.interest-identified-not-declared`, `tech.undecided.accessibility-practice-for-help-content`, `tech.undecided.agent-interview-method-pilot-before-offer-not-decided` (still in `steward-survey-sources.md`), four Management codes from `mgmt-shared-operations` Pass 2, and `bss.undecided.breach-notice-approval-and-delivery`.

## 6. Placements and readings to confirm

- Service Management 1: `bss:capability/operating-budget-management` used for the Business Support Team's own budget check is the agent's reading of "from its own team budget" (`bss-service-management`).
- DMS 17: "the Data steward approves catalog changes" read as covering changes that settle a disagreement, so the mode of `data-catalog-maintenance` is kept ai-autonomous; if it means every change the mode would move to AI-led and human-approved (`bss-data-management-security`).
- Modes changed in the graph and their tool designs: `expense-advice` (FA 4), `product-results-explanation` (FA 9) and `tmlu-procedure-guidance` (Technical Team Management 11) moved to AI-led and human-approved; only for `tmlu-procedure-guidance` does the note state approval `before_effect` on its operations. The notes do not say the approval moment was set on every command of the other two; the FA notes say their tool designs cannot show review before issue yet (`bss-coaching-advice`, `bss-financial-advisory`). Confirm.
- Modes copied from a sibling: `training-provider-review` mirrors Recruiting partner performance review (People Enablement 8). `company-software-administration` set to deterministic with AI-led and human-approved as secondary (SO 13); `workplace-user-support` given a secondary mode (SO 15) (`mgmt-shared-operations`).
- Unresolved tension between graph mode and decision: `corporate-records-keeping` (official mail by rule vs approval required; SG 8); `pay-and-reward-decisions` keeps approve and decline operations (HR 11); `kaizen-and-gemba-walk-organization` is AI-assisted but may send walk invitations unattended (CA 9); `company-software-administration` approval blocks (SO 13) (`mgmt-strategy-governance`, `mgmt-human-resources`, `bss-coaching-advice`, `mgmt-shared-operations`).
- Approver of the vendor exit plan inferred from Finance 7 (`pt-finance`, Finance 15); "also covers a vendor already failing, not only" read for renewal and exit advice (Finance 15; `bss-procurement-advisory`).
- A&S 4: guideline proposals read as submitted by Standards proposal drafting (`tech-architecture-standards`); KE: shared-model fault notification read as the only notice capability (PO 16; `tech-knowledge-engineering`).
- Subdomains chosen where a decision named none: Business Support Team's "Capacity planning" as an edge basis (`bss-team-management`); `mgmt:capability/calculated-allocation-confirmation` placed in accounting-financial-reporting; Talent acquisition for the receiving Human Resources subdomain (Management 3); leave administration or Employment & separation as sender of the non-return notice (Management 16); `aggregate-only` policy owner for CA 11 "to confirm"; "SRE and DevOps" row ends (DPT 1) (`mgmt-human-resources`, `pt-management`, `tech-delivery-practices-tooling`).
- Renamed items: operations (`request-conflict-coaching` replaced by `record-conflict-coaching-request`, `record-help-ended` added; `bss-coaching-advice`), scenario and output names, the context-map row "observability practices & tooling" renamed to "reliability and observability practices & tooling" (DPT 1), and an operation `record-training-gap` removed from `external-training-programme-sourcing` while its permission remains until regeneration (`bss-people-enablement`).
- `bss:capability/tmlu-commitment-mediation` is folded into `disagreement-mediation` (CA 8): its entry, specification, contract and tool design and the Product Team graph edge `tmlu-negotiation precedes` it are left until the node is removed; no Product Team catalog or tool file cites it, only graph edges and four review notes (`bss-coaching-advice`, `pt-management`).
- `mgmt:capability/team-decision-recording` (TM 1): retire only after conflict 8 is settled.
- Reading of "Responsibilities & TMLUs (match) or Project management" as "the team's own record" (TM 4; `tech-team-management`).

## 7. Not done

- Tool designs not extended: operations needed but not added because each needs a regenerated permission, lexicon or access capability (Business Support: CA, FA 4, 9, Marketing 4, 5, People Enablement 5, 10, Procurement Advisory 3, TM 8; Management: SG 8, RC 1, 2, 10, 13, 14, F&IR 3, 4, 7, 9, 13, 14, SO operations, HR 11; Product Team: Finance 3, 8, 9, 12, PO 1, 5, 7, 11, 14, 15, 16, GTM `request-price-outside-limit`, `record-subscription-activation`, `hand-over-chargeback-evidence`, Management 15, 16; Technical: AAE 3, DPT 6, KE 3, 6, A&S 8, 10, 12). The notes say `generate_tools.py` must be rerun; the brief says the main session ran the generators.
- Approval and mode: tool designs for `expense-advice` and `product-results-explanation` cannot show review before issue; the profit participation tool design still issues and returns in one approve operation (FA 9); the AI-autonomous rule allows only review after effect (SO 15, SG 8, CA 7).
- Competency questions and older review notes that still cite old stage numbers or retired codes: `competency-questions.md` of Business Support (`bss-team-management`, `bss-coaching-advice`), Management (`mgmt-finance-investor-relations`) and the Product Team (`pt-management`, `pt-product-development`) need retesting; review notes cite retired codes and old stage numbers (not rewritten).
- Cross-domain contracts not edited: `catalog-stewardship-change-control-to-customer-support-grounded-answers` (PO 13); the contract ending in Profit participation allocation, to be re-pointed to Team budget & P&L (FA 3); `enterprise-risk-to-brand` still citing `mgmt.undecided.emergency-closure`; `emergency-communications-coordination` still citing `bss.undecided.breach-notice-approval-and-delivery`; Management 3 hand-over contracts; the cross-domain contract for the Technical Team's "Service agreements" row (SO 10); `technical-team-placement` and `talent-acquisition-to-onboarding-capability-assessment-placed-people` (conflict 7); `talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks` (HR 12 role competencies; for `mgmt-human-resources`); the Product Team off-boarding contract wording "and no other" (Legal 13).
- Management policy files not changed: `who-may-request-a-legal-hold` (DMS 13 open question 1), "A team signs within its limit" (Legal 1), the mandatory cross-team change policy (Legal 6, 14), `trade-compliance-programme-and-screening-sit-in-...` (RC 12), and the guideline files for Established rules binding after one Standards decision (SO 1).
- Journey and graph items still open: `new-service-introduction` stage split (Service Management 5), `capacity-shortfall-response` and `service-change-or-retirement` (Service Management 1, 2, 6), `account-expansion` stage order (GTM 15), `yearly-pay-rate-adjustment` stage 2 costing capability (FA 1), `obligation-adoption` reorder (RC 12), the leaver journey and the contract-request journey stage order (DMS 12, 14), `external-change-into-roadmap` stage 2 (PE 3), the `Responsibility allocation`/hiring journey, `bss:journey/external-programme-adoption` buyer gap (People Enablement 9), the Product Team and Technical journeys named in sections 1 and 3.
- Policy and rule content not recorded: delegated limits and material matters (RC 13); limits for outside buying and delegated signature (Finance 11, 12; People Enablement 9); the "short fixed set" (Procurement Advisory 1); Delaware and other state law evidence (SG 9, 13; Marketing 11; DMS and Legal states unlisted; Management 14); the length of a retired method's notice period (Marketing 4); on-call roles (DMS 5); the set periods and amounts parked as policy content (F&IR 6, 7; SO 9; AAE 11; E&I 12; TD 3).
- Domain-map text: the last Decisions-from-review row in each team's `domain-map.md` ("knock-on effects ... not yet carried through") is not updated; the main session updates it at the end (`bss-data-management-security`). Context-map text noted in section 4.
- Glossary: the term "Unfulfilled TMLU commitment" and other glossary additions not made (`bss-team-management`; glossaries are shared files outside pass 1).
- Business Support's own hand-overs and cross-team questions parked: TMLU facilitation for the Management and Technical Teams (CA 13), what is kept of who took part in a walk (CA 11), whether review comes before in AI-autonomous capabilities (CA 7), what happens after a team still cannot agree after an escalation (Technical Team Management 3), whether a team's first TMLU that is not agreed is decided (TM 6), whether a renegotiation after a held review needs consensus (TM 7).
