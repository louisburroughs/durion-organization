---
id: mgmt:catalog/capability/break-glass-access-custody
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/break-glass-access-custody]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who holds emergency (break-glass) access; who holds the company-wide view of key-person dependency)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Holding and using emergency access to critical accounts; Recovering technology from a leaver, stage 3)
  - ontologies/technical/domain-models/journey-map.md (Handling a member's resignation, stage 4)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, does Identity & access management hold emergency access)
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/technical/knowledge-graph/graph.yaml
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - tech:catalog/contract/responsibility-cover-planning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
---

# Break-glass access custody

Holding emergency access to critical accounts that one person or one team otherwise controls, and using it to recover them when the holder is unavailable.

**Scope of this draft.** Written for the journey *Handling a member's resignation* of the Technical Team (`tech:journey/member-resignation`, stage 4, "Handover of knowledge and tool or sandbox access"). It covers what the custody promises for a critical account that a departing member holds alone: that the account is registered for emergency access, and that an account recovered with that access is handed to an authorised holder, with the use recorded and the access reset. The request to use emergency access and its authorisation are not described: the Management journey map records them as a gap. Emergencies, continuity exercises, product cover and long absences use the same capability and are not described here.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team (Management domain map, Decisions from review: "Who holds emergency (break-glass) access to critical accounts held by one person or one team?" "The Management Team, in Workplace technology & support."). A subdomain says where the responsibility lives; it does not act.

It does not sit in Business Support's Identity & access management, which does not hold emergency access and does not grant it as part of access provisioning ([Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md)). The record of who holds administrative access to critical systems, with its single-holder flag, is Business Support's Privileged access register (`bss:capability/privileged-access-register`). Finding a team's single-holder dependencies and arranging cover stays in the team: for the Technical Team, Responsibility cover planning (`tech:capability/responsibility-cover-planning`), whose contract states that it holds no emergency access.

Graph relations (candidates): Identity & access management, "the access policy the emergency access works within"; the Product Team's DevOps, "registration of the product's critical accounts for emergency access"; Enterprise risk, "destination of single-holder dependencies as risk". The Technical Team's graph relates Responsibilities & TMLUs to Workplace technology & support for "break-glass access to critical accounts held by one person or one team".

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: none recorded in the graph.
- In this journey's stage 4 the Technical Team's TMLU steward (`tech:role/tmlu-steward`) is named beside the Workplace technology administrator. In the Management journey *Holding and using emergency access to critical accounts*, Business Support's Access administrator (registration only, no longer the use, K-13) and Security incident responder and the Product Team's Delivery engineer are named in single stages.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: emergency access to critical accounts must rest with accountable, trusted people; only its storage and logging can be automated.

## Starts when

In this journey: a Technical Team member has resigned and the member's knowledge and tool or sandbox access are being handed over (stage 4), after the member's responsibilities are reallocated or covered (stage 3). In general (Management journey map): a team registers a critical account, or a holder of a critical account becomes unavailable.

## Ends when

Each critical account concerned is recovered and handed to an authorised holder, the use is recorded, and the access is reset (outcome of *Holding and using emergency access to critical accounts*). In this journey, no source says what the custody has to show before the resignation journey moves on to stage 5.

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- The departing member is still available. The capability is described as used "when the holder is unavailable"; a member who has resigned can hand an account over directly until the departure. Whether emergency access is used at all in a resignation, or only kept ready, is not recorded.
- The critical account was never registered for emergency access.
- Nobody is named as the authorised holder to receive the recovered account.

Settled by a recorded decision:

- A request for emergency access that reaches Identity & access management is not granted there: emergency access is held in Workplace technology & support (both domain maps, Decisions from review). How such a request is passed on is open.
- A person leaves holding an account alone: on the departure the account goes into custody here first, while access is revoked at once, and no account is closed, licence released or device wiped until the legal hold check clears (decisions-steward-survey.md, Shared Operations 14). Whether emergency access is used before the departure, while the member is still available, stays open (first bullet above).
- A departing Management Team member's handover names access that nobody else holds: Workplace technology & support receives it, and it is treated as a sole-held account in the same way (Team Management 5).
- Somebody asks to use emergency access: two people are needed. The team that depends on the account asks (for a corporate system, the owning function), a holder of a different role authorises, and the Workplace technology administrator who carries out the use never authorises their own request (The Board, C-17, 10 December 2026). Roles (The Board, R-32, third open register): the team's responsibilities role or the owning function asks; the team's consensus, recorded by its consensus facilitator, or the owning function authorises; the Workplace technology administrator (a Workplace technology & support role, not Business Support's Access administrator) carries out and records the use (The Board, K-13, 10 December 2026, replacing R-32 on this point). A team's request travels on its own two-way row from Responsibilities & TMLUs (mgmt3-041).

## Rules it depends on

- [Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft). It states the decision from Business Support's side; the Management domain map records the same decision. No Management catalog rule was written for it: see Open questions.
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the emergency access works within the access policy (graph, candidate).
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).
- "Each team manages its own" key-person dependency (Management domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?"). Recorded, with no catalog entry: the custody holds the emergency access, not the view of who depends on whom.

## Used by

- `tech:journey/member-resignation`, stage 4, "Handover of knowledge and tool or sandbox access".
- Also, per the graphs, and not covered by this draft: `mgmt:journey/break-glass-access` (stages 1, 3, 4 and 5), `mgmt:journey/workplace-leaver-recovery` (stage 3), `mgmt:journey/corporate-continuity-plan` (stages 1 and 4), `mgmt:journey/cross-team-emergency` (stage 3), `mgmt:journey/product-cover-arrangement`, `mgmt:journey/mgmt-member-long-absence-cover`, `mgmt:journey/mgmt-sudden-unavailability-cover`, `mgmt:journey/mgmt-key-person-dependency`, `bss:journey/access-review-cycle`, `pt:journey/production-access`, `tech:journey/long-absence-cover` and `tech:journey/single-holder-cover-review`.

## Specification

[`../specifications/break-glass-access-custody.feature`](../specifications/break-glass-access-custody.feature)

## Contract

[`../contracts/break-glass-access-custody.md`](../contracts/break-glass-access-custody.md) (draft)

## Open questions

1. **Who may ask for emergency access and who authorises its use.** Decided in principle (The Board, C-17, 10 December 2026): the two-person rule (scenarios "A use of emergency access needs two people" and "Nobody authorises their own request"). Decided since (The Board, R-32, third open register, 10 December 2026): which roles ask, authorise and carry out (see Exceptions). The stage 3 gap of *Holding and using emergency access to critical accounts* can close (graph change listed in the apply-3 notes). Settled (The Board, K-13, 10 December 2026): a Workplace technology & support role, the Workplace technology administrator, carries out and records the use, not Business Support's Access administrator; this matches the graph's accountable role.
2. **What break-glass custody does in a resignation.** The capability is used "when the holder is unavailable", and a member who resigns is available until the departure. The Technical journey lists the capability in the hand-over stage; the Management journey *Recovering technology from a leaver* has a stage "Transfer of critical accounts the leaver held alone". Whether the custody recovers the account, only checks that it is registered, or receives the access from the departing member is not recorded. On the departure the account goes into custody here first (Shared Operations 14); what custody does before the departure, while the member is available, is what stays open.
3. **What makes an account critical** is not defined (Product Team glossary, "Critical account"). The Technical Team runs nothing in production, so its critical accounts would be tool or sandbox accounts; no source says which of those count.
4. **Who registers a Technical Team critical account, and with what.** The Management graph relates the capability to the Product Team's DevOps only; the Technical graph relates Responsibilities & TMLUs to Workplace technology & support, and its stage "Lodging of break-glass access for critical accounts" sits in another journey. No context-map row carries the registration from any team.
5. **Who the authorised holder is, and who names them.** In this journey the member's responsibilities are reallocated at stage 3 (Responsibility allocation, Responsibility cover planning); no source says the member taking a responsibility is thereby the authorised holder of its accounts.
6. **The order with closing the leaver's accounts.** The Technical journey puts Joiner and leaver setup (closing accounts) and this capability in one stage; the Management leaver journey revokes access at stage 2 and transfers solely-held critical accounts at stage 3. Decided (Shared Operations 14): a sole-held account goes into break-glass custody first, and no account is closed until the legal hold check clears.
7. **How Access provisioning and the Privileged access register take part.** The Management journey names Business Support's Access provisioning at the hand-over to the authorised holder and its Privileged access register at registration; no context-map row links Workplace technology & support and Identity & access management for emergency access (the rows from Business Support carry the joiner signal and accounts created, and the privileged access register, read; none carries the hand-over to an authorised holder).
8. **Whether a single-holder dependency found here is reported as risk.** The graph relates the capability to Enterprise risk as "destination of single-holder dependencies as risk"; no context-map row carries it, and each team manages its own key-person dependency by decision.
9. **What "reset" means after use, and who is told of the use** (the team, Security monitoring in Business Support, Enterprise risk) is not recorded. The requesting team is told: `mgmt:event/break-glass-access-custody/emergency-access-used` goes back to its Responsibilities & TMLUs with the account id, the date and the hand-over only (fifth open register, mgmt5-008). Who else is told stays open.
10. **A Management catalog rule for the custody decision.** The decision is recorded in the Management domain map and stated as a policy only in Business Support's catalog. Whether the Management catalog should hold its own entry is for the steward.
11. The content of the access policy the emergency access works within is not in the repository.
12. **When the custodian leaves.** Decided (fifth open register, mgmt5-009): emergency access is held by the role `mgmt:role/workplace-technology-administrator`, not by a person. A leaver notice from Employment & separation (person reference and leaving date only, never the reason) starts `hand-over-emergency-access-custody`, which changes the stored credentials and records the remaining or new holder of the role as custodian; with no other holder it raises `mgmt.not-ready.emergency-access-custodian-not-named`.
