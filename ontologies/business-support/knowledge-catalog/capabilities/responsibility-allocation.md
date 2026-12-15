---
id: bss:catalog/capability/responsibility-allocation
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/responsibility-allocation]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Responsibilities & TMLUs"; Decisions from review, "Where does a team member's long absence sit?", "Who keeps TMLU records?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/contract/new-member-onboarding
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/member-departure-handover
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4; Team Management 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-06)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039; W row mgmt4-018)
  - mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access
---

# Responsibility allocation

Deciding which member carries which of the Business Support Team's responsibilities. In the journey *Onboarding a new Business Support Team member* it is where the new member's first responsibilities are agreed, before the first TMLU is negotiated.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain. The Business Support context map (Management Team table) has a two-way row from Responsibilities & TMLUs to Workplace technology & support for a break-glass request and the record of its use (mgmt3-041), realized by the Management contract [`workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md) (mgmt4-018); the request is made from this capability (pt4-039 mirror).

## Roles

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`).
- **Contributing:** Business Support work coordinator (`bss:role/bss-work-coordinator`): "Matching of allocated responsibilities to the team's planned work".
- **In `bss:journey/new-member-onboarding`, stage 4:** Business Support TMLU record keeper and Business Support work coordinator.

The member who takes a responsibility and the rest of the team are Business Support Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, with an **AI-assisted** secondary mode; provider **in-house**. Reason given there: "Members commit themselves to responsibilities by agreement; AI can only show the current spread and gaps."

## Starts when

One of, from the journeys that use it:

- A new member has been introduced to the team's ways of working and passed on for the allocation of first responsibilities (`bss:journey/new-member-onboarding`, stage 4, after the identification of needs at stage 3; `bss:catalog/contract/new-member-onboarding`, guarantee 1 and its second output), or a member has arrived by transfer (`tech:journey/transfer-to-business-support`; steward survey, Team Management 5).
- A service is added, changed or withdrawn, or a decision moves a responsibility into or out of the team (`bss:journey/responsibility-reallocation`, stages 1 and 2; `bss:journey/new-service-introduction`, stage 7).
- A member leaves, or starts or returns from a long absence (`bss:journey/member-resignation`, stage 3; `bss:journey/member-departure-other-separation`, stage 2; `bss:journey/long-absence-cover`, stages 2 and 4).
- A covering member is to be agreed for a single-member dependency (`bss:journey/key-person-cover-planning`, stage 2), or capacity falls short of demand (`bss:journey/capacity-shortfall-response`, stage 4).

## Ends when

The member has agreed to carry the responsibilities, and the allocation is held in Responsibilities & TMLUs, where the negotiation of the member's TMLU and the matching of the team's planned work can rely on it (`bss:journey/new-member-onboarding`, stages 4 and 5; graph, the work coordinator's contribution).

*Proposed:* "held in Responsibilities & TMLUs" as the end point. No source says in what record the team keeps its allocation, apart from the TMLU that follows it (`bss:journey/responsibility-reallocation`, outcome: "Every responsibility of the team is allocated to a member and reflected in their TMLU").

## Exceptions

Settled by a source:

- **No AI agent decides an allocation.** The mode is human-only; AI "can only show the current spread and gaps" (graph, candidate).
- **Nothing is allocated to a member who has not agreed.** "Members commit themselves to responsibilities by agreement" (graph mode reason, candidate).
- **Onboarding allocates nothing.** Onboarding "never allocates responsibilities" (`bss:catalog/contract/new-member-onboarding`, guarantee 2); it passes the new member on.
- **An allocation is not a TMLU.** The commitments are negotiated in TMLU negotiation and recorded in TMLU record keeping; this capability negotiates and records no TMLU (`bss:journey/new-member-onboarding`, stages 3 and 4).
- **In a long absence the leave is not the team's.** Administering the leave sits in Payroll & benefits; reallocating the absent member's responsibilities sits here (domain map, Decisions from review, "Where does a team member's long absence sit?").
- **First responsibilities are allocated by the team's consensus, before the first TMLU.** A new or transferred member's first responsibilities are allocated by the team's consensus; then the first TMLU is negotiated and agreed by consensus; then it is recorded (steward survey, Team Management 5, 7 December 2026).
- **Needs come before allocation.** In every journey, a rebuilt team included, the team's needs are identified (TMLU facilitation, `bss:capability/tmlu-needs-identification`, where the team asks for the support) before responsibilities are allocated and commitments negotiated (steward survey, Coaching & Advice 5, 7 December 2026). In `bss:journey/new-member-onboarding` needs identification now has its own stage 3, before allocation at stage 4 and the first TMLU at stage 5 (open register 2, bss2-001).

- **Every allocation is the team's consensus.** Whatever binds the team is agreed by the team's consensus (steward survey, Team Management 4); an allocation binds it, so allocations outside onboarding need the team's consensus too (confirmed for `bss.undecided.own-allocation-consensus` by open register 2, confirmation point 16).
- **A responsibility nobody takes leads to the team's choice.** When no present member can cover a responsibility, the team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits, after its own budget check (steward survey, Team Management 9).
- **Break-glass access is asked for by the record keeper and authorised by the team.** When a member who holds a critical account registered for emergency access is absent or has left and the cover plan needs it, the holder of the Business Support TMLU record keeper's role asks Workplace technology & support to use emergency access; the record keeper never authorises their own request. The team's consensus, recorded by the consensus steward, authorises the use, and a Workplace technology & support role carries it out and records it (The Board, R-06, option A, fourth open register; R-32; C-17).

Not settled; each is an open question:

- The member and the rest of the team do not agree on first responsibilities.
- Where the list of the team's responsibilities comes from.
- How responsibilities are returned to a member who comes back from a long absence (journey gap).

## Rules it depends on

No rule in a catalog governs this capability, and none was written. It rests on:

- The domain map's row for Responsibilities & TMLUs, and "The same TMLU framework applies to every team" (domain map, Team Management).
- The decision "Where does a team member's long absence sit?" (domain map, Decisions from review).
- [`access-follows-access-policy`](../policies/access-follows-access-policy.md): an allocation grants no access; access is granted in Identity & access management.

The agreement of the member (mode reason) is a candidate from the graph, not a rule.

## Used by

- `bss:journey/new-member-onboarding`, "Onboarding a new Business Support Team member", stage 4, Allocation of first responsibilities.
- Not taken through phase 5 yet: `bss:journey/responsibility-reallocation` (stages 1 and 2), `bss:journey/long-absence-cover` (2 and 4), `bss:journey/key-person-cover-planning` (2), `bss:journey/member-resignation` (3), `bss:journey/member-departure-other-separation` (2), `bss:journey/capacity-shortfall-response` (4), `bss:journey/new-service-introduction` (7).

## Specification

[`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)

## Contract

[`../contracts/responsibility-allocation.md`](../contracts/responsibility-allocation.md) (draft)

## Personal data

Which member carries which responsibility, and that a member agreed to carry it, are facts about members. They are held in Responsibilities & TMLUs, in the team's own records, and none is stored in this repository.

## Open questions

1. Settled for first responsibilities: a new or transferred member's first responsibilities are allocated by the team's consensus, before the first TMLU (steward survey, Team Management 5, 7 December 2026). The onboarding journey's allocation stage (stage 4 since open register 2, bss2-001) uses `bss:capability/consensus-decision-making`. Settled since: every other allocation needs it too (steward survey, Team Management 4; open register 2, confirmation point 16); journeys that use this capability with no consensus stage are listed for the graph.
2. **What happens when the member and the rest of the team do not agree** on first responsibilities. Settled: when no member takes a responsibility, the team decides by consensus between a staffing need and outside help (steward survey, Team Management 9).
3. **Where the list of the team's responsibilities comes from.** `bss:journey/responsibility-reallocation`, stage 1, uses Service catalog publication; no graph relation or context-map row links the service catalog to Responsibilities & TMLUs.
4. **In what record the allocation is kept**, and whether it is anything apart from the member's TMLU.
5. **Overlap with Member departure handover.** That capability also "reallocat[es] a departing or long-absent member's responsibilities"; three journeys use both in one stage. Where one ends and the other starts is not recorded.
6. **Return from a long absence** (`bss:journey/long-absence-cover`, stage 4, gap).
7. **No link inside Team Management is recorded** for the hand-overs from Membership & hiring and to Project management; a model may be shared inside a domain, and whether an agreed message is needed is not decided.
8. **Role question, parked:** who holds the Business Support TMLU record keeper role is a role question for the Management domain map's open questions.
