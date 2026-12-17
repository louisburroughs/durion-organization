# Approval round 7: team consent

Step 1a gave 58 findings files (`findings/`): 2,944 rows of kind 1 (proposed), 269 of kind 2, 720 of kind 3, 61 of kind 4, 33 of kind 5 and 12 of kind 6. By the reviewers' own counts, 2,782 of the 3,010 operations are proposed.

The reviewers raised the points below for consent. They are gathered here as the reviewers put them; nothing is added. Consensus means no objection, never a vote. A member changes position only on new evidence.

## Round 1: what each agent answers

Write `consent/<your-agent-name>.md`:

1. **Your own findings** (`findings/<your-agent-name>*.md`): consent, or the rows you withdraw or change, with the source.
2. **Part A:** for each of A1 to A9, the reading you hold (strict, narrow, or your own words), with the source in the brief or the record. One line each.
3. **Part B:** for each point that names you, consent, object (with the source), or "open".
4. Anything in another agent's findings that misstates your domain (you need not read them all: read those Part B names).

## Part A: one reading for every domain

The reviewers did not all read the brief the same way. One reading must hold in every domain.

- **A1. A draft error code that is not in the `undecided` class** (mostly "not found", "not ready", "declined"). Strict: an operation that cites one is proposed, even when everything else it does is decided. Narrow: only an `undecided` code makes it proposed. (Raised by most reviewers; several hundred operations turn on it. Two reviewers add: the team could instead put those codes forward for acceptance.)
- **A2. An accepted code on an error row its own contract marks *Proposed*.** Strict: the operation is proposed. Narrow: the accepted code is enough.
- **A3. `open: true` where the open point is beside what the operation does** (a retention figure, who else may read, a missing contract between domains). Strict: `open: true` always means proposed. Narrow: the operation is decided and stays `open: true`.
- **A4. `open: true` where the note names only settled points.** Proposed by many reviewers: set `open: false` (a kind 3 fix), and the operation is then decided if nothing else stands against it.
- **A5. A contract row whose only *Proposed* part is its personal-data cell** (or the other side's retention, or "when available"). Strict: the operation or event that uses the row is proposed. Narrow: it is decided, and the flag is left to Data Management & Security.
- **A6. A term that is *Proposed* only in part, where the operation does not use that part.** Strict: proposed. Narrow: decided.
- **A7. An event whose contract row is decided while the operation that emits it is proposed.** Literal reading of the brief: the event is decided. Other reading: the event is proposed with its operation.
- **A8. A personal-data flag where the contract cell is open** ("Open: yes where it names a person", or a bare "Open"). One reviewer marks `true` where the cell is open and the file or a neighbouring contract says yes; others leave such rows unflagged. (Data Management & Security answers; the others may.)
- **A9. `ai_agent: unattended` with `on_behalf_of: not_applicable`.** One reviewer reads rule 8 of the runtime-access policy as covering every unattended operation (fix: `required`); read narrowly it covers only a runtime reading a published ontology. (Data Management & Security and AI & Agent Engineering answer; the others may.)

## Part B: points between agents

| # | Point | Raised by | Needs |
|---|---|---|---|
| B1 | `expense-advice/hand-over-team-budget` and its event `team-budget-for-sourcing` contradict round 6 B4 (the team carries its own budget line): remove both. | bss-financial-advisory, bss-procurement-advisory | each other |
| B2 | `finance-system-configuration.yaml` consumes `records-to-preserve-named` on a contract retired by C-06: remove the entry. | mgmt-risk-compliance, mgmt-finance-investor-relations | each other |
| B3 | The accepted chargeback contract names Escalated chargeback takeover as receiver, but only `lawsuit-and-claim-intake/propose-claim-record` consumes `chargeback-handed-back`. Fix open. | mgmt-risk-compliance | mgmt-finance-investor-relations |
| B4 | Remove `escalated-chargeback-takeover/approve-takeover` (contract G1) and `health-and-safety-obligation-tracking/approve-health-and-safety-content` (G3), each marked "to be removed" in its own file, unless the tool check's rule for the mode forbids it; then they stay, marked proposed. | mgmt-risk-compliance | Management agents; tech-ai-agent-engineering on the check |
| B5 | `enterprise-risk-register.yaml` does not mirror `team-risk-report-handed-over`: add a consumes entry. The event stays proposed until the Management contract drops its *Proposed* mark on the id. | mgmt-risk-compliance, pt-management | each other |
| B6 | `vendor-assessment-result-approved` is consumed by the two recruiting-partner files, but `vendor-security-requirements.yaml` emits nothing to Recruiting partner sourcing and the contract names no such reader. Open. | bss-data-management-security | bss-people-enablement |
| B7 | `partner-recommendation-approved` is proposed on both sides (contract row part *Proposed*); its fact omits the check results. | bss-people-enablement, pt-management | each other |
| B8 | `pt:event/tmlu-negotiation/facilitation-requested` has no consumes entry in TMLU commitment negotiation support and its id is not agreed; `facilitation-ended` is proposed on both sides. | bss-coaching-advice | pt-management |
| B9 | `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` is emitted to TMLU facilitation but no Coaching & Advice design consumes it. Open. | bss-coaching-advice | mgmt-team-management |
| B10 | Events with no consuming entry, each left open because no source names the consuming operation: risk-insight-issued, screened-candidates, training-delivered, current-materials, member-declined-move, hand-over-made-to-receiving-team (the Team Management designs of Management, Business Support and Technical); matter-escalated and steps-already-taken (escalated deadlock resolution); the due-diligence events, members-available and product-results-reported (Strategy & Governance); shared-vendor-contract-draft (Shared Operations). Do they stay open? | several | the named sides |
| B11 | Complaint investigation consumes the Governance complaint event on `record-findings`, though the complaint is taken in before the investigation opens. Open. | mgmt-human-resources | mgmt-strategy-governance |
| B12 | The Business Support service-level contract says no delegated limit has a value; the Management contract says the limits have draft values (P-31). Park in the Business Support domain map. | bss-service-management | mgmt-strategy-governance |
| B13 | Two accepted contracts differ on who sets a venture's funding envelope (Capital planning, or Product portfolio management under C-08). Open. Also `investment-case-management.yaml`: the envelope is the one portfolio envelope (C-08). | mgmt-strategy-governance, mgmt-finance-investor-relations | each other |
| B14 | The personal-data flag on team books and actuals differs (Management contract: yes until decided; Business Support contracts: no until decided). | bss-financial-advisory | bss-data-management-security, mgmt-finance-investor-relations |
| B15 | Four Finance realization notes say the outside service is "instructed through Legal", against conflict 26 and Finance & Investor Relations 14: reword (values unchanged). Also the notes on emergency referral ("to outside emergency services"; the contract says Enterprise risk), on mandatory-change tooling (tracking sits in Shared services management) and the Knowledge Engineering notes naming technologies. | mgmt-finance-investor-relations, tech-team-management, tech-delivery-practices-tooling, tech-knowledge-engineering | tech-architecture-standards |
| B16 | `tech:event/adr-and-ddr-practice/decision-record-practice-approved` is proposed: the templates contract has no Exposed row for the decision record practice. `accessibility-practice-offered` and `agent-observability-tooling-offered` likewise have no contract row. | tech-knowledge-engineering, pt-product-ontology, pt-product-development, tech-delivery-practices-tooling | each other, tech-architecture-standards |
| B17 | `fault-warning-issued` (contract compatibility checking) is emitted to DevOps and no Product Team file consumes it: add it to delivery-pipeline-operation. | pt-product-development | tech-delivery-practices-tooling |
| B18 | The classification hand-back to Compliance is a decided contract row with no event. | pt-product-development | mgmt-risk-compliance |
| B19 | Five vendor advice events (counterpart Vendor management) cite the Sourcing & purchasing contract, which carries vendor advice only as a *Proposed* row. Open. Seven accepted Procurement Advisory contracts still call the advice row one-way (pt4-052 says two-way). | pt-finance, bss-procurement-advisory | each other |
| B20 | No Product Team Finance file consumes `shared-vendor-listed`: add consumes entries on request-contract and propose-order. The event cites a capability contract, not a contract between domains. The purchase-for-payment fact omits the above-limit case on both sides. | pt-finance | mgmt-shared-operations, mgmt-finance-investor-relations |
| B21 | Four operations still cite `pt.undecided.product-marketing-disclosure-gate`, which their contracts dropped: remove. The Management disclosure-gate policy still lists a Product Team's own messages as open. | pt-go-to-market | mgmt-strategy-governance |
| B22 | Marketing & Analytics Enablement: rename the fact "Approved review outcome" to "Review marks" in four withdraw operations (changes the lexicon); one rewording names the Privacy officer and the Regulatory advisor; `register-version-published` is proposed (mgmt3-054 unconfirmed). | bss-marketing-analytics-enablement | bss-data-management-security, bss-legal, mgmt-risk-compliance |
| B23 | Legal: the IP files say "Governance's event" where the contract names Product portfolio management; the Trade compliance officer note; the personal-data mismatch on `research-agreement-requested`. | bss-legal | mgmt-strategy-governance, mgmt-risk-compliance, bss-data-management-security |
| B24 | Member departure handover's long-absence input moves from "open" to Payroll & benefits (Human Resources 16). Member work shown at a walk: withheld in the Business Support contract (bss-116), open in the Management one. | mgmt-team-management | mgmt-human-resources, bss-coaching-advice |
| B25 | Management emergency declaration narrows the Technical referral to "an incident in its own tooling", which no decision settles. No event tells Business Support's Consensus decisions & escalation that its emergency referral was declared. | tech-team-management, mgmt-risk-compliance | each other, bss-team-management |
| B26 | New-hire onboarding's note should name Placed person admission (L1) as where the admission is recorded. | tech-talent-development | tech-team-management |
| B27 | "Grounded answers" exposes the correction notice but no event carries it; `hand-over-quality-results` names a different Technical subdomain than its contract; help-content-currency and customer-training-delivery lack a consumes entry for "the published language has changed". | pt-product-ontology, pt-customer-experience | each other, tech-knowledge-engineering |
| B28 | Whether to add events for the fault warning and for the adoption report back (Experimentation & Innovation). Open. | tech-experimentation-innovation | pt-product-evolution |
| B29 | Three notes on the Standards side and the billing requirements note; the vulnerability rating input is not waited for; the check result as accepted evidence (Delivery Practices & Tooling 6). | tech-architecture-standards, tech-delivery-practices-tooling | mgmt-shared-operations, mgmt-finance-investor-relations, bss-data-management-security |
| B30 | `bss:access/satisfaction-result-reading` still lists the People-practice trainer, against People Enablement 6. | bss-service-management | bss-people-enablement |
| B31 | Flag review, TMLU content and AI agents (C-04, K-09, privacy requirement 12): kind 6 on `tmlu-review/check-commitment-evidence`, `responsibility-cover-planning/list-single-holder-dependencies`, `team-risk-reporting/list-team-risks` and `propose-team-risk-report` (Technical), and `member-tmlu-agreement/propose-tmlu-draft` (Management); not flagged but raised: commitment matching read unattended (Technical and Product Team), TMLU review `with_person` (Business Support, Product Team). | bss-data-management-security | the four Team Management agents, pt-management |
| B32 | Flag review, unattended money operations against Shared Operations 15 and conflict 15: `billing-operations/issue-invoice` and `record-payment-collection`, `payment-dispute-handling/issue-chargeback-response`, `refund-and-credit-issuance/issue-credit-or-refund`. Does the decision reach recurring fees and operations outside Shared Operations? | bss-data-management-security | mgmt-finance-investor-relations, mgmt-shared-operations |
| B33 | Flag review, contract cells that the fix would contradict (accepted round 6 text): new-member-onboarding (members' commitments), payroll-processing (the employee's team), advancement-outcome-intake (role and team), engagement-measurement (signals marked `true`, cell "no"); the five board-reporting operations ("may be about a person"); the host-agreement fact marked differently in two Technical contracts. | bss-data-management-security | mgmt-team-management, mgmt-human-resources, mgmt-strategy-governance, tech-talent-development, tech-experimentation-innovation |
| B34 | Flag review, the other kind 5 rows with exact fixes (Legal's hold lifting and IP files, off-boarding feedback, delegated signing record, spend divergence, emergency access account, facilitation requests in the Product Team's TMLU files, outside-service contracting, continuity planning, product handover, retirement). | bss-data-management-security | the home agents named in `findings/flags-*.md` |
| B35 | The lines "the flags have not been reviewed by Data Management & Security" in many files go stale with this round: what replaces them? | several | bss-data-management-security |
| B36 | AI `with_person` reads what is said in coaching and in a facilitated discussion; the coaching-wall policy's open question 3 leaves it undecided, so it stays a proposal with the mode. | bss-data-management-security | bss-coaching-advice |
| B37 | Stale text found in accepted contracts, outside this round's files (policy non-conformance handling, permissions catalog maintenance, rule correctness review, shared-model fault notification, seven Procurement Advisory contracts, two personal-data cells): list for later work, not changed in this round. | several | all |
| B38 | Hand-written descriptions in `permissions.yaml` and `access-capabilities.yaml` were read in full by few reviewers (most searched them for stale wording). Is that enough for approval, or do they stay as they are, with the wrong ones found fixed? | several | all |

## Round 1: outcome

All 29 domain agents answered (`consent/`). Each consented to its own findings; a few rows were changed or withdrawn on new evidence, as each file says.

**Settled, no objection:**

- **A1 strict** (all 29): an operation that cites a draft code is proposed. Round 6 accepted every code a decided row uses, so a draft code sits on a *Proposed* row.
- **A2 strict** (28 hold it; Product Evolution holds narrow and can live with strict).
- **A4:** `open: true` becomes `open: false` where the note names only settled points; the fix cites the settling decision and is named per operation. A note that names evidence still needed or a figure still to be set does not qualify (Finance & Investor Relations).
- **A7 literal** (all 29): an event is decided by its own contract row. Added by Legal, with B5 and B17: an event whose id the contract marks *Proposed* is proposed.
- **A8** (Data Management & Security; the others defer): a decided cell: the mark follows it. A conditional cell ("yes where it names a person"): `true`, as a proposal. The same fact marked two ways in one file: align to `true`. A bare Open or *Proposed* cell: no flag. A decided "no" that a neighbouring contract contradicts: open, no fix.
- **A9 broad** (Data Management & Security and AI & Agent Engineering; the others defer): rule 8 of the runtime-access policy reaches every unattended operation, so `on_behalf_of` is `required` unless a rule 9 exception is recorded. Open, parked in the Technical domain map: the field names a role and rule 8 a person.
- **B4:** the tool check does not forbid removing the two approve operations (AI & Agent Engineering: F11 tests each command's own approval block; no shape requires an approve operation). Both are removed.
- **Part B otherwise:** consented or left open as raised, with these corrections: B9 is for mgmt-strategy-governance (the emitting file is Governance's); B10: risk-insight-issued and screened-candidates are consumed in Business Support's designs, and Strategy & Governance holds its fix for the counterparty financial findings event; B20: the `shared-vendor-listed` entry to the Product Team already cites the contract between domains and is decided, and only the entry to Business Support is proposed; B21 is five operations, and the code is retired at apply; B33: Data Management & Security withdrew to "open" the fixes that contradict an accepted contract cell (they go to the later-work list), and holds the board-reporting rows; B38: the hand-written descriptions stay as they are with the wrong ones found fixed, and the record says they were not read in full.

**Not settled:**

- **A3.** Strict is held by 24. Narrow is held by Service Management, Marketing & Analytics Enablement, Customer Experience, Financial Advisory (can live with strict) and Human Resources. Human Resources and Shared Operations each put the same middle reading: the field is read strictly, and where the open point is not the operation's own, the point moves to the file's `open_questions`, `open` becomes `false`, and the operation is decided.
- **A5.** Strict is held by 11, narrow by 13; 5 hold no reading. Data Management & Security, whose flags these are, holds: narrow for the personal-data cell only (the flag review covers it); retention and "when available" follow A6. Procurement Advisory would object to narrow without a recorded decision.
- **A6.** Strict is held by 18 (some for operations only), narrow by 11, most of them only where the finding names the decided part the operation uses and the *Proposed* part is plainly one it does not use.
- **B17.** Delivery Practices & Tooling objects: `fault-warning-issued` is not decided, because the accepted contract marks the event id *Proposed* (pt5-030); it consents to the consumes entry.

## Round 2: what each agent answers

Add a section "Round 2" to `consent/<your-agent-name>.md`, at most 15 lines. Hold your round 1 position unless there is new evidence; say only whether you **object** (with the source) to each reading below being the one reading for every domain. "I hold another reading but do not object" is a full answer.

- **A3-M (the middle reading of Human Resources and Shared Operations):** `open: true` always means proposed. Where the open point is not the operation's own, the home agent moves the point to the file's `open_questions`, sets `open: false`, and the operation is then decided if nothing else stands against it.
- **A5-D (Data Management & Security's reading):** a row whose only *Proposed* part is its personal-data cell does not make the operation or event proposed. A row whose *Proposed* part is retention or "when available" follows A6.
- **A6-S (strict):** an operation that cites a term or uses a row that is *Proposed* in part is proposed, and its note names the part.
- **A6-N (narrow):** such an operation is decided where the finding names the decided part it uses and the *Proposed* part is plainly one it does not use; otherwise it is proposed.
- **B17 (pt-product-development only):** do you accept that `fault-warning-issued` stays proposed on both sides?

## Round 2: outcome

All 29 agents answered. **No objection is left.**

- **A3-M:** no objection. `open: true` always means proposed. Where the open point is not the operation's own, the home agent moves it to the file's `open_questions`, sets `open: false`, and the operation is decided if nothing else stands against it. A figure still to be set, or evidence the operation rests on, is the operation's own point and does not move (Finance & Investor Relations).
- **A5-D:** no objection. A row whose only *Proposed* part is its personal-data cell does not make an operation or event proposed; the flag itself stays a proposal. Retention and "when available" follow A6. Procurement Advisory withdrew its conditional objection.
- **A6-S:** no objection from any agent. An operation that cites a term or uses a row that is *Proposed* in part is proposed, and its note names the part. **A6-N** met five objections resting on the brief ("an operation that cites one proposed term among decided ones is still proposed": Customer Experience, Management Team Management, Shared Operations, Delivery Practices & Tooling, Product Development), so A6-S is the one reading. The agents who read narrowly in step 1a re-read the rows they named before the apply.
- **B17:** Product Development accepts. `fault-warning-issued` stays proposed on both sides; the consumes entry is added as a proposed entry.
- **B9:** stays open (Strategy & Governance: its emits entry stands, Q-051; no source names the consuming Coaching & Advice operation). It goes to the later-work list.

The consent closed in two rounds. No facilitation and no escalation was needed.
