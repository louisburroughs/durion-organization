---
id: mgmt:review/open-register-2-confirm-round-1-mgmt-shared-operations
status: draft
owner: mgmt-shared-operations
---

# Round 1: answers of mgmt-shared-operations

These are the T items in `QUESTIONS.md` that name `mgmt-shared-operations`, plus Q-014, Q-047, Q-126 and Q-130 as the brief asks. My domain is Standards, Shared services management, Workplace technology & support and Procurement. The B items that name me (Q-023, Q-058, Q-059, Q-068, Q-069, Q-071 to Q-073, Q-075, Q-077) and the P and R items (Q-070, Q-074, Q-076) are not in this round, so I do not answer them here. My Proposals for them are in `../mgmt-shared-operations.md`.

I checked these first: `ontologies/management/domain-models/decisions-steward-survey.md` (Shared Operations rows, open point 2, leftover L3), `../CONFIRMATIONS.md` (point 8 puts the edges to the owning agents, and The Board confirms) and `../FINAL-SET.md`. None of them settles any item below.

## Q-051 [T, BS]: Business Support `consumes` rows

Only one of the events in this item comes from my domain: `service-agreement-changed`. The others (code-of-conduct and conflict-of-interest events, `tmlu-procedures-in-force`, `limits-set`, `frameworks-published-for-training`, the `pt:` side of People Enablement's requests) are other agents'. **Stand aside** on those.

**Answer, a Proposal for `mgmt:event/service-agreement-management/service-agreement-changed`.** The receiving operation should be `bss:operation/service-level-definition/propose-service-level`. This **needs agreement from `bss-service-management`**, whose choice it is.
- **What the event is on my side:** it is emitted by `mgmt:operation/service-agreement-management/record-agreed-change`, fact "The changed or withdrawn service agreement", with no personal data. Its contract is `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements` and its counterpart is `bss:subdomain/service-catalog-service-levels`.
- **Why that operation:** `propose-service-level` and `record-service-level` both already take the input fact "The service agreement in force" from Shared services management. A changed agreement is what starts a changed level, and a level is proposed before it is recorded, so the proposing operation is the natural receiver.
- **What changes:** `record-service-level` keeps the fact as an input and receives no event. The open question in `service-level-definition.yaml` (line 206) that says the row "has no cross-domain contract" is now out of date, because the contract above exists. That rewording is Business Support's to make.

## Q-052 [T, PT]: Product Team rows with no exact receiving operation

Only one of the events in this item comes from my domain: `mandatory-change-published`. On the others, **stand aside**.

**Answer, a Proposal for `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published`.** The receiving operation should be `pt:operation/mandatory-change-planning/propose-plan`. This **needs agreement from `pt-management`**.
- **What the event is on my side:** it is emitted by `mgmt:operation/mandatory-cross-team-change-coordination/publish-mandatory-change`, fact "The declared mandatory change and its fixed date". Its contract is `mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates` and its counterpart is `pt:subdomain/project-management`.
- **Why that operation:** `propose-plan` already names both facts as inputs from `mgmt:subdomain/shared-services-management`, and its `when_to_use` is "when Shared services management has published a change declared mandatory".
- **What changes:** the open question at line 260 of `mandatory-change-planning.yaml` can then be removed. The same file already emits `progress-reported` on the same contract, and my `record-team-progress` consumes it.

**What I need, though it is not my choice:** `mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held` is one of the 17 events `pt-finance` lists as undesigned (Q-053). It is emitted by `publish-shared-vendor-contract` on `mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, with counterpart `pt:subdomain/purchasing-outside-services`. The receiving operation in Purchasing & outside services is for `pt-finance` to name. I ask only that it is an operation through which a team orders under the shared contract, and not one that re-runs supplier risk. Under open point 2 (9 December 2026), the supplier risk result for a vendor every product depends on is produced in Procurement.

## Q-061 [T, PT]: `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement`

**Answer: keep it as it is. I withdraw my objection.**

My Proposal 8.3 recommended (a), removing the edge. I read the edge as saying Procurement takes part in a team's own vendor exit, which open point 2 and Shared Operations 8 rule out. `pt-finance` (8-F2) has shown that this is not what the edge says:
- **The role text describes only my side of a boundary.** It reads "the vendors every product depends on, with their supplier risk and exit planning". That matches the Shared Operations scope in the domain map: the supplier risk condition covers the vendors every product depends on, and its result is produced in Procurement.
- **The contract holds the same boundary.** `pt:catalog/contract/team-vendor-exit-planning` has precondition 2 and guarantees 3 and 7, and the error `pt.not-permitted.shared-vendor-exit-planning-stays-with-procurement` sends such a case to Procurement.
- **pt2-005 does not remove it.** pt2-005 removed only the journey's use of `mgmt:capability/supplier-risk-and-exit-planning` at stage 5, not this relation.

So the edge records where the team's capability stops and Procurement's begins, and it creates no Procurement step in a team's own exit. I can live with it unchanged. Option (b), narrowing the role to orders under a shared contract, is not needed.

**What would change my mind:** a reading of the edge, by `pt-finance` or The Board, under which Procurement acts in, or approves, the exit from a team's own vendor. That would be a routine gate on a Product Team, and I would then return to (a).

## Q-062 [T, PT]: `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk`

**Stand aside.** The edge ends in Enterprise risk, which is `mgmt-risk-compliance`'s subdomain, and starts in `pt-finance`'s capability. No Shared Operations subdomain is on it.

I withdraw the remark in my note 8.3 that Shared Operations 8 "supports keeping it". Shared Operations 8 sends a team vendor's risk to Enterprise risk *through the team's risk report*, which is the route L3 fixes and `pt-finance` (8-F1) relies on. I object to neither keep nor remove. The answer is for `pt-finance` and `mgmt-risk-compliance` to reach.

## Q-014 [T, Mgmt]: `mgmt.undecided.personal-stake-in-decision`

**Stand aside.** The code is raised by `decision-conflict-handling` and `profit-share-allocation`. Neither is a Shared Operations capability, and no Shared Operations file cites it.

## Q-047 [T, Mgmt]: rejected matches and doubtful lists, kept open

None of the six named codes is mine: **stand aside** on them.

For "the doubtful lists", my share is the Shared Operations doubtful codes: `lists-management.md` list 1, Doubtful rows 4, 5, 23, 25, 26, 27, 28, 41, 42, 43, 60, 63, 64, 65, 69, 87 and 88.
- **Answer: keep all of them open.** This is as in `../mgmt-shared-operations.md` ("Error codes needed"). No decision recorded since then settles any of them.
- **Row 27, `purchase-need-handover-not-agreed`:** it is still needed for a purchase need from any domain that has no row into Procurement.

## Q-126 [T, Tech] and Q-130 [T, PT]

**Stand aside on both.** They are Technical and Product Team codes. No Shared Operations file cites them, as far as the step 3 notes show.

## Cross-team conflicts

None new. Q-061 is resolved from my side, because I now agree with `pt-finance`. If The Board confirms "keep as it is", the item needs no graph change.

## Open questions and knock-on effects

- If Q-051 and Q-052 are adopted, the receiving tool designs gain a `consumes` row: `service-level-definition.yaml` in Business Support and `mandatory-change-planning.yaml` in the Product Team. Their owning agents write those rows, then `python3 scripts/validate_tools.py` and `python3 scripts/generate_tools.py` are run. Nothing changes in a Shared Operations file.
- The Technical Team's row Shared services management to Technical Team ("Service agreements") still has no cross-domain contract. So no event from `service-agreement-management` reaches the Technical Team (my file's open question 3; Q-075 relates). That contract is for the Management or Technical steward.
