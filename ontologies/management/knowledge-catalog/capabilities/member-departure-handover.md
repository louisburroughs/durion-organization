---
id: mgmt:catalog/capability/member-departure-handover
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/member-departure-handover]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review on resignation, long absence, key-person dependency, break-glass access and the split of accounts and access; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/capability/offboarding
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/capability/responsibility-coverage-review
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
---

# Member departure handover

Reallocating a departing or long-absent Management Team member's responsibilities, planning cover for a long absence, and handing over the knowledge and open commitments that go with them.

Since the steward survey decision (Team Management 5), the handover **lists** the member's responsibilities and **carries out** the reallocation; who takes each responsibility is decided in [Responsibility allocation](responsibility-allocation.md), by the team's consensus. The graph description above still says "reallocating" and is to be reworded there.

The capability rests on the domain map (graph `basis: map`): the Responsibilities & TMLUs row reads "Also reallocating responsibilities and planning cover in a member's long absence". Nothing in this entry is agreed until its steward approves it.

## Where it sits

Responsibilities & TMLUs subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to four other subdomains:

- Membership & hiring (same domain): "destination of the gap that needs a new member".
- Project management (same domain): "destination of the open commitments to replan".
- Employment & separation (Human Resources): "close-out of the departing member's employment".
- Payroll & benefits (Human Resources): "administration of the leave in a long absence".

The first two are in the Team Management domain, where subdomains may share a model. The last two are in another domain, and the Management context map has no row between Responsibilities & TMLUs and any other subdomain ("Four of the five Team Management subdomains have no recorded links yet"); see open question 2.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- Contributing: Management Team membership steward (`mgmt:role/management-membership-steward`), "Intake of the resulting gap that needs a new member"; Management Team work coordinator (`mgmt:role/management-work-coordinator`), "Replanning of the departing member's open commitments".
- The departing or absent member, and the members who take on what is handed over, take part as members of the team. The graph has no role for the team's members as such.

## How it is done

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "AI can inventory open commitments and documented knowledge, but tacit knowledge and relationships pass between people."

## Starts when

- A Management Team member resigns, or Employment & separation tells the team that a member's employment is ending (`mgmt:journey/mgmt-member-departure-handover`, trigger). For a resignation the start is the receipt of the resignation in Membership & hiring (`mgmt:capability/member-resignation-intake`, whose graph relation to this subdomain reads "reallocation of the resigning member's responsibilities"). For any other departure the journey map records a gap: "that notice has no capability in this domain".
- A Management Team member is going to be, or is, absent for a long period (`mgmt:journey/mgmt-member-long-absence-cover`, trigger). What length makes an absence long is not defined.
- A member has become unavailable without notice and the situation is now known (`mgmt:journey/mgmt-sudden-unavailability-cover`, stage 4, the hand-off from the named deputies).

## Ends when

The member's responsibilities, knowledge and open commitments are reallocated (`mgmt:journey/mgmt-member-departure-handover`, outcome), or, for a long absence, the absent member's responsibilities are covered for the absence (`mgmt:journey/mgmt-member-long-absence-cover`, outcome). What it passes on when it ends:

- the listed responsibilities, to Responsibility allocation, which decides who takes each; the handover then carries the decision out;
- the open commitments to replan, to Project management, where commitment matching waits for the new allocation;
- a gap or unmatched work, back to Responsibility allocation; only a gap that reallocation has not closed goes to Membership & hiring, where Membership needs assessment works out the need (steward survey decision, Team Management 5);
- where the member cannot hand over: undocumented knowledge, reported to Membership & hiring; access nobody else holds, reported to Workplace technology & support (same decision; needs agreement from `mgmt-shared-operations`).

Outside this capability: the employment side of a departure (Employment & separation: offboarding, termination execution); the administration of the leave (Payroll & benefits); closing the member's accounts and recovering devices (Workplace technology & support, joiner and leaver setup); granting, reviewing and revoking access and retiring an identity (Business Support, Identity & access management); emergency access to critical accounts (Workplace technology & support, break-glass access custody); naming deputies ahead of time (Responsibility deputy cover); deciding whether the team needs a new member (Membership needs assessment) and opening a vacancy.

## Exceptions

Settled by the sources:

- **A gap decides nothing.** The need for a new member is not a consensus decision of its own and the only consensus before selection is the one to open the vacancy, after the team's own budget check (Management domain map, Decisions from review, 5 December 2026). A gap left by a departure is an input to the need, never a vacancy.
- **The handover is not the employment side.** A resignation passes to Employment & separation for the employment side; only the Management Team, in Employment & separation, ends employment (Decisions from review, "Where is a team member's resignation handled?"; [only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- **The handover is not the leave.** Administering the leave sits in Payroll & benefits; reallocating the absent member's responsibilities and planning cover sit in the member's own team (Decisions from review, "Where does a team member's long absence sit?").
- **The handover grants and removes no access.** Accounts are created and closed in Workplace technology & support, access is granted, reviewed and revoked in Business Support's Identity & access management, and emergency access to critical accounts is held in Workplace technology & support (Decisions from review, the split of 4 December 2026 and "Who holds emergency (break-glass) access ...").
- **The handover does not decide who takes a responsibility.** Responsibility allocation decides, by the team's consensus; the handover lists and carries out (steward survey decision, Team Management 5).
- **A member who cannot hand over.** The handover reports undocumented knowledge to Membership & hiring, and access nobody else holds to Workplace technology & support (same decision). It still grants and removes no access itself.

Not settled; each is an open question:

- Nobody in the team can take a responsibility on and no new member is in sight.
- The absent member returns: no capability names the return (`mgmt:journey/mgmt-member-long-absence-cover`, stage 5, gap).
- Whether the handover comes before or after access is removed.

## Rules it depends on

No rule about the handover itself is stated beyond the domain map's row and the decisions above; none is written here. The capability relies on:

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, invariant, draft): the handover never ends, settles or changes the member's employment.
- [Workplace technology within security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the closing of accounts sits in Workplace technology & support, under Business Support's policies.
- Management domain map, Decisions from review: "Where is a team member's resignation handled?"; "Where does a team member's long absence sit?"; "Who holds the company-wide view of key-person dependency? Nobody centrally. Each team manages its own"; "Who holds emergency (break-glass) access to critical accounts ...?"; the split of accounts and access (4 December 2026); the hiring decisions of 5 December 2026 (the need is not a consensus decision of its own). No catalog policy states these yet.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft), for the team's decision on who takes a responsibility, which the journey places in Responsibility allocation (open question 1). That entry is worded for a Product Team; for the Management Team the rule rests on the Management domain map (Consensus decisions & escalation).

## Used by

- `bss:journey/person-access-lifecycle`, "Granting, changing and removing a person's access", stage 6, Retirement of the identity and handover of shared secrets.
- `mgmt:journey/voluntary-separation`, "Closing out a resignation or retirement", stage 3, Handover of the member's responsibilities in the team.
- `mgmt:journey/death-in-service`, "Closing out employment after an employee's death", stage 4, Reallocation of responsibilities.
- `mgmt:journey/mgmt-member-departure-handover`, "Handing over a departing Management Team member's responsibilities", stage 3, Handover of knowledge, access and open commitments.
- `mgmt:journey/mgmt-member-long-absence-cover`, "Covering a Management Team member's long absence", stage 2, Planning of cover for the absent member's responsibilities.
- `mgmt:journey/mgmt-sudden-unavailability-cover`, "Stepping in when a Management Team member is suddenly unavailable", stage 4, Hand-off to the long-absence or departure journey once the situation is known.

## Specification

[`../specifications/member-departure-handover.feature`](../specifications/member-departure-handover.feature)

## Contract

[`../contracts/member-departure-handover.md`](../contracts/member-departure-handover.md) (draft)

## Personal data

That a member is leaving or is absent for a long period, which responsibilities and open commitments the member holds, and who takes them on are personal data, held in Responsibilities & TMLUs in the team's own records. None is stored in this repository. Why a member leaves or is absent is no part of the handover in any source; whether the team is ever given it is open (open question 6). A gap passed to Membership & hiring names a responsibility, not a person.

## Open questions

1. *Settled (steward survey decision, Team Management 5):* Responsibility allocation decides, by the team's consensus; the handover lists and carries out. The graph description of this capability still says "reallocating" and is to be reworded.
2. **Hand-overs with no context-map row.** No row carries: the notice from Employment & separation that a member's employment is ending for a reason other than resignation; the notice from Payroll & benefits that a member will be absent for a long period; the report from this subdomain to Workplace technology & support of access nobody else holds, which the decision of Team Management 5 now requires (needs agreement from `mgmt-shared-operations`); anything to Business Support's Identity & access management about shared secrets. Reported, not invented.
3. *Partly settled (steward survey decision, Team Management 5):* access nobody else holds is reported to Workplace technology & support. What the handover does about a shared secret the member holds but can still hand over, and whether it relates to Identity & access management, is not recorded.
4. **Order against the removal of access.** In `bss:journey/person-access-lifecycle` the leaver signal and revocation (stage 5) come before this capability (stage 6); in `mgmt:journey/voluntary-separation` (stages 3 and 5) and `mgmt:journey/mgmt-member-departure-handover` (stages 3 and 6) the handover comes before devices are recovered and accounts closed. Which order holds, and whether it differs for a termination, is not recorded.
5. **What makes an absence long.** No length is defined (the Technical glossary records the same gap).
6. **What the team is told** about a departure other than a resignation, or about a long absence, by whom and when (offboarding entry, open question 5; no row carries it).
7. *Settled (steward survey decision, Team Management 5):* when the member cannot hand over in person, undocumented knowledge is reported to Membership & hiring and access nobody else holds to Workplace technology & support.
8. **Where open commitments come from.** A member's commitments are in the member's TMLU; Management Team members have TMLUs (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026). Whether the handover reads them from [Member TMLU record keeping](member-tmlu-record-keeping.md) is not recorded; the recorded source is still the work plan in Project management.
9. **Return from a long absence.** No capability names handing responsibilities back (journey gap).
10. **A responsibility nobody can take and no hire in sight.** A gap reallocation has not closed goes to Membership & hiring (steward survey decision, Team Management 5); what is done while no hire is in sight is not recorded. A deadlock on the allocation follows the team's own route, which is outside this capability.
11. **Role question, parked:** who holds the Management Team responsibilities steward role (Management domain map, open question 7).
12. **Law.** Whether any law bears on reallocating the work of a person on protected leave, or on what a team may be told about a colleague's absence, is not in the RAG: US federal law and the states involved first, which are not listed; then Canada, federally and by province. No legal point is stated here.
