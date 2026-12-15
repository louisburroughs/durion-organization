---
id: mgmt:review/engineering-principles/standards-review/mgmt-finance-investor-relations
status: draft
owner: mgmt:domain/finance-investor-relations
---

# Standards review, round 1: Finance & Investor Relations

**Agent:** `mgmt-finance-investor-relations` (Management agents). Answered on my own, from my domain: capital, revenue collection and billing operations, accounting and financial reporting, payables, tax and statutory filings.

**In short.** I consent to every principle that touches money, billing, ledgers or cost, with changes to two of them (EP-DOM-08, EP-ARC-10). For one more (EP-DOM-06) I suggest a wording change but don't block on it. I stand aside on everything else, which is outside my domain. EP-DOM-08 is the only real issue. As written, it would settle an accounting-policy question for Durion's own books that is still open in my domain. The change limits it to a product's operational measures.

## Answer per principle

### Principles in my domain

| EP id | Answer | Note |
|---|---|---|
| EP-ARC-02 One authority for each business answer | Consent | This fits how Durion bills. Sales tax is worked out by the billing provider (Management domain map, Tax & statutory filings row), so for Durion's own subscription billing the provider is the single authority for tax due, and products don't compute it again. |
| EP-ARC-05 Messages, not calls | Consent | The exception for "moving money" matches card charges made through the billing service. |
| EP-ARC-06 Change and message recorded together | Consent | This is what lets billing results reach the books without gaps. Posting rules depend on it (Management glossary, "Posting rule"). |
| EP-ARC-08 Shared capabilities built once | Consent | Tax and price are among its examples. This is consistent with one standard billing service. |
| EP-ARC-09 One adapter per outside party | Consent | Recording which provider handled each transaction is what chargeback follow-up needs. Revenue collection & billing operations treats chargebacks as routine and passes one to Disputes & claims only if it becomes a legal claim (Management domain map, Decisions from review). |
| EP-ARC-10 Regulated data stays with the provider | **Consent with change** | See the wording below. As written, it says nothing about where the provider "platform account" sits, or whether money collected by a customer who is the merchant of record ever passes through Durion. |
| EP-ARC-11 A retried request never repeats its effect | Consent | Charging twice is exactly the failure that billing and payables must not have. |
| EP-ARC-12 Degrade or refuse, never invent | Consent | "An amount in an assumed currency" is the right example. |
| EP-ARC-13 Identifiers unique and owned | Consent | |
| EP-ARC-14 One clock | Consent | Postings need a single trustworthy time so each one lands in the right financial period. |
| EP-ARC-16 Every amount carries its currency | Consent | Needed before any Canadian customer. **Note:** for Durion's own books, the conversion rate and when it is taken are an accounting policy set in Accounting & financial reporting. That policy is the "one authoritative part" this principle refers to. |
| EP-DOM-04 Our identifiers; outside codes are aliases | Consent | The billing provider's ids are aliases, not Durion's keys. |
| EP-DOM-05 One master record per party | Consent | |
| EP-DOM-06 Ledgers are never altered | Consent (wording change suggested) | This matches how the books are kept: a closed period is final, and a correction is a new entry (Management glossary, "Closed period", "Book entry"). The suggested wording is below. It only removes a clash with retention, and I don't block on it. |
| EP-DOM-07 Dated, sourced values | Consent | This keeps the history behind past invoices. |
| EP-DOM-08 Corrections dated when they happen | **Consent with change** | As written, "never restate a closed period" would settle Durion's own accounting policy, which is still open: which accounting standards the books follow, and what happens to a closed period when a policy changes (`ontologies/management/knowledge-catalog/capabilities/accounting-policy-maintenance.md`, open questions 1 and 4). Its "Applies to" list names only measures and analytics, so the change only makes that scope explicit. Wording below. |
| EP-DOM-09 Approval freezes; changes make a new version | Consent | |
| EP-DOM-10 Unconfirmed is not yet a fact; one way in | Consent | Its example, "a debt paid twice", is the payables risk exactly. |
| EP-DOM-12 A measure says what it counts | Consent | |
| EP-DOM-13 Rules declared as data | Consent | **Note:** "which costing method applies" covers items in a product. The cost allocation method for Durion's own books is an accounting policy set in Accounting & financial reporting (steward survey Finance & Investor Relations 10). Under EP-DOM-14 that is the owner's decision, so the two principles agree. |
| EP-DOM-14 Ownership is fixed | Consent | |
| EP-DOM-15 No silent lost update | Consent | |
| EP-SEC-10 Audit records name a stable actor | Consent | Fraud controls (Accounting & financial reporting) need it. |
| EP-SEC-11 Classify every field | Consent | Card data sits outside the scale and stays with the provider. That matches the billing decision. |
| EP-SEC-12 Sensitive values stay with their owner | Consent | The policy content is Business Support's, and it binds as it is. |
| EP-OPS-09 Log meaningful events; control cost downstream | Consent | Log budgets are the team's own budget (`pt-finance`). Nothing here is mine to object to. |
| EP-OPS-12 Save money only inside a readiness target | Consent | The cost sits in the team's own budget, which the team registers once in Accounting & financial reporting. No conflict. |
| EP-AI-05 Deterministic fallback (asks teams to budget for it) | Consent | Same as EP-OPS-12. |

### Principles outside my domain

I stand aside on all the other principles: EP-ARC-01, 03, 04, 07, 15 and 17; EP-DOM-01 to 03, 11 and 16; EP-SEC-01 to 09 and 13 to 15; EP-OPS-01 to 08, 10, 11 and 13 to 15; EP-AI-01 to 04 and 06 to 14; and EP-UX-01 to 15. They are outside my domain, so I may not block on them, and I raise nothing against them.

## Exact wording of the changes

**EP-DOM-08: add at the end of the Principle:**
> This covers a product's operational measures. Corrections to Durion's own books and financial statements follow the accounting policies set in Management's Accounting & financial reporting, which may require an issued period to be restated. Where they do, the restatement is a recorded, approved correction that keeps the original figures, never an edit.

**EP-ARC-10: add after "…under that platform account.":**
> Money a customer collects as merchant of record is the customer's, and never passes through Durion's own accounts. The configuration and data of the billing service that collects Durion's own revenue sit in Management's Revenue collection & billing operations.

**EP-DOM-06 (suggested, not a condition): change "is never edited or deleted once committed" to:**
> is never edited once committed, and is deleted only when the retention schedule ends it (EP-DOM-05)

## Position, interest, hard constraints, what would change my mind

**Position.** Approve some now, and the rest once the wording changes are in:
- **Approve now:** every principle in the first table except EP-DOM-08 and EP-ARC-10. My stand-asides don't hold anything back.
- **Approve once the wording above is in:** EP-DOM-08 and EP-ARC-10. EP-DOM-06 can be approved now, whether or not the suggested wording is taken.

**Interest.** The books must stay trustworthy and auditable. Durion's own accounting policy must be set where it belongs, not decided indirectly by an engineering standard. Revenue must be collected once, in the right currency, with card data and other businesses' money kept away from Durion.

**Hard constraints:**
1. Accounting policies, including how a closed period is corrected, sit in Accounting & financial reporting and are still open (`ontologies/management/domain-models/domain-map.md`, Accounting & financial reporting; `accounting-policy-maintenance.md`, open questions 1 and 4). EP-DOM-08 must not decide them.
2. The billing service's configuration and data sit in Revenue collection & billing operations, separate from the finance system (`ontologies/management/domain-models/domain-map.md`, Decisions from review, "Is the standard billing service part of the finance system?"). Sales tax is handled by the billing provider (same map, Tax & statutory filings).
3. Durion never holds card data (Business Support security policy point 6; The Board, 15 December 2026, billing scope). This is not mine, but it binds, and the principles meet it.

**What would change my mind.** On EP-DOM-08, either of these: a recorded decision that Durion's own accounting policy itself forbids restating closed periods, or a statement in "Applies to" that the principle does not reach Durion's own books. On EP-ARC-10, a recorded decision placing the payment platform account somewhere else, which I would then cite instead of my wording.

## How approved principles enter the catalog and graph

**Answer: C**, a mix of A and B (*Proposal*, built on `../README.md` "Next" step 3 and EP-ARC-04):
- **Catalog:** six Technical policy entries, one per theme, as in A. This keeps the prose in one place per theme.
- **Graph:** 92 `Rule` nodes, one per principle, each taking that theme's entry as its catalog source, as in B.

Why: billing and accounting capabilities need to be `governed_by` an exact principle, and an exception record (EP-ARC-04) must name one principle, not a whole theme. Adopting C needs Knowledge Engineering's agreement that a `Rule` node may take a theme entry (with an anchor) as its catalog source under the catalog-check shapes.

## Cross-team conflicts

- **Where the payment platform account sits** for card payments a product takes from its own customers (EP-ARC-10; The Board, 15 December 2026, billing scope). For Durion's own revenue, it sits in Revenue collection & billing operations (Management domain map). For customers' own payments, nothing records whether it sits there too or with the Product Team (`pt:capability/billing-integration-operation`) or the Technical Team (`tech:capability/standard-billing-integration`). **This would change a capability's owner**, so it should go to the steward. It needs agreement from `tech-architecture-standards` and `pt-product-development`.
- **EP-DOM-06 and retention.** Records retention isn't mine. The suggested wording needs agreement from the agent that owns Records management & retention. It changes **none** of a journey's stages, a capability's owner or a specification's outcome. Park it in the Technical domain map's open questions.

## Open questions

- **Which accounting standards Durion's books follow** (US GAAP is the likely choice for a Delaware C corporation, but it isn't recorded). Until that is answered, the restatement rule in my change to EP-DOM-08 can't be made more specific. What US GAAP requires on prior-period errors isn't in the repository. `www.fasb.org` is the source for a research note.
- **Whether Durion takes a fee on customers' card payments.** If it does, that fee is Durion revenue, collected centrally. Nothing records this; it is a capital and portfolio question, not an engineering one.

## Round 2

**In short.** I can live with every other member's position on all five points, and I have no objection open. My position hasn't changed: I keep my changes to EP-DOM-08 and EP-ARC-10, and nobody objected to either. Points 1, 2 and 3 are outside my domain, so I stand aside on them. I check them only for any effect on money, billing or the books, and I found none.

### Point 1: EP-AI-08

- **Shared Operations and Strategy & Governance** want EP-AI-08 approved later, to protect the consensus of the domain it binds, until `pt-product-ontology` agrees.
- **Risk & Compliance** wants it approved now, to get the control in place, within its view that nothing in it breaks a legal constraint.

I can live with either. I stand aside, because it is outside my domain.

### Point 2: EP-OPS-10

- **Strategy & Governance** wants it approved later, so that no team is bound by a sign-off nobody can give, within the parked role question (open question 16).
- **Risk & Compliance** wants a legal-hold clause, so that log deletion never defeats a hold, within the domain map's rule that holds reach everything Durion holds.
- **Shared Operations** wants it approved now, with the role question kept parked.

I can live with all three. I stand aside. My only check: a legal hold on finance records is placed by the Financial controller, or by the Records manager if Accounting may be implicated (R-27). That fits the change Risk & Compliance proposes.

### Point 3: EP-ARC-04

- **Shared Operations and Strategy & Governance** want an exception to the standard itself to go to Standards, to keep one clear place that decides, within the domain map's decision on exceptions.
- **Risk & Compliance** wants an exception that leaves a risk to stay inside the risk appetite and be reported to Enterprise risk, to keep risk visible, within mgmt-068.

The two changes fit together, and I can live with both or with a merged wording. I stand aside on how they are drafted.

### Point 4: changes proposed by one member

- **EP-ARC-16 (Risk & Compliance):** this wants the trade-compliance checks a new country needs done before go-live. It fits my note that the conversion policy for Durion's own books sits in Accounting & financial reporting. I can live with it.
- **EP-SEC-15, EP-OPS-11, EP-OPS-14 (Risk & Compliance) and EP-UX-05 (Strategy & Governance):** I can live with all of them, and I stand aside on their content.
- **My own changes, EP-ARC-10 and EP-DOM-08.** Risk & Compliance and Strategy & Governance both stood aside on them and named this domain as the owner. Shared Operations consented to both principles as written, without objecting to a change. I keep both, as follows:

  | | |
  |---|---|
  | previous | consent with change, EP-ARC-10 and EP-DOM-08 |
  | updated | unchanged |
  | new_evidence | Risk & Compliance's open question on state money-transmission law (EP-ARC-10) supports my wording: money that never passes through Durion's accounts keeps Durion away from that question. |
  | constraint_check | Hard constraints 1 and 2 above still hold. |

### Point 5: conditions on the approval

- **Shared Operations P1 and P2.** P1 has the outcome bind at once and the use of a Technical deliverable bind from its publication. P2 publishes the set as version 1 through standards versioning. I can live with both.
- **Strategy & Governance's start date and transition rule.** I can live with it. One note for my domain: a team's work to come into line is paid from its own budget, as registered in Accounting & financial reporting. It is not a new funding envelope.
- **Risk & Compliance's general clause** ("legal obligations, legal holds and Business Support's security and privacy policies prevail"). I can live with it.

  *Proposal:* add "and Durion's own accounting policies govern its books and financial statements" to the clause. If that is adopted, I would drop my EP-DOM-08 change, because the clause would protect the same interest.
  - Builds on: `accounting-policy-maintenance.md`.
  - Needs agreement from: `mgmt-risk-compliance` and `mgmt-shared-operations`.

## Round 3

**In short.** I consent to Shared Operations' merged set, or stand aside where a point is outside my domain. I have no objection open. My position hasn't changed.

### Shared Operations' merged set (`mgmt-shared-operations.md`, Round 2)

| Section | My answer | Note |
|---|---|---|
| 1. EP-AI-08 | Stand aside | I can live with both versions: approve later, or approve now with the Product Teams line binding only once `pt-product-ontology` agrees. |
| 2. EP-OPS-10 | Stand aside | I can live with both versions of the interim wording: Shared Operations' "a recorded decision of the product's team", or Strategy & Governance's "the sign-off binds once its role is agreed". The legal hold is covered either by Risk & Compliance's change or by the general clause. A hold on finance records follows R-27, and both versions fit it. |
| 3. EP-ARC-04 (merged wording) | Stand aside, and I can live with it | Nothing in it touches money, billing or the books. |
| 4. Changes proposed by one member | Consent | Every member answered "can live with" on my changes to EP-ARC-10 and EP-DOM-08, so both stand as worded in round 1. On EP-DOM-06, the records owner's agreement is still needed; I don't block on it. |
| 5. Conditions on the approval (general clause, start date and transition rule with P1, P2) | Consent | I can also live with Risk & Compliance's wider clause, which adds the risk appetite and the report to Enterprise risk. I support its condition that a transition plan never excuses a gap in a legal obligation, a legal hold or a Business Support policy. |

### My proposal: add accounting policy to the general clause

No member answered it in round 2. It is an alternative to my EP-DOM-08 change, not a condition. I am satisfied with either of these outcomes:

- **(a)** The general clause adds "and Durion's own accounting policies govern its books and financial statements", and my EP-DOM-08 change is dropped.
- **(b)** The clause stays as it is, and my EP-DOM-08 change is kept.

What I would object to is neither: EP-DOM-08 approved as written, with no clause. That breaks hard constraint 1 above (`accounting-policy-maintenance.md`, open questions 1 and 4). No member has proposed it.

### Position

| | |
|---|---|
| previous | consent with change on EP-ARC-10 and EP-DOM-08; stand aside on points outside my domain |
| updated | unchanged; the accounting-policy clause is accepted as an alternative to the EP-DOM-08 change |
| new_evidence | none |
| constraint_check | Hard constraints 1 to 3 still hold under both (a) and (b). |

**Still to send to the steward, not an objection:** where the payment platform account sits for customers' own payments. Its answer would change a capability's owner, and Shared Operations supports sending it.
