---
id: mgmt:domain-model/review/survey-knock-on/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Human Resources (Management Team)

Domain agent `mgmt-human-resources`. Decisions: `ontologies/management/domain-models/decisions-steward-survey.md`, rows "Human Resources 1" to "Human Resources 20" (HR n below). HR 19 and HR 20 are "Same as" rows and were skipped. Only files of capabilities `part_of` the five Human Resources subdomains were edited. Every file stays `status: draft`, and each changed catalog file cites its decision rows in its sources. Paths are relative to `ontologies/management/`. "Entry, spec, contract, tool" means `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature`, `knowledge-catalog/contracts/<slug>.md` and `tools/operations/<slug>.yaml`.

No contract adds a new error code. Where a decision needs one, the contract either reuses an existing code or states the case with no code, and the code is listed under "Error codes needed".

`validate_catalog.py` and `validate_tools.py` were **not run** in this pass because no shell was available. Expect `validate_tools.py` to report permissions that do not match until pass 2 runs `generate_tools.py`:

- **Added:**
  - `new-hire-intake/hand-over-joiner-signal`
  - `payroll-tax-withholding/record-payroll-tax-registration`
  - `payroll-tax-withholding/record-new-hire-report`
  - `advancement-outcome-intake/withdraw-move`
- **Removed:**
  - `termination-execution/hand-over-final-pay-and-benefits`
  - `workforce-planning/approve-workforce-plan`

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| HR 1 | termination-decision: entry, spec, contract, tool | The CEO and CTO decide together by consensus, with no tie-breaker; a C-level termination goes to the board. Guarantee 7 added. The `termination-decider-not-named` row is removed, and the record operation is set `open: false` |
| HR 2, 4 | offboarding: entry, spec, contract, tool | Final pay is handed over for every leaver. A leaver signal goes to Workplace technology & support and to Identity & access management. Retirement follows the resignation route. A C-suite resignation starts in the member's team. Exit feedback is asked before access is recovered. Guarantees 8 to 10 added |
| HR 2 | termination-execution: entry, spec, contract, tool | Carries out a recorded termination only and hands over no final pay. Guarantees 3 and 4 rewritten. The operation `hand-over-final-pay-and-benefits` is removed |
| HR 2, 3, 4 | collective-separation-measures: entry, spec, contract, tool | People are named only after teams may offer places. Advance notice is a precondition. The measure hands nobody to Payroll & benefits, and everyone it separates is offered outplacement. Precondition 5 and guarantees 8 and 9 added |
| HR 3, 15 | workforce-planning: entry, spec, contract, tool | Envelopes are no longer an input, and consensus is the only approval. A plan that does not fit is cut and the gap goes to Capital planning. The plan informs and binds no one. A signalled measure is sized in aggregate. The operation `approve-workforce-plan` is removed |
| HR 15 | people-strategy: entry, spec, contract, tool | Consensus is the only approval, and the strategy informs and binds no one. The input is now the portfolio's team capacity needs. Guarantee 6 added |
| HR 4, 18 | outplacement-support: entry, spec, contract, tool | Offered to anyone Durion separates. Well-being chooses the provider, Procurement contracts it, and it is engaged in advance. The output to Procurement in the event is removed. Guarantee 6 added |
| HR 4 | exit-feedback-collection: entry, spec, contract, tool | Feedback is voluntary and is asked before access is recovered; teams receive aggregates only. Guarantees 7 to 9 added; the timing row and the to-a-team row are replaced |
| HR 4, 18 | well-being-programmes: entry, spec, contract, tool | Support starts at the announcement and covers those who leave and those who stay. It is delivered by outside providers that Organizational well-being chooses and Procurement contracts in advance. Guarantee 4 is rewritten and guarantee 8 added |
| HR 5 | complaint-intake: entry, spec, contract, tool | Accepts complaints from people outside the workforce. A peer disagreement is offered coaching. A complaint about a Governance member is a report about Governance, and a C-level report goes to the board. Guarantees 9 and 10 added; the non-employee row is removed |
| HR 5 | complainant-protection-and-support: entry, spec, contract, tool | Protection starts once, at intake (guarantee 6) |
| HR 5 | corrective-outcome-decisions: entry, spec, contract, tool | The investigator does not decide the outcome (guarantee 7). The deciding role is not named |
| HR 5 | governance-report-handling: entry, spec, contract, tool | The carve-out for a report about a Governance member. Guarantee 8 added, the route row removed, and the record operation set `open: false` |
| HR 6, 8, 10 | new-hire-intake: entry, spec, contract, tool | Intake waits for published conditions. The joiner signal goes on signing. Nobody is handed to a team before eligibility is verified. Every team uses the Product Team's route, and CEO and CTO founder-role hires go to the board. New operation `hand-over-joiner-signal` |
| HR 7 | payroll-tax-withholding: entry, spec, contract, tool | Covers payroll tax registration in a new state, state new-hire reporting and the federal default certificate. Guarantees 4 to 6 added. New operations `record-payroll-tax-registration` and `record-new-hire-report` |
| HR 7 | time-recording: entry, spec, contract, tool | Time is recorded for every employee (guarantee 6). The recording operation's guarantees and note are updated |
| HR 8, 9 | technical-team-placement: entry, spec, contract, tool | A placed person needs no further selection, and a self-selected Technical hire skips placement. Only role-changing outcomes come back by name. Guarantees 7 and 8 added; the input and error for own selection are removed |
| HR 3, 9 | employee-record-keeping: entry, spec, contract, tool | The record is held in the HR/payroll system: Payroll & benefits owns the data and Employment & separation records the facts. Headcount is read here. Guarantees 4 and 5 added |
| HR 9, 11 | hr-payroll-system-configuration: entry, spec, contract, tool | Pay moves by rule when a loaded rate takes effect, and only after the change is tested. Guarantee 6 is rewritten and guarantee 7 added; the row on current employees' pay is removed |
| HR 9, 10 | advancement-outcome-intake: entry, spec, contract, tool | Receives every agreed move, records the role after it, and pay changes only if the role does. The member must agree, and a move may be withdrawn before it takes effect. Precondition 3 and guarantees 5 to 7 added. New operation `withdraw-move` |
| HR 10, 11 | pay-and-reward-decisions: entry, spec, contract, tool | One published rate per role, applied by rule with no case approval. The yearly adjustment is a change to the frameworks, and pay moves when the loaded rate takes effect. A move that keeps the role changes no pay. Precondition 3 and guarantee 4 rewritten, guarantees 7 and 8 added, and the approval rows removed. The tool keeps its approve and decline operations until the graph's mode changes |
| HR 11, 12 | role-and-pay-frameworks: entry, spec, contract, tool | The yearly adjustment is agreed by consensus once costed. Competencies are published with each role. A team may request a role and the Management Team decides. The skills framework must fit the competencies. Announcements follow publication and name nobody. Guarantees 6 to 9 added |
| HR 12 | role-competency-definition: entry, spec, contract, tool | Published with the role. The skills framework must fit the competencies, and a team's request is decided by the Management Team. Guarantees 6 to 8 added; the skills-framework row is removed |
| HR 13 | bonus-payout: entry, spec, contract, tool | One route for every team, paid as each allocation arrives; the Management Team's allocation is paid only under board-approved rules. Before money moves, payroll checks the recorded decision, payroll status and the total, and nothing is paid while consensus fails. Precondition 4 and guarantees 5 and 6 added; the checks row is removed |
| HR 14 | payroll-processing: entry | The pay run's funding, release and payment split, remitting on time, and the profit-share split in the year of a move. The contract (set-up only) is unchanged |
| HR 2, 16 | leave-administration: entry, spec, contract, tool | The team is told the fact only, at the start of a long absence and at return. Health and leave enquiries go to a person first. Incident facts go to Compliance de-identified. Accommodation goes to Organizational well-being, and a non-return is recorded in Employment & separation. Final pay comes from offboarding. Guarantees 7 to 9 added; the non-return row is removed |
| HR 16 | employee-hr-enquiries: entry, spec, contract, tool | Health and leave enquiries go to a person first (guarantee 6) |
| HR 17 | engagement-measurement: entry, spec, contract, tool | Signals come from anonymous surveys and are shared in aggregate only, benefits advisers included. Coaching patterns are taken in only after a privacy check. Guarantees 6 and 7 added; the within-Human-Resources row is removed |
| HR 17 | retention-risk-review: entry, spec, contract, tool | A ready member long unselected gets one of three responses: noting, a suggestion, or action within published rates. Signals are used in aggregate. Guarantees 8 and 9 added; two undecided rows are removed |
| HR 17, 18 | benefits-programme-design: entry, spec, contract, tool | Well-being chooses providers, Procurement contracts them, and they are engaged in advance. A plan is offered only with a plan document and named fiduciaries. A failed renewal extends the current plans, and advisers receive aggregates only. Precondition 3 and guarantees 6 to 8 added |
| HR 18 | benefits-administration: entry, spec, contract, tool | A failed renewal leaves enrolments in the current plans (guarantee 4) |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| HR 1 | Management | `termination-decision`: `owned_by` the CEO and the CTO together, and the board for a C-level termination. `mgmt:journey/termination` stage 4 names the deciders (applied) |
| HR 2 | Management | Remove `termination-execution triggers payroll-processing` and `termination-execution triggers benefits-administration`. Remove `payroll-processing precedes offboarding` and `benefits-administration precedes offboarding`. Add `offboarding triggers payroll-processing`, `offboarding triggers mgmt:capability/joiner-and-leaver-setup` (and device recovery in `mgmt:capability/device-provisioning-and-lifecycle`) and `offboarding triggers bss:capability/access-revocation` (applied) |
| HR 2 | Management | `mgmt:journey/voluntary-separation` stage 4 and `mgmt:journey/death-in-service` stage 3: replace `termination-execution` with `offboarding`. Remove the `leave-administration parallel_with termination-execution` edge (applied) |
| HR 4 | Management | `mgmt:journey/voluntary-separation`: exit feedback (stage 6) moves before access revocation (stage 5); add `exit-feedback-collection precedes bss:capability/access-revocation` (applied) |
| HR 3, 4 | Management | `mgmt:journey/collective-separation`: final pay (stage 6) moves after offboarding, and well-being support moves to stage 4 (the announcement). Confirm `workforce-planning triggers collective-separation-measures` (applied) |
| HR 15 | Management | `workforce-planning`: remove `requires mgmt:capability/capital-allocation`. The mode reason ("a role holder approves") now states an old position: consensus is the only approval. `mgmt:journey/people-strategy-and-workforce-planning` stage 1 drops the funding envelopes (applied) |
| HR 5 | Management | `complaint-intake` description: accepts complaints from more than employees. `corrective-outcome-decisions`: the `owned_by` employee-relations investigator states an old position, and no deciding role is named (applied) |
| HR 7 | Management | Close the stage 7 gap in `mgmt:journey/tax-obligation-in-new-jurisdiction` and in `mgmt:journey/new-hire-employment` (registration and new-hire reporting sit in Payroll tax withholding) (applied) |
| HR 8 | Technical, Management | Close the own-selection gaps in `tech:journey/new-hire-onboarding-and-assessment` stage 1, `mgmt:journey/technical-team-placement` stage 2 and `tech:journey/graduate-and-developing-employee-placement` stage 2 (applied: technical: the gaps at `tech:journey/new-hire-onboarding-and-assessment` stage 1 and `tech:journey/graduate-and-developing-employee-placement` stage 2 removed) |
| HR 9 | Management | `employee-record-keeping` description: the record is held in the HR/payroll system (applied) |
| HR 10 | Management | `advancement-outcome-intake` description: every agreed move between teams, not only the Technical Team's outcomes. Close the gap at `mgmt:journey/employee-transfer-between-teams` stage 1 (applied) |
| HR 11 | Management | `pay-and-reward-decisions`: the mode (AI-led and human-approved) and its reason ("each individual pay or reward decision still needs an accountable person's approval") now state an old position, and deterministic fits the decision. `mgmt:journey/yearly-pay-rate-adjustment`: the adjustment is a change in Role and pay frameworks, agreed by consensus once costed. `mgmt:journey/hr-payroll-system-change` stage 4: testing is required, and no capability covers it (applied) |
| HR 12 | Management, Technical | Close the gaps at `mgmt:journey/new-role-request` stage 4 and `tech:journey/technical-skills-framework-upkeep` stage 5. Add `role-competency-definition precedes role-and-pay-frameworks` as a requirement, since a role is published with its competencies (applied: technical: gap at `tech:journey/technical-skills-framework-upkeep` stage 5 removed) |
| HR 13 | Management | `mgmt:journey/profit-share-bonus-payout` stage 3: the checks gap is closed (recorded decision, payroll status, total) (applied) |
| HR 14 | Management | `payroll-processing` secondary-mode reason ("a role holder approves each pay run before money moves") states an old position: Capital planning approves and releases the funding and Payables pays (`mgmt:journey/payroll-run`) (applied) |
| HR 16 | Management | `mgmt:journey/long-absence` stage 6: accommodation sits in Organizational well-being, and no capability names it. Close the team-notice gaps for a long absence (applied) |
| HR 17 | Management, Technical | Close the gaps at `tech:journey/unselected-ready-member` stage 5 and `mgmt:journey/engagement-and-retention-review` stage 1 (applied: technical: gap at `tech:journey/unselected-ready-member` stage 5 removed) |
| HR 18 | Management | `well-being-programmes` provider (in-house) may need review now that outside providers deliver support. In `mgmt:journey/benefits-programme-renewal`, provider choice sits in Organizational well-being and contracting in Procurement (not applied: the benefits-programme-renewal stages already state it; "may need review" for the well-being provider names no exact change) |

## Error codes needed

The "Retire" rows list codes that no Management catalog or tool file uses any more.

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| HR 3 | Management | `mgmt.not-ready.redeployment-offers-not-open` | People affected by a collective measure are to be named before teams may offer places (applied) |
| HR 6 | Management | `mgmt.not-ready.eligibility-not-verified-before-hand-over` | A hire is to be handed to the team before employment eligibility is verified (applied) |
| HR 10 | Management | `mgmt.not-ready.member-has-not-agreed-to-move` | A move between teams is put to intake without the member's agreement (applied) |
| HR 10 | Management | `mgmt.withdrawn.move-withdrawn-before-effect` | A received move is withdrawn before it takes effect (applied) |
| HR 11 | Management | `mgmt.not-ready.loaded-rate-not-in-effect` | A changed rate is to be paid before it has been tested and taken effect. Pay and reward decisions reuses `mgmt.not-ready.published-rates-not-available` meanwhile (applied) |
| HR 12 | Management | `mgmt.not-ready.yearly-adjustment-not-costed` | The yearly adjustment is put for agreement before it is costed (applied) |
| HR 12 | Management | `mgmt.declined.skills-framework-does-not-fit-competencies` | The Technical Team's skills framework does not fit the published competencies (applied) |
| HR 13 | Management | `mgmt.not-ready.bonus-allocation-decision-not-recorded` | An allocation arrives whose consensus decision is not recorded, or whose consensus failed (applied) |
| HR 13 | Management | `mgmt.not-ready.profit-rules-not-board-approved` | The Management Team's allocation is to be paid without board-approved profit rules (applied) |
| HR 18 | Management | `mgmt.not-ready.plan-document-or-fiduciaries-missing` | A plan is to be offered without a plan document or named fiduciaries (applied) |
| HR 1 | Management | `mgmt.undecided.termination-decider-not-named` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.termination-decider-not-named) |
| HR 2 | Management | `mgmt.undecided.settlement-without-termination-decision` | Retire: no longer used (applied) |
| HR 15 | Management | `mgmt.undecided.workforce-needs-exceed-funding-envelopes` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.workforce-needs-exceed-funding-envelopes) |
| HR 15 | Management | `mgmt.declined.workforce-plan-not-accepted` | Retire: no longer used (applied) |
| HR 4 | Management | `mgmt.undecided.exit-feedback-timing` | Retire: no longer used (applied) |
| HR 4 | Management | `mgmt.undecided.exit-feedback-to-a-team` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.exit-feedback-to-a-team) |
| HR 5 | Management | `mgmt.undecided.complaint-from-non-employee` | Retire: no longer used (applied) |
| HR 5 | Management | `mgmt.undecided.report-about-governance-member-route` | Retire: no longer used (applied) |
| HR 7 | Management | `mgmt.undecided.payroll-tax-registration-in-new-state` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.payroll-tax-registration-in-new-state) |
| HR 11 | Management | `mgmt.undecided.loaded-rate-and-current-employees-pay` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.loaded-rate-and-current-employees-pay) |
| HR 13 | Management | `mgmt.undecided.bonus-allocation-checks-not-defined` | Retire: no longer used in the catalog; the tool `bonus-payout.yaml` no longer lists it (not applied: still used outside errors.md, so kept: undecided.bonus-allocation-checks-not-defined) |
| HR 17 | Management | `mgmt.undecided.response-to-long-unselected-member` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.response-to-long-unselected-member) |
| HR 17 | Management | `mgmt.undecided.engagement-signals-shared-within-human-resources` | Retire: no longer used in the Management catalog or tools; cited only in a Technical review note (not applied: still used outside errors.md, so kept: undecided.engagement-signals-shared-within-human-resources) |
| HR 17 | Management | `mgmt.undecided.workforce-facts-for-benefits-design` | Retire: no longer used (not applied: still used outside errors.md, so kept: undecided.workforce-facts-for-benefits-design) |
| HR 11 | Management | `mgmt.declined.pay-and-reward-decision-not-approved`, `mgmt.not-ready.pay-and-reward-decision-not-approved` | Retire once the graph's mode for Pay and reward decisions changes; only the tool's approve and decline operations still use them (not applied: still used outside errors.md, so kept: declined.pay-and-reward-decision-not-approved, not-ready.pay-and-reward-decision-not-approved) |
| Finance 3 (Product Team; pass 2) | Management | `mgmt.declined.bonus-allocation-item-failed-check` | A bonus allocation fails a fact check (person not a member of the allocating team, or the total over the team's bonus portion); the item is returned with its reasons and the rest is paid. Placeholder "Code to be added" in `bonus-payout.md` (applied) |
| Finance 3 (Product Team; pass 2) | Management | `mgmt.undecided.bonus-corporate-rules-not-defined`, `mgmt.undecided.bonus-allocation-exceeds-bonus-portion` | Retire: no longer used in the Management catalog or tools (a Product Team review note and competency questions still cite them) (not applied: still used outside errors.md, so kept: undecided.bonus-corporate-rules-not-defined, undecided.bonus-allocation-exceeds-bonus-portion) |

## Context-map links implied

Teams are Management unless another team is named.

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| HR 2 | Employment & separation | Workplace technology & support | Leaver signal (device and account recovery) | Published event (applied, already present) |
| HR 2 | Employment & separation | Identity & access management (Business Support) | Leaver signal (access revocation) | Published event (not applied: business-support, conflicts with DMS 2, 8 and the existing row: Business Support receives the joiner and leaver signals from Workplace technology & support) |
| HR 6 | Talent acquisition | Workplace technology & support | Joiner signal, on signing | Published event (applied, already present) |
| HR 6 | Talent acquisition | Identity & access management (Business Support) | Joiner signal, on signing | Published event (not applied: business-support, conflicts with DMS 2, 8 and the existing row: Business Support receives the joiner and leaver signals from Workplace technology & support) |
| HR 2 | Membership & hiring | Governance | Resignation of the CEO or CTO founder role, taken to the board | Customer/supplier (applied, already present) |
| HR 3 | Product portfolio management | Talent acquisition | Signal of a collective measure | Published event (applied, already present) |
| HR 3 | Membership & hiring (Product, Business Support, Technical and Management Teams) | Employment & separation | Places offered to people affected by a collective measure | Customer/supplier (applied: technical) (applied: product-team) (applied: business-support) (applied: management, already present) |
| HR 15 | Talent acquisition | Capital planning | Funding gap of a cut workforce plan | Customer/supplier (applied, already present) |
| HR 15 | Talent acquisition | Consensus decisions & escalation | Draft people strategy and workforce plan for consensus | Customer/supplier (applied, already present) |
| HR 4 | Talent retention | Every team's Membership & hiring | Exit feedback in aggregate | Published language (applied: technical) (applied: product-team) (applied: management, already present) |
| HR 4, 18 | Organizational well-being | Procurement | Choice of benefits, well-being and outplacement providers; contract held by Procurement | Customer/supplier (applied, already present) |
| HR 4, 18 | Outplacement providers (external) | Employment & separation | Outplacement services | Anti-corruption layer (applied: management, already present) |
| HR 5 | Employment & separation | Team & individual coaching (Business Support) | Coaching offered for a peer disagreement | Customer/supplier (applied: business-support) (applied: management, already present) |
| HR 5 | Employment & separation | Governance (the board) | Report about a C-level executive | Customer/supplier (applied, already present) |
| HR 7 | Payroll & benefits | State tax and unemployment authorities (external) | Payroll tax registration | Anti-corruption layer (applied: management, already present) |
| HR 7 | Payroll & benefits | State new-hire reporting agency (external) | New-hire report | Anti-corruption layer (applied: management, already present) |
| HR 8 | Membership & hiring (Business Support and Technical Teams) | Talent acquisition | Selected hire, by the Product Team's route | Customer/supplier (applied: technical) (applied: business-support) (applied: management, already present) |
| HR 9 | Onboarding & capability assessment (Technical Team) | Talent retention | Role-changing outcomes, by name | Published language (applied: technical) (applied: management, already present) |
| HR 10 | Membership & hiring (Product, Business Support and Management Teams) | Talent retention | Agreed move between teams, the member's agreement, withdrawal | Customer/supplier (applied: product-team) (applied: business-support) (applied: management, already present) |
| HR 12 | Membership & hiring (each team) | Talent acquisition | Request for an unpublished role | Customer/supplier (applied: technical) (applied: product-team) (applied: business-support) (applied: management, already present) |
| HR 12 | Talent acquisition | Brand & corporate communications | Frameworks published, for announcement (names nobody) | Published event (applied, already present) |
| HR 12 | Technical skills framework (Technical Team) | Talent acquisition | Skills framework, read to check its fit | Published language (applied: technical) (applied: management, already present) |
| HR 13 | Profit-share allocation (Business Support, Technical and Management Teams) | Payroll & benefits | Bonus allocations (only the Product Team's row exists) | Customer/supplier (applied: technical) (applied: business-support) (applied: management, already present) |
| HR 13 | Governance | Payroll & benefits | Board-approved profit rules for the Management Team's allocation | Published language (applied, already present) |
| HR 16 | Payroll & benefits | Responsibilities & TMLUs (each team) | Fact of a long absence and of the return | Published event (applied: technical) (applied: product-team) (applied: business-support) (applied: management, already present) |
| HR 16 | Payroll & benefits | Compliance | De-identified incident facts | Customer/supplier (applied, already present) |
| HR 17 | Team & individual coaching (Business Support) | Organizational well-being | Coaching patterns after a privacy check | Published language (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| HR 11 | Management | The Talent retention row ("pay and reward decisions ... including the yearly inflation adjustment") now states an old position: the yearly adjustment changes the frameworks in Talent acquisition (applied) |
| HR 1 | Management | "Who decides a termination" is closed. The termination decision is reserved to the CEO and the CTO together, and to the board for a C-level termination (applied: already recorded in the Decisions from review row of 7 December 2026) |
| HR 9 | Management | Open question on whether the eligibility and background-check records are part of the employment record (open question 8): the record is now said to sit in the HR/payroll system. Partly closed only (applied) |
| HR 5 | Management | The Employment & separation row's "a complaint about a Management Team member unless the complaint is about a C-level executive": a report about a Governance member is now a report about Governance. Check the wording (not applied: "check the wording" names no change; the row already reads consistently with the decision) |
| HR 18 | Management | The Organizational well-being row should name provider choice for benefits, well-being and outplacement; contracting sits in Procurement (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| HR 5 | `mgmt-strategy-governance` | knowledge-catalog/capabilities/management-member-complaint-intake.md and its contract | The Governance-member carve-out, and C-level reports to the board |
| HR 2, 6 | `mgmt-shared-operations` | joiner-and-leaver-setup, device-provisioning-and-lifecycle (entry, contract, tool) | Triggered by the joiner signal on signing and by the leaver signal from offboarding |
| HR 4, 18 | `mgmt-shared-operations` | Procurement capabilities (corporate purchasing, vendor management) | Holds the benefits, well-being and outplacement provider contracts, engaged in advance |
| HR 2, 6 | `bss-data-management-security` | access-revocation, access-provisioning | Triggered by the leaver and joiner signals |
| HR 2 | `mgmt-team-management` | Resignation and member-departure capabilities | A C-suite resignation starts in the member's team; for the CEO and CTO, Governance takes it to the board (applied) |
| HR 7, 14 | `mgmt-finance-investor-relations` | Statutory financial filing; payroll funding (Capital planning, Payables); profit-share eligibility rule (Accounting & financial reporting) | Registrations other than payroll tax stay in Statutory financial filing. Capital planning approves and releases funding, and Payables pays. The time-split rule for a year with a move |
| HR 8, 9 | `tech-talent-development`, `tech-team-management` | technical-team placement intake; onboarding & capability assessment; advancement-and-transfer-reporting contract; `tech.undecided.placement-or-own-selection` | No further selection for a placed person, and a self-selected hire skips placement. Only role-changing outcomes cross by name |
| HR 12 | `tech-talent-development` | technical-skills-framework (entry, contract, tool) | The framework must fit the published competencies; `mgmt.undecided.competencies-and-technical-skills-framework` can be dropped there |
| HR 15 | `pt-management`, `bss-team-management`, `tech-team-management` | need-identification slot fillers | The people strategy and workforce plan inform and bind no one (applied for `pt-management`) |
| HR 10 | `pt-management`, `bss-team-management`, `tech-team-management`, `mgmt-team-management` | Member transfer, exchange and rebuild capabilities | Every agreed move is reported to Advancement outcome intake, with the member's agreement and any withdrawal (not applied by mgmt-team-management: Team Management has no transfer, exchange or rebuild capability) (applied by pt-management to member exchange and Technical Team member selection; not to team rebuild cooperation: in a rebuild the move is made in Product portfolio management, and which side reports it is not recorded) |
| HR 13 | `pt-finance`, `bss-team-management`, `tech-team-management`, `mgmt-team-management` | Profit-share allocation capabilities | One route to Bonus payout, with a recorded decision; nothing while consensus fails (applied: mgmt-team-management) |
| HR 16 | `pt-management` | knowledge-catalog/contracts/long-absence-cover.md | The team is told the fact only, at start and at return. A non-return is recorded in Employment & separation (`mgmt.undecided.no-return-from-long-absence` no longer used on the Management side) (applied) |
| HR 12 | `bss-people-enablement` | Cross-domain contract `talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks` (Management catalog, owned by the Management side) | Its Exposed table should add the role competencies (not applied: the file is in the Management catalog and owned by the Management side (Talent acquisition), not a People Enablement file; for `mgmt-human-resources`) |
| HR 17 | `bss-coaching-advice` | Coaching pattern outputs | Patterns reach Organizational well-being only after a privacy check |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| HR 11 | Pay and reward decisions keeps its approve and decline operations. The graph's mode (AI-led and human-approved) requires an approval in the tool design, and the brief keeps the mode unchanged |
| HR 5 | Corrective outcome decisions: the decision says the investigator does not decide, but no deciding role is named |
| HR 11 | The decision requires testing before a loaded rate takes effect; no capability covers the testing |
| HR 14 | Payroll processing's contract and tool cover only the set-up of a new employee, so the pay-run decision is recorded in the entry only |
| HR 16 | The notice to a member's team goes to one of four teams' Responsibilities & TMLUs. No context-map row names it, so the tool output stays `open`. No capability in Organizational well-being names accommodation |
| HR 10, 12, 13 | Moves, role requests and bonus allocations from teams other than the Product Team have no context-map row, so the tools name only the existing source |
| HR 12, 13, 18 | Several guarantees have no error code (see "Error codes needed"). Contracts state the case without a code until the codes are added |
| HR 15 | `mgmt.undecided.membership-need-and-workforce-planning` is still used in `common-need-identification` (Team Management's slot), so it is not listed for retirement |
| All | `validate_catalog.py` and `validate_tools.py` could not be run (no shell). Permission files will not match until pass 2 runs `generate_tools.py` |

## Pass 2: rows from other domains

Paths are relative to `ontologies/management/`. Every changed catalog file cites the decision in its sources and stays `status: draft`. `validate_catalog.py` and `validate_tools.py` were again **not run** (no shell in this session). One operation was added (`offboarding/issue-departure-notice-to-team`), so `generate_tools.py` must reassemble the permissions. Codes now unused on the Management side: `mgmt.undecided.incident-facts-identifying-a-person` (still in Compliance's `compliance-to-organizational-well-being-health-and-safety-obligations.md`; Risk & Compliance lists it for retirement) and `mgmt.undecided.team-notification-of-departure` (still in Team Management's `member-departure-handover` contract and tool, so not for retirement). Context-map links these rows imply and that no row carries yet: Candidate screening support (Business Support) to Talent acquisition, the applicant record (listed by `pt-management`); Employment & separation to each team's Membership & hiring, notice of a departure (listed by `pt-management`); Employment & separation to Governance, the leaver signal; Employment & separation to Team Management's Responsibilities & TMLUs and Project management, the cover notice (listed by `mgmt-team-management`); Payroll & benefits to each team's Profit participation allocation, a failing bonus item.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-coaching-advice` | Coaching & Advice 11 | knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md; knowledge-catalog/contracts/retention-risk-review.md | Policy point 4: anonymised patterns are bound by the aggregate-only rule too. Contract guarantee 9 and Rules enforced cite it |
| `bss-data-management-security` | Data Management & Security 18 | none | Not applied: no Human Resources entry is research or assessment work in the decision's journeys, and the row names no file |
| `bss-financial-advisory` | Financial Advisory 1 | knowledge-catalog/contracts/pay-and-reward-decisions.md; knowledge-catalog/contracts/role-and-pay-frameworks.md | The planned yearly adjustment is costed in Pricing, budgeting & expense advisory, not cost allocation (input rows; "the costing source is not named" replaced) |
| `bss-financial-advisory` | Financial Advisory other 16 | knowledge-catalog/contracts/aggregate-people-risk-reporting.md | Guarantee 7: aggregates only; readiness findings stay in the Technical Team's record |
| `bss-people-enablement` | People Enablement 6 | none | Not applied: the stage is in the graph, and "may move" names no exact change |
| `bss-procurement-advisory` | Procurement Advisory other 12 | knowledge-catalog/contracts/aggregate-people-risk-reporting.md | Inputs: contributors supply aggregates; guarantee 7: the compile step reads no individual records; open question 2 narrowed |
| `bss-team-management` | Team Management 3 | knowledge-catalog/contracts/new-hire-intake.md; knowledge-catalog/specifications/new-hire-intake.feature | Guarantee 11 and a scenario: a Business Support hire is received only from the team |
| `bss-team-management` | Team Management 17 to 20 | none | Not applied: names no Human Resources file or exact change |
| `mgmt-risk-compliance` | Risk & Compliance 3 | knowledge-catalog/contracts/conditions-of-employment-publication.md | Insurers' conditions come from Insurance programme management, the risk position's from Risk assessment and treatment through it; precondition 2 |
| `mgmt-risk-compliance` | Risk & Compliance 7 | knowledge-catalog/contracts/aggregate-people-risk-reporting.md; knowledge-catalog/contracts/workplace-health-and-safety.md; knowledge-catalog/capabilities/workplace-health-and-safety.md; tools/operations/workplace-health-and-safety.yaml | Small groups merged or withheld with the reason given; named evidence the law requires stays in Human Resources; incident facts identify nobody (output no longer personal data; undecided row removed; `hand-over-incident-facts` closed, guarantee 8) |
| `mgmt-risk-compliance` | Risk & Compliance 15 | none | Not applied: a context-map row is the cartographers' work, and no Employment & separation capability is named to send a claim |
| `mgmt-shared-operations` | Shared Operations 12 | knowledge-catalog/contracts/hr-payroll-system-configuration.md | Guarantee 8: Payroll & benefits states and accepts requirements before sourcing, with a security and data check, confirms access and keeps or disposes of its records; no scenario yet |
| `mgmt-shared-operations` | Shared Operations 14 | knowledge-catalog/contracts/offboarding.md; specifications/offboarding.feature; capabilities/offboarding.md; tools/operations/offboarding.yaml | Guarantee 11 and a scenario: access revoked at once, closures wait for the legal hold check, sole-held accounts to break-glass custody |
| `mgmt-strategy-governance` | Strategy & Governance 8 | same offboarding files | Leaver signal also to Governance (new output, guarantee 12, scenario; `request-leaver-recovery` output to `mgmt:subdomain/governance`) |
| `mgmt-team-management` | Team Management 8, 9 | knowledge-catalog/contracts/complaint-intake.md; specifications/complaint-intake.feature; capabilities/complaint-intake.md | Whole-team complaints received here; Governance-person complaints from the Management Team handled as reports about Governance; C-level to the board (guarantee 11, precondition 2, scenario) |
| `mgmt-team-management` | Team Management 11 | knowledge-catalog/contracts/complaint-investigation.md; specifications/complaint-investigation.feature | Cover notice output and guarantee 8, with a scenario. No tool operation added for it |
| `pt-finance` | Finance 3, 4 | knowledge-catalog/contracts/bonus-payout.md; specifications/bonus-payout.feature; capabilities/bonus-payout.md; tools/operations/bonus-payout.yaml | Fact checks only (current employee, team member, total within the bonus portion); a failing item returned with reasons, the rest paid; "nothing allocated" and corrections accepted; corporate rules not tested. Code for the failing item listed under "Error codes needed" |
| `pt-management` | Management 3 | knowledge-catalog/contracts/new-hire-intake.md; knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md | Applicant record transferred directly from Candidate screening support on the team's hand-over; open questions narrowed |
| `pt-management` | Management 14 | complaint-intake files (above) | Guarantee 12 and a scenario: a complaint from coaching is brought by the person, except where law puts the employer on notice |
| `pt-management` | Management 15 | offboarding and termination-execution files (contract, specification, entry, tool) | The team is told every departure, the fact only, and in a termination when the member is told; new operation `offboarding/issue-departure-notice-to-team`; `termination-execution/hand-over-to-offboarding` gains the notice; the undecided code dropped from both |
| `pt-management` | Management 16 | knowledge-catalog/contracts/leave-administration.md | Open question 7 added only: the non-return notice is not written because which Management subdomain sends it is not settled |
| `pt-product-evolution` | Product Evolution 20, 17 | none | Not applied: names no exact change; well-being sourcing was carried by Human Resources 18; "people's assessments in the Management Team's employee record" (PE 17) conflicts with Human Resources 9 and Talent Development 5 |
| `tech-talent-development` | Talent Development 5 | knowledge-catalog/contracts/advancement-outcome-intake.md | Named only for advancement and transfer, counts otherwise; persistent mentor shortfall as a count; guarantee 8: no notice from the hand-over |
| `tech-talent-development` | Talent Development 5 (move notice) | none needed | No Management file cited `tech.undecided.move-notice-to-management-not-defined`; the transfer's source is stated in advancement-outcome-intake, guarantee 8 |
| `tech-talent-development` | Talent Development 7 | none | Not applied: conflicts with Human Resources 8 as carried in technical-team-placement ("a placed person needs no further team selection"; guarantee 3, a role holder decides the placement). Whether admission by consensus is a further selection is for the steward |
| `tech-talent-development` | Talent Development 2 | knowledge-catalog/contracts/role-and-pay-frameworks.md | Output to Advancement criteria definition; `tech:capability/advancement-criteria-definition requires role-and-pay-frameworks` row; the two frameworks drafted in parallel |
