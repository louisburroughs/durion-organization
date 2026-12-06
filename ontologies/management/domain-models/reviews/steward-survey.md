---
id: mgmt:domain-model/review/steward-survey
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Steward survey: the open questions from every journey

Every journey's review notes (`ontologies/<team>/domain-models/reviews/<journey>.md`) end with questions for the steward. There are 2,267 of them across all 545 journeys, many the same question asked from different journeys. This survey merges them into 544 questions, grouped by the domain that owns each and, within a domain, by theme.

Everything here is an agent's report or **Proposal**, not a decision. A recommendation becomes a decision only when it is recorded in a "Decisions from review" table.

## How it was made

1. The questions were gathered from the "For the steward" tables and sorted by the domain of the journey, or of the capability, they concern.
2. Each domain's agent merged duplicates, grouped related questions, wrote 2 to 5 lettered options for each and recommended one inside its own domain. Questions that only ask for a policy's content (a rate, a threshold, a legal text) were parked, and questions a recorded decision already answers were listed as such.
3. Where a domain kept a question that belongs to another domain, the owning domain's agent recommended an option, added one, or folded it into a question of its own ("same decision as … question N").

Every source question is cited as `#n` under the survey question that merges it, or under "Parked" or "Already decided". [`steward-survey-sources.md`](steward-survey-sources.md) maps each `#n` to its journey, its review notes and its wording.

## How to answer

Take one domain at a time. For each question, accept the recommendation or pick another letter; where it says "same decision as … question N", answer it there. Each answer is then recorded in the owning team's "Decisions from review" table (`record-decision`) and carried into the journeys, specifications and contracts it changes.

## Summary

| Team | Domain | Source questions | Survey questions | Recommended | Same as another | No recommendation | Parked | Already decided |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Management Team | [Finance & Investor Relations](#finance--investor-relations-management-team) | 99 | 20 | 19 | 1 | 0 | 2 | 1 |
| Management Team | [Human Resources](#human-resources-management-team) | 234 | 20 | 20 | 0 | 0 | 6 | 8 |
| Management Team | [Risk & Compliance](#risk--compliance-management-team) | 110 | 20 | 20 | 0 | 0 | 3 | 5 |
| Management Team | [Shared Operations](#shared-operations-management-team) | 129 | 20 | 20 | 0 | 0 | 4 | 1 |
| Management Team | [Strategy & Governance](#strategy--governance-management-team) | 226 | 20 | 20 | 0 | 0 | 3 | 6 |
| Management Team | [Team Management](#team-management-management-team) | 58 | 20 | 19 | 1 | 0 | 1 | 17 |
| Business Support Team | [Coaching & Advice](#coaching--advice-business-support-team) | 48 | 19 | 15 | 4 | 0 | 1 | 0 |
| Business Support Team | [Data Management & Security](#data-management--security-business-support-team) | 114 | 20 | 18 | 2 | 0 | 0 | 2 |
| Business Support Team | [Financial Advisory](#financial-advisory-business-support-team) | 45 | 20 | 14 | 6 | 0 | 1 | 0 |
| Business Support Team | [Legal](#legal-business-support-team) | 78 | 20 | 20 | 0 | 0 | 2 | 1 |
| Business Support Team | [Marketing & Analytics Enablement](#marketing--analytics-enablement-business-support-team) | 35 | 20 | 17 | 3 | 0 | 1 | 0 |
| Business Support Team | [People Enablement](#people-enablement-business-support-team) | 79 | 20 | 20 | 0 | 0 | 1 | 1 |
| Business Support Team | [Procurement Advisory](#procurement-advisory-business-support-team) | 23 | 13 | 9 | 4 | 0 | 0 | 0 |
| Business Support Team | [Service Management](#service-management-business-support-team) | 15 | 9 | 8 | 1 | 0 | 1 | 0 |
| Business Support Team | [Team Management](#team-management-business-support-team) | 70 | 20 | 19 | 1 | 0 | 2 | 6 |
| Technical Team | [AI & Agent Engineering](#ai--agent-engineering-technical-team) | 81 | 20 | 14 | 6 | 0 | 0 | 1 |
| Technical Team | [Architecture & Standards](#architecture--standards-technical-team) | 48 | 19 | 16 | 3 | 0 | 1 | 1 |
| Technical Team | [Delivery Practices & Tooling](#delivery-practices--tooling-technical-team) | 19 | 14 | 8 | 5 | 1 | 1 | 0 |
| Technical Team | [Experimentation & Innovation](#experimentation--innovation-technical-team) | 67 | 20 | 19 | 1 | 0 | 1 | 0 |
| Technical Team | [Knowledge Engineering](#knowledge-engineering-technical-team) | 44 | 16 | 12 | 4 | 0 | 0 | 0 |
| Technical Team | [Talent Development](#talent-development-technical-team) | 77 | 20 | 16 | 4 | 0 | 2 | 1 |
| Technical Team | [Team Management](#team-management-technical-team) | 65 | 20 | 19 | 1 | 0 | 4 | 1 |
| Product Team | [Customer Experience](#customer-experience-product-team) | 32 | 14 | 12 | 2 | 0 | 1 | 2 |
| Product Team | [Finance](#finance-product-team) | 93 | 20 | 19 | 1 | 0 | 2 | 1 |
| Product Team | [Go-to-Market](#go-to-market-product-team) | 79 | 20 | 20 | 0 | 0 | 1 | 1 |
| Product Team | [Management](#management-product-team) | 61 | 20 | 20 | 0 | 0 | 2 | 2 |
| Product Team | [Product Development](#product-development-product-team) | 72 | 20 | 20 | 0 | 0 | 1 | 1 |
| Product Team | [Product Evolution](#product-evolution-product-team) | 74 | 20 | 20 | 0 | 0 | 1 | 1 |
| Product Team | [Product Ontology](#product-ontology-product-team) | 92 | 20 | 20 | 0 | 0 | 1 | 1 |
| **All** | | **2,267** | **544** | **493** | **50** | **1** | **46** | **61** |

"Source questions" counts the numbers cited in the domain's section. A question with "same decision as" has no recommendation of its own; it is answered with the question it names.

## Finance & Investor Relations (Management Team)
99 input questions become 20 survey questions; the main theme is how money moves between Finance, the teams, the billing service, the board and outside authorities.

### What Finance hands back to the teams

**1. Which Finance outputs reach a team and Financial Advisory directly, and is a funding envelope a precondition of what follows it?**
Asked 7 times · Journeys: bss:journey/operating-budget-cycle, pt:journey/product-purchase-to-payment, pt:journey/new-product-initial-budget, bss:journey/new-team-hiring-readiness, … · Would change: stages and outcomes (spend report content, envelope preconditions, results exchange)

- A. One spend report holds supplier spend, expenses and card spend; it goes to the team and to Financial Advisory. The envelope travels through Product portfolio management and binds member choice and the first budget. **(recommended)**
- B. Same spend report, sent to the team only; the team brings it to Financial Advisory when it asks for advice. The envelope route stays the same.
- C. Supplier spend stays out of the report; teams see it in their own purchase records. Envelopes go straight from Capital planning to the team and Financial Advisory.
- D. The envelope is not a precondition: first members may be chosen before it is set.

Why: The decision on employee expenses, company cards and financial fraud has Finance report "the spend" back against budgets, and Payables pays team purchases, so supplier spend belongs in the report. Choosing people before money is set would contradict the recorded rule that a hire must fit the existing budget (5 December 2026). Under A, the results exchange gains period close and the participation calculation at stage 1. The funding envelope accounting stage names its owner, the Financial controller. Needs agreement from `bss-financial-advisory`, `pt-finance` and `mgmt-strategy-governance`. Sources: #28, #284, #316, #1009, #1673, #1789, #1796

### Capital decisions and who binds the company

**2. Who approves the capital allocation, borrowing and the terms of a capital raise, and who supports and signs the financing documents?**
Asked 5 times · Journeys: mgmt:journey/portfolio-capital-allocation, mgmt:journey/capital-raise, mgmt:journey/credit-facility-lifecycle · Would change: stages (a board or consensus stage), specification outcomes for allocation, credit facility and term sheet

- A. The Management Team agrees by consensus, then the board approves through Board reporting. A signatory on Governance's list signs, and outside legal counsel supports the documents. **(recommended)**
- B. The board alone approves; the CEO signs; Business Support's Contract counsel supports.
- C. The Management Team's consensus is enough; the board is told afterwards.
- D. The CEO approves within limits Governance sets; larger matters go to the board.

Why: The recorded decisions put a board check on the profit rules and on larger capital spending. Governance keeps the signatories, and Management legal advice comes from an outside service (both recorded, undated). Routing through Board reporting keeps one door to the board. Needs agreement from `mgmt-strategy-governance`. Sources: #551, #552, #1106, #1112, #1113

**3. How do changes to the finance system's configuration relate to the capital allocation, and what controls apply to them?**
Asked 3 times · Journeys: mgmt:journey/portfolio-capital-allocation, mgmt:journey/finance-system-change · Would change: stage 6 of the allocation journey, a requires edge, finance system configuration outcomes

- A. A change is made only when the allocation has been approved and an envelope needs new accounts or a new form. Every change is tested before use and can be reversed. Whoever configures does not post entries. **(recommended)**
- B. Every allocation round changes the configuration, after approval; testing and separation are left to the system vendor's defaults.
- C. A change may be prepared before approval but takes effect only after it; no separation of duties is required.

Why: Accounting & financial reporting owns the finance system's configuration and data (recorded, undated), so the controls on it are this domain's to set. Configuring for envelopes that are never approved leaves entries with nothing behind them. Sources: #1108, #1109, #1111

### Cash and payment runs

**4. How is the cash and payment-run cycle wired: where do payments due come from, who releases a run, and what does the forecast take in?**
Asked 8 times · Journeys: mgmt:journey/cash-and-payment-run-cycle, mgmt:journey/capital-raise, mgmt:journey/tax-and-statutory-filing-cycle, mgmt:journey/portfolio-capital-allocation · Would change: stages, owner of the release, outcomes of supplier payment and payment run planning

- A. All payments due, tax included, come through Payables. Treasury controls administration releases the run under the bank mandate, by a role separate from scheduling and paying. Cash flow and treasury management tracks receipts, facility headroom and triggered shortfall reports. **(recommended)**
- B. Payment run planning both schedules and releases, with a second approver; tax payments go straight from Tax & statutory filings to the run.
- C. Supplier payment assembles the payments due and pays; the treasurer schedules, releases and pays.
- D. As A, but a forecast shortfall shows only in the next periodic risk report.

Why: Governance holds the bank mandate and Capital planning operates the bank controls under it (recorded, undated). Separating scheduling, release and payment is the usual control behind that mandate. Treasury controls administration keeps the controls; it does not hold the cash. Whether dual sign-off is needed is the mandate's content. Needs agreement from `mgmt-strategy-governance` and `mgmt-risk-compliance`. Sources: #553, #554, #565, #567, #568, #1107, #1110, #1316

### Billing and non-payment

**5. How is work in the standard billing service divided between Durion and the provider, and between Revenue collection and the Product Team?**
Asked 8 times · Journeys: mgmt:journey/cash-and-payment-run-cycle, mgmt:journey/period-close, mgmt:journey/product-financial-wind-down, mgmt:journey/venture-financial-setup, … · Would change: providers in the graph, owner of the stop and of subscription activation, outcomes

- A. Durion runs the work itself on a bought service. Revenue collection sets the stop or resumption in the billing service; the product's billing integration applies it and reports back. Pricing & subscriptions activates subscriptions. **(recommended)**
- B. Collection and subscriptions are handed to the provider (provider hand-over); Durion handles only what the provider hands back.
- C. Bought service as in A, but the Product Team's DevOps carries out each stop as its own task.
- D. Bought service as in A, but Billing integration operation (DevOps) activates subscriptions.

Why: Billing configuration and data sit in Revenue collection (recorded, undated). Revenue collection does the whole stop, and the Product Team does not act on non-payment (recorded, undated). An automated integration is not the team acting. The Product Team's payment terms capability would drop "service suspension". Needs agreement from `pt-product-development`, `pt-go-to-market` and `tech-architecture-standards`. Sources: #570, #571, #1036, #1043, #1102, #1148, #1350, #1351

**6. After a stop for non-payment, how are a paid-but-not-resumed customer, a dispute of the stop and a long-stopped subscription handled?**
Asked 5 times · Journeys: mgmt:journey/non-payment-stop-and-resume, pt:journey/stopped-service-enquiry · Would change: stage 5, outcomes of the stop and stopped-service specifications

- A. The status shows "paid, resumption pending", and AI answers that from the status. Past a set time it becomes an incident for Revenue collection. Disputes return to Revenue collection. A subscription stopped past a set period ends, and Customer success carries out off-boarding. **(recommended)**
- B. A paid-but-not-resumed customer is a dispute for the Support specialist; disputes go to Customer dispute referral.
- C. A stopped subscription never ends by itself; the Product Team decides when to end it.

Why: Revenue collection runs the stop and the customer notice (recorded, undated). Customer success carries out off-boarding (recorded, undated). A chargeback reaches Disputes & claims only when the provider hands it back (recorded, undated). The time limits are policy content. Needs agreement from `pt-customer-experience`. Sources: #1035, #1038, #1039, #1040, #1041

### Winding down a product

**7. In a product's financial wind-down, who decides final refunds, and where do late items and unattributed receipts fall?**
Asked 6 times · Journeys: mgmt:journey/product-financial-wind-down, mgmt:journey/cash-and-payment-run-cycle · Would change: stage 2 order, outcomes of refund issuance, period close and provisions

- A. Unused prepayments are refunded by rule under the retirement decision. Discretionary credits stay with Customer success, or Product portfolio management once the team is gone. Billing ends after refunds. Participation is settled to the end date, and late or unattributed money waits in a suspense account. **(recommended)**
- B. Product portfolio management decides every final refund and credit. Billing ends first. Late items are charged against the former team's final share.
- C. All four kinds of ending are treated alike in the books. Unattributed receipts go straight to the corporate accounts.

Why: Customer success decides credits and refunds and Revenue collection issues them (recorded, undated). Product portfolio management decides retirement (recorded, undated). Accounting owns the participation rules (recorded, undated). Under A, asset and provision treatment differs by kind of ending, since a sale moves assets and a retirement disposes of them. Needs agreement from `bss-financial-advisory`, `mgmt-team-management` and `pt-customer-experience`. Sources: #566, #1138, #1139, #1140, #1141, #1142

**8. At a product's end, where does ending each team vendor sit, and how does it hand over to Payables and Company card administration?**
Asked 4 times · Journeys: mgmt:journey/product-financial-wind-down · Would change: stage 3's capability, an owner, a requires edge to Team purchase payment and card administration

- A. Product retirement execution in the Product Team ends vendors, then hands Payables the final invoices and card administration the cards that pay them. Each card records the vendors it pays. **(recommended)**
- B. Team vendor exit planning is widened to cover ending vendors at a product's end, with the same hand-over to Payables and card administration.
- C. Procurement in the Management Team ends the vendors, because the team may already be gone.

Why: The Product Team carries out a retirement, including ending contracts (recorded, undated). Payables and company cards sit in Finance (recorded, undated). Whether the exit plan is approved by a role or by consensus is `pt-finance`'s to answer. Needs agreement from `pt-finance` and `pt-product-evolution`. Sources: #1143, #1144, #1145, #1147

### Accounting, the close and fraud

**9. What may financial fraud controls do on their own, and how do they connect with Compliance's fraud-prevention strategy?**
Asked 5 times · Journeys: mgmt:journey/period-close, mgmt:journey/suspected-financial-fraud · Would change: outcomes of fraud controls, period close, payments, expenses and cards; stage 6 order

- A. A control may hold a payment or claim, never reject it, and a role other than the requester releases it. A period locks only when every alert is cleared or carried forward with a reason. Findings reach Compliance without names. **(recommended)**
- B. Controls only flag; nothing is held. A period may lock with alerts open. Findings go to Compliance as they are.
- C. As A, but a control may be corrected only after Compliance has issued the revised strategy.

Why: Fraud controls sit in Accounting and Compliance owns the strategy (recorded, undated). A hold protects the money without deciding the case, and stripping names respects personal data. Who agrees the strategy belongs to `mgmt-risk-compliance`. Under A, a control may be corrected under the strategy in force. Sources: #1097, #1098, #1310, #1311, #1312

**10. Where is the cost allocation method set, who agrees an accounting policy, and must an entry rest on a policy in force?**
Asked 3 times · Journeys: mgmt:journey/period-close, bss:journey/cost-allocation-method-upkeep · Would change: an owner, requires edges from fixed-asset and provision accounting, outcomes

- A. The method is an accounting policy in Accounting & financial reporting; Business Support advises and applies it. Material policies need the Management Team's consensus and go to the outside auditor. Entries require a policy in force. **(recommended)**
- B. Business Support owns the method; Accounting records its result.
- C. The accountable role holder alone agrees every policy; entries may be made before a policy exists and corrected later.

Why: This mirrors the recorded split for profit participation rules: Accounting owns them, Business Support applies them (recorded, undated). Governance arranges an outside auditor who reports to the board (recorded, undated). Needs agreement from `bss-financial-advisory`. Sources: #1099, #1100, #1101

### Tax and statutory filings

**11. Is an outside tax firm used for tax returns and tax planning?**
Asked 3 times · Journeys: mgmt:journey/annual-financial-statements-and-audit, mgmt:journey/tax-and-statutory-filing-cycle · Would change: providers and tool designs (provider hand-over or in-house), stage roles

- A. Yes, one outside firm prepares returns and advises on planning. Durion supplies the records and a Finance role approves. **(recommended)**
- B. An outside adviser for planning only; returns are prepared in-house.
- C. Both in-house.

Why: The Management Team already takes legal advice from an outside service (recorded, undated). Tax judgement at Durion's early size fits the same pattern, and the graph already records the tax capabilities as third-party. Sources: #525, #530, #1314

**12. What does Statutory financial filing cover, and which inputs must a filing wait for?**
Asked 6 times · Journeys: mgmt:journey/annual-financial-statements-and-audit, mgmt:journey/tax-obligation-in-new-jurisdiction, mgmt:journey/year-end-payroll-reporting · Would change: stages, the filing's recipients, an edge from statement preparation, scope

- A. It covers every statutory financial filing to any authority it is due to, including tax registration. Payroll returns stay in Payroll & benefits. Filings that need final figures require board-approved statements from Financial statement preparation. **(recommended)**
- B. As A, but registration with a tax authority is a capability of its own.
- C. Year-end payroll returns also move into Statutory financial filing.
- D. No filing waits for the audit or the board; filings use the books.

Why: The contract already says "the authority it is due to", so the tools file should follow it. Payroll & benefits owns payroll (recorded, undated), so its returns stay there. Needs agreement from `mgmt-human-resources` and `mgmt-strategy-governance`. Sources: #524, #526, #527, #528, #529, #1315

**13. At a new plan's set-up, which capability sets the plan's sales tax treatment, and how is a sales tax difference resolved?**
Asked 3 times · Journeys: mgmt:journey/product-billing-setup · Would change: stage 5 and stage order, outcomes of billing configuration and sales tax oversight

- A. Billing service configuration sets the treatment before the plan goes live; oversight leaves set-up and works in the filing cycle. Tax & statutory filings decides each difference, then the books or the configuration are corrected. **(recommended)**
- B. Billing provider management arranges the treatment with the provider at set-up; oversight stays in stage 5.
- C. The Product Team sets the tax treatment in its own configuration.

Why: The billing provider handles sales tax, but the configuration sits in Revenue collection (recorded, undated). A plan charging before its tax treatment is set would bill wrongly. Needs agreement from `pt-finance` and `pt-product-development`. Sources: #1133, #1134, #1135

### Capital raise and investor disclosure

**14. Who submits offering filings and periodic disclosures and answers the securities regulator, and which materials pass the compliance gate?**
Asked 5 times · Journeys: mgmt:journey/capital-raise, mgmt:journey/investor-reporting-cycle · Would change: stages 4 to 6, outcomes of offering filings and periodic disclosure, a context-map row

- A. New investor relations submits offering filings and Existing investor relations periodic disclosures, after outside counsel prepares and the gate clears them. Every outward raise document passes the gate. Compliance takes over any inquiry. **(recommended)**
- B. Compliance's Regulatory filings and inspections submits every securities filing and answers the regulator.
- C. The outside securities service submits on Durion's behalf; only pitch materials pass the gate.

Why: The context map gives offering filings to New investor relations. Compliance leads every government inquiry (recorded, undated). A periodic disclosure is gated inside stage 5 after it is prepared. Under A, stage 6 drops Regulatory filings and inspections unless another notice falls due. Needs agreement from `mgmt-risk-compliance` and `mgmt-strategy-governance`. Sources: #549, #557, #559, #865, #866

**15. When does an investor count as committed, when is the investor handed to Existing investor relations, and what if capital does not arrive?**
Asked 3 times · Journeys: mgmt:journey/capital-raise · Would change: stages 6 to 8 and their order, handover and receipt outcomes, a closing stage

- A. An investor is committed once the financing documents are signed. Handover follows receipt of the capital (stage 8 after 7). Filing timing follows the law, not the receipt. If capital falls short, the investor stays with New investor relations. **(recommended)**
- B. Handover at signing (stage 6), with a way back to New investor relations if the capital does not arrive.
- C. Commitment counts only on receipt; the offering filing waits for the receipt.

Why: Existing investor relations reports on capital actually held, so it should take investors whose money has arrived. When a filing is due depends on securities law that is not in the RAG. Sources: #550, #555, #556

### Questions that belong to other domains

**16. Where two teams keep the same record or check, is there one authoritative copy the others read?**
Asked 5 times · Journeys: mgmt:journey/capital-raise, mgmt:journey/investor-reporting-cycle, mgmt:journey/product-billing-setup, mgmt:journey/suspected-financial-fraud, … · Would change: owners, and whether tool designs lose their own check or record

- A. One authoritative record or check in one place; the others read or call it. **(recommended)**
- B. Each team keeps its own; they are reconciled from time to time.
- C. Decide case by case: signature limits, licence records, dependency findings, AI model dependencies.

Why (Procurement Advisory, which owns this): Proposal: one authoritative record or check, kept where its source sits, that the other teams read or call. Two copies of a signature limit or a licence record will drift, and the advice I give is only as good as the record it reads. Needs agreement from tech-architecture-standards, tech-ai-agent-engineering and bss-data-management-security. Sources: #563, #867, #1136, #1313, #1317

**17. Where do people-related records sit, and how much personal data do they hold?**
Asked 8 times · Journeys: mgmt:journey/capital-raise, mgmt:journey/period-close, mgmt:journey/portfolio-capital-allocation, mgmt:journey/product-financial-wind-down · Would change: owners, outcomes, and whether some capabilities touch personal data

- A. Each owning team keeps its own record and passes on only aggregates or the minimum needed. **(recommended)**
- B. Central records in Human Resources or Workplace technology & support, read by the teams.
- C. Decide case by case: TMLU records, mediation checks, people-risk trends, identities, single-holder access, readiness findings.

Why (Human Resources, which owns this): The employee record stays in Human Resources' HR/payroll system (my question 9), teams keep their own TMLUs, and the Technical Team keeps its development records; each passes on only aggregates or the minimum needed, which keeps personal data where it belongs. Needs agreement from the co-owning agents named in the question. Sources: #564, #1104, #1105, #1114, #1115, #1116, #1150, #1151

**18. Who buys shared components and AI model access, and are security, privacy and sanctions checks conditions of a purchase?**
Asked 5 times · Journeys: mgmt:journey/annual-financial-statements-and-audit, mgmt:journey/cash-and-payment-run-cycle, mgmt:journey/period-close, mgmt:journey/venture-financial-setup, … · Would change: the purchase's owner, preconditions of model integration and purchasing, stages

- A. Procurement buys and holds the contract for anything used across teams. The checks are conditions a purchase waits on. **(recommended)**
- B. The Technical Team or each Product Team buys for itself; the checks are advice only.
- C. Procurement buys; the checks are conditions only above a risk threshold.

Why (Shared Operations, which owns this): Matches questions 7 and 6 together: Procurement buys what is used across teams, and sanctions screening and Business Support's security policies are binding, so the checks are conditions of the purchase, not advice or risk-tiered. Needs agreement from bss-data-management-security and bss-procurement-advisory. Sources: #531, #572, #1103, #1149, #1352

**19. Where are the board's membership approval, the risk appetite and the line between routine notices and inquiries set?**
Asked 3 times · Journeys: mgmt:journey/capital-raise, mgmt:journey/cash-and-payment-run-cycle · Would change: outcomes of board membership changes and risk appetite reporting; which capability handles a notice

- A. Governance sets all three as written rules, with the board approving its own membership changes and the risk appetite.
- B. Membership by shareholder vote or investor agreement; risk appetite and the notice line set by Enterprise risk and Compliance. **(recommended)**
- C. Decide each when the first case arises.

Why (Strategy & Governance, which owns this): Proposal: the domain map says the board is the founders and whoever the investors put on it, so membership follows the shareholder vote or investor agreement (under Delaware law stockholders elect directors; still to be checked against the corporate documents, not in the RAG), and Governance only records it. The risk appetite and the notice line sit in Enterprise risk and Compliance, with Governance reporting the appetite to the board. Needs agreement from mgmt-risk-compliance. Sources: #560, #561, #569

**20. May AI send kaizen and gemba walk invitations and settle logistics with no person present?**
Asked once · Journeys: mgmt:journey/non-payment-stop-and-resume · Would change: the hosting scenario's outcome and what the tool holds for a person

- A. Yes, AI sends and settles; a person hosts the walk.
- B. No, AI drafts and a person sends.

Recommendation: same decision as Coaching & Advice question 9; answer it there. Survey question 9 covers whether AI may send walk invitations and settle logistics. AI may do so for a walk a person set up, and a person hosts. Sources: #1042

### Parked: policy content
- Which periodic disclosures, if any, Durion Software Solutions owes a securities regulator, and when (US federal and state securities law; not in the RAG) (#864)
- How many times, and when, a failed payment is retried before service stops (#1034)

### Already decided
- New investors' board seats reach Governance as nominations through Existing investor relations; the Decisions from review row on board membership changes gives no date (#562)

## Human Resources (Management Team)
234 input questions became 20 survey questions; the main themes are where separation, new-hire set-up, moves between teams and pay sit, and how personal data stays inside Human Resources.

### Separation and termination

**1. Who decides a termination, is it decided person by person, and does a team's removal of a member or a failing-team determination start a case by itself?**
Asked 7 times · Journeys: mgmt:journey/collective-separation, mgmt:journey/termination · Would change: owner of termination decision; stage 1 of termination; referral scenarios

- A. The CEO or the CTO decides each case person by person, and Employment & separation prepares it. A removal from a team or a failure determination never starts a case by itself. **(recommended)**
- B. The Management Team decides each case by consensus. A team's removal of a member starts a case automatically.
- C. A named role in Employment & separation decides. A collective measure is decided once for everyone affected.

Why: Termination is reserved to the Management Team, and Governance's list already gives complaint outcomes to the CEO or the CTO. A whole-team consensus would spread personal data beyond Human Resources. Whether the member takes part in the consensus on their own removal, and whether resolution comes first, belongs to pt-management. Sources: #581, #585, #1342, #1344, #1345, #1346, #1347

**2. Which capability settles final pay and gives the leaver signal after a separation, and how do a retirement and a C-level resignation come in?**
Asked 13 times · Journeys: mgmt:journey/collective-separation, mgmt:journey/voluntary-separation, bss:journey/person-access-lifecycle · Would change: stages 4 to 8 of both journeys; typed edges to access revocation and device recovery

- A. Offboarding hands final pay to Payroll & benefits for every leaver and triggers joiner-and-leaver setup, device recovery and access revocation. Termination execution only carries out a recorded termination. The collective measure hands nobody to payroll; it removes people from the affected list when no termination is decided. A retirement follows the resignation route; a C-level resignation goes to the board through Governance. **(recommended)**
- B. Termination execution settles final pay for every separation, including resignation and death. Offboarding only recovers devices and closes access.
- C. Payroll processing with leave administration settles final pay straight from the notice of separation. Neither capability hands it over.

Why: The graph says termination execution follows a recorded decision, and one hand-over avoids paying final pay twice. The board sets the C-level roles (recorded decision). Needs agreement from mgmt-shared-operations and bss-data-management-security. Confidentiality and who receives a coordinator's own resignation belong to bss-team-management and mgmt-team-management. Sources: #348, #582, #583, #588, #589, #1358, #1359, #1360, #1366, #1367, #1368, #1369, #1370

**3. In a collective measure, how does the signal arrive, how are the people affected named and offered other places, and is advance notice a stated condition?**
Asked 6 times · Journeys: mgmt:journey/collective-separation, mgmt:journey/people-strategy-and-workforce-planning · Would change: stages 1 and 2 (a redeployment stage); collective-separation-measures outcome; headcount owner

- A. The signal goes to Workforce planning, which sizes the measure in aggregate. Collective separation measures names the people, and teams may select them first. Notice becomes a precondition. Headcount is kept in employee record keeping. **(recommended)**
- B. The signal goes straight to Collective separation measures. There is no redeployment stage, and notice stays behind Compliance's published obligations.
- C. Product portfolio management settles redeployment before the signal, and Human Resources receives only the final list.

Why: Talent acquisition is the Human Resources subdomain Strategy & Governance already reaches, and hiring stays with the teams, so redeployment can only be an offer. Needs agreement from mgmt-strategy-governance and mgmt-risk-compliance. Sources: #594, #595, #1076, #1080, #1082, #1083

**4. What does Human Resources offer people who leave (outplacement, well-being support, exit feedback), to whom, and when?**
Asked 7 times · Journeys: mgmt:journey/collective-separation, mgmt:journey/voluntary-separation · Would change: stages 6 and 7 of both journeys; owner of exit feedback; outplacement precondition

- A. Durion pays for outplacement for anyone it separates. Well-being event support, part of Well-being programmes, starts at the announcement and covers leavers and colleagues who stay. Exit feedback is voluntary, asked before access is recovered, and teams receive aggregates only. **(recommended)**
- B. Outplacement only in collective measures; well-being support only for people still employed; exit feedback becomes part of offboarding.
- C. No outplacement by default; event support is a capability of its own; exit feedback only after a resignation.

Why: Organizational well-being already holds support programmes, and personal data stays inside Human Resources, so no team receives an individual's exit feedback. Sources: #584, #586, #587, #1361, #1362, #1364, #1365

### Complaints and reports

**5. How is a complaint routed at intake, when is the person reporting protected, and who decides an outcome not about a Management Team member below C-level?**
Asked 10 times · Journeys: mgmt:journey/conduct-complaint, mgmt:journey/governance-report-handling, mgmt:journey/payroll-run · Would change: stage 2 and stage 5 roles; owner of the outcome decision; intake and protection scenarios

- A. Intake accepts employees, former employees, applicants and contractors. Peer disagreements are offered conflict coaching. Complaints about Governance members count as reports about Governance. C-level reports go to the board on a new row. Protection starts once, at intake. A non-investigator decides outcomes. **(recommended)**
- B. Only current employees may complain. The investigator decides. C-level reports go through Governance's board reporting. Protection starts when an investigation opens.
- C. Every outcome goes to the CEO or the CTO, added to Governance's list. Reports about Governance's own rules go to the board.

Why: Recorded decisions say nobody investigates a complaint about themselves, Human Resources takes reports about Governance, and the board decides for C-level executives. Separating investigation from decision protects fairness; a board outcome is applied here only for its employment effects. Sources: #632, #633, #634, #825, #826, #827, #828, #829, #1065, #1067

### Taking on a new hire

**6. What must hold, and in what order, before a new hire is handed to the team on the first day?**
Asked 13 times · Journeys: mgmt:journey/new-hire-employment, pt:journey/member-hiring · Would change: stages 5 to 9 and their edges; intake, record, payroll, benefits and onboarding preconditions

- A. Intake waits until conditions are published. The joiner signal comes on signing, and access follows by rule. The team gets the hire on the first day, after eligibility is verified. Benefits enrolment may finish later. Devices are usual, not a condition. **(recommended)**
- B. The order is only a sequence. The team gets the hire as soon as the agreement is in force, and undoes the membership later if eligibility fails.
- C. Everything, including devices and benefits enrolment, must be complete before the hand-back to the team.

Why: Recorded decisions (4 December 2026) approve a hire on condition that eligibility is verified, and sign only for an approved hire. Giving the joiner signal early serves a person equipped on day one. Needs agreement from mgmt-shared-operations and pt-management. Sources: #964, #969, #972, #975, #976, #978, #982, #983, #984, #986, #989, #1643, #1646

**7. Where do state payroll tax registration, state new-hire reporting, the default withholding and time recording sit?**
Asked 5 times · Journeys: mgmt:journey/new-hire-employment, mgmt:journey/payroll-run · Would change: owner of registration and reporting; stage 7 gap; time-recording scope

- A. All in Payroll & benefits. Payroll tax withholding covers registration and new-hire reporting, and applies the federal default when no certificate is given. Time is recorded for every employee. **(recommended)**
- B. Registration and new-hire reporting sit in Tax & statutory filings, and Payroll & benefits supplies the facts.
- C. Compliance holds registration and reporting, and Payroll & benefits only withholds.

Why: Payroll & benefits owns payroll administration and the HR/payroll system's data (recorded decision); Compliance publishes the obligations. Which states apply stays open. Needs agreement from mgmt-finance-investor-relations and mgmt-risk-compliance. Sources: #970, #973, #974, #990, #1066

**8. How does a non-Product team's own hire reach Talent acquisition, and how does a placement in the Technical Team relate to that team's own selection?**
Asked 13 times · Journeys: mgmt:journey/new-hire-employment, mgmt:journey/technical-team-placement, mgmt:journey/role-and-pay-framework-publication, pt:journey/member-hiring · Would change: stages 1 and 9 for non-Product teams; new context-map rows; placement and onboarding preconditions

- A. Every team uses the Product Team's row, with no approver between selection and intake. A placed person needs no team selection. A self-selected Technical hire skips placement. Graduates go to Talent acquisition. The board handles C-level hires. **(recommended)**
- B. The Technical Team keeps its Membership coordinator's approval, and a placed person also needs the team's own selection.
- C. Non-Product teams' hires need no context-map row, and all Technical Team hires pass through placement.

Why: One hiring shape for all teams was decided on 4 December 2026, and the board sets the C-level roles. For a Management Team hire, intake and offer go to someone outside the selecting consensus. Screening requests go straight to screening, and budget advice is optional. Needs agreement from tech-team-management, tech-talent-development, bss-people-enablement and bss-financial-advisory. Sources: #968, #980, #987, #991, #992, #993, #995, #996, #997, #1239, #1340, #1341, #1635

### Records and moves between teams

**9. Where does the employee record sit, and do Technical Team assessments, plans and outcomes reach Human Resources about a named person or only in aggregate?**
Asked 8 times · Journeys: mgmt:journey/collective-separation, mgmt:journey/death-in-service, mgmt:journey/employee-transfer-between-teams, tech:journey/mentor-capacity · Would change: owner of employee-record-keeping; readers of assessments; three realizations

- A. The employee record is in the HR/payroll system. Payroll & benefits owns its data; Employment & separation records employment facts. Technical Team assessments, plans and findings stay with that team. Only role-changing outcomes cross by name; the rest is aggregate. **(recommended)**
- B. The whole record sits in Employment & separation, and Technical Team assessments and plans are kept there too.
- C. The Technical Team keeps its records and sends every outcome individually.

Why: The recorded split by layer gives Payroll & benefits the system's data, and personal data stays inside the domain; development data is not employment data. Needs agreement from tech-talent-development and bss-data-management-security. Sources: #596, #717, #748, #754, #971, #1338, #1373, #2100

**10. Which Human Resources capability receives an agreed move between teams, does it change role and pay, and what consent and withdrawal rules apply?**
Asked 14 times · Journeys: mgmt:journey/employee-transfer-between-teams, mgmt:journey/role-and-pay-framework-publication · Would change: stages 1 and 2; scope of advancement outcome intake; member-exchange scenarios

- A. Advancement outcome intake receives every move, including exchanges, rebuilds and moves to the Management Team, and names the role after the move. Pay changes only if the role does. The member must agree. A move may be withdrawn before it takes effect. **(recommended)**
- B. A new move-intake capability in Talent acquisition receives moves, and the Technical Team's transfer hand-over tells Human Resources.
- C. Human Resources learns only from the Technical Team's outcome report, and an exchange between Product Teams needs no Human Resources step.

Why: Talent retention already draws on the Technical Team's transfer outcomes, and one intake closes the gap. A failed consensus follows the hiring route decided on 5 December 2026. The accountable hand-over role belongs to tech-talent-development. Needs agreement from pt-management and tech-team-management. Sources: #746, #747, #749, #750, #751, #752, #753, #757, #758, #759, #760, #763, #764, #1241

### Pay, roles and profit share

**11. What can a pay and reward decision decide, and where are the yearly adjustment, its costing and the pay change on a new rate settled?**
Asked 9 times · Journeys: mgmt:journey/new-role-request, mgmt:journey/people-strategy-and-workforce-planning, mgmt:journey/role-and-pay-framework-publication, mgmt:journey/yearly-pay-rate-adjustment · Would change: mode of pay-and-reward-decisions; owner of the yearly adjustment; stage order

- A. Each rate is one figure, applied by rule without case approval. The yearly adjustment changes the frameworks in Talent acquisition and is agreed by consensus once costed. Pay moves when a loaded rate takes effect. System changes are tested first. **(recommended)**
- B. Each rate is a range, Talent retention approves each decision, and it also decides the yearly adjustment.
- C. Each rate is one figure, but a person approves every application, and the adjustment may be agreed uncosted.

Why: The domain map gives every role one known, published rate and keeps base pay at that rate, so there is nothing case by case to judge. Who agrees the costing method belongs to bss-financial-advisory. Sources: #1003, #1073, #1075, #1094, #1234, #1235, #1396, #1397, #1398

**12. Are role competencies part of the published frameworks, may a team request an unpublished role, and how do the frameworks relate to the skills framework and the announcement?**
Asked 7 times · Journeys: mgmt:journey/new-role-request, mgmt:journey/role-and-pay-framework-publication · Would change: whether the new-role-request stages stay; edge to role-competency-definition; stage 6

- A. Competencies are published with each role. A team may request a role, and the Management Team decides. The skills framework is only read and must fit the competencies. Announcements follow publication and name nobody. **(recommended)**
- B. Competencies are separate guidance. The team decides when an existing role fits. The skills framework prevails where the two differ.
- C. A role is not published until announced, and the Brand and communications steward's approval holds publication back.

Why: Recorded decision: the Management Team determines the roles and their base pay. How a skills revision stands belongs to tech-talent-development; announcement rules belong to mgmt-strategy-governance. Sources: #999, #1000, #1237, #1238, #1245, #1246, #1247

**13. Does bonus payout take every team's allocation by the same route and terms, and what is checked and held before money moves?**
Asked 16 times · Journeys: mgmt:journey/profit-share-bonus-payout, mgmt:journey/new-role-request, mgmt:journey/people-strategy-and-workforce-planning · Would change: stages 2 and 3; scope of the bonus payout contract; new context-map rows

- A. One route for all teams; each paid as it arrives, the Management Team's after board approval. Allocations stay with the team. Payroll checks the recorded decision, payroll status and total. Tax rules govern the payout. No pay while consensus fails. **(recommended)**
- B. Payout waits for every team's allocation, and the approval before money moves sits in the pay run.
- C. Only Product Teams use bonus payout; other teams' shares are paid as regular payroll items.

Why: Payroll & benefits pays the bonuses teams allocate, and the board approves the Management Team's profit rules (recorded decisions). What the Business Support and Technical Teams' shares may fund belongs to their team-management agents. Sources: #1002, #1004, #1093, #1095, #1211, #1212, #1213, #1215, #1216, #1217, #1218, #1219, #1220, #1225, #1226, #1227

**14. How is profit share split in the year of a move, and how is a payroll funded, released and remitted when payment fails?**
Asked 8 times · Journeys: mgmt:journey/employee-transfer-between-teams, mgmt:journey/payroll-run · Would change: stage 3 of the transfer journey; stages 4 and 5 of the payroll run; eligibility set-up edge

- A. Profit share is split by time in each team, including product-to-product moves. Rule-setting publishes the rule, and eligibility set-up requires it. Capital planning approves funding, Payables releases, and payroll taxes are remitted on time. **(recommended)**
- B. The team held at period end gets the whole share. Payroll & benefits pays on its own bank link once funding is approved.
- C. A rule decision is made for each move. Payroll tax remittance waits until the payroll is paid.

Why: Accounting & financial reporting owns the profit rules, and Payroll & benefits applies them (recorded decision). Late tax remittance would add penalties to a payment failure. Needs agreement from mgmt-finance-investor-relations. Sources: #741, #742, #743, #744, #745, #1062, #1063, #1064

### People strategy and reserved decisions

**15. Who agrees the people strategy and workforce plan, what does it take from capital and the portfolio, and does it bind the teams?**
Asked 15 times · Journeys: mgmt:journey/people-strategy-and-workforce-planning, mgmt:journey/collective-separation, mgmt:journey/termination, mgmt:journey/role-and-pay-framework-publication · Would change: stages 1, 2 and 5; the approve operation

- A. Management Team consensus is the only approval. The plan informs teams and binds none. It takes the portfolio's team capacity needs, not funding envelopes. A plan that does not fit is cut, and the gap goes to Capital planning. **(recommended)**
- B. The accountable role approves first, then the team agrees. Envelopes come directly from Capital planning, and the plan constrains team hiring.
- C. The CEO decides the plan, and a plan that does not fit reopens the envelopes.

Why: Consensus stays the rule, and hiring decisions stay with the teams (recorded decisions). Who decides product, capital, theme, venture and failure decisions belongs to mgmt-strategy-governance and mgmt-finance-investor-relations; product-idea modelling belongs to pt-product-ontology. Sources: #593, #598, #756, #1071, #1072, #1074, #1078, #1079, #1081, #1085, #1086, #1087, #1088, #1242, #1343

### Long absence

**16. What is a team told of a long absence and a return, by whom, and how are non-return, accommodation and sensitive enquiries handled?**
Asked 13 times · Journeys: mgmt:journey/long-absence · Would change: hand-overs between stages 2 and 3 and at stage 6; new rows to each team; AI setting of two enquiry operations

- A. Payroll & benefits tells the team, fact only, at the start and at return. Health or leave enquiries go to a person first. Incident facts to Compliance are de-identified. Accommodation sits in Organizational well-being. Employment & separation records non-return. **(recommended)**
- B. The member tells the team, and Human Resources sends nothing. An AI agent may receive and pass on absence notices unattended.
- C. Both the member and Payroll & benefits tell the team, and accommodation becomes a new capability in Payroll & benefits.

Why: Leave sits in Payroll & benefits and cover sits with the team (recorded decision); risk signals leave Human Resources as aggregates only. How cover is planned and agreed belongs to the team-management agents. Sources: #890, #892, #893, #894, #895, #896, #897, #898, #899, #900, #901, #902, #903

### Engagement and benefits

**17. How are engagement and retention signals gathered and shared, and what may the Management Team do about a long-unselected ready member?**
Asked 7 times · Journeys: mgmt:journey/benefits-programme-renewal, mgmt:journey/engagement-and-retention-review, mgmt:journey/people-strategy-and-workforce-planning, tech:journey/unselected-ready-member · Would change: stage 1 of engagement review; stage 3 row from coaching; retention-risk-review outcome

- A. Anonymous surveys, aggregates only. Coaching patterns arrive after a privacy check. Benefits advisers get aggregates only. Unselected-member reports go straight to retention-risk review; responses are noting, a suggestion, or action within published rates. **(recommended)**
- B. Talent retention may receive individual signals, and the report on unselected members comes through advancement outcome intake.
- C. No coaching patterns cross, and the Management Team only notes the risk.

Why: Organizational well-being gives enterprise risk aggregate signals only, and no team can be required to select a member. Needs agreement from bss-coaching-mediation. Sources: #532, #533, #766, #767, #1077, #2262, #2264

**18. Who chooses and holds benefits, well-being and outplacement providers, and what must hold before plans are offered or when a renewal fails?**
Asked 17 times · Journeys: mgmt:journey/benefits-programme-renewal, mgmt:journey/collective-separation, mgmt:journey/new-role-request, mgmt:journey/profit-share-bonus-payout · Would change: stages 1, 3 and 4 of renewal; stage 7 of collective separation; provider value

- A. Organizational well-being chooses providers; Procurement sources, contracts and holds the contract. Providers are engaged in advance. Plans need a plan document and named fiduciaries. A failed renewal extends plans. Outside providers deliver well-being. **(recommended)**
- B. Procurement's Corporate buyer chooses, and well-being keeps the relationship. Providers are engaged inside each stage.
- C. Durion's own people deliver well-being support, and the approver's choice is the only condition on a programme.

Why: Procurement holds vendor contracts and relationships, and the context map links benefits providers to Organizational well-being. Benefits renewal and plan-document questions are mine. Order approvals, screening, signature limits and counsel belong to mgmt-shared-operations and bss-legal. Sources: #534, #535, #536, #537, #538, #539, #540, #590, #591, #592, #597, #755, #1005, #1084, #1096, #1223, #1348

### Owned by other domains

**19. Is an identity separate from the accounts Workplace technology & support creates, how is single-holder access tracked, and how is access handled on a move?**
Asked 8 times · Journeys: mgmt:journey/death-in-service, mgmt:journey/employee-transfer-between-teams, mgmt:journey/technical-team-placement, mgmt:journey/voluntary-separation · Would change: owner of identity lifecycle; privileged access register; stage 5 of the transfer journey

- A. An identity is the account. Each team sees its own single-holder access. On a move, new access comes first and old access ends on the move date.
- B. An identity sits apart in Identity & access management. A company-wide register flags to Enterprise risk. Old access ends before new access is granted.
- C. An identity sits apart, single-holder access is tracked per team, and an exchange keeps the old access until the member returns.
- E. An identity sits apart in Identity & access management; a company register flags single-holder access to the holding team; on a move, new access is granted from the move date and old access is revoked once the team's handover is done. **(recommended)**

Why (Data Management & Security, which owns this): This combines questions 2, 8 and 9 in my survey: an identity outlives accounts, flags go to the team that manages its own key-person dependency, and handover comes before revocation. Needs agreement from mgmt-shared-operations. Sources: #715, #716, #738, #740, #1336, #1337, #1371, #1372

**20. Which record holds business decisions, budgets, TMLUs, IP and privacy requirements, and how is a retention period for employee records set?**
Asked 24 times · Journeys: mgmt:journey/conduct-complaint, mgmt:journey/long-absence, mgmt:journey/people-strategy-and-workforce-planning, mgmt:journey/voluntary-separation · Would change: owners of several registers; stage 7 of voluntary separation; several realizations

- A. Each team's decision record holds its business decisions, including executive outcomes as direction. Budgets appear in the books by reference. A Management TMLU record is added. Retention is a look-up, and a record may be closed with no period. **(recommended)**
- B. Each capability keeps its own record. Budgets are posted in the accounting system. The Records manager sets each period while a person leaves.
- C. One company-wide register holds decisions, IP and privacy requirements. Compliance must agree every retention period.

Why (Team Management, which owns this): Option A fits my own survey: question 1 makes the consensus outcome the team's decision record, and the three refs above add a Management TMLU record. A closed record kept until a period is published is the end state Human Resources already accepts. How budgets appear in the books, and how IP and privacy requirements are held, needs agreement from mgmt-finance-investor-relations, mgmt-strategy-governance and bss-data-management-security. Sources: #541, #635, #737, #769, #830, #906, #908, #1068, #1070, #1089, #1090, #1091, #1224, #1240, #1243, #1244, #1349, #1353, #1354, #1356, #1357, #1374, #1399, #1401

### Parked: policy content
- What a reset of emergency access consists of after a use (#907)
- What a reset of emergency access consists of after a use, asked again (#1069)
- What a reset of emergency access consists of after a use, asked a third time (#1400)
- The rule that the approver of an access exception is not the person who asked (#965)
- Which prevails when a retention rule is shorter than a legal minimum (#1355)
- Durion's rule for unused leave when employment ends, beyond what the law of the work location requires (#1363)

### Already decided
- Joiner accounts sit in Workplace technology & support, and access in Identity & access management, which joiner setup triggers (4 December 2026) (#962)
- Same split of accounts and access, 4 December 2026 (#985)
- Same split of accounts and access, 4 December 2026 (#998)
- Talent acquisition makes the offer on the team's selection, the Management Team's own hires included (4 December 2026) (#979)
- Talent acquisition makes the offer to the selected person (4 December 2026) (#1644)
- There is no budget confirmation, and a "does not fit" result stops the vacancy (5 December 2026) (#981)
- No budget confirmation is a condition of the hand-over (5 December 2026) (#988)
- No budget confirmation; a hire that does not fit cannot open a vacancy (5 December 2026) (#994)

## Risk & Compliance (Management Team)
110 input questions became 20 survey questions. The main themes are how a declared emergency runs, how team risk reaches the register, and who decides and pays in disputes and inquiries.

### Running a declared emergency

**1. Which role declares an emergency and takes its binding decisions, what may those decisions require, and how does the emergency close and get reviewed?**
Asked 8 times · Journeys: mgmt:journey/cross-team-emergency, mgmt:journey/insurance-claim, … · Would change: stage 2, 6 and 7 roles and capabilities; declaration, binding-decision and closure outcomes

- A. The Continuity and emergency coordinator declares and closes. The CEO or the CTO takes the binding decisions. Decisions bind for the duration only, and teams keep running their own response. The review sits in Continuity plan exercising (an unplanned exercise), which then sends a risk report to the register. **(recommended)**
- B. The CEO alone declares, decides and closes. A new capability holds the corporate review and feeds the register directly.
- C. The Management Team declares by consensus, with the CEO or the CTO as the named fallback when consensus cannot wait. The review is left to the teams' own post-incident reviews.

Why: The domain map makes declaring a Management Team reserved authority, held in Enterprise risk beside the continuity plan. It says teams keep handling their own incidents below that level, and that the CEO or the CTO decide when consensus fails (decision on the Management Team's own deadlocks). Reusing exercising avoids a new capability, and a risk report keeps the register's single input. Sources: #688, #691, #692, #693, #700, #844, #845, #846

**2. Who refers a situation that crosses teams into Enterprise risk, and does a security referral wait for the Privacy officer's notification assessment?**
Asked 6 times · Journeys: mgmt:journey/cross-team-emergency, pt:journey/security-incident-product-side, tech:journey/emergency-referral-and-response · Would change: stage 1 capabilities and callers of the referral; referral scenarios

- A. The owning team refers through its Consensus decisions & escalation subdomain. Any member holding the incident role may refer without waiting for consensus. Security operations & incident response may also refer a security case. The first referral opens the case and the other joins it. Nobody waits for the notification assessment. The Technical Team refers only incidents in its own tooling. **(recommended)**
- B. Only Security operations & incident response refers when the cause is security. The Product Team refers only non-security incidents.
- C. Only the Product Team refers, always after a quick consensus. Business Support advises but never refers. The Technical Team's referral is removed.

Why: An emergency exists for matters that cannot wait for consensus, so a wait on consensus or on a privacy assessment defeats it. Two referral sources joined into one case keeps Product Teams as owners and Business Support enabling. Sources: #689, #690, #694, #695, #699, #702

### Insurance and customer data loss

**3. Is Insurance programme management the single Enterprise risk capability for everything insurer-facing: first-party losses, losses from incidents below emergency level, and the conditions insurers require of hires?**
Asked 3 times · Journeys: mgmt:journey/insurance-claim, pt:journey/member-hiring · Would change: insurance specification preconditions and scenarios; owner at the Enterprise risk end of the conditions-of-employment link

- A. Yes. It takes notice of any loss that may be insured, from any incident or team, and passes insurers' conditions to Talent acquisition. Risk assessment and treatment supplies the conditions the risk position requires. **(recommended)**
- B. Yes for losses and insurer conditions, but add a new capability for the risk-position conditions of employment.
- C. No. Losses below emergency level reach Enterprise risk only as ordinary risk reports, and insurance notifies only claims recorded in Disputes & claims.

Why: The domain map puts insurance in Enterprise risk and says insurers' requirements reach the conditions of employment through Enterprise risk. One insurer-facing capability keeps the insurer behind one anti-corruption layer. Sources: #847, #848, #1647

**4. When customer data is lost without a security breach, when does the report to Enterprise risk go, and what happens if a security cause or a duty to tell customers is found?**
Asked 4 times · Journeys: mgmt:journey/customer-data-loss-risk-report, pt:journey/customer-data-loss · Would change: order of stages 1 to 3 in both journeys; preconditions and notice scenarios

- A. A first report goes as soon as the loss is known and a final report at the end. Establishing what was affected may start before the cause is confirmed. If a security cause is found, the case passes to the security incident journey and Enterprise risk is still told. The duty-to-notify check runs before customers are told. **(recommended)**
- B. One report after the data is recovered. Confirmation of no breach comes first. The legal and notice check stays after the report.
- C. One report after recovery, but a security cause ends this journey without a report from it.

Why: Enterprise risk receives this report under the domain map, and an early report helps it see a cross-team or insured loss. A notice check after customers are told cannot change what they were told. Sources: #705, #706, #707, #708

### Risk reporting into and out of the register

**5. How does each team's own risk, including residual key-person dependency, reach the enterprise risk register?**
Asked 12 times · Journeys: mgmt:journey/enterprise-risk-reporting-cycle, bss:journey/team-risk-reporting, bss:journey/key-person-cover-planning, mgmt:journey/corporate-continuity-plan, … · Would change: context-map rows in three teams; stage 1 to 2 roles and edges; approval and empty-report scenarios

- A. A context-map row runs from each team's Team Management to Enterprise risk, and from Technical risk reporting too. The team sends one approved report per cycle, pushed on approval, saying "no risk" when there is none. Residual key-person dependency and continuity input go in that report. Consensus follows the team's own rules; nothing is added. **(recommended)**
- B. The same rows, but the Enterprise risk officer reads each team's report during collection. An absent report counts as no report.
- C. Teams' people risks go through Aggregate people-risk reporting in Human Resources. Other risks go directly. Each report needs the team's consensus first.

Why: Enterprise risk draws risk "from every domain and team", and each team manages its own key-person dependency (recorded decision). A pushed report with an explicit "no risk" lets the register tell silence from a draft. Sources: #651, #653, #770, #771, #772, #773, #775, #788, #789, #790, #791, #792

**6. Must a risk be in the register before Risk assessment and treatment assesses it, and does risk insight go back to every reporter?**
Asked 3 times · Journeys: mgmt:journey/delegated-limit-setting, mgmt:journey/portfolio-review-cycle, mgmt:journey/enterprise-risk-reporting-cycle · Would change: whether the register joins two journeys; who receives risk insight at stage 6

- A. Yes. A candidate limit or a revenue concentration is reported into the register first, and assessed before funding envelopes are set. Insight goes back to every reporter, Product Teams included, over agreed context-map rows. **(recommended)**
- B. Assessment may start without a register entry. Insight goes only to Product portfolio management and Security policy & risk.
- C. The register is required, but insight reaches Product Teams only through Product portfolio management.

Why: One register keeps appetite reporting complete. Product Teams are customers, so sending insight to them directly is a service rather than a gate. Sources: #720, #780, #1119

**7. May anything that identifies a person reach Risk & Compliance: people-risk reports, control-test evidence, health and safety incidents or continuity input?**
Asked 9 times · Journeys: mgmt:journey/enterprise-risk-reporting-cycle, mgmt:journey/regulatory-filing, mgmt:journey/corporate-continuity-plan · Would change: personal-data flags; scenarios for small groups, missing reports and evidence

- A. No, by default. Contributing subdomains supply trends already aggregated. A group too small to hide a person is merged into a larger one, or else withheld and Enterprise risk told why. People risk enters the register only through the approved report. Health and safety reporting and control-test evidence that law needs with names are kept and inspected inside Human Resources. Continuity input names responsibilities only. **(recommended)**
- B. Aggregates only, but control-test evidence and health and safety incidents may name people when Compliance needs them.
- C. Aggregate people-risk reporting reads the records itself and aggregates them. The Well-being and safety coordinator may also record risk directly.

Why: The domain map says people-risk signals are aggregate, "never individual data", and that HR sends aggregates only. Keeping named evidence inside Human Resources respects that and still meets legal reporting. Needs agreement from mgmt-human-resources and bss-data-management-security. Sources: #652, #774, #776, #777, #778, #779, #787, #1230

### Controls and certification

**8. Who has the final word on a control's test result and its fix?**
Asked 3 times · Journeys: mgmt:journey/control-testing-cycle, mgmt:journey/enterprise-risk-reporting-cycle · Would change: control testing and remediation outcomes; stage 7 of the control testing cycle

- A. An outside auditor's result stands as given. A retest that still fails keeps the same shortfall open under a revised fix. A fix that meets a legal obligation binds. For any other disagreement, the matter goes to Governance. **(recommended)**
- B. The Compliance officer approves every result, the auditor's included. A failed retest opens a new shortfall. Every disagreement goes to Governance.
- C. Compliance's fix always binds and is not escalated.

Why: The auditor reports to the board (recorded decision), so Compliance should not rework its results. Legal obligations are a constraint teams must accept; anything beyond that must not become a routine gate on a Product Team. Sources: #781, #782, #783

**9. How do certification audits relate to Compliance's control testing, and is Compliance the single point of contact with a certification body?**
Asked 6 times · Journeys: mgmt:journey/control-testing-cycle, mgmt:journey/certification-and-external-audit · Would change: control testing cycle stages 3 to 7; certification hand-over and outcome

- A. Certification stays in its own journey in Standards, which deals with the certification body itself. Its findings, and a refusal or loss, go to Compliance as shortfalls that start remediation and a retest. Compliance's control status carries them to the register and the board. Which certifications to pursue is decided by the Management Team on Standards' proposal. **(recommended)**
- B. Compliance is the single point of contact with every outside assessor, certification bodies included. Surveillance and renewal audits open the control testing cycle.
- C. Certification stays wholly in Standards and reports to Governance directly. Only listed findings start remediation.

Why: The single-point-of-contact decision covers government agencies, not certification bodies. Routing findings through control status gives one path to the register and the board. Needs agreement from mgmt-shared-operations. Sources: #636, #637, #638, #639, #640, #641

### Dealing with authorities

**10. Which capability speaks to an authority for routine filings, health and safety reports, tax enquiries and notices, and how do legal holds run in an inquiry?**
Asked 9 times · Journeys: mgmt:journey/government-inquiry-response, mgmt:journey/tax-assessment-or-audit, mgmt:journey/regulatory-filing, mgmt:journey/health-and-safety-reporting · Would change: stages of four journeys; approval scenarios; a missing hold-release step

- A. Routine filings and health and safety reports go through Regulatory filings and inspections, with one approval of the whole filing. Regulator relationship management keeps the record only. Routine questions on a filed tax return stay in Tax & statutory filings. An assessment, enquiry or audit runs the inquiry journey, and the tax journey is a concrete case of it. Compliance requests holds, may widen one while gathering, and requests release at closure. **(recommended)**
- B. Health and safety obligation tracking submits its own reports with its own approval. Regulator relationship management also delivers notices. The two inquiry journeys stay separate.
- C. Every exchange with a tax authority, routine or not, goes through Compliance.

Why: The domain map makes Compliance the single point of contact for an inquiry or audit, and lets it request a hold directly. One submission path gives one approval. Needs agreement from mgmt-finance-investor-relations. Sources: #835, #836, #838, #841, #842, #1231, #1232

**11. Before records go to Compliance for an inquiry, must the Privacy officer review them, and may an AI agent hold access to a restricted repository?**
Asked 2 times · Journeys: mgmt:journey/government-inquiry-response · Would change: hand-over preconditions; the AI agent flag and possibly the mode of records production

- A. A privacy review comes before every hand-over, and only a named person holds restricted-repository access.
- B. A privacy review only when personal data is found, and an AI agent may hold time-limited access that is recorded as its grant. **(recommended)**
- C. No privacy review as a condition, and an AI agent may search unattended.

Why (Data Management & Security, which owns this): A privacy review is needed only where personal data is in the records, so other hand-overs to Compliance are not slowed. An AI agent can hold restricted-repository access as a recorded, time-limited grant on its own identity, the same control as for persons. Sources: #832, #833

### Compliance results that other domains rely on

**12. Where a Compliance result governs another domain's step, does that step wait for it?**
Asked 4 times · Journeys: bss:journey/trade-compliance-advice, pt:journey/outside-service-contracting, mgmt:journey/obligation-adoption, mgmt:journey/product-sale-or-spin-off · Would change: requires edges and stages in four journeys; the outcome for an uncleared party

- A. Yes. Contract drafting requires the screening result for the party. A team's vendor is screened at selection on request to Compliance. Translation into standards starts only after publication. The outbound disclosure check is a step of the sale's stage 7. **(recommended)**
- B. Only for trade. Contract terms rest on the screening result; the other steps keep their present order.
- C. No. Business Support's advice and a team's self-check are enough; Compliance's results are inputs only.

Why: Trade compliance and its screening sit in Compliance (recorded decision), and legal obligations are among the constraints teams accept as they are. A gate tied to a legal obligation is not a routine approval gate. Needs agreement from bss-legal, bss-procurement-advisory and mgmt-strategy-governance. Sources: #490, #1044, #1168, #1715

### Disputes and claims

**13. Which role decides to pursue, settle or withdraw a claim, or agree a penalty with an agency, and when do the board and Governance's signature come in?**
Asked 7 times · Journeys: mgmt:journey/lawsuit-defence, mgmt:journey/supplier-or-third-party-claim, mgmt:journey/government-inquiry-response, mgmt:journey/customer-dispute-claim · Would change: roles at stages 3, 6 and 7; settlement scenarios; edges to above-limit signature and credit decisions

- A. The Disputes and claims lead decides within delegated limits. Above a limit, the CEO decides and the settlement is signed in Governance, and the board decides material matters. A service credit in a settlement is decided by Customer success & accounts within the team pricing limit. **(recommended)**
- B. The CEO decides every settlement, withdrawal and agency penalty. The board is told afterwards.
- C. Disputes & claims decides everything, including credits, and Governance signature is not required.

Why: Governance sets delegated signature limits and keeps signing authority, and credits fall under the team pricing limit (recorded decisions). Named CEO authority stays limited to Governance's list. Needs agreement from mgmt-strategy-governance. Sources: #713, #840, #877, #878, #885, #886, #1306

**14. Who instructs outside counsel for disputes and inquiries, through which purchase route, and what part does an insurer play?**
Asked 4 times · Journeys: mgmt:journey/lawsuit-defence, mgmt:journey/government-inquiry-response · Would change: stage 5 actors and edges; counsel and defence scenarios

- A. Disputes & claims instructs counsel for both, with Compliance leading the inquiry. Engagement goes through Corporate purchasing. Where a claim is insured, counsel and settlement follow the policy's consent terms, checked through Insurance programme management. **(recommended)**
- B. Compliance instructs its own counsel for inquiries. Disputes & claims engages counsel directly without Procurement.
- C. The insurer always chooses and pays counsel for covered claims, and Durion only follows.

Why: Instructing outside counsel is listed in Disputes & claims, and activities for the corporation buy through Procurement. The insurer's actual rights depend on policy wording, which is not settled here. Needs agreement from mgmt-shared-operations. Sources: #839, #879, #883, #884

**15. How do matters reach Disputes & claims from Product Teams, Human Resources, Finance and Business Support's Legal, and whose legal analysis does a case rest on?**
Asked 7 times · Journeys: mgmt:journey/customer-dispute-claim, mgmt:journey/lawsuit-defence, mgmt:journey/supplier-or-third-party-claim · Would change: new context-map rows; stage 1 and 2 hand-overs; edges between intake and case support

- A. Add rows from Customer success & accounts, Employment & separation and Accounting & financial reporting straight to Disputes & claims. Intake runs beside Legal's first reading. Once counsel is instructed, the case rests on counsel's analysis, and Legal supplies history and earlier advice. Fraud that implicates the Financial controller is investigated under Compliance with an outside investigator. **(recommended)**
- B. Product Team referrals come from Sales & customer contracts. Intake waits for Legal's first reading. The expert service's analysis remains the basis.
- C. Every referral passes through Business Support's Legal first, and fraud findings pass through Procurement.

Why: Disputes & claims covers every claim by or against the company (recorded decision). Direct rows avoid needless relays, and nobody investigates matters touching themselves (recorded decision). Needs agreement from pt-go-to-market, bss-legal, mgmt-human-resources and mgmt-finance-investor-relations. Sources: #711, #874, #875, #881, #882, #1303, #1304

### Questions that belong to other domains

**16. Which capability pays a settlement, judgment, tax or penalty the corporation owes, and which records and receives money a party owes it?**
Asked 3 times · Journeys: mgmt:journey/lawsuit-defence, mgmt:journey/government-inquiry-response, mgmt:journey/supplier-or-third-party-claim · Would change: missing capabilities at the final stages; their owner

- A. A new Payables capability pays, and Accounting & financial reporting widens to record recoveries and write-offs. **(recommended)**
- B. Capital planning pays such amounts from treasury, and Revenue collection receives recoveries.
- C. Supplier payment is widened to every outgoing payment.

Why (Finance & Investor Relations, which owns this): Every payment due, tax included, goes through Payables (our question 4), so a settlement or penalty is a Payables payment, and Accounting records recoveries and write-offs. Revenue collection collects customer revenue, not recoveries. Sources: #837, #880, #1305

**17. Where two teams' tool designs keep the same record or send the same notice, which one is authoritative?**
Asked 9 times · Journeys: mgmt:journey/control-testing-cycle, mgmt:journey/cross-team-emergency, mgmt:journey/obligation-adoption, mgmt:journey/lawsuit-defence, … · Would change: owners and outcomes for licence records, advisory notices and the AI model dependency record

- A. One record or notice per fact. The Technical tooling produces it and Business Support reads it.
- B. One record per fact, kept by Business Support, with the Technical tooling feeding it.
- C. Keep both, each for its own purpose.
- E. One record per fact, kept where the fact arises: component, licence-identifier and AI model dependency facts by the Technical tooling; legal clearance and legal advisory notices by Business Support; each side reads the other's. **(recommended)**

Why (Legal, which owns this): Neither side alone produces all these facts; keeping each where it arises avoids duplicates without making Business Support a gate. The privacy and AI-model parts need agreement from bss-data-management-security, tech-delivery-practices-tooling and tech-ai-agent-engineering. Sources: #642, #701, #709, #714, #843, #887, #1049, #1233, #1309

**18. Who buys and holds outside services: the billing provider, an outside tax firm, AI model provider accounts, and components the Technical Team sources?**
Asked 4 times · Journeys: mgmt:journey/enterprise-risk-reporting-cycle, mgmt:journey/insurance-claim · Would change: provider values in the graph; owner of the purchase; hand-over scenarios

- A. Procurement buys and holds all of them. Billing and tax preparation are provider hand-overs.
- B. Procurement holds the contracts, while billing and tax work stays in-house on bought services.
- C. Each team holds its own model provider account; Procurement holds the rest.
- E. Procurement holds the contract for each of them when the corporation or more than one team uses it; a model provider account that one Product Team uses alone is that team's, within its limits. Whether billing and tax work are provider hand-overs or in-house is decided separately by Finance. **(recommended)**

Why (Shared Operations, which owns this): Who holds the contract is Procurement's side and follows question 7; whether billing and tax work are handed over is the in-house or hand-over question (16 in my survey), which belongs to mgmt-finance-investor-relations, so the options here should not prejudge it. Sources: #784, #785, #849, #850

**19. Can a Product Team ask for a later date or an exception to a mandatory change, and where?**
Asked 1 time · Journeys: mgmt:journey/obligation-adoption, mgmt:journey/mandatory-cross-team-change · Would change: a mandatory-change planning scenario; possibly a stage

- A. Yes, to Shared services management, unless the date comes from a legal obligation. **(recommended)**
- B. Yes, to Standards, as for an exception to a standard.
- C. No exception.

Why (Shared Operations, which owns this): Shared services management declares the mandatory change and tracks it to the date (Management domain map), so a request for a later date goes there, and a date set by law cannot be moved. If the team wants an exception to the underlying standard itself, that still goes to Standards, as already decided. Sources: #1047

**20. Is anything kept of a mediation suitability check, and may it record that conflict coaching did not apply?**
Asked 1 time · Journeys: mgmt:journey/enterprise-risk-reporting-cycle · Would change: screening and escalation-history outcomes; whether the capability has a tool

- A. Only the outcome is kept, with no content. **(recommended)**
- B. Nothing is kept.
- C. The outcome and the reason are kept.

Why (Coaching & Advice, which owns this): Same decision as bss-financial-advisory/17. The outcome is kept as process history, and no content or reasons are kept because reasons could reveal what was said. Sources: #786

### Parked: policy content
- The criteria that classify a product incident and send it for referral (#698)
- The criteria that make a customer disagreement a dispute or claim to refer (#710)
- The test for when a claim pursuit needs outside counsel (#1307)

### Already decided
- A binding emergency decision cannot require the Technical Team to run anything in production. It still runs nothing in production (decision on keeping a product running when its team cannot, Management domain map, undated) (#703)
- The cross-domain contract's line settles that case as a refusal, by the same decision (Management domain map, undated) (#704)
- The subdomain that knows an inquiry's subject supplies its facts and records to Compliance directly (decision on government inquiries, Management domain map, undated) (#831)
- Compliance is the single point of contact once a tax authority opens an assessment, enquiry or audit (same decision, Management domain map, undated) (#834)
- Disputes & claims covers every claim by or against the company, including claims on a Product Team's supplier (decision on chargebacks and claims, Management domain map, undated) (#1308)

## Shared Operations (Management Team)
129 input questions become 20 survey questions; the main themes are where a standard is decided, how shared vendors are bought and checked, and how far Product Teams are bound.

### How a standard is decided

**1. Where is a standard decided, by whom, and where is the decision recorded?**
Asked 10 times · Journeys: mgmt:journey/technical-standard-approval, mgmt:journey/product-ontology-guideline-approval, mgmt:journey/obligation-adoption, … · Would change: owner of the decision; stages 2 and 4 of standard approval; approval scenarios

- A. Technical standards approval takes every decision, by Management Team consensus with the CTO's agreement. The AI agent and backup approvals become review steps. Standards records each decision with reasons. **(recommended)**
- B. The AI agent and backup and recovery approvals each decide their own area and keep their own decision record; Technical standards approval decides the rest.
- C. Standards decisions go on the CEO and CTO list: the CTO decides alone, and Governance records it.

Why: AI governance and backup requirements were decided to follow the standards path, and consensus is the rule; the CEO and CTO list holds only complaint outcomes. Under A, Established guideline rules bind only after one Standards decision; working standards from law are proposed by the Technical Team. Sources: #1045, #1153, #1155, #1323, #1325, #1328, #1329, #1332, #1334, #1335

**2. What must happen before Standards decides a proposed standard or guideline?**
Asked 3 times · Journeys: mgmt:journey/technical-standard-approval, mgmt:journey/product-ontology-guideline-approval · Would change: a required check stage and a possible consultation stage; a scenario in each approval

- A. A check against Business Support's security policies and Compliance's obligations is required. Product Teams are heard through the Technical Team's proposal, which records their comments. **(recommended)**
- B. The same check is required, and Standards also runs a consultation stage of its own.
- C. The check is advice only, and there is no consultation.

Why: Approved standards, Business Support's security policies and legal obligations are the only constraints teams must accept, so a standard must not contradict the other two. The Technical Team already works with Product Teams; a second consultation would repeat it. Sources: #1152, #1324, #1326

### Shortfalls and exceptions

**3. When a team or a service cannot meet an approved standard, how is the shortfall found and what follows?**
Asked 11 times · Journeys: mgmt:journey/standard-non-conformance, mgmt:journey/certification-and-external-audit, bss:journey/new-service-introduction, pt:journey/external-change-into-roadmap, … · Would change: outcome for a shortfall or late team; stage 6 of mandatory change; where test findings go

- A. Checks are offered, not forced into pipelines. A team that cannot conform asks Standards for an exception; the risk is registered with Enterprise risk, and the standard applies meanwhile. **(recommended)**
- B. As A, but a shortfall that is not corrected escalates to Governance.
- C. Checks are mandatory in every pipeline, and a service or change that fails is not released or offered.

Why: Decided earlier: a team asks Standards for an exception, decided after the Technical Team's advice, and Product Team interfaces are never routine gates. Under A, Standards cannot waive an embedded security policy or legal obligation without Business Support or Compliance. Certification findings go to Compliance, and the audit waits for them. Sources: #278, #451, #574, #575, #576, #577, #923, #1287, #1288, #1300, #1585

### Mandatory changes and critical vendors

**4. Who declares a change mandatory for every Product Team, and on what basis?**
Asked 6 times · Journeys: mgmt:journey/mandatory-cross-team-change, mgmt:journey/supplier-exit, mgmt:journey/obligation-adoption, tech:journey/shared-vendor-reselection · Would change: owner of the declaration; requires edges from a prior decision; what starts the Technical method

- A. The Management Team declares by consensus, only on a recorded decision: an approved standard that forces change, or a decision to exit a vendor. The declaration triggers the Technical Team's method. **(recommended)**
- B. The CEO or the CTO declares, as named authority.
- C. Shared services management declares on an accepted plan, before any decision to exit or adopt.

Why: Decided earlier: Shared services management declares and tracks the change, and consensus is the rule. Under A, the Standards record names a forcing change, and the supplied method shows if it was tried (needs agreement from `tech-experimentation-innovation`). Sources: #924, #925, #1046, #1299, #1301, #2214

**5. For a vendor every product depends on, who accepts the risk assessment and exit plan, and who decides to exit?**
Asked 6 times · Journeys: mgmt:journey/shared-vendor-contracting, mgmt:journey/supplier-exit · Would change: approver in the tool design; a decision stage in supplier exit; a requires edge to the continuity plan

- A. The Corporate buyer prepares both and the CTO must agree. The Management Team decides an exit by consensus, and the exit waits until the continuity plan is checked against that vendor. **(recommended)**
- B. The Corporate buyer accepts alone, and the CTO decides an exit.
- C. The Corporate buyer accepts and decides an exit alone, and the journey drops "service continuous" from its outcome.

Why: Procurement holds the contract and plans the exit, the Technical Team selects the vendor, and an exit forces every team to change. Who approves the continuity plan and whether it is revised belong to `mgmt-risk-compliance`. Sources: #1272, #1273, #1295, #1296, #1297, #1298

### Buying and vendors

**6. Are vendor checks (security, privacy, supplier risk, sanctions) conditions, and what must be done before a bought item is used?**
Asked 7 times · Journeys: mgmt:journey/shared-vendor-contracting, mgmt:journey/internal-system-lifecycle, tech:journey/build-or-buy-decision · Would change: order of stages 1 and 2; precedes edges becoming requires; a return path to selection

- A. Checks run while vendors are assessed and are conditions of signature. A failed check or unsigned contract returns to selection. Nothing is integrated or taken into the reusable set before signature. **(recommended)**
- B. Checks run after selection and are conditions of signature, but integration may start on selection.
- C. Checks are advice only, and the signer weighs them.

Why: Sanctions screening is a legal obligation and Business Support's security policies bind, so they cannot be advice only. A legal doubt about a licence goes to Business Support's Legal; needs agreement from `bss-data-management-security`, `bss-procurement-advisory` and `bss-legal`. Sources: #863, #1271, #1281, #1282, #1283, #1284, #1953

**7. Who buys and holds the contract for something several teams use, such as a shared component, an AI model account or a security test?**
Asked 11 times · Journeys: mgmt:journey/corporate-purchase, mgmt:journey/corporate-vendor-lifecycle, mgmt:journey/shared-vendor-contracting, mgmt:journey/certification-and-external-audit, … · Would change: owner of the purchase; request rows to the Technical Team; precondition of model integration

- A. Procurement buys and holds it when the corporation or more than one team uses it. The Technical Team's build-or-buy outcome is a recommendation. A single team buys its own within limits. **(recommended)**
- B. The Technical Team buys shared components and model accounts from its own budget.
- C. Each team buys its own share, and there is no shared contract.

Why: Procurement holds shared vendor contracts and buys for the corporation; the Technical Team runs nothing in production. Needs agreement from `tech-architecture-standards`, `pt-product-development` and `bss-procurement-advisory`, including whether licence records merge. Sources: #573, #580, #663, #685, #733, #1275, #1278, #1279, #1280, #1302, #1394

**8. How far does Procurement reach into Product Teams' vendors and the billing provider's daily operation?**
Asked 6 times · Journeys: mgmt:journey/corporate-vendor-lifecycle, mgmt:journey/shared-vendor-contracting, pt:journey/team-vendor-exit · Would change: stage 1 of spend review; stage 5 of team vendor exit; a new row from billing operations

- A. The spend overview shows team purchases from Payables' records, with no new duty on teams. A team vendor's risk goes to Enterprise risk. Billing provider performance matters pass to Procurement. **(recommended)**
- B. Teams must report their vendors and spend, and Supplier risk and exit planning also assesses team vendors.
- C. The overview covers corporate purchases only, and billing provider matters stay in Revenue collection & billing operations.

Why: Product Teams manage their own vendors within limits; a reporting duty would be a constraint outside the three allowed. Under A, the Management Team approves the category approach and corporate sourcing follows it (needs agreement from `pt-finance`). Sources: #681, #682, #683, #1269, #1270, #1884

**9. What must Corporate purchasing have before it buys, and what must Payables have before an invoice is payable?**
Asked 6 times · Journeys: mgmt:journey/corporate-purchase, mgmt:journey/workplace-joiner-equipping, mgmt:journey/workplace-leaver-recovery · Would change: stage 1 of corporate purchase; a requires edge; invoice and bookkeeping outcomes

- A. Purchasing waits for a recorded capital decision, from the Management Team or, for larger items, the board through Board reporting. The requester confirms receipt before payment. **(recommended)**
- B. Purchasing starts on the requester's stated need, and receipt is not a condition of payment.
- C. Purchasing waits for the board on every capital item, and receipt is confirmed by Payables.

Why: Recommendation covers the purchasing side only; capital spending is planned in Team budget & profit-share allocation, larger items going to the board. Invoice matching and how team budgets reach the books: none, belongs to `mgmt-finance-investor-relations` and `mgmt-team-management`. Sources: #656, #657, #660, #661, #1382, #1389

### Shared service agreements

**10. Are Technical Team services under service agreements in the same way as Business Support's services?**
Asked 7 times · Journeys: mgmt:journey/service-agreement-lifecycle, mgmt:journey/service-performance-review · Would change: roles at stages 4 and 6; a measurement stage; a withdrawal scenario for the offering

- A. Yes. The Technical Team drafts service levels and is a party, the catalog lists its services, simple measures are reviewed, and a withdrawn agreement withdraws the offering. **(recommended)**
- B. No. Only Business Support's services have agreements; Technical Team offerings are published without service levels.
- C. Agreements are made, but Technical Team services are not measured or reviewed.

Why: The domain map gives Shared services management the agreements with both the Business Support and Technical Teams. Needs agreement from `tech-experimentation-innovation` and `bss-service-management`. Sources: #1251, #1252, #1253, #1254, #1260, #1265, #1268

**11. What follows a service performance review, and does an agreed improvement bind the providing team?**
Asked 6 times · Journeys: mgmt:journey/service-performance-review · Would change: outcome for a poor review; roles at stage 4; a decline scenario; a new context-map row

- A. Improvements are proposals the team adopts or declines by its own consensus, and a decline is recorded for follow-up. Lasting shortfalls feed an agreement change. Reports cross on their own row. **(recommended)**
- B. Improvements agreed at the review bind the providing team.
- C. The review is only recorded; nothing is followed up.

Why: Decided earlier: each team improves its own processes and there is no central quality function; the review enables rather than gates. Needs agreement from `bss-team-management` and `tech-team-management`. Sources: #1255, #1257, #1258, #1259, #1261, #1264

### Workplace technology

**12. In an internal system's or device's life, what do the owning function and Business Support's policies decide, and what does Workplace technology decide alone?**
Asked 10 times · Journeys: mgmt:journey/internal-system-lifecycle, mgmt:journey/device-lifecycle-and-disposal, mgmt:journey/workplace-technology-planning-cycle · Would change: stage 1 and stage 6 capabilities; requires edges; access review and disposal outcomes

- A. The owning function states and accepts requirements before sourcing, with a security and data check. It also confirms access and keeps or disposes of its records; Workplace technology runs the platform. **(recommended)**
- B. The Workplace technology planner approves requirements alone, and Workplace technology holds and disposes of a retired system's records.
- C. Requirements are agreed jointly, but records move to Records management & retention on retirement.

Why: Decided earlier: platform in Workplace technology, configuration and data with the owning function; whoever holds a record applies holds and retention. Under A, a plan change stops sourcing, unconfirmed access lapses, and policies arrive by their own row. Sources: #729, #731, #851, #852, #853, #857, #858, #859, #860, #1393

**13. How is a new joiner's company software set up, and who approves it?**
Asked 6 times · Journeys: mgmt:journey/workplace-joiner-equipping, mgmt:journey/new-hire-employment · Would change: stage 8 of hiring employment; stage 4 of equipping; approve operations; an edge to purchasing

- A. Joiner and leaver setup installs a standard bundle with no per-joiner approval. Approval is needed only for payroll, finance or billing access. A missing licence starts a purchase, and set-up waits. **(recommended)**
- B. Company software administration sets up each joiner after a role holder approves, and set-up may start before a licence is held.
- C. Set-up waits for approval of each item, and licences are bought only on request from the joiner's team.

Why: The capability's own mode reason names approval only for payroll, finance and billing access. Under the decision of 4 December 2026, administrative access requests go to Identity & access management; first-day security guidance belongs to `bss-data-management-security`. Sources: #1375, #1377, #1378, #1379, #1380, #1381

**14. When someone leaves, in what order are access, accounts, licences and devices dealt with against legal holds?**
Asked 5 times · Journeys: mgmt:journey/workplace-leaver-recovery, tech:journey/member-resignation · Would change: stage order; requires edges to legal hold handling and break-glass custody; a wipe-stop scenario

- A. Access is revoked at once. No account is closed, licence released or device wiped until the hold check clears. A sole-held account goes into break-glass custody first. **(recommended)**
- B. The hold check comes before any step, including revocation.
- C. Leaver steps run as planned, and Records management tells the holder of any hold afterwards.

Why: Decided earlier: holds reach everything Durion holds, and break-glass custody sits in Workplace technology. Revoking access destroys nothing, so it need not wait. What a hold covers and who may lift it: none, belongs to `bss-data-management-security`. Sources: #1385, #1386, #1387, #1388, #2084

### Limits for unattended AI work

**15. When AI works with no person present, must a person confirm an effect that cannot be undone or that reaches outside?**
Asked 4 times · Journeys: mgmt:journey/internal-system-lifecycle, mgmt:journey/workplace-technology-planning-cycle, mgmt:journey/corporate-purchase, mgmt:journey/service-agreement-lifecycle · Would change: confirmation scenarios; capabilities' modes; precondition of support and supplier payment

- A. Yes. A person confirms each irreversible or outward effect, such as a disposal or payment. Otherwise AI acts within limits set in the capability's approved offering. **(recommended)**
- B. No. Approving the method once, per kind of work, is enough.
- C. A person confirms every effect, reversible or not.

Why: Records disposal and support limits are Workplace technology's; the AI-agent standards path leaves autonomy to approved limits. Needs agreement from `mgmt-finance-investor-relations` (invoice payment) and `bss-coaching-advice` (walk invitations). Sources: #658, #855, #1249, #1392

### Questions owned by other domains

**16. Are billing and tax-return work done in-house with bought tools, or handed to outside providers?**
Asked 7 times · Journeys: mgmt:journey/corporate-purchase, mgmt:journey/corporate-vendor-lifecycle, mgmt:journey/internal-system-lifecycle, mgmt:journey/certification-and-external-audit, … · Would change: providers in the graphs; hand-over scenarios; owner of subscription set-up

- A. Billing runs in-house on a bought service, and tax returns are prepared in-house.
- B. Billing and tax returns are both handed to outside providers.
- C. Billing runs on a bought service, and an outside tax firm prepares the returns. **(recommended)**

Why (Finance & Investor Relations, which owns this): Matches our questions 5 and 11: billing runs on a bought service Durion operates, and an outside tax firm prepares the returns. Sources: #579, #662, #684, #732, #861, #862, #1274

**17. How much personal data may a step keep when a later step might use it?**
Asked 8 times · Journeys: mgmt:journey/corporate-purchase, mgmt:journey/corporate-vendor-lifecycle, mgmt:journey/shared-vendor-contracting, mgmt:journey/workplace-joiner-equipping, … · Would change: whether compile, check and guidance steps touch personal data; tool designs' flags

- A. The least: contributors supply aggregates, a check records only that it was made, and session material stays in its own store. **(recommended)**
- B. Records are kept where a later step needs them, and aggregate reporting reads the source records.
- C. Each capability decides for itself.

Why (Coaching & Advice, which owns this): For Coaching & Advice, keeping the least is what the wall requires. A check records only that it was made, and session material stays in its own store. Other domains named answer for their own steps. Sources: #664, #665, #686, #687, #1276, #1277, #1286, #1376

**18. In a Product Team, does one role holder's confirmation stand, or must the member or the team agree too?**
Asked 3 times · Journeys: mgmt:journey/technical-standard-approval, mgmt:journey/workplace-joiner-equipping, mgmt:journey/workplace-leaver-recovery · Would change: scope change and matching scenarios; whether three teams share one matching design

- A. The role holder's confirmation alone stands.
- B. The role holder and the member affected must both agree.
- C. The team's consensus comes first.
- E. It depends on what is confirmed: a scope change that binds the team (such as one started from the roadmap) needs the team's consensus first; a match that changes one member's commitments needs that member's agreement too; a routine confirmation of a fact (equipment received or returned) stands on the role holder's confirmation alone. **(recommended)**

Why (Management, which owns this): This follows pt-management question 6 (consensus wherever an outcome binds the team, none for routine work) and question 8 (a member is a decider on their own commitments), so the three journeys can share one matching design with the split stated in it. Sources: #1331, #1384, #1391

**19. Through which channel does approved help content reach customers?**
Asked 1 time · Journeys: mgmt:journey/standard-non-conformance · Would change: where approved content is published

- A. Through the customer support desk's help centre.
- B. Inside the product itself.
- C. Each Product Team chooses for its product.
- E. Both the support desk's help centre and in-product help, published from one source in Customer onboarding & education. **(recommended)**

Why (Customer Experience, which owns this): Proposal: the generic Product Team model should set one default rather than leave it open; one source feeding both channels keeps content consistent, and a team may still add channels. Sources: #1285

**20. Which Technical Team method applies when a Product Team corrects a catalog error?**
Asked 1 time · Journeys: mgmt:journey/technical-standard-approval · Would change: stage 2 of pt:journey/catalog-error-correction

- A. The rule correctness review method.
- B. The ontology rule correction method.
- C. Both, the review first and then the correction. **(recommended)**

Why (Knowledge Engineering, which owns this): Both methods apply in the journey, in order: stage 2 (confirmation against evidence) uses the rule correctness review method, and stage 5 (correction of the entry) and the tracing after it use the ontology rule correction method. The Product Team stays accountable for its own catalog; needs agreement from pt-product-ontology. Sources: #1330

### Parked: policy content
- The amount or measure that separates routine from larger capital spending (#659)
- The time by which Standards must decide on proposed AI agent or backup and recovery requirements (#1327)
- What a reset of emergency (break-glass) access consists of after a use (#1383)
- The same reset question, from the leaver journey (#1390)

### Already decided
- Revenue collection & billing operations stops and resumes service on non-payment and tells the customer; the Product Team only sees it (Management domain map, Decisions from review; the row carries no date) (#1250)

## Strategy & Governance (Management Team)
226 input questions became 20 survey questions; the main theme is who decides (Management Team consensus, the CEO or the CTO, or the board), with 6 questions that belong to other domains.

### Who decides

**1. For the Management Team's corporate decisions, which decider applies: Management Team consensus, the CEO or the CTO, or the board?**
Asked 12 times · Journeys: mgmt:journey/business-model-revision, mgmt:journey/corporate-strategy-cycle, mgmt:journey/delegated-limit-setting, mgmt:journey/operating-rule-revision, … · Would change: a board stage in several journeys; owners and approvers of about ten specifications

- A. Consensus is the default for all of them (business model, themes, vision, measures, venture authorization, partnerships, benchmarks, capability assessment). The board approves a short reserved set: changes to signatories and the bank mandate, company-level transactions, a product sale or spin-off, appointing the outside auditor, and rules defining reserved authority. It oversees the rest. **(recommended)**
- B. The capability's accountable role (mostly the CEO) decides each one, and the board approves the same reserved set.
- C. Consensus decides, and the board also approves strategy, measures, the business model, delegated limits and every operating rule.
- D. Consensus decides everything; the board is informed and never approves.

Why: Recorded decisions say consensus stays the rule, the CEO/CTO list is kept short by Governance, and the board approves the profit rules and larger capital spending. The board also receives the auditor's report. The reserved set must still be checked against Delaware law and the corporate documents, which are not in the RAG. The venture decision is then one record in the Management Team's decision record. Sources: #542, #673, #1011, #1290, #1121, #628, #722, #1050, #627, #1163, #1058, #1029

### Strategy

**2. How do inputs reach the strategy cycle, and how are the cycle, the business model and strategic partnerships arranged?**
Asked 14 times · Journeys: mgmt:journey/corporate-strategy-cycle, mgmt:journey/business-model-revision, mgmt:journey/strategic-partnership-planning · Would change: stages 1, 2, 4, 6 and 7 of the strategy cycle; order of stages 3 and 4 of the business-model revision; outcomes of intake, partnership and business-model specifications

- A. Routed and lean. Each input comes through the domain that owns the relationship: investors through Existing investor relations, as themes; key accounts through their Product Team. Investors bind only through an agreement, a board seat or a vote. Vision and mission fold into theme setting, and measures come before board submission. The business model sits in Strategy, and a needed profit-rule change comes into force with the revision. A revision that is not approved is closed with reasons. A research partnership counts only if it binds the corporation. A partner blocked in screening stops the work and is recorded as declined. **(recommended)**
- B. Direct contact. Strategy may also hear investors and key accounts directly, with feedback attributed, and keeps everything else as in A.
- C. Board first. Durion keeps a separate vision and mission, sets measures after the board's review, and places the business model in Governance with reserved authority.

Why: The context-map rule says only agreed messages cross between domains. Profit participation rules already sit in Accounting & financial reporting, so the revision needs that subdomain's rule, not its veto. Strategy as the user of Business Support's analytics methods follows open question 3's current placement. Sources: #669, #670, #671, #674, #675, #668, #672, #676, #543, #544, #545, #1291, #1292, #1293

### Operating rules, TMLUs and delegated limits

**3. How are operating rules and this organization ontology changed: who approves, and how do intake, rule setting and publication divide?**
Asked 7 times · Journeys: mgmt:journey/operating-rule-revision, mgmt:journey/delegated-limit-setting, mgmt:journey/escalated-deadlock-resolution · Would change: stages 1, 5 and 6 of the rule revision; approver of organization-ontology stewardship; a precondition on deadlock resolution

- A. The capability that sets a rule takes the change need and drafts it. The Management Team agrees it, and it comes into force when Operating procedure documentation publishes it, as one act. In the ontology, the Governance rules steward approves editorial and generated changes; scope and responsibility changes need consensus. Reserved authority means the recorded decisions until a definition is published. The deciding team applies the conflict-of-interest check before a deadlock decision or an investigation. **(recommended)**
- B. Operating procedure documentation owns intake and publication of every rule, rule-setting capabilities only draft, and every ontology change needs consensus.
- C. A rule is in force once agreed and its text is published afterwards. The rules steward approves every ontology change, and conflict-of-interest checks sit in their own Governance capability.

Why: A recorded decision says Governance sets the code and the conflict-of-interest rule and every team applies them. CLAUDE.md already makes a recorded decision the only route to a responsibility change. What the conflict-of-interest rule requires is policy content, parked. Sources: #724, #725, #1052, #1054, #1053, #1051, #806

**4. Until Governance publishes the TMLU procedures, may TMLUs be negotiated and facilitated, and how does a negotiated TMLU become agreed?**
Asked 9 times · Journeys: mgmt:journey/product-team-rebuild, mgmt:journey/operating-rule-revision · Would change: stage 5 of the rebuild and its edge to hiring; outcomes of TMLU negotiation and facilitation specifications

- A. Governance issues interim procedures now. The member and the colleagues affected agree, and the team confirms by consensus. Facilitation is not blocked. A facilitation without agreement ends as one and the next step is conflict coaching. In a rebuild, the formed members hold the team's side. TMLUs are agreed before hiring returns to the team. If Management Team members get TMLUs, a record-keeping capability is added as in the other teams. **(recommended)**
- B. All TMLU negotiation and facilitation waits until the procedures are ratified.
- C. Each team agrees TMLUs by whole-team consensus, and no Governance procedure is needed.

Why: A recorded decision gives Governance the TMLU procedures, and the operating model leaves acceptance "to be ratified". Blocking every facilitation meanwhile would gate Product Teams. What Business Support keeps and what the request names needs agreement from bss-coaching-advice and pt-management. Sources: #1196, #1198, #1193, #1197, #1199, #1200, #1195, #1201, #1057

**5. Which delegated limits exist, how are they published, and what do they cover?**
Asked 5 times · Journeys: mgmt:journey/delegated-limit-setting, mgmt:journey/product-sale-or-spin-off, mgmt:journey/operating-rule-revision · Would change: stages 2, 5 and 6 of limit setting; precondition 1 of above-limit signature; owner of the limit check

- A. Only three limits exist: outside buying, delegated signature and team pricing, with credits and refunds under pricing. The limits are published once, through Business Support's service catalog, and Governance's record governs. Drafting waits for Enterprise risk's appetite. Above-limit signature also covers corporate contracts with no team limit. One limit check rule is applied by each team's routing. **(recommended)**
- B. A separate spending limit is added, and the limits are published to Product Teams directly as well as through the catalog.
- C. The catalog publication governs, risk input is optional, and above-limit signature covers team contracts only.

Why: Recorded decisions name the three limits and put credits and refunds under the pricing limit. Business Support publishes the limits. Where the shared check is realized needs agreement from bss-service-management, bss-procurement-advisory and pt-go-to-market. Sources: #718, #721, #723, #1167, #1056

### Escalated deadlocks

**6. When the Management Team resolves a matter another team escalated, outside hiring, who decides, and does the outcome bind?**
Asked 9 times · Journeys: mgmt:journey/escalated-deadlock-resolution, mgmt:journey/mgmt-own-deadlock, bss:journey/unresolved-issue-escalation · Would change: stage 6 and 7 of escalated-deadlock resolution; owner of the capability; the own-deadlock specification's last scenario

- A. The Management Team decides by consensus, and the outcome is direction that returns the matter to the team, as for hiring. It binds only on a reserved matter. If the Management Team cannot agree, its own-deadlock route applies, and a CEO or CTO who is party steps aside for the other. The escalating team is told when the matter stalls. **(recommended)**
- B. The CEO or the CTO decides directly, and the outcome binds the team.
- C. The Management Team decides by consensus, and the outcome binds in every case.

Why: The 5 December 2026 decision makes an escalation's outcome direction for hiring. Product Teams' autonomy argues for the same elsewhere. "Nobody investigates a complaint about themselves" supports stepping aside. How long before a stall is reported is policy content. Sources: #804, #813, #802, #810, #805, #809, #807, #811, #808

**7. What must a team have tried before it escalates, how does it decide to escalate, and which other matters use the route?**
Asked 6 times · Journeys: mgmt:journey/escalated-deadlock-resolution, bss:journey/service-complaint-resolution, bss:journey/compliant-path-design · Would change: precondition 3 of the contract; stage 4 of escalation (a Management capability asks for the history); other journeys' escalation stages

- A. Direct discussion and consensus facilitation are required, and coaching only where it applies. Any member may escalate once facilitation has failed. A service complaint between teams uses the same route. A reserved matter is referred separately, not as a deadlock. Escalated deadlock resolution itself asks Business Support for the steps already taken. **(recommended)**
- B. All four steps are required, and the team decides to escalate by consensus.
- C. Any member may escalate at any time, and the Management Team checks the steps.

Why: The hiring route decided on 5 December 2026 puts facilitation before escalation. Requiring consensus to escalate a failed consensus would deadlock itself. Whether Business Support can facilitate its own disagreement stays parked (5 December 2026); needs agreement from pt-management and bss-coaching-advice. Sources: #812, #814, #815, #803, #798, #800

### Corporate records and company transactions

**8. What do Governance's corporate-record acts wait for, and where do the shareholder register, vote certification and the auditor's engagement sit?**
Asked 8 times · Journeys: mgmt:journey/company-restructuring-or-transaction, mgmt:journey/outside-audit-cycle, mgmt:journey/management-member-complaint, mgmt:journey/corporate-communication-release · Would change: approvals in corporate-records and signing-authority tool designs; owner of the shareholder register; stage 1 and 4 of the audit cycle

- A. Official mail is received and routed by rule, with no approval. A leaver's signing authority is removed at once on the signal. A matter about a person is recorded only as "a decision was made". The shareholder register sits with the corporate records in Governance, and the Corporate secretary certifies votes. Business decisions are recorded in the minutes and decision record. The auditor is chosen in Governance, ordered through Procurement, and reports findings to Compliance through Governance. **(recommended)**
- B. Every records act waits for the Corporate secretary's approval. The register and certification sit in Existing investor relations.
- C. As A, but the audit firm is chosen through Procurement's vendor sourcing and the auditor reports to Compliance directly.

Why: A recorded decision gives Governance the corporation's records, signatories, registered agent and official mail. Removing authority at once protects the bank mandate. Procurement and Compliance parts need agreement from mgmt-shared-operations, mgmt-risk-compliance and mgmt-finance-investor-relations. Sources: #622, #623, #624, #626, #619, #650, #1059, #1060

**9. In a company-level transaction or a product sale, what must be in place before signing, who drafts, and what happens when it fails?**
Asked 10 times · Journeys: mgmt:journey/company-restructuring-or-transaction, mgmt:journey/product-sale-or-spin-off · Would change: edges into stage 7 of the transaction and stage 4 of the sale; an abandonment path; scope of Business Support's contract drafting

- A. Signing requires the board's resolution and any required vote, certified. Outside counsel advises Governance on whether a vote is needed and drafts the transaction contracts. Counterparty diligence is led from Strategy using Due diligence support. Notices are prepared during negotiation and sent after signing. Nothing is announced before signature. A failed vote or signature ends as abandoned, reasons in the corporate records, and prepared items are withdrawn. **(recommended)**
- B. Order only: no signing condition, Business Support's Legal domain drafts, and announcement may follow the decision.
- C. As A, but Due diligence support covers the counterparty, and notices are prepared only after closing.

Why: Recorded decisions give the Management Team third-party legal advice, and Strategy company-level transactions. Business Support's contract drafting serves Product Teams. Whether contract ending support covers more than retirement and sale needs agreement from bss-legal. Sources: #617, #618, #620, #621, #1164, #1156, #1157, #1159, #1170, #1162

### Disclosure, brand and communications

**10. How does the disclosure gate decide, what passes through it, and what else does an outside or corporate communication need?**
Asked 15 times · Journeys: mgmt:journey/outbound-disclosure-check, mgmt:journey/corporate-communication-release, mgmt:journey/emergency-communications, mgmt:journey/corporate-brand-change, … · Would change: outcomes of disclosure-policy, communications, media and brand specifications; stages 3 and 4 of communication release; stage 5 of brand change

- A. One broad gate. Disclosure policy holds the check and gives one decision, with Compliance's check as an input, and tells the submitter. Deal material passes before it leaves. A briefing or media answer a person gives needs nothing more. In an emergency the approved outside message governs. Financial analysts sit in Existing investor relations. The steward approves a brand refresh; a new element needs consensus. Other teams' methods and design systems point to the brand rules. **(recommended)**
- B. Two checks: Governance and Compliance each decide and each tells the submitter. Every briefing and media answer also needs the steward's approval.
- C. A narrow gate: only public announcements pass, and deal material relies on confidentiality agreements. Brand rules are copied into every method and design system that shows the brand.

Why: Recorded decisions give Brand & corporate communications every outside audience in an emergency, and keep product brands with Product Teams. An analyst briefing needs an outward row through an anti-corruption layer. Needs agreement from mgmt-risk-compliance, bss-marketing-analytics-enablement, tech-architecture-standards and mgmt-human-resources (announcement and rate-loading order). Sources: #558, #1165, #1166, #1169, #646, #734, #648, #649, #647, #735, #209, #216, #645, #667, #1236

### Product portfolio

**11. What reaches the portfolio review, and how is the response chosen when a team is failing or asks for succession?**
Asked 13 times · Journeys: mgmt:journey/portfolio-review-cycle, mgmt:journey/failing-team-response, mgmt:journey/product-succession-or-retirement, bss:journey/new-product-economics · Would change: stages 1 to 3 of the review; a choice at stage 4 of the failing-team response; a hand-over row for succession; pricing advice as requires or precedes

- A. The team's health and financial risk come inside its results report. Enterprise risk sends a register summary on a new row. Benchmarks and pricing advice are optional inputs. The response to failure is chosen by consensus in Team failure determination. Cover is only for a team that cannot run its product. A Technical Team member covers only by joining the team. A succession case, agreed by the team, may propose retirement. **(recommended)**
- B. The Management Team judges health itself from results, and a current benchmark and pricing advice are required before an investment decision.
- C. As A, but cover may also be imposed on a team that still runs its product, and Technical Team members may cover as Technical Team members.

Why: Recorded decisions give Product portfolio management cover case by case, and say the Technical Team runs nothing in production. Imposing cover on a working team would be a gate. Who off-boards customers when the team cannot run its product follows from cover; needs agreement from pt-product-evolution, pt-finance and mgmt-risk-compliance. Sources: #1117, #1120, #1122, #1124, #1126, #274, #820, #821, #822, #1184, #1186, #1187, #1188

**12. Which conditions bind the path from venture proposal to running team, and who selects members while a team is formed or rebuilt?**
Asked 21 times · Journeys: mgmt:journey/new-venture-to-running-team, mgmt:journey/product-team-rebuild, bss:journey/new-team-hiring-readiness · Would change: requires edges between stages 2 to 6; stage 1 of new-team hiring readiness; outcomes of authorization, hand-over and transfer specifications

- A. A strict chain. Authorization requires an approved case, an envelope requires authorization, and authorization lapses without an envelope. A declined proposal gets a final "declined". A proposal carries all three parts, a proposed ontology included, from any team. Product portfolio management selects in the team's place until it can reach consensus, by named hand-over to Talent acquisition. The proposing team's members join by transfer. Remaining members hand the product over to the formed ones. **(recommended)**
- B. Order only. The team selects its own members from the start, and a proposal may go forward without a proposed ontology.
- C. As A, but transfers into a new venture wait until the team has members, and a proposal from the Technical or Management Team uses its own capabilities.

Why: Recorded decisions give Product portfolio management the forming and rebuilding of teams; the team selects once it exists. Personal data crosses only by a named hand-over, so the context map needs a row. Needs agreement from pt-product-evolution, tech-talent-development, mgmt-finance-investor-relations and mgmt-human-resources. Sources: #1014, #1008, #1017, #1022, #1016, #1023, #1024, #1210, #1019, #283, #1007, #1010, #285, #1032, #1028, #1025, #1018, #1033, #1205, #1203, #1207

**13. Where do the IP register, registration approval and the signature of an assignment sit, and what must a filing or a sale wait for?**
Asked 9 times · Journeys: mgmt:journey/ip-assignment-approval, mgmt:journey/new-venture-to-running-team, mgmt:journey/product-sale-or-spin-off, bss:journey/ip-registration · Would change: stage 3 and 4 of IP assignment approval; owner of the IP register; requires edges in the sale and venture journeys

- A. Product portfolio management keeps the IP register and approves registrations as well as assignments, deciding what to register on Legal's advice. A decline is recorded. Approval ends at "approved", and a listed signatory then signs. A filing waits for an executed assignment. A sale's assignments wait for the decision to sell and the draft IP clauses. A venture's hand-over waits for assignment of IP from outside Durion. **(recommended)**
- B. Product portfolio management approves assignments only; registrations, their choice and the register stay with Business Support's Legal domain.
- C. As A, but approval ends at "approved and signed" inside the capability.

Why: The recorded decision gives Product portfolio management Durion's IP and approval of assignments, prepared by Business Support. Governance keeps the signatory list, so signing stays separate. Needs agreement from bss-legal. Sources: #868, #869, #870, #871, #1012, #1027, #1013, #1158, #1160

### Complaints about Management Team members

**14. How does a complaint about a Management Team member move from Governance's intake to protection, investigation and decision?**
Asked 12 times · Journeys: mgmt:journey/management-member-complaint, mgmt:journey/management-member-complaint-investigation · Would change: order of stages 1 to 4; new rows from Governance to Organizational well-being and to the executives; roles at intake

- A. Governance receives every complaint about a Management Team member, through the Corporate secretary. A mixed complaint goes wholly to the board. Protection starts at intake on a new Governance to Organizational well-being row, and the board passes the same for C-level cases. The complaint names who raised it. Findings reach the executives on a new row, and the decision returns for applying. A named coordinator or investigator is replaced by another holder or an outsider. **(recommended)**
- B. Protection starts only once Employment & separation opens the investigation; no new rows are added.
- C. A mixed complaint is split by level, and a complaint about someone working in Governance goes to Human Resources.

Why: Recorded decisions say Governance takes complaints about members, the board decides and investigates C-level cases, and nobody investigates a complaint about themselves. Protection has to start before investigation to be meaningful. Needs agreement from mgmt-human-resources and bss-coaching-advice. Sources: #909, #910, #911, #912, #913, #914, #915, #916, #917, #918, #919, #920

### Questions that belong to other domains

**15. Is billing work run by Durion with a bought service or handed to the provider, and where do activation, the end of a stopped subscription, team budgets, tax returns and well-being programmes sit?**
Asked 16 times · Journeys: mgmt:journey/above-limit-contract-signature, mgmt:journey/delegated-limit-setting, mgmt:journey/portfolio-review-cycle, mgmt:journey/product-succession-or-retirement, … · Would change: provider of eight billing capabilities; owner of subscription activation; outcomes of bookkeeping, tax-filing and well-being specifications

- A. Durion runs billing with a bought service, activation sits in Revenue collection, budgets are mirrored in the books, and tax and well-being stay in-house.
- B. Billing collection is handed to the provider, the Product Team's DevOps activates, budgets are read only, and an outside tax firm and well-being provider are used.
- C. A split: billing provider hand-over for collection, in-house for refunds, with the other points decided one by one.
- E. Durion runs billing on a bought service; Revenue collection sets stops and resumptions and the product's billing integration applies them; Pricing & subscriptions activates subscriptions; team budgets are mirrored in the books; an outside tax firm prepares the returns and a Finance role approves; well-being is for mgmt-human-resources. **(recommended)**

Why (Finance & Investor Relations, which owns this): Option A is closest, but our questions 5 and 11 put activation in Pricing & subscriptions and tax return preparation with an outside firm. Needs agreement from pt-product-development and mgmt-human-resources. Sources: #521, #522, #546, #547, #677, #726, #727, #816, #1127, #1128, #1189, #1181, #629, #1171, #823, #1209

**16. Are vendor security, privacy, security-risk and sanctions checks conditions of a purchase, and who buys shared components and holds model-provider accounts?**
Asked 10 times · Journeys: mgmt:journey/above-limit-contract-signature, mgmt:journey/portfolio-review-cycle, mgmt:journey/corporate-strategy-cycle, mgmt:journey/new-venture-to-running-team, … · Would change: outcomes of purchasing, vendor-selection and signature-routing specifications; stages of outside-service journeys; owner of shared purchases

- A. The checks are conditions of the vendor choice, Procurement buys shared components and holds model-provider accounts, and there is one licence record.
- B. The checks are advice only, the Technical Team buys what it sources, and each Product Team holds its own model accounts.
- C. The checks are conditions of signature only, and each team keeps its own records and requests.
- E. Security, privacy and sanctions checks are conditions of the vendor choice (Business Support's security and privacy policies and legal obligations are the only constraints a team must accept), and other risk findings are advice. The Management Team buys components used across teams, a Product Team buys and holds its own model provider account within its limits, and there is one licence record. **(recommended)**

Why (Procurement Advisory, which owns this): Proposal: none of A to C matches the context-map rule on binding constraints or the decision that a Product Team buys for itself and the Management Team buys for the corporation (my question 4). Needs agreement from mgmt-shared-operations, bss-data-management-security and mgmt-risk-compliance. Sources: #523, #548, #728, #1129, #678, #817, #1190, #824, #1294, #1026

**17. What does Business Support's coaching keep and pass on before an escalation, and may AI organize kaizen and gemba walks alone?**
Asked 12 times · Journeys: mgmt:journey/escalated-deadlock-resolution, mgmt:journey/corporate-strategy-cycle, mgmt:journey/corporate-brand-change, mgmt:journey/ip-assignment-approval, … · Would change: stages 2 and 4 of escalated-deadlock resolution; outcomes of suitability screening, hand-over and process-history specifications; the walk-organization scenario

- A. Nothing of the suitability check is kept. The hand-over needs the people's agreement, and the history covers Business Support's engagements only. A person sends walk invitations.
- B. A content-free fact is kept and shown on escalation, the team supplies its own steps, and AI may send invitations. **(recommended)**
- C. Suitability check and hand-over fold into conflict coaching, and a deadlock goes on to escalation after a complaint is turned away.

Why (Coaching & Advice, which owns this): A content-free fact of the check is kept and shown on escalation, which matches the process-history decision. The team supplies the steps Business Support never saw, such as direct discussion. AI sending invitations matches survey question 9. Sources: #793, #794, #795, #796, #797, #799, #679, #818, #1191, #643, #872, #921

**18. How do people-risk trends, revenue concentration, technical risk and advisory matches reach Enterprise risk and the owning team, and who decides an unagreed treatment?**
Asked 11 times · Journeys: mgmt:journey/delegated-limit-setting, mgmt:journey/portfolio-review-cycle, mgmt:journey/emergency-communications, mgmt:journey/product-cover-arrangement, … · Would change: inputs of aggregate people-risk and concentration specifications; owner of technical risk reporting; one notice or two for an advisory

- A. Contributors send aggregates, revenue comes from billing records, technical risk goes to the Product Team only, and one advisory finding is sent once.
- B. Reporting reads contributors' records, revenue comes from the books, technical risk also goes to Enterprise risk, and both places notify.
- C. As A, but an unagreed treatment goes to the Management Team by consensus.
- E. Contributors push aggregates (never individual data); revenue concentration comes from the books in Accounting & financial reporting; technical risk goes to the owning Product Team and also to Enterprise risk over a Technical risk reporting row; an advisory finding is one notice sent once to both recipients; a treatment that is not agreed goes to Governance, except that a treatment meeting a legal obligation binds. **(recommended)**

Why (Risk & Compliance, which owns this): Enterprise risk draws technical risk from every domain and team (domain map), so A's 'Product Team only' leaves the register incomplete, and B has Enterprise risk reading contributors' records, which goes against the aggregate-only rule in our Q7. This keeps the escalation route of our Q5 and Q8 (Governance) rather than a new Management consensus. Needs agreement from tech-architecture-standards, tech-delivery-practices-tooling and mgmt-finance-investor-relations. Sources: #680, #819, #1192, #719, #1118, #1130, #1131, #1132, #736, #1137, #1061

**19. Inside another team, does a role holder's approval suffice for reports, findings, matches and approvals, or is the team's consensus needed?**
Asked 8 times · Journeys: mgmt:journey/portfolio-review-cycle, mgmt:journey/product-team-rebuild, mgmt:journey/new-venture-to-running-team, mgmt:journey/product-succession-or-retirement, … · Would change: approval scenarios of financial-risk, health, key-dependency, proposed-ontology, off-boarding, data-rule and matching specifications

- A. The role holder's approval suffices for routine work; consensus is needed for what the team reports outward. **(recommended)**
- B. Team consensus is needed for each of them.
- C. The role holder's approval suffices for each of them.

Why (Management, which owns this): Consistent with pt-management questions 6 and 7: a role holder may approve routine internal work, but what the team reports or commits outward binds the team and rests on its consensus, recorded in the Team decision record. Needs agreement from pt-product-evolution, pt-finance, pt-customer-experience and bss-data-management-security for their own specifications. Sources: #1123, #1125, #1206, #1021, #1180, #1177, #631, #1173

**20. In a retirement, succession or off-boarding, which steps sit per customer and which in retirement execution, and under which data rules?**
Asked 10 times · Journeys: mgmt:journey/product-succession-or-retirement, mgmt:journey/product-team-rebuild, mgmt:journey/new-venture-to-running-team · Would change: stage 3 and 4 of succession or retirement; outcomes of off-boarding, data-handling and service-desk specifications; holder of assessment records

- A. Per-customer steps sit in off-boarding, and data rules prevail over the contract only where law requires. An unanswered customer's data follows the rules after a period. **(recommended)**
- B. Retirement execution does the steps for all customers, and the contract always prevails. Off-boarding waits for the customer's answer.
- C. The data check can send the retirement decision back, and a transfer keeps all customer data unchanged.

Why (Data Management & Security, which owns this): This fits the decision that the Product Team carries out off-boarding, with Records management & retention supplying the data rules. Legal holds and legal retention override the contract, and a fixed period stops data being kept forever for a customer who never answers. Needs agreement from pt-customer-experience and bss-legal. Sources: #1174, #1175, #1176, #1179, #1182, #1183, #1185, #1208, #1031, #1030

### Parked: policy content
- What a reset of emergency (break-glass) access consists of after a use (#630)
- What a reset of emergency (break-glass) access consists of after a use, asked again (#1172)
- What a funding envelope contains (amount, period, conditions, phasing) (#1006)

### Already decided
- Other three capabilities of the restructuring run (above-limit signature, corporate communications, disclosure policy) were written in later runs; all candidate capabilities had entries by 5 December 2026 (#625)
- Venture establishment was written in a later run; all candidate capabilities had entries by 5 December 2026 (#1015)
- Failed consensus on a rule revision follows the Management Team's own-deadlock route (Business Support coaching, then the CEO or the CTO); that decision row has no date, and the 5 December 2026 hiring decision cites it (#1055)
- Revenue collection & billing operations does all of the non-payment stop and resumption, including telling the customer; the Product Team does not act (decision row undated, before 5 December 2026) (#644)
- Same decision on the non-payment stop and resumption (#873)
- Same decision on the non-payment stop and resumption (#922)

## Team Management (Management Team)
58 input questions became 20 survey questions. The main theme is how far the Management Team decides as a team, and how far roles or other domains decide, in its own work, departures, conduct and hiring.

### Recording the team's decisions

**1. Is recording a team's decision the same act as recording the consensus outcome, or a second act?**
Asked 4 times · Journeys: bss:journey/framework-or-law-change-realignment, mgmt:journey/new-role-request, mgmt:journey/people-strategy-and-workforce-planning, pt:journey/bonus-structure-and-payout · Would change: outcome of both teams' recording specifications; one capability or two per stage

- A. One act: the consensus outcome is the decision record, so decision recording folds into consensus decision-making. **(recommended)**
- B. Two acts: consensus records the outcome, and decision recording adds the reasoning and links for later reference.
- C. One record with one confirmation, but two capabilities stay: consensus writes it, decision recording keeps it findable and revisable.

Why: This follows the precedent of 4 December 2026, when screening and the shortlist hand-over were folded into one capability. A built register gives one record and one confirmation. Folding the Product Team's capability needs agreement from `pt-management`. Sources: #178, #1001, #1092, #1450

### Carrying out decisions and planning the team's work

**2. After a Management Team deadlock, is the CEO's or CTO's outcome carried out as it stands? And where is its work planned?**
Asked 3 times · Journeys: mgmt:journey/mgmt-own-deadlock · Would change: stage 6 of the deadlock journey; outcome of team-work-planning and progress-tracking; a context-map row

- A. The outcome stands. The domain that owns the work plans and carries it out, and Project management tracks only the team's part. Work that cannot be done as decided goes back to the team's consensus, then the deadlock route. **(recommended)**
- B. The outcome stands. Project management plans all of it, and undone work is only replanned.
- C. The outcome is direction only, as for hiring. The team must reach consensus on it before any work is planned.

Why: The decision on the team's own deadlocks says the CEO or the CTO decides. The "direction only" rule of 5 December 2026 was written for hiring, where the team's own selection matters. Between domains only agreed messages cross, so another domain's work goes to that domain. Sources: #958, #959, #961

**3. Who approves the Management Team's work plan and a match of work to a member's commitments?**
Asked 2 times · Journeys: mgmt:journey/mgmt-own-deadlock, mgmt:journey/mgmt-member-departure-handover · Would change: outcome of team-work-planning and commitment-matching; approvers in their tool designs

- A. The members approve the plan by consensus. A member's confirmation is the only approval of a match. **(recommended)**
- B. The work coordinator approves both the plan and each match.
- C. The plan is approved by consensus, and a match needs both the member and the work coordinator.

Why: Teams have no managers and decide by consensus. A commitment is the member's own, so the member's confirmation is enough. A second approver would be a gate inside the team. Sources: #960, #940

**4. Who decides which of the Management Team's improvements are shown at a kaizen and gemba walk, and what may be shown?**
Asked 1 time · Journeys: bss:journey/team-process-improvement · Would change: outcome of cross-team-improvement-sharing; possibly a consensus stage before stage 4 of mgmt:journey/mgmt-process-improvement

- A. The team decides by consensus. A process may be shown, including one that touches reserved authority, but confidential content never is (personnel, investor, legal or deal matters). **(recommended)**
- B. The work coordinator decides, and nothing that touches reserved authority is shown.
- C. The work coordinator decides, with no limit on what is shown.

Why: Showing the team's own work is a team decision under the consensus rule. Sharing how reserved authority works helps the other teams, and keeping the content back protects confidentiality. Sources: #466

### A member's departure and gaps in responsibilities

**5. In a departure, which capability decides who takes each of the member's responsibilities, and when are gaps reported?**
Asked 5 times · Journeys: mgmt:journey/mgmt-member-departure-handover, bss:journey/person-access-lifecycle · Would change: outcome of member-departure-handover, responsibility-allocation and commitment-matching; possibly the departure journey's stages

- A. Responsibility allocation decides, by the team's consensus. The handover only lists responsibilities and carries the decision out. Commitment matching waits for the new allocation. Gaps and unmatched work go back to allocation, then to a membership need. If a member cannot hand over, the handover reports undocumented knowledge to Membership & hiring. It reports access nobody else holds to Workplace technology & support. **(recommended)**
- B. The handover decides who takes what and reports gaps at stage 3. Matching uses the allocation in force.
- C. As A, but a member who cannot hand over is also reported to Enterprise risk.

Why: The domain map places reallocating responsibilities in Responsibilities & TMLUs (long-absence decision). Reporting gaps after allocation gives an unfilled responsibility a route to the needs assessment. Custody of break-glass access needs agreement from `mgmt-shared-operations`. Sources: #939, #941, #942, #943, #344

**6. Who confirms a responsibility-coverage finding, and does every confirmed gap go to Membership & hiring?**
Asked 2 times · Journeys: mgmt:journey/mgmt-member-hiring · Would change: outcome of responsibility-coverage-review and its approvers; whether stage 1 of hiring uses Responsibility allocation

- A. The responsibilities steward proposes the finding and the member concerned confirms it. Only a gap that reallocation has not closed goes to Membership & hiring. **(recommended)**
- B. The team confirms each finding by consensus, and every confirmed gap goes on.
- C. The steward alone confirms, and every confirmed gap goes on while reallocation is tried in parallel.

Why: The decision of 5 December 2026 allows only one consensus before selection, the one to open the vacancy. Trying reallocation first matches the Product Team's deliberate difference at the need stage (5 December 2026). Roles are still candidates (open question 7). Sources: #949, #950

**7. In the Technical Team, does a person confirm a mentor shortfall or a cover gap before it reaches Membership & hiring?**
Asked 2 times · Journeys: mgmt:journey/mgmt-member-hiring · Would change: outcome and mode of mentor-capacity-monitoring and responsibility-cover-planning

- A. Yes: a steward confirms both before they go on.
- B. A shortfall is raised automatically, but a cover gap needs a proposal and an approval.
- C. Both are raised in one act, without a separate approval. **(recommended)**

Why (Team Management, which owns this): Teams have no managers, so a separate approval would add a gate; this matches my survey's question 4 (a cover gap is recorded in one act) and the automatic raising of a shortfall in question 15. The mentor-shortfall half needs agreement from tech-talent-development. Sources: #954, #955

### Conduct and personal stakes in the Management Team

**8. What may the Management Team handle itself when a conduct concern in its own work is not a complaint?**
Asked 1 time · Journeys: mgmt:journey/mgmt-code-of-conduct-in-team · Would change: outcome of code-of-conduct-application; stage 2 may gain an in-team ending

- A. The members concerned may settle it in a conversation, with Business Support coaching if they ask for it. Only the fact that it is closed is recorded. A complaint, or a concern not settled, goes to Governance's intake. **(recommended)**
- B. Every conduct concern goes to Governance's intake.
- C. The team handles every concern until someone files a formal complaint.

Why: Coaching sits with Business Support, and coaching content is never recorded. Complaints keep their decided path. Sources: #926

**9. When the subject is the holder of the consensus facilitator role, or a decision the whole team took, who acts on a conduct concern or a personal stake?**
Asked 3 times · Journeys: mgmt:journey/mgmt-code-of-conduct-in-team, mgmt:journey/mgmt-member-hiring · Would change: owner of code-of-conduct-application and decision-conflict-handling in that case; callers of the complaint referral

- A. Another member holds the facilitator role for that case. A concern about the whole team, or a disputed stake, goes straight to Governance's intake, which any member may use. **(recommended)**
- B. The capability stops and tells the member to go to Governance's intake in every such case.
- C. Business Support's coaching handles it.

Why: This follows the decision that nobody investigates a complaint about themselves. Governance already takes complaints from anyone. Settling a disputed stake needs agreement from `mgmt-strategy-governance`. Sources: #927, #928, #947

**10. Are the Technical Team's conduct and conflict-of-interest application and the Management Team's decision conflict handling one shape?**
Asked 1 time · Journeys: mgmt:journey/mgmt-member-hiring · Would change: outcome in both teams' specifications; possibly a slot in a common journey

- A. One shape: anyone may raise a stake, and the member declares it and stands aside. A person judges and records the handling only if the stake is disputed. **(recommended)**
- B. Keep them separate: the Technical Team relies on self-declaration and the Management Team judges.
- C. One shape on the Management Team's model, where a person judges every stake.

Why: Self-declaration fits the consensus rule. Judging only disputed stakes avoids a gate over colleagues. This needs agreement from `tech-team-management`, and the rule itself is Governance's. Sources: #953

**11. Must the Management Team be told that a complaint about one of its members is open before it reallocates responsibilities or plans work?**
Asked 1 time · Journeys: mgmt:journey/mgmt-code-of-conduct-in-team · Would change: a trigger for stage 3; outcome of responsibility-allocation and team-work-planning

- A. Yes, but only that the member's responsibilities need cover for a time, with no complaint content. The notice comes from where the complaint is investigated. **(recommended)**
- B. No notice: the team acts only if the member is absent.
- C. The team is told that a complaint is open and what it concerns.

Why: This mirrors the long-absence decision, where the team plans cover and the personal side stays in Human Resources. No personal data is recorded. It needs agreement from `mgmt-human-resources`, since investigation sits in Employment & separation by default. Sources: #929

### The executive decision list

**12. Must the board approve a change to the executive decision list, and is each entry the CEO's, the CTO's or both?**
Asked 2 times · Journeys: mgmt:journey/mgmt-consensus-decision · Would change: a board stage in mgmt:journey/executive-decision-list-change; stage 5 of mgmt:journey/management-member-complaint

- A. The board approves changes, and each entry names one executive.
- B. The team's consensus is enough, and each entry names one executive.
- C. The team's consensus is enough, and the complaint entry belongs to both executives jointly.
- E. The board approves changes, because the list defines reserved authority. Each entry names one executive, except the outcome of a complaint about a member below C-level, which the CEO and the CTO decide jointly; an executive who is a party steps aside. **(recommended)**

Why (Strategy & Governance, which owns this): Proposal: my question 1 puts rules that define reserved authority with the board, and the domain map gives complaints below C-level to the C-level executives together, so neither A nor C fits alone. Sources: #931, #932

**13. When the consensus journey finds a matter on the executive decision list, where does it go, and which version of the list holds?**
Asked 2 times · Journeys: mgmt:journey/mgmt-consensus-decision · Would change: stages and hands_to of the consensus journey; a scenario in the executive-decision-list specification

- A. The journey hands the matter to the executive the list names and ends for the team. The version in force when the matter was checked holds. **(recommended)**
- B. The journey just ends. The latest version of the list holds, and matters are checked again.
- C. A new stage keeps the matter in the journey until the executive decides.

Why: Named authority in specific areas (domain map) means the team does not decide a listed matter. Fixing the version at the check avoids moving a matter mid-discussion. This needs agreement from `mgmt-strategy-governance`. Sources: #933, #934

### Hiring for the Management Team

**14. When a C-level role is being filled, which steps does the Management Team take and which does the board take?**
Asked 2 times · Journeys: mgmt:journey/mgmt-member-hiring · Would change: stages 1, 2, 3 and 6 for a C-level hire; owner of vacancy definition

- A. The board states the need, defines the vacancy and selects. The team checks the hire against its operating budget and gives the board its view. The hand-over for employment is unchanged. **(recommended)**
- B. The team runs the whole journey, and the board approves the selection.
- C. The board does everything, and the team has no step.

Why: The board sets the C-level roles and decides complaints about C-level executives. The pay still falls on the team's own budget, which the team checks. This needs agreement from `mgmt-strategy-governance`. Sources: #948, #951

**15. Does a role approve a drafted membership need before it goes to the team?**
Asked 1 time · Journeys: mgmt:journey/common-member-hiring · Would change: outcome of Need identification (common)

- A. No: a stated need goes straight to the budget check in every team. **(recommended)**
- B. Yes, in every team.
- C. Only in Business Support, as a recorded deliberate difference.

Why: The decisions of 5 December 2026 make the budget check self-managed and remove approvals before the consensus to open. The need is only a statement. The filler half of the question is already decided. Sources: #601

**16. Does a slot of a common journey get one tool design that every filler binds?**
Asked 1 time · Journeys: mgmt:journey/common-member-hiring · Would change: phase 8 outcome for the shape; merging equivalent error codes and operations

- A. Yes, one tool design per slot. Fillers bind it, and duplicates are merged in the consolidation. **(recommended)**
- B. Each filler keeps its own tool design.

Why: On 5 December 2026 it was decided that a slot's entry, specification and contract are written once. The tool design follows the contract. Sources: #607

### Other teams' journeys using Team Management capabilities

**17. Should Product Team journeys stop using Team spending decisions and Budget spend tracking, which cover only the Management Team's own budget?**
Asked 2 times · Journeys: pt:journey/budget-revision, pt:journey/product-purchase-to-payment, pt:journey/budget-tracking-and-variance · Would change: capabilities used at those stages, or else the two capabilities' scope

- A. Yes. Budget revision stage 4 uses only capital allocation, and the other two stages use Team spend reporting in Payables. **(recommended)**
- B. No: widen both capabilities to cover every team's budget.

Why: The domain map limits this subdomain to the Management Team's own budget, and funding envelopes sit in Capital planning. This needs agreement from `pt-finance` and `mgmt-finance-investor-relations`. Sources: #1455, #1787

### Questions for other domains

**18. What counts as the record of a business decision that an architecture decision links to?**
Asked 1 time · Journeys: mgmt:journey/mgmt-code-of-conduct-in-team · Would change: outcome and realization of business-decision-traceability

- A. An entry in a team's decision register that code can resolve.
- B. Any written record, linked by hand.
- C. Only a decision recorded in a domain map's "Decisions from review" table.

Recommendation: same decision as Architecture & Standards question 1; answer it there. The same decision as my question 1. My recommendation (any recorded decision with a stable id, a Decisions from review row included) is broader than C and closest to A, so that a check in code can resolve the link. Sources: #930

**19. Where do approved help content and usability session material go in a Product Team?**
Asked 2 times · Journeys: mgmt:journey/mgmt-consensus-decision · Would change: outcome of help content approval and usability testing; their groups

- A. Help content goes through the support desk's help centre, and session material goes in the research repository with restricted access.
- B. Help content uses another channel, and session material stays in Product design & UX's own store.
- C. Help content goes through the help centre, and session material stays in its own store.
- E. Help content goes to the help centre and in-product help from one source; where usability session material is kept is for Product design & UX to decide. **(recommended)**

Why (Customer Experience, which owns this): Proposal: the help content half is answered as elsewhere (both channels, one source). The session material half belongs to pt-product-development, so it is left to that agent. Sources: #935, #936

**20. Who holds two outside relationships: a tax firm for returns, and an AI model provider's account?**
Asked 2 times · Journeys: mgmt:journey/mgmt-member-tmlu · Would change: provider and realization of tax return preparation; precondition 3 of model integration

- A. A tax firm prepares the returns (provider hand-over), and Procurement holds the model provider's account. **(recommended)**
- B. Returns are done in-house, and the Technical Team holds the account.
- C. A tax firm prepares the returns, and each Product Team holds its own account.

Why (Finance & Investor Relations, which owns this): Tax returns go to an outside firm (our question 11); the model provider's account is for mgmt-shared-operations, and A fits its Procurement scope. Sources: #956, #957

### Parked: policy content
- What Governance's conflict-of-interest rule requires of a member with a personal stake: stay out of the discussion, out of the consensus, or only declare it (rule content, `mgmt-strategy-governance`). (#946)

### Already decided
- The need is not agreed by consensus before the budget check. The only consensus is the one to open the vacancy, after the check (5 December 2026). (#599)
- The need is not agreed by consensus at stage 1, and the budget check comes before the consensus to open (5 December 2026). (#604)
- Same question, recorded as the decision itself (5 December 2026). (#609)
- There is no budget confirmation for the hand-over (5 December 2026). (#600)
- The budget check gives only a result, with no confirmation by a budget role (5 December 2026). (#603)
- There is no budget confirmation for opening a vacancy or for the hand-over (5 December 2026). (#610)
- A hire that does not fit stops the vacancy in every team until it fits the existing budget (5 December 2026). (#605)
- Same question, recorded as the decision itself (5 December 2026). (#611)
- Teams other than Product Teams use the Product Team route. The Management Team's own matters go to Business Support coaching, then the CEO or the CTO. Business Support facilitating itself is parked (5 December 2026, and the earlier decision on the team's own deadlocks). (#602)
- Same question, recorded as the decision itself (5 December 2026). (#612)
- Every team fills every slot, and vacancy definition was added in three teams (5 December 2026). (#606)
- The requirement on vacancy definition holds for every team, now that every team has a filler (5 December 2026). (#608)
- Same question, recorded as the decision itself (5 December 2026). (#613)
- Placement, onboarding and responsibility allocation are separate journeys, and hiring ends where the shape ends (5 December 2026). (#614)
- All nine remaining differences are deliberate (5 December 2026). (#615)
- An escalated outcome only returns the matter to the team, including the Management Team's own hires (5 December 2026). (#616)
- The Management Team's own hires use Own-deadlock handling after a failed consensus, following the decisions of 5 December 2026. The edge and the recorded difference are consolidation work. (#952)

## Coaching & Advice (Business Support Team)
48 input questions merged into 19 survey questions; the main theme is what Coaching & Advice may require, hold and pass on without turning a service into a gate.

### Escalation and the confidentiality wall

**1. Before a matter other than a hiring decision is escalated, must any earlier step be taken, and is escalation readiness guidance kept?**
Asked 4 times · Journeys: bss:journey/consensus-facilitation, bss:journey/new-team-self-management-start, … · Would change: stages of seven journeys; outcome of every escalation readiness scenario; entry condition of the new-team hand-over

- A. Every matter follows the hiring route: consensus facilitation first, then escalation. Other steps are information only. The guidance is kept and never itself a condition. **(recommended)**
- B. No step is required for other matters. All steps are information only, and the guidance lists them.
- C. Drop escalation readiness guidance until Governance defines the escalation procedure and the deadlock criteria.

Why: The 5 December 2026 decision set "facilitation, then escalation" for hiring in every team; one route for all matters is simpler, and the condition is Governance's route, not a Business Support approval. A new team can then be handed over with an open matter on that route. Sources: #85, #86, #91, #300

**2. What may Coaching & Advice tell others about a coaching engagement, and when?**
Asked 3 times · Journeys: bss:journey/consensus-facilitation, bss:journey/tmlu-commitment-dispute, pt:journey/member-removal · Would change: outcome of the confidentiality scenarios; whether a removal stage uses escalation process history

- A. Only which steps took place, only to the Management Team, only on escalation. Never the content or whether the people settled. The people coached may tell their team themselves. **(recommended)**
- B. As A, and also an agreed outcome when everyone coached consents to share it.
- C. As B, and the fact of coaching may also go to the whole team or to a termination decision.

Why: The domain map's decision "What is shared on escalation?" allows the process history only, on escalation. A removal is not an escalation, so nothing crosses unless the matter is escalated. Sources: #87, #478, #1662

### Asking for help

**3. Who may ask for consensus facilitation, conflict coaching or a member's individual coaching?**
Asked 2 times · Journeys: bss:journey/consensus-facilitation, bss:journey/quarterly-tmlu-review · Would change: a contract precondition; who starts individual coaching; a scenario for a request by one member

- A. Any member may ask alone for consensus facilitation or conflict coaching. Individual coaching starts only on the member's own request; the team or its TMLU steward may suggest it. **(recommended)**
- B. Only an agreed team request (by consent, not consensus) starts facilitation or coaching. Individual coaching as in A.
- C. Any member may ask. The team or its TMLU steward may also request individual coaching for a member, with the member's agreement.

Why: A team asks because it cannot agree, so requiring its agreement would block the service; Business Support enables rather than gates. Coaching works only when the person wants it. Sources: #89, #402

**4. How does a request reach Coaching & Advice, which operation is the request, and how does it close?**
Asked 5 times · Journeys: bss:journey/consensus-facilitation, bss:journey/new-team-self-management-start · Would change: stage 1 of consensus facilitation; stage 5 of new-team start; callers and AI flag of two request operations; a closing scenario

- A. Through Service request intake, listed in the service catalog, with a context-map row in both teams' maps. A person asks; AI may only draft. The team's own operation is the request, and Business Support reports when help ends so the team's record closes. A new team is offered facilitation at start-up and accepts it by asking. **(recommended)**
- B. Straight to the providing subdomain, with no intake step. Otherwise as A.
- C. Through intake, but a new team is facilitated as part of start-up without asking, and the team's record only shows a request as open or withdrawn.

Why: The 5 December 2026 decisions make consensus facilitation the route for every team, so it is a catalog service and needs the rows. Keeping the request human-only matches the Product Team contract. Needs agreement from `pt-management` and `bss-service-management`. Sources: #90, #92, #93, #297, #298

### TMLU facilitation

**5. Are a team's needs identified before responsibilities are allocated and commitments negotiated, and must other start-up steps wait for the first TMLUs?**
Asked 3 times · Journeys: bss:journey/new-member-onboarding, mgmt:journey/product-team-rebuild, bss:journey/new-team-self-management-start · Would change: stage order in three journeys; a precondition of TMLU needs identification; a requires edge on consensus facilitation

- A. Needs come first, in every journey, including a rebuilt team, where the members in place are "the team". Consensus facilitation does not wait for the first TMLUs. **(recommended)**
- B. Needs come first, and a new team's first consensus decisions wait until its first TMLUs are recorded.
- C. Keep today's order: responsibilities first, needs after.

Why: The operating model puts "Identify team needs" first and counts necessary responsibilities among the needs. A new team may need facilitated decisions to reach its first TMLUs at all. Sources: #258, #1194, #299

**6. Until the parked question on Business Support facilitating itself is decided, may a Business Support coach coach or facilitate TMLUs for the Business Support Team?**
Asked 1 time · Journeys: bss:journey/new-member-onboarding · Would change: outcome of team coaching and TMLU needs identification for the team's own case; a caller of request-team-coaching

- A. Neither stops. A coach who is not party to the matter does it, or the team buys an outside coach within its limits. **(recommended)**
- B. Both stop on the undecided code until the parked question is decided.
- C. Team coaching proceeds; TMLU needs identification stops.

Why: Coaching and facilitation are not mediation, and the domain map's no-go-between decision is about mediation. The 5 December 2026 decision parks only the own-disagreement case. Sources: #261

**7. How far does TMLU facilitation act on the TMLU procedures: holding review dates, handling uncertain cases and reviewing AI explanations?**
Asked 3 times · Journeys: bss:journey/quarterly-tmlu-review, tech:journey/first-tmlu-agreement · Would change: trigger of the quarterly review; a reminder outcome; a missing scenario; the approver role in the tool design

- A. It holds a team's review dates only when the team asks, to send reminders. An uncertain case goes to a TMLU facilitator, with no stop. A person in the TMLU facilitator role reviews the AI's explanation. **(recommended)**
- B. It holds no dates; the team reminds itself. An uncertain case stops on the undecided code. Review as in A.
- C. As A, but the review is by a different role from the one the AI acted for.

Why: Teams keep their own TMLU records, so dates are held only on request. Passing a case to a person helps; a stop leaves the team without help. The review interval itself is Governance's procedure content. Sources: #403, #1990, #1991

### Conflict coaching

**8. Is TMLU commitment conflict coaching a capability of its own, or one use of conflict coaching?**
Asked 1 time · Journeys: bss:journey/tmlu-commitment-dispute · Would change: whether a capability exists; stages of six journeys

- A. Fold it into conflict coaching (bss:capability/disagreement-mediation) as one case. **(recommended)**
- B. Keep it separate.

Why: The Conflict coaching & advice subdomain already includes unfulfilled TMLU commitments, and both share the role, the mode and every rule. Sources: #476

### Kaizen and gemba walks

**9. Is a walk a service a team may decline, how does a walk start, and may AI arrange it alone?**
Asked 3 times · Journeys: bss:journey/team-process-improvement, bss:journey/kaizen-gemba-walk · Would change: outcome of walk organization and each team's improvement sharing; triggers of two stages; an operation to ask for a walk

- A. Optional. A team's offer or request starts a walk, and an operation to ask for one is added. AI may send invitations and settle logistics for a walk a person set up; a person hosts. **(recommended)**
- B. Optional, but offers are taken only for a walk already organized on a set cadence. AI holds invitations for a person to send.
- C. Required of every team on a set cadence; absence is recorded. AI as in A.

Why: Each team improves its own processes and there is no central quality function, so a walk enables and does not police. Letting an offer start a walk ends the two sides waiting on each other. Sources: #461, #463, #194

**10. Which process changes reach a walk: every adopted change read directly, or only what a team offers?**
Asked 2 times · Journeys: bss:journey/kaizen-gemba-walk · Would change: callers of list-process-changes; outcome of the stage 1 collection; one scenario and one precondition

- A. Only what a team offers, once the team says it is in use; "in use" is part of the offer, not a separate record. **(recommended)**
- B. Only offered changes, and "in use" is a separately recorded step.
- C. The walk host may read every adopted change directly.

Why: The cross-domain contract for the walk says the Management Team offers through Cross-team improvement sharing. Reading another team's records directly would bypass its choice. Needs agreement from `mgmt-team-management`. Sources: #187, #188

**11. Which rule decides what may be shown or shared from a team's work, at a walk or as an anonymised pattern?**
Asked 3 times · Journeys: bss:journey/kaizen-gemba-walk, mgmt:journey/engagement-and-retention-review · Would change: scenarios still to write in two specifications; which catalog holds the rule; a governed_by edge

- A. One rule in Business Support's security and privacy policies, for every team: customer, personal and confidential material is withheld or redacted. Anonymised pattern sharing is also bound by the Management Team's aggregate-only policy. **(recommended)**
- B. One rule, but each team's improvement sharing holds its own version.
- C. Separate rules for walks and patterns; the aggregate-only policy does not bind pattern sharing, and its edge is removed.

Why: Business Support's security and privacy policies are among the few constraints every team accepts as they are. Aggregate-only reporting protects the people coached. Needs agreement from `bss-data-management-security` and `mgmt-human-resources`. Sources: #190, #198, #768

### TMLUs in other teams (other domains' side)

**12. Must a team agree a TMLU by consensus before it is recorded, and does a Product Team's TMLU steward approve a legal hold on its TMLU records?**
Asked 2 times · Journeys: bss:journey/tmlu-establishment-for-new-member · Would change: a consensus stage; a recording precondition; an approval before a hold

- A. Consensus before recording; the steward approves a hold.
- B. Agreed in conversation between member and team, no consensus step; the steward approves a hold.
- C. Consensus before recording; no approval, since Records management & retention sets hold rules and the holder carries them out. **(recommended)**

Why (Management, which owns this): The first half is the same decision as pt-management question 8 (consensus before recording, the member deciding with the others), and C matches it. The team keeps its TMLU records but does not approve a legal hold: Records management & retention sets hold rules and the holder carries them out, as a legal obligation the team must accept as it is (needs agreement from the agent that owns Records management & retention). Sources: #483, #484

**13. Do Management Team members have TMLUs, and if so how are they agreed and where are their records kept?**
Asked 5 times · Journeys: bss:journey/tmlu-establishment-for-new-member, bss:journey/new-team-self-management-start, bss:journey/quarterly-tmlu-review · Would change: a new Management record-keeping capability; stages of two journeys; most scenarios of member TMLU agreement

- A. Yes; agreed by consensus; a record-keeping capability is added as in the other teams. **(recommended)**
- B. Yes; agreed in conversation; member TMLU agreement keeps the record.
- C. Not until ratified; the only outcome is that no TMLU is agreed.

Why (Strategy & Governance, which owns this): Proposal: one TMLU framework for every team (domain map, Team Management) argues for yes, agreed by consensus like the others, with a record-keeping capability in Responsibilities & TMLUs; it fits option A of my question 4 and settles Management open question 2 only once recorded. Needs agreement from mgmt-team-management. Sources: #480, #481, #482, #302, #487

### Questions routed here from other domains

**14. What counts as the record of a business decision that an architecture decision links to?**
Asked 2 times · Journeys: bss:journey/anonymised-pattern-sharing, bss:journey/complaint-signposting · Would change: a precondition of business decision traceability; build or manual

- A. A recorded decision with a stable id (a "Decisions from review" row or catalog entry); a check in code resolves it.
- B. Any written business decision; a person checks the link.

Recommendation: same decision as Architecture & Standards question 1; answer it there. The same decision as my question 1 (what counts as the record of a business decision). My recommendation there is any recorded decision with a stable id, which is closest to this question's option A. Sources: #18, #84

**15. How is the standard billing service's work split: bought or handed to the provider, who puts a subscription in place, and who carries out a non-payment stop?**
Asked 3 times · Journeys: bss:journey/consensus-facilitation, bss:journey/kaizen-gemba-walk · Would change: provider of six billing capabilities; owner of subscription set-up and of the stop

- A. Bought product; the Product Team's DevOps puts subscriptions in place and carries out the stop through the billing integration.
- B. Bought product; Pricing & subscriptions puts subscriptions in place; Revenue collection carries out the stop in the billing service. **(recommended)**
- C. Provider hand-over for collection and subscriptions, with hand-back to the product.

Why (Architecture & Standards, which owns this): My side is sourcing: a bought third-party service, so card data and sales tax stay with the provider. The Management and Product Team domain maps already decide that Revenue collection & billing operations carries out the non-payment stop and that Pricing & subscriptions handles subscriptions, which only B matches. Needs agreement from mgmt-finance-investor-relations and pt-product-development. Sources: #94, #95, #195

**16. Are vendor security, privacy impact, security risk and sanctions checks conditions of a vendor choice or signature, or advice only?**
Asked 1 time · Journeys: bss:journey/consensus-facilitation · Would change: outcomes of purchasing, vendor selection and signature routing

- A. Conditions a purchase waits on.
- B. Advice only, except sanctions screening, which Compliance owns.
- C. Advice only.

Recommendation: same decision as Data Management & Security question 12; answer it there. Whether vendor security and privacy checks bind a vendor choice is the decision in question 12. Sanctions screening stays with mgmt-risk-compliance. Sources: #96

**17. Is the delegated signature limit checked by one capability the others call, or does each keep its own check?**
Asked 2 times · Journeys: bss:journey/new-team-self-management-start, bss:journey/tmlu-establishment-for-new-member · Would change: where the check sits; two tool designs

- A. One check, in Business Support's signature routing.
- B. Each of the three keeps its own.

Recommendation: same decision as Legal question 1; answer it there. Same decision as where the delegated signature limit is checked; Legal recommends one check in Contract support's signature routing that the others call. Sources: #301, #486

**18. Is an outside tax firm used to prepare tax returns?**
Asked 1 time · Journeys: bss:journey/quarterly-tmlu-review · Would change: provider and realization of tax return preparation

- A. Yes, a provider hand-over.
- B. No, in-house work.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns. Sources: #404

**19. Who holds an AI model provider's account and contract, and where is the record of which products depend on which model?**
Asked 2 times · Journeys: bss:journey/quarterly-tmlu-review, bss:journey/tmlu-commitment-dispute · Would change: a precondition of model integration; who model provider watch tells

- A. The Management Team buys for the corporation; dependencies sit in the recommendation and adoption register. **(recommended)**
- B. The Technical Team holds the account; dependencies in the register.
- C. Each Product Team holds its own; each keeps its own dependency record.

Why (AI & Agent Engineering, which owns this): Matches my questions 7 and 1. Management Team Procurement holds the shared contract (decision of review) and each team gets its own account under it. The register records which teams adopted which model integration, so model provider watch knows whom to tell. Needs agreement from mgmt-shared-operations and tech-architecture-standards. Sources: #405, #479

### Parked: policy content
- None.

### Already decided
- None.

## Data Management & Security (Business Support Team)
114 input questions become 20 survey questions. The main themes are where security watching and access control stop and the teams' own work starts, and how legal holds and disposal reach every holder.

### AI agents, services and what Security monitoring watches

**1. What does Security monitoring watch, and does AI agent activity reach it from the Technical Team's trail and observability tooling?**
Asked 7 times · Journeys: bss:journey/agent-and-service-identity-lifecycle, bss:journey/business-data-asset-onboarding, bss:journey/security-incident-response, tech:journey/agent-action-observability-provision · Would change: stage 5 of the agent identity journey, the monitoring specification's outcome, context-map rows in all four teams

- A. Security monitoring watches products, corporate systems and agent activity. Each holder sends agreed security events: trail tooling records the trail, the team's observability reads it and forwards security events. **(recommended)**
- B. Security monitoring watches only products and corporate systems. Agent activity stays with each team's own observability and reaches Business Support only as a reported incident.
- C. Security monitoring reads agent trails directly, and observability is folded into the stage 3 controls.

Why: The domain map gives Security operations & incident response monitoring for every team, the Technical Team included. Each holder keeps running its own systems, so only agreed messages cross. Where the trail ends and observability begins needs agreement from `tech-delivery-practices-tooling` and `tech-ai-agent-engineering`. Sources: #1, #42, #10, #2, #43, #11, #436

**2. Is an identity something other than an account, and is it the same for persons, AI agents and services?**
Asked 4 times · Journeys: bss:journey/person-access-lifecycle, bss:journey/agent-and-service-identity-lifecycle, mgmt:journey/new-hire-employment · Would change: owner of identity creation and retirement, the identity lifecycle specification, a stage in the new-hire journey

- A. An identity is the one durable record of who or what acts. It covers persons, agents and services under one specification. Identity & access management creates and retires it. Workplace technology & support creates the accounts linked to it. **(recommended)**
- B. An identity is an account. Creation and retirement sit in Joiner and leaver setup, and Identity & access management only grants, reviews and revokes access.
- C. Identities are distinct from accounts, but persons and agents or services have separate specifications.

Why: The 4 December 2026 split gives accounts to Workplace technology & support and access to Identity & access management. An access grant needs something to attach to that outlives any one account. Under A, identity creation sits at or before stage 8 of the new-hire journey. Needs agreement from `mgmt-shared-operations`. Sources: #333, #350, #9, #963

**3. How are an AI agent's tool controls tied to security: how is it stopped in an incident, who returns it to service, and do the controls cover corporate agents?**
Asked 6 times · Journeys: bss:journey/agent-and-service-identity-lifecycle, bss:journey/retention-and-disposal-cycle, tech:journey/mcp-generator-release · Would change: stages 3, 5 and 6 of the agent identity journey, the halt-controls and agent-oversight specifications, the generator release check

- A. The owning team's halt control stops the agent first. Identity & access management then suspends its identity if triage confirms an incident. The owning team restores it once the Security incident responder agrees. Confirmation needs are declared in permissions.yaml, and release waits only when the permission mapping fails. Corporate agents get the same controls. **(recommended)**
- B. Revoking the agent's access in Identity & access management is the only stop in an incident. Halt controls are for the team's own operational faults.
- C. Halt controls and restoration stay wholly with the owning team; security only advises. The controls cover only Product Team agents.

Why: The Management domain map says each team owns and oversees its own agent within approved standards. A halt is fastest, and the identity is the durable security lever. Needs agreement from `tech-ai-agent-engineering` and `pt-product-development`. Sources: #7, #431, #6, #8, #3, #44

**4. Who holds an AI model provider's account and contract, and where is the record of which products depend on which model?**
Asked 5 times · Journeys: bss:journey/legal-hold, bss:journey/personal-data-breach-notification, bss:journey/privacy-request-handling, bss:journey/subscription-end-data-disposition · Would change: precondition 3 of model integration, whether access requests go first to Identity & access management or Procurement, the model provider watch guarantee

- A. Each Product Team holds its own provider account and contract, with Procurement Advisory's advice. The dependency record sits in the Technical Team's recommendation and adoption register.
- B. The Technical Team holds one shared provider account and the dependency record.
- C. The Management Team buys for the corporation and holds the contract. Teams get access through Identity & access management.

Recommendation: same decision as Procurement Advisory question 4; answer it there. Who holds a model provider's account and contract is my question 4; the dependency-record half is my question 5, which belongs to tech-ai-agent-engineering. Sources: #204, #361, #372, #435, #458

### Security incidents and vulnerabilities

**5. What starts security incident response: an alert, a customer report, an out-of-hours call, or a vulnerability found exploited?**
Asked 5 times · Journeys: bss:journey/security-incident-response, bss:journey/vulnerability-remediation · Would change: stage 1 to 2 triggers, the incident-response and incident-intake specifications, out-of-hours scenarios

- A. Any alert, report or exploited vulnerability starts triage in Security operations. Incident response starts once triage confirms. Customer reports go through the team's SRE in hours and straight to out-of-hours response otherwise. A named on-call rotation answers, and no answer escalates to the Management Team's emergency route. **(recommended)**
- B. A monitoring alert or out-of-hours start opens incident response at once, without triage.
- C. Customer reports reach Security operations only through the team's SRE, at any hour. An SRE on call may confirm them.

Why: Triage keeps false alarms out of a Product Team's way, which fits "enables rather than gates". Cross-team emergencies belong to the Management Team, as decided. Which roles hold the on-call rotation stays a role question. Needs agreement from `pt-customer-experience` and `pt-product-development`. Sources: #437, #438, #439, #442, #513

**6. How does a vulnerability finding reach the owning team: once or twice, after a rating or before, and how are adopters of a shared component found?**
Asked 9 times · Journeys: bss:journey/vulnerability-remediation, bss:journey/security-incident-response, bss:journey/non-breach-customer-data-loss · Would change: stages 1 to 3 of the vulnerability journey, the tracking, advisory and dependency-watch specifications, a context-map row

- A. One notice. The team's dependency watch finding goes to Vulnerability tracking, which sends a single notice. The notice goes out at once within severity rules, and the rating follows. Shared components are in each team's shipped-component inventory. The Component maintainer confirms the fault and Vulnerability tracking records it. **(recommended)**
- B. Two notices: the team's tooling tells the team, and Vulnerability tracking tells it again after an approved rating.
- C. One notice, held until Security risk assessment approves a rating. Adopters are found only from the Technical Team's register.

Why: One notice spares the team duplicate work. Waiting for a rating delays a fix the team can already start. Needs agreement from `tech-delivery-practices-tooling` and `tech-architecture-standards`, and a new context-map row. Sources: #304, #443, #514, #512, #515, #517, #518, #519, #520

### Breach notification

**7. How does a breach notification decision travel: who approves notices, who deals with the authority afterwards, and how are customers told?**
Asked 8 times · Journeys: bss:journey/personal-data-breach-notification, bss:journey/security-incident-response, pt:journey/security-incident-product-side · Would change: stages 2 to 4 and 6 of the breach journey, the breach notification and support specifications, a new context-map row to the Product Team

- A. The Privacy officer decides and approves notices on the known scope and revisits the decision as the scope fills. Notices to authorities go on the Data protection authorities row. Later inquiries are led from Compliance, with Privacy & data protection supplying the facts. In a declared emergency, Brand & corporate communications approves only public messages. A new row carries the decision to the team's Customer success & accounts, which tells its customers. **(recommended)**
- B. As A, but the team's Customer support tells customers through Support request handling.
- C. Any notice during a declared emergency, including to authorities, is approved in Brand & corporate communications.

Why: Breach notification sits in Privacy & data protection, and deadlines cannot wait for a complete inventory. The recorded policy that Compliance leads every government inquiry covers follow-ups. Which Product Team capability tells customers needs agreement from `pt-customer-experience`. Sources: #353, #354, #355, #356, #357, #358, #359, #440

### Access across a person's time at Durion

**8. When does access revocation run: what triggers it, and what must come before and after it?**
Asked 8 times · Journeys: bss:journey/person-access-lifecycle, mgmt:journey/employee-transfer-between-teams, mgmt:journey/new-hire-employment, mgmt:journey/internal-system-lifecycle · Would change: the order of stages 5 and 6 in the access journey, edges into access revocation, stages in three Management journeys

- A. Joiner and leaver setup triggers revocation for a leaver, a move and a hire that does not go ahead. Review findings and system retirement use revocation directly. The team's handover comes first, then revocation. Identity retirement requires revocation. The team reallocates responsibilities by consensus and records membership changes in Membership & hiring. **(recommended)**
- B. Human Resources' record update triggers revocation, and handover may follow it.
- C. Each team signals its own revocations. Retirement and revocation may run in either order.

Why: This mirrors the 4 December 2026 decision that joiner setup triggers access provisioning. Handover first matches the member-resignation and voluntary-separation journeys. The handover part needs agreement from `bss-team-management` and `mgmt-shared-operations`. Sources: #336, #339, #341, #343, #347, #739, #966, #854

**9. How are sole-held administrative access and shared secrets dealt with when someone leaves, and who sees the privileged access register?**
Asked 7 times · Journeys: bss:journey/person-access-lifecycle, mgmt:journey/workplace-leaver-recovery, mgmt:journey/break-glass-access, pt:journey/production-access · Would change: stages 4 to 6 of the access journey, the register specification, four other teams' journeys

- A. The register flags single holders to the holding team, not to Enterprise risk. The team names sole-held access and shared secrets in its handover and finds a second holder before removal. Identity & access management changes shared secrets at revocation. The holding team and Workplace technology & support (for break-glass) may read the register. **(recommended)**
- B. Flags go to Enterprise risk and Workplace technology & support. The register is read only inside Data Management & Security.
- C. No company-wide register: each team keeps its own list, and shared secrets are handed over by the team.

Why: It was decided that nobody holds the company-wide view of key-person dependency, and break-glass access sits in Workplace technology & support. A register still serves access review. Needs agreement from `mgmt-shared-operations`, `pt-product-development` and `bss-team-management`. Sources: #334, #351, #338, #335, #337, #340, #342

### Security policy and shortfalls

**10. Does a security policy bind teams as soon as Business Support publishes it, and which role signs it off?**
Asked 3 times · Journeys: bss:journey/security-policy-lifecycle, mgmt:journey/device-lifecycle-and-disposal · Would change: whether stage 4 of the security policy journey is needed, the owner of the policy approval

- A. It binds on publication. The Security risk architect signs it off. Standards incorporates it into a technical standard only where one is needed. **(recommended)**
- B. It binds only once Standards approves it as a technical standard.
- C. It binds on publication, but the Management Team signs it off.

Why: CLAUDE.md lists Business Support's security and privacy policies as a constraint teams accept as they are, separate from Management-approved standards. Whether Standards approval is consensus or sits with the CEO or the CTO belongs to `mgmt-shared-operations` (Management open question 6). Sources: #445, #730, #444

**11. Who may accept a security risk instead of fixing it, and what happens when a team does not follow the agreed path?**
Asked 6 times · Journeys: bss:journey/security-risk-assessment-cycle, bss:journey/policy-non-conformance, bss:journey/vulnerability-remediation · Would change: the non-conformance and vulnerability specifications, an escalation stage, the enterprise risk register's guarantee

- A. The owning team accepts the risk, in writing and time-limited, and the Security risk architect records it as an exception. A risk passed to Enterprise risk once is updated, not re-reported, and the team's agreement is the owner's agreement. An unfollowed path goes to consensus facilitation, then the Management Team. **(recommended)**
- B. Only Enterprise risk may accept a security risk or grant an exception.
- C. No exceptions: a shortfall ends only in an agreed path, and the team must take any corrected release by a set date.

Why: The team owns its product and its risk, and Enterprise risk receives product risk from each team. Business Support enables rather than gates. Needs agreement from `mgmt-risk-compliance` and `tech-architecture-standards`. Sources: #446, #447, #448, #449, #511, #516

**12. Must security and privacy results feed a team's vendor choice and contract terms?**
Asked 5 times · Journeys: pt:journey/outside-service-contracting, bss:journey/recruiting-partner-engagement, bss:journey/vendor-security-assessment · Would change: the order of stage 2 in outside-service contracting, edges into contract drafting, the vendor security requirements specification

- A. Yes. The data classification sets which vendor security requirements apply. The checks come before the team's choice, and their results reach contract drafting as recommended terms the team adopts. **(recommended)**
- B. They are information the team may ask for, alongside selection, with no edge to contract drafting.
- C. They come before the choice, but contract terms come only from Legal's own advice.

Why: The classification only matters if something uses it. Checks before the choice avoid reopening a contract later. Needs agreement from `bss-procurement-advisory`, `bss-legal` and `bss-people-enablement`. Sources: #509, #1714, #409, #1713

### Legal holds, retention and disposal

**13. Who may ask to lift a legal hold, through which capability, and may a hold be requested without the outside service's view?**
Asked 4 times · Journeys: bss:journey/legal-hold · Would change: stage 6 of the legal hold journey, a Management capability for lifting, the lifting scenario

- A. Only the requester that placed a hold may ask to lift it. Legal uses Legal hold requests at stage 6. Disputes & claims and Compliance use their own Management capabilities. An urgent hold may go without the outside view and be confirmed after. **(recommended)**
- B. Any of the three requesters may ask to lift any hold.
- C. Only the requester may lift, and no hold goes without the outside service's view.

Why: The three requesters were decided, and only the requester knows when its matter ends. Preserving records too early costs less than losing them. The Management capabilities need agreement from `mgmt-risk-compliance`, and the outside-view part from `bss-legal`. Sources: #199, #200, #202, #201

**14. How do the retention schedule and legal holds reach each holder's disposal, including workplace equipment and data inside a product?**
Asked 7 times · Journeys: bss:journey/retention-and-disposal-cycle, mgmt:journey/internal-system-lifecycle, tech:journey/agent-tooling-retirement · Would change: stages of four journeys, requires edges to Legal hold handling, equipment and product disposal specifications

- A. Legal hold handling notifies every holder. Each disposal checks for holds again when it takes effect. Wiping equipment is disposal of copies, started by the retirement schedule, once its records are preserved. A named Product Team capability disposes of product records. **(recommended)**
- B. The hold check at the planning stage is enough. Equipment wiping must wait for the retention period.
- C. Records disposal alone carries out holds and the schedule, and holders only report.

Why: It was decided that holds and the schedule reach everything Durion holds and that the holder carries them out. A repeat check catches a hold placed late. Who disposes in a Product Team needs agreement from `pt-product-development`, and separation of duties from `mgmt-shared-operations`. Sources: #433, #856, #1935, #427, #428, #429, #430

**15. Do the off-boarding process and the data rules for a subscription's end wait on each other, and how do the rules reach the tools?**
Asked 3 times · Journeys: bss:journey/subscription-end-data-disposition · Would change: a typed edge between the two capabilities, the first off-boarding scenario, context-map rows to Automation & agent tooling

- A. They are drafted in parallel. Only the process's data steps wait for approved rules. The rules and the privacy check reach the tools inside the process Contract support supplies. **(recommended)**
- B. The data rules come first; nothing in the process is published without them.
- C. The process comes first, and the rules reach Automation & agent tooling directly on their own row.

Why: The off-boarding decision gives the process to Contract support, with Records management & retention supplying the data rules. One channel to the tools avoids two versions. Needs agreement from `bss-legal` and `tech-ai-agent-engineering`. Sources: #455, #457, #460

### Data governance

**16. How far does Data governance & stewardship reach into another team's data: ownership records, quality expectations and fixes at source?**
Asked 4 times · Journeys: bss:journey/data-quality-issue, bss:journey/non-breach-customer-data-loss · Would change: the quality and ownership specifications, a stage after stage 4, a Management capability at stage 4

- A. Quality expectations are agreed with the data's owner and published as advice. An unfixed problem stays open and reported, with facilitation if the owner asks. Customer data inside a product is recorded as the Product Team's. Management data is fixed in its owning subdomain. **(recommended)**
- B. Approved expectations bind the owner, and an unfixed problem escalates to the Management Team.
- C. Customer data in a product is outside the data catalog, so the ownership step leaves the data-loss journey.

Why: CLAUDE.md lets only security and privacy policies, approved standards and legal obligations bind a team. The non-breach loss decision puts the Product Team in charge, with Business Support. Sources: #154, #155, #156, #303

**17. When two records of the same thing disagree, which one is authoritative and which side changes?**
Asked 9 times · Journeys: bss:journey/business-data-asset-onboarding, bss:journey/agent-and-service-identity-lifecycle, bss:journey/records-production, bss:journey/data-quality-issue · Would change: the registry and catalog alignment specification and its approver, licence record ownership, the decision-traceability check

- A. Each fact has one owning record, and the other only refers to it. The data catalog owns business data assets. The registry owns models and lists data assets only by reference. The owner's side changes, and the Data steward approves catalog changes. **(recommended)**
- B. Differences are only listed; neither side changes without both owners agreeing.
- C. The Technical Team's registry is authoritative for anything both hold.

Why: Business data ownership and the catalog sit in Data governance & stewardship. One owner per fact stops two realizations drifting. The licence record and the business-decision record need agreement from `bss-legal`, `tech-architecture-standards` and `tech-knowledge-engineering`. Sources: #4, #45, #48, #47, #49, #406, #426, #510, #159

### Personal data in teams' own work

**18. Where do teams keep personal data from research and assessments, how is consent recorded, and does a privacy referral stop the work?**
Asked 8 times · Journeys: bss:journey/privacy-requirements-lifecycle, bss:journey/method-application-help, bss:journey/agent-and-service-identity-lifecycle, bss:journey/person-access-lifecycle · Would change: consent preconditions, where session material and findings are kept, the safeguards' edge to data classification, the sales-target stage edge

- A. The team doing the work records consent and keeps the data in its own restricted store under the retention schedule. Sensitivity follows Business Support's data classification. A privacy referral runs alongside the work and does not stop it. **(recommended)**
- B. Consent and storage sit in one central research repository under the Technical Team's safeguards.
- C. Work stops until a privacy rule exists for each new kind of personal data.

Why: Teams own their own work, and Privacy & data protection sets the requirements. Classification makes "sensitive" traceable. Storage choices need agreement from `pt-product-ontology`, `tech-knowledge-engineering`, `tech-talent-development` and `mgmt-human-resources`. Sources: #373, #377, #376, #378, #5, #46, #352, #248

### Questions routed here that belong to other domains

**19. Is an outside tax firm used to prepare tax returns?**
Asked 4 times · Journeys: bss:journey/legal-hold, bss:journey/personal-data-breach-notification, bss:journey/privacy-request-handling, bss:journey/retention-and-disposal-cycle · Would change: the tax capability's provider and realization

- A. Yes: a third-party expert service prepares them, and the Management Team reviews and files.
- B. No: prepared in-house in Tax & statutory filings.
- C. Split: in-house for routine filings, outside for complex ones.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns; option A matches our recommendation. Sources: #203, #360, #371, #434

**20. How does approved help content reach customers?**
Asked 1 time · Journeys: bss:journey/privacy-requirements-lifecycle · Would change: where approved content is published, and its group

- A. Through the customer support desk's help centre.
- B. Inside the product itself.
- C. Both, from one source. **(recommended)**

Why (Customer Experience, which owns this): Proposal: Customer onboarding & education writes help content once from the approved catalog and publishes it both to the support desk's help centre and as in-product help, so the two never drift apart. Builds on the domain map's Customer onboarding & education row and the context-map link from Catalog stewardship. Sources: #375

### Parked: policy content

(none)

### Already decided
- Granting a new employee's access is split: Workplace technology & support creates accounts, Identity & access management grants access; decided 4 December 2026 (#977)
- At a subscription's end the Product Team carries out off-boarding and the Technical Team only builds the tools; recorded in both domain maps' "Decisions from review" (no date recorded) (#459)

## Financial Advisory (Business Support Team)
45 input questions became 20 survey questions. The main theme is what the product-level P&L view and cost allocation rest on, and what reaches a team, by which route and after whose review.

### What product economics rests on

**1. Is the product-level P&L view built once for each closed period from the books, and is it the standing basis for cost driver analysis, pricing options and every planned-cost question?**
Asked 5 times · Journeys: bss:journey/budget-planning-advice, bss:journey/pricing-advice, mgmt:journey/yearly-pay-rate-adjustment · Would change: stage 2 of budget planning advice and stage 3 of pricing advice; edges from P&L reporting to cost driver analysis to pricing advice; which capability costs a planned pay adjustment

- A. Built for each closed period only, from the books. Cost driver analysis requires it and pricing advice requires the analysis. Planned costs go through budget advice, not cost allocation. **(recommended)**
- B. Built for each closed period, and also on request on an open period, marked provisional. Cost allocation may also be applied to planned costs.
- C. Built only on request. Cost driver analysis works from team books and actuals alone, beside the view.

Why: The domain map ties Product economics to "the books the Management Team keeps", so an unclosed period or a planned cost is not yet in its basis. Budget advice already covers plans that are not in the books. Sources: #25, #364, #362, #366, #1395

**2. Until the cost allocation method, the report definitions and a cost driver are defined, may the P&L view and cost driver analysis still be produced?**
Asked 3 times · Journeys: bss:journey/budget-planning-advice, bss:journey/pricing-advice · Would change: whether stages 2 to 4 of budget planning advice and stage 3 of pricing advice can complete today; the undecided error rows

- A. Yes, on an interim method the Product economics analyst states in the output, labelled provisional, until the method is agreed. **(recommended)**
- B. No. Both stop with the undecided error until the method is agreed.
- C. Only the view, with costs left unallocated; no cost driver analysis until a driver is defined.

Why: The operating model asks enablers to "help find a viable path forward", and a stated, labelled method keeps advice possible without pretending it is agreed. Cost allocation is a separate stage only once its method exists. Sources: #29, #30, #365

**3. Where do Financial Advisory's explanations and analyses arrive in a Product Team, and by which agreed message?**
Asked 3 times · Journeys: bss:journey/pricing-advice, bss:journey/profit-rule-or-limit-change-impact, pt:journey/budget-tracking-and-variance · Would change: context-map rows in both teams' maps; event counterparts; whether budget variance stage 3 requires product P&L reporting

- A. One message, "team P&L explained", lands in Team budget & P&L; Profit participation allocation and Pricing & subscriptions read it there. **(recommended)**
- B. Each output lands where it is used: profit figures in Profit participation allocation, cost analysis in Team budget & P&L, pricing effects in Pricing & subscriptions.
- C. Keep today's single row into Profit participation allocation only.

Why: One landing point matches the graph's destination and gives the budget comparison the cost of credits and refunds from the P&L view. Needs agreement from pt-finance and mgmt-finance-investor-relations. Sources: #363, #382, #1467

### Advice on budgets and expenses

**4. At stage 3 of budget planning advice, are expense advice and budget planning advice two capabilities, and does a person review expense advice before the team gets it?**
Asked 2 times · Journeys: bss:journey/budget-planning-advice · Would change: stage 3 (one capability or two); mode and operations of expense advice

- A. Two capabilities: expense advice covers a single spend decision, budget advice the whole plan; both reviewed by a role before issue. **(recommended)**
- B. Two capabilities; expense advice stays AI-autonomous with review after issue.
- C. One capability, budget planning advice, which absorbs expense advice.

Why: The domain map lists expenses and budgets separately, and the questions differ in scope. Advice in the same stage should carry the same review so a team never gets two levels of assurance. Sources: #26, #27

**5. When a team lacks product results or a forecast, does budget or expense advice still go out?**
Asked 2 times · Journeys: bss:journey/budget-planning-advice · Would change: precondition 4 of expense, budget and funding advice; edge from revenue and cost forecasting (requires or precedes); a partial-advice scenario

- A. Yes, partial advice: the effect on the budget alone, saying which inputs were missing. The forecast is used when the team has one (precedes, not requires). **(recommended)**
- B. No. Product results and a forecast are both required; otherwise a not-ready outcome.
- C. Product results optional, forecast required.

Why: Advice enables rather than gates, and new teams often have neither input. Saying what is missing keeps the advice honest. Needs agreement from pt-finance. Sources: #31, #36

**6. Does a team's revenue and cost forecast stand on the Team finance steward's approval alone, or only once the team agrees it by consensus?**
Asked 1 time · Journeys: bss:journey/budget-planning-advice · Would change: scenarios 1 to 3, precondition 3 and guarantee 2 of revenue and cost forecasting; the approver in its tool design

- A. The steward's approval alone.
- B. Only once agreed by team consensus.
- C. Steward's approval for routine updates, consensus for the yearly forecast.

Recommendation: same decision as Finance question 7; answer it there. A revenue and cost forecast is one of the plans that shape spending; survey question 7 asks whether such inputs stand on the accountable role's approval, with only the budget agreed by consensus. Sources: #35

**7. At stage 2, where are the team's product results, forecast and recorded spend brought together, and may Business Support's advisors read a team's spend report directly?**
Asked 2 times · Journeys: bss:journey/budget-planning-advice · Would change: roles of stage 2; callers of the read-forecast and spend-report operations; a context-map row from Payables to Financial Advisory

- A. The team assembles them and shares them with its advisor when it requests advice; advisors read nothing directly. **(recommended)**
- B. Advisors may read the spend report and forecast directly once a team has requested advice, through a read operation scoped to that request.
- C. Advisors read both standing, with no request.

Why: Product Teams are customers and their numbers are theirs; a request-scoped share avoids a new standing link. Needs agreement from pt-finance and mgmt-finance-investor-relations. Sources: #34, #38

**8. How does a team's agreed budget reach the Management Team, and does the spend report back to a team include supplier spend?**
Asked 2 times · Journeys: bss:journey/budget-planning-advice, mgmt:journey/team-spend-and-results-reporting · Would change: Payables' report outcome and precondition 3; context-map rows; a possible budget-registration capability

- A. The team registers its agreed budget with Payables; the report compares all spend, supplier spend included, against it. **(recommended)**
- B. No budget is sent; Payables reports spend (including supplier spend) and each team compares it with its own budget.
- C. No budget is sent; the report covers expense and company-card spend only.

Why (Finance & Investor Relations, which owns this): Payables reports spend back to each team against its budget, so it needs the agreed budget, and Payables pays team purchases, so supplier spend belongs in the report (consistent with our question 1). Needs agreement from bss-financial-advisory and pt-finance. Sources: #32, #33

### Profit participation and figures that feed pay

**9. Before figures that feed people's pay reach a team, who checks them, and where does a team take a dispute?**
Asked 3 times · Journeys: bss:journey/new-product-economics, bss:journey/profit-rule-or-limit-change-impact · Would change: a Management stage between calculation and issue; mode of product results explanation; a dispute scenario

- A. A Business Support role reviews before issue; Accounting & financial reporting confirms the calculation against the books before issue; disputes go back to Financial Advisory, then to Accounting & financial reporting on the rules. **(recommended)**
- B. A Business Support role reviews before issue only; Accounting & financial reporting is involved only on dispute.
- C. Explanations stay AI-autonomous with review after issue; disputes go to Accounting & financial reporting.

Why: Accounting & financial reporting owns the profit participation rules and the books (Management domain map decision), so it is the natural confirmer. Pay-related figures warrant a person before reliance. Needs agreement from mgmt-finance-investor-relations. Sources: #272, #383, #384

**10. For a proposed or pre-profit product, what does Financial Advisory give on pricing and profit participation?**
Asked 2 times · Journeys: bss:journey/new-product-economics · Would change: stage 1 and stage 5 of the journey; first scenarios of pricing advice and profit participation calculation

- A. Pricing advice grounded in cost estimates and comparable products, checked against the team pricing limit as it would apply; no profit participation figure until the product has profit. Stage 5 leaves this journey. **(recommended)**
- B. Pricing advice as in A; profit participation calculated as zero while on a funding envelope.
- C. No pricing advice until a team exists; profit participation follows a rule of its own for funded products.

Why: Advice should still be possible for a proposal, and a zero figure looks like a result when none exists. Whether the rules need a pre-profit rule is for Accounting & financial reporting. Sources: #271, #273

**11. When a profit rule or a team pricing limit changes, which teams are told the effect, and may the effect be explained on a modelled figure before the change applies?**
Asked 4 times · Journeys: bss:journey/profit-rule-or-limit-change-impact · Would change: stage 3 roles and order; the requires edge to profit participation calculation; precondition 1 and guarantee 2 of product results explanation

- A. Every affected team. The effect is explained before the effective date on a modelled figure, stating the date. A calculated participation is required only for a profit-rule change. **(recommended)**
- B. Product Teams only; explained only after the first calculation under the new rule.
- C. Every affected team; explained only after the first calculation.

Why: All four teams share in profits, so a rule change touches each. Explaining early, clearly labelled as modelled, lets teams plan; a limit change needs no profit calculation. Sources: #385, #386, #387, #388

### Questions owned elsewhere

**12. Are reporting standards Management-approved standards that bind teams, or standards teams agree among themselves?**
Asked 1 time · Journeys: bss:journey/product-pl-explanation, bss:journey/reporting-standard-lifecycle · Would change: stage 4 of the reporting standard lifecycle; who approves; whether a differing report is non-conforming

- A. Management-approved standards that bind every team.
- B. Agreed among teams, with Business Support facilitating; voluntary.
- C. Binding for reports to the Management Team only; teams' own reports are free.

Recommendation: same decision as Marketing & Analytics Enablement question 10; answer it there. Both ask whether reporting standards bind teams through Management (Standards) approval or are shared definitions teams adopt by choice; our question 10 recommends that most are voluntary shared definitions and only those needed for company-wide reporting go to Standards and bind. Sources: #380

**13. Is billing and refund and credit issuance work Durion does with a bought billing service, or work handed to the provider?**
Asked 2 times · Journeys: bss:journey/pricing-advice, bss:journey/profit-rule-or-limit-change-impact · Would change: provider of the billing capabilities in the Management graph; hand-over outcomes in their specifications

- A. Buy: Durion runs the work on the bought service.
- B. Provider hand-over: the provider does the work and hands back results.
- C. Split: Durion decides and configures, the provider processes payments and tax.

Recommendation: same decision as Finance & Investor Relations question 5; answer it there. Same decision as how billing work is divided between Durion and the provider; we recommend Durion runs it on a bought service. Sources: #367, #389

**14. Who buys a component the Technical Team sources for shared use, how do other teams request build-or-buy and licence assessments, and is the licence record one or two?**
Asked 3 times · Journeys: bss:journey/pricing-advice, bss:journey/profit-rule-or-limit-change-impact, bss:journey/product-pl-explanation · Would change: owner of the purchase; stages in other teams' journeys; owner of the licence record

- A. Management buys; teams request by a service request; one licence record, held by the Technical Team.
- B. Management buys; teams request; two records, Business Support's clearance authoritative for legal use.
- C. Each using team buys; no request route; two records.

Recommendation: same decision as Shared Operations question 7; answer it there. Who buys a shared component and how teams ask for it is question 7 (Procurement buys what more than one team uses; the Technical Team's build-or-buy outcome is a recommendation). Whether the licence records merge is already named there as needing agreement from tech-architecture-standards and bss-procurement-advisory. Sources: #368, #390, #381

**15. Is an identity separate from the accounts Workplace technology & support creates, and is there a company-wide register of single-holder administrative access?**
Asked 2 times · Journeys: bss:journey/budget-planning-advice · Would change: owner of identity creation and retirement; where a single-holder flag goes; what is bought

- A. Identity is the account; one register with a view per team, flags staying with the team.
- B. Identity is separate and sits in Identity & access management; one company register flagging to Enterprise risk.
- C. Identity is the account; no central register, each team keeps its own.
- E. Identity is separate and sits in Identity & access management (Workplace technology & support creates the accounts linked to it); one company register of single-holder access, flagging to the holding team, not to Enterprise risk. **(recommended)**

Why (Data Management & Security, which owns this): This follows questions 2 and 9 in my survey. A grant needs a durable identity to attach to, and the decision that each team manages its own key-person dependency puts the flag with the team, though access review still needs one register. Needs agreement from mgmt-shared-operations. Sources: #39, #40

**16. Are readiness findings and people-risk trends held and passed on as individual records or only in aggregate?**
Asked 3 times · Journeys: bss:journey/budget-planning-advice, bss:journey/pricing-advice, bss:journey/profit-rule-or-limit-change-impact · Would change: who reads a finding; whether the compile step touches personal data; realization of several capabilities

- A. Contributors supply aggregates only; readiness findings stay in the Technical Team's record; the Management Team gets aggregate reports. **(recommended)**
- B. Aggregate reporting reads individual records; readiness findings go to the Human Resources employee record.
- C. Readiness findings to Human Resources individually; people-risk supplied in aggregate.

Why (Human Resources, which owns this): Readiness findings are development data and stay with the Technical Team; only role-changing outcomes cross by name (my question 9), and people-risk leaves Human Resources in aggregate only, so the Management Team gets aggregate reports. Needs agreement from tech-talent-development and bss-data-management-security. Sources: #41, #370, #392

**17. Is anything kept of a mediation suitability check, and may it be recorded that conflict coaching was not the applicable step?**
Asked 2 times · Journeys: bss:journey/pricing-advice, bss:journey/profit-rule-or-limit-change-impact · Would change: outcome of mediation suitability screening and escalation process history; whether the capability has a tool

- A. Nothing kept but the fact a check was made and its outcome, as process history. **(recommended)**
- B. Nothing kept at all.
- C. A short record with the reason.

Why (Coaching & Advice, which owns this): Business Support does not mediate, so the check only decides which step applies. Keeping the fact and its outcome, with no content, is exactly the process history the Management Team may learn on escalation, including that conflict coaching was not the applicable step. Sources: #369, #391

**18. Is the delegated signature limit check one capability the others call, or does each of the three capabilities keep its own?**
Asked 1 time · Journeys: bss:journey/new-product-economics · Would change: where the limit check sits; whether two tool designs lose their check operation

- A. One shared check, called by the others.
- B. Each keeps its own check against the published limit.

Recommendation: same decision as Legal question 1; answer it there. Same decision as where the delegated signature limit is checked and who signs within it. Sources: #275

**19. If Management Team members have TMLUs, is a TMLU record-keeping capability added for the Management Team as in the other three teams?**
Asked 1 time · Journeys: bss:journey/new-product-economics · Would change: a new Management capability taking record, retention, hold and disposal out of member TMLU agreement

- A. Yes, a record-keeping capability like the other teams'. **(recommended)**
- B. No, member TMLU agreement keeps the record.

Why (Team Management, which owns this): The Business Support domain map has decided that each team keeps its own TMLU records, and Governance holds only the originals for termination cases, so the Management Team should have the same record-keeping capability as the other three teams. This applies once TMLUs for Management Team members are ratified, which the question already assumes. Sources: #276

**20. Does the record of which products depend on which AI model sit in the recommendation and adoption register?**
Asked 1 time · Journeys: bss:journey/product-end-economics · Would change: which teams model provider watch tells; inputs of the register's specification

- A. Yes, in the register.
- B. No, each Product Team declares its dependencies to model provider watch.

Recommendation: same decision as AI & Agent Engineering question 1; answer it there. Recording model integrations in the one register, with the teams that adopted them, is the decision in my question 1 (recommended there: yes). Sources: #379

### Parked: policy content
- None.

### Already decided
- None.

## Legal (Business Support Team)
78 input questions become 20 survey questions. The main theme is which checks and advice bind a contract and which stay a service a team asks for.

### Signature and the delegated limit

**1. Where is a contract checked against the delegated signature limit, and who signs within that limit?**
Asked 7 times · Journeys: bss:journey/contract-request-to-signature, mgmt:journey/product-sale-or-spin-off · Would change: owner of the limit check and of signature within the limit; stages 6 and 7; two tool designs may lose their check

- A. One check, in Contract support's signature routing, which the Product Team's routing and outside service contracting call. It reads the limit published in the service catalog. A Contract support role signs within the limit. A sale's terminations and assignments go straight to Management Team signature. **(recommended)**
- B. One check in Contract support, but a Product Team role (Sales & customer contracts, Purchasing & outside services) signs within the limit.
- C. Each team keeps its own check and its own signatory; Business Support's signature routing is removed.

Why: The Legal domain map places signature within delegated limits in Contract support, and the Product Team domain map says Team members do not exercise corporate signature authority. The decision that Governance sets limits and Business Support publishes them answers #133. Whether publication needs an approval (#134) belongs to bss-service-management. Option A needs agreement from pt-go-to-market, pt-finance and mgmt-strategy-governance. Sources: #127, #146, #138, #142, #1161, #133, #134

### Checks before a contract is signed

**2. Which checks must a contract pass before signature, and does every contract pass all of them?**
Asked 7 times · Journeys: bss:journey/contract-request-to-signature, bss:journey/contract-renewal-renegotiation-termination, bss:journey/contract-ending-on-product-retirement-or-sale, bss:journey/contract-template-upkeep · Would change: stages 3 and 6 (a screening or assessment stage); preconditions of signature routing, customer terms negotiation and purchasing

- A. Only legal obligations and Business Support's published security and privacy policies are conditions, applied by contract type. Vendor security applies to vendors only. Sanctions screening follows Compliance's programme. Trade advice is used only where Contract support sees a trade question. Signature routing checks that any required result is on record. **(recommended)**
- B. Every contract passes every check (security, privacy, risk, sanctions, trade) as a condition of signature.
- C. All of them are advice only; the team decides whether to ask.

Why: The context-map rules allow only Management-approved standards, Business Support's security and privacy policies and legal obligations as binding constraints. Sanctions screening is Compliance's programme (decision on trade compliance). Option A needs agreement from bss-data-management-security, bss-procurement-advisory and mgmt-risk-compliance. Sources: #106, #153, #108, #121, #144, #120, #129

**3. Where does a vendor's security assessment sit, and what follows a result of "not met"?**
Asked 4 times · Journeys: bss:journey/contract-request-to-signature · Would change: owner of the assessment; outcome for not met, for a missing requirement and for a changed requirement version

- A. Security policy & risk assesses against versioned requirements and approves; a "not met" goes to it as a risk, and the team chooses an exception, a compensating control or not buying. **(recommended)**
- B. Vendor management advice assesses, using Security policy & risk's requirements; "not met" is advice to the team, which decides.
- C. Security policy & risk assesses, and "not met" stops the purchase unless an exception is granted.

Why (Data Management & Security, which owns this): Security risk assessment sits in Security policy & risk, against versioned requirements. A 'not met' becomes a risk that the owning team handles by a written, time-limited exception, a compensating control or not buying, matching question 11. In this option 'approves' should mean signing off the assessment result, not the purchase. Needs agreement from bss-procurement-advisory. Sources: #122, #123, #124, #125

### Drafting

**4. Is keeping standard contract templates part of Contract support, and may a template with regulatory terms change while the law behind them is unassessed?**
Asked 2 times · Journeys: bss:journey/contract-request-to-signature, bss:journey/contract-template-upkeep · Would change: whether stage 2 exists; precondition of contract drafting; edge between obligation tracking and template maintenance

- A. Yes, templates are part of drafting, and no template is a precondition of drafting. A template carrying regulatory terms is held until the law change is assessed (a requires edge for those templates only). **(recommended)**
- B. Yes, and every template change waits on an assessed obligation view.
- C. No; templates are not an agreed responsibility, and stage 2 is removed.

Why: Drafting customer, partner and vendor contracts sits in Contract support, and a template is a drafting aid. Holding only the affected templates keeps the service from becoming a gate. Sources: #128, #150

**5. Does drafting come before or after negotiation, and how do purchase requirements reach drafting?**
Asked 3 times · Journeys: bss:journey/contract-request-to-signature · Would change: stage order in one of two journeys; whether purchase requirements definition stays at stage 4; a new scenario

- A. Drafting and negotiation alternate. A first draft comes before negotiation and the final draft after it. Purchase requirements reach Contract support only with the team's contract request, and they are not redefined at drafting. **(recommended)**
- B. Drafting comes first, and purchase requirements pass directly from Sourcing & purchasing advice to Contract support.
- C. Negotiation comes first (as in the Product Team's journey "Winning a customer"), and drafting follows the agreed terms.

Why: The team is the customer and owns its purchase and its contract. Advice passing between Business Support domains without the team would bypass it. Sources: #145, #130, #131

### Legal advice: on request or a fixed step

**6. Is Legal's advice (contract obligations, compliant paths, licences, training) always offered on request, or is it ever a fixed step or precondition?**
Asked 6 times · Journeys: bss:journey/contract-ending-on-product-retirement-or-sale, bss:journey/contract-renewal-renegotiation-termination, mgmt:journey/obligation-adoption, bss:journey/open-source-licence-clearance, … · Would change: stage order in four journeys; preconditions and scenarios of contract obligation advice, mandatory change planning and shipped component inventory

- A. Always on request, from a team or from Contract support for its own preparation. Advice feeds the capability that asked; it runs beside renewal advice; it can re-open a team's plan only if the team chooses. Licence and legal obligations bind whether or not advice was asked. Training is required only where the law requires it and Compliance publishes it. **(recommended)**
- B. Advice is a fixed step wherever a Management decision or a published obligation starts the journey (retirement, sale, obligation adoption).
- C. Advice is a precondition before shipping a third-party component and before a team plans a mandatory change.

Why: Business Support enables rather than gates. The obligation is the binding constraint, not Legal's advice about it. Sources: #97, #99, #109, #1048, #206, #305

**7. When a question about what a contract obliges becomes a dispute, does it pass whole to Disputes & claims?**
Asked 2 times · Journeys: bss:journey/contract-ending-on-product-retirement-or-sale, mgmt:journey/lawsuit-defence · Would change: stages of the contract obligation question and two claim journeys; roles at stage 6 of lawsuit defence

- A. Yes. Disputes & claims takes the matter, and Contract support's work continues only as dispute case support. The Regulatory advisor is named at stage 6. **(recommended)**
- B. Contract support keeps advising the team until Disputes & claims formally opens a case.
- C. Contract support and Disputes & claims share the matter.

Why: The decision that the Management Team owns disputes and litigation, with Legal advising and supporting the case, settles the hand-over. Naming a role at stage 6 is a role question, to be confirmed in the Management domain map's open questions. Sources: #98, #876

### Customer renewals and ending contracts

**8. Is advice on a customer contract renewal wanted, and where does it sit?**
Asked 2 times · Journeys: bss:journey/contract-renewal-renegotiation-termination · Would change: capabilities of stage 2; possibly a capability's owner

- A. Yes, in Contract support, by widening contract obligation advice to customer renewals. Renewal and exit advice stays for vendors. **(recommended)**
- B. Yes, by widening Renewal and exit advice (Vendor management advice) to customers.
- C. No advice stage for customer renewals.

Why: Contract support already drafts customer contracts and advises on what a contract obliges. Procurement Advisory's scope is buying, not selling. Needs agreement from bss-procurement-advisory. Sources: #107, #113

**9. Does a customer non-renewal go straight to off-boarding, or is it drafted, signed and recorded as a termination?**
Asked 2 times · Journeys: bss:journey/contract-renewal-renegotiation-termination · Would change: the customer branch's stages and hand-off; a third outcome of Renewal management

- A. A non-renewal is recorded in the customer contract register and goes to off-boarding. A written notice is drafted and signed only where the contract requires one. A renewal not agreed or not signed at stages 4 or 5 returns to Renewal management as a non-renewal. **(recommended)**
- B. Every non-renewal passes stages 3 to 6 as a termination.
- C. Non-renewal leaves at stage 1, and a renewal that fails at stages 4 or 5 ends the journey with no recorded outcome.

Why: A lapse at term usually needs no new contract, so routing every one through drafting and signature would add a gate. The register sits with Sales & customer contracts. Needs agreement from pt-go-to-market. Sources: #114, #115

**10. Which contract decisions may one role take, and which need the team's consensus?**
Asked 4 times · Journeys: bss:journey/contract-renewal-renegotiation-termination, bss:journey/contract-request-to-signature · Would change: preconditions and scenarios of renewal management, team vendor management and customer terms negotiation

The decisions in question are a customer non-renewal, a vendor renewal or exit, an automatic renewal, and a negotiated discount.

- A. The team decides by consensus. A role carries out the decision, and automatic renewals pass without a decision.
- B. The accountable role decides within the team pricing limit, and anything beyond the limit needs consensus.
- C. The accountable role decides everything, and the team is informed.
- E. The team agrees by consensus each plan's prices together with the discount range a role may grant; the accountable role grants a negotiated discount inside that range alone, and anything outside it needs consensus; a price beyond the Management pricing limit goes to Governance as a request; a customer non-renewal needs consensus; automatic renewals pass without a decision; vendor renewals and exits are pt-finance's to decide. **(recommended)**

Why (Go-to-Market, which owns this): This matches survey question 6 (prices and plans agreed by consensus) and lets deals run without a consensus on every discount. B mixes up the team's own consensus with Management's pricing limit, which Governance holds. Whether a discount counts against that limit needs agreement from mgmt-strategy-governance, and the vendor side needs agreement from pt-finance. Sources: #111, #112, #139, #143

**11. Does Contract ending and transfer support also cover a single team vendor's exit?**
Asked 2 times · Journeys: pt:journey/team-vendor-exit · Would change: capability at stage 4; preconditions and scenarios of contract ending and transfer support; an input to data recovery

- A. Yes. The capability is widened to any contract ending a team or the Management Team asks support for. What the vendor contract obliges on data return passes to the capability that recovers the data. **(recommended)**
- B. No. Stage 4 uses contract drafting for the team's notice and data-return terms instead.
- C. No. A team vendor exit has no Legal stage.

Why: Ending contracts is drafting and negotiating work that Contract support already holds. One capability avoids two versions of the same work. Needs agreement from pt-finance. Sources: #1883, #1888

**12. Does product retirement execution carry out the steps or plan and record them, and what shows a retirement is complete?**
Asked 3 times · Journeys: bss:journey/contract-ending-on-product-retirement-or-sale · Would change: retirement execution's outcome and operations; precondition 4; stage 6 of product succession or retirement

- A. It plans and records. Customer success & accounts, DevOps and Pricing & subscriptions do the steps. Data kept under a legal hold or the retention schedule counts as complete, and the Portfolio steward confirms. **(recommended)**
- B. It does the steps itself, and the team confirms by consensus.
- C. It plans and records, and retirement stays open until all held data is deleted.

Why (Product Evolution, which owns this): This matches my question 13. Retirement execution holds the plan and orders the steps, and the domains that own the work carry them out. Data kept under a legal hold or the retention schedule cannot block completion, because that would leave a decided retirement open for years. The Portfolio steward's confirmation needs agreement from mgmt-strategy-governance, and the data side needs agreement from bss-data-management-security. Sources: #100, #101, #103

**13. Does the published customer off-boarding process bind a Product Team, and is it developed again for each ending?**
Asked 2 times · Journeys: bss:journey/subscription-end-data-disposition · Would change: a scenario for departing from the process; what bss.undecided.departure-from-off-boarding-process becomes; stage 1

- A. The data rules, legal holds and contract obligations inside the process bind. The rest is a service the team may depart from, with a recorded reason. At an ending, stage 1 only reads the published process. **(recommended)**
- B. The whole process binds, as the Product Team contract says ("and no other").
- C. The whole process is guidance only.

Why: The context-map rules list legal obligations and Business Support's privacy policies as binding, not a process. The off-boarding decision makes Business Support develop the process and the Product Team carry it out. Sources: #454, #456

### Legal obligations and trade compliance

**14. Is Compliance's obligations register the single source, with Legal's obligation tracking only feeding it?**
Asked 4 times · Journeys: bss:journey/contract-template-upkeep, bss:journey/framework-or-law-change-realignment, bss:journey/legal-obligation-tracking · Would change: whether legal obligation tracking keeps its own record; stage 1 of template upkeep; stage 5 of obligation tracking; the edge to privacy requirements

- A. Yes. Legal watches the law and passes changes to Compliance. Compliance updates the register and declares any mandatory change to teams. Privacy & data protection reads the register. **(recommended)**
- B. Both keep a view, and the register wins when they differ.
- C. Legal tells teams of law changes directly, and Compliance records them afterwards.

Why: The Management domain map has Compliance publish obligations "once for every domain". Its cross-domain contract bars Regulatory & compliance advisory from keeping its own version. Needs agreement from mgmt-risk-compliance and bss-data-management-security. Sources: #148, #177, #149, #205

**15. Does Compliance record a Product Team's trade classification as given, and what must the handed-back classification carry?**
Asked 4 times · Journeys: bss:journey/trade-compliance-advice · Would change: whether a review stage exists in product trade classification; the hand-back scenario; roles at stage 1

- A. Recorded as given, naming the product and the programme version. Any team member's classification question enters advice at stage 1. **(recommended)**
- B. Compliance reviews the classification before holding it.
- C. Recorded as given, and Compliance may later return it with questions.

Why: The trade compliance decision has each Product Team classify its own product, and the context-map rules forbid routine approval gates. Product and version are needed for the record to mean anything. Needs agreement from mgmt-risk-compliance. Sources: #488, #491, #493, #494

### Intellectual property and outside counsel

**16. Where is Durion's IP record kept?**
Asked 2 times · Journeys: pt:journey/existing-product-ontology-build · Would change: owner of the IP record; every recording scenario; realization of ip-recording

- A. One record, kept by Intellectual property support for Product portfolio management, which owns the IP and approves assignments. **(recommended)**
- B. One record, kept in Product portfolio management, with Business Support only preparing entries.
- C. Two records, a working record in Business Support and the approved register in Product portfolio management.

Why: The Legal domain map gives Intellectual property support "recording IP", and the Management decision gives Product portfolio management ownership and approval. One record avoids two versions. Needs agreement from mgmt-strategy-governance. Sources: #1537, #1561

**17. In a capacity shortfall, can outside counsel stand in for the Business Support roles that instruct it and approve its work?**
Asked 1 time · Journeys: bss:journey/capacity-shortfall-response · Would change: whether stage 4 uses outside counsel engagement; the capacity scenario's outcome

- A. No. Outside counsel can take more of the work, but a Business Support role still instructs and approves. Cover for that role is the team's own capacity planning. **(recommended)**
- B. Yes, for a stated period, with approval moved to outside counsel.
- C. Yes, with approval moved to the Management Team for the period.

Why: The decision that legal advice comes from a third-party service keeps instruction and approval with a Business Support role. Moving approval outside would change that decision. Sources: #78

### Routed here, belong to other domains

**18. Is billing and tax-return work done by Durion with a bought product, or handed to the provider, and which subdomain carries out subscription set-up and non-payment stops?**
Asked 8 times · Journeys: bss:journey/contract-ending-on-product-retirement-or-sale, bss:journey/contract-renewal-renegotiation-termination, bss:journey/contract-template-upkeep, bss:journey/dispute-case-support, … · Would change: providers in the graphs; hand-over scenarios; owner of subscription set-up and of the stop

- A. Bought product, run in-house. Subscription set-up and stops sit in Pricing & subscriptions, and tax returns are prepared in-house.
- B. Provider hand-over for billing and tax returns. DevOps's billing integration carries out set-up and stops.
- C. Provider hand-over for billing, with tax returns in-house.
- E. Bought billing service run in-house; Revenue collection sets the stop or resumption and the product's billing integration applies it; Pricing & subscriptions sets up subscriptions; an outside tax firm prepares the returns and a Finance role approves. **(recommended)**

Why (Finance & Investor Relations, which owns this): None of the options matches our questions 5 and 11 together: billing is Durion's own work on a bought service, and tax returns go to an outside firm. Needs agreement from pt-product-development. Sources: #104, #151, #105, #116, #152, #496, #160, #307

**19. Who holds the contract for a vendor every product depends on, a shared component or an AI model provider, and where is it filed?**
Asked 7 times · Journeys: bss:journey/contract-request-to-signature, bss:journey/contract-renewal-renegotiation-termination, bss:journey/dispute-case-support, bss:journey/open-source-licence-clearance · Would change: owner of the purchase and filing; stage 8 of contract request to signature; callers of procurement advice

- A. Procurement holds and files it once, and Governance keeps no copy. Procurement determines "shared" by a published rule. Until a rule exists, the requesting team files the contract. **(recommended)**
- B. Procurement holds it and Governance files the corporate copy, which is the one relied on.
- C. Each Product Team holds its own, and only the billing provider is shared.

Why (Shared Operations, which owns this): Procurement holds shared vendor contracts (Technical domain map), so it should file the one copy everyone relies on; a second Governance copy would create two records that can drift. A published rule for what counts as shared follows question 7 (used by the corporation or more than one team). Sources: #135, #136, #137, #117, #132, #161, #308

**20. Do coaching, people-risk and Management TMLU capabilities keep their own personal records, and may AI send walk invitations unattended?**
Asked 4 times · Journeys: bss:journey/contract-renewal-renegotiation-termination, bss:journey/contract-request-to-signature, bss:journey/trade-compliance-advice · Would change: specification outcomes on what is kept; whether the compile touches personal data; a new Management record capability; the AI-hosting scenario

- A. They keep process facts and aggregates only. A Management TMLU record capability is added if Management Team TMLUs are ratified. AI drafts walk invitations and a person sends them. **(recommended)**
- B. Each keeps its own records. AI may send walk invitations with no person present.

Why (Coaching & Advice, which owns this): Coaching keeps process facts and aggregates only, never coaching content, which matches the wall in the domain map. A person sends walk invitations here to stay consistent with the other teams' answer; if survey question 9 (AI sends for a walk a person set up) is adopted, this part follows it instead. Sources: #118, #119, #147, #495

### Parked: policy content
- What the trade-compliance programme covers: which restrictions, parties and transactions are screened (#489)
- Which product changes call for a new trade classification (#492)

### Already decided
- None in full. Decisions that narrow questions are cited in their "Why" lines: Governance sets limits and Business Support publishes them; Management owns disputes; trade compliance; off-boarding; legal advice by a third-party service; IP owned by Product portfolio management.

## Marketing & Analytics Enablement (Business Support Team)
35 input questions become 20 survey questions; the main theme is what must happen before a shared method is published, and where checks on a team's own marketing sit.

### Checks before a method is published

**1. Must a new marketing or analytics method or template pass its compliance or data-use check before it is published?**
Asked 2 times · Journeys: bss:journey/analytics-method-lifecycle, bss:journey/marketing-method-lifecycle · Would change: stages (check conditions publication) and outcome (unchecked method refused)

- A. Yes: the check must pass first; an unchecked or failed method is not published. **(recommended)**
- B. No: the check is advice; the steward may publish without it.
- C. Only for methods that touch personal data or advertising claims; others may skip it.

Why: The check is on Business Support's own product, not a gate on teams, so it fits "enable, don't gate". Teams rely on the built-in constraints, so they must be checked. Sources: #12, #212

**2. Who confirms the legal and privacy constraints built into a method, template or data-use guidance?**
Asked 2 times · Journeys: bss:journey/analytics-method-lifecycle, bss:journey/marketing-method-lifecycle · Would change: owner of the approval, outcome of the approval scenarios, roles at stage 3

- A. The method steward alone approves.
- B. The method steward approves; the Privacy officer confirms privacy constraints and the Regulatory advisor confirms advertising and consent constraints when new or changed. **(recommended)**
- C. The Privacy officer and the Regulatory advisor approve every method, whatever it contains.

Why: Business Support's privacy policies bind every team, so the role that sets them should confirm what is built in. Routine reuse of confirmed constraints needs no second look. Needs agreement from bss-data-management-security and bss-legal. Sources: #13, #213

### Changes, review and retirement

**3. When a rule built into a published method changes, what happens to the method and to team material made with it?**
Asked 2 times · Journeys: bss:journey/marketing-method-lifecycle · Would change: outcome of compliance-guidance, template-provision, materials and campaign specifications

- A. The method stays published as last approved, with no flag, until the update is approved.
- B. The method stays available but is flagged as carrying a superseded constraint; teams are told; each team re-checks its own material. **(recommended)**
- C. The method is withdrawn until updated, and team material made with it must be withdrawn too.

Why: A flag tells teams without gating them, and their material stays theirs to check. A legal obligation binds the team directly, not through the method. Needs agreement from pt-go-to-market. Sources: #215, #222

**4. May a method library review mark a method for retirement, and what does the service catalog receive?**
Asked 2 times · Journeys: bss:journey/method-library-review, bss:journey/marketing-method-lifecycle · Would change: outcome of the library review scenario; possibly a new capability at review stage 2

- A. Yes: review marks keep, revise or retire; retired methods stay readable, marked retired, for a notice period; the catalog receives all three marks. **(recommended)**
- B. Not yet: review marks only keep or revise; the service level side is narrowed to match.
- C. Yes, and a retired method is removed at once.

Why: A library that cannot shed methods grows stale. A notice period lets teams move off a method without a gate. Sources: #252, #254

**5. Are templates and training handled by their own capabilities in the method lifecycle and the library review?**
Asked 2 times · Journeys: bss:journey/marketing-method-lifecycle, bss:journey/method-library-review · Would change: stages (capabilities at lifecycle stage 5 and review stage 2), template-provision and cross-domain outcomes

- A. Yes: template provision joins lifecycle stage 5; template provision and both training deliveries join review stage 2; the cross-domain rows carry templates. **(recommended)**
- B. No: the method library publishes and reviews templates and training itself.
- C. Templates through the library; training reviewed in its own journey.

Why: The subdomain covers methods, templates and training as distinct offers, and each already has a capability. Using them keeps the stages honest. Sources: #211, #251

### Training

**6. What may be recorded about the people who take marketing or analytics training?**
Asked 1 time · Journeys: bss:journey/management-team-method-support · Would change: outcome of "Training delivered" scenarios; whether the operations touch personal data

- A. Nothing about participants.
- B. A count of participants per team and session, held in the training subdomain. **(recommended)**
- C. Named participants, held in the training subdomain.

Why: A count shows uptake without personal data. Durion records no personnel detail in shared ontologies, and teams track their own members' learning. Sources: #207

**7. Must the method steward approve a training's method content as well as the trainer?**
Asked 1 time · Journeys: bss:journey/management-team-method-support · Would change: approval step and approver of approve-training-release operations

- A. Yes: the Marketing or Analytics methods steward approves method content; the trainer approves delivery. **(recommended)**
- B. No: the trainer alone approves.
- C. Only when the training teaches a new or revised method.

Why: Training must teach the method as published. The steward who approved the method is best placed to confirm it. Sources: #208

### A team's own marketing

**8. How does a Product Team release its own marketing: who approves campaign plans and checks material against advertising and consent rules?**
Asked 3 times · Journeys: bss:journey/marketing-method-lifecycle, pt:journey/marketing-campaign · Would change: owner (who checks material), stages of pt:journey/marketing-campaign, campaign specification outcome

- A. A new Product Team capability checks material, using Business Support's guidance; the Product marketer approves campaigns within an approach the team agreed by consensus. **(recommended)**
- B. Business Support's Marketing compliance guidance checks each team's material before release.
- C. The Product marketer's approval covers the check; each campaign plan is a team consensus decision.

Why: Business Support supplies methods only and enables rather than gates, so the check sits with the team. Needs agreement from pt-go-to-market. Sources: #214, #218, #221

**9. How far do the corporate brand rules and Governance's disclosure gate bind a team's product marketing and Business Support's methods?**
Asked 3 times · Journeys: bss:journey/marketing-method-lifecycle · Would change: stage 4 of the lifecycle, positioning and materials outcomes, brand-rules edge (precedes or requires)

- A. Brand rules are advice unless approved as a standard; product marketing passes no disclosure gate; the edge is precedes. **(recommended)**
- B. Brand rules bind all marketing; product marketing passes the disclosure gate; the edge is requires.
- C. Brand rules bind only use of the corporate brand; disclosure gate applies to statements about the company, not products.

Why: Only Management-approved standards bind teams, and product brands stay with Product Teams. Needs agreement from mgmt-strategy-governance, which owns the corporate brand. Sources: #217, #219, #220

### Analytics and market research

**10. Do reporting standards bind teams after Standards approves them, or are they shared definitions Business Support publishes alone?**
Asked 1 time · Journeys: bss:journey/reporting-standard-lifecycle · Would change: stages (whether a Standards approval stage exists) and whether a reporting standard binds

- A. All go to Standards for approval and then bind every team.
- B. Business Support publishes them as shared definitions teams adopt by choice; only those needed for company-wide reporting go to Standards and bind. **(recommended)**
- C. Business Support publishes them alone, and none binds.

Why: Only approved standards bind teams; most definitions help teams and need no gate. Needs agreement from mgmt-shared-operations. Sources: #423

**11. Which customer and usage data may analytics data preparation use, and may findings name a customer who is a person?**
Asked 1 time · Journeys: bss:journey/analytics-method-lifecycle, pt:journey/analysis-request · Would change: outcome of data preparation and every analysis that uses it

- A. Only aggregated or de-identified data; no named individuals.
- B. Identifiable data when the customer contract and the state or province law allow, under privacy policy. **(recommended)**
- C. Each Product Team decides within its own contracts.

Why (Data Management & Security, which owns this): Privacy policy sets the rule and the default is de-identified data. Identifiable data is allowed only where the customer contract and the law of the relevant state or province allow it, and which states apply is still open. A blanket ban would block legitimate per-customer analysis. Sources: #15

**12. Do the market and competitor research methods serve the Management Team's corporate market intelligence as well as Product Teams?**
Asked 1 time · Journeys: mgmt:journey/corporate-strategy-cycle · Would change: stage 1 of the strategy cycle; a scenario for Management use; a context-map row to Strategy

- A. Yes: they serve both, with a new context-map row to Strategy. **(recommended)**
- B. No: Product Teams only; the capability leaves stage 1 of the strategy cycle.

Why: The domain map says Business Support supplies methods to Product Teams and the Management Team alike. Needs agreement from mgmt-strategy-governance. Sources: #666

### Publishing the method offer in the service catalog

**13. Must service level definition wait for an approved method library review?**
Asked 1 time · Journeys: bss:journey/method-library-review · Would change: service-level-definition outcome (scenario and error); possibly a requires edge

- A. Yes: it requires an approved review; a declined or pending review keeps the last published level. **(recommended)**
- B. No: the service level may be set before the review ends.

Why: A service level promises what the reviewed offer delivers. Keeping the last level avoids a gap for teams. Needs agreement from bss-service-management. Sources: #253

**14. May a service level be published before a service agreement for it is in force?**
Asked 1 time · Journeys: bss:journey/method-library-review, mgmt:journey/service-agreement-lifecycle · Would change: service-level-definition outcome; a stage before review stage 4

- A. Yes: publish now; the agreement follows.
- B. No: only after an agreement is in force.
- C. Yes, marked provisional until an agreement is in force. **(recommended)**

Why (Service Management, which owns this): A service level is Business Support's own promise to teams, so withholding it until the agreement is in force leaves teams with no published level; marking it provisional tells them it may still change. Needs agreement from mgmt-shared-operations, which holds the agreement side. Sources: #255

### Legal help when applying a method

**15. How does a legal question raised in method help reach Legal, who receives the alternatives, and what follows when none is found?**
Asked 3 times · Journeys: bss:journey/method-application-help · Would change: stages (referral at stage 4), contract counterpart, a missing scenario

- A. The method steward refers it to Legal; alternatives go to the team subdomain that asked; with none found, the team decides with Legal's advice on record. **(recommended)**
- B. Service request intake routes it again; alternatives go to Product roadmap & improvement; with none found, it escalates to Governance.
- C. The team raises it with Legal itself; no compliant path means the team stops that path.

Why (Legal, which owns this): Legal advice is a service on request and feeds the capability that asked; the steward who holds the question refers it, and with no compliant path found the team decides with Legal's advice on record, while legal obligations still bind (consistent with Legal survey question 6). Sources: #244, #245, #246

### Questions from other domains

**16. Are Business Support's licence clearance record and the Technical Team's licence record one record or two?**
Asked 1 time · Journeys: bss:journey/analytics-method-lifecycle · Would change: a capability's owner and a specification outcome

- A. One record, held by Business Support's Intellectual property support.
- B. One record, held by the Technical Team.
- C. Two records, with the Technical Team's reading Business Support's clearance. **(recommended)**

Why (Legal, which owns this): They hold different facts: Business Support's clearance records what a licence obliges, the Technical Team's record lists components and their licences. Two records linked by component, with the Technical record reading the clearance, keeps one record per fact. Sources: #17

**17. Are dependency watch findings and vulnerability tracking one notice to the owning team, or two?**
Asked 1 time · Journeys: bss:journey/management-team-method-support · Would change: which capability tells the team; what vulnerability tracking reads

- A. One: vulnerability tracking reads the tooling's findings and sends one notice.
- B. One: the tooling notifies; vulnerability tracking only records.
- C. Two independent notices.

Recommendation: same decision as Data Management & Security question 6; answer it there. One notice or two for dependency watch findings and vulnerability tracking is the decision in question 6. Sources: #210

**18. Do agreed sales targets go to Team budget & P&L directly, or only through revenue expectations from Pricing & subscriptions?**
Asked 1 time · Journeys: bss:journey/method-application-help, pt:journey/commercial-goal-setting · Would change: stage 5 of commercial goal setting; a hand-over scenario

- A. Directly, through a new context-map row.
- B. Only through Pricing & subscriptions' revenue expectations. **(recommended)**

Why (Go-to-Market, which owns this): Sales targets stay inside Go-to-Market, where subdomains may share a model, and Revenue expectation forecasting turns them into one approved message through the existing Pricing & subscriptions to Team budget & P&L row. A second direct row would put two unreconciled revenue figures in the budget. Needs agreement from pt-finance. Sources: #247

**19. Is an outside tax firm used to prepare Durion's tax returns?**
Asked 3 times · Journeys: bss:journey/method-application-help, bss:journey/method-library-review, bss:journey/reporting-standard-lifecycle · Would change: the capability's provider and realization; hand-over scenarios

- A. Yes: a provider hand-over, with in-house review.
- B. No: prepared in-house.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns. Sources: #249, #256, #424

**20. Who holds an AI model provider's account and contract?**
Asked 3 times · Journeys: bss:journey/method-application-help, bss:journey/method-library-review, bss:journey/reporting-standard-lifecycle · Would change: precondition 3 of model integration; whether access or procurement comes first

- A. Each Product Team, with Procurement Advisory's advice.
- B. The Technical Team, for every team.
- C. The Management Team, buying for the corporation.

Recommendation: same decision as Procurement Advisory question 4; answer it there. The same decision as my question 4 (who buys shared components and holds model provider accounts). Sources: #250, #257, #425

### Parked: policy content
- None.

### Already decided
- None.

## People Enablement (Business Support Team)
79 input questions became 20 survey questions; the main themes are how requests, obligations and feedback reach People Enablement, and whether checks on outside partners bind.

### How a screening request arrives and what the service desk records

**1. Does a team's screening request go through Service request intake, and what does the service desk then record about it?**
Asked 9 times · Journeys: bss:journey/candidate-screening-request, bss:journey/new-team-hiring-readiness, bss:journey/people-practice-materials-upkeep, bss:journey/hiring-practice-training, … · Would change: stage 1 of the screening journey; Service request intake and Service usage recording outcomes; a hand-over between service desk and applicant tracking

- A. Straight to Candidate screening support; usage is recorded after delivery, and the service desk holds no candidate data **(recommended)**
- B. Through Service request intake, which only records and routes (its later review never holds a request back); usage recorded at intake
- C. Either route is accepted; usage is recorded at request and again at delivery

Why: The cross-domain contract already reads it as a direct request, and keeping candidate data out of the service desk keeps applicant records with one holder. Intake is never an approval gate for a customer team (CLAUDE.md context-map rules). Needs agreement from `bss-service-management` and `bss-data-management-security`. Sources: #55, #56, #57, #62, #183, #291, #296, #327, #332

### Who holds the applicant record

**2. Does Candidate screening support hold the applicant record during screening, or is it kept in a restricted repository with Records management & retention as its holder?**
Asked 1 time · Journeys: bss:journey/applicant-record-lifecycle · Would change: stage 1 and stage 6 of the applicant-record journey; which capability disposes of a non-hire record

- A. Candidate screening support holds it and carries out Records management & retention's rules, including disposal **(recommended)**
- B. It is a company record kept in a restricted repository; Records management & retention holds and disposes of it
- C. It sits in a restricted repository, but Candidate screening support stays its holder

Why: The recorded decision on retention says the holder of a record carries out the rule. The hiring shape keeps the applicant record from application intake on (5 December 2026), so one holder through screening is simplest. Needs agreement from `bss-data-management-security`. Sources: #19

### How law and privacy changes reach the materials

**3. How does a changed employment obligation reach People-practice training & materials, and must a revision wait for Legal's explanation?**
Asked 3 times · Journeys: bss:journey/framework-or-law-change-realignment · Would change: stages 1 to 3 of the realignment journey; edge types (precedes or requires); a new context-map row

- A. People Enablement reads Compliance's published register directly and asks Regulatory & compliance advisory only when it needs an explanation **(recommended)**
- B. The change goes to Regulatory & compliance advisory, which explains it to People Enablement; revision requires that explanation
- C. It reaches People Enablement only through Talent acquisition's changed hiring procedures

Why: Compliance publishes obligations once, in a form every domain consumes as is, and legal obligations are constraints a team accepts as they are. Explanation stays a service on request, not a gate. Needs agreement from `mgmt-risk-compliance` and `bss-legal`. Sources: #170, #172, #176

**4. When materials are revised, is privacy a check with a result, or does the trainer work from the published privacy requirements with help on request?**
Asked 2 times · Journeys: bss:journey/people-practice-materials-upkeep · Would change: stage 3 and stage 4 order; possibly a new capability and owner; a "does not meet" scenario

- A. The trainer works from the published requirements, asks the Privacy officer when unsure, and checks the release against them at approval; revision may go ahead when none is published **(recommended)**
- B. The Privacy officer checks the revised materials after revision and gives a result before release
- C. Revision waits until a privacy requirement is published

Why: Business Support's privacy policies bind as published, but the subdomain enables rather than gates. A self-check at release keeps work moving while no requirement exists. Needs agreement from `bss-data-management-security`. Sources: #319, #321

### Releasing and telling teams about materials

**5. Does People-practice training & materials own publishing, versioning and marking its releases, and telling teams what changed, with the service catalog only listing the service?**
Asked 4 times · Journeys: bss:journey/people-practice-materials-upkeep, bss:journey/framework-or-law-change-realignment · Would change: stage 5 of both journeys and its owner; guarantees of the materials capabilities; a new scenario for a release resting on a changed obligation

- A. Yes: People Enablement publishes and versions releases, marks a release "under revision" when its obligation changes, and tells teams and screeners; the catalog changes only if the service changes **(recommended)**
- B. As A, but a release on a changed obligation stays current with no mark until the revised one is approved
- C. Service catalog publication publishes and versions the materials
- D. A new capability publishes the materials and gives notice of changes

Why: Each release is already approved in People-practice training & materials, and the catalog lists services, not their content. A visible mark warns teams without withdrawing what they rely on. Needs agreement from `bss-service-management`. Sources: #173, #175, #324, #326

**6. Where does collecting feedback on the people-practice materials from teams and screeners sit?**
Asked 3 times · Journeys: bss:journey/people-practice-materials-upkeep, bss:journey/framework-or-law-change-realignment · Would change: stage 1 of the upkeep journey; scope of Service satisfaction measurement; stage 2 of tech:journey/talent-practice-review

- A. In a new People-practice training & materials capability for feedback on the materials; recruiting partner performance review leaves stage 1; the Technical Team collects its own member feedback **(recommended)**
- B. In Service satisfaction measurement, widened to include screeners
- C. Not a capability; the trainer gathers feedback informally

Why: The feedback concerns the materials' content, which People Enablement owns, and screeners are not customer teams. Partner results measure partners, not materials. Needs agreement from `tech-talent-development` and `bss-service-management`. Sources: #174, #322, #325

### Outside training programmes and providers

**7. Is External training programme sourcing one capability, or split into gap identification, provider search and fit, and adaptation?**
Asked 1 time · Journeys: bss:journey/external-training-programme-adoption · Would change: the journey's stages, the capability list and typed edges

- A. One capability, used at several stages as now
- B. Two: gap identification moves to the feedback and upkeep work, and sourcing keeps search, fit and adaptation **(recommended)**
- C. Three capabilities, as listed

Why: Gaps are found from feedback on materials, so they fit there, and the rest is one continuous piece of work. Typed edges can then show the order. Sources: #162

**8. How does People Enablement review its outside providers, and what happens when a review summary is found wrong?**
Asked 3 times · Journeys: bss:journey/external-training-programme-adoption, bss:journey/people-practice-materials-upkeep · Would change: capabilities and owner of stage 6; Vendor management advice scenarios; a withdraw operation for partner summaries

- A. A training provider review capability mirroring recruiting partner performance review, owned by the people-practice trainer; tracking against measures stays there; a wrong summary is corrected, and recommendations made from it are revisited **(recommended)**
- B. The review sits inside External training programme sourcing; a wrong summary is withdrawn only
- C. Vendor management advice tracks vendors against measures for every team, Business Support included

Why: It matches the existing partner review and keeps advice as advice, as the domain map scopes Procurement Advisory. Correcting rather than only withdrawing keeps the record honest. Needs agreement from `bss-procurement-advisory`. Sources: #165, #167, #323

**9. Who decides to adopt an outside training programme, and how is it bought?**
Asked 3 times · Journeys: bss:journey/external-training-programme-adoption · Would change: the outcome of "A decision not to adopt is recorded"; capabilities and owner of stage 4; who manages the provider

- A. The trainer decides on fit and buys from the Business Support Team budget within its limits; Payables pays; Vendor management advice helps on request **(recommended)**
- B. The Business Support Team decides by consensus before contracting, then buys from its own budget
- C. The Management Team's corporate purchasing buys, and the provider is managed in Procurement

Why: Buying services from outside is allowed within limits, and the team's budget is already agreed by consensus. A consensus per programme adds a gate the budget already covers. Needs agreement from `bss-team-management` and `bss-procurement-advisory`. Sources: #163, #164, #166

### Engaging recruiting partners

**10. Are the privacy impact and vendor security checks conditions of engaging a recruiting partner who will handle candidate data?**
Asked 7 times · Journeys: bss:journey/recruiting-partner-engagement, bss:journey/applicant-record-lifecycle · Would change: stage 3 and 4 edge (precedes or requires); failed-check and re-check scenarios; which capability holds the security check

- A. Yes for every partner handling personal data; a partner who fails is not engaged and another is sought; a changed requirement starts a re-check **(recommended)**
- B. Advice only; the team weighs the result and decides
- C. Run only when the team asks

Why: Business Support's security and privacy policies are constraints a team must accept as they are (CLAUDE.md). Which of the two security capabilities holds the check is for the owners to settle. Needs agreement from `bss-data-management-security` and `bss-procurement-advisory`. Sources: #407, #408, #410, #411, #412, #413, #422

**11. Does sourcing advice for a recruiting partner reach the team through Recruiting partner sourcing, and how are vendors Procurement already holds treated?**
Asked 2 times · Journeys: bss:journey/recruiting-partner-engagement · Would change: whether stage 2 hands back once or twice; a context-map row to Procurement

- A. Through Recruiting partner sourcing, in one hand-back with the fitting partners; a vendor already held is listed, and the team may choose it but need not **(recommended)**
- B. Sourcing & purchasing advice reaches the team directly, beside the partner list
- C. As A, but the team must consider a held vendor before buying elsewhere

Why: The context map already routes partner requirements from Recruiting partner sourcing to Sourcing & purchasing advice. The team decides its own vendors within its limits. Needs agreement from `bss-procurement-advisory`. Sources: #414, #415

**12. How does a team's purchase of a recruiting partner move to payment: who approves the order, may it go to Payables before receipt, and where is the invoice matched?**
Asked 3 times · Journeys: bss:journey/recruiting-partner-engagement · Would change: stage 6; Product purchasing and Purchase submission for payment outcomes

- A. The purchasing coordinator approves within limits; payment on results or signature may pass before receipt; Payables matches the invoice **(recommended)**
- B. Consensus approves the order; receipt confirmed first; the team matches the invoice
- C. The coordinator approves; receipt always confirmed first; Payables matches

Why (Finance, which owns this): Proposal: the team's purchasing role approves an order within the published limits, and only the agreed budget needs consensus (as in question 7). Retained or success fees may fall due at signature or on results, so payment can pass before receipt. Payables pays, so it matches the invoice. The Payables part needs agreement from mgmt-finance-investor-relations. Sources: #416, #417, #418

### Forming and rebuilding teams

**13. What tells Business Support that a team is being established or rebuilt and needs hiring readiness?**
Asked 1 time · Journeys: bss:journey/new-team-hiring-readiness · Would change: stage 1 of the readiness journey

- A. The new or rebuilding team's own request, as a customer **(recommended)**
- B. A message from Product portfolio management (a new context-map row)
- C. Either

Why: Product Teams are customers, and the interface is a service on request. No personal data or Management capability is then needed at stage 1. Sources: #282

**14. When Product portfolio management forms or rebuilds a team, how do the people it chooses reach Talent acquisition, and is the venture decision part of the Management decision record?**
Asked 7 times · Journeys: bss:journey/candidate-screening-request, bss:journey/new-team-hiring-readiness, bss:journey/people-practice-materials-upkeep, mgmt:journey/product-team-rebuild, … · Would change: venture and rebuild stages; whether the portfolio workspace holds personal data; new venture authorization outcome

- A. Named people go to Talent acquisition by a new context-map row; the venture decision is one entry in the Management decision record **(recommended)**
- B. The portfolio states capacity only; people are selected elsewhere; the venture decision is its own record
- C. Named people go by a new row; the venture decision is its own record in the portfolio

Why (Strategy & Governance, which owns this): Proposal, consistent with my questions 12 and 1: Product portfolio management names the first members and hands them to Talent acquisition on a new named hand-over row, so personal data crosses only by that row, and the venture authorization is one entry in the Management decision record. Needs agreement from mgmt-human-resources. Sources: #59, #60, #280, #293, #294, #329, #330

**15. When does a new or rebuilt team take over choosing its members, and does a selection from the Technical Team follow the hiring rules?**
Asked 6 times · Journeys: bss:journey/new-team-hiring-readiness, pt:journey/team-rebuild, pt:journey/technical-team-member-selection, mgmt:journey/product-team-rebuild · Would change: stage 5 of the readiness journey; rebuild and member-selection outcomes; consent and too-few-members scenarios

- A. The portfolio states a test and hands back when met; remaining members consent to further choices; Technical Team selection follows the hiring rules and failed-consensus route **(recommended)**
- B. The team says when it can hire for itself; no consent step; Technical Team selection needs only the member's agreement
- C. Handed back once the first members are formed; a team too small for consensus cannot select

Why (Strategy & Governance, which owns this): Proposal, consistent with my question 12: the portfolio selects in the team's place only until a stated test (enough members to reach consensus) is met, then hands back; members already there consent to further choices, and a Technical Team member joins through the same hiring rules and failed-consensus route as anyone else. Needs agreement from pt-management. Sources: #279, #281, #286, #288, #289, #290

### Questions raised in sourcing that other domains own

**16. Is the work done with a bought service Durion runs, or handed to a third-party provider, for billing, well-being and shared components?**
Asked 5 times · Journeys: bss:journey/applicant-record-lifecycle, bss:journey/recruiting-partner-engagement, bss:journey/hiring-practice-training · Would change: provider values in the graphs; hand-over outcomes; who buys a shared component

- A. Bought services run by Durion (buy, as proposed); shared components bought by the Management Team
- B. Provider hand-over for billing and well-being; Product Teams and Business Support request build-or-buy by a new row
- C. Decide per capability **(recommended)**

Why (Finance & Investor Relations, which owns this): Billing is Durion's own work on a bought service (our question 5); well-being and shared components are for mgmt-human-resources and mgmt-shared-operations, so the answer differs per capability. Sources: #21, #22, #185, #420, #421

**17. How is outside legal counsel used, and where is Durion's IP register kept?**
Asked 6 times · Journeys: bss:journey/framework-or-law-change-realignment, bss:journey/candidate-screening-request, bss:journey/new-team-hiring-readiness, bss:journey/people-practice-materials-upkeep · Would change: legal constraint explanation outcomes and mode; one counsel relationship or two; IP register owner

- A. Counsel explains every request; the advisor approves fit to Durion's terms only; one counsel relationship; the register sits in Intellectual property support **(recommended)**
- B. The advisor explains and calls counsel when needed; approval covers legal correctness too; two relationships; Product portfolio management keeps the register

Why (Legal, which owns this): The decision that legal advice comes from a third-party service means counsel gives the legal answer and a Business Support role instructs and approves fit to Durion only; the register sits in Intellectual property support (Legal survey question 16). One counsel relationship needs agreement from mgmt-risk-compliance. Sources: #58, #169, #171, #182, #292, #328

**18. Are Business Support's privacy requirements part of Compliance's obligations register or a separate publication?**
Asked 4 times · Journeys: bss:journey/candidate-screening-request, bss:journey/new-team-hiring-readiness, bss:journey/people-practice-materials-upkeep · Would change: the owner of the published text; one publication or two

- A. Part of the register, published by Compliance
- B. A separate publication by Privacy & data protection, citing the register **(recommended)**
- C. Separate, with Privacy & data protection translating the law itself

Why (Data Management & Security, which owns this): Privacy requirements sit in Privacy & data protection, and Business Support's privacy policies are a constraint published in their own right. Citing Compliance's register keeps one source for the law without two teams translating it. Needs agreement from mgmt-risk-compliance. Sources: #61, #295, #320, #331

**19. Where do records with personal or team data sit in other domains (mediation suitability, people-risk trends, capability assessments, AI model dependencies, product idea models)?**
Asked 5 times · Journeys: bss:journey/applicant-record-lifecycle, bss:journey/external-training-programme-adoption, bss:journey/hiring-practice-training · Would change: several specification outcomes; whether reports touch personal data; realization of some capabilities

- A. Each in the owning domain's own record, with only aggregates or process history shared **(recommended)**
- B. Personal records in the Management Team's employee record; others in shared registers
- C. Nothing kept beyond what the outcome needs

Why (Coaching & Advice, which owns this): For Coaching & Advice, anything kept of a suitability check stays in its own record and only process history or aggregates leave it. That keeps coaching content out of shared registers and the employee record. Other domains named answer for their own records. Sources: #23, #24, #168, #184, #186

**20. Where are bonus allocations held, and does applying a published pay rate or paying a bonus need a person's approval each time?**
Asked 3 times · Journeys: bss:journey/framework-or-law-change-realignment · Would change: modes and outcomes of pay and reward decisions, bonus payout and bonus structure design

- A. Applied by rule; one check in the pay run; allocations held only in the hand-over
- B. Approved each time; approval in bonus payout; allocations held in the team decision record
- E. Published rates applied by rule with no case approval; the allocation stays in the team's decision record and reaches Payroll & benefits in the hand-over; before money moves, bonus payout checks the recorded decision, payroll status and total, with no person approving each payout (the Management Team's own share after board approval). **(recommended)**

Why (Human Resources, which owns this): Every role has one published rate, so there is nothing case by case to approve (my question 11), and allocations stay with the team while payroll checks the recorded decision (my question 13). Option A puts the allocation only in the hand-over, which leaves the team without its own record. Sources: #179, #180, #181

### Parked: policy content
- Which records count as sensitive enough for a restricted repository (a Records management & retention rule); the applicant-record half is in question 2 (#20)

### Already decided
- None of these input questions is settled by a recorded decision.

## Procurement Advisory (Business Support Team)
23 input questions became 13 survey questions; the main theme is how quote and renewal advice behaves at its edges, and who buys what is shared.

### Quote comparison

**1. What is a like-for-like quote comparison built on, may it be issued before a template is published, and what happens to a quote that does not fit?**
Asked 3 times · Journeys: bss:journey/purchase-advice · Would change: outcome of quote comparison's first scenario; a `requires` edge to purchase requirements definition

- A. The team's purchase requirements are the basis; a short fixed set of elements is compared. A comparison may be issued now, with no template precondition. A quote that does not fit is shown as it is, its gaps flagged, and the team is advised to query the vendor. **(recommended)**
- B. Same basis, but no comparison is issued until a template is published; the request stops with the not-found error.
- C. Requirements are optional; quotes are compared on what they state. A quote that does not fit is left out.

Why: Procurement Advisory enables rather than gates, and the team chooses, so a flagged comparison helps more than a stopped request. Leaving a quote out would hide an option the team owns. Sources: #393, #394, #396

**2. Is a purchase checked against the team's budget and outside-buying limits inside the comparison, and may that guidance be skipped when the limits or the budget do not exist yet?**
Asked 2 times · Journeys: bss:journey/purchase-advice, pt:journey/operating-budget-setting · Would change: order of stages 5 and 6 of purchase advice; whether stage 3 of operating budget setting is optional

- A. Budget and limit guidance stays its own stage after the comparison. When limits or a budget are missing, the guidance is recorded as "not given, values missing" and the journey goes on. **(recommended)**
- B. The comparison itself shows each quote against budget and limits. When values are missing, the journey waits.
- C. Budget and limit guidance stays separate, and the journey waits until the Management Team publishes the limits and the budget exists.

Why: The budget check is the team's own check, not an approval (decision of 5 December 2026), so missing advice must not hold up the team. The Management Team sets the limits and Business Support only publishes them (Decisions from review). Sources: #395, #1699

### Advice that misses its moment

**3. What happens when advice misses its moment: a comparison later found wrong, or renewal advice not ready when the notice date passes?**
Asked 2 times · Journeys: bss:journey/purchase-advice, bss:journey/contract-renewal-renegotiation-termination · Would change: outcome after the effect in quote comparison and renewal and exit advice; a notice to pt:capability/product-purchasing

- A. The team is always told. A wrong comparison is corrected and the team is notified, even after it has ordered. Before a notice date, the team is warned the advice is not ready; unapproved advice is not released. **(recommended)**
- B. The team is told about a wrong comparison only before it orders. Unapproved renewal advice is released at the date, marked unapproved.
- C. Nothing happens; advice that is late or found wrong is only logged.

Why: The team owns its vendors and its orders, so it needs the facts to act, but a human-approved capability should not release advice nobody approved. Sources: #110, #397

### Who buys what is shared

**4. Who buys a component sourced for shared use and holds an AI model provider's account, and do teams reach build-or-buy evaluation and vendor and licence assessment by request?**
Asked 3 times · Journeys: bss:journey/buying-rule-change-propagation, bss:journey/purchase-advice, bss:journey/vendor-dependency-preparation · Would change: owner of the purchase; precondition 3 of model integration; stages of other teams' journeys

- A. The Management Team buys and holds the contract for anything used across teams. A Product Team buys and holds its own model account within its limits. Teams reach the Technical Team's evaluation and assessment by a service request. **(recommended)**
- B. The Technical Team buys and holds shared components and every model provider account.
- C. Each Product Team buys and holds everything it uses, shared or not, within its limits.

Why: The Management Team buys for the corporation and the Technical Team runs nothing (operating model; "Who buys, and who advises?" decision). Needs agreement from mgmt-shared-operations, tech-architecture-standards and pt-product-development. Sources: #52, #399, #503

**5. Does the record of which products depend on which AI model sit in the recommendation and adoption register?**
Asked 1 time · Journeys: bss:journey/vendor-renewal-or-exit-advice · Would change: which teams model provider watch tells; inputs of the register's specification

- A. Yes, the register holds which products use which model.
- B. No, each Product Team keeps its own record and model provider watch asks the teams.
- C. A separate dependency record is kept beside the register.

Recommendation: same decision as AI & Agent Engineering question 1; answer it there. Same decision as my question 1. Keeping adopters in the one register lets model provider watch tell only the teams that use a model. Sources: #508

**6. Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative?**
Asked 1 time · Journeys: bss:journey/vendor-failure-advice · Would change: one capability's owner and record

- A. One record, held by Business Support's Legal domain.
- B. One record, held by the Technical Team's Component sourcing.
- C. Two records with different purposes, each authoritative for its own. **(recommended)**

Why (Legal, which owns this): Legal's licence clearance and the Technical Team's component licence record are different facts, each authoritative for its own; they are linked by component. Needs agreement from tech-architecture-standards. Sources: #507

**7. Is billing operations and refund and credit issuance work Durion does with a bought service, or work handed to the provider?**
Asked 2 times · Journeys: bss:journey/buying-rule-change-propagation, bss:journey/purchase-advice · Would change: provider in the Management graph; specification outcomes (hand-over and hand-back)

- A. Durion does it with a bought service (buy, in-house provider).
- B. It is handed to the provider (provider hand-over).
- C. Split: the provider processes payments; Durion issues refunds and credits.

Recommendation: same decision as Finance & Investor Relations question 5; answer it there. Same decision as how billing and refund work is divided between Durion and the provider. Sources: #51, #398

### Vendors, incidents and data

**8. At stage 4 of vendor dependency preparation, which capability secures exit and data-return terms with a vendor?**
Asked 1 time · Journeys: bss:journey/vendor-dependency-preparation · Would change: stage 4's capabilities; a specification outcome

- A. Renewal and exit advice, with Legal's contract support; data loss recovery support leaves the stage. **(recommended)**
- B. Widen data loss recovery support to cover data-return terms.
- C. Add a new capability for what customer data a vendor holds and who owns it.

Why: Exit terms are vendor management advice, and data loss recovery support covers non-breach loss inside a product (decision on lost or corrupted data). Needs agreement from bss-data-management-security and bss-legal. Sources: #501

**9. Who notifies authorities and affected people of a breach, including one at a team's vendor, and who approves the notice outside a declared emergency?**
Asked 2 times · Journeys: bss:journey/vendor-failure-advice · Would change: breach notification's delivery and approval scenarios; stages 4 and 5 of personal-data breach notification

- A. Privacy & data protection prepares and delivers; Compliance approves through its disclosure gate; the team holding the vendor contract supplies facts.
- B. Compliance delivers and approves as single point of contact; Privacy & data protection prepares.
- C. The vendor notifies under its contract; Durion notifies only where it is responsible.

Recommendation: same decision as Data Management & Security question 7; answer it there. Who approves and delivers breach notices, and how Compliance takes part, is the decision in question 7. The team holding a vendor contract supplies the facts either way. Sources: #504, #505

**10. Should an incident's outcome and the notification decision reach the advice at stages 3 and 4 and the team's decision at stage 6 of vendor failure advice?**
Asked 1 time · Journeys: bss:journey/vendor-failure-advice · Would change: the journey's stages (a hand-over from stage 2); read operations' callers

- A. Yes, a summary of the outcome and the decision passes to stages 3 to 6, without the incident record itself. **(recommended)**
- B. Yes, the roles of stages 3 to 6 may read the full incident record.
- C. No, the advice goes on without them.

Why: Advice on a failing vendor needs the incident's outcome, but personal data in the record need not leave Data Management & Security. Needs agreement from bss-data-management-security. Sources: #506

### Questions for other domains

**11. Is anything kept of a mediation suitability check, and may it be recorded that conflict coaching was not the applicable step?**
Asked 2 times · Journeys: bss:journey/buying-rule-change-propagation, bss:journey/purchase-advice · Would change: outcomes of mediation suitability screening and escalation process history; whether it has a tool

- A. Only that the check happened and its result, as process history. **(recommended)**
- B. Nothing is kept.
- C. The check and its reasons are kept.

Why (Coaching & Advice, which owns this): Same decision as bss-financial-advisory/17. Only that the check happened and its result, as process history, which is all that may be shared on escalation. Sources: #53, #400

**12. Do the contributing subdomains supply people-risk trends in aggregate, or does aggregate people-risk reporting read their records?**
Asked 2 times · Journeys: bss:journey/buying-rule-change-propagation, bss:journey/purchase-advice · Would change: whether the compile step touches personal data; where it is realized

- A. Contributors supply aggregates only. **(recommended)**
- B. The reporting reads their records and aggregates them itself.

Why (Human Resources, which owns this): Organizational well-being passes people-risk signals to enterprise risk as aggregates only and never as individual data, so contributors supply aggregates and the compile step touches no personal data. Needs agreement from bss-data-management-security. Sources: #54, #401

**13. Is an outside tax firm used to prepare tax returns?**
Asked 1 time · Journeys: bss:journey/vendor-dependency-preparation · Would change: the capability's provider and realization; hand-over scenarios

- A. Yes, an outside firm prepares them (provider hand-over).
- B. No, the Management Team prepares them in-house.
- C. In-house preparation, outside firm reviews.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns. Sources: #502

### Parked: policy content

### Already decided

## Service Management (Business Support Team)
15 input questions merge into 9 survey questions. The main themes are how Business Support gets outside help when it lacks capacity, and how the service agreement with the Management Team changes.

### Outside help when Business Support is short of capacity

**1. When Business Support lacks coaching or legal capacity, does it buy outside help itself, from its own budget, through a purchase stage in the shortfall journey?**
Asked 4 times · Journeys: bss:journey/capacity-shortfall-response, bss:journey/outside-counsel-engagement · Would change: a new purchase stage before stage 4; the owner of the purchase; a contract precondition

- A. Yes. Business Support buys from its own team budget, within its limits. A purchase stage (sourcing advice, contract, signature routing) comes before the engagement. Outside coaching covers both missing capacity and missing expertise. **(recommended)**
- B. The coached or advised team buys and pays, as it would for an outside mediator. Business Support only advises.
- C. The Management Team buys through its Procurement, as an activity for the corporation.
- D. Outside coaching covers only missing expertise. A plain capacity shortfall goes straight to reallocation or hiring, so no purchase stage is needed for coaching.

Why: Business Support's own services are its own activity, and every team buys within its limits from its own budget (decision "Who buys, and who advises?"). The service level is Business Support's promise, so the cost of keeping it should not fall on the team served. Needs agreement from `bss-coaching-advice`, `bss-legal` and `bss-procurement-advisory`. Sources: #71, #72, #74, #79

**2. In a shortfall, which role starts an outside engagement, and where does the matter go when the outside provider does not deliver?**
Asked 2 times · Journeys: bss:journey/capacity-shortfall-response · Would change: stage 4 roles and callers; a return path from stage 4 to stage 3; a provider-failure outcome

- A. The owning capability's role (the coach or the legal advisor role) starts it, the work coordinator only coordinates. A failed provider returns the matter to the choice of remedy (stage 3). **(recommended)**
- B. The work coordinator starts every engagement. A failed provider returns the matter to stage 3.
- C. The owning capability's role starts it. A failed provider leads straight on to hiring (stage 5).

Why: Returning to the choice of remedy lets the team weigh another provider, reallocation or hiring again, instead of hiring by default. Who holds each role is not agreed, so park the holder in the Management domain map's open questions. Sources: #75, #77

**3. What may Business Support tell an outside coach, and what may the coach report back?**
Asked 1 time · Journeys: bss:journey/capacity-shortfall-response · Would change: a hand-over and hand-back outcome not yet written

- A. Only the agreed coaching need goes out. Only process history comes back (sessions held, finished or not), never coaching content. **(recommended)**
- B. The need and relevant background go out, with the coached person's consent. Process history comes back.
- C. The outside coach reports to the coached person only. Business Support learns only that the engagement ended.

Why (Coaching & Advice, which owns this): The coached person agrees the need before it goes out, and only process history comes back, as it does for Business Support's own coaching. Background goes to the coach from the person directly, so nothing behind the wall passes through Business Support. Sources: #73

### Service levels

**4. Is reporting on how well Business Support meets its service levels wanted, and where does it sit?**
Asked 1 time · Journeys: bss:journey/capacity-shortfall-response · Would change: the capability's owner; stage 1 of the shortfall journey

- A. Yes, in Service catalog & service levels, beside defining the service levels. **(recommended)**
- B. Yes, in Service usage & demand reporting, beside usage reporting.
- C. No. Drop the capability; the shortfall journey starts from usage and demand reports only.

Why: The domain map gives usage reporting only to Service usage & demand reporting, and the published levels to the catalog. Measuring a promise belongs with the promise, and the shortfall trigger needs it. Sources: #80

### The service agreement with the Management Team

**5. Must a new Business Support service pass its check against the service standards before its agreement is made?**
Asked 1 time · Journeys: bss:journey/new-service-introduction · Would change: stage 5 split into check then agreement; parallel_with becomes precedes

- A. Yes. Check first, then agree, as in the Management lifecycle journey. **(recommended)**
- B. They may run together, but the agreement starts only when no gap is open.
- C. The agreement may be made with a gap open, if the gap has a dated plan to close it.

Why: Standards are a constraint teams accept as they are (CLAUDE.md context-map rules), and matching the Management journey removes a conflict. Needs agreement from `mgmt-shared-operations`. Sources: #277

**6. When the Management Team's agreement owner does not accept a service change or withdrawal Business Support has decided, what happens?**
Asked 2 times · Journeys: bss:journey/service-change-or-retirement · Would change: a stage of the change journey; the outcome of the agreement and withdrawal scenarios

- A. The current agreement stays in force. The disagreement goes to escalation (Governance). A change that would move a responsibility a decision from review assigned goes to the steward first, and nothing is withdrawn before the steward decides. **(recommended)**
- B. Business Support's consensus decision stands. The Management side records it in the agreement.
- C. The Management side may keep the agreement as it is, with no escalation.

Why: CLAUDE.md requires asking the steward before a responsibility moves between teams, and keeping the service running protects the teams that use it. Escalation to Governance follows the route already decided for failed consensus (5 December 2026). Needs agreement from `mgmt-shared-operations` and `mgmt-strategy-governance`. Sources: #450, #452

### Checks shared across teams

**7. Is the test of a contract against the delegated signature limit one capability that others call, or does each of the three capabilities keep its own?**
Asked 1 time · Journeys: bss:journey/capacity-shortfall-response · Would change: where the limit check sits; whether two tool designs lose their check operation

- A. One capability, in Service catalog & service levels, that the others call.
- B. Each keeps its own check, but all read the one limit published in the service catalog. **(recommended)**
- C. One capability, held by the Management Team, which sets the limits.

Why: Each team acts on its own within published limits, and Business Support publishes rather than gates (decision "Who sets the limits…"). One published figure avoids drift without making Business Support a step in every signature. Needs agreement from `mgmt-strategy-governance`, `pt-finance` and `bss-legal`. Sources: #82

**8. When a security advisory affects a product, does the owning team get one finding or two notices?**
Asked 1 time · Journeys: bss:journey/service-change-or-retirement · Would change: which capability tells the owning team

- A. One finding. Vulnerability tracking reads the dependency watch tool's matches and sends the notice.
- B. One finding. The dependency watch tool in the team's pipeline tells the team, and Vulnerability tracking only records it.
- C. Two notices from two places, each matching on its own.

Recommendation: same decision as Data Management & Security question 6; answer it there. This is the same one-notice-or-two decision as question 6. Sources: #453

**9. If Management Team members are given TMLUs, does the Management Team get its own TMLU record-keeping capability, as the other three teams have?**
Asked 1 time · Journeys: bss:journey/capacity-shortfall-response · Would change: a new Management capability; the record and retention outcomes of member TMLU agreement

- A. Yes, mirroring the other teams; member TMLU agreement no longer keeps the record. **(recommended)**
- B. No. Member TMLU agreement keeps the record, since Governance already holds original TMLUs.
- C. Decide only after TMLUs for Management Team members are ratified.

Why (Team Management, which owns this): This is the same decision as bss-financial-advisory/19, so it gets the same answer. Governance's originals are only for termination cases and are not a team's working record, so option B's reason does not hold. Option C only delays a choice the question already makes conditional on ratification. Sources: #83

### Parked: policy content
- The rule or threshold at which a service level counts as slipping (#81)

### Already decided
- None.

## Team Management (Business Support Team)
70 input questions became 20 survey questions; the main theme is which of the team's own steps need its consensus, and how TMLU and budget facts move.

### Hiring the team's own members

**1. Does application intake, with the applicant record, run for every open role from the first application, with screening added only on request?**
Asked 4 times · Journeys: bss:journey/member-hiring · Would change: stages 4 to 8 of the hiring journey; intake's owner

- A. Yes: intake and the applicant record start at the first application for every open role; screening is added only when the team asks **(recommended)**
- B. Intake runs only where screening was asked for; otherwise the hiring team keeps its own record in Membership & hiring
- C. The applicant record starts only at stage 8, when it is closed

Why: The common hiring shape keeps the applicant record from application intake. The domain map gives Candidate screening support filtering "at a team's request" only. Where intake sits needs agreement from `bss-people-enablement`. Sources: #224, #225, #239, #240

**2. Are screening criteria checked against equal-employment rules before screening starts, and which role holds the check?**
Asked 1 time · Journeys: bss:journey/member-hiring · Would change: outcome (a new scenario), possibly an owner

- A. Yes, by the screening role in Candidate screening support, with Legal's advice when unsure **(recommended)**
- B. Yes, by Legal (Regulatory & compliance advisory) for every set of criteria
- C. No separate check; the published hiring practices cover it

Why (People Enablement, which owns this): Proposal: the screener checks a team's criteria against the published hiring practices and US federal equal-employment rules (EEOC) before screening starts, and asks Regulatory & compliance advisory only when unsure. That keeps Legal as a service on request, not a gate on every request. Which state's rules also apply stays open. Needs agreement from `bss-legal`. Sources: #226

**3. At selection for its own hires, does the team interview, may the member who screened take part, and does only the team hand its selected hire over?**
Asked 3 times · Journeys: bss:journey/member-hiring · Would change: stages 5 to 7; member-selection and applicant-record outcomes

- A. The team interviews and selects by consensus, the screener takes part as an ordinary member, and the team alone hands over its selected hire **(recommended)**
- B. As A, but the member who screened stays out of the selection
- C. Stage 5 is skipped for the team's own hires, and Candidate screening support hands the details over from the applicant record

Why: The Product Team pattern names interviewing and selection, and screening stays advisory with reasons recorded, so the choice stays with the whole team. A hand-over by the team alone matches hiring-under-corporate-procedures. Sources: #227, #231, #233

### Who approves inside the team

**4. Where a graph mode reason says "the team approves" or "a member confirms", is that the team's consensus, an accountable role, or any member?**
Asked 8 times · Journeys: bss:journey/member-hiring, bss:journey/new-member-onboarding, bss:journey/team-work-planning-cycle, bss:journey/team-process-improvement, … · Would change: approval scenarios in about eight specifications; consensus added to several stages

- A. Consensus for whatever binds the team (capacity balance, role description, work plan, adopting a process change); a named role drafts, confirms the record's wording and reviews outcomes; recording a consensus and its log entry are one act **(recommended)**
- B. Consensus for every approval, including outcome reviews and what is shown at a walk
- C. The accountable role approves; consensus only where a decision is already recorded

Why: The operating model has teams decide by consensus, without managers. The 5 December 2026 decision allows only one consensus before selection, so a drafted staffing need goes to the team without a separate approval. The Service demand analyst approves the demand view only. Sources: #228, #232, #236, #242, #265, #464, #470, #1256

### Responsibilities and TMLUs

**5. Do a member's first responsibilities and first TMLU each need the team's consensus, allocation first and TMLU second, before recording (transferred members included)?**
Asked 3 times · Journeys: bss:journey/new-member-onboarding, tech:journey/transfer-to-business-support · Would change: stages (consensus stage; stage 4 split; transfer stage 6)

- A. Yes: allocation by consensus, then the TMLU is negotiated and agreed by consensus, then recorded; the same for a transfer **(recommended)**
- B. Allocation by consensus; the TMLU is agreed between the member and the team's TMLU role, without consensus
- C. Neither needs consensus for a new member; only reallocations do

Why: The reallocation journey already has a consensus stage, and the Technical Team's journey has an agreement stage. Commitments only make sense once responsibilities are known. Sources: #262, #263, #2244

**6. If a transferred member and the team do not agree a first TMLU, does the transfer still stand?**
Asked 1 time · Journeys: tech:journey/transfer-to-business-support · Would change: stages 6 and 7 (an exit or a condition)

- A. The transfer stands; the TMLU goes to consensus facilitation and then escalation, and the transfer is reported with the TMLU marked pending **(recommended)**
- B. The transfer is conditional on a recorded first TMLU and is reported only after it
- C. The transfer is reversed and the member returns to the Technical Team

Why: It follows the 5 December 2026 route for failed consensus. Undoing a move once the Technical Team's membership has changed would harm the member. Sources: #2247

**7. Who may raise an unfulfilled TMLU commitment, and must a direct discussion in TMLU review come before renegotiation?**
Asked 4 times · Journeys: bss:journey/unfulfilled-commitment-resolution, bss:journey/team-work-planning-cycle · Would change: stage 1's capability; tmlu-review and tmlu-negotiation outcomes; one edge

- A. Any member, including the member concerned, may raise a commitment missed by its agreed date. The discussion is part of TMLU review, and a held review is required before renegotiation. Progress tracking only shows deviations **(recommended)**
- B. As A, but Progress tracking passes deviations automatically into TMLU review and replanning
- C. Only the accountable role raises it, and renegotiation may start without a review

Why: Peer accountability fits a team without managers. Keeping tracking passive stops a tool from opening a review of a person. Sources: #469, #497, #498, #499

**8. What may work-to-commitment matching read of TMLUs, who receives evidence of delivered work, and what makes a match stand?**
Asked 4 times · Journeys: bss:journey/new-member-onboarding, bss:journey/team-work-planning-cycle · Would change: matching and progress-tracking outcomes; mode; order within stage 5

- A. Work is planned first, then matched. Matching reads commitment facts only (capacity, availability), never TMLU content, and an AI agent may propose. A match stands on the member's acceptance within the plan the team agreed, and evidence goes to the TMLU record keeper **(recommended)**
- B. As A, but a match also needs the Business Support work coordinator's approval, and evidence goes to the work coordinator
- C. Matching reads full TMLU records and is done by a person only

Why: Each team keeps its own TMLU records (decision "Who keeps TMLU records?"), and the proposed fact-only rule keeps TMLU content in Responsibilities & TMLUs. Needs agreement from `bss-data-management-security`. Sources: #264, #266, #270, #471

**9. When no present member can cover a responsibility, or the team is short of capacity, what follows?**
Asked 2 times · Journeys: mgmt:journey/long-absence, bss:journey/capacity-shortfall-response · Would change: one scenario; added edges and stages (staffing need, budget check)

- A. The team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits, after its own budget check in both cases **(recommended)**
- B. Outside help first, with no budget check; a staffing need only if it lasts
- C. The gap is reported as a risk only

Why: Each team manages its own key-person dependency (recorded decision). The 5 December 2026 decision makes a self-managed budget check binding before a vacancy, and outside help should follow the same rule. Sources: #76, #891

### The team's own budget

**10. When spending diverges from the operating budget, what is adjusted, and how?**
Asked 2 times · Journeys: bss:journey/operating-budget-cycle · Would change: stage 5 capabilities; an edge back to Operating budget management

- A. The work plan is adjusted under the team's usual planning approval, and any change to the budget itself needs consensus through Operating budget management. Both are added to stage 5 **(recommended)**
- B. The work plan only; the budget is not reopened during the year
- C. The work coordinator approves any adjustment, including to the budget

Why: The 5 December 2026 decision says the budget, and any change to it, is agreed by the team's consensus. Sources: #309, #312

**11. What does budget-to-actuals hold, and does the agreed budget reach the Management Team's books?**
Asked 4 times · Journeys: bss:journey/operating-budget-cycle, bss:journey/new-member-onboarding, mgmt:journey/profit-share-bonus-payout · Would change: budget-to-actuals and bookkeeping outcomes; stages 4 and 5; a hand-over row

- A. All actuals from the books (payroll cost, supplier, expense and card spend). The agreed budget is sent to the books as a fact the team owns, and profit share stays outside the operating budget **(recommended)**
- B. Expense and card spend only; the team compares on its own, and the budget never reaches the books
- C. As A, but allocated profit share is charged against the operating budget

Why: A comparison that misses payroll and suppliers misleads the team. Profit share comes from company profits under its own subdomain. Needs agreement from `mgmt-finance-investor-relations`. Sources: #268, #310, #311, #1214

**12. Are the team's own purchases and expense claims paid as Product Team spending, or as corporate buying, and who confirms them against its budget?**
Asked 3 times · Journeys: bss:journey/operating-budget-cycle · Would change: stage 3 capabilities; context-map rows; a missing rule-setting owner

- A. Like a Product Team: the team places its orders, confirms claims and cards against its budget, and Payables pays **(recommended)**
- B. Corporate buying: Procurement places orders and Payables pays, with no team confirmation
- C. As A, but expense rules and card limits are set in Governance with the other limits

Why (Finance & Investor Relations, which owns this): Payables pays and reports spend back to each team against its own budget, so Business Support's own buying works like a Product Team's. This moves responsibility between teams, so it needs agreement from bss-team-management and mgmt-shared-operations. Sources: #313, #314, #315

**13. If Management Team members have TMLUs, is a TMLU record-keeping capability added there as in the other three teams?**
Asked 1 time · Journeys: bss:journey/operating-budget-cycle · Would change: a capability's owner; a specification's outcome

- A. Yes, a record-keeping capability like the other teams' **(recommended)**
- B. No, member TMLU agreement keeps the record

Why (Team Management, which owns this): This is the same decision as bss-financial-advisory/19 and bss-service-management/9. Mirroring the other teams keeps the record, retention, hold and disposal out of member TMLU agreement, which is only the act of agreeing. Sources: #318

### Sharing improvements at walks

**14. May a process change that touches confidential coaching work, or shows one member's work, be shown to other teams at a walk?**
Asked 1 time · Journeys: bss:journey/team-process-improvement · Would change: what a walk shows; personal data in it

- A. No. Only the process is shown, with no coaching content and nothing that identifies a member, unless that member agrees **(recommended)**
- B. Yes, inside Durion, as it is
- C. Never shown, even in a form without names

Why: The repository never shares coaching content (decision "What is shared on escalation?") and stores no personal data. Showing the process alone keeps the sharing that walks exist for. Sources: #465

**15. How often are walks held, and may AI send invitations with no person present?**
Asked 2 times · Journeys: bss:journey/team-process-improvement · Would change: the walk's trigger; one scenario

- A. A fixed cadence plus on offer; AI drafts and a person sends
- B. Only when a team offers an improvement; AI may send on its own
- C. A fixed cadence only; AI may send on its own

Recommendation: same decision as Coaching & Advice question 9; answer it there. How a walk starts and whether AI may send invitations alone is survey question 9. A team's offer or request starts a walk, and AI may send invitations for a walk a person set up. Sources: #462, #467

**16. May Business Support coach the Business Support Team and facilitate its TMLUs, and is coaching part of every new member's introduction?**
Asked 2 times · Journeys: bss:journey/new-member-onboarding · Would change: stages 2 and 4 of onboarding; the undecided outcome

- A. Yes, by a member not party to the matter; coaching on request only **(recommended)**
- B. Yes; coaching in every introduction
- C. No; the team uses an outside coach within its limits

Why (Coaching & Advice, which owns this): This matches survey question 6 (a coach not party to the matter, or an outside coach) and question 3 (individual coaching only on the member's own request). Coaching built into every introduction would turn an offer into a requirement. Sources: #259, #260

### Questions owned by other domains

**17. Which teams receive usage reports, who may read them, and do service records hold personal data?**
Asked 3 times · Journeys: bss:journey/capacity-and-staffing-review · Would change: outcomes; callers; context-map rows in three maps

- A. Every team receives its own report, read only by that team and Business Support's planning; the records hold personal data and need review
- B. Product Teams only, readable by every team; no personal data
- C. Every team, readable by every team ("reported transparently")
- E. Every team (all four) receives a usage report, and every report is readable by every team, as the domain map's 'reported transparently' says; the records are counted per team and per service only, with no named individuals, so they hold no personal data (to be confirmed by bss-data-management-security). **(recommended)**

Why (Service Management, which owns this): Transparency and capacity planning need team-level counts, not who asked for what, and keeping individuals out also keeps coaching and personnel content out of the records. Option C has the right readership but says nothing on personal data, which is the third part of the question. Sources: #63, #64, #70

**18. How do a screening request, a person chosen for a new or rebuilt team, and a venture decision reach the hiring and portfolio records?**
Asked 3 times · Journeys: bss:journey/capacity-and-staffing-review · Would change: stages of the hiring, venture and rebuild journeys; a hand-over

- A. Screening requests go straight to Candidate screening support; named people go from the team to Talent acquisition; the venture decision is one record in the Management Team's decision record **(recommended)**
- B. Everything goes through service request intake and the portfolio workspace, with a second venture record

Why (People Enablement, which owns this): Proposal: the screening half matches question 1 of People Enablement's survey (recommended A): requests go straight to Candidate screening support, and the service desk holds no candidate data. The named-people and venture-record halves are the same decision as question 14, which belongs to `mgmt-strategy-governance` (with `mgmt-human-resources`), so A holds only if they agree. Sources: #65, #67, #68

**19. Where two capabilities keep the same register or check (IP record, licence record, privacy requirements, signature-limit check), is there one authoritative one?**
Asked 4 times · Journeys: bss:journey/capacity-and-staffing-review, bss:journey/unfulfilled-commitment-resolution, bss:journey/operating-budget-cycle · Would change: owners; whether duplicate operations go

- A. One each, owned where the rule is set, and the others call it **(recommended)**
- B. Each capability keeps its own

Why (Legal, which owns this): One authoritative register or check per fact, owned where the rule is set, with the others calling it; this matches Legal's answers on the signature-limit check (question 1), the obligations register (14) and the IP record (16). Sources: #66, #69, #317, #500

**20. Who holds and acts on outside accounts a product depends on (an AI model provider's account, a non-payment stop in the billing service)?**
Asked 2 times · Journeys: bss:journey/team-work-planning-cycle, bss:journey/team-process-improvement · Would change: preconditions; owner of carrying out the stop

- A. The Management Team (Procurement; Revenue collection) holds and carries out **(recommended)**
- B. Each Product Team, through its own integration
- C. The Technical Team holds the AI account; Revenue collection carries out the stop

Why (Finance & Investor Relations, which owns this): Revenue collection carries out the non-payment stop (our question 5); who holds the AI model provider's account is for mgmt-shared-operations, and A fits its Procurement scope. Sources: #468, #473

### Parked: policy content
- What resetting emergency (break-glass) access consists of after a use (#269)
- Whether an outside tax firm prepares tax returns (#472)

### Already decided
- Screening and the shortlist hand-over are one capability, decided 4 December 2026 (#223, #243)
- There is no budget confirmation; the team's budget check is self-managed and conditions neither the vacancy nor the hand-over, decided 5 December 2026 (#229, #235, #241, #967)
- A hire that does not fit the budget stops the vacancy; changing the budget first was not chosen, decided 5 December 2026 (#230, #238)
- The team opens its own vacancy by consensus after its budget check, with no Management step, decided 5 December 2026 (#234)
- Failed hiring consensus goes to facilitation, then Governance, and the outcome returns to the team, decided 5 December 2026 (#237)
- The holder of a record carries out a legal hold and cannot refuse it (decision "How far do legal holds reach"; date not recorded) (#267)

## AI & Agent Engineering (Technical Team)
81 input questions became 20 survey questions; the main theme is how released generators and agent tooling are recorded, warned about, approved and validated.

### Register and fault warnings

**1. Does the one register of recommendations and adoptions also hold released MCP generators, agent frameworks, automation tools and model integrations?**
Asked 18 times · Journeys: tech:journey/generator-fault-correction, tech:journey/agent-incident-learning, tech:journey/adopter-fault-notification, mgmt:journey/corporate-continuity-plan, … · Would change: outcome of generator and agent tooling fault notification (who is warned); stage 3 of generator-fault-correction

- A. Yes: every version AI & Agent Engineering releases is entered there, with the teams that adopted it. **(recommended)**
- B. Only agent frameworks and automation tools go there; MCP generator versions are tracked in MCP tool generation itself.
- C. No: each fault warning goes to every Product Team, adopter or not.

Why: The decision of review keeps "one" register for components and packaged innovations; warnings can only reach adopters if released tooling is in it too. Needs agreement from tech-architecture-standards, which holds the register. Sources: #654, #888, #937, #944, #1262, #1318, #1428, #1839, #1847, #1899, #1932, #1960, #1999, #2019, #2060, #2190, #2003, #1931

**2. When a released generator or agent tool has a fault, when does the warning go, and must adopting teams act on it?**
Asked 5 times · Journeys: tech:journey/generator-fault-correction, tech:journey/agent-incident-learning, pt:journey/existing-product-ontology-build · Would change: stage order of generator-fault-correction; outcome of both fault notifications; whether a generator release triggers Product Team regeneration

- A. Warn at once with the risk and a workaround; send the corrected version later. Teams are advised to regenerate, not required to. Incident learning hands confirmed faults to the fault-correction journey. **(recommended)**
- B. Warn only together with the corrected release; every adopting team must regenerate its catalog.
- C. If no fix exists, withdraw the recommendation (Component advisory and withdrawal) instead of warning.

Why: The Technical Team demonstrates rather than polices, and only approved standards bind (decision of review), so a warning advises. One fault path avoids two warning routes. Needs agreement from pt-product-ontology. Sources: #2002, #1568, #2004, #1930, #1929

### MCP tool generation

**3. What checks a generator's permission mapping against Business Support's security policy, does release wait on it, and when is a wrong mapping a security incident?**
Asked 4 times · Journeys: tech:journey/mcp-generator-release, tech:journey/generator-fault-correction, tech:journey/domain-agent-method-release · Would change: stage 3 of mcp-generator-release (capability or removal); stage 2 of generator-fault-correction; precondition 4 of mcp-tool-catalog-generation

- A. An approved standard sets the mapping rules; MCP tool generation tests each version against it before release. A mapping that grants more than permissions.yaml allows is referred to Business Support. **(recommended)**
- B. A new check capability in Technical standards reviews each generator before release.
- C. Business Support's Security policy & risk reviews each generator release.
- D. Remove stage 3; rely on each Product Team's own review.

Why: Business Support's security policies bind as they are (CLAUDE.md), and the standards path is how the Technical Team applies them. A test in the generator's own release avoids a gate. Needs agreement from bss-data-management-security. Sources: #1964, #2056, #2059, #2001

**4. How does MCP tool generation treat incomplete inputs and other-language generators after a change?**
Asked 3 times · Journeys: pt:journey/catalog-first-behavior-change, tech:journey/mcp-specification-change-uptake · Would change: outcome of mcp-tool-catalog-generation and pt mcp-catalog-generation; what generator validation compares; possibly an owner

- A. Leave out an operation lacking documentation or a permissions.yaml entry and report it, without stopping delivery. Validate only MCP generators in other languages; after an MCP specification change, mark them not yet validated. **(recommended)**
- B. Stop the delivery on any missing entry; revalidate other-language generators only when asked.
- C. Report only; validation also covers OpenAPI and permissions generation for other technologies.

Why: Rule 8 (Established) requires the entries, but CI rejection is rule 14 (Proposed), so stopping delivery would upgrade a proposed rule. OpenAPI generation sits with API documentation & contract tooling. Needs agreement from tech-delivery-practices-tooling. Sources: #1487, #2062, #2063

### AI agent requirements and evaluation

**5. Where are AI agent requirements drafted, and what criteria does agent evaluation tooling evaluate against?**
Asked 4 times · Journeys: tech:journey/agent-evaluation-tooling-release, tech:journey/agent-requirements-proposal, pt:journey/ai-model-change · Would change: owner of drafting; stage 1 and 3 of two journeys; precondition 2 and outcome of agent-evaluation-tooling

- A. Drafting sits in Agent requirements drafting; AI agent standards proposal only submits to Standards. The tooling evaluates against criteria the Product Team supplies when it runs it, drawn from its catalog and approved standards. **(recommended)**
- B. Drafting and submission both sit in AI agent standards proposal; criteria are fixed by the Agent methods engineer when the tooling is built.
- C. As A, but proposed (not yet approved) requirements may also serve as criteria, labelled as proposed.

Why: Each Product Team owns and oversees its own agent (decision of review), so its own rules are the criteria. Drafts are not binding until Standards approves. Needs agreement from tech-architecture-standards. Sources: #1914, #1918, #1919, #1420

### Agent action trail

**6. Where does agent action trail tooling end and agent action observability begin, and where does agent activity go?**
Asked 7 times · Journeys: tech:journey/agent-action-trail-tooling-release, tech:journey/domain-agent-method-release, tech:journey/mcp-generator-release, bss:journey/agent-and-service-identity-lifecycle · Would change: owner of the trail reader; stages 3 and 4 of agent-action-trail-tooling-release; stage 5 of the identity journey

- A. Agent action trail tooling builds the trail and its reader; Monitoring tooling provision fits it into the monitoring tooling, offered only after sandbox demonstration and release. Agent activity reaches Security monitoring as Business Support decides. **(recommended)**
- B. Agent action observability is a separate capability in Delivery Practices & Tooling that builds the reader; the trail tooling only records.
- C. Both share one built component, offered on the Observability tooling engineer's approval before the sandbox demonstration.

Why: Automation & agent tooling owns agent tooling; reliability and observability tooling sits with Delivery Practices. Offering before demonstration breaks the lab's demonstrate-first role. Needs agreement from tech-delivery-practices-tooling and bss-data-management-security. Sources: #1962, #2054, #1916, #1915, #1917, #1963, #2055

### Model providers and releases

**7. Who holds an AI model provider's account and contract?**
Asked 3 times · Journeys: tech:journey/model-integration-provision, tech:journey/agent-framework-recommendation · Would change: precondition 3 of model integration; whether the request goes to Identity & access management or Procurement first; owner of the provider relationship

- A. Management Team Procurement holds a shared contract; each team, including the Technical Team for its sandbox, gets its own account under it. **(recommended)**
- B. Each Product Team contracts with the provider itself; the Technical Team holds its own for sandboxes.
- C. The Technical Team holds the account and contract for everyone.

Why: The decision of review says Procurement holds a shared vendor's contract and the Technical Team keeps selecting the vendor. The Technical Team runs nothing in production. Needs agreement from mgmt-shared-operations. Sources: #1921, #2117, #2118

**8. How is the release of AI & Agent Engineering tooling approved, and what happens to an approval when later validation or packaging fails?**
Asked 3 times · Journeys: tech:journey/domain-agent-tooling-release, tech:journey/model-integration-provision · Would change: approval outcome of agent-tooling-from-methods and model integration; a possible stage after stage 5; owner of release approval

- A. The owning capability approves the build; Component maintenance and release approves the release. A failed validation or packaging withdraws the approval. **(recommended)**
- B. The owning capability's approval alone releases; later failures are reported but the approval stands.
- C. Only Component maintenance and release approves; the owning capability does not approve.

Why: The register and maintained component set sit in Reusable frameworks & components, so release belongs there. Tooling that failed validation must not read as approved. Needs agreement from tech-architecture-standards. Sources: #1974, #2119, #1976

### Agent framework recommendation

**9. In recommending an agent framework, must the trial wait for licence checks, and which capability decides, records, demonstrates and supports adoption?**
Asked 7 times · Journeys: tech:journey/agent-framework-recommendation · Would change: edges between stages 2–3 and 3–4; owners of trial findings, recommendation decision, demonstration and adoption help

- A. A sandbox trial may start before the checks, without customer data; recommendation requires the checks. Agent framework evaluation records findings and decides; build-or-buy runs only for bought or built candidates; Adoption support demonstrates and helps. **(recommended)**
- B. Trials wait for every stage 2 check; build-or-buy always runs and the Sourcing analyst decides the recommendation.
- C. As A, but Component adoption support (Reusable frameworks & components) helps adopters, and Agent framework evaluation demonstrates.

Why: Sandboxes are isolated from production (domain map), so early trials risk little; the recommendation is the binding step. The domain map gives Automation & agent tooling the agent frameworks. Needs agreement from tech-experimentation-innovation and tech-architecture-standards. Sources: #1922, #1927, #1924, #1925, #1923, #1926, #1928

### Domain agent methods and their tooling

**10. What must a version of a domain agent method pass before the Agent methods engineer approves it, and against which criteria?**
Asked 3 times · Journeys: tech:journey/domain-agent-method-release · Would change: stage order of approval and trial; a new stage 5 capability; precondition 1 and first scenario of ambiguity-detection

- A. The Ontology methodologist writes the ambiguity criteria first; a version must pass a trial and a test for missed ambiguities in Domain agent methods before approval. **(recommended)**
- B. The method states its own criteria; the trial follows approval and informs the next version.
- C. Testing sits in Ontology quality & validation tooling; each Product Team sets its own criteria.

Why: The graph puts the criteria with the Ontology methodologist, and a missed ambiguity misleads stewards, who decide meaning. Needs agreement from tech-knowledge-engineering. Sources: #1967, #1968, #1969

**11. What path does tooling built from a domain agent method, or from another team's process, follow from selection to adoption?**
Asked 8 times · Journeys: tech:journey/domain-agent-tooling-release, tech:journey/off-boarding-automation-release · Would change: stages 1, 4, 5 and 6 of domain-agent-tooling-release; stage 5 of off-boarding-automation-release; cross-context validation outcome

- A. The full innovation path: a method is selected once two teams use it; validation in two Product Teams; failures return for change; reuse readiness, licence check, component intake, adoption documentation; adopters use Component adoption support. **(recommended)**
- B. A lighter path: validation and packaging only; the tooling is entered in the register, not taken into the component set.
- C. As A, but the off-boarding tools are documented in Automation & agent tooling, not Packaging & dissemination.

Why: One path for every released asset keeps the register and component set complete. RAG source curation is a Product Team ontology step, not adoption help. Needs agreement from tech-experimentation-innovation and pt-product-ontology. Sources: #1973, #1979, #1980, #1977, #1978, #1981, #2146, #1970

### Tools-development sandboxes

**12. What data may a tools-development sandbox hold, what counts as a breach, and what happens to tools under test and kept records?**
Asked 4 times · Journeys: tech:journey/off-boarding-automation-release, tech:journey/agent-tooling-retirement · Would change: outcomes of non-production-isolation and customer-off-boarding-automation-tooling; trigger of sandbox-isolation-breach; retirement scenarios

- A. No customer or personal data unless Business Support's policy allows; holding forbidden data is a breach; tools tested in a breached sandbox are retested; kept records move to a store Records management names before retirement. **(recommended)**
- B. Synthetic data only, with no exception; a breach means only reaching production; records stay in a partly retired sandbox.
- C. Leave data rules to Business Support entirely; no retest after a breach.

Why: Legal holds reach everything Durion holds and the holder carries them out (decision of review). A breach that taints test results must reset approval. Needs agreement from bss-data-management-security and tech-experimentation-innovation. Sources: #2147, #2149, #2148, #1934

### Questions for other domains

**13. Does an outside tax firm prepare Durion Software Solutions' tax returns?**
Asked 2 times · Journeys: tech:journey/agent-framework-recommendation, tech:journey/model-integration-provision · Would change: provider and realization of the filing capability; hand-over scenarios

- A. Yes, a third-party firm prepares them, through a provider hand-over.
- B. No, prepared in-house in Tax & statutory filings.
- C. In-house preparation, outside review before filing.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns. Sources: #1920, #2116

**14. When the shared semantic model registry and the data catalog disagree, which side changes?**
Asked 2 times · Journeys: tech:journey/domain-agent-method-release, tech:journey/mcp-generator-release · Would change: outcome of registry-and-data-catalog-alignment

- A. Only list the difference for both owners.
- B. The data catalog changes to match the registry.
- C. The registry changes to match the data catalog.

Recommendation: same decision as Knowledge Engineering question 5; answer it there. Same decision as registry and data catalog disagreement in my survey; my recommendation there is that only the difference is listed for both owners. Sources: #1965, #2057

**15. Where are a research method pilot's records held?**
Asked 2 times · Journeys: tech:journey/domain-agent-method-release, tech:journey/mcp-generator-release · Would change: owner of the records; retention error; whether piloting joins a research repository

- A. In Practitioner research methods, kept manually.
- B. In the piloting Product Team's research repository.
- C. In a shared research repository the Technical Team provides.

Recommendation: same decision as Knowledge Engineering question 7; answer it there. Same decision as who holds a research method pilot's records; my recommendation is the piloting Product Team, with only de-identified findings kept by the Technical Team. Sources: #1966, #2058

**16. Which Technical Team method applies at stage 2 of catalog error correction?**
Asked 1 time · Journeys: pt:journey/catalog-error-correction · Would change: stages of catalog-error-correction

- A. The rule correctness review method. **(recommended)**
- B. The ontology rule correction method.
- C. Both, review first then correction.

Why (Knowledge Engineering, which owns this): Stage 2 is confirmation against evidence, which is what the rule correctness review method is for; the ontology rule correction method belongs at stage 5, the correction of the entry. Needs agreement from pt-product-ontology. Sources: #1912

**17. Is the Roadmap steward's confirmation enough to start a scope change, or is the team's consensus needed first?**
Asked 1 time · Journeys: tech:journey/agent-action-trail-tooling-release · Would change: outcome of 'A confirmed scope change starts with the model'; possibly stages

- A. The team's consensus is needed first.
- B. The Roadmap steward's confirmation is enough.
- C. Confirmation for small changes, consensus for larger ones.

Recommendation: same decision as Product Evolution question 1; answer it there. This is the Roadmap steward case in my question 1. The recommended answer there is that the steward's confirmation is enough to start work on a scope change, but the team must reach consensus before the change is agreed. Sources: #1913

**18. How does approved help content reach customers?**
Asked 1 time · Journeys: tech:journey/domain-agent-tooling-release · Would change: where approved content is published; its proposed group

- A. Through the customer support desk's help centre.
- B. Inside the product itself.
- C. A separate documentation site per product.
- E. Both the support desk's help centre and in-product help, published from one source. **(recommended)**

Why (Customer Experience, which owns this): Proposal: consistent with the other help content questions; a separate documentation site per product would be a third copy to keep in step. Sources: #1971

**19. May usability session material, which is personal data, be kept in the product research repository?**
Asked 1 time · Journeys: tech:journey/domain-agent-tooling-release · Would change: where session material is kept; its group

- A. Yes, with the team's other research, under access limits.
- B. No, in a store of Product design & UX's own.

Recommendation: same decision as Product Development question 15; answer it there. Same decision as where usability session material is kept (research repository versus a Product design & UX store). Sources: #1972

**20. Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative?**
Asked 1 time · Journeys: tech:journey/off-boarding-automation-release · Would change: a capability's owner; merging two realizations

- A. One record, held by Business Support.
- B. One record, held by the Technical Team's component sourcing.
- C. Two records; Business Support's is authoritative for clearance.

Recommendation: same decision as Procurement Advisory question 6; answer it there. This is word for word my question 6, which I marked as belonging to bss-legal and tech-architecture-standards. Sources: #2145

### Already decided
- AI agent and backup and recovery requirements are proposed by the Technical Team and approved by Management's Standards subdomain (Technical domain map, "Decisions from review"; date not recorded) (#1911)

## Architecture & Standards (Technical Team)
48 input questions merged into 19 survey questions; the main themes are linking architecture decisions to business decisions, the one path for proposed standards, licence and adoption records, and the line between this domain and others.

### Linking architecture decisions to business decisions

**1. What counts as the record of a business decision that an architecture decision may link to?**
Asked 3 times · Journeys: tech:journey/architecture-decision-recording, tech:journey/design-system-release-and-adoption · Would change: outcome of business-decision-traceability (precondition 2, "not found"), and build or manual realization

- A. Any recorded decision with a stable id: a domain map's Decisions from review row, a team decision record, or a DDR. **(recommended)**
- B. Only a Decisions from review row in a domain map.
- C. Only a DDR, which would make DDRs mandatory.
- D. Any reference in free text, checked by hand.

Why: DDRs are a Proposed practice, so requiring them would upgrade a proposed rule without a decision. A stable id is what lets a check in code resolve the link, so a build stays possible. Sources: #1936, #1939, #1959

**2. Does Business decision traceability reach a Product Team's architecture decisions, and may Decision input to standards read them?**
Asked 2 times · Journeys: tech:journey/architecture-decision-recording, tech:journey/technical-standard-proposal · Would change: stage 3 and stage 1 of those journeys, the capability's reach and possibly its owner

- A. Traceability covers only the Technical Team's own decisions. A Product Team may share its records, which then feed Decision input to standards through a new context-map row. **(recommended)**
- B. Traceability links every team's architecture decisions, through a new context-map row from each Product Team.
- C. Only the Technical Team's own decisions, and Decision input to standards never reads a Product Team's records.

Why: A Product Team already links each choice to its business decision (pt:catalog/contract/architecture-and-framework-selection, guarantee 1). The Technical Team demonstrates rather than polices, so sharing is the team's choice. Needs agreement from `pt-product-development`. Sources: #1937, #2231

**3. What happens to an architecture decision that implements no recorded business decision?**
Asked 2 times · Journeys: tech:journey/architecture-decision-recording · Would change: outcome for an unlinkable decision, and whether the edge to Decision input to standards becomes requires

- A. It is recorded, marked "no business decision" with a reason, and may still go to standards marked as unlinked. **(recommended)**
- B. It is returned to the recording team and cannot go to standards until it is linked.
- C. It is left unlinked with no mark, and goes to standards as any other.

Why: Guide 8 step 16 links a decision "where it implements a business decision", so some decisions have none. Returning them would act as a gate, which the context-map rules forbid for routine work. Sources: #1938, #1940

### The path for proposed standards

**4. Do specialised proposals (AI agent requirements, backup and recovery requirements, product ontology guidelines) reach Standards through Technical standards, and where are they decided?**
Asked 4 times · Journeys: mgmt:journey/product-ontology-guideline-approval, mgmt:journey/technical-standard-approval, tech:journey/technical-standard-proposal, … · Would change: stages of the approving and agent-requirements journeys; the owner of submission; two approval capabilities may fold into one

- A. One path: the specialist subdomain drafts the content, Technical standards submits it, and Standards decides it in its one approval capability. **(recommended)**
- B. Each specialist subdomain submits directly to Standards, which keeps a separate approval capability per kind.
- C. Specialists submit directly, but Standards decides every kind in one approval capability.

Why: The decisions on AI governance and on backup and recovery both say "the Technical Team proposes, Standards approves" (Technical and Management domain maps). One submission point keeps one decision point; AI agent standards proposal would then receive a draft, not write it. Needs agreement from `tech-ai-agent-engineering`, `tech-knowledge-engineering` and `mgmt-shared-operations`. Sources: #1154, #1333, #2226, #2229

**5. What does the Technical Team's Standards publication and guidance publish, and what happens to advice when Standards returns a proposal?**
Asked 3 times · Journeys: tech:journey/technical-standard-proposal · Would change: stage 6 (one capability or two), stage 8's inputs, and the outcome of the standards-publication-and-guidance specification

- A. Standards publishes the approved text. The Technical side publishes guidance naming the testable checks, and marks advice for a returned proposal as "returned" with the reason. **(recommended)**
- B. The Technical side publishes the approved text as well as the guidance.
- C. Standards publishes the approved text; guidance does not name the checks, and advice for a returned proposal is left as it is.
- D. As A, but advice for a returned proposal is withdrawn.

Why: Only Standards' approved text binds, so one publisher avoids two versions. The journey promises teams testable checks, and marking returned advice keeps its history visible. Sources: #2230, #2232, #2233

**6. Should journeys whose contracts depend on Technical advice use that advice capability as a stage?**
Asked 2 times · Journeys: mgmt:journey/certification-and-external-audit, pt:journey/feature-delivery · Would change: a new stage between 4 and 5 of the audit journey; a capability added to stage 3 of feature delivery

- A. Yes in both: Standards exception advice becomes a stage before Standards decides, and Accessibility practice guidance joins stage 3. **(recommended)**
- B. Fold them in: the advice is part of stage 5, and accessibility sits in Design method guidance.
- C. Leave both journeys as they are.

Why: It was decided that Standards decides an exception only after the Technical Team's advice (Technical and Management domain maps). Accessibility design's contract already takes its practice from Design systems & UX practices. Needs agreement from `mgmt-shared-operations` and `pt-product-development`. Sources: #578, #1595

### Licences and component intake

**7. Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and when is licence advice recorded and used?**
Asked 6 times · Journeys: tech:journey/build-or-buy-decision, bss:journey/open-source-licence-clearance, pt:journey/product-purchase-to-payment · Would change: stages of both journeys, possibly a capability's owner, and the inputs of two contracts

- A. Two records: Business Support's holds the advice and is authoritative on the licence; the Technical record holds the sourcing decision and points to it. Advice is recorded when it arrives and is an input to build-or-buy and product purchasing. **(recommended)**
- B. One record, kept by Business Support, holding both advice and the team's decision; the Technical capability is removed.
- C. One record, kept by the Technical Team in component sourcing.
- D. Two records as in A, but recording stays at stage 5 after the purchase.

Why: Legal advice sits with Business Support, while the decision sits with the deciding team (build or buy here, purchasing in a Product Team). Recording on receipt matches the capability's triggered mode. Needs agreement from `bss-legal` and `pt-finance`. Sources: #1786, #1946, #1947, #1948, #1949, #1950

**8. What must hold before a sourced component enters the maintained reusable set, and what does a withdrawn build-or-buy outcome do to it?**
Asked 3 times · Journeys: tech:journey/build-or-buy-decision, bss:journey/open-source-licence-clearance · Would change: Component intake's scenarios and inputs, a precedes edge becoming requires, and stage 1 of the licence-clearance journey

- A. Intake requires a licence record and a standing outcome. A withdrawal stops pending intake and starts a review of components already in, without automatic removal. Intake leaves stage 1 of licence clearance. **(recommended)**
- B. The licence record only precedes intake, and a withdrawal does not reach intake.
- C. Intake requires both, and a withdrawal removes the component from the set at once.

Why: Products embed these components, so removing one without review would break adopters. Intake is not a request for licence advice; build-or-buy evaluation makes that request. Sources: #1951, #1952, #1954

### The recommendation and adoption register and component releases

**9. Does the register hold the standard billing integration and products' AI model dependencies, and what makes an adoption count?**
Asked 3 times · Journeys: tech:journey/billing-service-sourcing-and-integration · Would change: whether stage 7 uses the register, the register's scenarios and mode, a possible context-map row, and model provider watch's guarantee 1

- A. Billing is entered marked "required by policy", so the non-binding rule does not apply to it. Adoption counts from each product's shipped-component record. Model dependencies are read from those records by the watch, not kept in the register. **(recommended)**
- B. Billing is kept out of the register; adoption counts on the team's confirmation; model dependencies are kept in the register.
- C. Everything, including model dependencies, goes in the register, and adoption is reported by a Technical Team role.

Why: It was decided that each Product Team records what it ships using Technical tooling, and that there is one register (Technical domain map). Reading those records keeps the deterministic mode without asking teams to report. Needs agreement from `tech-ai-agent-engineering`. Sources: #1941, #1943, #1945

**10. Which capability releases the standard billing integration, and does Component maintenance and release cover tooling that products do not embed?**
Asked 2 times · Journeys: tech:journey/billing-service-sourcing-and-integration, and thirteen journeys of other domains · Would change: stage 5 of the billing journey (one approval or two), and the release stage of those thirteen journeys

- A. The billing integration is released through Component maintenance and release, with one approval. Tooling is released by the domain that builds it. **(recommended)**
- B. Component maintenance and release covers everything the Technical Team maintains, tooling included.
- C. The billing integration releases itself, and Component maintenance and release also covers tooling.

Why: The subdomain covers "shared frameworks and components that products embed" (domain map), and the journey map already excludes pipeline tooling. One release step avoids two approvals by the same role. Needs agreement from `tech-delivery-practices-tooling` and `tech-ai-agent-engineering`. Sources: #1942, #1944

### Reference architectures

**11. Must a reference architecture have an approved observability pattern and a confirmed demonstration before it is published, and who is heard first?**
Asked 2 times · Journeys: tech:journey/reference-architecture-lifecycle · Would change: the third publication scenario, two requires edges, and the approver in observability-pattern-design

- A. Yes, both are required. The Observability tooling engineer is consulted, and the Reference architect approves the pattern. **(recommended)**
- B. The observability pattern is required; the demonstration is optional.
- C. Neither is required.

Why: The subdomain is "proven architectures … including how to observe them", and the Technical Team demonstrates rather than polices. Consulting the tooling engineer keeps the pattern usable with the tooling. Needs agreement from `tech-delivery-practices-tooling`. Sources: #2192, #2194

**12. When a reference architecture is retired, which capability withdraws it and tells adopters, and what happens to its observability pattern?**
Asked 2 times · Journeys: tech:journey/reference-architecture-lifecycle · Would change: stage 6 (which capability fills it), and observability-pattern-design's guarantees

- A. Reference architecture publication withdraws it, tells adopters from the register, and revises or withdraws the pattern; Reliability & observability practices is told. **(recommended)**
- B. A new capability, Reference architecture retirement, does all of this.
- C. Only the architecture is withdrawn; its observability pattern stays as it is.

Why: The register already knows the adopters, so no new capability is needed. A pattern left behind would describe an architecture that is no longer offered. Sources: #2193, #2195

### Replacing a shared vendor

**13. What starts the replacement of a shared component's vendor, and where is a changed recommendation approved?**
Asked 3 times · Journeys: tech:journey/shared-vendor-reselection · Would change: stage 1's outcome, whether the watch triggers or precedes vendor selection, and the watch's specification

- A. The watch covers vendor failure and unmet requirements too; its finding triggers Build-or-buy evaluation, which approves the changed recommendation. Supplier risk and exit planning feeds findings into the watch. **(recommended)**
- B. Supplier risk and exit planning decides; the watch only precedes vendor selection.
- C. The watch covers only vulnerabilities, licence changes and end of support, and approves a changed recommendation itself.

Why: It was decided that the Technical Team keeps selecting the vendor while Procurement holds the contract (Technical domain map). Approving in Build-or-buy evaluation keeps one sourcing decision point. Needs agreement from `mgmt-shared-operations`. Sources: #2210, #2211, #2212

**14. Must a team use the Technical Team's method and tooling for a mandatory change, what shows the change is done, and who is told if the method cannot be ready by the date?**
Asked 4 times · Journeys: tech:journey/shared-vendor-reselection, pt:journey/mandatory-change-implementation, tech:journey/mandatory-change-tooling-supply, mgmt:journey/mandatory-cross-team-change · Would change: outcomes of cross-team-migration-method and the tooling, and stage 3 and stage 5 of those journeys

- A. Teams must make the declared change by the date; method and tooling are offered and bind only if approved as a standard. Evidence is the team's own record, sent to Shared services management, which is also told of a late method. **(recommended)**
- B. Method and tooling bind as part of the declaration; using the tooling is the evidence.
- C. The method binds, the tooling is optional; evidence is a report by the Technical Team.

Why (Experimentation & Innovation, which owns this): Only the change by the date binds; the method and tooling are help unless Standards approves them, as in my question 8 (option A). The team's own record is the evidence because execution stays with the team, and Shared services management, which tracks the change, is told if the method will be late (needs agreement from mgmt-shared-operations and tech-delivery-practices-tooling). Sources: #2213, #2215, #2216, #2217

**15. During a shared vendor switch-over, what gates each product's deployment and the end of the outgoing contract?**
Asked 3 times · Journeys: tech:journey/shared-vendor-reselection · Would change: Release deployment's approver and preconditions, the order of stages 3 and 5, and requires edges before contract ending

- A. The new contract is signed before any switch-over. The old one ends only when every product has switched or has an agreed fallback. Each team approves its release by consensus. **(recommended)**
- B. As A, but a higher-risk release is approved by a role the team delegates.
- C. The old contract may end on its own date, and a product that failed to switch runs on a fallback.

Why (Shared Operations, which owns this): Consistent with question 5: an exit waits until continuity is assured, so the old contract ends only when every product has switched or has an agreed fallback, and the new contract is signed first. Release approval by team consensus is the Product Team default; needs agreement from pt-product-development. Sources: #2204, #2206, #2207

### Questions owned by other domains

**16. Who holds an AI model provider's account and contract?**
Asked 1 time · Journeys: tech:journey/shared-vendor-reselection · Would change: precondition 3 of model integration, and whether access goes first to Identity & access management or Procurement

- A. Procurement for a provider several products share; each Product Team for its own provider, within its limits.
- B. Procurement for every provider.
- C. Each Product Team for every provider.

Recommendation: same decision as Shared Operations question 7; answer it there. Question 7 already covers AI model accounts: Procurement holds it when more than one team uses it, and a single team buys its own within limits (option A here). Sources: #2209

**17. Does an outside tax firm prepare the corporation's tax returns?**
Asked 1 time · Journeys: tech:journey/shared-vendor-reselection · Would change: the provider and realization of tax-return-preparation, and its hand-over scenarios

- A. Yes, an outside firm prepares them and Finance reviews and files.
- B. Yes, an outside firm prepares and files them.
- C. No, Finance prepares them in-house.

Recommendation: same decision as Finance & Investor Relations question 11; answer it there. Same decision as whether an outside tax firm prepares the returns; option A matches our recommendation. Sources: #2208

**18. Which Technical Team method applies at stage 2 of catalog error correction?**
Asked 1 time · Journeys: tech:journey/technical-standard-proposal, pt:journey/catalog-error-correction · Would change: stage 2 of pt:journey/catalog-error-correction

- A. Both: the rule correctness review method, then the ontology rule correction method.
- B. Only the rule correctness review method. **(recommended)**
- C. Only the ontology rule correction method.

Why (Knowledge Engineering, which owns this): Stage 2 is confirmation against evidence, so only the rule correctness review method applies there; the ontology rule correction method applies at stage 5, the correction of the entry. Needs agreement from pt-product-ontology. Sources: #2227

**19. Is the Roadmap steward's confirmation enough to start a scope change, or is the team's consensus needed first?**
Asked 1 time · Journeys: tech:journey/technical-standard-proposal, pt:journey/product-scope-change · Would change: the scenario "A confirmed scope change starts with the model" and possibly the journey's stages

- A. Confirmation starts work on the model; consensus is needed before the change is adopted.
- B. Consensus is needed before any work starts.
- C. Confirmation is enough for the whole change.

Recommendation: same decision as Product Evolution question 1; answer it there. This is the same Roadmap steward case as my question 1. Its option A here matches my recommendation: confirmation starts work on the model, and consensus is needed before the change is adopted. Sources: #2228

### Parked: policy content
- None.

### Already decided
- None fully. The decisions that narrow questions 4, 6, 9, 13 and 16 are cited under those questions.

## Delivery Practices & Tooling (Technical Team)
19 input questions became 14 survey questions; the main theme is how reliability practices and pipeline tooling reach the Product Teams, and where they stop.

### Reliability practices offered to SRE and DevOps

**1. Does the one row "observability practices & tooling" carry every reliability practice (recovery exercises, incident practice, capacity planning), so journeys can use those capabilities?**
Asked 3 times · Journeys: pt:journey/production-environment-establishment, tech:journey/capacity-planning-practice-adoption · Would change: stages 4 and 6 of establishment, stages 1–2 of capacity planning, scope of the reliability-to-SRE contract

- A. Yes: rename the row to "reliability and observability practices & tooling" and use Backup and recovery practice (stage 4) and Incident practice guidance (stage 6) **(recommended)**
- B. No: add a separate row for each practice (recovery, incident, capacity planning) into SRE or DevOps
- C. No: the row stays observability only, and these journeys take no Technical Team practice

Why: The domain map gives the subdomain "reliability practices and monitoring tooling that teams operate themselves", so one wider row matches its scope without new links. Backup and recovery *requirements* still travel the standards path (decision on backup and recovery requirements); this row carries only the practice and tooling. Needs agreement from `pt-product-development`. Sources: #1831, #1835, #1956

**2. Does the runbook practice sit in Reliability practice guidance or in Incident practice guidance?**
Asked 1 time · Journeys: tech:journey/incident-practice-learning, pt:journey/on-call-arrangement · Would change: which capability on-call stage 2 uses, and where a runbook revision goes

- A. Reliability practice guidance, as its graph description already says; Incident practice guidance points to it **(recommended)**
- B. Incident practice guidance, because runbooks are mostly used during incidents
- C. Split: writing runbooks in Reliability practice guidance, using them in an incident in Incident practice guidance

Why: Runbooks are operating procedures used for routine work too, not only incidents, and the graph already places them in Reliability practice guidance. On-call stage 2 would then use Reliability practice guidance. Sources: #2021

**3. Where does a lesson from an incident come in to improve a reliability practice?**
Asked 1 time · Journeys: tech:journey/incident-practice-learning, tech:journey/agent-incident-learning · Would change: stage 3 (and stage 2 of agent-incident-learning), and the intake specification's outcome

- A. Incident practice guidance takes the lesson directly as an input; Product Team innovation intake leaves the journey **(recommended)**
- B. Widen Product Team innovation intake to accept post-incident findings and route them to Reliability & observability practices
- C. Add a new lesson-intake capability in Reliability & observability practices

Why: A lesson about a practice improves that practice; innovation intake is for innovations bound for generalization and validation, and its contract rejects these findings. Option B needs agreement from `tech-experimentation-innovation`. Sources: #2022

### Releasing pipeline tooling

**4. How does a release of pipeline tooling reach the Product Teams, what versioning applies, and which role approves it?**
Asked 2 times · Journeys: tech:journey/pipeline-tooling-development, tech:journey/delivery-tooling-fault-response · Would change: where the release stage sits (3 or 5), the first scenarios' outcome, the approver_role of every command

- A. CI/CD practices & pipeline tooling releases directly on the row "pipeline tooling, CI checks", with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder **(recommended)**
- B. Released directly, approved by the accountable Pipeline tooling engineer alone
- C. Released only after validation beyond one team and packaging in Packaging & dissemination, which approves it

Why: Pipeline tooling is this subdomain's own product, not an innovation from a Product Team, and the fault-response journey already ships corrections directly. A second person's approval guards against one person's error without a gate on teams. Sources: #2174, #2175

**5. Should the contract-change journey check the updated API documentation before deployment?**
Asked 1 time · Journeys: pt:journey/contract-change-implementation · Would change: the journey's stages (a check after stage 4) and the release deployment contract

- A. Yes: add Documentation and permissions checks after the documentation update (stage 4), before deployment **(recommended)**
- B. Yes, but by moving the pipeline ontology check after stage 4 and widening it to cover documentation
- C. No: the documentation is checked only in the next routine delivery

Why: The domain map says CI checks "reject missing or stale documentation and permissions", and today nothing checks the documentation this journey changes. The team runs the check in its own pipeline; needs agreement from `pt-product-development`. Sources: #1508

### Mandatory change by a fixed date

**6. Must a Product Team use the Technical Team's tooling for a mandatory change, and what counts as evidence the change is made?**
Asked 2 times · Journeys: tech:journey/mandatory-change-tooling-supply · Would change: a precondition at stage 5, an output at stage 5, a hand-over at stage 7

- A. Tooling is optional; if used, its check result is accepted evidence, otherwise the team declares the change with its own proof; either goes to Shared services management **(recommended)**
- B. Tooling is mandatory, and its check result is the only evidence, reported automatically
- C. Tooling is optional, and evidence is only the team's declaration

Why: The recorded decision says Management tracks the change and the Technical Team supplies method and tooling; the Technical Team demonstrates rather than polices. What evidence Shared services management accepts needs agreement from `mgmt-shared-operations`. Sources: #2049, #2050

### Agent action trail and observability

**7. Where does Agent action trail tooling end and Agent action observability begin, and does agent activity reach Security monitoring?**
Asked 2 times · Journeys: tech:journey/pipeline-tooling-development, bss:journey/agent-and-service-identity-lifecycle · Would change: which subdomain builds the trail reader, whether one component is shared, stage 5 of the identity journey

- A. Trail tooling records and reads the trail (one built component); observability adds practices, dashboards and alerts on top of it and can export to Security monitoring **(recommended)**
- B. Observability builds its own recorder and reader; trail tooling covers only the review practice
- C. Merge both into one capability in Automation & agent tooling

Why: Recording sits in Automation & agent tooling and observing in production sits with monitoring tooling, as the two graph descriptions already split it. Whether stage 5 of the identity journey uses it, and whether Security monitoring takes agent activity, belongs to `bss-data-management-security`; also needs agreement from `tech-ai-agent-engineering`. Sources: #2169, #2170

### Questions owned by other domains

**8. Does a product's shipped component inventory sit in Product engineering or in DevOps?**
Asked 1 time · Journeys: bss:journey/open-source-licence-clearance · Would change: the subdomain and accountable role of shipped component inventory

- A. Product engineering, as the Product Team graph has it **(recommended)**
- B. DevOps, as the Technical graph's link from component inventory tooling suggests

Why (Product Development, which owns this): The inventory records what the product is built from and ships, so it belongs where the product is built and tested; DevOps uses it in the pipeline but does not own it. The Technical Team supplies the tooling either way. Sources: #306

**9. What counts as the record of a business decision that an architecture decision links to?**
Asked 1 time · Journeys: tech:journey/capacity-planning-practice-adoption · Would change: the business-decision-traceability outcome and whether it is built or manual

- A. A row in a domain map's "Decisions from review" table or another decision log with a stable id
- B. Any document with a stable id in a team's RAG
- C. A free-text reference, checked by a person

Recommendation: same decision as Architecture & Standards question 1; answer it there. The same decision as my question 1. My recommended option there is the same as this question's option A: a decision row or another decision log with a stable id. Sources: #1955

**10. How does approved help content reach customers?**
Asked 1 time · Journeys: tech:journey/mandatory-change-tooling-supply · Would change: where approved content is published, and its application group

- A. Through the customer support desk's help centre
- B. Inside the product
- C. Both, from one source

Recommendation: none yet. Product Development says it belongs to `pt-customer-experience`. Same as question 20 in this domain's survey, which was already routed out: publishing help content to customers sits with customer support and education, not with building the product. Sources: #2052

**11. May usability session material, which is personal data, sit in the product research repository with other research?**
Asked 1 time · Journeys: tech:journey/mandatory-change-tooling-supply · Would change: where session material is kept, and its application group

- A. Yes, in the research repository, under the privacy rules for personal data
- B. No, in a separate store kept by Product design & UX

Recommendation: same decision as Product Development question 15; answer it there. Same decision as where usability session material is kept, under Business Support's privacy policy. Sources: #2053

**12. What does stage 3 of the MCP generator release check, and is the release held until it passes?**
Asked 1 time · Journeys: tech:journey/mcp-generator-release · Would change: the journey's stages and whether the release waits on a permission-mapping check

- A. A permission-mapping check against the security policies, and the release waits for it
- B. The same check, reported but not holding the release
- C. No check at stage 3

Recommendation: same decision as AI & Agent Engineering question 3; answer it there. Stage 3 of mcp-generator-release, and whether release waits on it, is my question 3 (recommended there: a permission-mapping test against an approved standard, with release waiting on it). Sources: #2171

**13. When the shared model registry and the data catalog disagree, which side changes?**
Asked 1 time · Journeys: tech:journey/pipeline-tooling-development · Would change: the outcome of registry and data catalog alignment

- A. Neither: the difference is listed for both stewards
- B. The registry follows the data catalog
- C. The data catalog follows the registry

Recommendation: same decision as Knowledge Engineering question 5; answer it there. Same decision as registry and data catalog disagreement in my survey; my recommendation there is that neither side changes automatically and the difference is listed for both. Sources: #2172

**14. Where are a research method pilot's records held?**
Asked 1 time · Journeys: tech:journey/pipeline-tooling-development · Would change: the records' owner, the retention error, and whether piloting stays manual

- A. In Practitioner research methods' own store
- B. In a shared research repository
- C. With the Product Team whose practitioners took part

Recommendation: same decision as Knowledge Engineering question 7; answer it there. Same decision as who holds a research method pilot's records. Sources: #2173

### Parked: policy content
- None.

### Already decided
- None.

## Experimentation & Innovation (Technical Team)
67 input questions merged into 20 survey questions; the main themes are unattended sandbox upkeep, faults in packaged innovations, and how a migration method and its ontology check are proven.

### Limits for unattended sandbox upkeep

**1. Who sets the limits within which AI keeps up and retires a tools-development sandbox unattended, and where do records still to be kept go when a sandbox is retired?**
Asked 16 times · Journeys: tech:journey/agent-tooling-retirement, mgmt:journey/corporate-continuity-plan, pt:journey/backup-and-recovery-assurance, tech:journey/reference-architecture-lifecycle, … · Would change: outcome of Sandbox upkeep (guarantees 2, 4, 5); its AI-autonomous mode cannot run without limits

- A. The Technical Team agrees the limits by consensus on a proposal from Tools-development sandboxes, and the Sandbox steward reviews afterwards. Records still to be kept move to a Technical Team record store under Records management & retention's rules. **(recommended)**
- B. Business Support's Data Management & Security sets the limits. Records still to be kept are handed to Records management & retention to hold.
- C. No unattended upkeep: the mode becomes AI-led and human-approved. A sandbox holding records still to be kept is not retired until they expire.

Why: The sandboxes are the Technical Team's own and run nothing in production (scope decision "Production operations"; decision "Lab environments"), so the team can set its own limits. The decision "How far do legal holds and the retention schedule reach?" already says whoever holds a record carries out the rules, so the Technical Team keeps the records. Sources: #655, #889, #938, #945, #1263, #1319, #1429, #1840, #1848, #1900, #1933, #1961, #2000, #2020, #2061, #2191

### Reporting adoption back

**2. How does the team where an innovation started learn whether it was generalized and adopted (stage 7 of local innovation sharing)?**
Asked 1 time · Journeys: pt:journey/local-innovation-sharing · Would change: stage 7's capability or name, and the journey's outcome

- A. Innovation adoption reporting also sends the origin team an adoption report, as an agreed message on the existing "innovations discovered locally" link. **(recommended)**
- B. A new capability in Packaging & dissemination reports back to the origin team.
- C. Rename stage 7 to what the register does and drop the outcome that the team learns of adoption.

Why: The lifecycle starts in a Product Team and the operating model wants teams rewarded for sharing, so the origin team should hear back. Extending an existing capability on an existing link avoids a new capability and a new context-map row. Sources: #1626

### Faults after adoption

**3. When a packaged innovation is found faulty after adoption, which capability warns adopters and which corrects or withdraws it, depending on whether it was taken into the maintained reusable set?**
Asked 2 times · Journeys: tech:journey/adopter-fault-notification · Would change: stages 4 and 5 of the journey; outcomes of Adopter fault notification, Component maintenance and release, Component advisory and withdrawal

- A. One owner per item. While it is only a packaged innovation, Packaging & dissemination warns adopters and corrects or withdraws it. Once in the maintained reusable set, Reusable frameworks & components does both. **(recommended)** (needs agreement from `tech-architecture-standards`)
- B. Adopter fault notification always warns; Reusable frameworks & components always corrects or withdraws, and takes in any faulty innovation it does not yet maintain.
- C. Both capabilities warn adopters, each from its own side, and the journey's outcome is narrowed to shared components.

Why: One warning from the place that maintains the item avoids two notices to the same team. It also gives an innovation outside the reusable set an owner who can correct it, which today nothing does. Sources: #1901, #1904

**4. Where does a fault in Technical Team tooling that is not a packaged innovation go, such as delivery, ontology validation or mandatory-change tooling?**
Asked 2 times · Journeys: tech:journey/adopter-fault-notification, tech:journey/mandatory-change-tooling-supply, … · Would change: outcome of Adopter fault notification and of delivery pipeline operation (a tooling-fault scenario); stages of the two tooling-fault journeys

- A. To the subdomain that supplied the tooling, which warns its adopters using the one register. A team's failed change caused by the tooling is reported there as a tooling fault, and help comes through Technology transfer support. **(recommended)** (needs agreement from `tech-delivery-practices-tooling` and `tech-knowledge-engineering`)
- B. Adopter fault notification is widened to cover all Technical Team tooling.
- C. A failed change is returned to the Product Team like any failed change, and the team raises the tooling fault itself through Adoption support.

Why: Packaging & dissemination covers validated innovations; each tooling subdomain knows its own tooling best. The one register (decision "How many registers…") already tells it who adopted what. Sources: #1902, #2051

**5. Does a security-relevant finding from Technical Team tooling or a packaged innovation go once to Business Support's Vulnerability tracking, or do both sides tell the owning team?**
Asked 2 times · Journeys: tech:journey/adopter-fault-notification, tech:journey/technology-scouting-to-experiment · Would change: stage 4 of adopter fault notification (a hand-over); which capability tells the owning team

- A. One finding: the Technical side sends it to Vulnerability tracking, which tells the owning team about security. The Technical side warns adopters about everything else. **(recommended)** (needs agreement from `bss-data-management-security` and `tech-delivery-practices-tooling`)
- B. Two notices: each side tells the owning team, cross-referenced.
- C. The Technical side tells the owning team; Vulnerability tracking only reads the findings.

Why: Security moved to Business Support (scope decision "Security, identity & compliance"), and its policies bind every team. One notice from one place avoids duplicates. Sources: #1903, #2234

### Showing a packaged innovation

**6. Is a packaged innovation that is not an architecture shown through Adoption support alone, and must every demonstration carry a confirmation that it honestly shows the value?**
Asked 2 times · Journeys: tech:journey/innovation-adoption-by-a-team · Would change: stage 1 of the journey; first scenario of Adoption support; whether Adoption support requires Architecture demonstration

- A. Architecture demonstration shows only architectures. Adoption support shows tools and methods, with its own confirmation by Packaging & dissemination that the demonstration is honest. **(recommended)** (needs agreement from `tech-architecture-standards`)
- B. Architecture demonstration shows every packaged innovation, and Adoption support requires its confirmed demonstration.
- C. Both may show any packaged innovation; only Architecture demonstration checks honesty.

Why: The Technical Team demonstrates rather than polices, so every demonstration needs the same honesty check. Keeping each capability to its own subject matches the graph descriptions. Sources: #2028, #2029

### Into the standards path

**7. How does a packaged innovation or a team's request reach a standard proposal, and are binding teams consulted on a draft before submission?**
Asked 3 times · Journeys: tech:journey/innovation-packaging-and-release, tech:journey/technical-standard-proposal, mgmt:journey/standard-retirement · Would change: stage 7 of packaging and release; stages 1 and 4 of the standard proposal; outcome of standards proposal drafting

- A. A packaged innovation goes forward only through the pattern catalog once proven in use. Teams' requests come through one intake in Technical standards, and binding teams comment on a draft without approving it. **(recommended)** (needs agreement from `tech-architecture-standards`)
- B. Packaging & dissemination may draft a standard proposal directly; requests and consultation stay informal.
- C. Packaged innovations never become standards; only Technical standards starts proposals, with no consultation stage.

Why: The operating model lets value drive adoption first, so proof in use should come before a binding standard. A comment period informs without becoming an approval gate, which the context-map rules forbid. Sources: #2040, #2041, #2042

### Mandatory changes and their method

**8. Must a Product Team follow the Technical Team's method for a mandatory change, and must that method pass a trial before it is supplied?**
Asked 3 times · Journeys: tech:journey/mandatory-change-method-supply · Would change: stages 3 to 6 (precedes or requires); outcomes of Technology transfer experiments, Cross-team migration method and feature implementation

- A. Only the change by the date binds; the method is offered. It is supplied only after a trial, and a declined trial means it is revised, not supplied. **(recommended)**
- B. Only the change by the date binds. A method whose trial was declined may still be supplied, marked as declined with the reasons.
- C. The method binds once Standards approves it, and a trial is required first.
- D. Only the change binds, and a trial is optional.

Why: The decision on a mandatory cross-team change keeps execution with the teams and has the Technical Team supply the method. Only approved standards bind teams, so the method is help, and help that failed its trial should not be offered. Sources: #2043, #2045, #2048

### Proving an ontology survives a transfer

**9. What is "without losing its ontology" measured against, what does ontology coverage state, and who runs the check?**
Asked 5 times · Journeys: tech:journey/mandatory-change-method-supply, tech:journey/migration-method-development, tech:journey/product-technology-transfer-support · Would change: outcomes of Technology transfer experiments, Portability pattern capture and coverage measurement; stage 5 roles of transfer support

- A. Against the product's catalog and graph before the transfer: the same concepts, rules and contracts, with their specifications still passing. Coverage states both domain coverage and guide 6 completeness. The Product Team runs the check; the toolsmith supplies tooling and helps on request. **(recommended)** (needs agreement from `tech-knowledge-engineering`)
- B. Against domain coverage only, the Product Team runs it, and the toolsmith supplies tooling only.
- C. Against guide 6 completeness only, and the toolsmith runs and interprets the check.

Why: A transfer keeps the meaning if the catalog's rules and contracts still hold, and passing specifications show that. Product Teams own their ontology and its checks (guide 6), so the Technical Team supplies tooling, not the verdict. Sources: #2046, #2114, #2115, #2186, #2187

**10. What must a portability pattern pass before it enters the pattern catalog?**
Asked 3 times · Journeys: tech:journey/mandatory-change-method-supply, tech:journey/migration-method-development · Would change: a generalization stage before capture; whether ontology measurement gates capture; outcome of capture and catalog curation

- A. It must be generalized beyond one team and used in at least one product. Until the ontology measure is defined, it may be catalogued only marked "ontology check missing". **(recommended)** (needs agreement from `tech-architecture-standards`)
- B. It must be generalized, used in a product, and shown to preserve the ontology; it waits until a measure exists.
- C. A trial in a tools-development sandbox is enough; no generalization stage.

Why: The lifecycle runs generalize, validate, then package, and "proven in use" means use in a product. A marked entry lets teams use a pattern before question 9 is settled without hiding the gap. Sources: #2047, #2112, #2113

### Research partners and the research agenda

**11. Is a university that graduates are hired from a research partner, or a separate kind of party?**
Asked 1 time · Journeys: tech:journey/graduate-intake · Would change: whether stage 4 uses Research partnership coordination; its preconditions and first error

- A. A separate kind of party, handled in Talent Development. Research partnership coordination leaves stage 4 unless a recorded partnership exists. **(recommended)** (needs agreement from `tech-talent-development`)
- B. A research partner: each graduate source is recorded as a research partnership.
- C. Widen Research partnership coordination to any university, partner or not.

Why: The capability covers shared research questions and experiments, not hiring. Feedback to a graduate source belongs with the pipeline that hires graduates. Sources: #2018

**12. How does work enter research outside an agreed agenda: may the researcher start a scouted experiment alone, and what happens when consensus on the agenda fails?**
Asked 2 times · Journeys: tech:journey/research-agenda-cycle, tech:journey/technology-scouting-to-experiment · Would change: a consensus or escalation stage in both journeys; outcomes of Research agenda setting and Team work planning

- A. The agreed agenda reserves a share of capacity for scouted work, which the researcher may use alone. If consensus fails, the previous agenda stands and the matter follows the hiring route: Business Support facilitation, then Governance. **(recommended)** (needs agreement from `tech-team-management`)
- B. Every scouted experiment needs team consensus. A failed agenda means nothing new is planned until consensus is reached.
- C. The researcher decides alone between cycles. A failed agenda goes straight to Governance.

Why: Consensus is the team's rule, but a fixed allowance keeps scouting fast without a gate. The 5 December 2026 escalation route is recorded for hiring only, so reusing it needs a decision. Sources: #2196, #2237

**13. Does a change to the MCP specification start the scouting journey, with its owner named in stage 1?**
Asked 2 times · Journeys: tech:journey/technology-scouting-to-experiment · Would change: stage 1 capabilities and roles

- A. No. MCP specification tracking leaves stage 1; MCP specification change uptake has its own journey. **(recommended)** (needs agreement from `tech-ai-agent-engineering`)
- B. Yes, and the MCP generator maintainer is named in stage 1.

Why: The scouting trigger names vendors, communities and model providers, not a specification body, and a separate journey already covers the change. Sources: #2235, #2236

### Local innovation before it reaches the Technical Team

**14. Must a local innovation be trialled before it is shared, where does a trial run, and does the shared write-up carry the result?**
Asked 3 times · Journeys: tech:journey/innovation-intake-and-experiment, pt:journey/local-innovation-sharing · Would change: stage 1 of intake (requires or precedes); outcomes of local innovation trials, innovation sharing and the cross-domain contract

- A. A trial is optional. When run, it runs in the Product Team's own sandbox, using customer data only as Business Support's privacy rules allow. The write-up carries the result when there is one. **(recommended)** (needs agreement from `pt-product-evolution`)
- B. A trial is required before sharing, in the team's own sandbox, and the write-up always carries the result.
- C. A trial may run on the live product with customer data; the Technical Team's intake expects no result.

Why: The decision "Lab environments" gives Product Teams their own sandboxes for product development, so a trial does not need the Technical Team's sandboxes. Requiring a trial would gate sharing, which the operating model wants to encourage. Sources: #2030, #2031, #2032

### Validating agent tooling

**15. When Cross-context validation tests agent tooling, must it check that the tooling still leaves meaning to human stewards in other teams' contexts?**
Asked 1 time · Journeys: tech:journey/domain-agent-tooling-release · Would change: a scenario and guarantee of Cross-context validation

- A. Yes, as one of the checks it runs beyond the origin context. **(recommended)** (needs agreement from `tech-ai-agent-engineering`)
- B. No; it rests on the Agent methods engineer's approval at stage 3.

Why: Testing beyond the origin is the point of the capability, and guideline rule 5 applies in every context. A second, independent check costs little. Sources: #1975

### Questions owned by other domains

**16. Where does Agent action trail tooling end and Agent action observability begin, does agent activity reach Security monitoring, and does MCP generator release wait on a permission-mapping check?**
Asked 6 times · Journeys: tech:journey/innovation-adoption-by-a-team, tech:journey/innovation-packaging-and-release, … · Would change: owner of the trail reader; stage 5 of bss:journey/agent-and-service-identity-lifecycle; stage 3 of mcp-generator-release

- A. One trail component built in Automation & agent tooling, read by observability; agent activity goes to Security monitoring; generator release waits on the check. **(recommended)**
- B. Separate components; no security feed; the check is advisory.
- C. One component; security feed only on request; release waits on the check.

Why (AI & Agent Engineering, which owns this): Matches my questions 6 and 3. One trail component is built in Automation & agent tooling and read by observability. Agent activity goes to Security monitoring as Business Support decides, and generator release waits on the check. Needs agreement from bss-data-management-security and tech-delivery-practices-tooling. Sources: #2023, #2024, #2025, #2035, #2036, #2037

**17. When the shared model registry and the data catalog disagree, which side changes?**
Asked 2 times · Journeys: tech:journey/innovation-adoption-by-a-team, tech:journey/innovation-packaging-and-release · Would change: outcome of registry and data catalog alignment

- A. The disagreement is only listed and sent to the team that built the model.
- B. The data catalog follows the registry.
- C. The registry follows the data catalog.

Recommendation: same decision as Knowledge Engineering question 5; answer it there. Same decision as registry and data catalog disagreement in my survey; listing the difference and telling the model's governing team is my recommendation there. Sources: #2026, #2038

**18. Where are research records kept: a research method pilot's records, and usability session material that is personal data?**
Asked 5 times · Journeys: tech:journey/innovation-adoption-by-a-team, tech:journey/migration-method-development, tech:journey/product-technology-transfer-support, … · Would change: owner of pilot records; retention error; where session material is kept

- A. Each in the owning subdomain's own store, under Records management & retention's rules. **(recommended)**
- B. Both in one product research repository, with personal data access-limited.
- C. Pilot records in a shared repository; session material in Product design & UX's own store.

Why (Knowledge Engineering, which owns this): Pilot records are held by the Product Team whose research ran the pilot (my question 7) and session material by its own owner, each under Records management & retention's rules; a shared Technical Team repository would make the lab a holder of personal data. The usability-session part needs agreement from pt-product-development and bss-data-management-security. Sources: #2027, #2034, #2039, #2111, #2185

**19. Do customer-facing hand-overs run through the Product Team's own channels or central ones: approved help content, and a non-payment stop and resumption?**
Asked 4 times · Journeys: tech:journey/innovation-intake-and-experiment, tech:journey/migration-method-development, tech:journey/technical-service-offering-cycle, … · Would change: where help content is published; which subdomain carries out the stop in the product

- A. Through the Product Team: its support desk's help centre, and its DevOps through the billing integration.
- B. Through central services: a shared help centre, and Revenue collection in the billing service.
- C. Help content through the Product Team; the stop through Revenue collection. **(recommended)**

Why (Customer Experience, which owns this): Help content is published through the Product Team's own Customer onboarding & education. The non-payment stop is already decided: Revenue collection & billing operations does all of it (Product Team domain map, Decisions from review). Sources: #2033, #2110, #2184, #2225

**20. Must a person act before AI output takes effect, for an entry in the Technical Team's decision record and for kaizen and gemba walk invitations?**
Asked 2 times · Journeys: tech:journey/research-agenda-cycle, tech:journey/technical-service-offering-cycle · Would change: mode and approval moment of the decision record; whether walk invitations are held for a person

- A. Yes for both: AI drafts, a person confirms or sends.
- B. The decision record needs confirmation first; invitations may go unattended. **(recommended)**
- C. Both stand at once, with review afterwards.

Why (Team Management, which owns this): An entry in the team's decision record states what the team agreed, so a person confirms it before it stands; an invitation to a walk commits nobody and can go unattended. The invitations side needs agreement from bss-coaching-advice, which organizes the walks. Sources: #2197, #2224

### Parked: policy content
- None.

### Already decided
- None.

## Knowledge Engineering (Technical Team)
44 input questions became 16 survey questions; the main theme is whether ontology methods, checks and safeguards bind Product Teams or are offered to them.

### Binding or offered

**1. Do the practitioner research safeguards bind a Product Team's research, or are they offered for adoption?**
Asked 1 time · Journeys: bss:journey/privacy-requirements-lifecycle · Would change: outcome of practitioner-research-safeguards; edge requires or parallel_with

- A. Offered for adoption; they bind only the parts that Standards approves or that carry Business Support's privacy policy. **(recommended)**
- B. Binding on every Product Team as written by the Technical Team.
- C. Offered only, with no binding part.

Why: The Technical Team demonstrates rather than polices; only Standards-approved standards and Business Support's security and privacy policies bind as they are (domain map, decision on technical standards). Sources: #374

**2. Does a failed packaged ontology check or a stale catalog entry stop a team's pipeline or release, and is it a non-conformance?**
Asked 3 times · Journeys: tech:journey/ontology-quality-tool-release, mgmt:journey/standard-non-conformance, pt:journey/pre-release-ontology-check · Would change: outcomes of pipeline-ontology-checks, ontology-check-integration, ontology-freshness-measurement; stages of standard-non-conformance

- A. One answer for both: a finding the team weighs, and the team sets whether it blocks its own pipeline. It is a non-conformance only where an approved standard requires the check. **(recommended)**
- B. Both always stop the release.
- C. Two answers: a failed consistency check stops the release; a stale entry is only a finding.

Why: Each Product Team stays accountable for its own ontology, and only approved standards bind. Pipeline ontology checks leave stage 1 of standard-non-conformance until a standard names them. Needs agreement from `pt-product-ontology`. Sources: #2163, #2165, #1289

### How quality tooling reaches teams

**3. On which context-map row does ontology quality tooling reach a Product Team, and are the direct offer and the packaged pipeline steps both intended?**
Asked 2 times · Journeys: tech:journey/ontology-quality-tool-release, tech:journey/pipeline-ontology-check-integration · Would change: receiving subdomain and roles of stage 5; whether stage 5 can follow stage 3

- A. Both routes. The tools go on 'ontology validation tooling' to Catalog stewardship & change control. The packaged pipeline steps go on 'pipeline tooling, CI checks' to DevOps. **(recommended)**
- B. Only packaged steps, on 'pipeline tooling, CI checks'; the direct offer is dropped.
- C. Everything on 'ontology validation tooling', including the pipeline steps.

Why: The tool's meaning belongs to the team's catalog stewardship, while running steps in a pipeline belongs to DevOps. Each route carries its own message. Needs agreement from `tech-delivery-practices-tooling`. Sources: #2162, #2164

**4. Is ontology quality tooling recorded in the Technical Team's one register, and what shows that a team adopted it?**
Asked 2 times · Journeys: tech:journey/ontology-quality-tool-release · Would change: stage 6 of the journey; Given of the adoption scenario

- A. Yes, as a component in the one register. Adoption is shown by the team's own dependency record; no team is asked to report. **(recommended)**
- B. Yes, and adoption is shown by the team's confirmation from Product engineering.
- C. No; the register and adoption reporting drop out of this journey.

Why: The one register covers components and packaged innovations; only shared semantic models are kept apart (domain map decision on registers). A team's own dependency record avoids policing. Needs agreement from `tech-architecture-standards` and `tech-experimentation-innovation`. Sources: #2166, #2167

### Shared semantic model registry

**5. When the shared model registry and the data catalog disagree, including when a data asset is retired, what happens?**
Asked 5 times · Journeys: tech:journey/new-product-ontology-start, tech:journey/ontology-method-development, tech:journey/ontology-quality-tool-release, bss:journey/business-data-asset-onboarding, … · Would change: outcome of registry-and-data-catalog-alignment; stage 7 of business-data-asset-onboarding

- A. Neither side is changed automatically. A comparison lists the difference, a retirement triggers that comparison, and the model's governing team is told. **(recommended)**
- B. The registry follows the data catalog.
- C. The data catalog follows the registry.

Why: The team that built a model governs it; the Technical Team only keeps the registry (domain map decision on shared models). Business Support's data catalog has its own owner. Needs agreement from `bss-data-management-security`. Sources: #2142, #2153, #2160, #2179, #50

**6. Is a Product Team's decision not to adopt a registered model recorded in the registry?**
Asked 1 time · Journeys: tech:journey/shared-model-reuse · Would change: outcome of Model adoption record; possibly stage 5

- A. Recorded only when the team chooses to share it, with its reason. **(recommended)**
- B. Always recorded.
- C. Never recorded; the registry holds adoptions only.

Why: A voluntary record helps the governing team improve the model without making non-adoption something to report. Sources: #2202

### Practitioner research methods

**7. Who holds a research method pilot's records (recordings, transcripts, consent)?**
Asked 5 times · Journeys: tech:journey/new-product-ontology-start, tech:journey/ontology-method-development, tech:journey/ontology-quality-tool-release, tech:journey/practitioner-research-method-release · Would change: owner of the records; retention outcome; stage 4 roles

- A. The pilot runs inside a willing Product Team's research, and that team holds the records. The Technical Team keeps only de-identified findings about the method. **(recommended)**
- B. The Technical Team holds pilot records in Practitioner research methods.
- C. Records go to a shared research repository.

Why: This follows guide 4 (policy point 7) and the Technical glossary's 'Research records'. Records management's rule that whoever holds a record carries out retention then applies to the team. Sources: #2143, #2154, #2161, #2180, #2181

**8. Must a new interview or observation method be piloted before it is offered, and what decides that it passed?**
Asked 2 times · Journeys: tech:journey/practitioner-research-method-release · Would change: whether stage 4 is mandatory; pass or revise outcome of the pilot

- A. A pilot is required. It is judged against success criteria written before it starts, and the methodologist records the judgement. **(recommended)**
- B. A pilot is required, and the methodologist's judgement alone decides.
- C. A pilot is optional; the methodologist decides whether one is needed.

Why: Adoption is driven by demonstrated value, and a pilot against stated criteria is that demonstration. The piloting contract already puts the pilot before the offer. Sources: #2183, #2182

**9. May a Product Team's ontology quality results and its experience with the methods feed the Technical Team's practice assessment?**
Asked 1 time · Journeys: tech:journey/ontology-method-development, tech:journey/ontology-practice-assessment · Would change: outcome of the assessment; stage 1 of ontology-practice-assessment

- A. Yes, only when the team chooses to share them, on the 'ontology validation tooling' row. **(recommended)**
- B. Yes, always, as part of using the tooling.
- C. No; assessment rests on the Technical Team's own trials only.

Why: Each Product Team owns its ontology and its results; sharing by consent keeps the Technical Team a lab, not an auditor. Needs agreement from `pt-product-ontology`. Sources: #2156

### Method boundaries and journey stages

**10. Where does ADR practice sit: in Architecture decision practice (ADRs), in Specification & contract methods, or split?**
Asked 2 times · Journeys: pt:journey/existing-product-ontology-build, tech:journey/specification-method-release, tech:journey/architecture-decision-recording · Would change: owner of adr-and-ddr-practice and adr-method-and-templates; stage roles

- A. Split: ADRs in Architecture decision practice, DDRs in Specification & contract methods, with an agreed link between them. **(recommended)**
- B. All in Architecture decision practice.
- C. All in Specification & contract methods.

Why: The domain map gives Architecture decision practice the recording of architecture decisions and their link to business decisions. Domain decisions belong with specifications. Needs agreement from `tech-architecture-standards`. Sources: #1571, #2218

**11. How does a revised ontology engineering method reach Domain agent methods?**
Asked 1 time · Journeys: tech:journey/ontology-method-development · Would change: stage 4 gap; precondition 4 and the hand-off error

- A. An agreed 'method revised' message on the existing 'knowledge-engineering method' row, with no new capability. **(recommended)**
- B. A new hand-off capability in stage 4.
- C. Alignment left to stage 4's capabilities as they stand.

Why: Between domains only agreed messages cross (context-map rule). The row already exists. Needs agreement from `tech-ai-agent-engineering`. Sources: #2155

**12. Should journeys that build or move an ontology use the full method set: context mapping when drawing the map, and coverage with consistency after a release?**
Asked 3 times · Journeys: pt:journey/existing-product-ontology-build, tech:journey/product-technology-transfer-support · Would change: stage 8 of existing-product-ontology-build; stage 5 of product-technology-transfer-support and its precondition

- A. Yes to both. The transfer check uses coverage and consistency, and waits for the transfer to be released. **(recommended)**
- B. Yes to both, but a team may check during the move.
- C. No change to either journey.

Why: A consistency report alone cannot show nothing was lost; migration-method-development already pairs the two. The context-mapping method covers drawing the map. Sources: #1572, #2188, #2189

### Questions that belong to other domains

**13. Where does Agent action trail tooling end and Agent action observability begin, and does agent activity reach Security monitoring?**
Asked 8 times · Journeys: tech:journey/new-product-ontology-start, tech:journey/ontology-method-development, tech:journey/ontology-quality-tool-release, tech:journey/practitioner-research-method-release, … · Would change: owner of the trail reader; stage 5 of bss:journey/agent-and-service-identity-lifecycle

- A. Trail tooling records actions; observability reads and alerts. One built component is shared, and agent activity is handed to Security monitoring.
- B. Two separate components; no hand-over to Security monitoring.
- C. One capability absorbs the other.

Recommendation: same decision as AI & Agent Engineering question 6; answer it there. The boundary between trail tooling and observability, and the hand-over to Security monitoring, is my question 6. Sources: #2139, #2150, #2157, #2176, #2140, #2151, #2158, #2177

**14. What does stage 3 of the MCP generator release check, and does release wait on it?**
Asked 4 times · Journeys: tech:journey/new-product-ontology-start, tech:journey/ontology-method-development, tech:journey/ontology-quality-tool-release, tech:journey/practitioner-research-method-release · Would change: stages of mcp-generator-release; whether release is held

- A. A permission-mapping check against Business Support's security policy, and release waits on it.
- B. The same check, as a finding only.
- C. No check at stage 3.

Recommendation: same decision as AI & Agent Engineering question 3; answer it there. Same decision as my question 3 (stage 3 of mcp-generator-release and whether release waits on it). Sources: #2141, #2152, #2159, #2178

**15. May AI send kaizen and gemba walk invitations or settle logistics with no person present?**
Asked 2 times · Journeys: tech:journey/shared-model-fault-or-withdrawal, tech:journey/shared-model-reuse · Would change: outcome of the hosting scenario

- A. Yes, once a person has set the walk up.
- B. No; AI drafts and a person sends.

Recommendation: same decision as Coaching & Advice question 9; answer it there. Survey question 9. Once a person has set up the walk, AI may send invitations and settle logistics. Sources: #2198, #2200

**16. How do a non-payment stop and resumption reach the product, and how does their effect come back?**
Asked 2 times · Journeys: tech:journey/shared-model-fault-or-withdrawal, tech:journey/shared-model-reuse · Would change: owner of carrying out the stop

- A. Revenue collection triggers it in the billing service.
- B. The Product Team's DevOps carries it out through the billing integration.

Recommendation: same decision as Finance & Investor Relations question 5; answer it there. Same decision as who carries out the non-payment stop; we recommend Revenue collection sets it in the billing service and the integration applies it. Sources: #2199, #2201

### Parked: policy content

### Already decided

## Talent Development (Technical Team)
77 input questions merged into 20 survey questions and 2 parked; the main theme is who decides advancement, readiness and learning, and what personal data reaches the Management Team.

### Who decides advancement and criteria

**1. Who agrees the advancement and transfer criteria and decides each member's advancement?**
Asked 5 times · Journeys: tech:journey/advancement-criteria-setting, tech:journey/member-advancement, tech:journey/mentor-capacity, tech:journey/transfer-to-product-team · Would change: stages 2 and 4 of criteria-setting, the stage-2 owner in member-advancement, Readiness review's outcomes

- A. The Technical Team decides both by consensus, after inviting views from Product Teams and Business Support inside Advancement criteria definition; Management is informed by report. **(recommended)**
- B. The team drafts the criteria and decides advancements, but the Management Team approves the criteria before publication.
- C. The Management Team approves both the criteria and each advancement.
- D. As A, but consultation with selecting teams is a capability of its own.

Why: Teams decide by consensus and the Management Team holds reserved authority, not line management; the operating model asks only for "clear criteria". Consultation needs no own capability, since selecting teams only give views. Sources: #1907, #1908, #2069, #2101, #2255

**2. How do the advancement criteria and the technical skills framework relate to the Management Team's role and pay framework?**
Asked 3 times · Journeys: tech:journey/advancement-criteria-setting, mgmt:journey/role-and-pay-framework-publication · Would change: stage 3 of criteria-setting, a contract precondition, the edge between the two frameworks

- A. The published role and pay framework is read as a precondition of publishing criteria; the two frameworks are drafted in parallel, neither waits. **(recommended)**
- B. Stage 3 is a check a Management capability makes on each criteria draft before publication.
- C. Management's role competency definition must wait for an approved technical skills framework (requires edge).
- D. No pay check: criteria and pay are independent.

Why: Pay sits with the Management Team, so criteria must not contradict it, but a read of the published framework is a check, not an approval. Needs agreement from `mgmt-human-resources`. Sources: #1909, #1910, #1248

### Readiness and transfer

**3. Who makes a readiness finding, how long does it stand, and does the transfer journey start before or after it?**
Asked 3 times · Journeys: tech:journey/transfer-to-product-team, tech:journey/transfer-to-business-support, tech:journey/unselected-ready-member · Would change: owner role of Readiness review, trigger and stage 1 of both transfer journeys

- A. The Capability assessor finds, with the Mentor's input; a finding lapses after a set period and needs a new review; transfer journeys start at the finding. **(recommended)**
- B. The team decides readiness by consensus; the finding stands until selection; transfer journeys keep the review as stage 1.
- C. The Capability assessor alone; the finding never lapses.

Why: A finding judges skill, so an assessor makes it, and the mentor knows the member best. A lapse stops the Technical Team becoming a permanent holding area. Sources: #2256, #2257, #2258

**4. When a member transfers out, what happens to the Technical Team TMLU, and must closing it come before onboarding and the outcome report?**
Asked 3 times · Journeys: tech:journey/transfer-to-product-team, tech:journey/transfer-to-business-support · Would change: stage 5 and its edges to stages 6 and 7, a closing scenario

- A. The TMLU ends and its record stays closed in the Technical Team; the receiving team negotiates a new one; closing must finish before the outcome is reported. **(recommended)**
- B. The TMLU record moves with the member to the receiving team.
- C. Closing, onboarding and reporting run independently.

Why: Each team keeps its own TMLUs, so a record does not cross; a member should not be reported transferred while still committed here. Needs agreement from `tech-team-management`. Sources: #2246, #2259, #2260

### Personal data and reports to the Management Team

**5. Where are assessments, plans, readiness findings and course records kept, and what does the Technical Team report to the Management Team?**
Asked 8 times · Journeys: tech:journey/new-hire-onboarding-and-assessment, tech:journey/unselected-ready-member, mgmt:journey/employee-transfer-between-teams, tech:journey/transfer-to-product-team · Would change: realization of three capabilities, readers of each record, stage 1 of the Management transfer journey, end of stage 5

- A. All are kept in the Technical Team's own record; it reports named outcomes only when employment changes (advancement, transfer) and counts otherwise; the journey ends when the report is sent. **(recommended)**
- B. All are kept in the Management Team's employee record, a module of the human-resources information system; reports name members.
- C. Records stay with the Technical Team, but every report names members, and the journey waits for the Management review.

Why: The Management Team needs names only where it acts on employment; counts suffice for retention trends. The transfer journey then adds Advancement and transfer reporting before outcome intake. Needs agreement from `mgmt-human-resources` and `bss-data-management-security`. Sources: #2123, #2098, #2251, #2254, #1985, #762, #2263, #2265

### Keeping enough mentors

**6. Which capability says a mentor shortfall persists, and how does it reach the Management Team?**
Asked 4 times · Journeys: tech:journey/mentor-capacity · Would change: stage 5 of mentor-capacity, the producer of its input, two contracts' fallback rows

- A. Mentor capacity monitoring states persistence against a measure the team sets; Advancement and transfer reporting carries it; escalation only after failed consensus. **(recommended)**
- B. Every persistent shortfall goes through Escalation to Management, consensus or not.
- C. Both: reported and escalated.

Why: The operating model's safeguard is "enough experienced mentors", which is a fact to report, not a disagreement. Escalation is for failed consensus. Needs agreement from `tech-team-management`. Sources: #2099, #2102, #2103, #2104

### Placement and onboarding

**7. Is a person the Management Team places in the Technical Team a member on placement alone, and in what order do employment, placement, admission and graduate intake come?**
Asked 5 times · Journeys: tech:journey/new-hire-onboarding-and-assessment, mgmt:journey/technical-team-placement · Would change: stage 1 of both journeys, an admission stage, the graduate-intake edge

- A. Employment, then placement proposed, then the team admits by consensus, then graduate intake and onboarding; a developing employee is proposed by themselves or their team, with their consent. **(recommended)**
- B. Membership on placement alone; graduate intake stays in stage 1.
- C. A person may be placed before employment, as part of a Technical Team hire.

Why: Every team decides its own membership, and a transfer needs the receiving team's selection (domain map decision). Placement ending hiring was decided 5 December 2026. Needs agreement from `tech-team-management` and `mgmt-human-resources`. Sources: #2120, #2135, #2121, #1339, #2122

**8. Who must agree a member's learning: the first plan, its revisions, joining an experiment, and paid training?**
Asked 7 times · Journeys: tech:journey/new-hire-onboarding-and-assessment, tech:journey/mentoring-and-skill-growth, tech:journey/external-training-and-certification · Would change: order of onboarding stages 5 and 6, approvers of several operations, stage 5 of mentoring

- A. Match the mentor first; the member and mentor agree each plan and revision in Development planning; an experiment's researcher agrees to host; training needs one spending approval. **(recommended)**
- B. As A, but the accountable role (Capability assessor or Talent pathway steward) also approves each plan, pairing and adjustment.
- C. The plan comes first, agreed by any mentor; Learning effectiveness review carries revisions; training needs two approvals.

Why: The people concerned agreeing is the team's way, without managers; an extra approver would gate. Who commits the budget and whether Procurement buys stay with `tech-team-management` and Management's procurement. Sources: #2131, #2132, #2108, #2109, #1986, #2107, #1984

**9. How does a new member's development plan relate to the first TMLU?**
Asked 2 times · Journeys: tech:journey/new-hire-onboarding-and-assessment · Would change: stage 7 roles and edges, a hand-over to Responsibilities & TMLUs

- A. The plan is an input: its goals limit the first commitments; the mentor may advise; stage 7 requires stages 5 and 6. **(recommended)**
- B. The plan is part of the TMLU.
- C. They are separate; a person in development gets a full TMLU.

Why: Commitments are tied to team outcomes, and a person still developing should not commit beyond the plan. Needs agreement from `tech-team-management`. Sources: #2133, #2136

**10. Does Technical Team mentor matching apply to a member a Product Team hired directly?**
Asked 1 time · Journeys: pt:journey/new-member-integration · Would change: stage 3 of that journey, a context-map row and cross-domain contract

- A. On the Product Team's request only, as a service; it is not a stage of the Product Team journey. **(recommended)**
- B. Always, as a stage of the Product Team journey.
- C. Never; mentoring is for Technical Team members only.

Why: Product Teams are customers; interfaces to them are services, never routine gates. Needs agreement from `pt-management`. Sources: #2134

### Research partners

**11. What does a research partnership require before work starts, and does it include feedback on graduates?**
Asked 3 times · Journeys: tech:journey/graduate-intake, tech:journey/research-partnership · Would change: stages 2 to 4 of research-partnership, stage 4 of graduate-intake, an owner

- A. Management agreement and a research agreement before sharing; graduate feedback given from Talent Development's facts. **(recommended)**
- B. A research agreement only before sharing; no graduate feedback.
- C. Neither is required; feedback sits in Research partnership coordination.

Why (Experimentation & Innovation, which owns this): Sharing research with an outside party needs a research agreement covering confidentiality and IP, and signing it is reserved to Management, so both are needed before work starts. Graduate feedback comes from Talent Development's facts, which matches my question 11, where graduate sources are handled in Talent Development (needs agreement from mgmt-strategy-governance and tech-talent-development). Sources: #2015, #2016, #2017

### Questions for Team Management

**12. Which steps must a TMLU or commitment change pass before it stands, and who may read a TMLU?**
Asked 9 times · Journeys: tech:journey/member-advancement, tech:journey/new-hire-onboarding-and-assessment, tech:journey/transfer-to-business-support, tech:journey/graduate-intake · Would change: stage 5 of member-advancement, stage 7 of onboarding, a Business Support stage, read access

- A. Every change goes through negotiation, the team's consensus and record keeping; allocation is required first; only the member, affected colleagues and the TMLU steward read it.
- B. A review may revise directly; any member may read every TMLU.
- C. Negotiation ends in the record without consensus; match acceptance alone suffices.
- E. Allocation comes first; a change is negotiated with the member and affected colleagues and then recorded, with whole-team consensus only for a dispute (as in Technical question 1); only the member, affected colleagues and the TMLU record keeper read it. **(recommended)**

Why (Team Management, which owns this): Option A's whole-team consensus on every change contradicts my question 1's recommendation, and B's open reading would expose personal commitments. The read limit keeps TMLUs confidential while letting affected colleagues see what concerns them. Sources: #2067, #2068, #2137, #2129, #2245, #2248, #2261, #2014, #2066

**13. For matters other than hiring, must facilitation come first, and is the Management Team's resolution binding or returned to the team?**
Asked 2 times · Journeys: tech:journey/unresolved-issue-escalation · Would change: its stage 4 and a facilitation-first scenario

- A. Same as hiring (5 December 2026): facilitation first; the outcome returns the matter to the team.
- B. Facilitation first; the resolution binds.
- C. No facilitation needed; the resolution binds.

Recommendation: same decision as Team Management question 3; answer it there. My question 3 recommends that every unresolved matter take the hiring route: facilitation first, then Governance, with the outcome returned to the team. Sources: #2105, #2106

### Questions for other domains

**14. Where does giving a newly placed person access to the lab environment sit, and is that a new or an existing sandbox?**
Asked 4 times · Journeys: tech:journey/new-hire-onboarding-and-assessment, tech:journey/sandbox-lifecycle · Would change: stage 3's owner, a request operation, onboarding guarantee 2

- A. Access in Identity & access management; an existing sandbox; requesting one is part of Sandbox provisioning. **(recommended)**
- B. Access in Sandbox provisioning; a sandbox per person.
- C. Request as a capability of its own.

Why (Experimentation & Innovation, which owns this): Granting access sits with Business Support's Identity & access management, because security moved there. The Technical Team keeps shared tools-development sandboxes (decision 'Lab environments'), not one per person, so a newcomer joins an existing sandbox and the request is part of Sandbox provisioning (needs agreement from bss-data-management-security). Sources: #2126, #2127, #2128, #2130

**15. Is an identity separate from the accounts Workplace technology & support creates, and where does a single-holder access flag go?**
Asked 6 times · Journeys: tech:journey/mentor-capacity, tech:journey/transfer-to-business-support, tech:journey/transfer-to-product-team · Would change: an owner, a purchase, a flag's receiver

- A. Same thing; flags stay with each team.
- B. Separate; flags go to Enterprise risk.
- C. Separate; flags go to Workplace technology & support.
- E. Separate; Identity & access management holds the identity, and single-holder flags go to the holding team (a company register with a view per team). **(recommended)**

Why (Data Management & Security, which owns this): This is consistent with questions 2 and 9 in my survey. Each team manages its own key-person dependency, so flags go neither to Enterprise risk nor to Workplace technology & support. Needs agreement from mgmt-shared-operations. Sources: #2096, #2249, #2252, #2097, #2250, #2253

**16. Is a team's agreed budget registered in the books the Management Team keeps?**
Asked 2 times · Journeys: tech:journey/graduate-intake, tech:journey/member-advancement · Would change: bookkeeping guarantee 8, whether the budget application writes to accounting

- A. Yes, written to the accounting system. **(recommended)**
- B. No, the budget application only reads it.

Why (Finance & Investor Relations, which owns this): Recording each team's agreed budget in the books lets Payables and Accounting report spend against it; the team still owns and changes its budget. Sources: #2012, #2064

**17. May AI send kaizen and gemba walk invitations or settle logistics with no person present?**
Asked 2 times · Journeys: tech:journey/external-training-and-certification, tech:journey/unselected-ready-member · Would change: the "person hosts" scenario

- A. Yes, within an agreed walk.
- B. No, a person sends them.

Recommendation: same decision as Coaching & Advice question 9; answer it there. Survey question 9. Within an agreed walk, AI may send invitations and settle logistics, and a person hosts. Sources: #1982, #2266

**18. How do a non-payment stop and resumption reach the product, and how does their effect come back?**
Asked 2 times · Journeys: tech:journey/external-training-and-certification, tech:journey/unselected-ready-member · Would change: which subdomain carries out the stop

- A. Revenue collection, through the billing service.
- B. The Product Team's DevOps, through the billing integration.

Recommendation: same decision as Finance & Investor Relations question 5; answer it there. Same decision as who carries out the non-payment stop. Sources: #1983, #2267

**19. Are a Product Team's help content, usability material and new-idea domain models kept in its own stores or in shared ones?**
Asked 3 times · Journeys: tech:journey/advancement-criteria-setting, tech:journey/new-hire-onboarding-and-assessment · Would change: three specification outcomes and their applications

- A. In the team's own stores (help centre, product research repository, product ontology repository). **(recommended)**
- B. In shared stores (support desk help centre, own UX store, venture workspace).

Why (Product Ontology, which owns this): A Product Team owns its product end to end, so its new-idea domain models sit in its own product ontology repository (only that part is ours). Help content needs agreement from pt-customer-experience and usability material from pt-product-development. Sources: #1905, #1906, #2125

**20. Are well-being programmes delivered by an outside provider or by Durion's own people?**
Asked 1 time · Journeys: tech:journey/new-hire-onboarding-and-assessment · Would change: the capability's provider and a Procurement stage

- A. Outside provider.
- B. Durion's own people.

Recommendation: same decision as Human Resources question 18; answer it there. My question 18 already recommends that outside providers deliver well-being, with Procurement sourcing them and Organizational well-being choosing them. Sources: #2124

### Parked: policy content
- What a reset of emergency access consists of after use (#2013)
- Same question, member-advancement journey (#2065)

### Already decided
- None fully settled; the 5 December 2026 hiring escalation and placement decisions narrow questions 7 and 13.

## Team Management (Technical Team)
65 input questions became 20 survey questions; the main theme is which of the Technical Team's own steps need whole-team consensus, a role holder's approval or a hard precondition.

### What needs the whole team's consensus

**1. Do allocations of responsibilities, TMLUs, plan changes and clashes between domains need the whole Technical Team's consensus, or only the agreement of those affected?**
Asked 5 times · Journeys: tech:journey/new-hire-onboarding-and-assessment, tech:journey/membership-adjustment-after-transfer, tech:journey/team-work-planning-cycle, tech:journey/member-hiring, … · Would change: outcome (a consensus precondition on recording), stages (a consensus stage in replanning), typed edges to Consensus decision-making

- A. Those affected agree: the member and affected colleagues for an allocation or TMLU, the affected members for a clash. Whole-team consensus is kept for the cycle's plan, the staffing plan, the budget, profit share and any dispute. Agreed priorities from a clash feed Team work planning directly. **(recommended)**
- B. Whole-team consensus for every allocation, TMLU, plan change and clash.
- C. Those affected agree for everything, including the cycle's plan; whole-team consensus only for a dispute.

Why: The operating model speaks of "affected colleagues", and whole-team consensus on every replan would stall a small team. Agreeing a staffing plan is a plan-level consensus, not a decision to open a vacancy, so it fits the decision of 5 December 2026 that the only consensus before selection is the one to open the vacancy. Sources: #2138, #2091, #2221, #2223, #2079

### The team's money decisions

**2. Does profit-share allocation require the Technical Team's consensus, and does spending from an agreed budget line need a decision of its own?**
Asked 2 times · Journeys: mgmt:journey/profit-share-bonus-payout, mgmt:journey/team-spend-and-results-reporting, … · Would change: stage 2 of the payout journey for every team, stage 4 of tech:journey/external-training-and-certification, typed edges of the allocation

- A. Allocation requires the team's consensus (a requires edge; stage 2 uses each team's Consensus decision-making). Spending within an agreed budget line needs no new decision; the training journey's stage 4 is a check against the budget, not a confirmation. **(recommended)**
- B. Allocation requires consensus, and a new capability, Team spending decision, is added in Team budget & profit-share allocation for each spend.
- C. No consensus edge on the allocation (its own precondition is enough); stage 4 stays as it is.

Why: The Management domain map's decision of 5 December 2026 says the budget and any change to it are agreed by the team's consensus, and a budget check is a check, not an approval. Stage 2 of the payout journey needs agreement from `mgmt-team-management`, `bss-team-management` and `pt-finance`. Sources: #1229, #1321

### Matters consensus cannot settle or cannot wait for

**3. Where does a matter go that the Technical Team cannot settle by consensus, or that cannot wait for consensus?**
Asked 2 times · Journeys: mgmt:journey/team-spend-and-results-reporting, mgmt:journey/escalated-deadlock-resolution, … · Would change: outcome (a failure branch for budget tracking), stages (an escalation stage in tech:journey/budget-tracking-and-adjustment), scope of the escalation capability

- A. Every unresolved matter takes the hiring route: Business Support's consensus facilitation, then Governance, with the outcome returned to the team. An overspend the team cannot cover goes the same way. Urgent cross-team issues stay in the separate Emergency referral and response capability. **(recommended)**
- B. The same route, but emergency referral is folded into Consensus decisions & escalation as one capability.
- C. Matters other than hiring go straight to Governance, without facilitation.

Why: The domain map sends unresolved issues to the Management Team, and the decisions of 5 December 2026 set that route for hiring; one route is simpler. An emergency cannot wait for consensus, so it is a different flow. Needs agreement from `bss-coaching-advice` and `mgmt-strategy-governance`. Sources: #1322, #801

### Approvals in matching and cover

**4. Does a member's own agreement make a commitment match or a cover arrangement stand, or must a role holder also approve it?**
Asked 5 times · Journeys: tech:journey/first-tmlu-agreement, tech:journey/member-resignation, tech:journey/graduate-and-developing-employee-placement, tech:journey/member-hiring · Would change: outcome (first scenarios of matching and cover planning), approvers in the tool designs, whether three teams' matching share one design

- A. The member's agreement (and the covering member's) is the approval. The Work coordinator or TMLU steward records it and refers a disagreement to the team. A cover gap is recorded in one act and goes to Membership & hiring. **(recommended)**
- B. Both the member's agreement and a role holder's approval, for every match, cover arrangement and gap.
- C. The member's agreement for matches; a role holder approves cover arrangements and gaps.

Why: Teams have no managers, and a second approval adds a gate the operating model avoids; the "approval" rests only on a candidate mode. Roles are not agreed, so which role records stays parked (Management open question 7). Needs agreement from `pt-management` and `bss-team-management` for a shared design. Sources: #1998, #2087, #2009, #2073, #2080

### Matching work to commitments

**5. When is work matched to members' commitments, and what happens to work no commitment covers?**
Asked 4 times · Journeys: tech:journey/graduate-and-developing-employee-placement, tech:journey/membership-adjustment-after-transfer, … · Would change: stages (Team work planning and Commitment matching added), a typed edge from planning to matching, a new scenario for unmatched work

- A. Matching runs against the current plan after every replanning, including after a member leaves. At placement only first responsibilities are matched; the full match follows the first TMLU. Unmatched work goes back to Team work planning, then to the team, then to Staffing needs planning. **(recommended)**
- B. Matching runs only at a TMLU agreement or review; placement and replanning do not match.
- C. As A, but unmatched work goes straight to a TMLU review.

Why: Project management covers "matching work to members' commitments", and a placed person has no TMLU yet. Long-absence cover and the first-TMLU journey already match after replanning; doing it everywhere makes unmatched work visible. Sources: #2008, #2011, #2094, #2010

### Order of steps and stage contents

**6. Should the Technical journeys be tightened where the contracts imply it: hard preconditions instead of mere order, and missing capabilities added to stages?**
Asked 6 times · Journeys: mgmt:journey/employee-transfer-between-teams, tech:journey/membership-adjustment-after-transfer, tech:journey/member-advancement, mgmt:journey/service-performance-review · Would change: typed edges (requires instead of precedes or parallel_with), stages, preconditions

- A. Yes. Membership adjustment requires the hand-over to be made; replanning requires reallocation; a new development plan requires the TMLU review's result. Service-performance stage 4 adds Team work planning and keeps Team process improvement, stopping on the undecided measure. Membership-adjustment stage 5 adds Mentor capacity monitoring. **(recommended)**
- B. Change the edges to requires but leave the stages; drop Team process improvement from stage 4 until Technical services are measured.
- C. Leave the edges and stages as they are.

Why: Today membership can be adjusted for a hand-over that stopped, and no operation undoes it. The stage additions mirror Business Support and the stage's own name. The development plan and mentor capacity need agreement from `tech-talent-development`. Sources: #761, #2095, #2070, #1266, #1267, #2092

### Personal stakes in selection

**7. Until Governance's conflict-of-interest rule is recorded, what happens when a Technical Team member declares an interest in a selection?**
Asked 2 times · Journeys: tech:journey/member-hiring · Would change: outcome (conduct guarantee 3, a personal-stake scenario in the common consensus and selection specifications)

- A. The member stands aside and the others select. If too few remain to reach consensus, the failed-hiring route applies. **(recommended)**
- B. The selection stops and the question is raised (mgmt.undecided.personal-stake-in-decision) until the rule is recorded.
- C. The member declares and still takes part.

Why: Standing aside is what the Technical capability says and keeps hiring moving. The decision of 5 December 2026 (facilitation, then Governance, outcome back to the team) covers a selection that still cannot be made. The rule itself needs `mgmt-strategy-governance`. Sources: #2076, #2078

**8. Is declaring and handling interests one shape for every team, and a slot of the common hiring shape?**
Asked 2 times · Journeys: tech:journey/member-hiring · Would change: stage 6 of mgmt:journey/common-member-hiring, the Technical deviations, outcome in both teams (whether a stake someone else raises is recorded and judged)

- A. Keep each team's own addition, with different shapes: self-declaration in the Technical Team, a judged stake in the Management Team. Revisit once Governance's rule exists. **(recommended)**
- B. Make it a slot of the common shape, with one record that holds either a declared or a raised stake.
- C. Make it a slot, with self-declaration only.

Why: The decision of 5 December 2026 recorded both as deliberate differences. The Management Team has named authority that self-managing teams lack. Needs agreement from `mgmt-team-management`. Sources: #2077, #2071

### TMLUs before procedures are in force

**9. Can the Technical Team agree and record first TMLUs today, with Business Support's TMLU facilitation, while no TMLU procedures are in force?**
Asked 2 times · Journeys: tech:journey/first-tmlu-agreement · Would change: stages 1 to 4 of the first-TMLU journey, a context-map row in both teams' maps, outcome of negotiation and record keeping

- A. Yes. Business Support's facilitation serves the Technical Team, with a row in both maps. A TMLU agreed now stands and is reviewed against the procedures at its next review. **(recommended)**
- B. Yes, but without Business Support's facilitation, which serves Product Teams only.
- C. No first TMLU until procedures are in force.

Why: The domain map says the same TMLU framework applies to every team and teams keep their own TMLUs. Business Support serves teams as customers, and members cannot work without a TMLU. Needs agreement from `bss-coaching-advice` and `mgmt-strategy-governance`. Sources: #1988, #1994

**10. Where are the TMLU procedures recorded, how does a change reach the teams, and when does an original TMLU pass to Governance?**
Asked 4 times · Journeys: tech:journey/first-tmlu-agreement · Would change: stage 4 of the first-TMLU journey (and pt:journey/tmlu-agreement), outcome of stewardship and record keeping, an event and a row in each team's map

- A. Governance records them in the Management catalog and tells each team's Responsibilities & TMLUs and Business Support directly. It has no part in a first TMLU. Custody passes when a termination case opens; the team keeps a copy. **(recommended)**
- B. As A, but changes reach teams only through Business Support's TMLU facilitation.
- C. As A, but a duplicate original goes to Governance at every agreement.

Why (Strategy & Governance, which owns this): Proposal: Governance owns the procedures, so it records them in the Management catalog and tells each team's Responsibilities & TMLUs and Business Support directly. It has no part in a first TMLU. Custody of the original passes only when a termination case opens, which is the only case the domain map gives Governance, and the team keeps a copy. Sources: #1987, #1992, #1993, #1995

**11. May Business Support's explanation of the TMLU procedures reach a team before a facilitator has reviewed it?**
Asked 1 time · Journeys: tech:journey/first-tmlu-agreement · Would change: outcome and tool design of TMLU procedure guidance (mode)

- A. Yes, AI-autonomous, with the facilitator reviewing afterwards.
- B. No, AI-led and human-approved: the facilitator approves each explanation first. **(recommended)**

Why (Coaching & Advice, which owns this): An explanation of TMLU procedures can shape commitments people make, so a person in the TMLU facilitator role approves it before it reaches the team. This is consistent with survey question 7. Sources: #1989

### Progress tracking and shortfalls

**12. Does Progress tracking give evidence only on request after a shortfall is raised, and what happens if that evidence later proves wrong?**
Asked 3 times · Journeys: tech:journey/tmlu-commitment-shortfall · Would change: trigger of stage 1, caller and approver of check-delivered-work-against-commitments, a correction scenario and a possible return to stage 1

- A. Only on request, after a member or the team raises a shortfall. The TMLU review takes the evidence from the Work coordinator. If recorded status proves wrong, the TMLU review is reopened and the member told. **(recommended)**
- B. Tracking points the TMLU steward to undelivered matched work unattended; either role may ask; errors are fixed at the next review.
- C. As A, but the revised TMLU itself is reopened, not the review.

Why: An unattended tool flagging a person's shortfall works against consensus and self-management; the team "demonstrates rather than polices". The TMLU review contract already names the Work coordinator; roles stay candidates (Management open question 7). Sources: #2239, #2240, #2241

### Kaizen and gemba walks

**13. At a kaizen or gemba walk, does the Technical Team show only what it chooses, and where does a lesson it brings back go first?**
Asked 2 times · Journeys: bss:journey/kaizen-gemba-walk · Would change: stage 1 (collect from every team or not) and stage 4, typed edges of Cross-team improvement sharing, a scenario for the sharing specification

- A. It shows what it chooses to offer. A lesson goes first to Team process improvement, which puts any change to consensus. **(recommended)**
- B. Every team must show its improvements; the lesson's route is as in A.
- C. It shows what it chooses; a lesson goes straight to consensus.

Why: The domain map records that each team improves its own processes, with no central quality function; Business Support's Team & individual coaching only organizes the walks. Stage 1 needs agreement from `bss-coaching-advice`. Sources: #196, #197

### Work that cannot be ready in time

**14. When something the Technical Team's plan counts on cannot be met in time, including its method or tooling for a mandatory change, what follows?**
Asked 2 times · Journeys: tech:journey/team-work-planning-cycle, tech:journey/membership-adjustment-after-transfer · Would change: outcome (new scenarios), stages of the planning cycle, a hand-over to Shared services management with no context-map row

- A. Replan in Team work planning; if the gap remains, report it to Team risk reporting. For a mandatory change, tell Shared services management at once, which decides what gives way (a new row in both maps). **(recommended)**
- B. Put it to the members as a clash first.
- C. Report it to Team risk reporting only.

Why: The domain map records that the Management Team tracks a mandatory change and the Technical Team only supplies method and tooling. Needs agreement from `mgmt-shared-operations`, `tech-experimentation-innovation` and `tech-delivery-practices-tooling`. Sources: #2222, #2093

### Questions owned by other domains

**15. Who sets the mentor-sufficiency measure, is a mentor shortfall confirmed before it reaches Membership & hiring, and where are readiness findings held?**
Asked 5 times · Journeys: tech:journey/member-hiring, tech:journey/graduate-and-developing-employee-placement, tech:journey/membership-adjustment-after-transfer · Would change: mode of mentor capacity monitoring, a confirmation scenario, a capability or owner for the measure, record owner and realization

- A. The team sets the measure by consensus; a shortfall is raised automatically; findings stay in the Technical Team's record, with an aggregate report to the Management Team. **(recommended)**
- B. The Talent pathway steward sets the measure and confirms each shortfall; findings go to the HR employee record, reported individually.
- C. The Management Team sets the measure as the operating model's safeguard; the steward confirms; findings stay in the Technical record.

Why (Talent Development, which owns this): Proposal, consistent with my questions 6 and 5 (both A): the team sets the mentor measure itself and a shortfall against it is a fact to raise, not a judgement needing a steward's confirmation; readiness findings stay in the Technical Team's record with only aggregate counts to the Management Team. Needs agreement from mgmt-human-resources and bss-data-management-security on the record, and from tech-team-management on the hand-over to Membership & hiring. Sources: #2072, #2074, #2075, #2007, #2090

**16. How do identities, single-holder administrative access and break-glass custody fit the accounts Workplace technology & support creates and each team's own key-person management?**
Asked 5 times · Journeys: tech:journey/graduate-and-developing-employee-placement, tech:journey/membership-adjustment-after-transfer, tech:journey/member-resignation · Would change: owner of identity creation and retirement, where a register flag goes, stage 4 of the resignation journey

- A. An identity is the account; one company register with a view per team, flags stay with the team; a departing member hands accounts over directly and custody only confirms emergency access is held.
- B. An identity is wider (people, services, agents); flags go to Enterprise risk; custody recovers a departing member's account.
- C. An identity is wider; one view per team and no company register; custody only confirms.
- E. An identity is wider (people, services, agents); one company register with a view per team, flags staying with the team; a departing member names sole-held access in the handover and a second holder is found before removal; break-glass custody only confirms emergency access is held. **(recommended)**

Why (Data Management & Security, which owns this): This combines questions 2 and 9 in my survey. Agents and services need identities too, the register serves access review while flags stay with the team, and break-glass access sits in Workplace technology & support. Needs agreement from mgmt-shared-operations. Sources: #2005, #2088, #2006, #2089, #2082

**17. Is a team's agreed budget registered in the Management Team's books, and are tax returns prepared by an outside firm?**
Asked 3 times · Journeys: tech:journey/first-tmlu-agreement, tech:journey/member-resignation, tech:journey/tmlu-review-cycle · Would change: guarantee 8 of team and consolidated bookkeeping, whether the budget application writes to accounting, provider of tax return preparation

- A. Budgets are recorded in the books per team; tax returns go to an outside firm through a hand-over. **(recommended)**
- B. The books only read the budget application; tax returns are prepared in-house.
- C. Budgets are recorded per team; tax returns are prepared in-house with outside review.

Why (Finance & Investor Relations, which owns this): Budgets are mirrored per team so spend can be reported against them, and an outside tax firm prepares the returns (our question 11). Sources: #1996, #2085, #2242

**18. What record of a business decision can an architecture decision link to, and are Business Support's licence clearance record and the Technical Team's licence record one record?**
Asked 2 times · Journeys: tech:journey/conflict-of-interest-declaration, tech:journey/tmlu-commitment-shortfall · Would change: precondition 2 of Business decision traceability (build or manual), owner and realization of the licence record

- A. Decision rows with stable ids (domain maps, team decision logs); two licence records, Business Support's authoritative for clearance advice. **(recommended)**
- B. Any cited document; one licence record held in Business Support.
- C. Decision rows with stable ids; one licence record held in Component sourcing.

Why (Architecture & Standards, which owns this): This combines my questions 1 and 7, and option A matches both recommendations: decision rows with stable ids, and two licence records with Business Support's record authoritative for licence advice. Needs agreement from bss-legal. Sources: #1958, #2238

**19. Through which channel does approved help content reach customers, and may usability session material sit in the product research repository?**
Asked 2 times · Journeys: tech:journey/team-work-planning-cycle · Would change: outcome of content approval (where published), where usability session material is kept, their application groups

- A. Through the customer support desk's help centre; session material in a store of Product design & UX's own.
- B. Through the help centre; session material in the research repository under the privacy rules.
- C. Through a separate documentation site; session material in its own store.
- E. Help content through the help centre and in-product help from one source; where usability session material is kept is for Product design & UX, under Business Support's privacy rules. **(recommended)**

Why (Customer Experience, which owns this): Proposal: the help content half follows the same answer as the other questions; the session material half belongs to pt-product-development with bss-data-management-security. Sources: #2219, #2220

**20. Who holds an AI model provider's account and contract?**
Asked 1 time · Journeys: tech:journey/tmlu-review-cycle · Would change: precondition 3 of Model integration, whether access goes to Identity & access management or Procurement first

- A. Procurement, for a shared provider the Technical Team selected; a provider one Product Team uses alone goes through its own Purchasing & outside services.
- B. Procurement, for every provider.
- C. Each Product Team, for the providers its products use.

Recommendation: same decision as Shared Operations question 7; answer it there. Same decision as question 7 and tech-architecture-standards/16: Procurement for a shared provider, the Product Team's own purchasing for a provider it uses alone (option A here). Needs agreement from tech-ai-agent-engineering. Sources: #2243

### Parked: policy content
- What counts as a budget variance for the Technical Team: measure, threshold, who is told and when (#1320)
- What a reset of emergency access consists of after a use (#1997)
- What a reset of emergency access consists of after a use (same question, another journey) (#2086)
- Who may request emergency access and who authorises its use (the emergency-access rule; the role part stays in Management open question 7) (#2083)

### Already decided
- Consensus is a condition of the vacancy (requires): the only consensus before selection is the one to open the vacancy, taken only on a "fits" result, and no vacancy opens on an escalation alone (Management decisions, 5 December 2026) (#2081)

## Customer Experience (Product Team)
32 input questions became 14 survey questions; the main theme is where customer setup, at-risk recovery, complaints and support design start and end.

### Customer-specific setup and acceptance

**1. Does onboarding end when the customer accepts its setup, and what follows a non-acceptance?**
Asked 2 times · Journeys: pt:journey/account-expansion, pt:journey/customer-onboarding · Would change: outcome of customer-onboarding; stages 6 and 8 of customer onboarding

- A. Acceptance is a sign-off against criteria agreed when setup starts. Non-acceptance sends setup back with a defect list; a second refusal goes to Customer success & accounts for a remedy. Onboarding ends at acceptance plus first training; an existing customer never leaves Customer success & accounts. **(recommended)**
- B. Onboarding ends at acceptance alone; training continues under Customer success & accounts. Non-acceptance is handled as a complaint.
- C. There is no formal acceptance; onboarding ends at go-live or after a fixed period.

Why: The domain map puts customer acceptance inside Customer onboarding & education (decision on customer-specific setup), so acceptance needs a defined test. Remedies already sit in Customer success & accounts (decision on service credits and refunds). Sources: #1402, #1404

**2. Does every account expansion pass through setup, and does training follow acceptance there as it does for a new customer?**
Asked 2 times · Journeys: pt:journey/account-expansion, pt:journey/customer-onboarding · Would change: stages of account expansion (one stage or two); edge between Customer onboarding and Customer training delivery

- A. Only an expansion that needs new configuration, migration or integration goes through setup. Customer success & accounts asks for it and Customer onboarding & education confirms the scope. Training follows acceptance, as for a new customer. **(recommended)**
- B. Every expansion goes through setup, and training follows acceptance.
- C. Only expansions that need setup go through it, and training runs alongside setup.

Why: The setup decision is worded for a new customer. Applying it only where setup is needed avoids empty stages, and keeping the same order as onboarding gives one specification. Sources: #1403, #1405

### Recovering an at-risk account

**3. Where are an at-risk account's recovery actions agreed, their result checked and any accepted risk recorded?**
Asked 3 times · Journeys: pt:journey/at-risk-account-recovery · Would change: stage 3 gap and the stage 4 capability; owner of the recovery plan and of the accepted risk

- A. In Customer account reviews. Recovery actions are review follow-ups and the next review checks the result. A declined review or an accepted risk is recorded there with its reasons, and the team is told. **(recommended)**
- B. In a new recovery-planning capability in Customer success & accounts, which owns the plan, the result check and the accepted risk.
- C. The plan sits in Customer account reviews and the result check in Account health monitoring.

Why: Account health monitoring records health and judges nothing (its guarantee 3), so it cannot check a result. Reviews already carry follow-up actions, so no new capability is needed. Sources: #1422, #1423, #1425

**4. May recovery work start from a risk seen in a review with no at-risk flag, and may it open a support case?**
Asked 2 times · Journeys: pt:journey/at-risk-account-recovery · Would change: precondition 3 of customer-account-reviews; precondition 1 of support-request-handling or stage 3 of recovery

- A. Yes to both. A risk seen in a review counts as a flag. Customer success & accounts may open a support case for the customer, with the customer's agreement, marked as raised by it. **(recommended)**
- B. A flag is required, and support waits for the customer to raise a request.
- C. A review finding is enough, but support waits for the customer to raise a request.

Why: The graph's precedes note already lets a review find the risk. Waiting for the customer to ask defeats the point of proactive recovery. Sources: #1424, #1426

### Complaints

**5. Is a complaint recorded and measured apart from an ordinary support request, including its remedy or referral?**
Asked 2 times · Journeys: pt:journey/customer-complaint-resolution · Would change: outcome of support-performance-measurement; stage 1 and edges from stages 3 and 4 to stage 6

- A. A complaint is a support request marked as a complaint. Support performance measurement reports complaints on their own, including the remedy chosen or the dispute referral. **(recommended)**
- B. A complaint has its own record and capability, measured separately.
- C. No distinction: complaints are measured only as support requests, and outcomes are not measured.

Why: One intake keeps Customer support the single front door. Marking complaints lets Customer feedback & discovery turn them into needs, as its responsibility requires. Sources: #1510, #1511

### Support service design

**6. Does the agreed support service design govern request handling, including AI limits, escalation and promised service levels?**
Asked 3 times · Journeys: pt:journey/support-service-review · Would change: outcomes of support-request-handling, support-service-design and support-demand-planning; stage 3 inputs; a context-map row

- A. Yes. The design is an input to request handling. It sets AI answering limits and what makes a case escalated, disputed or sensitive, and is designed against the service levels in the contract register. Until the first design is agreed, a person handles every request. **(recommended)**
- B. The design sets service levels only. AI limits come from the product agent's oversight in Product Development, within the AI standards.
- C. The design is advisory: request handling does not take it as an input, and promised levels are checked only after the fact.

Why: Service levels sit in Sales & customer contracts' contract register (decision on promised service levels), so a read link to Customer support follows. The new row needs agreement from `pt-go-to-market`. The team owns its agent within the AI standards (decision on the product's AI agent). Sources: #1873, #1874, #1876

### Feedback

**7. Must feedback be in the body of feedback before the team replies to the customer about it?**
Asked 1 time · Journeys: pt:journey/roadmap-cycle · Would change: outcome of feedback-loop-closure; dependency between stages 2 and 9

- A. Yes. Feedback loop closure requires feedback collection and consolidation; feedback not yet in the body is added first. **(recommended)**
- B. No. A reply may go to any customer who gave feedback, whether or not it was consolidated.

Why: A reply that says what the team did needs the consolidated record to trace the need it fed. Sources: #1842

### Customer off-boarding

**8. Is Customer off-boarding governed directly by Business Support's privacy policy, and what happens to leaving reasons that name a contact?**
Asked 2 times · Journeys: pt:journey/customer-off-boarding · Would change: a governed_by edge; guarantee 7 of the customer-off-boarding contract

- A. It is governed directly. Reasons that name a contact stay in the off-boarding record and are passed on with the contact removed. The Customer success partner is told they were held back. **(recommended)**
- B. The policy reaches it only through the data rules, and the reasons are held back without notice.
- C. The reasons are passed on as given, and Feedback collection and consolidation handles the personal data.

Why: Off-boarding records personal reasons and customer data, and Business Support's privacy policies are a constraint every team accepts as it is (CLAUDE.md context-map rules). Needs agreement from `bss-data-management-security`. Sources: #1525, #1526

**9. In a product retirement, how are customers' environments closed?**
Asked 1 time · Journeys: pt:journey/product-retirement · Would change: retirement scenario and precondition 1 of customer-environment-closure; requires edge to customer-off-boarding; possibly stage 4

- A. The retirement opens one off-boarding case per customer in Customer off-boarding. Each closure is called for and approved per customer, as for a single departure. **(recommended)**
- B. Product succession & continuity calls for every closure at once, and one approval covers the set.
- C. Calls are made per customer, but one approval covers the set.

Why: Customer success & accounts carries out off-boarding (decision on off-boarding subdomains), and one path keeps data return and notice per customer. The approval part needs agreement from `pt-product-development` and `pt-product-evolution`. Sources: #1803

### Readiness for launch and help content

**10. Should a product launch use support and training readiness capabilities directly, or reach them only through release education readiness?**
Asked 1 time · Journeys: pt:journey/product-launch · Would change: stages of product launch

- A. Through release education readiness only. The launch stage calls that journey's result, and its capabilities stay in one place. **(recommended)**
- B. Stage 4 uses Customer training delivery and Support service design directly.

Why: Release education readiness already brings support and education ready for a release, so repeating its capabilities in launch would duplicate the specification. Sources: #1771

**11. Does the Technical Team's accessibility practice guidance cover help content and training, or does the Product Team need its own capability?**
Asked 1 time · Journeys: pt:journey/help-content-update · Would change: stage 4 gap; scope of accessibility-practice-guidance; a context-map row in both teams' maps

- A. The guidance covers help content and training, and reaches Customer onboarding & education by a new context-map row. **(recommended)**
- B. The guidance covers product interfaces only, and the Product Team adds its own capability for accessible help content.
- C. The guidance covers both, and reaches education only through Product design & UX.

Why (Architecture & Standards, which owns this): Accessibility practice in Design systems & UX practices covers any content a customer uses, help content and training included. A direct context-map row offers the guidance as a service, without a detour through Product design & UX. Needs agreement from pt-customer-experience, and the row goes in both teams' maps. Sources: #1602

### Questions owned by other teams

**12. What counts as the record of a business decision that an architecture decision is linked to?**
Asked 7 times · Journeys: pt:journey/account-expansion, pt:journey/at-risk-account-recovery, pt:journey/customer-account-review, pt:journey/customer-onboarding, … · Would change: outcome of business-decision-traceability (precondition 2, "not found"); build or manual realization

- A. Only a row in a domain map's "Decisions from review" table or a catalog entry with a stable id, which a check in code can resolve.
- B. Any document the team names, checked by a person.
- C. A decision node in the knowledge graph.

Recommendation: same decision as Architecture & Standards question 1; answer it there. The same decision as my question 1. I recommend any recorded decision with a stable id (a Decisions from review row, a team decision record or a DDR), which matches option A here. A graph decision node (C) would need a new node type first. Sources: #1407, #1427, #1509, #1524, #1528, #1838, #1877

**13. May AI send kaizen and gemba walk invitations or settle logistics with no person present?**
Asked 2 times · Journeys: pt:journey/customer-complaint-resolution, pt:journey/help-content-update · Would change: outcome of the "a person hosts and AI only helps" scenario

- A. Yes. AI sends invitations and settles logistics, and a person hosts the walk.
- B. No. AI drafts and holds invitations for a person to send.

Recommendation: same decision as Coaching & Advice question 9; answer it there. Survey question 9 covers AI sending invitations and settling logistics for a walk a person set up, with a person hosting. Sources: #1512, #1600

**14. Are Business Support's licence clearance record and the Technical Team's licence record one record or two, and which is authoritative?**
Asked 1 time · Journeys: pt:journey/customer-off-boarding · Would change: a capability's owner and specification outcome; merge of two realizations

- A. One record, kept by Business Support's licence clearance recording.
- B. One record, kept with the Technical Team's component sourcing.
- C. Two records: legal advice and component sourcing, linked by component. **(recommended)**

Why (Legal, which owns this): Legal's clearance and the Technical Team's component sourcing record hold different facts and should stay two records linked by component, each authoritative for its own. Needs agreement from tech-architecture-standards. Sources: #1527

### Parked: policy content
- None.

### Already decided
- Non-payment stop and resumption: Revenue collection & billing operations does all of it, mostly automated, including telling the customer; the Product Team does not act but can see the effect (Product Team domain map, Decisions from review; no date recorded) (#1513)
- Same decision, asked from the help content journey (#1601)

## Finance (Product Team)
93 input questions merged into 20 survey questions; the main themes are how bonus allocations are decided and handed over, and how the team's budget links to the Management Team's books and limits.

### How a team decides its bonuses

**1. Do a team's bonus allocations need consensus each period, or follow by rule from a standing bonus structure?**
Asked 4 times · Journeys: pt:journey/bonus-structure-and-payout, mgmt:journey/profit-share-bonus-payout, mgmt:journey/product-team-rebuild · Would change: stage 3 of the bonus journey; Given of the rebuilt-team TMLU scenario; a possible Technical Team capability

- A. Members agree a standing bonus structure by consensus, and only members take part; per-member allocations follow from it by rule. The period's split of the profit share across marketing, bonuses and R&D is agreed by consensus. A rebuilt team keeps the existing structure until it agrees a new one. **(recommended)**
- B. The team agrees every period's per-member allocations by consensus, with or without a standing structure.
- C. Corporate rules fix the basis; the team only applies them.

Why: The domain map delegates "decide its bonus structure within corporate rules" to the team, which points to a standing structure, not a fresh negotiation each period. Applying the same pattern to the Technical Team needs agreement from `tech-team-management`. Sources: #1441, #1228, #1202, #1444

**2. Does a stake every member shares in the bonus decision count as a personal stake under the conflict-of-interest rule, or only one member's own stake?**
Asked 2 times · Journeys: pt:journey/bonus-structure-and-payout, mgmt:journey/profit-share-bonus-payout · Would change: outcome of profit share allocation and bonus structure design; whether conflict-of-interest handling joins stage 2

- A. Only a stake particular to one member counts; a stake all members share does not stop the decision. **(recommended)**
- B. Any stake counts, so the bonus decision needs a special route, for example Business Support facilitation.
- C. Bonus decisions are exempt from the rule, and the corporate bonus rules provide the protection.

Why (Strategy & Governance, which owns this): Proposal for the content of the conflict-of-interest rule (parked under my question 3): only a stake particular to one member counts. A stake every decider shares is declared but does not stop the decision, otherwise no team could ever allocate its own bonuses. Sources: #1222, #1442

**3. Who sets the corporate bonus rules, and what does Payroll & benefits check or approve before it pays a team's allocations?**
Asked 6 times · Journeys: pt:journey/bonus-structure-and-payout, mgmt:journey/profit-share-bonus-payout · Would change: stage 1 of the bonus journey; payout outcome; whether payout stays deterministic

- A. Governance sets the rules. Payroll checks only facts (current employee, member of the team, total within the bonus portion). On a failed check it returns only the failing item, with reasons. No role approves the team's choice. **(recommended)**
- B. Role and pay frameworks in Talent acquisition set the rules, and Payroll tests each allocation against them.
- C. A role in Payroll & benefits approves every bonus payment before the money moves.

Why (Strategy & Governance, which owns this): Proposal: the corporate bonus rules are an operating rule Governance sets, while the size of the bonus portion stays with the profit participation rules in Accounting & financial reporting. Payroll checks only facts, so payout is not an approval gate on a Product Team. Payroll's checks need agreement from mgmt-human-resources. Sources: #1440, #1435, #1434, #1437, #1453, #1452

**4. Which capability hands the bonus allocations to Payroll & benefits, from which record, and what happens when no allocation or a corrected one is sent?**
Asked 9 times · Journeys: pt:journey/bonus-structure-and-payout, mgmt:journey/profit-share-bonus-payout · Would change: stage 4 capabilities; personal-data flags; a branch after stage 2; edge from Team decision record to Bonus payout

- A. Profit participation allocation keeps per-member allocations in its own record, and Bonus structure design sends them at stage 4. The team decision record holds only the structure and the split. A nil or missing allocation is reported as "nothing allocated" and the share is held. A withdrawal or correction before payment goes back through the consensus only if it changes the split. **(recommended)**
- B. The team decision record holds each member's allocation, and Bonus payout reads it.
- C. No record is kept; the hand-over to Payroll is the only copy.

Why: Option A keeps named pay out of the team register, which was proposed to hold no pay data. Payout then relies on what was sent, not on the decision record. The decision-record parts (one act or two, who confirms wording) need agreement from `pt-management`. Sources: #1436, #1443, #1446, #1451, #1448, #1221, #1445, #1447, #1449

### Setting the operating budget

**5. Is the budget drafted before Business Support's review and limit guidance, with the team's consensus only at the end?**
Asked 4 times · Journeys: pt:journey/operating-budget-setting, bss:journey/budget-planning-advice · Would change: stage order of both journeys; typed edge to budget planning advice; roles of the guidance stage

- A. The order is draft, then Business Support's advice and limit guidance on the draft, then the team's consensus. The guidance's result is an input to Operating budget planning. **(recommended)**
- B. Guidance comes first, against the current agreed budget and the published limits, and the draft follows.
- C. Guidance covers only the outside-buying limits and is not tied to any draft.

Why: Advice needs something to advise on, and Business Support enables rather than gates. The draft is the natural object, and the team's consensus stays the last step. Needs agreement from `bss-financial-advisory` and `bss-procurement-advisory`. Sources: #37, #1695, #1697, #1700

**6. Do cost, roadmap and people inputs reach the draft budget through Revenue and cost forecasting, or each by its own link to Operating budget planning?**
Asked 3 times · Journeys: pt:journey/operating-budget-setting, tech:journey/capacity-planning-practice-adoption · Would change: stages 1 to 3 of both journeys; new context-map rows; contract inputs

- A. Everything goes through Revenue and cost forecasting: capacity cost, the agreed roadmap as it stands, and the people the work needs. Operating budget planning requires only the forecast. **(recommended)**
- B. Operating budget planning takes each input directly, with a context-map row for each.
- C. Both: the forecast plus a direct reading of the agreed roadmap.

Why: Operating budget setting already routes the cost forecast through forecasting with a requires edge, and one entry point keeps the draft's inputs traceable. Needs agreement from `pt-product-development`, `pt-product-evolution` and `pt-management`. Sources: #1957, #1706, #1704

**7. Do plans that shape spending stand on one role's approval, with only the budget itself agreed by consensus?**
Asked 7 times · Journeys: pt:journey/operating-budget-setting, pt:journey/budget-revision, pt:journey/budget-tracking-and-variance · Would change: approvers and consensus preconditions in several specifications; possibly consensus stages

- A. Yes. A capacity plan, revenue expectation, results report, work match, or credit or refund within limits stands on the accountable role's approval. Nothing commits spend until the agreed budget holds it. **(recommended)**
- B. Any plan that would commit spend needs the team's consensus first.
- C. It depends on the size of the commitment, against a threshold still to be set.

Why: The 5 December 2026 decision keeps the budget and any change to it under the team's consensus. Inputs can therefore rest on a role without a second consensus. The Management Team's own routine spending (#1456) is `mgmt-team-management`'s call. Sources: #1705, #1709, #1702, #1703, #1461, #1468, #1456

**8. Is a team's agreed budget registered in the Management Team's books, and do the actuals for its comparison come back from those books?**
Asked 4 times · Journeys: pt:journey/operating-budget-setting, pt:journey/budget-tracking-and-variance, pt:journey/budget-revision · Would change: stage 6 of budget setting; bookkeeping guarantee 8; new context-map rows; precondition on remaining budget

- A. Team budget & P&L sends the agreed budget to Accounting & financial reporting as an agreed message. Revenue and cost actuals come back from the books, and remaining budget is worked out from the latest actuals. **(recommended)**
- B. The team keeps its budget itself and supplies it only when spend is reported. Revenue actuals come from the team's commercial results report.
- C. Payables registers the budget, because it reports spend against it.

Why: The domain map says the Management Team keeps the books and Payables reports spend back against each team's budget, and both need the budget on record. Needs agreement from `mgmt-finance-investor-relations`. Sources: #1701, #1707, #1471, #1458

### When the budget is not enough

**9. When a need does not fit the budget, where is the outcome recorded, and how does a team (or a new product) ask for more funding?**
Asked 7 times · Journeys: pt:journey/budget-revision, pt:journey/new-product-initial-budget, pt:journey/product-purchase-to-payment · Would change: stages 3 and 4 of budget revision; stage 2 of new product budget; owner of the funding request

- A. Budget tracking makes the drift known. A revised draft budget carries the need to the team's consensus. Budget tracking records a deferral or refusal. Extra funding goes as a separate funding request to Product portfolio management, which decides with Capital planning. **(recommended)**
- B. The decision rests on a Project management trade-off report. The funding need travels inside the product results report.
- C. Funding requests go to the Management Team's Team spending decisions.

Why: Only the budget, agreed by consensus, binds the team (5 December 2026). Capital planning holds funding envelopes for the product portfolio. Funding for products not yet profitable stays open question 4 of the domain map. Needs agreement from `mgmt-strategy-governance` and `mgmt-finance-investor-relations`. Sources: #1457, #1459, #1460, #1675, #1674, #1672, #1788

### Credits, refunds and limits

**10. How does a service credit or refund reach the team's budget comparison and its profit participation?**
Asked 3 times · Journeys: pt:journey/budget-tracking-and-variance · Would change: stage 2 of budget tracking; whether Credit and refund advice stays in it; a scenario on profit participation

- A. Once issued, it reaches the team from the books as a cost that reduces net subscription profit. Credit and refund advice leaves stage 2. **(recommended)**
- B. The cost reaches Team budget & P&L when Customer success & accounts decides it, before it is issued.
- C. Credit and refund advice supplies the cost and its effect on profit participation, with a new context-map row.

Why: Revenue collection & billing operations issues credits, and Accounting & financial reporting owns the profit participation rules (recorded decisions). Exactly how they count is `mgmt-finance-investor-relations`'s to confirm. Sources: #1464, #1466, #1470

**11. Where is a limit checked, and what follows when planned buying, a contract or a credit is above it?**
Asked 3 times · Journeys: pt:journey/operating-budget-setting, pt:journey/budget-revision, pt:journey/budget-tracking-and-variance · Would change: owner of the limit check; above-limit scenarios; stages of over-limit journeys

- A. Each limit has one check, against the value published in the service catalog, and the others call it. Above a limit the team may plan the item, but the Management Team decides it, as for signature. **(recommended)**
- B. Each capability keeps its own check of the same limit.
- C. Above-limit buying is simply refused until the team changes the plan.

Why: Governance sets the limits and Business Support publishes them. One check avoids three answers to one question. The domain map already routes contracts above the signature limit to the Management Team. Needs agreement from `mgmt-strategy-governance`. Sources: #1696, #1462, #1469

### Buying and vendors

**12. Does Outside service contracting receive the signature result for a vendor contract, and does a provider become a team vendor only once signed?**
Asked 2 times · Journeys: bss:journey/contract-request-to-signature, bss:journey/recruiting-partner-engagement · Would change: a scenario and operation in outside service contracting; stage 4 of the recruiting partner journey

- A. Yes to both. The result (signed, or returned with reasons) goes to Outside service contracting, as it does for customer contracts. Team vendor management moves after the signature stage. **(recommended)**
- B. Team vendor management also keeps providers under consideration, so it stays at stage 4.
- C. The result goes only to Team vendor management.

Why: The precondition and error code already file a vendor only on a signed contract. The team that buys needs to learn of a refusal by a recorded route. Sources: #140, #419

**13. How does a team deal with vendors every product depends on: checking for them, choosing them, buying shared components, and leaving them at a product's end?**
Asked 6 times · Journeys: pt:journey/outside-service-contracting, mgmt:journey/product-financial-wind-down, pt:journey/team-vendor-exit, pt:journey/product-purchase-to-payment · Would change: stage 1 of outside service contracting; stage 3 of wind-down; owner of shared purchases; new context-map rows

- A. Procurement publishes which vendors are shared, and teams and advisers read that. A team considers shared vendors first but is not bound to them. Procurement buys and exits shared vendors. A product's end leaves them untouched. **(recommended)**
- B. A team must use a shared vendor where one covers the need.
- C. Each team settles its own share of a shared vendor at the product's end, with a Procurement capability added to stage 3.

Why: Procurement holds shared vendor contracts and their exit planning (recorded decision), and activities for the corporation belong to the Management Team. Whether the Sourcing analyst's choice stands alone (#1722) is `tech-architecture-standards`'s call. Needs agreement from `mgmt-shared-operations`. Sources: #1146, #1716, #1721, #1722, #1882, #1791

**14. Are the vendor security check, security risk assessment, privacy check and sanctions screening conditions of a vendor choice or signature, or advice a team may ask for?**
Asked 4 times · Journeys: pt:journey/outside-service-contracting · Would change: requires or precedes edges; stage 2 order; scenarios that stop contracting or restart selection

- A. Conditions where a published security or privacy policy or the law requires them. The vendor assessment feeds the risk assessment, and a failed check ends the selection.
- B. Advice only; the team decides.
- C. Conditions only above a risk threshold still to be set.

Recommendation: same decision as Data Management & Security question 12; answer it there. Whether security and privacy checks come before a vendor choice and feed contract terms is the decision in question 12. Sanctions screening belongs to mgmt-risk-compliance. Sources: #1710, #1711, #1720, #1723

**15. Does Business Support's procurement advice hand over advice only, with the team drafting and adopting its own dependency and exit plans?**
Asked 4 times · Journeys: pt:journey/team-vendor-exit, pt:journey/outside-service-contracting · Would change: which capability owns the draft exit plan; whether vendor dependency advice stays in six journeys; possibly a new guidance capability

- A. Advice only. Team vendor exit planning drafts and approves the plan. For a vendor already failing, Renewal and exit advice covers the way out. **(recommended)**
- B. Business Support drafts the dependency assessment and exit plan, and the team adopts it.
- C. Vendor dependency advice is dropped, and its uses move to Renewal and exit advice.

Why: Business Support advises and does not act for a team. The domain map gives vendor management to the team itself. Who writes and approves standing selection guidance (#1717) needs agreement from `bss-procurement-advisory`. Sources: #1717, #1879, #1880, #1881

### Questions from other domains raised in Finance journeys

**16. Does Business Support advice marked AI-autonomous reach a team before a person has reviewed it, and what follows if a later review finds it wrong?**
Asked 4 times · Journeys: pt:journey/budget-tracking-and-variance, pt:journey/operating-budget-setting, pt:journey/outside-service-contracting, pt:journey/product-purchase-to-payment · Would change: modes and approval moments of four advice capabilities; correction scenarios

- A. Routine advice goes out first and is reviewed after. A wrong item is corrected and the team is told.
- B. A person reviews before the advice reaches the team (AI-led and human-approved). **(recommended)**
- C. Before review only where advice states security criteria, legal conclusions or limits.

Why (Financial Advisory, which owns this): For Financial Advisory, a person should review advice before it reaches a team. A team acts on budget, expense and spend advice straight away, so fixing it after the fact costs more than reviewing it first. This matches my own survey's recommendations (questions 4 and the profit-participation question), which keep review before issue. The other three domains (bss-procurement-advisory, bss-data-management-security, bss-legal) still have to give their own answers. Sources: #1465, #1698, #1712, #1781

**17. Is licence advice a service a team chooses to ask for, where does it sit, and is its record the same as the Technical Team's licence record?**
Asked 5 times · Journeys: pt:journey/product-purchase-to-payment, pt:journey/team-vendor-dispute · Would change: stage 2 order and status; capability owner; callers of the tool design; one record or two

- A. Optional service in Intellectual property support. The asking role sends its own request. There is one licence record, kept by the Technical Team.
- B. Required before a component is bought or shipped. It sits in Contract support, and the IP recorder takes requests.
- C. Optional, in Contract support, with two records kept apart.
- E. Optional service in Intellectual property support; the asking role sends its own request; two records linked by component, Legal's clearance and the Technical Team's licence record. **(recommended)**

Why (Legal, which owns this): Licence advice is IP work offered on request (Legal survey question 6), while the licence's obligations bind whether or not advice is asked; keeping the record split matches Legal's answer on the licence record. Needs agreement from tech-architecture-standards. Sources: #1782, #1783, #1784, #1785, #1878

**18. Where is it recorded which products depend on which AI model, and how does a model change notice reach a team's buying and SRE?**
Asked 4 times · Journeys: pt:journey/budget-tracking-and-variance, pt:journey/team-vendor-exit · Would change: model provider watch guarantee 1; stage 1 of team vendor exit; possibly a new capability

- A. Each Product Team records its own models with the components it ships. The notice goes to Product engineering, which passes it on inside the team. **(recommended)**
- B. The Technical Team's recommendation and adoption register holds it.
- C. The notice also goes directly to Purchasing & outside services and SRE, with a new context-map row.

Why: Recorded decisions give the Product Team the record of the components it ships, and give each team its own AI risk. Inside a domain, subdomains may share a model. Needs agreement from `tech-ai-agent-engineering`. Sources: #1472, #1889, #1890, #1891

**19. When an outside provider is involved (billing, well-being, counsel), is it a bought tool Durion operates, or work handed to the provider?**
Asked 5 times · Journeys: pt:journey/outside-service-contracting, pt:journey/product-purchase-to-payment, pt:journey/new-product-initial-budget, pt:journey/bonus-structure-and-payout · Would change: provider in the graphs; owner of subscription set-up; one or two counsel relationships

- A. Billing is a bought service Durion operates, and well-being and counsel are handed to providers. One counsel relationship sits in `bss-legal`. **(recommended)**
- B. Billing collection is handed to the provider as well.
- C. Every case is decided on its own sourcing proposal.

Why (Finance & Investor Relations, which owns this): Billing is a bought service Durion operates (our question 5); well-being and counsel are for mgmt-human-resources and bss-legal to confirm. Sources: #1718, #1719, #1790, #1677, #1454

**20. Do capabilities that touch people's records or early drafts keep their own record, or work from one system of record?**
Asked 5 times · Journeys: pt:journey/new-product-initial-budget, pt:journey/budget-revision, pt:journey/product-purchase-to-payment · Would change: owners and personal-data flags; whether some capabilities have a record or tool at all

- A. People data stays in the Management Team's employee record, and others read it or receive aggregates. Mediation checks keep nothing. Drafts sit in the proposing team's ontology repository.
- B. Each team keeps its own records, like TMLUs, with a record-keeping capability where needed. **(recommended)**
- C. Decide each case separately.

Why (Human Resources, which owns this): Teams keep their own TMLUs, and Technical Team assessments stay with that team (my question 9), so option A's single people record in the Management Team goes too far; Human Resources keeps only the employee record. Where drafts sit belongs to pt-product-ontology. Sources: #1676, #1463, #1792, #1793, #1678

### Parked: policy content
- Whether team-allocated bonuses count in the regular rate of pay for overtime (US federal FLSA; legal reading by `bss-legal`; needs the list of overtime-exempt roles) (#1438)
- What a reset of emergency (break-glass) access consists of after a use (#1708)

### Already decided
- None in full. Recorded decisions narrow survey questions 2 (Governance sets the conflict-of-interest rule), 11 (credits fall under the team pricing limit) and 13 (Procurement holds shared vendors, including exit planning).

## Go-to-Market (Product Team)
79 input questions became 20 survey questions; the main theme is the path from a won customer to an active, billed subscription, and where pricing meets central billing.

### Customer contracts and trade screening

**1. Where does the delegated authority to sign a customer contract within the limit sit, and which capability sends an above-limit contract to Governance?**
Asked 2 times · Journeys: bss:journey/contract-request-to-signature, pt:journey/lead-to-signed-contract · Would change: owner of signature routing; stages 6 and 7; within-limit scenario

- A. With the team that owns the contract: Product Team Contract signature routing checks the limit, signs within it and sends above-limit contracts to Governance; Business Support's Signature routing only checks the draft and sends it back **(recommended)**
- B. With Business Support's Delegated contract signatory, who signs within the limit for the team; the Product Team capability is removed
- C. Shared: Business Support checks the limit and routes, the team signs within it

Why: The operating model reserves only signature above delegated limits, so within-limit signature is the team's; Business Support drafts and enables rather than gates. Needs agreement from bss-legal and mgmt-strategy-governance. Sources: #126, #141

**2. At what point in a sale does a trade-screening result bind, and what follows from a blocked or pending result?**
Asked 5 times · Journeys: pt:journey/lead-to-signed-contract, pt:journey/self-service-subscription · Would change: order of stages 2, 3 and 7; screening, negotiation and billing outcomes

- A. A condition of signing and of activation: negotiation may go on while a match is pending; a blocked result binds and the opportunity is closed; Sales & customer contracts receives the result **(recommended)**
- B. A condition of agreeing terms: no negotiation until the result is clear
- C. A condition of activation only: terms may be agreed and signed before the result
- D. Advice only: the team decides by consensus what to do on an adverse result

Why: Compliance owns screening (decision in the Product Team domain map), and a legal obligation is a constraint the team accepts as it is. Self-service sign-ups then wait for a clear result before billing; the context-map row moves to Sales & customer contracts. Sources: #1603, #1604, #1605, #1606, #1860

### From signed contract to active subscription

**3. How is a won customer's subscription taken, put in place in the billing service and activated, and what happens if activation fails?**
Asked 9 times · Journeys: pt:journey/lead-to-signed-contract, pt:journey/price-and-plan-change, pt:journey/self-service-subscription · Would change: stages 6 to 8; Subscription order handling, Payment terms, Billing integration and Handover outcomes

- A. The order is taken on a signed contract in the register; payment terms are then set; Subscription order handling activates once a payment method is usable and puts the subscription in place; Billing integration operation only keeps the integration running; a failed activation leaves the order taken and not active, the customer still won, and Customer success & accounts told **(recommended)**
- B. Same states, but Billing integration operation puts the subscription in place on an order from Subscription order handling
- C. Activation waits until central billing has collected the first fee; the account handover starts only on an active subscription
- D. Taking and activating stay one step, with payment terms as an input of the order

Why: Pricing & subscriptions holds subscriptions and DevOps holds the embedded integration (domain map), so putting a subscription in place is a commercial act. A taken-not-active state breaks the circular preconditions and gives failures a place. Needs agreement from pt-product-development and mgmt-finance-investor-relations. Sources: #1608, #1610, #1611, #1612, #1613, #1614, #1615, #1758, #1859

**4. Is billing and collection work Durion does with a bought billing service, or work handed to the billing provider, and may a self-service first fee run with no person present?**
Asked 5 times · Journeys: pt:journey/contract-amendment, pt:journey/lead-to-signed-contract, pt:journey/price-and-plan-change, pt:journey/self-service-subscription · Would change: provider of the billing capabilities; hand-over outcomes; callers of two operations

- A. Durion's own work with a bought service (provider in-house, realization buy); a self-service first fee runs unattended **(recommended)**
- B. Durion's own work with a bought service; a person stays in the session for invoicing and collection
- C. Work handed to the provider (provider third-party, provider hand-over); Durion handles only what the provider hands back

Why (Finance & Investor Relations, which owns this): Billing is Durion's own work on a bought service (our question 5), and a self-service card or prepayment first fee needs no person present since there is no customer credit. Needs agreement from pt-go-to-market. Sources: #1497, #1616, #1759, #1862, #1861

### Prices, plans and the billing service

**5. Where is the line between the Product Team's Billing service configuration and the Management Team's capability of the same name?**
Asked 5 times · Journeys: pt:journey/price-and-plan-change, mgmt:journey/product-billing-setup · Would change: owner of one capability; stage 6; scenario for a price going live

- A. The team agrees and publishes its prices and plans; Revenue collection & billing operations configures them as a service, without re-checking the price; the team's capability becomes the hand-over of agreed prices **(recommended)**
- B. The team sets up its own plans and prices in the billing service; Management configures only account, tax, payment and attribution settings
- C. The team prepares the change and Management approves its technical correctness only

Why: The Management decision "Is the standard billing service part of the finance system?" puts its configuration and data in Revenue collection & billing operations. A re-check of the price at configuration would be an approval gate, which the context-map rules exclude; how Management approves and confirms its own change stays with mgmt-finance-investor-relations. Sources: #1747, #1751, #1748, #1749, #1750

**6. Which pricing matters need the team's consensus, and must the service levels a plan offers be confirmed before the team agrees it?**
Asked 2 times · Journeys: pt:journey/price-and-plan-change · Would change: second scenario of Price setting and Plan design; a possible stage before stage 5

- A. Every new price, plan and price change is agreed by consensus; SRE confirms the plan's service levels can be kept before the team agrees it **(recommended)**
- B. Consensus for new plans and list prices only; the Pricing steward sets discounts and promotions within the limit alone
- C. Every price by consensus; no prior confirmation of service levels

Why: The operating model delegates pricing to the team as a team decision. SRE reads promised service levels from the contract register (Product Team decision), so it is the natural place to confirm them. Sources: #1752, #1754

**7. How does Price setting treat the team pricing limit while it has no value, and when a preferred price falls outside it?**
Asked 3 times · Journeys: pt:journey/price-and-plan-change · Would change: stage 4 capabilities; Price setting outcome; whether stage 4 blocks stages 5 to 7

- A. The check is Price setting's own step at stage 4; with no value set, prices stand and are re-checked once a value is published; a price outside the limit goes to Governance as a request **(recommended)**
- B. No price stands until the limit has a value; a price outside it is simply not used
- C. Governance publishes a provisional limit now; a price outside it goes to Governance as a request

Why: Blocking every price would stop every sale while open question 1 of the domain map stays open. A request route keeps Governance's reserved authority without a routine gate. Needs agreement from mgmt-strategy-governance. Sources: #1753, #1756, #1757

### Business analytics

**8. What must the team's analytic findings record about their basis: baselines with no agreed measures yet, a new product with no history, and the method and version used?**
Asked 3 times · Journeys: bss:journey/analytics-method-lifecycle, pt:journey/sales-channel-review · Would change: Channel performance and Data preparation outcomes; stage 1 of channel review; stage 6 of the method lifecycle

- A. Every finding records the method and version; baselines are recorded as starting values with no judgement; for a new product, stage 1 produces market evidence and baselines; a retired method is a notice, and work in progress may finish marked as such **(recommended)**
- B. No baselines before measures are agreed; stage 1 is skipped for a new product; a retired method stops work in progress
- C. Findings record nothing about method; Business Support tracks method use

Why: The team produces its own analysis using Business Support's methods (domain map), so it should be able to show which method it used. Needs agreement from bss-marketing-analytics-enablement. Sources: #14, #1852, #16

**9. Does a role review the team's analytic outputs, before they are used or afterwards?**
Asked 2 times · Journeys: pt:journey/price-and-plan-change, pt:journey/new-product-proposal · Would change: Usage analysis review scenario; guarantee 2 of Market and competitor analysis

- A. Outputs that inform a decision (positioning, pricing, an opportunity assessment) are approved by the Business analyst first; routine usage insights are reviewed afterwards **(recommended)**
- B. Every output is approved before use
- C. No review: the team's judgement when it uses them is the only check

Why: This keeps a person over decisions while letting routine AI-autonomous work run, and it matches how Customer analysis is already reviewed. Needs agreement from pt-customer-experience. Sources: #1755, #1684

### Product launch

**10. Who makes the launch decision, what counts as each area being ready, and does Product launch coordination review the launch afterwards?**
Asked 5 times · Journeys: pt:journey/product-launch · Would change: Launch coordination and help content outcomes; stage 4 and 6; a context-map row

- A. The team decides go or no-go by consensus; each area (sales, support, education) confirms its own readiness explicitly; if one is not ready the team decides to wait or go without it; Launch coordination is on stage 6 **(recommended)**
- B. The Product marketer decides; readiness is read from the state of each area's material
- C. The team decides; readiness is read from state; a not-ready area always means waiting

Why: Launch coordination's guarantee 2 says Marketing never confirms another area's readiness, so the other areas need an explicit act. Needs agreement from pt-customer-experience for the education confirmation. Sources: #1772, #1773, #1768, #1770, #1774

**11. Through what channel does approved help content reach customers, and where is its accessibility checked?**
Asked 4 times · Journeys: pt:journey/marketing-campaign, pt:journey/product-launch, pt:journey/product-positioning · Would change: help content approval outcome; owner of an accessibility check

- A. Through the customer support desk's help centre; accessibility checked in Customer onboarding & education when content is approved
- B. Through the product itself; accessibility checked by extending Product design & UX's Accessibility design
- C. Through several channels chosen per content; a new accessibility capability
- E. Help centre and in-product help, published from one source; accessibility checked in Customer onboarding & education when content is approved, using Product design & UX's Accessibility design and the Technical Team's accessibility guidance. **(recommended)**

Why (Customer Experience, which owns this): Proposal: same channel answer as the other help content questions, and the check sits where content is approved. Whether the Technical Team's guidance covers help content is my survey's question 11, owned by tech-architecture-standards. Sources: #1632, #1775, #1779, #1769

### Marketing and brand

**12. Do the corporate brand's rules bind a product brand, and when does a product brand stand as the team's?**
Asked 2 times · Journeys: pt:journey/product-positioning · Would change: Product brand management outcome; a possible requires edge to Team decision record

- A. Corporate brand rules do not bind a product brand; the brand stands once the team's consensus is recorded in the Team decision record **(recommended)**
- B. Only a short set of corporate rules binds (for example how Durion is named); the brand stands on consensus alone
- C. Corporate brand rules bind product brands in full

Why: The Management decision on Brand & corporate communications keeps product brands with Product Teams. Tying the brand to the recorded decision matches how other consensus results stand. Needs agreement from mgmt-strategy-governance. Sources: #1777, #1778

**13. How is a campaign funded before there is a profit share, and is a campaign purchase checked against the marketing fund or the operating budget?**
Asked 3 times · Journeys: pt:journey/marketing-campaign · Would change: stage 1 of the campaign journey; Marketing fund and Product purchasing outcomes

- A. The operating budget may fund campaigns until a profit share exists; a purchase paid from the fund is checked against the fund; committing the fund is part of agreeing the profit-share split **(recommended)**
- B. No campaign until there is a profit share; each commitment of the fund is its own consensus decision
- C. The operating budget always funds campaigns; the marketing fund adds to it

Why (Finance, which owns this): Proposal: until a profit share exists, only the agreed operating budget binds the team, so it can fund campaigns. Once there is a fund, a purchase paid from it is checked against the fund, and agreeing the split by consensus commits it, so no second consensus is needed. Funding for products not yet profitable stays open question 4 of the domain map. Sources: #1629, #1630, #1631

**14. What happens to existing customers, and to marketing, when the team changes a price, a plan or a sales channel?**
Asked 3 times · Journeys: pt:journey/lead-to-signed-contract, pt:journey/sales-channel-review · Would change: stage 7 of price change; stages of channel review; Campaign management contract

- A. Existing customers keep their terms until renewal; Customer success & accounts tells them and moves them at renewal; Pricing & subscriptions makes the subscription change; Campaign management takes the published prices and channels as an input **(recommended)**
- B. A new capability in Pricing & subscriptions tells and moves subscribers at once; marketing is not tied to channel changes
- C. Subscription order handling tells and moves subscribers; existing customers move at once

Why: Customer success & accounts already holds renewals and customer relationships (domain map), and the contract register binds what the team owes until renewal. Needs agreement from pt-customer-experience. Sources: #1609, #1853, #1855

### Account expansion

**15. How does an account expansion pass through Sales & customer contracts and Subscription order handling, and when does the opportunity end?**
Asked 5 times · Journeys: pt:journey/account-expansion, pt:journey/contract-amendment · Would change: stage 1 and 4 to 5 of both journeys; Account expansion and Subscription order handling outcomes

- A. A self-service upgrade within the plan's rules goes straight to Subscription order handling; a negotiated expansion is one request with any renewal; setup is agreed before the subscription changes; the opportunity ends on signature and change, or on failure; pursuing one that commits capacity needs consensus **(recommended)**
- B. Every expansion, self-service included, runs through Account expansion; the opportunity ends when handed to Sales; the Customer success partner decides alone
- C. As A, but setup may be refused after the change, which is then reversed

Why: Agreeing setup first avoids a reversal no capability offers. Capacity commitments are team matters under the operating model. Needs agreement from pt-customer-experience. Sources: #1406, #1493, #1494, #1495, #1496

### Chargebacks and claims

**16. Which Product Team capability supplies chargeback evidence at stage 2 of the card chargeback journey?**
Asked 1 time · Journeys: mgmt:journey/customer-dispute-claim · Would change: capability at stage 2 of mgmt:journey/card-chargeback; Customer dispute referral outcome

- A. A new evidence-supply step in Sales & customer contracts, drawn from the contract register; Customer dispute referral still never refers a chargeback **(recommended)**
- B. Customer dispute referral, with a new guarantee for supplying evidence only
- C. A Customer success & accounts capability

Why: The Management decision on where chargebacks end keeps chargebacks routine in Revenue collection; evidence is a supply, not a referral. Who supplies it is parked as a role question in the Management domain map. Needs agreement from mgmt-risk-compliance and pt-customer-experience. Sources: #712

**17. How does Disputes & claims take over a chargeback the billing provider hands back?**
Asked 5 times · Journeys: pt:journey/customer-dispute-referral · Would change: receiving capability; stage 2 of two journeys; mode; when the books are touched

- A. Lawsuit and claim intake records it as a claim on the hand-back alone; a coordinator may only send the file back for correction; the books change at the claim's outcome **(recommended)**
- B. Escalated chargeback takeover makes the claim itself after a coordinator's approval; reversed revenue passes to the books on acceptance
- C. As B, but a refused takeover returns the chargeback to Revenue collection & billing operations

Why (Risk & Compliance, which owns this): The recorded decision makes the billing provider's hand-back itself the moment a chargeback becomes a legal claim, so intake must record it on the hand-back alone. An approval that could refuse the takeover (B or C) would reopen a test the Management Team has already settled. The books change once the claim's outcome is known, and Accounting needs to confirm that (needs agreement from mgmt-finance-investor-relations). Sources: #1514, #1515, #1516, #1517, #1518

### Questions for other teams raised in these journeys

**18. Do vendor security, privacy, risk and sanctions checks bind a vendor choice or signature, and who buys a component the Technical Team sources for shared use?**
Asked 4 times · Journeys: pt:journey/lead-to-signed-contract, pt:journey/price-and-plan-change, pt:journey/contract-amendment, pt:journey/self-service-subscription · Would change: purchasing and signature outcomes; purchase owner; stages of outside-service journeys

- A. The checks are conditions of a vendor choice; shared components are bought in the Management Team's procurement; teams reach evaluation by request
- B. The checks are advice only; each team that adopts a shared component buys it
- C. Security and sanctions checks bind, the others advise; Technical Team recommends, Management buys
- E. Security, privacy and sanctions checks bind the vendor choice and the others advise; the Technical Team recommends a shared component, the Management Team buys it, and teams reach evaluation by a service request. **(recommended)**

Why (Procurement Advisory, which owns this): Proposal: close to C, but Business Support's privacy policy binds as much as its security policy does. Kept the same as my answer to mgmt-strategy-governance/16. Needs agreement from mgmt-shared-operations and bss-data-management-security. Sources: #1617, #1760, #1498, #1863

**19. Where personal data appears in these capabilities, is it kept to the minimum in the owning area's own store and passed on only in aggregate?**
Asked 8 times · Journeys: bss:journey/data-quality-issue, pt:journey/marketing-campaign, pt:journey/contract-amendment, pt:journey/self-service-subscription · Would change: personal-data flags; data-quality, usability, mediation and people-risk outcomes

- A. Yes: a data-quality report carries no personal data; usability material stays in Product design & UX's store; nothing is kept of a mediation check; people-risk trends arrive in aggregate **(recommended)**
- B. Shared stores are allowed with access rules: usability material in the research repository; a data-quality report may hold personal data
- C. Decide each case separately

Why (Data Management & Security, which owns this): Data minimisation in the owning area's own store, with only aggregates passed on, keeps personal-data flags few and access simple. Each owning agent must confirm its own part (mediation with bss-coaching-advice, people-risk trends with mgmt-risk-compliance). Sources: #157, #1633, #1776, #1780, #1499, #1864, #1500, #1865

**20. Does one advisory finding reach the owning team once, and what counts as a business-decision record that an architecture decision can link to?**
Asked 2 times · Journeys: pt:journey/customer-dispute-referral, pt:journey/sales-channel-review · Would change: which capability notifies; business-decision traceability outcome and realization

- A. One notice from Dependency watch tooling, which Vulnerability tracking reads; the Team decision record, in a form a check can resolve **(recommended)**
- B. Two notices from two places; any recorded team decision, checked by hand

Why (Delivery Practices & Tooling, which owns this): Dependency watch tooling is pipeline tooling in CI/CD practices & pipeline tooling, so one notice from it, which Vulnerability tracking reads, avoids duplicate alerts to the team. What counts as a business-decision record is my survey's question 9 and needs agreement from tech-architecture-standards; whether Vulnerability tracking reads the notice needs agreement from bss-data-management-security. Sources: #1519, #1856

### Parked: policy content
- None. No input question asked only for a rate, a threshold or a policy text.

### Already decided
- Subscription payment terms keeps no part in stopped service: Revenue collection & billing operations stops and resumes service and tells the customer (Product Team and Management decision on non-payment; no date recorded in the table) (#1607)

## Management (Product Team)
61 input questions become 20 survey questions; the main theme is which team steps are conditions, and which only come in the usual order, in hiring, TMLUs, removal and consensus.

### Hiring: approvals, stops and hand-overs

**1. In a Product Team, who approves the membership need and the role description, and may the selection be delegated to one member?**
Asked 3 times · Journeys: pt:journey/member-hiring · Would change: outcome of need identification, vacancy definition and member selection; possibly stage 3

- A. The Membership coordinator approves the drafted need. The role description is agreed within the team's consensus to open the vacancy. The selection is always collective, never delegated. **(recommended)**
- B. The need and the role description each need their own team consensus, besides the consensus to open the vacancy.
- C. A team may delegate the need, the role description and the selection to one member under recorded delegated authority.

Why: The 5 December 2026 decision names opening the vacancy as the only consensus before selection, so the role description belongs inside it. The operating model delegates selection to the team as a whole, so it stays collective. Sources: #1653, #1655, #1656

**2. When a planned hire cannot go ahead, where does the hiring journey go?**
Asked 3 times · Journeys: pt:journey/member-hiring · Would change: stages (branches after stages 2 and 6); a new selection scenario; an undecided code becomes declined or not-ready

- A. "Does not fit" ends the journey; the team may start again from the need. A decline at intake or a withdrawal returns to selection at stage 5, then to sourcing if no candidate is left. Corporate procedures bind at intake only once published as conditions. **(recommended)**
- B. Every stop ends the journey; the team starts again from the need.
- C. "Does not fit" leads to a budget revision or a funding request; a decline or withdrawal returns to sourcing at stage 4.

Why: The 5 December 2026 decision stops the vacancy on "does not fit" and rejected changing the budget first. The 4 December 2026 decision limits declining at intake to published conditions. Needs agreement from `mgmt-human-resources` on the intake side. Sources: #1648, #1651, #1652

**3. What crosses to Talent acquisition before the selected hire is handed over, and how does the applicant record reach Human Resources?**
Asked 3 times · Journeys: pt:journey/member-hiring, mgmt:journey/new-hire-employment, bss:journey/applicant-record-lifecycle · Would change: stage 3 and stages 6–7; a new context-map link in two teams' maps

- A. Nothing crosses when the vacancy opens. The team's hand-over triggers a direct transfer of the selected person's applicant record from Candidate screening support to Human Resources, on a new link. **(recommended)**
- B. A notice of the opened vacancy goes to Talent acquisition. The applicant record travels inside the team's hand-over.
- C. A request to open the vacancy goes to Talent acquisition first. The applicant record goes to Human Resources only after the offer is accepted.

Why: Nobody approves a team's vacancy (5 December 2026), so no message is needed then. A direct transfer keeps personal data out of the team's hand-over. Needs agreement from `mgmt-human-resources` and `bss-people-enablement`. Sources: #1641, #1645, #1657

**4. What part do Business Support's hiring services play in a team's hiring?**
Asked 4 times · Journeys: pt:journey/member-hiring · Would change: roles at stages 3 and 5; one screening scenario; whether a cross-domain contract exists for recruiting-partner services

- A. Business Support equips the team before each stage (aligned materials, training, screening, partner sourcing) and takes no part in the selection. Any reference check is part of the team's selection. Partner services reach Membership & hiring. **(recommended)**
- B. Business Support's roles take part at stages 3 and 5 as advisers. A reference check is part of preliminary screening.
- C. As A, but recruiting-partner services reach Purchasing & outside services, since they are bought.

Why: Business Support enables rather than gates, and the choice of person stays with the team (4 December 2026). Reference checks in screening need agreement from `bss-people-enablement`. Sources: #1638, #1639, #1640, #1642

### Rebuilding a team

**5. What say do the remaining members of a team being rebuilt have in who joins?**
Asked once · Journeys: pt:journey/team-rebuild, bss:journey/new-team-hiring-readiness · Would change: outcome of team-rebuild cooperation; possibly a consensus stage

- A. They are consulted and may object with reasons. Product portfolio management must answer an objection on record but still decides. **(recommended)**
- B. They agree each new member by consensus, as in ordinary hiring.
- C. They are told only; Product portfolio management decides alone.

Why: The domain map gives forming and rebuilding a team to Product portfolio management. Consultation with a recorded answer keeps the members' knowledge in play without moving that decision. Sources: #287

### Which team outcomes need consensus

**6. When does an outcome rest on the team's consensus as a precondition, rather than only following it in order?**
Asked 6 times · Journeys: pt:journey/bonus-structure-and-payout, pt:journey/sales-channel-review, mgmt:journey/new-venture-to-running-team, bss:journey/kaizen-gemba-walk, … · Would change: edges become requires, with not-ready codes; outcomes of work planning, process improvement and walk sharing

- A. Consensus is a precondition wherever the outcome binds the team: bonus allocations, sales channels, a product proposal, a process change. A lesson adopted at a walk is that agreement. Offering to show an agreed change, and a member's own planned work, need none. **(recommended)**
- B. Consensus is a precondition of every outcome named in a contract, including each work plan and each offer to show a change at a walk.
- C. Consensus stays an ordering only; a contract states it as an input fact with no error code.

Why: The operating model makes consensus how a team decides. A requires edge makes the binding cases checkable without adding a second consensus where one already happened. The Management journey takes the team's proposal as an input, not a stage. Sources: #189, #191, #1020, #1439, #1798, #1854

**7. What does the Team decision record hold, and what happens when a decision rested on wrong information?**
Asked 3 times · Journeys: mgmt:journey/cross-team-emergency, pt:journey/member-disagreement-resolution, pt:journey/work-planning-cycle · Would change: outcomes of team decision record, progress tracking and trade-off reporting; build or manual realization

- A. It holds every decision that binds the team, including those received (an emergency decision), each with a stable id others can link to. Wrong progress found later is corrected on record, members are told, and the decision is reopened only by consensus. **(recommended)**
- B. It holds the team's own consensus decisions only; received decisions stay in their sender's record. A correction is noted but nothing is reopened.
- C. As A, but a correction reopens the decision automatically.

Why: A team without managers needs one place for what binds it. Stable ids make an architecture decision's link checkable in code, which supports the proposed build. Sources: #696, #1634, #1896

### TMLUs

**8. How is a TMLU agreed and revised, and what part does the member play?**
Asked 3 times · Journeys: pt:journey/tmlu-agreement, pt:journey/member-removal, bss:journey/tmlu-establishment-for-new-member · Would change: stages of four journeys; a precondition of TMLU record keeping; a disagreement scenario

- A. The member and the team negotiate it, then the team agrees it by consensus, the member deciding with the others. It is recorded only after. Revisions follow the same route; if the member disagrees, the consensus-failure route applies. **(recommended)**
- B. The member and the colleagues affected agree it; no team consensus is needed before recording.
- C. The team agrees it by consensus; the member is consulted but is not a decider on their own TMLU.

Why: The TMLU is the member's agreement with the team, so both sides must agree. Using one route for first TMLUs and revisions removes the gap in reallocation, exchange and long-absence cover. Sources: #1664, #1665, #1893

**9. Is Business Support's TMLU facilitation told that a facilitated first TMLU has been recorded?**
Asked once · Journeys: bss:journey/tmlu-establishment-for-new-member · Would change: stage 4 and its hand-over to quarterly review; one record-keeping outcome

- A. Yes: an event carrying the fact only, never the content, from TMLU record keeping. **(recommended)**
- B. No: Business Support's part ends at the negotiation.

Why: Teams keep their own TMLUs, and a fact-only event respects that while letting Business Support close its facilitation. Needs agreement from `bss-coaching-advice`. Sources: #485

### Resolution before removal or escalation

**10. Must resolution be tried before a team escalates an unfulfilled commitment or decides a member's removal?**
Asked 4 times · Journeys: pt:journey/member-removal, bss:journey/tmlu-commitment-dispute, bss:journey/escalation-support · Would change: stages (stage 1 a condition); precedes becomes requires; not-ready scenarios

- A. The team's own step is a condition: a TMLU review or direct renegotiation must precede a removal or escalation. Business Support's coaching stays offered, never a condition. **(recommended)**
- B. Nothing is a condition; resolution comes in the usual order and the team records what it tried.
- C. Conflict coaching must also have been tried, and the Management Team may send an escalation back for it.

Why: The team can require its own steps of itself, but Business Support enables rather than gates. Whether the Management Team may send an issue back needs agreement from `mgmt-strategy-governance`. Sources: #474, #475, #1658, #1663

**11. How does a team ask Business Support for help in a disagreement, and who may ask?**
Asked 3 times · Journeys: bss:journey/consensus-facilitation, bss:journey/tmlu-commitment-dispute, pt:journey/member-removal · Would change: a fourth kind of help in the request capability; stage starts; who is coached

- A. Every request goes through Facilitation and mediation requests, which gains a check of remaining steps. The Consensus facilitator may also offer it after a failed facilitation. Any member may ask alone. **(recommended)**
- B. A check of remaining steps is only offered by the Consensus facilitator. Coaching needs every person in the disagreement to ask.
- C. Requests may also go straight to Business Support's coaching capability, outside the team's request capability.

Why: One request route keeps the team as the customer and makes each stage start from a known message. Who may be coached needs agreement from `bss-coaching-advice`. Sources: #88, #477, #1659

**12. In a member removal, when is the removal raised, and how is the TMLU review handled?**
Asked 3 times · Journeys: pt:journey/member-removal · Would change: a new raising stage; a branch at stage 1; operation inputs; AI agent use

- A. The removal is raised and recorded first, then reviewed. A member with no TMLU skips the review with a recorded reason. An open review closes as overtaken. No AI agent prepares the comparison on this occasion. **(recommended)**
- B. The review comes first on its usual occasion and the removal is raised only after it. An AI agent may prepare the comparison for a person to check.
- C. As A, but an AI agent may prepare the comparison under human approval.

Why: Recording the raising first gives the review a known occasion. The tool design already bars AI agents from preparing a removal, and A keeps that. Sources: #1666, #1667, #1668

### Coaching content and the confidentiality wall

**13. Does the coaching confidentiality policy also govern the team's own process-improvement and walk-sharing capabilities?**
Asked once · Journeys: bss:journey/kaizen-gemba-walk · Would change: a scenario and error in cross-team improvement sharing; a governed_by edge

- A. Yes: the team's side itself declines coaching content offered for a walk. **(recommended)**
- B. No: Business Support's walk organization alone stops it.

Why: Two checks are safer than one for coaching content, which this repository must never expose. The team already owns what it offers to show. Sources: #192

**14. What are the limits of Business Support's conflict coaching across teams, and when a complaint surfaces in it?**
Asked twice · Journeys: pt:journey/member-removal, bss:journey/disagreement-mediation · Would change: scenarios for cross-team disagreements and for a complaint raised in coaching; possibly a hand-over to Human Resources

- A. "Never a neutral go-between" holds within and between teams. A complaint is pointed to Human Resources by the person, with nothing passed on.
- B. The rule holds within one team only. A complaint passes to Human Resources as an exception to the wall.
- C. As A, but with an exception to the wall where the law requires one. **(recommended)**

Why (Coaching & Advice, which owns this): No go-between within or between teams. A complaint is pointed to Human Resources by the person, but an exception must be allowed where state or federal law puts the employer on notice. Which US states apply is open. Needs agreement from mgmt-human-resources. Sources: #1660, #1661

### Departures and long absence

**15. How does Member departure handling cover departures other than resignation, and when is the team told?**
Asked 3 times · Journeys: bss:journey/person-access-lifecycle, mgmt:journey/death-in-service · Would change: stage 5 of the access journey; a context-map row; scenarios for non-resignation departures

- A. It covers every departure; the team learns from Employment & separation. The team sends no leaver signal to access. In a termination, the team is told when the member is told, never before. **(recommended)**
- B. It covers resignation only; other departures reach the team only as a reallocation of responsibilities.
- C. As A, but the team also sends its own leaver signal, and its TMLU and Continuity stewards may be told before a termination.

Why: Termination is reserved to the Management Team, and the resignation decision already passes the employment side to Employment & separation. One leaver signal avoids double revocation. Sources: #345, #346, #349

**16. How does long-absence cover end, on return and when a member does not return?**
Asked twice · Journeys: mgmt:journey/long-absence, pt:journey/long-absence-cover · Would change: capabilities and roles of stage 6; a scenario and a hand-over to Member departure handling

- A. The hand-back on return sits in the team's Long absence cover, used at stage 6. On non-return, cover stands until the team reallocates by consensus. **(recommended)**
- B. The hand-back stays only in the team's own journey. On non-return, the cover becomes the allocation automatically.
- C. As A, but on non-return the cover lapses and responsibilities return to the team's decision at once.

Why: The 2026 decision puts cover in Responsibilities & TMLUs, so the hand-back belongs there. Letting cover stand avoids a gap in the work. Needs agreement from `mgmt-human-resources`. Sources: #904, #905

### Planning the team's work

**17. Should work that lands on a team from another journey always enter through a planning capability before it is matched to commitments?**
Asked twice · Journeys: pt:journey/support-service-review, tech:journey/shared-vendor-reselection · Would change: stage 4 of the support review gains Work planning; stage 6 of vendor reselection gains Mandatory change planning

- A. Yes: Work planning, or Mandatory change planning for a declared change, comes before Commitment and capacity matching. **(recommended)**
- B. No: Commitment and capacity matching takes such effort directly as an input.

Why: The domain map's Project management turns work into planned work, then matches it to commitments. One entry route keeps trade-offs visible to the team. Sources: #1875, #2205

### Belongs to other domains

**18. What does Governance's conflict-of-interest rule require of a member with a personal stake, and of a decision every decider shares in?**
Asked once · Journeys: pt:journey/tmlu-agreement · Would change: outcomes of conflict-of-interest handling and consensus decision-making in every team

- A. Declare and stand aside; a shared-stake decision such as a bonus allocation goes ahead with every stake declared. **(recommended)**
- B. Declare only; the member stays in the decision.
- C. Declare and stand aside; a shared-stake decision needs review outside the team.

Why (Strategy & Governance, which owns this): Proposal, the same rule as my answer to pt-finance/2: a member with a personal stake declares it and stands aside, and a decision every decider shares in goes ahead with every stake declared. Sending shared-stake decisions outside the team would gate Product Teams. Sources: #1892

**19. Should the Technical and Management Teams' own membership and TMLU capabilities match the Product Team's?**
Asked twice · Journeys: mgmt:journey/employee-transfer-between-teams, pt:journey/tmlu-agreement · Would change: scope and owner of Membership change handling; a new Management TMLU record keeping capability

- A. Yes: Membership change handling covers arrivals too, and the Management Team gains TMLU record keeping if its TMLUs are ratified.
- B. No: arrivals sit in hiring or Talent Development, and member TMLU agreement keeps its own record. **(recommended)**

Why (Team Management, which owns this): In the Technical Team arrivals already sit in Member selection and Talent Development's onboarding, and TMLU record keeping is already its own capability, so folding arrivals into Membership change handling would duplicate them. The Management Team's TMLU record keeping is for mgmt-team-management to answer. Sources: #765, #1895

**20. Seven sourcing and contract-ownership questions were assigned here but sit in other domains: send them to their owners' surveys?**
Asked 7 times · Journeys: pt:journey/member-removal, pt:journey/tmlu-agreement, pt:journey/work-planning-cycle, … · Would change: capability owners and providers named in each question

- A. Yes: send each to its owner, unanswered here. **(recommended)**
- B. Answer them in this domain's survey.

Why: None touches the Product Team's self-management. Owners: two-way contract ownership, `tech-knowledge-engineering`; billing owner and provider, `pt-product-development`, `pt-go-to-market`, `mgmt-finance-investor-relations`; vendor checks, `bss-data-management-security`, `bss-procurement-advisory`; signature-limit check, `pt-finance`; tax firm and AI provider accounts, Management finance and procurement. Sources: #1654, #1669, #1670, #1671, #1894, #1897, #1898

### Parked: policy content
- The budget baseline for a product with no actual results; waits on Product Team open question 4 (profit definitions) (#1636)
- The corporate personnel and budget procedures a hire must fit; Product Team open question 3 (#1637)

### Already decided
- Does the budget check need its own consensus? No: no budget confirmation; the only consensus before selection is to open the vacancy (5 December 2026) (#1649)
- Who makes the offer? Talent acquisition, on the team's selection; hiring is the selection and hand-over (4 December 2026) (#1650)

## Product Development (Product Team)
72 input questions became 20 survey questions; the main theme is what must happen before a change, a product or an agent goes live, and where the Technical Team's practices stop.

### Incidents and emergencies

**1. Does the Incident coordinator command a product incident, including roll-backs, and receive a declared emergency's binding decisions?**
Asked 2 times · Journeys: pt:journey/product-incident, mgmt:journey/cross-team-emergency · Would change: owner of roll-backs in incidents; who carries out emergency decisions

- A. The Incident coordinator decides a roll-back during an incident; the Delivery engineer carries it out. Binding emergency decisions reach the coordinator through Consensus decisions & escalation, and prevail. **(recommended)**
- B. The Delivery engineer approves every roll-back, incidents included. Binding decisions go only to the team's record and the Work coordinator.
- C. The Incident coordinator decides roll-backs. Binding decisions go straight from Enterprise risk to the coordinator, bypassing Consensus decisions & escalation.

Why: An incident needs one decider, and the recorded emergency decision makes the Management Team's decisions binding above the team's own incident handling. Needs agreement from `pt-management`. Sources: #1765, #697

**2. Where do SRE and Security operations & incident response hand over during a security incident?**
Asked 3 times · Journeys: bss:journey/security-incident-response, pt:journey/security-incident-product-side · Would change: stages 1 to 3 and a possible stage 8; Secure coding's guarantee 4 and precondition 4

- A. Incident response carries a confirmed report into triage and triggers Security incident response. While the incident is open, Security operations confirms a hardening closes the cause before release. Fixes from the joint review are built in a new stage through Secure coding. **(recommended)**
- B. Same hand-in, but Security operations learns of the hardening only at the joint review. Fixes from the review leave the journey for normal planning.
- C. Incident response stays at containment only; customer reports reach Security operations through Customer support.

Why: The domain map has SRE handle incidents with Security operations, and pt:journey/product-incident already builds its fixes in a final stage. Needs agreement from `bss-data-management-security`. Sources: #441, #1857, #1858

### Technical Team practices in the team's work

**3. When a Technical Team practice appears in a Product Team stage, is it an optional input with help on request and a way back for shortfalls?**
Asked 8 times · Journeys: pt:journey/product-incident, pt:journey/production-environment-establishment, pt:journey/feature-delivery, pt:journey/backup-and-recovery-assurance, … · Would change: capabilities and roles of several stages; inputs and outputs of team contracts

- A. The team reads the practice as an optional input and sets its own choices, such as incident classes. The Technical Team helps fit it on request, for any component the product ships, never acting in production. Shortfalls found go back to the practice. Approved requirements arrive through Standards publication and versioning. **(recommended)**
- B. Practices are only published. No help fitting them, no feedback path, and stages name only Product Team roles.
- C. Practices are a required input wherever named, and Technical Team roles are named in live stages.

Why: The operating model has the Technical Team demonstrate rather than police and run nothing in production; only Management-approved standards bind a team. Needs agreement from `tech-delivery-practices-tooling` and `tech-architecture-standards`. Sources: #1766, #1767, #1833, #1594, #1492, #1430, #1432, #1433

**4. How does the Technical Team offer a delivery practice: before any standard is approved, split from its tooling, and accepted by whom?**
Asked 4 times · Journeys: pt:journey/backup-and-recovery-assurance, pt:journey/production-environment-establishment, pt:journey/production-release, pt:journey/contract-change-implementation · Would change: outcomes and owners of Technical Team specifications

- A. A practice may be offered before a standard exists, marked as not a standard. Practices and tooling sit in separate capabilities. Every contributing role agrees before a practice is offered.
- B. Nothing is offered until Standards approves requirements. One capability holds practice and tooling. The accountable role accepts alone.
- C. A practice may be offered early. The meaning of API documentation standards sits with Technical standards, and revisions go through Standards proposal drafting.
- E. A practice may be offered before a standard exists, marked as not a standard. Practice and tooling sit in separate capabilities. The accountable role accepts it after a second reviewer from the contributing roles (no unanimity). Revisions to API documentation standards go through Technical standards and Standards proposal drafting. **(recommended)**

Why (Delivery Practices & Tooling, which owns this): The Technical Team demonstrates rather than polices, so waiting for Standards approval would block useful practice, and keeping practice apart from tooling lets a team take one without the other. Unanimity of every contributing role is a heavy gate; a second reviewer matches my question 4, and the standards wording stays with tech-architecture-standards (needs its agreement). Sources: #1431, #1834, #1837, #1506

**5. When the model behind the product's AI agent changes, or the agent misbehaves, what must be in place before it runs again?**
Asked 4 times · Journeys: pt:journey/ai-agent-misbehaviour, pt:journey/ai-model-change, tech:journey/agent-evaluation-tooling-release · Would change: order of stages 5 and 6; whether stage 3 waits for tooling; a context-map row

- A. A halted agent returns to full service only after its rule is corrected and the tools are released; it may run restricted meanwhile. For a model change, the team uses evaluation tooling fit for the new model when offered, otherwise its own tests, recording the gap. The tooling reaches SRE and Product engineering on its own row. **(recommended)**
- B. The agent may be restored first if halting it harms customers. A model change waits for revised and re-approved evaluation tooling.
- C. Both wait: restoration waits for the correction, and the model change waits for the tooling.

Why: The recorded decision gives the team ownership of its agent, and the Technical Team only tells teams when a model changes. Waiting on tooling would gate the team. Needs agreement from `tech-ai-agent-engineering`. Sources: #1410, #1418, #1419, #1421

### Release and go-live

**6. What must be true before a product serves its first customers?**
Asked 2 times · Journeys: pt:journey/production-environment-establishment, pt:journey/backup-and-recovery-assurance · Would change: outcome of stage 4; a go-live readiness check at stage 6

- A. A go-live readiness check in SRE requires a passed recovery rehearsal and working monitoring. The rehearsal is against approved requirements, or the team's own recorded targets while none are approved. **(recommended)**
- B. Go-live waits until Standards approves backup and recovery requirements and observability tooling is offered.
- C. The team may go live without a rehearsal or monitoring, recording the risk and reporting it to Enterprise risk.

Why: The recorded decision has the team meet approved backup and recovery requirements; waiting for Standards would hold every product, and untested recovery risks customer data. Sources: #1828, #1836

**7. May a change whose automated tests fail be released, and in what order do approval and tests pass a change to DevOps?**
Asked 2 times · Journeys: pt:journey/mandatory-change-implementation · Would change: outcome of the failing-tests scenario; the edge between Automated testing and Feature implementation

- A. A change goes to DevOps only after the Product engineer approves it and its tests pass. A failing change is never released; a broken test is fixed as its own change. **(recommended)**
- B. Same order, but the team may release a failing change by consensus, with the reason recorded.
- C. The Product engineer's approval alone passes the change on; test results inform DevOps.

Why: One route to DevOps removes the clash between the two contracts. Urgent fixes already have the incident roll-back path. Sources: #1627, #1628

**8. Does a Technical Team check that a team takes into its pipeline stop a change when it fails?**
Asked 3 times · Journeys: pt:journey/feature-delivery, pt:journey/pre-release-ontology-check, tech:journey/pipeline-ontology-check-integration · Would change: release outcome at stage 6; precedes or requires edges; receiving subdomain

- A. Yes. Once adopted, it is one of Delivery pipeline operation's checks and a failure returns the change. It reaches DevOps on the "pipeline tooling, CI checks" row; Catalog stewardship reads ontology results. **(recommended)**
- B. No. A failure is a finding the team weighs at release.
- C. Ontology checks reach Catalog stewardship & change control on the "ontology validation tooling" row and run outside the pipeline.

Why: The team chooses to adopt the check, so the stop is its own rule, not a Technical Team gate. Needs agreement from `tech-knowledge-engineering` and `tech-delivery-practices-tooling`. Sources: #1596, #1597, #1745

**9. Must every change bound for production, including a customer integration or a mandatory change, be approved and deployed through Release deployment before it counts as done?**
Asked 3 times · Journeys: pt:journey/customer-environment-setup, tech:journey/mandatory-change-method-supply · Would change: a release stage in both journeys; the hand-back condition at stage 6

- A. Yes. The Product engineer approves it and DevOps deploys it before hand-back or tracking. DevOps then runs the integration and SRE supports it like the rest of the product. **(recommended)**
- B. Integrations are handed back on approval and deployed after customer acceptance. Mandatory changes count as carried out once built.
- C. Integrations run outside the product's release path, supported by Customer onboarding & education.

Why: The recorded decision puts integrations in Product engineering and the environment in DevOps; one release path keeps one place to roll back. Needs agreement from `pt-customer-experience`. Sources: #1521, #1522, #2044

### Customers, vendors and end of life

**10. How does Product engineering reach a new customer's technical people and systems when building an integration?**
Asked 1 time · Journeys: pt:journey/customer-environment-setup, pt:journey/customer-onboarding · Would change: roles on stage 4; inputs of customer-integration-building

- A. Customer onboarding & education leads and arranges contact. Product engineering connects to the customer's systems on its own external-party row, through an anti-corruption layer. **(recommended)**
- B. All contact, people and systems, goes through Customer onboarding & education.
- C. Product engineering deals directly with the customer's people and systems on its own row.

Why: The context-map rules require an anti-corruption layer for every external party, and the recorded decision has Customer onboarding & education lead setup. Needs agreement from `pt-customer-experience`. Sources: #1520

**11. What does the team need from SRE and DevOps when it exits or replaces a vendor?**
Asked 3 times · Journeys: pt:journey/team-vendor-exit · Would change: the capability at stage 4; an output and a triggers edge of Reliability monitoring; new context-map rows

- A. A new DevOps capability recovers data from a leaving vendor. Reliability monitoring publishes the vendor services the product depends on and sends failure notice to Purchasing & outside services and Product succession & continuity. **(recommended)**
- B. Customer environment and data migration is widened to cover vendor data. The dependency list comes from Purchasing's vendor records, and failure notice goes through Consensus decisions & escalation.
- C. No SRE or DevOps part: vendor exit stays in Finance, with DevOps called in case by case.

Why: Recovering data out of a vendor differs from bringing a customer's data in, and only SRE sees which services reliability depends on. Needs agreement from `pt-finance` and `pt-product-evolution`. Sources: #1885, #1886, #1887

**12. Must a product's switch-off wait for every customer environment closure, and who in the team carries out disposal of product-held records?**
Asked 2 times · Journeys: pt:journey/product-retirement, bss:journey/retention-and-disposal-cycle · Would change: a switch-off scenario and a requires edge; the roles of stage 5

- A. Switch-off requires every closure confirmed or recorded as an exception; data under a legal hold is preserved first. Disposal names the Product engineer beside the Site reliability engineer. **(recommended)**
- B. Closures only come before switch-off in order; open ones are handled after. Disposal names the Site reliability engineer only.

Why: The recorded decision extends legal holds to customer data inside a product, and switch-off removes where it lives. The Product engineer already approves disposal of product-held records. Sources: #1801, #432

### Design and data in development

**13. Who approves a change to the product's design system, and what must it pass before rollout?**
Asked 5 times · Journeys: pt:journey/design-system-upkeep · Would change: the approver; guarantee 4; whether stages 3 and 4 hold stage 5; a work-planning step

- A. The Product designer approves with the Product engineer. It reaches engineering after accessibility review, usability testing and alignment, then becomes planned work through Work planning. The team settles a clash with the agreed customer experience by consensus; with none agreed, alignment is recorded as not applicable. **(recommended)**
- B. The Product designer approves alone at stage 2 and the change reaches engineering then; stages 3 and 4 run alongside rollout.
- C. The team approves by consensus, and pt:journey/customer-experience-design must run first when no design is agreed.

Why: A change to the whole product's look justifies a second approver, not a full consensus. Work planning sits in Project management. Needs agreement from `pt-customer-experience` and `pt-management`. Sources: #1529, #1530, #1531, #1532, #1533

**14. In feature delivery, when must a design be usability-tested or cleared of accessibility barriers, and can it change once building starts?**
Asked 3 times · Journeys: pt:journey/feature-delivery · Would change: whether stage 4 is always passed; a hold on feature implementation; a return from stage 5 to stage 3

- A. Usability testing for any change to a user workflow, at the team's choice otherwise. A known barrier holds the design unless the team records an exception by consensus. A design may be revised during build, and the build follows the new version. **(recommended)**
- B. Usability testing always; any barrier blocks the build with no exception; revisions allowed.
- C. Both checks at the team's choice; a design is frozen once building starts.

Why: The team designs its own product under the recorded decision. Which accessibility law binds (US federal and state, Canada) needs Business Support's legal advice and research. Sources: #1586, #1587, #1589

**15. May customer or production personal data enter the team's development stores: its sandboxes and its research repository?**
Asked 4 times · Journeys: pt:journey/feature-delivery, pt:journey/ai-model-change, pt:journey/component-and-dependency-upkeep, pt:journey/sandbox-lifecycle · Would change: sandbox provisioning outcome; where usability material is kept

- A. Sandboxes get synthetic or masked data only. Usability session material may sit in the research repository, with restricted access and its own retention. **(recommended)**
- B. Sandboxes masked only; session material in a separate Product design & UX store.
- C. Production data may enter a sandbox with Data Management & Security's agreement; session material in the shared repository.

Why: Business Support's security and privacy policies bind the team, and keeping production data out of sandboxes keeps the "no production data exposed" outcome. Needs agreement from `bss-data-management-security`. Sources: #1588, #1417, #1491, #1593

**16. Which architecture choices need the team's consensus, is hosting one of them, and what record does an architecture decision link to?**
Asked 4 times · Journeys: pt:journey/production-environment-establishment, pt:journey/customer-environment-setup, pt:journey/design-system-upkeep · Would change: stage 1 roles; who agrees a choice; business-decision-traceability's outcome and realization

- A. Hosting and providers are an architecture choice, then bought through Purchasing. Engineers decide choices inside the product; choices changing cost, vendors or the whole product need consensus. The consensus record is the linked business decision. **(recommended)**
- B. Hosting is only a purchase. Every architecture choice needs consensus. Business decisions stay free text, linked by hand.
- C. Engineers make every architecture choice; no link to a business decision.

Why: The domain map lets the team choose its architectures within approved standards, and consensus decisions sit in Management. Needs agreement from `tech-architecture-standards` and `pt-finance`. Sources: #1829, #1830, #1523, #1534

### Questions owned by other domains

**17. Who approves a corrected or changed meaning in the catalog, and what must be checked first?**
Asked 4 times · Journeys: pt:journey/ai-agent-misbehaviour, pt:journey/feature-delivery · Would change: the approver; whether Meaning approval and Rule correctness review are stages

- A. The Catalog steward approves alone, after the error is confirmed against evidence; a validation fault blocks approval.
- B. The team approves by consensus through Meaning approval; a fault may stand if recorded.
- C. The steward approves corrections; new meaning needs consensus; faults block approval.
- E. The Catalog steward approves a correction once the error is confirmed against evidence, under the decision rights the team agreed by consensus; a substantive new or changed meaning needs team consensus through Meaning approval. A validation fault is recorded with the approval as a finding and blocks it only where an approved standard says so. **(recommended)**

Why (Product Ontology, which owns this): This follows our questions 1 (steward approves ordinary entries under agreed rights, substantive changes by consensus) and 10 (only an approved standard makes a check blocking), so option C's 'faults always block' would contradict 10. SRE can still keep the agent restricted until the correction stands. Sources: #1408, #1409, #1590, #1591

**18. How are agent action trail tooling, agent action observability, security monitoring and the MCP generator's release check divided?**
Asked 6 times · Journeys: pt:journey/ai-agent-misbehaviour, pt:journey/contract-change-implementation, bss:journey/agent-and-service-identity-lifecycle, tech:journey/mcp-generator-release · Would change: owners of the trail reader; stages of two journeys; whether generator release is held

- A. One built component: trail tooling records, observability reads and watches. Agent activity feeds Security monitoring. Generator release waits on a permission-mapping check. **(recommended)**
- B. Two components. Agent activity stays with the team. Generator release is not held.

Why (AI & Agent Engineering, which owns this): Matches my questions 6 and 3. One trail component and its reader are built in Automation & agent tooling, and observability tooling fits it in. Business Support decides how agent activity reaches Security monitoring. Release waits on the generator's own permission-mapping test. Needs agreement from tech-delivery-practices-tooling and bss-data-management-security. Sources: #1411, #1501, #1412, #1502, #1413, #1503

**19. When two teams keep overlapping records, or a record has no clear holder, which one is authoritative?**
Asked 5 times · Journeys: pt:journey/ai-agent-misbehaviour, pt:journey/contract-change-implementation, pt:journey/production-environment-establishment · Would change: owners of records; outcomes of alignment and retention specifications

- A. One authoritative record per fact: the data catalog over the model registry, Business Support's licence clearance record, and pilot records in a Technical Team research repository.
- B. Each side keeps its own; alignment only lists differences; pilot records stay manual with the piloting team. **(recommended)**

Why (Knowledge Engineering, which owns this): The team that built a model governs it and Business Support's data catalog has its own owner, so neither side overrides the other; alignment lists differences for both owners (my question 5). Pilot records stay with the team that ran the pilot, not in a Technical Team repository (my question 7); licence records are for tech-architecture-standards and Business Support. Sources: #1414, #1504, #1832, #1415, #1505

**20. How does approved help content reach customers?**
Asked 3 times · Journeys: pt:journey/ai-model-change, pt:journey/component-and-dependency-upkeep, pt:journey/feature-delivery · Would change: where approved content is published

- A. Through the customer support desk's help centre.
- B. Inside the product, as in-app help.
- C. Both, published from one source. **(recommended)**

Why (Customer Experience, which owns this): Proposal: help content is written once from the approved catalog and published both in the help centre and as in-app help, so customers find the same answer wherever they look. Sources: #1416, #1490, #1592

### Parked: policy content
- None: no input question asks only for a policy's content or a figure.

### Already decided
- Revenue collection & billing operations stops and resumes service on non-payment and tells the customer; the Product Team does not act (Product Team and Management domain maps, no date recorded). The stop's precondition 3 still needs rewriting to match. (#1037)

## Product Evolution (Product Team)
74 input questions merged into 20 survey questions; the main themes are when a role holder may act without the team's consensus, and the order and conditions of a product's retirement and transfer.

### Who decides: a role holder or the team

**1. In Product Evolution, may a role holder act alone (Roadmap steward starting a scope change, Innovation liaison referring or sharing, Continuity steward updating the plan, Domain modeler drafting a division), or is the team's consensus needed first?**
Asked 6 times · Journeys: pt:journey/product-scope-change, pt:journey/new-product-proposal, pt:journey/product-retirement, pt:journey/product-transfer, … · Would change: outcome (who approves), stages (a consensus stage), tool-design approver

- A. The role holder acts alone to start or pass on work; consensus is required where the result commits the team (agreeing a scope change, submitting a proposal, a periodic continuity-plan review). **(recommended)**
- B. Consensus is required before every one of these steps.
- C. The role holder decides throughout; the team is only told.

Why: the context map says the roadmap and proposals are collective decisions, which A keeps, without adding a consensus stage to routine work. The domain map makes consensus the only way to decide, never voting, and A uses it only for collective decisions. Sources: #1620, #1811, #1689, #1805, #1820, #1691

### Modelling a proposed ontology

**2. Which capability models a proposed ontology for a new product idea (Strategic domain modeling or Scope change modeling), and where is the draft kept?**
Asked 3 times · Journeys: pt:journey/new-product-proposal, pt:journey/product-scope-change · Would change: stage 3 of the new product proposal, the specification outcome, which application holds the draft

- A. Scope change modeling, with the draft kept in the proposing team's product ontology repository.
- B. Strategic domain modeling, with the draft kept in a venture proposal workspace.
- C. Strategic domain modeling for the division and Scope change modeling for the outline, both drafted in the team's repository.
- E. Strategic domain modeling drafts the proposed ontology outline for a new product idea, kept as status draft in the proposing team's product ontology repository and moved to the new product's own repository once the product is agreed; Scope change modeling stays for changes to an existing product. **(recommended)**

Why (Product Ontology, which owns this): A new product needs a strategic model (subdomains, contexts), not a scope change to an existing one, and the ontology stays with the team accountable for it rather than in a shared workspace. Product Evolution gets the agreed outline it needs; needs agreement from pt-product-evolution. Sources: #1690, #1812, #1694

### Imposed changes reaching the roadmap

**3. How is an imposed change (a mandatory cross-team change, a retired standard, an ending AI model) assessed and brought into the roadmap?**
Asked 4 times · Journeys: pt:journey/external-change-into-roadmap · Would change: stages 2, 4 and 5; edge from tracing to prioritization; Mandatory change planning outcome

- A. Product engineering assesses the effect. Its report is a required input to Roadmap prioritization. Mandatory change planning takes only declared changes. Roadmap item handoff takes the rest and records any binding date. An exception is sought only for a standard. **(recommended)**
- B. Change impact tracing is widened to assess imposed changes as well as changes of meaning; the rest as in A.
- C. All three triggers go through Mandatory change planning, which drops its "declared" condition.

Why: guide 3 limits knowledge-first change control to changes of meaning, and the decision on exceptions covers approved standards only. A needs agreement from pt-product-development and pt-product-ontology. Sources: #1578, #1580, #1581, #1582

### Technical Team advice and Standards

**4. How far does the Technical Team's advice to Standards reach (exception requests, reported shortfalls, AI agent and backup requirements, rule-checking methods)?**
Asked 5 times · Journeys: pt:journey/external-change-into-roadmap, pt:journey/local-innovation-sharing, pt:journey/standards-exception, mgmt:journey/standard-non-conformance · Would change: owner of the approval decision, stages of the standards journeys, advice specification outcome

- A. Advice goes to Standards only, on requests and on shortfalls. Agent and backup requirements are reviewed in their own capabilities and decided in Technical standards approval. **(recommended)**
- B. Advice is also given to the team before it asks. Agent and backup requirements are decided in their own approval capabilities.
- C. Advice on requests only, as the context-map row says; shortfalls go to Standards without advice.

Why (Architecture & Standards, which owns this): This matches my question 4: Technical standards submits, and Standards decides in its one approval capability after the Technical Team's advice. Advice on reported shortfalls helps Standards without gating the team. Needs agreement from mgmt-shared-operations, tech-ai-agent-engineering and mgmt-strategy-governance. Sources: #1583, #1584, #1618, #1619, #1621

### Sharing a local innovation

**5. After the Technical Team receives an innovation, should Local innovation hand it over to the Technical Team's generalization and validation journey, with a report back to the origin team?**
Asked 5 times · Journeys: pt:journey/local-innovation-sharing, pt:journey/product-retirement · Would change: stages of local innovation sharing (validation, report back), readiness and generalization outcomes, a context-map row back to Local innovation

- A. Yes: the journey ends at handover to tech:journey/innovation-generalization-and-validation. The Technical Team experiments before it generalizes and reports the outcome and credit back to Local innovation. **(recommended)**
- B. Add validation and sandbox preparation to this journey; the origin team's local trial may be enough evidence.
- C. Keep the stages as they are and report adoption only.

Why: the Technical Team is a lab that generalizes and disseminates, so validation belongs on its side. A report back keeps the team that found the innovation informed. Needs agreement from tech-experimentation-innovation. Sources: #1622, #1623, #1624, #1625, #1810

**6. Is an innovation trial or other R&D work funded and committed through the R&D share of the profit split, or through the operating budget?**
Asked 2 times · Journeys: pt:journey/roadmap-cycle, pt:journey/local-innovation-sharing, pt:journey/profit-funded-marketing-and-r-d · Would change: stage 2 of local innovation sharing; a consensus stage in R&D fund allocation

- A. From the R&D share; agreeing the split commits it, with no separate consensus.
- B. From the R&D share, with its own consensus decision for each named piece of work.
- C. A trial comes from the operating budget; only larger R&D work draws on the R&D share.
- E. From the R&D share once a profit share exists, committed when the team agrees the split (no separate consensus); until then, trials come from the operating budget. **(recommended)**

Why (Finance, which owns this): Proposal: this matches the campaign answer (pt-go-to-market/13 A) and question 1, where the period's split is agreed by consensus. Option A alone leaves a product that is not yet profitable without a way to fund a trial. Sources: #1843, #1844

### Entering a new product proposal

**7. How does a new product idea reach New product & ontology proposals, and when is it taken up?**
Asked 2 times · Journeys: pt:journey/new-product-proposal · Would change: stage 1, precondition 1 and first scenario of the referral; which of the two error codes stands

- A. Ideas from an innovation come through New product idea referral; ideas from a customer need or a scope review go straight to the Venture proposer. The referral ends when the Venture proposer takes up the idea or declines it with reasons. **(recommended)**
- B. Every idea passes through New product idea referral, which ends when the Innovation liaison passes it on.
- C. Every idea passes through the referral, which ends at take-up; the Venture proposer may not decline.

Why: Local innovation's scope is innovations discovered in the team, so other ideas need not detour through it. A single end point (take-up) leaves one error code, pt.not-ready.new-product-idea-not-taken-up. Sources: #1687, #1688

**8. What evidence must an opportunity assessment carry before it can support a venture proposal?**
Asked 3 times · Journeys: pt:journey/new-product-proposal · Would change: edges to customer discovery research and market analysis (parallel_with or requires), a scenario and error code for missing evidence

- A. Evidence of customer needs is required, from discovery research or from feedback already held, with the basis stated. A market study is used where one exists but is not a condition. **(recommended)**
- B. Evidence of customer needs must rest on discovery research, and an approved market study is required.
- C. Evidence of customer needs is advisory only; the Management Team weighs it.

Why: the Management Team decides whether to authorize a venture, so the assessment must give it the evidence. Accepting feedback already held keeps a small team from being blocked. A also adds an error code for missing evidence. Sources: #1681, #1683, #1685

**9. Where does research into a new product idea sit: discovery among non-customers, its privacy safeguards, and the study of a new market?**
Asked 4 times · Journeys: pt:journey/new-product-proposal, pt:journey/customer-discovery-research · Would change: owner of customer discovery research, stage 2 capabilities, a safeguard scenario

- A. Customer feedback & discovery widened to research the team starts, including non-customers, with Research privacy safeguards widened to cover it; Marketing studies the new market. **(recommended)**
- B. Practitioner research (Knowledge acquisition) does the discovery; the opportunity assessment studies the new market itself.
- C. Discovery stays with existing customers; Marketing (prospects) reaches non-customers and studies the market.

Why (Customer Experience, which owns this): Proposal: research with people uses the same methods and privacy safeguards whether or not they are customers, so one place for it avoids two research practices; Marketing keeps the market study. Widening the scope needs agreement from pt-go-to-market and pt-product-ontology (safeguards). Sources: #1679, #1680, #1682, #1686

### Retiring a product

**10. At a product's retirement, does the harvest come before records are disposed of and the product is switched off, and does it cover more than recorded innovations?**
Asked 3 times · Journeys: pt:journey/product-retirement · Would change: order of stage 8, the precedes edge from retirement execution, stage 8 capabilities

- A. Harvest comes before stages 6 and 7. It covers innovations and reusable knowledge such as the ontology and lessons, gathered by Innovation capture. The Technical Team receives it through innovation intake or its shared semantic model registry. **(recommended)**
- B. Harvest comes before stages 6 and 7 but covers recorded innovations only.
- C. Keep the order; whatever is gone is lost.

Why: what the harvest needs must still exist when it happens. The ontology preserves the team's knowledge independently of implementation, so it is the part most worth reusing. Needs agreement from tech-experimentation-innovation. Sources: #1804, #1806, #1808

**11. When a product's team has lost most of its people or no longer exists, who speaks for the team in assessing, handing over or discussing a harvest?**
Asked 2 times · Journeys: mgmt:journey/product-team-rebuild, pt:journey/product-retirement · Would change: owner acting in key-dependency tracking and product handover, an intake scenario for a missing origin team

- A. The remaining members if any; otherwise the role in Product portfolio management that holds the rebuild, with the people arranged as cover. **(recommended)**
- B. Always the role in Product portfolio management that holds the rebuild.
- C. The people arranged as cover, as the acting team.

Why: the decision of review gives forming and rebuilding a team to Product portfolio management, while a team that still exists keeps its own product. Needs agreement from mgmt-strategy-governance. Sources: #1204, #1809

**12. Must Product retirement execution wait for signed contract-ending documents and approved data rules before it acts?**
Asked 2 times · Journeys: bss:journey/contract-ending-on-product-retirement-or-sale, mgmt:journey/product-succession-or-retirement · Would change: retirement execution preconditions, scenarios and error codes; edges to contract ending and data handling (precedes or requires)

- A. Ending a contract requires the prepared, approved and signed notice. Data return or deletion requires approved data rules. The other steps of the retirement go ahead without waiting. **(recommended)**
- B. The whole execution waits for both.
- C. Neither is a condition; the documents and rules are inputs when available.

Why: a decided retirement should not stall on rules that are not yet published, but ending a contract without a signed notice creates a legal obligation. Needs agreement from bss-legal and bss-data-management-security. Sources: #102, #1178

**13. Where do a retirement's plan and the product's switch-off sit?**
Asked 3 times · Journeys: pt:journey/product-retirement · Would change: stages 2 and 7 capabilities, the requires edge, a switch-off scenario, Work planning's scope in nine journeys

- A. Product retirement execution holds the retirement plan and orders the switch-off. Production infrastructure operation carries out the switch-off, under the policy that reserves retirement to the Management Team. Work planning schedules steps only. **(recommended)**
- B. Work planning holds the plan, widened to work that is not a roadmap item; switch-off sits in Production infrastructure operation alone.
- C. Product retirement execution does everything, including the switch-off.

Why: the decision of review places carrying out a retirement in Product succession & continuity, including switching off. The infrastructure work stays with DevOps. Needs agreement from pt-management and pt-product-development. Sources: #1799, #1800, #1802

### Transferring a product

**14. Where is a transfer planned, and must the handover confirmation wait for every earlier stage's outcome?**
Asked 3 times · Journeys: pt:journey/product-transfer · Would change: stage 1 capability, handover precondition 3 and confirmation scenario, requires edges to up to five capabilities

- A. The transfer plan is part of Product continuity planning. Handover requires an agreed plan, complete version history and approved runbooks. Receiving members must also be on call and have production access. **(recommended)**
- B. The plan sits in Product handover; confirmation needs only the Management Team's decision, known receivers and a readiness confirmation.
- C. The plan sits in continuity planning; only on-call cover is a condition.

Why: keeping a product supported is the purpose of Product succession & continuity. A product handed over without on-call cover or access would leave customers without support. Sources: #1818, #1814, #1819

**15. During a transfer, how do on-call duty, production access and the catalog pass to the receiving team?**
Asked 5 times · Journeys: pt:journey/product-transfer · Would change: on-call and infrastructure scenarios, stage 2 and 3 capabilities, a hand-over outcome for catalog history

- A. Both teams hold access and on-call for an overlap; Business Support grants and revokes access as stage 3 capabilities; the whole catalog history passes with its holds. **(recommended)**
- B. Access and on-call switch at once on confirmation; the history stays with the handing-over team's records.
- C. On-call is agreed by the members concerned; access follows the receiving team's Delivery engineer; publishing is not part of the stage.

Why (Product Development, which owns this): An overlap where both teams hold on-call and access means the product is never without someone able to act, and access is granted and revoked by Identity & access management under Business Support's policy, not by DevOps. Needs agreement from bss-data-management-security for access and pt-product-ontology for the catalog history. Sources: #1815, #1816, #1817, #1821, #1823

### Catalog timing

**16. When is a change of meaning traced, versioned and in force: before approval, at approval, at publication or at release?**
Asked 4 times · Journeys: pt:journey/external-change-into-roadmap, pt:journey/product-scope-change, pt:journey/product-transfer · Would change: tracing precondition 1, stage 2 of scope change, publishing precondition 2, version-in-force scenarios

- A. A proposed change may be traced to inform approval. The version is recorded at approval, before publishing in every journey, and is in force from release. **(recommended)**
- B. Tracing only after the catalog is updated (guide 3 order); in force from approval.
- C. Tracing after approval; in force from publication.

Why (Product Ontology, which owns this): Guide 3 has change control trace impact before behaviour changes, so tracing a proposed change to inform the decision fits; recording the version at approval keeps the catalog ahead of behaviour, and the meaning is in force when the behaviour is released, matching our question 14. Sources: #1579, #1813, #1822, #1824

### Shared records across teams

**17. Where are the cross-team records kept (the licence record, AI model dependencies, advisory findings, people's assessments and plans), and which is authoritative?**
Asked 7 times · Journeys: pt:journey/product-health-and-continuity-review, pt:journey/product-retirement, pt:journey/succession-decision, pt:journey/product-cover-handover, … · Would change: capability owners, model provider watch guarantee 1, who sends a vulnerability notice, who may read an assessment

- A. One record per subject, held where its source sits: Technical Team licence record, model dependencies in the adoption register, one finding sent once, assessments in the Management Team's employee record. **(recommended)**
- B. Two records where two teams use them, with one named authoritative.
- C. Each team keeps its own record and notices are sent from both places.

Why (Procurement Advisory, which owns this): Proposal: one record per subject, held where its source sits, the same principle as my answer to mgmt-finance-investor-relations/16. Who holds the assessments is for mgmt-human-resources and tech-talent-development, and the licence and model records are for the Technical Team. Sources: #1764, #1797, #1846, #1807, #1872, #1761, #1692

### What the roadmap learns from

**18. Must a roadmap item state its intended result, so the improvement outcome review can compare against it, and is that review used for kaizen walks?**
Asked 2 times · Journeys: pt:journey/roadmap-cycle, pt:journey/improvement-outcome-review, bss:journey/kaizen-gemba-walk · Would change: improvement review scenario 1, roadmap item contents, stage 5 of the kaizen walk

- A. Yes: every roadmap item states a measurable intended result when handed on. The review covers product improvements only; the walk's review uses a Business Support capability. **(recommended)**
- B. The intended result is optional; the review compares with whatever was stated, and also covers walks.
- C. The review drops the comparison and records observed results only.

Why: an outcome review needs a target to compare against. The decision of review puts the kaizen walks in Business Support's Team & individual coaching, so their review sits there. Needs agreement from bss-coaching-advice. Sources: #1845, #193

**19. Which agreed messages carry account health and the product P&L into Product Evolution, and customers' feedback outcomes back out?**
Asked 5 times · Journeys: pt:journey/product-health-and-continuity-review, pt:journey/product-results-and-portfolio-exchange, pt:journey/roadmap-cycle · Would change: health review stage 1 inputs, P&L review stage 1, hand-over to results reporting, the feedback-outcome scenario

- A. Account health crosses aggregated, without personal data. The team reads the P&L that Business Support reports, with a row to Product roadmap & improvement. Customers hear outcomes through Customer success & accounts and Customer support. **(recommended)**
- B. Account health crosses per account; the team reads its own books directly; Customer feedback & discovery tells customers directly.
- C. Drop account health from the review; P&L reaches results reporting only through the Management Team.

Why: a health review judges the product, not one account, so aggregated health keeps personal data in its domain. Only agreed messages cross between domains. Needs agreement from pt-customer-experience and pt-finance. Sources: #1762, #1763, #1794, #1795, #1841

### Outside services and checks

**20. For billing, well-being support and vendor checks, is the work Durion's own with a bought product, handed to a provider, or a condition a purchase waits on?**
Asked 4 times · Journeys: pt:journey/product-transfer, pt:journey/new-product-proposal · Would change: providers in the graphs, owner of subscription set-up, hand-over specifications, purchase and signature conditions

- A. Billing is handed to a provider; well-being comes from an outside provider; vendor checks are conditions of the choice where policy requires them.
- B. Billing is Durion's work with a bought product, set up by Billing integration operation; well-being is in-house; vendor checks are advice only.
- C. Billing is bought, with set-up in Subscription order handling; well-being is mixed; vendor checks are conditions of signature only.
- E. Billing is Durion's own work with the one standard billing service the Technical Team sources, embedded and run by Billing integration operation in DevOps, with revenue collected centrally; well-being support and vendor checks are decided by mgmt-human-resources and bss-procurement-advisory. **(recommended)**

Why (Product Development, which owns this): The domain map puts embedded billing integration in DevOps and the graph's Billing integration operation embeds the standard service, so billing is not handed to a provider; the other two parts are outside this domain and should be asked separately. Sources: #1693, #1825, #1826, #1827

### Parked: policy content
- none

### Already decided
- none (recorded decisions on rebuilding a team, standards exceptions, retirement and kaizen walks narrow questions 4, 11, 13 and 18 but do not settle them)

## Product Ontology (Product Team)
92 input questions become 20 survey questions; the main theme is who decides the product's meaning and what checks, tools and AI agents may do before standards exist.

### Who decides the product's ontology

**1. Who approves the product's meaning, its context map and an exposure of a capability to the product's AI agent: a named steward or role alone, or the team by consensus?**
Asked 5 times · Journeys: pt:journey/existing-product-ontology-build, pt:journey/meaning-approval · Would change: outcome of Meaning approval, Bounded context mapping, Agent tool exposure; approver roles

- A. The team agrees its decision rights once by consensus, in Ontology bundle setup. Substantive changes (first model, context map, exposures) need team consensus; the Catalog steward approves ordinary entries under those rights. **(recommended)**
- B. The Catalog steward (and the Domain modeler, the Contract and tool curator) decide alone in their area.
- C. The team decides every entry and exposure by consensus.

Why: Guide 3 (Established) says substantive changes need approval under the team's agreed decision rights, reached by consensus; per-entry consensus would stall the catalog. Sources: #1540, #1541, #1548, #1549, #1553

**2. Which steps of an ontology build must wait for the team to approve first meaning?**
Asked 3 times · Journeys: pt:journey/existing-product-ontology-build, pt:journey/new-product-ontology-build · Would change: stages (order of evidence hand-over, graph authoring, registry contribution)

- A. Evidence is handed over before agreement, as evidence. Graph concept nodes and contributions to the shared registry wait for approved meaning. **(recommended)**
- B. The graph and the registry may take drafts, marked as candidates, before approval.
- C. Everything, including evidence hand-over, waits for approval.

Why: Guide 3 keeps evidence apart from policy, so handing it over early is safe. The registry contribution requires consistency with the approved catalog, so it must follow approval. Sources: #1546, #1550, #1557

**3. Does Model decision record hold only modeling and context-boundary choices, or also the decision behind each business rule and the architecture decisions (ADRs)?**
Asked 2 times · Journeys: pt:journey/existing-product-ontology-build, tech:journey/architecture-decision-recording · Would change: stages using Model decision record; outcome of its first scenario

- A. Modeling and boundary choices plus each business rule's decision (as a Domain Decision Record). ADRs stay in engineering's ADR set and link to them. **(recommended)**
- B. Modeling and boundary choices only; rule decisions sit in the catalog entry.
- C. All three, ADRs included.

Why: Guide 3 keeps ADRs for technical architecture and favours DDRs for material behavioural choices, linked both ways. Sources: #1552, #1558

### Practitioner research and personal data

**4. May the provenance of practitioner evidence name the practitioner, and what does an inventory do with existing material holding personal data?**
Asked 3 times · Journeys: pt:journey/existing-product-ontology-build, pt:journey/practitioner-research-round · Would change: outcome of Evidence handoff, Existing knowledge inventory, the research methods' evidence scenarios

- A. "Attributed" means attributed to a pseudonymous research record in the RAG. Names stay in the restricted research store. The inventory lists personal-data material by kind and passes it to Research privacy safeguards. **(recommended)**
- B. Evidence carries the practitioner's name, with a personal-data flag.
- C. Evidence carries no attribution at all; the inventory lists such material by kind and leaves it.

Why: Guide 4 asks for attributed evidence and proposed rule 13 asks for minimal sensitive data. A pseudonymous reference meets both. Needs agreement from `tech-knowledge-engineering`. Sources: #1545, #1547, #1734

**5. Where do practitioner consent, recruitment and the research safeguards sit in a research round?**
Asked 4 times · Journeys: pt:journey/practitioner-research-round, tech:journey/new-product-ontology-start · Would change: stages (safeguards before the method choice; a recruitment capability; safeguards at new-product start)

- A. Research privacy safeguards come first and include recording consent. Recruitment, including any incentive, is added to Practitioner interviews and observation. New-product start uses the safeguards at stage 5. **(recommended)**
- B. Keep the order; add a separate recruitment capability in Knowledge acquisition & practitioner research.
- C. Recruitment and consent are bought as a provider hand-over to a research-panel service.

Why: Guide 4 requires informed consent before recording, and the agent-conducted method needs safeguards in place, so safeguards must come before the method choice. Sources: #1555, #1556, #1731, #2144

**6. What limits apply to AI-run research methods: may an agent run a session with no person present, must a method be piloted first, and what happens when a version changes mid-round?**
Asked 8 times · Journeys: pt:journey/practitioner-research-round, pt:journey/catalog-first-behavior-change, pt:journey/shared-model-contribution · Would change: outcome of the research method specifications; pilot stage; owner of pilot records

- A. A person is always present. A method version is piloted before it is offered. A round finishes on its chosen version unless the safeguards change, and the team is told. **(recommended)**
- B. An agent may run a session alone once the method is piloted; unpiloted versions may be offered as trials.
- C. An agent may run sessions alone with no pilot; rounds always move to the latest version.

Why: The Product Team contract promises AI never leads sessions alone, and guide 3 forbids AI making consequential decisions alone. Who holds pilot records belongs to `tech-knowledge-engineering`; whether AI may send kaizen walk invitations belongs to `bss-coaching-advice`. Sources: #1485, #1728, #1729, #1730, #1732, #1733, #1742, #1870

### Contracts and the MCP tool catalog

**7. What does the generated MCP tool catalog hold, from what is it generated, and when?**
Asked 5 times · Journeys: pt:journey/existing-product-ontology-build, pt:journey/agent-tool-exposure-request, pt:journey/catalog-first-behavior-change · Would change: stages (order of permissions, exposure and generation; stage 6 before 7); owner of access capabilities and lexicon

- A. It holds every documented operation, generated in the pipeline from OpenAPI.yaml and permissions.yaml after implementation. Permissions come first; exposure selects a subset for the product's agent. Permissions catalog maintenance holds access capabilities; MCP catalog generation produces the lexicon. **(recommended)**
- B. It holds only exposed tools; exposure comes before permissions, and generation precedes engineering.
- C. It is generated from the capability contracts before engineering starts.

Why: Guide 5 (Established) names OpenAPI.yaml and permissions.yaml as the generation inputs and refreshes the catalog in the pipeline; engineering builds to the contract, not the catalog. Sources: #1488, #1543, #1551, #1554, #1563

**8. When a contract input is missing or out of step (no permissions entry, no maintained documentation standard, a stale entry), what does the tooling do?**
Asked 4 times · Journeys: pt:journey/existing-product-ontology-build, pt:journey/contract-change-implementation, pt:journey/pre-release-ontology-check · Would change: outcome of MCP catalog generation, API documentation, the Technical generator spec; error codes

- A. Generation leaves the operation out, names it and marks the catalog incomplete. Documentation goes on to guide 5. "Stale" means out of step with the capability contract or the OpenAPI document. **(recommended)**
- B. The whole run stops on any missing entry or standard.
- C. The operation is left out silently; staleness means out of step with the deployed API.

Why: No tool may be given an assumed permission, but stopping everything blocks unrelated work. Guide 5 is Established, so a missing Technical standard does not stop documentation. Needs agreement from `tech-ai-agent-engineering` and `tech-delivery-practices-tooling`. Sources: #1507, #1564, #1567, #1744

**9. May a capability be exposed to the product's AI agent before any AI agent standard is approved, and do those standards also cover the domain agents that draft the ontology?**
Asked 3 times · Journeys: pt:journey/existing-product-ontology-build · Would change: outcome of Agent tool exposure (precondition 2), Domain agent scoping

- A. Yes, provisionally: checked against Business Support's security and privacy policies, recorded as provisional and rechecked once a standard is approved. The standards cover the production agent only. **(recommended)**
- B. No exposure until a standard is approved; the standards cover drafting agents too.
- C. Exposure proceeds with no check until a standard exists.

Why: The domain-map decision puts the agent within approved AI standards; until one exists, Business Support's security policies are the binding constraint. Drafting agents already follow guide 7. Sources: #1539, #1544, #1562

### Checks before release

**10. Does a failed check (ontology check, unanswered competency question, documentation or permissions rejection, incompatible contract, stale entry) stop a release, or is it a finding the team weighs?**
Asked 7 times · Journeys: pt:journey/pre-release-ontology-check, pt:journey/existing-product-ontology-build, pt:journey/catalog-first-behavior-change, tech:journey/ontology-quality-tool-release · Would change: outcome of check and release specifications; precedes becoming requires

- A. Tooling reports; findings go to the team's release decision, which it takes by consensus. Only an approved standard can make a check blocking. A first build runs competency tests and must pass them before the bundle becomes the working source. **(recommended)**
- B. Every failed check stops the pipeline and the release.
- C. Incompatible contracts and missing permissions block; the rest are findings.

Why: Teams must accept only Management-approved standards, security and privacy policies, and legal and financial obligations. A first build has no release, so its own gate is needed. Sources: #1489, #1542, #1559, #1560, #1570, #1743, #2168

**11. How do findings from documentation checks and from support's unanswered questions reach the pre-release decision?**
Asked 4 times · Journeys: pt:journey/pre-release-ontology-check · Would change: stages 5 and 6; a Customer support to Catalog stewardship link; stage 6 inputs

- A. Catalog change control gathers all findings into one pre-release report for Release planning. A recurring unanswered question is a gap now; "no support input" is reported as a separate gap. **(recommended)**
- B. Only approved competency questions count; support questions are tested at the next release.
- C. Support issue pattern capture leaves the pre-release check.

Why: Catalog stewardship traces impact before behaviour changes, so it is the natural place to collect findings. Needs agreement from `pt-customer-experience` and `pt-product-development`. Sources: #1735, #1736, #1737, #1746

### Correcting and reviewing rules

**12. Which Technical Team method governs a rule review or correction, how are rules chosen for review, and may a team review without a method?**
Asked 5 times · Journeys: pt:journey/catalog-error-correction, pt:journey/rule-correctness-review · Would change: stage 2 capabilities; the method row's receiving subdomain; outcome when the method is unavailable

- A. The rule correctness review method from Ontology quality & validation tooling governs. The rule correction method is optional coaching. The team picks rules using the method's criteria and may review without it, recording that. **(recommended)**
- B. Both methods are required, on a new row into Catalog stewardship & change control.
- C. The rule correction method from Ontology engineering methods governs.

Why: The domain-map decision on rule correctness supplies the method from Ontology quality & validation tooling. The method contract says it is not binding, so its absence cannot stop a review. Sources: #1475, #1477, #1849, #1850, #1851

**13. Where does a catalog correction take its evidence from, and where do its results go (customers given wrong answers, grounded answers, remodeling)?**
Asked 4 times · Journeys: pt:journey/catalog-error-correction, bss:journey/data-quality-issue, pt:journey/wrong-answer-correction · Would change: stages 4 and 7; grounded-answers contract; the remodeling trigger

- A. The correction takes Data governance's approved assessment as an input. The correction notice crosses on "grounded answers". Support request handling tells affected customers. A rule needing remodeling goes in as a scope change through Product roadmap & improvement. **(recommended)**
- B. Customer success & accounts tells customers; remodeling gains its own trigger from correction.
- C. Customers are not told; the notice stays inside Product Ontology.

Why: Guide 3's change control traces impact through the graph, so every reader of the wrong entry must hear. Telling customers needs agreement from `pt-customer-experience`. Sources: #158, #1473, #1474, #1476

**14. When the catalog changes ahead of behaviour, who rewrites help content, when is it published, and what happens on a rollback?**
Asked 3 times · Journeys: pt:journey/catalog-first-behavior-change, pt:journey/help-content-update · Would change: stage 8 capabilities; a release or check stage after it

- A. Help content currency finds affected content; authoring rewrites it. It is approved in step with the catalog but published at release. On rollback the content reverts; the catalog reverts only if the meaning is withdrawn. **(recommended)**
- B. Help content currency rewrites content itself and publishes when the catalog changes.
- C. Content waits until the behaviour is released, then is rewritten.

Why: Guide 3 puts the catalog first, but customers read the product as released. Needs agreement from `pt-customer-experience`. Sources: #1478, #1479, #1480

### Shared models and intellectual property

**15. Is a product's ontology bundle recorded as Durion IP, when, and who authorizes reusing a registered model in another product?**
Asked 4 times · Journeys: pt:journey/existing-product-ontology-build, tech:journey/shared-model-reuse · Would change: stage 4 (IP recording moves after the inventory); an update scenario; a reuse authorization

- A. Yes, by notice after the inventory, updated whenever origin changes. The governing team authorizes reuse, with Intellectual property support advising. **(recommended)**
- B. Recorded at stage 4 as now; the Management Team authorizes reuse.
- C. Not recorded separately; registration alone authorizes reuse.

Why: Guide 3 treats the catalog as proprietary intellectual capital by default, reused only where authorized. Assigning IP is reserved to the Management Team, but reuse inside Durion is not an assignment. Needs agreement from `bss-legal`. Sources: #1535, #1536, #1538, #1574

**16. How does a team hear of a change or fault in a shared model it adopted, and what must it do?**
Asked 5 times · Journeys: pt:journey/shared-asset-change-response, tech:journey/shared-model-reuse, pt:journey/existing-product-ontology-build · Would change: stage 1 of the change response; search warnings; adoption precondition

- A. Every new version, fault or withdrawal is notified. Faulty or withdrawn models stay findable with a warning. The team decides when to act and records the risk. Recording the dependency is order only. **(recommended)**
- B. Narrow the trigger to faults and withdrawals; teams must act by a set date.
- C. Faulty models are hidden; a dependency record is a precondition of adoption.

Why: Teams are customers of Technical Team assets, not gated by them. Search warnings and adoption help belong to `tech-knowledge-engineering`. Sources: #1575, #1576, #1868, #1869, #2203

**17. When a Product Team builds the ontology of a product it already runs, may the Technical Team produce drafts from its code and stories?**
Asked 2 times · Journeys: pt:journey/existing-product-ontology-build · Would change: roles of stages 5, 7, 8, 12, 13; a Product engineering to Ontology engineering methods row

- A. Yes, at the team's request, as labelled proposals the team reviews. Screen and endpoint stories become evidence; conflicts with code are listed as gaps for the steward. **(recommended)**
- B. No: the team runs the tooling itself, with coaching only.

Why: The Technical Team demonstrates rather than runs things, but drafts as evidence keep the team accountable under guide 3. Needs agreement from `tech-knowledge-engineering`. Sources: #1573, #1577

**18. Does a product-ontology guideline change go to Standards directly or through Technical standards, and are Product Teams' stewards heard first?**
Asked 2 times · Journeys: pt:journey/guideline-change-adoption, tech:journey/product-ontology-guideline-revision, mgmt:journey/product-ontology-guideline-approval · Would change: stages of the revision and approval journeys; a context-map row

- A. Stewards are heard before the change goes to Standards; the route is for the Technical and Management Teams. **(recommended)**
- B. Directly to Standards, without hearing stewards.
- C. Through Technical standards, without hearing stewards.

Why: Product Teams are customers and must meet the guidelines, so hearing them first fits "enable, not gate". The route needs `tech-architecture-standards` and `mgmt-shared-operations`. Sources: #1598, #1599

### Technical and Business Support tooling boundaries

**19. How is an MCP generator version checked, released and offered to Product Teams as a pipeline step, and what happens when it is faulty?**
Asked 9 times · Journeys: tech:journey/mcp-generator-release, pt:journey/shared-asset-change-response, pt:journey/existing-product-ontology-build, pt:journey/catalog-first-behavior-change · Would change: owner of the refresh step and the release step; the tooling route; a security-policy check

- A. MCP tool generation packages and releases, after a permission-mapping check against security policy; CI/CD practices offers the step; a faulty step is withdrawn.
- B. One merged refresh capability; release goes through Component maintenance and release; a faulty step is kept with a warning.
- C. Release without a security check; tooling reaches teams on the existing "pipeline tooling, CI checks" row.
- E. MCP tool generation releases a version after testing its permission mapping against an approved standard that applies Business Support's security policy, and CI/CD practices offers it as a pipeline step. When a version is faulty, adopting teams are warned at once with the risk and a workaround, and are advised (not required) to move to the corrected version. **(recommended)**

Why (AI & Agent Engineering, which owns this): Keeps the check from my question 3 and the warning path from my question 2. Withdrawing a step outright would police rather than advise. Needs agreement from tech-delivery-practices-tooling and bss-data-management-security. Sources: #1483, #1486, #1565, #1566, #1569, #1726, #1740, #1866, #1867

**20. Where does Technical tooling stop and Business Support's side begin, for agent action trails and for the shared model registry against the data catalog?**
Asked 9 times · Journeys: pt:journey/catalog-first-behavior-change, pt:journey/practitioner-research-round, pt:journey/pre-release-ontology-check, bss:journey/agent-and-service-identity-lifecycle · Would change: owner of the trail reader; stage 5 of the identity journey; outcome of registry alignment

- A. The Technical Team builds one trail component feeding Security monitoring; the registry is the source and the data catalog aligns to it.
- B. Business Support owns observability and the data catalog; the Technical side aligns to them.
- C. Kept separate: no feed to monitoring, and disagreements are only listed.
- E. Agent action trails: the Technical Team builds one trail component and its reader, and Business Support decides how agent activity reaches Security monitoring. Registry against data catalog: a separate decision for tech-knowledge-engineering with bss-data-management-security. **(recommended)**

Why (AI & Agent Engineering, which owns this): The trail half is mine (question 6). The registry half is not, so I make no recommendation on it (my question 14 routes it to tech-knowledge-engineering). Sources: #1481, #1482, #1484, #1724, #1725, #1727, #1738, #1739, #1741

### Parked: policy content
- None.

### Already decided
- Revenue collection & billing operations stops and resumes service on non-payment and tells the customer; the Product Team does not act (Product Team domain map, Decisions from review, no date recorded) (#1871)
