---
id: mgmt:catalog/capability/joiner-and-leaver-setup
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/joiner-and-leaver-setup]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs workplace technology and buys for the corporation; where granting a new employee's access sits, 4 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8; Equipping a new joiner)
  - ontologies/business-support/domain-models/domain-map.md (Identity & access management)
  - ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a person's access, stages 1 and 2)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
---

# Joiner and leaver setup

Equipping new people with devices and software when they join, and recovering devices and closing accounts when they leave.

**Scope of this draft.** Written for the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`), so it covers mainly the **joiner side: a new employee being set up**. Of the leaver side (recovering devices and closing accounts), which belongs to other journeys, only the order of steps set by decision (Shared Operations 14) is described here.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The device itself is issued in [Device provisioning and lifecycle](device-provisioning-and-lifecycle.md), in the same subdomain. 

**The split with Business Support** (decided 4 December 2026; Management domain map, Decisions from review, "Where does granting a new employee's access to company systems sit"). This capability creates the new employee's accounts and, with Device provisioning and lifecycle, issues the device, as part of joiner setup. Granting, reviewing and revoking access under the access policy sits in Business Support, in Identity & access management (`bss:capability/access-provisioning`); the access policy stays with Business Support (Security policy & risk). Joiner setup triggers access provisioning. "Staff access to any company system sits in Workplace technology & support" is read as the accounts and their administration; what an account may reach is granted in Identity & access management.

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: Workplace support agent (`mgmt:role/workplace-support-agent`; help to new people with first setup of their devices and software).
- In this journey's stage 8, Business Support's Access administrator (`bss:role/access-administrator`) works beside them on access.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-led and human-approved secondary mode. Provider: in-house. Reason given in the graph: joining and leaving trigger a fixed checklist of devices and accounts that code can run; a role holder confirms a leaver's access is closed. The confirmation named there concerns a leaver and is outside this draft.

## Starts when

Talent acquisition signals that a selected person has been taken on (trigger of *Equipping a new joiner*; graph: Talent acquisition is the "signal of new hires to equip"). The joiner signal goes on signing, and access follows by rule (decisions-steward-survey.md, Human Resources 6). In this journey it is stage 8, after the employee record is opened (stage 6) and payroll, tax withholding and benefits are set up (stage 7).

On the leaver side, it starts on the leaver signal from Offboarding (`mgmt:capability/offboarding`, Employment & separation), which triggers joiner and leaver setup, device recovery and access revocation for every leaver (Human Resources 2).

## Ends when

The new employee has a working device, accounts with the access their role needs, and the company software (outcome of *Equipping a new joiner*). In this journey the person is then handed to the team for onboarding (stage 9); the journey's outcome is that the person is "equipped, and handed to the team on the first day".

## Exceptions

Settled by a recorded decision:

- No per-joiner approval is asked for the company software: a standard bundle is installed. Only payroll, finance or billing access needs an approval, granted in Business Support's Identity & access management (decisions-steward-survey.md, Shared Operations 13).
- A licence the bundle needs is missing: a corporate purchase is started and the set-up waits for it (Shared Operations 13).
- A person leaves: access is revoked when the departure takes effect (Shared Operations 14; conflict 2); no account is closed, licence released or device wiped until the legal hold check clears, and each of those disposals checks holds again when it takes effect (conflict 25); and an account only the leaver held goes into break-glass custody in Workplace technology & support first (Shared Operations 14). Neither the team's handover nor the hold check delays revocation. The handover is planned within the notice period, before the departure; if it is unfinished at the departure, revocation still runs and the team continues from preserved records and break-glass custody (conflict 2). Order: revocation first and it does not move; then preservation, then the hold check, then each disposal (conflict 25).
- The one signal to Identity & access management: Human Resources publishes the leaver fact to this capability, and this capability sends the one signal to Identity & access management. No direct Human Resources to Identity & access management edge or row is drawn, and there is no second sender of the same request. The identity-before-accounts order is kept (conflict 1).
- A routine confirmation of a fact, such as equipment received or returned, stands on the role holder's confirmation alone (Shared Operations other 18).
- No account is created before the person's identity exists. The identity (the one durable record of who or what acts) is created and retired in Business Support's Identity & access management; the accounts made here are linked to it, at or before the new-hire account stage (Business Support decisions, Data Management & Security 2).
- A leaver, a move between teams, or a hire that does not go ahead after the setup has started: this capability triggers access revocation in Identity & access management (`bss:capability/access-revocation`) (Data Management & Security 8). For a leaver, revocation runs when the departure takes effect; the team's handover is planned to finish before then and does not delay it (conflict 2).
- Access a departing Management Team member holds and nobody else holds is reported here from the member's handover (Team Management 5), and is dealt with as a sole-held account (break-glass custody first, Shared Operations 14).

Not settled; each is an open question:

- The signal comes too late for the new employee to be equipped by the first day, or the device or the access is not ready by then. A device is usual, not a condition of the first day (Human Resources 6).
- The hire does not go ahead after the setup has started: access revocation is triggered (above); what happens to the device and the accounts already created is not recorded.
- The access asked for is not granted.

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry; the joiner signal carries facts about a person out of Human Resources. See Open questions.

## Used by

- `mgmt:journey/new-hire-employment`, stage 8, "Provision of devices and accounts".
- Also, per the graphs, and not covered by this draft: `mgmt:journey/workplace-joiner-equipping` (stage 3), `mgmt:journey/mgmt-member-hiring` (stage 7), `bss:journey/person-access-lifecycle` (stages 1 and 5), Business Support's onboarding of its own new member (stage 1), and on the leaver side `mgmt:journey/workplace-leaver-recovery`, `mgmt:journey/voluntary-separation`, `mgmt:journey/death-in-service`, `mgmt:journey/employee-transfer-between-teams`, `mgmt:journey/mgmt-member-departure-handover` and `mgmt:journey/signing-authority-change`.

## Specification

[`../specifications/joiner-and-leaver-setup.feature`](../specifications/joiner-and-leaver-setup.feature)

## Contract

[`../contracts/joiner-and-leaver-setup.md`](../contracts/joiner-and-leaver-setup.md) (draft)

## Open questions

1. **When the joiner signal is given, and what it carries.** The trigger is "a selected person has been taken on", but when a person counts as taken on is not recorded ([New-hire intake](new-hire-intake.md), open question 7). This journey puts the setup at stage 8, after the agreement, the eligibility verification and the record; eligibility is verified "before or at the start of work", and the person is to be equipped "on the first day". Decided (Human Resources 6): the joiner signal goes on signing, and access follows by rule. Which facts the signal carries (the person's identity, the published role, the team, the first day) is not stated either.
3. **Where granting a new employee's access sits. Answered on 4 December 2026: split** (Management domain map, Decisions from review; see Where it sits). The joiner setup creates the accounts and issues the device; Identity & access management grants, reviews and revokes access under the access policy; joiner setup triggers access provisioning. No longer a cross-team conflict.
4. The hand-over of the access request from Workplace technology & support to Identity & access management is carried on the row Workplace technology & support to Business Support ("the joiner signal ... and the accounts created; the leaver, move and hire-not-going-ahead signals, and a request to revoke a leaver's access at once"). No cross-domain contract is written for it yet (contract, open question 3).
5. "The access their role needs": whether "role" means the published role or the responsibilities the person holds in the team is not stated. The Business Support journey says "the access their responsibilities need" and records as a gap who in a manager-less team asks for or confirms a member's access.
6. Who is told that the new employee is equipped (Talent acquisition for the hand-over at stage 9, the team's own onboarding, or both), and whether the hand-over waits for it.
7. What happens when the new employee is not equipped by the first day, and what happens to the device and the accounts when the hire does not go ahead (access revocation is triggered, Data Management & Security 8).
8. Setting up company software is a stage of its own in *Equipping a new joiner* (`mgmt:capability/company-software-administration`) but that capability is not listed in stage 8 of this journey. Shared Operations 13 puts the standard bundle in joiner and leaver setup; whether company software administration installs it is not recorded.
9. The leaver side of this capability has only the order of steps from Shared Operations 14. Legal holds are handled in Business Support's Records management & retention (`bss:capability/legal-hold-handling`, as for [Equipment disposal](equipment-disposal.md)); its clearance reaches Workplace technology & support on the row from Business Support ("the legal hold check cleared for a leaver"). Decided: the leaver signal comes from Offboarding (Human Resources 2), and this capability triggers access revocation for a leaver, a move and a hire that does not go ahead (Data Management & Security 8); both are drawn: Employment & separation to Workplace technology & support (leaver signal) and Workplace technology & support to Business Support (revocation request).
