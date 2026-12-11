---
id: mgmt:review/open-register-5-evidence-review-pt-go-to-market
status: draft
owner: pt:subdomain/pricing-subscriptions
sources: [../BRIEF.md, ../EVIDENCE-PASS.md]
---

# Evidence review: pt-go-to-market (11 December 2026)

**All four flags stay.** The only note the evidence pass links to P-34, P-35 and P-36 is about unclaimed property. It does not cover how long a stopped subscription may last, how much notice customers get, or when a refund is due. No file was edited.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/product-team/knowledge-catalog/contracts/subscription-order-handling.md`, guarantee 13 | P-34 (ends 90 days after the stop; reminders at 30 and 60 days) | Keep | `EVIDENCE-PASS.md` section 6 links P-33 to P-38 only to `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`, and only for the suspense-money part (mgmt4-076). That part means money held until it is matched to a payer. The pass says the timing figures "have no source". The note covers which state may claim unclaimed property and Delaware's presumption periods (Delaware state law). It says nothing about ending a subscription, reminders or notice. |
| Same contract, guarantee 14 | P-35 (60 days' notice before billing ends), P-36 (pro rata refund within 30 days) | Keep | Same note, same gap: no notice period or refund deadline. Finding 3 lists 5 years for money owed to a customer from a retail transaction. That is when unpaid money is presumed abandoned under Delaware law. It is not a refund deadline, and the note says it is not known whether any Durion balance falls under that category. |
| Same contract, open question 8 | P-34, P-35, P-36 (the legal question for the research librarian) | Keep | The question is stated (pt5-090, E-05 A). No note answers it. `EVIDENCE-PASS.md` section 5 still lists pt5-090 as having "no stated question", so the research was not done. |
| `ontologies/product-team/tools/operations/subscription-order-handling.yaml`, open question 5 | P-34, P-35, P-36 (points to contract open question 8) | Keep | It follows the contract's flag. Nothing new supports it. |

Counts: clear 0, narrow 0, keep 4, conflict 0.

## For the main session

- `EVIDENCE-PASS.md` section 5 and `LEFT-OPEN-5.md` D-37 say pt5-090 waits for its owner to state the legal question. Contract open question 8 states it, so the item can now go to the research librarian. Scope: US and Canada federal, consumer and business customers.
- These figures belong to `mgmt-finance-investor-relations`, which owns the policy rows. This file only cites them, so their flags should get the same result in that agent's review.
