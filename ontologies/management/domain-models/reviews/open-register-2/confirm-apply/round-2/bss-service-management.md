---
id: mgmt:review/open-register-2-confirm-round-2-bss-service-management
status: draft
owner: bss-service-management
---

# Round 2: `bss-service-management` (Service Management, Business Support Team)

Items listed for me in [`../ROUND-2.md`](../ROUND-2.md) ("Round 2 by agent"): Q-014, Q-047, Q-051, Q-110, Q-111, Q-126, Q-130. Checked first: `../round-1/bss-service-management.md`, `../round-1/bss-data-management-security.md` (Q-110), `../round-1/mgmt-shared-operations.md` and `../round-1/mgmt-strategy-governance.md` (Q-051), `ontologies/business-support/tools/operations/service-level-definition.yaml` and `delegated-limits-publication.yaml`, and `ontologies/management/tools/operations/delegated-limit-setting.yaml`. No policy content is given here.

**No objections.**

| Item | Response | Note |
| --- | --- | --- |
| Q-014 | Stand aside | No code in Service Management. |
| Q-047 | Stand aside | No code in Service Management. |
| Q-051 | Can live with the common ground (1) to (5). Stand aside on the one point that differs (A or B) | See below. |
| Q-110 | Can live with the candidate wording | See below. |
| Q-111 | Can live with the candidate wording, with point 3 of my round-1 Proposal read as in Q-051 (5) | See below. |
| Q-126 | Stand aside | No code in Service Management. |
| Q-130 | Stand aside | No code in Service Management. |

## Q-051

- **(4) `limits-set`:** can live with it. I name the operation, as `mgmt-strategy-governance` asks: `mgmt:event/delegated-limit-setting/limits-set` is consumed by `bss:operation/delegated-limits-publication/publish-limits`, on `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits`. It is the only operation in `delegated-limits-publication.yaml` that takes the limits from `mgmt:subdomain/governance`; its input note ("no cross-domain contract realizes the row from Governance") and the tool notes saying the limit is "an input fact, not a consumed event" become out of date and are to be reworded in the apply. The limits' values stay open; nothing here sets one.
- **(5) `service-agreement-changed`:** can live with `mgmt-shared-operations`'s choice, `bss:operation/service-level-definition/propose-service-level`. A changed or withdrawn agreement is what starts a changed level, and the proposing operation already takes "The service agreement in force" as an input. `record-service-level` keeps that fact as an input and consumes no event. The open note in `service-level-definition.yaml` that says the row has no cross-domain contract is out of date (`mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements` exists) and is to be reworded in the apply.
- **(1) to (3):** not my operations; I can live with them.
- **A or B** (a second route for TMLU procedures to Responsibilities & TMLUs): **stand aside**. It is between `bss-team-management` and `mgmt-strategy-governance`.

## Q-110

Can live with the candidate wording. Both of `bss-data-management-security`'s conditions fit the design: (1) the requester's name and the request as the team worded it are never copied into the usage record or the report; (2) how counts of services that can point to one person in a small team are shown follows Business Support's data classification, which is policy content and stays open (P). Effect on my side, for the apply: "subject to confirmation by Data Management & Security" is removed from `service-usage-recording`, `team-usage-reporting` and the cross-domain contract `service-usage-demand-reporting-to-team-budget-pl-usage-reports`, and `bss.undecided.usage-report-readers` retires with no replacement. `bss.undecided.confidential-service-use-in-usage-report` stays open until condition 2's rule exists.

## Q-111

Can live with the candidate wording. One consistency point, not an objection: my round-1 point 3 had `record-service-level` consume `service-agreement-changed`. Q-051 (5) puts the event on `propose-service-level` instead, and I accept that (above). Point 3 is therefore read as: the event reaches `propose-service-level`; the level is proposed against the agreement now in force; `record-service-level` records it without the provisional mark. No new operation and no new approval step: proposal and recording are the existing path. Who records it (the role) stays with Management open question 13 (R), as the collation says.

`tech-experimentation-innovation` (for Technical Team services, point 2) and `mgmt-shared-operations` (point 3) gave no round-1 answer on Q-111. Until `tech-experimentation-innovation` agrees, the code stays with its meaning narrowed to a level for a Technical Team service with no service agreement in force, as my round-1 file says.
