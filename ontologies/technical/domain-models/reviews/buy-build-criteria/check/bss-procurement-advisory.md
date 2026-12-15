---
id: bss:review/buy-build-criteria-check-procurement-advisory
status: draft
owner: bss:domain/procurement-advisory
reviews: tech:review/buy-build-criteria (v0.3.0)
---

# Check of the buy-or-build criteria draft: Procurement Advisory

From Business Support's Procurement Advisory (Sourcing & purchasing advice, Vendor management advice). I read only the draft and the Business Support domain map. No outside research was done.

**In short:** I agree with the draft's direction and with conflict 22 as written. I object to two points only where they could become routine gates on Product Teams: the subscription register as worded in question 2, and Legal's licence review as worded in criterion 5. Both are fixed by scoping, not by dropping them.

## 1. Hosted-service dependency criterion (criterion 4) and the subscription count

**Agree.** Testing "can Durion leave and take its data" is the right test, and counting subscriptions fits input 3 and input 5. F2's count per application and in total is a report, not a gate, which is right.

**Agree with Question 2 option A; object to option B** (a cap). A fixed cap would make every new subscription a Product Team wants a request for room under the cap, which is a gate. If The Board ever wants a cap, it should cover the corporation's own subscriptions only.

## 2. The proposed subscription register

**Object, unless scoped.** Question 2 A says "every new subscription is reviewed against a register of Durion's subscriptions". Applied to a Product Team's own subscriptions, that is a routine review step, which the context-map rules forbid (Product Teams are customers; no routine approval gates). It also conflicts with the domain map's scope decision on Procurement: "a Product Team's own vendor contract within its limits needs no Procurement result ... the team makes and keeps its own result" (`ontologies/business-support/domain-models/domain-map.md`, Scope decisions, Procurement).

What would change my mind: wording that makes the register cover the corporation's subscriptions and the vendors every product depends on, with Product Teams' own subscriptions visible in it only by the team's own entry or by a report, never reviewed.

Where the register sits is also not settled. The draft suggests the Recommendation and adoption register (Technical Team). A subscription's commercial facts (renewal date, notice period, cost, contract holder) are procurement records, which for the corporation belong to Procurement in the Management Team. See Cross-team conflicts.

## 3. Exit plans and data export

**Agree.** An exit plan and whole data export for every bought option, including the specialist-service class, is sound vendor practice. Two clarifications:

- For a **vendor every product depends on**, the draft makes the exit plan a condition of signing, held by Procurement. That matches the domain map.
- For a **Product Team's own vendor**, the exit plan should be the team's own record, kept by the team, with Procurement Advisory's checklist on request; no one else's result is needed. Section 2 criterion 4 and section 4 row 1 should say so, so the exit plan does not read as a check someone else performs.

## 4. Open-source adoption and licence advice

**Agree on substance; object to the wording "needs Legal's review"** in criterion 5 and section 3, if it means every Product Team adoption waits for a Legal review. Licence advice belongs to `bss-legal` (Intellectual property support), not to me, so I do not set the rule; I only flag the gate risk. A published list of pre-cleared licences, with Legal's review on request or for licences outside the list, would meet the same aim without a routine gate. Needs agreement from `bss-legal`.

From my side: an open-source component is not a purchase, but **paid support, a hosted edition or a commercial licence for it is**, and then it counts as a subscription under criterion 4 and gets the same exit-plan and vendor guidance.

## 5. The specialist-service class (PCI billing, identity and access management)

**Agree.** It follows input 5. The security requirements vendors must meet sit in my Vendor management advice subdomain as guidance; the policies themselves belong to `bss-data-management-security`. Growth of the class by recorded Board decision, proposed with Data Management & Security for security work (Question 2 A), is fine. Billing and an identity provider used by every product are "vendors every product depends on", so the conflict 22 route applies and Procurement (Management Team) signs.

## 6. Conflict 22

**Agree as written.** Technical's choice binds on technical fit; Procurement selects only among evaluated vendors, holds the contract and signs; supplier risk assessment and exit plan are conditions of signing; a failing vendor returns to the Technical Team. This matches the Business Support domain map. Procurement Advisory has no part in that route except advice to a Product Team on request, which is correct.

## 7. Does anything become a routine gate on Product Teams?

| Item | Gate? | View |
| --- | --- | --- |
| Section 4 row 1 (the Product Team decides; Technical evaluates only on request) | No | Agree. |
| Question 1 A (a decision on fit; money follows buying limits) | No new gate | Agree. |
| Question 2 A, subscription review against a register | **Yes, if applied to Product Teams** | Object unless scoped to the corporation and shared vendors (section 2 above). |
| Question 2 B, a cap | **Yes** | Object. |
| Criterion 5, Legal's licence review | **Possibly** | Object to the wording; pre-cleared list plus review on request (needs `bss-legal`). |
| Criterion 3, Business Support's data and privacy policies | No: a constraint teams must accept | Agree. |
| Question 4 B, criteria as a binding standard | Would bind Product Teams | Agree with the recommendation, A (published guidance). |

## Proposals

Invented for this check only; not decided.

1. **Scope of the subscription register.** Reword Question 2 A: "every new subscription *the corporation takes, or that every product depends on,* is checked against a register of the corporation's subscriptions; a Product Team's own subscriptions are recorded by the team in its own build-or-buy records and counted in the F2 report, not reviewed." Builds on the domain map's Procurement scope decision. Needs agreement from `mgmt-shared-operations` and `pt-finance`.
2. **Exit-plan checklist from Procurement Advisory**, offered on request: how the data is exported and in what format, notice period and renewal date, termination help the vendor gives, what replaces the service, and who in the team holds the vendor. Builds on Vendor management advice (renewals, performance). Adopting it needs only a Business Support decision; it would be referenced, not required, by the build-or-buy record.
3. **Add "is this a new subscription, and its renewal date" to the build-or-buy record** fields in section 4, so F2's count has its data without a separate register entry from Product Teams. Needs agreement from `tech-architecture-standards`.

## Cross-team conflicts

1. **Where the subscription register sits.** The draft suggests the Technical Team's Recommendation and adoption register; the corporation's subscriptions are Procurement's (Management Team, `mgmt-shared-operations`). Changes a capability's owner (who keeps the register). Open for the steward.
2. **Licence review as a gate.** Draft criterion 5 versus the context-map rule against routine gates; the owner of licence advice is `bss-legal`. Changes a specification's outcome (whether a Product Team adoption waits for a review). Open for the steward with `bss-legal`.

## Open questions and knock-on effects

- Whether automatic-renewal and termination-notice terms in B2B subscriptions are affected by US state law depends on the vendor's and Durion's states; not researched. US first, then Canada; parked.
- Files touched if Proposal 1 is adopted: the draft's Question 2, the build-or-buy record fields (section 4), and the contract *Build-or-buy evaluation*. No change to the Business Support domain map is needed.
