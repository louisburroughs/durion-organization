---
id: mgmt:catalog/capability/member-tmlu-agreement
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/member-tmlu-agreement]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review, "Who owns the TMLU procedures?"; Responsibilities confirmed in review; open question 2)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-067)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-050)
---

# Member TMLU agreement

Agreeing and keeping current a TMLU for each Management Team member.

That Management Team members have TMLUs is decided: they have TMLUs agreed by consensus, with a record-keeping capability in Responsibilities & TMLUs as in the other teams (steward survey decision, Coaching & Advice 13; Management domain map, open question 2, resolved 7 December 2026). The earlier condition of ratification is met (second confirmation cycle, Q-001, 10 December 2026).

## Where it sits

Responsibilities & TMLUs subdomain (`mgmt:subdomain/responsibilities-tmlus`), Team Management domain, Management Team: the team's own self-management, not its reserved authority. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Governance ("the TMLU procedures") and to Business Support's TMLU facilitation ("facilitation of TMLU conversations").

## Roles

- Accountable: Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`).
- Contributing: Governance rules steward (`mgmt:role/governance-rules-steward`), "Alignment of the team's TMLU practice with the TMLU procedures".
- In `bss:journey/tmlu-establishment-for-new-member`, stage 3, Business Support's TMLU facilitator (`bss:role/tmlu-facilitator`) is a role of the stage beside the responsibilities steward.
- The member whose TMLU it is, and the other members of the team, act in person; the graph has no role for a team member as such.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "AI can draft and flag stale terms, but a TMLU is a personal commitment each member negotiates with the team."

## Starts when

A member joins the Management Team, a member's responsibilities change, or a TMLU review falls due (trigger of `mgmt:journey/mgmt-member-tmlu`, candidate). In `bss:journey/tmlu-establishment-for-new-member` it starts at stage 3, "Negotiation of commitments", after the needs the TMLU must cover have been identified (stage 1) and the TMLU procedures explained (stage 2).

## Ends when

The member has an agreed, current TMLU kept by the team, with originals for termination cases held in Governance (outcome of `mgmt:journey/mgmt-member-tmlu`, candidate). In `bss:journey/tmlu-establishment-for-new-member` the outcome is that the team and the new member have negotiated a first TMLU, kept by the team.

## Exceptions

No longer an exception: a request for a TMLU no longer stops on ratification; `mgmt.undecided.management-tmlu-not-ratified` is removed with no replacement (second confirmation cycle, Q-001).

Open, each an open question below:

- The member and the rest of the team do not reach agreement on a commitment (`mgmt:journey/mgmt-member-tmlu`, stage 5, names conflict coaching by Business Support; candidate, no rule).
- The TMLU procedures are not in force, or change while a negotiation is under way.
- A member of the team is a C-level executive: whether anything differs is not recorded.

## Rules it depends on

- [The TMLU procedures, and the original TMLUs for termination cases, sit in Governance](../policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft): the same TMLU framework applies to every team; originals go to Governance for termination cases only.
- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft): the Product Team's entry for the rule that teams keep their own records. The Management domain map states the same for every team ("teams keep their own records otherwise", Responsibilities confirmed in review); no Management catalog entry states it for the Management Team's own records.
- [TMLU facilitation holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team, draft): should a conversation be facilitated, the facilitation holds no record and decides no commitment.
- The content of the TMLU procedures is not recorded in any catalog; no rule about how a TMLU is negotiated, accepted or reviewed is stated here.

## Used by

- `bss:journey/tmlu-establishment-for-new-member`, "Facilitating a new member's first TMLU", stage 3, Negotiation of commitments.
- `mgmt:journey/mgmt-member-tmlu`, "Agreeing and reviewing a Management Team member's TMLU", stages 1 to 4.
- `mgmt:journey/mgmt-new-member-onboarding`, "Onboarding a new Management Team member", stage 2, Allocation of responsibilities to the new member.

Only the first has been taken through this run. All three are candidates.

## Specification

[`../specifications/member-tmlu-agreement.feature`](../specifications/member-tmlu-agreement.feature)

## Contract

[`../contracts/member-tmlu-agreement.md`](../contracts/member-tmlu-agreement.md) (draft)

## Personal data

A TMLU is about a named member: its commitments are personal data and stay in the Management Team's own TMLU records, in Responsibilities & TMLUs. Nothing of a TMLU's content is recorded in this repository.

## Open questions

1. *Settled (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026):* Management Team members have TMLUs, agreed by consensus.
2. *Settled (The Board, 9 December 2026, open register bss-035):* the record is kept by a new candidate capability, [Member TMLU record keeping](member-tmlu-record-keeping.md) (`mgmt:capability/member-tmlu-record-keeping`, Responsibilities & TMLUs, mode deterministic with secondary ai-led-human-approved, provider in-house). This capability agrees the TMLU; it does not keep the record. Business Support, the Technical Team and the Product Team each have their own.
3. *Settled (The Board, 9 December 2026, open register bss-065):* the row is drawn: Business Support's TMLU facilitation to the Management Team's Responsibilities & TMLUs (customer-supplier, between domains), in both teams' maps and diagrams. The row carries advice only and no approval. The cartographer has drawn it; it is in the Management context map (open register mgmt2-067).
4. **The procedures.** The TMLU procedures are not in a catalog. They reach this capability by the event `tmlu-procedures-in-force`, consumed at `propose-tmlu-draft` (second confirmation cycle, Q-050) and read at `record-tmlu-agreed` for the version in force (mgmt3-060), under the cross-domain contract `governance-to-responsibilities-tmlus-tmlu-procedures`. Governance has not yet confirmed that the event carries a version identifier.
5. *Settled (Coaching & Advice 13; third open register mgmt3-013, 10 December 2026):* a TMLU is agreed between the member and the rest of the team by the team's consensus (contract guarantee 2). The member's own TMLU is a personal stake: the member declares it and may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party (The Board, P-27, mgmt3-071; contract guarantee 7; draft, needs evidence). The record names the version of the TMLU procedures in force when the negotiation opened (mgmt3-060; contract guarantee 6).
6. *Settled (steward survey decision, Strategy & Governance 4):* when no agreement is reached nothing stands as the member's TMLU and conflict coaching is the next step (contract, open question 5). Whether a disagreement that coaching does not settle then follows the route for the Management Team's own deadlocks is not recorded.
7. **Review.** How often a TMLU is reviewed is not recorded for the Management Team. The operating model proposes quarterly reviews; it is evidence, not policy.
8. *Settled (open register mgmt2-065, amended by Board answer 10, 10 December 2026):* custody of the original passes to Governance only when a termination case opens, at stage 2 of `mgmt:journey/termination-tmlu-custody`; the team keeps a copy and records only the fact of the hand-over ([Member TMLU record keeping](member-tmlu-record-keeping.md), guarantee 6). Governance is a subdomain of the Management Team, so the Management Team keeps both; where the member concerned holds the governance role, the person newly covering that role collects and stores the original, and the record is never kept by the person it concerns. Who covers the role: The Board's role answer R-41 (third open register, pt3-081, 10 December 2026) names the Corporate secretary, and if one person holds both roles the team names another member by consensus; it was asked for the Product Team's item, and that it applies to a Management Team member's original is a reading to confirm.
9. **Law.** Which law applies to a TMLU as an employment record (US federal and the states involved, which are not listed; Canada by province) is not in the RAG; no law is stated here.
10. **Role question, parked:** who holds the responsibilities steward role (Management domain map, open question 7).
