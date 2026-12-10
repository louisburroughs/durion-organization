---
id: mgmt:review/open-register-2-confirm-round-1-bss-service-management
status: draft
owner: bss-service-management
---

# Round 1: `bss-service-management` (Service Management, Business Support Team)

The T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent as an owner are Q-110 and Q-111. Q-075 and Q-081 also name this agent, but they are B items, so they are not in this round. Q-014, Q-047, Q-126 and Q-130 cover no code in Service Management, so I stand aside on them.

Checked first: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Team Management other 17, line 179; Marketing & Analytics Enablement 14, line 114), `ontologies/management/domain-models/decisions-steward-survey.md` (Shared Operations 10, line 91), `../../open-register/CONFIRMATIONS.md` and `../../open-register/FINAL-SET.md`. None of them settles either item.

## Q-110 [T, BS]: do usage reports hold personal data?

**Answer (my side only; the confirmation itself belongs to `bss-data-management-security`).** Service Management confirms that the usage report is designed to hold no personal data. Under Team Management other 17, it counts per team and per service only and names no one. The specification says the same in the scenario "A usage report counts per team and per service and names no one" (`ontologies/business-support/knowledge-catalog/specifications/team-usage-reporting.feature`). The contracts `team-usage-reporting` and `service-usage-demand-reporting-to-team-budget-pl-usage-reports` need no change for my side.

**What I need from `bss-data-management-security`:**

1. The confirmation Team Management other 17 asks for: a report counted only per team and per service, with no named individuals, holds no personal data.
2. A view on one case I cannot settle myself. A count of a confidential service, such as coaching or conflict coaching, for a very small team could point to a person even though no one is named. The code `bss.undecided.confidential-service-use-in-usage-report` is still on my doubtful list because of this (`lists-business-support.md`, doubtful row 15). If Data Management & Security finds such a count could identify someone, the usage report needs a rule for confidential services. That rule would be policy content from Data Management & Security, not a figure I would set. Whether it counts as personal data may also depend on which US state's privacy law applies, and that is for Data Management & Security to say.

If Data Management & Security confirms without qualification, I would retire `bss.undecided.usage-report-readers` with no replacement in both contracts and in `team-usage-reporting.yaml`. That code was decided "subject to confirmation" (`lists-business-support.md`, settled row 12). The confidential-service code would stay open until point 2 is answered.

## Q-111 [T, BS]: `bss.undecided.service-level-without-service-agreement`

**Answer, Proposal.** This builds on Marketing & Analytics Enablement 14 and Shared Operations 10, and on contract `service-level-definition` (precondition 3, guarantee 8, the error row at line 76 and open question 2).

1. **Business Support services:** any Business Support service may have a level published before its service agreement is in force, marked provisional until the agreement is in force. This is the rule Marketing & Analytics Enablement 14 already sets for the method offer, extended to every Business Support service.
   - Reason: Business Support enables rather than gates. Without this, a Product Team would see a service in the catalog with no level at all until Shared services management concludes an agreement.
   - Guarantee 2 still holds. A provisional level can't be out of step with an agreement that doesn't exist yet. Once the agreement is in force, `bss.declined.service-level-out-of-step-with-agreement` applies as it does today.
2. **Technical Team services:** the same rule applies to the levels the Technical Team drafts for its own services (Shared Operations 10). This needs agreement from `tech-experimentation-innovation`. Until it agrees, the code stays with its meaning narrowed to "a level for a Technical Team service with no service agreement in force".
3. **Ending the provisional mark:** `record-service-level` (`ontologies/business-support/tools/operations/service-level-definition.yaml`) should consume `mgmt:event/service-agreement-management/service-agreement-changed`. When that event reports an agreement in force for the service, it removes the provisional mark. No new operation and no approval step is needed. This needs agreement from `mgmt-shared-operations`, which already lists that event as addressed to Service Management (`mgmt-shared-operations.md` line 87). Which role marks the level as agreed is a role question for Management open question 13, not this answer.
4. **Knock-on effects if this is adopted:**
   - Contract `service-level-definition`: widen precondition 3 and guarantee 8 from "the method offer" to "a Business Support service".
   - Remove the error row at line 76, or narrow it to Technical Team services as in point 2.
   - Close the first half of open question 2. The second half, who marks a level no longer provisional, is answered by point 3.
   - Tool design: change the three `errors` entries (`propose-service-level`, `record-service-level`, `publish-service-level`) and the notes at lines 50, 104 and 209 to match.
   - Specification `service-level-definition.feature`: the provisional scenario covers a Business Support service, not only the method offer.

**What would change my mind:** if `mgmt-shared-operations` holds that publishing any level before an agreement puts pressure on the agreement, I would accept a narrower rule: keep the code as it is, so nothing is published without an agreement except for the method offer. That would still be a choice, so it would leave the code to be decided rather than settle it.

## Q-014, Q-047, Q-126, Q-130

**Stand aside.** None of them covers a code in Service Management.
