---
id: mgmt:catalog/capability/offboarding
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/offboarding]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Workplace technology & support; Decisions from review, "Who owns employment termination?", "Where is a team member's resignation handled?", "Where does granting a new employee's access to company systems sit")
  - ontologies/management/domain-models/context-map.md (Membership & hiring to Employment & separation; Product Teams, Business Support Team and Technical Team to Employment & separation, a team member's resignation)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/capability/joiner-and-leaver-setup
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-014)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-015)
---

# Offboarding

Closes out the employment of anyone who leaves, whether by resignation passed on by the member's team, retirement, termination or death, including pay, benefits and company equipment.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row; Decisions from review, "Who owns employment termination?": "employment agreements, the termination decision and its execution, and offboarding"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: the ending of pay and benefits sits in Payroll & benefits; the recovery of devices and accounts sits in Workplace technology & support (Shared Operations; see [Joiner and leaver setup](joiner-and-leaver-setup.md)); and a team member's resignation is received from, and passed on by, Membership & hiring in the member's own team (Product Team, Business Support Team, Technical Team or Management Team).

## Roles

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: Payroll and benefits administrator (final pay and ending of benefits); Workplace technology administrator (device recovery and account closure); Management Team membership steward (hand-over of a Management Team member's resignation).
- In the other teams' journeys, the team's Membership coordinator passes the resignation on.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: final pay, benefits and equipment steps are largely programmable; a person approves each close-out, and sensitive cases need human contact.

## Starts when

A person is leaving: a resignation has been passed on by the member's team, a termination has been decided and carried out, or the person retires or has died. In `mgmt:journey/collective-separation`, stage 7, it starts for each person separated in the measure, after [Termination execution](termination-execution.md).

## Ends when

The ending of the person's pay and benefits has been passed to Payroll & benefits, the recovery of devices and the closing of accounts have been asked of Workplace technology & support, and a person holding the accountable role has approved the close-out of the employment.

## Exceptions

Settled by recorded decisions:

- A resignation starts in the member's own team, in Membership & hiring, and passes to Employment & separation for the employment side (Management domain map, Decisions from review).
- Offboarding ends nobody's employment by decision. A team's removal of a member is not a departure from the company, and a termination reaches offboarding only once decided ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- Access is revoked in Business Support's Identity & access management when the departure takes effect; an unfinished handover or hold check does not delay it, and a handover still open continues from preserved records and break-glass custody (conflict 2). Accounts and devices are administered in Workplace technology & support (Decisions from review, 4 December 2026).
- Offboarding hands final pay to Payroll & benefits for every leaver, whatever the reason for leaving, and gives the leaver signal through joiner-and-leaver setup in Workplace technology & support, which sends the one signal to Identity & access management; there is no direct edge from offboarding to access revocation (conflict 1). Termination execution does not hand over final pay: it only carries out a recorded termination, which then reaches offboarding (steward survey Human Resources 2).
- A retirement follows the resignation route. Every resignation, a C-suite member's included, starts in the member's own team in Membership & hiring and passes to Employment & separation; for the CEO and CTO founder roles, Governance also takes it to the board (steward survey Human Resources 2, as amended).
- Exit feedback is not part of offboarding. It sits beside it, in [Exit feedback collection](exit-feedback-collection.md): voluntary, and asked before access is recovered (steward survey Human Resources 4).

Not settled; each is an open question:

- From whom a death reaches offboarding.
- After a death: "Who tells the team and how is not decided" (gap in `mgmt:journey/death-in-service`, stage 1), and payment to estates and beneficiaries (gap in stage 3).
- What the close-out does while company equipment is not returned. Who decides what follows is settled: when a leaver's device is not returned, Employment & separation decides any step with the person; a remote lock may follow at once and a remote wipe only after the legal hold check clears, both in Workplace technology & support (Board answer C-20, second confirmation cycle, 10 December 2026). When a device counts as not returned is policy content, not set.
- A close-out is asked for while pay, benefits or equipment are still outstanding.
- A sensitive case: the graph says such cases "need human contact"; what counts as one is not recorded.

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): the employment record of a person who has left is kept, not disposed of at close-out.
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the recovery of devices and closing of accounts are done under it, in Workplace technology & support.
- Legal holds and the retention schedule reach everything Durion holds; whoever holds the record carries them out (Management domain map, Decisions from review). Recorded; no catalog rule from this side.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.

## Used by

- `mgmt:journey/collective-separation`, stage 7, "Offboarding of each person".
- `mgmt:journey/termination`, stage 6, "Offboarding: removal of access, then recovery of devices" (open register-2 mgmt2-014: the same order as stage 6 of `mgmt:journey/voluntary-separation`, with the hold re-checked when the disposal takes effect); `mgmt:journey/voluntary-separation`, stage 2; `mgmt:journey/death-in-service`, stage 1. Both the termination and the voluntary separation journeys hand to `mgmt:journey/workplace-leaver-recovery`, which alone holds the hold-check stage (stage 5, "Check for legal holds before any disposal"; open register-2 mgmt2-015).
- `mgmt:journey/workplace-leaver-recovery`, stage 1, "Signal of offboarding"; `mgmt:journey/signing-authority-change`, stage 1, "Signal of the change"; `mgmt:journey/company-card-lifecycle`, stage 5; `mgmt:journey/mgmt-member-departure-handover`, stage 2.
- The other teams' journey maps: the passing of a resignation to Employment & separation (Product Team, Business Support Team, Technical Team) and the leaver signal and revocation in Business Support's person access lifecycle.

This entry was written for the first journey; the others are listed from the graph and the journey maps and not covered in detail.

## Specification

[`../specifications/offboarding.feature`](../specifications/offboarding.feature)

## Contract

[`../contracts/offboarding.md`](../contracts/offboarding.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 2): offboarding hands over final pay for every leaver and gives the leaver signal; termination execution only carries out a recorded termination.
2. The leaver signal: offboarding gives it (steward survey Human Resources 2); by what message is not recorded. *Settled in part* (fifth open register, mgmt5-009): to Workplace technology & support it carries only the person reference and the leaving date, never the reason. Several journeys start from a "signal of offboarding" (leaver recovery, signing-authority change, company-card withdrawal), and no context-map row runs from Employment & separation to Payables (the rows to Workplace technology & support and to Governance are drawn). *Proposed:* the term "leaver signal", mirroring the joiner signal in the Management glossary. Needs agreement from `mgmt-shared-operations`, `mgmt-strategy-governance`, `mgmt-finance-investor-relations` and `bss-data-management-security`.
3. Outside evidence is missing: what an employer owes or must tell a person who leaves (final pay and when it is due, continuation of benefits, notices), and what applies after a death, in the US (federal and each state where a person works) and in Canada. Listed as evidence needed in the run notes.
4. What closing out means for the employment record: `mgmt:journey/death-in-service` has a stage "Closing of the employee record" in employee record keeping; that capability's entry covers only opening the record.
5. **Closed** (Product Team Management 15): Employment & separation tells the member's team of every departure, the fact only, and the team sends no leaver signal; in a termination the team is told when the member is told, never before. Also settled: the leaver signal goes to Governance, so that signing authority is removed at once (Strategy & Governance 8), and on the signal access is revoked at once while closures wait for the legal hold check (Shared Operations 14).
6. Exit feedback: **closed** (steward survey Human Resources 4): beside offboarding, in exit feedback collection, asked before access is recovered.
7. What "retirement" is at Durion: nothing is recorded. It reaches offboarding by the resignation route (steward survey Human Resources 2).
8. Whether a close-out can be approved while equipment is not returned or a payment is outstanding.
9. No state model is written: when a person stops counting as an employee is not recorded (the same gap as at intake).
