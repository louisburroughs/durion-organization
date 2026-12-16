---
id: mgmt:model/context-map
status: draft
owner: TBD
---

# Management Team context map

How the Management Team's subdomains depend on each other, how each pair of domains integrates, and how the team connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

**The rule:** subdomains *inside* a domain may share a model and work closely together. *Between* domains, nothing crosses except an agreed, published message, and the receiving domain translates it into its own terms through an anti-corruption layer (ACL) wherever its meaning or data must not leak.

## 1. Subdomain connections

Arrows point from the subdomain that provides something (upstream) to the one that relies on it (downstream). A two-headed arrow is a two-way partnership.

Click a diagram to open it full size. There is one diagram per domain: its subdomains, the links among them, and its links with other domains' subdomains (grey stubs).

<!-- generated-diagrams:subdomain-links -->
**Human Resources**

<a href="diagrams/subdomain-links-human-resources.svg"><img src="diagrams/subdomain-links-human-resources.svg" alt="Management Team subdomain links of Human Resources: 3 links among its 5 subdomains and 43 links with 16 subdomains of other domains" width="100%"></a>

**Strategy & Governance**

<a href="diagrams/subdomain-links-strategy-governance.svg"><img src="diagrams/subdomain-links-strategy-governance.svg" alt="Management Team subdomain links of Strategy & Governance: 2 links among its 4 subdomains and 41 links with 18 subdomains of other domains" width="100%"></a>

**Risk & Compliance**

<a href="diagrams/subdomain-links-risk-compliance.svg"><img src="diagrams/subdomain-links-risk-compliance.svg" alt="Management Team subdomain links of Risk & Compliance: 3 links among its 3 subdomains and 48 links with 20 subdomains of other domains" width="100%"></a>

**Finance & Investor Relations**

<a href="diagrams/subdomain-links-finance-investor-relations.svg"><img src="diagrams/subdomain-links-finance-investor-relations.svg" alt="Management Team subdomain links of Finance & Investor Relations: 10 links among its 7 subdomains and 47 links with 13 subdomains of other domains" width="100%"></a>

**Shared Operations**

<a href="diagrams/subdomain-links-shared-operations.svg"><img src="diagrams/subdomain-links-shared-operations.svg" alt="Management Team subdomain links of Shared Operations: 2 links among its 4 subdomains and 29 links with 16 subdomains of other domains" width="100%"></a>

**Team Management**

<a href="diagrams/subdomain-links-team-management.svg"><img src="diagrams/subdomain-links-team-management.svg" alt="Management Team subdomain links of Team Management: 0 links among its 5 subdomains and 22 links with 9 subdomains of other domains" width="100%"></a>
<!-- /generated-diagrams:subdomain-links -->

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Strategy | Decision rights, approvals | Strategy is set within the authority governance grants |
| Strategy | Product portfolio management | Strategic themes and goals | The portfolio carries out the strategy |
| Strategy | Capital planning | Strategic priorities | Capital follows the priorities |
| Product portfolio management | Capital planning | Investment cases for products and teams, and a venture envelope that would go beyond the portfolio envelope or its conditions, brought back first; a team's funding request passed on, for the answer Product portfolio management gives with Capital planning | Funding is requested per product; Product portfolio management answers a team's funding request with Capital planning (open register 2, CONFIRMATIONS point 9, 10 December 2026) |
| Capital planning | Product portfolio management | The funding envelope for the portfolio: the capital available for ventures and any conditions on its use; Capital planning's part in the answer on a team's funding request | The portfolio is shaped within the money available (open register 2, CONFIRMATIONS point 9, 10 December 2026) |
| Capital planning | New investor relations | Funding needs | Raises are sized to the plan |
| New investor relations | Existing investor relations | Investor handover once committed | One investor record from first contact to reporting |
| Capital planning | Existing investor relations | Use of capital, returns | Investors are told how their money is used |
| Product portfolio management | Existing investor relations | Portfolio progress | Investors follow product results |
| Existing investor relations | Strategy | Investor feedback | Investor expectations inform strategy |
| Governance | Existing investor relations | Disclosure policy | Controls what may be said to investors |
| Existing investor relations | Governance | The investors' board nominations; the decided board change (the stockholders' election, through shareholder vote administration, or the investor agreement), for Governance to record | Board membership changes sit in Governance, which keeps the register of directors; board membership follows the stockholders' election or the investor agreement and Governance records it (Finance & Investor Relations other 19) |
| Product portfolio management | Talent acquisition | Team capacity needs | Hiring follows the product teams' plans |
| Talent acquisition | Talent retention | New-hire handover | A hire becomes an employee to keep |
| Organizational well-being | Talent retention (both ways) | Engagement signals | Well-being and retention inform each other |
| Organizational well-being | Enterprise risk (both ways) | Aggregate people risk (no individual data); risk insight back | Burnout or attrition is an enterprise risk; insight goes back to every reporter (decided 7 December 2026) |
| Product portfolio management | Enterprise risk (both ways) | Product and delivery risk; risk insight back | Portfolio bets carry risk; insight goes back to every reporter (decided 7 December 2026) |
| Capital planning | Enterprise risk (both ways) | Financial exposure; risk insight back | Funding gaps and commitments are risk; insight goes back to every reporter (decided 7 December 2026) |
| Enterprise risk | Compliance (both ways) | Obligations; control status | Risks create obligations; controls report back |
| Enterprise risk | Governance | Risk appetite reporting; a position above appetite is reported at once; the review of a closed emergency's binding decisions, for the board; a risk treatment the owner and Enterprise risk do not agree, for Governance's direction (a treatment that meets a legal obligation binds, and a risk above appetite is never accepted) | Governance drafts the risk appetite from Enterprise risk's input, and the board approves it (decided 7 December 2026); the review reaches the board through board reporting (open register 2, mgmt2-042); an unagreed treatment goes to Governance, which gives direction (Strategy & Governance other 18) |
| Compliance | Standards | Regulatory requirements; obligations for the check before a decision | Rules become working standards; the obligations are read for the check before a decision (decided 7 December 2026, Shared Operations 2) |
| Governance | Standards | Approval of standards | Standards carry governance authority |
| Standards | Shared services management | Service standards | Shared services are run to the standards |
| Compliance | Talent acquisition | Employment rules | Hiring must be lawful |
| Enterprise risk | Talent acquisition | Conditions insurers and the risk position require | Published conditions of employment draw on what insurers and risk require |
| Talent retention | Payroll & benefits | Pay and reward decisions | Payroll pays what retention decides |
| Compliance | Payroll & benefits | Payroll tax and employment rules | Pay must be lawful |
| Compliance | New investor relations | Securities and offering rules | Raising capital is regulated |
| Revenue collection & billing operations | Accounting & financial reporting | Revenue by team | Every product's revenue lands in its team's books |
| Revenue collection & billing operations | Capital planning | Cash receipts | Collected cash funds the cash-flow plan |
| Accounting & financial reporting | Capital planning | Actuals | Plans are tracked against actuals |
| Accounting & financial reporting | Existing investor relations | Financial statements | Investors receive the company's statements |
| Payables | Accounting & financial reporting | Payments | Every payment is recorded |
| Accounting & financial reporting | Tax & statutory filings | Financial records | Filings come from the books |
| Capital planning | Payables | Payment runs | Payments are made within the cash plan |
| Payroll & benefits | Accounting & financial reporting | Payroll costs | Payroll is recorded in each team's books |
| Compliance | Tax & statutory filings | Tax rules | Filings follow the law |
| Governance | Employment & separation | Original TMLUs for termination cases | A termination case draws on the original TMLU |
| Procurement | Payables | Purchases for payment, with the check clearance on each purchase | The corporation's purchases are paid through Payables |
| Procurement | Workplace technology & support | Devices and software | Workplace technology is bought through Procurement |
| Compliance | Accounting & financial reporting | Fraud-prevention strategy; from an outside fraud investigation, only the established loss amount and the control failures to correct (never the findings in full); on a hold on finance records, the hold request with the Compliance officer's recorded judgement (R-01). Where Accounting may be implicated, nothing about the hold travels on this row: not the hold request, not the judgement and not what to preserve. All of it goes to Records management & retention (C-06) | Finance operates the fraud controls under Compliance's strategy (open register 2, mgmt2-031); Accounting & financial reporting is always treated as implicated when the Financial controller is suspected (L4-21; CONFIRMATIONS points 5 and 20, 10 December 2026; fifth open register, mgmt5-012) |
| Compliance | Organizational well-being | Health and safety obligations; reporting back | Well-being runs health and safety day to day; Compliance tracks the obligations |
| Governance | Capital planning | Signing authority and the bank mandate | Capital planning operates the bank controls under the authority Governance records |
| Governance | Employment & separation | Code of conduct | Investigations measure conduct against the code Governance sets |
| Revenue collection & billing operations | Disputes & claims | Chargebacks the billing provider hands back | A chargeback handed back becomes a legal claim |
| Enterprise risk | Brand & corporate communications | Declared emergencies | Communications coordinates what Durion says outside during a declared emergency |
| Tax & statutory filings | Compliance | Facts and records for a government inquiry | Compliance leads every inquiry as the single contact |
| Payroll & benefits | Compliance | Facts and records for a government inquiry | Compliance leads every inquiry as the single contact |
| Membership & hiring | Employment & separation | A Management Team member's resignation | A resignation starts in the team and the employment side sits in Employment & separation |
| Governance | Employment & separation | Complaints about Management Team members, for investigation | Intake sits in Governance and investigation in Employment & separation, unless the complaint is about a C-level executive |
| Tax & statutory filings | Compliance | The need for a legal hold | Tax requests a legal hold through Compliance |
| Workplace technology & support | Payroll & benefits (both ways) | Platform administration of the HR/payroll system (accounts, integrations, vendor contact); system requirement needs, acceptance and access confirmation back | Payroll & benefits owns the configuration and data; Workplace technology & support administers the platform |
| Workplace technology & support | Accounting & financial reporting (both ways) | Platform administration of the finance system (accounts, integrations, vendor contact); system requirement needs, acceptance and access confirmation back | Accounting & financial reporting owns the configuration and data; Workplace technology & support administers the platform |
| Workplace technology & support | Revenue collection & billing operations | Staff accounts and access to the billing provider's console | The billing service is separate from the finance system; staff access to any company system sits in Workplace technology & support |
| Employment & separation | Workplace technology & support | Leaver signal (device and account recovery) | Decided 7 December 2026 (Human Resources 2) |
| Talent acquisition | Workplace technology & support | Joiner signal, on signing | Decided 7 December 2026 (Human Resources 6) |
| Membership & hiring | Governance | Resignation of the CEO or CTO founder role, taken to the board | Decided 7 December 2026 (Human Resources 2) |
| Product portfolio management | Talent acquisition | Signal of a collective measure | Decided 7 December 2026 (Human Resources 3) |
| Organizational well-being | Product portfolio management | A Product Team's well-being flag, team-level only, never personal data | Decided 14 December 2026 (signs of a failing team) |
| Employment & separation | Product portfolio management | Whether a Product Team had an upheld complaint about conduct or working relations in the period (yes/no; never type or parties) | Decided 14 December 2026 (signs of a failing team) |
| Membership & hiring | Employment & separation | Places offered to people affected by a collective measure | Decided 7 December 2026 (Human Resources 3) |
| Talent acquisition | Capital planning | Funding gap of a cut workforce plan | Decided 7 December 2026 (Human Resources 15) |
| Talent acquisition | Consensus decisions & escalation | Draft people strategy and workforce plan, for consensus | Decided 7 December 2026 (Human Resources 15) |
| Talent retention | Membership & hiring | Exit feedback in aggregate | Decided 7 December 2026 (Human Resources 4) |
| Organizational well-being | Procurement | Choice of benefits, well-being and outplacement providers | Decided 7 December 2026 (Human Resources 4 and 18) |
| Employment & separation | Procurement | Engagement of the outside employee relations investigator as a corporate purchase (R-02) | Stage 2 of the management-member complaint investigation starts the engagement; the investigator's findings go to the deciding role only (fifth open register, mgmt5-017) |
| Employment & separation | Governance | Report about a C-level executive, for the board; a leaver signal, so that signing authority is removed at once | Decided 7 December 2026 (Human Resources 5; Strategy & Governance 8) |
| Membership & hiring | Talent retention | Agreed move between teams, the member's agreement, withdrawal | Decided 7 December 2026 (Human Resources 10) |
| Membership & hiring | Talent acquisition | Request for an unpublished role | Decided 7 December 2026 (Human Resources 12) |
| Talent acquisition | Brand & corporate communications | Frameworks published, for announcement (names nobody) | Decided 7 December 2026 (Human Resources 12) |
| Team budget & profit-share allocation | Payroll & benefits | Bonus allocations | Decided 7 December 2026 (Human Resources 13) |
| Governance | Payroll & benefits | Board-approved profit rules for the Management Team's allocation | Decided 7 December 2026 (Human Resources 13) |
| Payroll & benefits | Responsibilities & TMLUs | Fact of a long absence, of the return and of a non-return (fact only) | Decided 7 December 2026 (Human Resources 16); the non-return notice sent by leave administration, open register decision mgmt-079 |
| Payroll & benefits | Compliance | De-identified incident facts | Decided 7 December 2026 (Human Resources 16) |
| Consensus decisions & escalation | Enterprise risk | Referral of a possible emergency | Decided 7 December 2026 (Risk & Compliance 2) |
| Compliance | Governance | A remediation disagreement that does not rest on a legal obligation; control status, for the board; notice whenever an outside investigation of anyone in Accounting & financial reporting is open, and at its close the result (the established loss and the control failures found), for the board through board reporting | Decided 7 December 2026 (Risk & Compliance 8 and 9); open register 2, mgmt2-031; CONFIRMATIONS points 4 and 20 (10 December 2026) |
| Standards | Compliance | Certification findings, refusal or loss, as shortfalls | Decided 7 December 2026 (Risk & Compliance 9; Shared Operations 3) |
| Disputes & claims | Governance | A settlement or pursuit above a limit, for the CEO's decision and signature; a material matter, for the board | Decided 7 December 2026 (Risk & Compliance 13) |
| Governance | Disputes & claims | Served legal papers received through the registered agent, passed on the day received | Open register 3, mgmt3-043 (10 December 2026) |
| Disputes & claims | Procurement | Engagement of outside counsel as a corporate purchase | Decided 7 December 2026 (Risk & Compliance 14) |
| Employment & separation | Disputes & claims | A claim by an employee or former employee | Decided 7 December 2026 (Risk & Compliance 15) |
| Accounting & financial reporting | Disputes & claims | A fraud finding that caused a loss | Decided 7 December 2026 (Risk & Compliance 15) |
| Standards | Enterprise risk | Risk of an accepted exception or an open shortfall | Decided 7 December 2026 (Shared Operations 3) |
| Standards | Enterprise risk | Approved backup and recovery requirements, for the corporate continuity plan | Fourth open register, mgmt4-056 (row 1, option A; a separate row because the row above carries risk from exceptions and shortfalls) |
| Workplace technology & support | Enterprise risk | Which critical accounts are held for emergency access (never the credentials), for continuity planning | Fourth open register, mgmt4-056 (row 2) |
| Enterprise risk | Procurement (both ways) | Risk appetite (the one Governance has set and the board has approved, applied in Enterprise risk's assessment; Enterprise risk does not originate it); continuity-plan check before an exit; accepted supplier risk assessment going back, for the corporation's own purchases and the vendors every product depends on (a team vendor's risk reaches Enterprise risk through the team's own risk report) | Decided 7 December 2026 (Shared Operations 5 and 8); reworded 9 December 2026 (open point 2); appetite wording, open register decision mgmt-071 |
| Procurement | Compliance (both ways) | Proposed supplier for sanctions screening; result back | Decided 7 December 2026 (Shared Operations 6) |
| Payables | Procurement | Payment records, including teams' own purchases, for the spend overview | Decided 7 December 2026 (Shared Operations 8) |
| Revenue collection & billing operations | Procurement | Billing provider performance matters | Decided 7 December 2026 (Shared Operations 8) |
| Team budget & profit-share allocation | Procurement | Recorded capital decision for routine spending | Decided 7 December 2026 (Shared Operations 9) |
| Team budget & profit-share allocation | Payables | The Management Team's own team purchases, made within its limits, for payment through Team purchase payment; the row to Procurement stays for corporate capital spending only | The Management Team's own purchase is paid as every team's own purchase is (fifth open register, mgmt5-005, X13) |
| Governance | Procurement (both ways) | The board's capital decision for larger items; the auditor selection to order, and the order back | Decided 7 December 2026 (Shared Operations 9; Strategy & Governance 8) |
| Responsibilities & TMLUs | Workplace technology & support | Access a departing member holds that nobody else holds | Decided 7 December 2026 (Team Management 5) |
| Employment & separation | Responsibilities & TMLUs | Notice that responsibilities need cover for a time (no complaint content) | Decided 7 December 2026 (Team Management 11) |
| Employment & separation | Project management | Notice that responsibilities need cover for a time (no complaint content) | Decided 7 December 2026 (Team Management 11) |
| Consensus decisions & escalation | Governance | Complaint, unsettled conduct concern or disputed stake, referred to intake; a matter on the executive decision list, handed to the named executive | Decided 7 December 2026 (Team Management 8, 9 and 13) |
| Consensus decisions & escalation | Employment & separation | Complaint or concern about a Governance person or the whole team, to complaint intake | Decided 7 December 2026 (Team Management 8 and 9) |
| Capital planning | Governance | Allocation and borrowing terms, for board approval after consensus | Decided 7 December 2026 (Finance & Investor Relations 2) |
| New investor relations | Governance | Raise terms, for board approval after consensus | Decided 7 December 2026 (Finance & Investor Relations 2) |
| Product portfolio management | Revenue collection & billing operations | Retirement decision with its end date; discretionary credits once the team is gone | Decided 7 December 2026 (Finance & Investor Relations 7) |
| Product portfolio management | Accounting & financial reporting | Retirement decision with its end date; discretionary credits once the team is gone; the venture envelope set at authorization (amount, time box, milestones) | Decided 7 December 2026 (Finance & Investor Relations 7); the venture envelope added by the fifth open register, mgmt5-001 |
| Accounting & financial reporting | Compliance | Fraud findings without names; a named hand-over when Accounting is implicated | Decided 7 December 2026 (Finance & Investor Relations 9) |
| New investor relations | Compliance (both ways) | Material for the compliance gate, and the result back; regulator inquiries handed over | Decided 7 December 2026 (Finance & Investor Relations 14) |
| Existing investor relations | Compliance (both ways) | Material for the compliance gate, and the result back; regulator inquiries handed over | Decided 7 December 2026 (Finance & Investor Relations 14) |
| Governance | Compliance | The outside auditor's findings | Decided 7 December 2026 (Strategy & Governance 8) |
| Compliance | Shared services management | A change declared mandatory on a legal obligation, with its date, for publication and tracking | Decided 9 December 2026 (conflict 13) |
| New investor relations | Procurement | Engagement of financing counsel as a corporate purchase, when this subdomain is the one named and recorded as instructing for the engagement (Finance & Investor Relations decides which applies; Legal advises and does not instruct) | Decided 9 December 2026 (open point 5) |
| Capital planning | Procurement | Engagement of financing counsel as a corporate purchase, when this subdomain is the one named and recorded as instructing for the engagement (Finance & Investor Relations decides which applies; Legal advises and does not instruct) | Decided 9 December 2026 (open point 5) |
| Existing investor relations | Procurement | Engagement of financing counsel as a corporate purchase, when this subdomain is the one named and recorded as instructing for the engagement (Finance & Investor Relations decides which applies; Legal advises and does not instruct) | Decided 9 December 2026 (open point 5) |
| New investor relations | Disputes & claims | A financing that has become a dispute, handed over | Decided 9 December 2026 (open point 5) |
| Capital planning | Disputes & claims | A financing that has become a dispute, handed over | Decided 9 December 2026 (open point 5) |
| Existing investor relations | Disputes & claims | A financing that has become a dispute, handed over | Decided 9 December 2026 (open point 5) |
| Capital planning | Compliance | A regulator inquiry on a financing, led by Compliance, with Capital planning supplying facts and records | Decided 9 December 2026 (open point 5) |
| Workplace technology & support | Payables | Confirmation of receipt before an invoice is payable (for a purchase this subdomain raises) | Open register decision mgmt-074 |
| Organizational well-being | Payables | Confirmation of receipt before an invoice is payable (for a purchase this subdomain raises) | Open register decision mgmt-074 |
| Disputes & claims | Payables | Confirmation of receipt before an invoice is payable (for a purchase this subdomain raises) | Open register decision mgmt-074 |
| Governance | Payables | Confirmation of receipt before an invoice is payable (for a purchase this subdomain raises) | Open register decision mgmt-074 |
| Talent acquisition | Membership & hiring | The hire handed over on the first day; approval, decline or the selected person's withdrawal | Open register decision mgmt-096; open register 3, mgmt3-057 |
| Compliance | Employment & separation | Findings of an outside fraud investigation that concern an employee, for any conduct outcome (the branch of suspected-financial-fraud where anyone in Accounting & financial reporting is implicated) | Decided 9 December 2026 (open register mgmt-065); open register 2, mgmt2-022 and mgmt2-033; CONFIRMATIONS points 4 and 20 (10 December 2026) |
| Governance | Enterprise risk | The risk appetite Governance set and the board approved, and each revision, from Risk appetite setting; Enterprise risk applies it and does not originate it | Open register decisions mgmt-066 and mgmt-071; open register 2, mgmt2-037 (the row Enterprise risk to Governance stays) |
| Responsibilities & TMLUs | Governance | The original Management TMLU record when a termination case opens (the team keeps a copy); where the member whose employment is ending holds the governance role, the person newly covering that role collects and stores it, never the person it concerns | Open register 2, mgmt2-065, and Board answer 10 (10 December 2026); mirrors the Technical Team's row; between two Management Team domains, not between teams |
| Compliance | Disputes & claims | From an outside fraud investigation, only what Disputes & claims must act on: the findings for a claim or an insurance claim | Disputes & claims is a reader of the outside investigator's findings (open register 2, mgmt2-031; CONFIRMATIONS point 20, 10 December 2026) |
| Compliance | Enterprise risk | From an outside fraud investigation, only what Enterprise risk must act on: the loss and the risk entry | Enterprise risk is a reader of the outside investigator's findings (open register 2, mgmt2-031; CONFIRMATIONS point 20, 10 December 2026) |
| Accounting & financial reporting | Employment & separation | Findings of a fraud investigation that concern an employee, for any conduct outcome (the main branch of suspected-financial-fraud, nobody in Accounting & financial reporting implicated) | Employment & separation is a reader of the findings in both branches (open register 2, mgmt2-033; CONFIRMATIONS point 20, 10 December 2026) |
| Enterprise risk | Product portfolio management | Enterprise risk's register summary, for the portfolio review | On a new row (Strategy & Governance 11) |
| Disputes & claims | Payables | A settlement, judgment or penalty the corporation owes, as a payment due | All payments due come through Payables (Risk & Compliance other 16; Finance & Investor Relations 4) |
| Governance | Existing investor relations | The shareholder register, for those entitled to vote | The shareholder register sits with the corporate records in Governance (Strategy & Governance 8) |
| Strategy | New investor relations (both ways) | Support for diligence on a counterparty in a company-level transaction or product sale: the request (the counterparty, the transaction or product sale, the financial questions, and when); financial diligence findings back; a counterparty's due diligence request on Durion, and the cleared answer and findings back | Counterparty diligence is led from Strategy with Due diligence support (Strategy & Governance 9); the support in this domain is the financial side only (second confirmation cycle, Q-088); both directions in one capability (open register 3, mgmt3-055) |
| Governance | Talent acquisition | The board's appointee as successor CEO or CTO, for the usual new-hire intake | The board chooses and appoints in Governance; the appointee joins through the usual new-hire intake (CONFIRMATIONS point 1, 10 December 2026; to be checked against the founding documents once they are in the RAG) |
| Accounting & financial reporting | Enterprise risk | From a fraud investigation on the main branch of suspected-financial-fraud (nobody in Accounting & financial reporting implicated), only what Enterprise risk must act on: the loss and the risk entry | Enterprise risk is a reader of the findings in both branches; mirrors the Compliance to Enterprise risk row of the outside-investigation branch (CONFIRMATIONS point 20; second confirmation cycle, Q-026, 10 December 2026) |
| Project management | Enterprise risk (both ways) | The Management Team's one approved risk report per cycle ("no risk" when none), from Team risk reporting, with its residual key-person dependency and continuity input; risk insight back | The Management Team reports its own risk as the other three teams do (Board answer C-14; Q-083, 10 December 2026) |
| Procurement | Disputes & claims | Contract facts for a vendor claim | When a vendor issue becomes a claim, the contract facts are handed to Disputes & claims (Board answer C-19; Q-072, 10 December 2026) |
| Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes | Published once and sent to every consumer, the Management Team's own Responsibilities & TMLUs among them (Q-050, agreed by Strategy & Governance in the second confirmation cycle, 10 December 2026) |
| Employment & separation | Responsibilities & TMLUs | Notice that a termination case under the TMLU procedures concerning a Management Team member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice | The member's team is told after the member (Board answer C-01; Q-036, round 3, 10 December 2026); for the Management Team's own members the notice is received by Responsibilities & TMLUs (The Board, D-08, 10 December 2026) |
| Workplace technology & support | Employment & separation (both ways) | A leaver's device not returned, for Employment & separation's decision on any step with the person (a remote lock may follow at once; a remote wipe only after the legal-hold check clears); the device id and its asset status (written off, recovered or still pending) back, and nothing else | Employment & separation decides what follows a device not returned (Board answer C-20; Q-073, 10 December 2026); two-way by open register 3, mgmt3-042 (10 December 2026) |

## 2. Domain integration: tight coupling or anti-corruption layer

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Domain coupling: integration pattern between each pair of Management Team domains" width="100%"></a>

### Inside each domain: tightly coupled

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Strategy & Governance | Shared kernel | Objectives, decisions and the product portfolio share one model of goals and authority |
| Finance & Investor Relations | Partnership | Capital plan and investor record. Investor relations reads the capital plan, but only disclosed figures leave the domain |
| Human Resources | Shared kernel | Person, role and team. Personal data stays inside this domain |
| Risk & Compliance | Shared kernel | Risk, obligation and control |
| Shared Operations | Partnership | Standards define what shared services must meet |
| Team Management | Partnership | Member, responsibility, commitment, work item, decision (as in a Product Team's Management domain) |

### Between domains

| Upstream → downstream | Pattern | Why an ACL (or why not) |
| --- | --- | --- |
| Strategy & Governance → Finance & Investor Relations | Customer–supplier, **ACL in Finance** | Product portfolio management and capital planning work closely, but through one published **investment case** (product, outcome, capacity, cost, timing). Finance translates it into its own capital-allocation terms. This stops "portfolio" in its product sense from bleeding into financial language, and stops financial models from shaping product decisions. |
| Strategy & Governance → Human Resources | Published language, **ACL in HR** | The portfolio asks for capacity (roles, skills, timing), never for named people. HR translates requests into its own hiring and team model, and no personal data flows back. |
| Strategy & Governance → Team Management | **Conformist** (no ACL) | Team Management adopts the TMLU procedures, the conflict-of-interest rule, the executive decision list and the delegated limits as published, as Shared Operations does with standards (fourth open register, mgmt4-058). |
| Team Management → Strategy & Governance | **Published language** | One message carries an escalated or referred matter with the steps already taken, and the decision comes back (mgmt4-058). |
| Team Management → Human Resources | Customer–supplier, **ACL in HR** | The team sends a hire request and a role description, and HR translates them into its own employment model. The bonus allocation to be paid crosses here, to Payroll & benefits (mgmt4-058). |
| Team Management → Finance & Investor Relations | Customer–supplier, **ACL in Finance** | Finance translates only the team budget and the cost into accounting terms; the bonus allocation to be paid goes to Payroll & benefits, not here (mgmt4-058). |
| Human Resources → Shared Operations | **Published language, ACL in Shared Operations** | Only the joiner or leaver notice and the device status cross (mgmt3-042). Personal data stays in Human Resources (mgmt4-058). |
| Strategy & Governance → Shared Operations | **Conformist** (no ACL) | Governance is the authority for standards. Shared Operations adopts approved standards as published, without translation. |
| All domains (Team Management included) → Risk & Compliance | **ACL in Risk & Compliance** | Each domain reports in its own terms (a delivery slip, a funding gap, an attrition trend). Risk & Compliance translates these into its risk taxonomy, so other domains never have to adopt it. HR sends aggregates only. |
| Risk & Compliance → all domains | **Open host service, published language** | Obligations and required controls are published once in a stable form that every domain consumes as is. Changes are versioned in the knowledge catalog. |
| Finance & Investor Relations → investors and regulators | **ACL: disclosure gate** | Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly. |
| Shared Operations → Business Support and Technical Teams | **Open host service, ACL at the team boundary** | Shared services management publishes services and standards for the other teams. Each team translates them into its own ontology, so the Management Team's model doesn't leak into theirs, and theirs doesn't leak back. |

### Patterns used

- **Shared kernel:** two subdomains share part of one model and change it together. This is the tightest coupling, so it's used only inside a domain.
- **Partnership:** two subdomains coordinate closely and evolve together, but each keeps its own model.
- **Customer–supplier:** the downstream side's needs shape what the upstream side provides.
- **Conformist:** the downstream side adopts the upstream model as it is.
- **Open host service and published language:** the upstream side publishes one stable, documented interface for many consumers.
- **Anti-corruption layer (ACL):** the downstream side translates incoming messages into its own model, so foreign terms and data never enter it.

## 3. External parties and other Durion teams

There is one diagram for the external parties and one for each other Durion team. Click a diagram to open it full size. Links between Management Team subdomains are in section 1.

### External parties

Every external interface goes through an anti-corruption layer. Outside models (a bank's covenant terms, a regulator's filing schema, a client's contract language) are translated at the edge and never become Management Team terms. Anything leaving the company passes the disclosure gate in Governance and Compliance.

<!-- generated-diagrams:external -->
<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Management Team external parties: 26 external parties with 47 interfaces to 23 subdomains" width="100%"></a>
<!-- /generated-diagrams:external -->

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Board of directors & advisors | Governance | Oversight, approvals, board reporting (including approval of the risk appetite, and an immediate report when the risk position goes above it); complaints about a C-level executive, for which the board manages an external investigator | Two-way |
| Banks & lenders | Capital planning | Credit facilities, covenants, covenant reporting | Two-way |
| Prospective investors | New investor relations | Pitches, due diligence, term sheets | Two-way |
| Existing investors & shareholders | Existing investor relations | Reports, votes, feedback | Two-way |
| Securities regulators | New investor relations | Offering filings | Two-way |
| Securities regulators | Existing investor relations | Periodic disclosures | Two-way |
| Regulators & government agencies | Compliance | Filings, inspections, notices | Two-way |
| External auditors | Governance | Audit findings, management letters | Two-way |
| External auditors | Compliance | Control testing | Two-way |
| External legal counsel | Governance | Legal advice; advice and drafting for company-level transactions and product sales (not financings, which are instructed by the one named Finance & Investor Relations subdomain, rows below for New investor relations, Capital planning and Existing investor relations) | Two-way |
| External legal counsel | Compliance | Regulatory advice, advice only (counsel for disputes and inquiries is instructed from Disputes & claims) | Two-way |
| Insurers | Enterprise risk | Coverage, claims, risk surveys | Two-way |
| Large clients & key accounts | Strategy | Strategic account input | Into the team |
| Large clients & key accounts | Product portfolio management | Roadmap commitments | Two-way |
| Large clients & key accounts | Enterprise risk | Revenue concentration risk | Into the team |
| Strategic partners | Strategy | Alliances, joint plans | Two-way |
| Industry analysts & associations | Strategy | Market intelligence | Into the team |
| Recruiters & candidates | Talent acquisition | Sourcing, interviews, offers | Two-way |
| Benefits & wellness providers | Organizational well-being | Benefits and well-being programmes | Two-way |
| Benefits & wellness providers | Talent retention | Rewards | Two-way |
| Benefits & wellness providers | Payroll & benefits | Benefit plans, enrolment | Two-way |
| Banks & lenders | Payroll & benefits | Payroll payments | Two-way |
| Standards & certification bodies | Standards | Certifications, audits | Two-way |
| Customers | Revenue collection & billing operations | Invoices, payments | Two-way |
| Billing service provider | Revenue collection & billing operations | Invoicing, card payments, sales tax | Two-way |
| Banks & lenders | Revenue collection & billing operations | Receipts | Two-way |
| Banks & lenders | Payables | Payments | Two-way |
| Tax authorities | Tax & statutory filings | Filings, assessments | Two-way |
| External auditors | Accounting & financial reporting | Financial audits; the material accounting policies | Two-way |
| Suppliers | Payables | Invoices, payments | Two-way |
| Suppliers | Procurement | Quotes, orders, renewals | Two-way |
| External legal counsel | Disputes & claims | Instructions on disputes and litigation; advice and representation back | Two-way |
| External auditors | Governance | The audit engagement Governance arranges; findings reported to the board | Two-way |
| Board of directors & advisors | Team budget & profit-share allocation | Larger items of the corporation's own capital spending, for approval; the team's budget view back to the board | Two-way |
| Registered agent | Governance | Official mail and legal notices served on the corporation; the agent's appointment and contact details | Two-way |
| Board of directors & advisors | Membership & hiring | A successor CEO or CTO when a founder leaves: the team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints (in Governance); the appointee then joins through the usual new-hire intake; a founder is not hired (Board answer 1; CONFIRMATIONS point 1, 10 December 2026; to be checked against the founding documents once they are in the RAG) | Two-way |
| External legal counsel | New investor relations | Instruction on a financing from the one named instructing subdomain; advice, drafts and filings back | Two-way |
| External legal counsel | Capital planning | Instruction on a financing from the one named instructing subdomain; advice, drafts and filings back | Two-way |
| External legal counsel | Existing investor relations | Instruction on a financing from the one named instructing subdomain; advice, drafts and filings back | Two-way |
| Outside tax firm | Tax & statutory filings | Records supplied; returns and planning advice back | Two-way |
| Outplacement providers | Employment & separation | Outplacement services | Into the team |
| State tax and unemployment authorities | Payroll & benefits | Payroll tax registration | Out of the team |
| State new-hire reporting agency | Payroll & benefits | New-hire report | Out of the team |
| Outside investigator | Compliance | Instruction to investigate fraud that implicates anyone in Accounting & financial reporting (CONFIRMATIONS points 4 and 20, 10 December 2026) | Out of the team |
| Board of directors & advisors | Governance | A matter from another team that the Management Team could not decide after the team's own consensus and Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus had both failed, put to the board by Governance; the board's answer back, recorded on the Management side (The Board, E-0 to E-3, 10 December 2026; a team never sends a matter to the board itself) | Two-way |
| Board of directors & advisors | Consensus decisions & escalation | A Management Team matter still without consensus after Business Support's coaching and the CEO's or the CTO's direction, put to the board; the board's answer back (The Board, E-1, 10 December 2026) | Two-way |
| Screening provider (background check) | Employment & separation | Order of a background check; outcome back (bought by Procurement as a corporate purchase, subject to the vendor security and privacy checks and the sanctions check as conditions of signature) | Two-way |

### Other Durion teams

The Management Team publishes stable services and messages for the other teams. Each team translates them into its own ontology at the team boundary, so no team's model leaks into another's.

<!-- generated-diagrams:teams -->
**Product Teams**

<a href="diagrams/context-map-team-product-teams.svg"><img src="diagrams/context-map-team-product-teams.svg" alt="Management Team interfaces with the Product Teams: 59 interfaces with 18 subdomains" width="100%"></a>

**Business Support Team**

<a href="diagrams/context-map-team-business-support.svg"><img src="diagrams/context-map-team-business-support.svg" alt="Management Team interfaces with the Business Support Team: 91 interfaces with 26 subdomains (1 more in the table not drawn)" width="100%"></a>

**Technical Team**

<a href="diagrams/context-map-team-technical.svg"><img src="diagrams/context-map-team-technical.svg" alt="Management Team interfaces with the Technical Team: 47 interfaces with 16 subdomains" width="100%"></a>
<!-- /generated-diagrams:teams -->

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams (Positivity, Product B, Product C) | Product portfolio management | Portfolio decisions, funding (the team's funding requests and the decision back), capacity; product results back | Two-way |
| Product Teams | Strategy | Strategic themes | Out to the team |
| Product Teams | Standards | Standards | Out to the team |
| Product Teams | Revenue collection & billing operations | Billing data from each product's embedded billing, including each subscription's end at off-boarding or retirement | Into the Management Team |
| Product Teams | Product portfolio management | Proposals for new products or ontologies; decisions on new ventures, succession and failure | Two-way |
| Product Teams | Governance | Pricing, spending, outside-buying and signature limits out; contracts above delegated limits, above-limit purchases (decided in Governance by Above-limit purchase decision as a recorded exception, or declined: Board answer C-15) and budget items, requests for a price outside the team pricing limit, and a matter the team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision, and the team's withdrawal of the escalation when it reaches consensus itself, in; the signature result (the signed contract or the reasons), the answer, the Management Team's decision on such a matter (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus), with notice that a matter has stalled, the board of directors' answer on the Management Team's referral, and direction on a risk treatment the team and Enterprise risk did not agree, returned to the team (Q-030), back | Two-way |
| Product Teams | Payroll & benefits | Bonus allocations from the team's profit participation in; a failing bonus item, with reasons, back | Two-way |
| Product Teams | Talent acquisition | Hiring procedures and published conditions of employment out; hires the team has selected back, approved at intake against those conditions only | Two-way |
| Product Teams | Payables | Purchases the team has made within its limits, or above them with the Management Team's recorded decision, for payment (Q-024) | Into the Management Team |
| Product Teams | Enterprise risk | Emergency referrals in; emergency declaration and coordination out; the notice that the emergency is closed (open register 3, pt3-037) | Two-way |
| Product Teams | Enterprise risk | First and final report of customer data loss, with the actions taken after customer data is lost or corrupted without a security breach | Into the Management Team |
| Product Teams | Product portfolio management | Cover for a product whose team cannot run it | Out to the team |
| Product Teams | Brand & corporate communications | Approved outside messages in a declared emergency, which the team delivers to its own customers | Out to the team |
| Product Teams | Shared services management | Mandatory cross-team changes and their dates out; progress, with evidence of the change, back | Two-way |
| Product Teams | Procurement | Contracts with vendors every product depends on, and the published list of shared vendors; a team orders under a shared vendor's contract through Procurement and holds no separate contract with that vendor for what it covers (no approval gate added) | Two-way |
| Product Teams | Compliance | Trade-compliance programme out; each product's classification back, from Product engineering (Q-032) | Two-way |
| Product Teams | Compliance | Trade-screening referrals in, from Sales & customer contracts; the screening result out (Q-032) | Two-way |
| Product Teams | Compliance | A reserved matter the team refers itself, from the subdomain that refers (named in the message), after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Into the Management Team |
| Product Teams | Revenue collection & billing operations | Status of service stopped or resumed for non-payment, for the team to see | Out to the team |
| Product Teams | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Product Teams | Payables | Supplier, expense and company-card spend reported against the team's budget | Out to the team |
| Product Teams | Revenue collection & billing operations | Service credits and refunds the team has decided, to be issued through central billing | Into the Management Team |
| Product Teams | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Product Teams | Standards | Requests for an exception to an approved standard; the decision back | Two-way |
| Product Teams | Enterprise risk | The risk from the team's own AI agents; risk insight back | Two-way |
| Product Teams | Enterprise risk | Results of the team's recovery tests, from its SRE, for the corporate continuity plan; a report, never a gate (fourth open register, mgmt4-056 row 3) | Into the Management Team |
| Product Teams | Employment & separation | Places offered to people affected by a collective measure | Into the Management Team |
| Product Teams | Talent retention | Exit feedback in aggregate, for the team's Membership & hiring | Out to the team |
| Product Teams | Talent retention | An agreed move between teams, the member's agreement, a withdrawal | Into the Management Team |
| Product Teams | Talent acquisition | Requests for an unpublished role | Into the Management Team |
| Product Teams | Payroll & benefits | Fact of a long absence and of the return or non-return (never the reason), for the team's Responsibilities & TMLUs | Out to the team |
| Product Teams | Enterprise risk | Notice of a loss that may be insured | Into the Management Team |
| Product Teams | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input, and a team vendor's risk (decided 9 December 2026, open point 2); risk insight back | Two-way |
| Product Teams | Disputes & claims | A request for a service-credit decision in a settlement; the decision back | Two-way |
| Product Teams | Disputes & claims | A customer dispute that has become a claim | Into the Management Team |
| Product Teams | Compliance | A request to screen a vendor at selection; the result back | Two-way |
| Product Teams | Governance | Corporate bonus rules, for the team's profit participation allocation | Out to the team |
| Product Teams | Accounting & financial reporting | Actuals for the team's budget, including issued credits and refunds as costs | Out to the team |
| Product Teams | Accounting & financial reporting | The team's agreed budget, registered | Into the Management Team |
| Product Teams | Revenue collection & billing operations | Agreed prices and plans, and the withdrawal of a retired product's plans, configured in central billing without re-checking the price; the acceptance of the hand-over (configured, or returned with reasons) back, sent by Billing service configuration (open register 2, pt2-030) | Two-way |
| Product Teams | Revenue collection & billing operations | A request for chargeback evidence; the evidence back, from the team's Sales & customer contracts (open register 2, pt2-034) | Two-way |
| Product Teams | Revenue collection & billing operations | The stop or resumption to apply; the integration's report back | Two-way |
| Product Teams | Revenue collection & billing operations | End of a subscription stopped past the set period, for off-boarding | Out to the team |
| Product Teams | Revenue collection & billing operations | A customer's dispute of a stop | Into the Management Team |
| Product Teams | Payables | Final invoices of ended vendors, and the cards that pay them | Into the Management Team |
| Product Teams | Product portfolio management | Notice that Product portfolio management is forming the team's first members or rebuilding the team, which starts the team's cooperation (The Board, 13 December 2026, contract-table review G1-104, G1-105) | Out to the team |
| Product Teams | Product portfolio management | Members' objections to a rebuild, with reasons; the answers on record | Two-way |
| Product Teams | Product portfolio management | The team's account for a rebuild: how many members remain, which responsibilities are held or left uncovered, and what the product needs to stay supported; no member is named unless the account cannot be given otherwise (The Board, 13 December 2026) | Into the Management Team |
| Product Teams | Product portfolio management | Each formed member who has joined the team: the person's identity and published role, once the joining is recorded (The Board, 13 December 2026) | Out to the team |
| Product Teams | Product portfolio management | Notice that the formation or rebuild has ended and membership decisions are the team's again: the team can reach consensus and the formed members' TMLUs are agreed (Strategy & Governance 12 and 4) (The Board, 13 December 2026) | Out to the team |
| Product Teams | Employment & separation | Notice of any departure (in a termination, when the member is told) | Out to the team |
| Product Teams | Talent acquisition | The hire handed over on the first day, to the team's Membership & hiring | Out to the team |
| Product Teams | Workplace technology & support | Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Product Teams | Revenue collection & billing operations | Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows, to the team's Business analytics (open register 3, pt3-048) | Out to the team |
| Product Teams | Governance | The original TMLU of a member when a termination case concerning the member starts, from the member's team's Responsibilities & TMLUs (each team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Into the Management Team |
| Product Teams | Employment & separation | Notice, to the team's Responsibilities & TMLUs, that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Out to the team |
| Product Teams | Governance | Above-limit credit or refund, from the team's Customer success & accounts: the request; the recorded exception (Above-limit price decision) or the decline back (Q-093) | Two-way |
| Product Teams | Product portfolio management | The report from the team's Product succession & continuity that a retirement's steps are done; Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as done) back (Q-139) | Two-way |
| Product Teams | Product portfolio management | The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment, to the team's Product succession & continuity; never the price or negotiation papers (fourth open register, pt4-066) | Out to the team |
| Business Support Team | Shared services management | Service agreements | Two-way |
| Business Support Team | Accounting & financial reporting | Team and corporate books and actuals, so Business Support can explain each team's numbers | Out to the team |
| Business Support Team | Accounting & financial reporting | Profit participation rules out; calculated allocations back for confirmation against the books, and the confirmation of each calculated allocation, or its decline with the reason, out; disputes on the rules passed on | Two-way |
| Business Support Team | Governance | Delegated limits for outside buying, contract signature and team pricing, and the list of signatories within them | Out to the team |
| Business Support Team | Governance | TMLU procedures, published once and sent to both TMLU facilitation and Responsibilities & TMLUs (Q-051, option B) | Out to the team |
| Business Support Team | Governance | Contracts above delegated limits, and a sale's terminations and assignments, for signature | Into the Management Team |
| Business Support Team | Governance | A request for the steps already taken in facilitation; on escalation, the steps already taken, with consensus facilitation required and direct discussion not verified by Business Support (never the content of coaching) | Two-way |
| Business Support Team | Product portfolio management | IP assignments and registrations for approval, and the decision back; Durion's one IP record, kept for it (no second register) | Two-way |
| Business Support Team | Brand & corporate communications | Marketing methods, templates and training | Into the Management Team |
| Business Support Team | Strategy | Analytics methods and training | Into the Management Team |
| Business Support Team | Enterprise risk | Security risk; risk insight back | Two-way |
| Business Support Team | Enterprise risk | The reason a confidential-service line is withheld, from Service usage & demand reporting (the periods and "withheld under P-15", no count, no team); none on a merge (The Board, P-16) | Into the Management Team |
| Business Support Team | Talent acquisition | Role and pay frameworks out; people-practice training, candidate screening and recruiting-partner support back. Hiring decisions stay with the team that hires. | Two-way |
| Business Support Team | Compliance | Legal obligations: changes in the law in, for the obligations register; the obligations register, the single source, read back | Two-way |
| Business Support Team | Compliance | The published obligations register (privacy obligations), read directly for Privacy & data protection (Legal 14) | Out to the team |
| Business Support Team | Disputes & claims | Legal advice and case support on disputes and litigation | Into the Management Team |
| Business Support Team | New investor relations | Legal constraint explanation for a financing, on request, when this is the named instructing subdomain; Legal does not instruct financing counsel (decided 9 December 2026, open point 5) | Into the Management Team |
| Business Support Team | Capital planning | Legal constraint explanation for a financing, on request, when this is the named instructing subdomain; Legal does not instruct financing counsel (decided 9 December 2026, open point 5) | Into the Management Team |
| Business Support Team | Existing investor relations | Legal constraint explanation for a financing, on request, when this is the named instructing subdomain; Legal does not instruct financing counsel (decided 9 December 2026, open point 5) | Into the Management Team |
| Business Support Team | Procurement | Contract drafting for vendors every product depends on | Into the Management Team |
| Business Support Team | Procurement | Procurement's published list of shared vendors (the providers used across teams), read by Sourcing & purchasing advice; it decides nothing (The Board, P-16) | Out to the team |
| Business Support Team | Enterprise risk | Emergency referrals in (an unanswered security alert escalated among them); emergency declaration and coordination out | Two-way |
| Business Support Team | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Business Support Team | Payables | Supplier, expense and company-card spend reported against the team's budget | Out to the team |
| Business Support Team | Project management | Kaizen and gemba walks for sharing process improvements between teams, and requests for a walk | Two-way |
| Business Support Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Business Support Team | Consensus decisions & escalation | Coaching through the Management Team's own deadlocks; the request for the steps already taken, and that help has ended with the steps already taken, back (fourth open register, bss4-042; fifth open register, mgmt5-038) | Two-way |
| Business Support Team | Disputes & claims | Legal hold requests, and requests to lift them | Out to the team |
| Business Support Team | Compliance | Legal hold requests and requests to widen or release them, also on behalf of Tax & statutory filings; which records to preserve under a hold on finance records that the Records manager places, to Records management & retention, never the matter behind it (The Board, C-06; R-01); the notice to suspend disposal back, as Compliance's confirmation that the hold is placed (fifth open register, mgmt5-010) | Two-way |
| Business Support Team | Compliance | Legal's question whether Accounting & financial reporting may be implicated in a hold on finance records, from Regulatory & compliance advisory ⇄ the Compliance officer's judgement (R-01) (fifth open register, bss5-047) | Two-way |
| Business Support Team | Workplace technology & support | The joiner signal (the identity created at or before the accounts) and the accounts created; the leaver, move and hire-not-going-ahead signals, and a request to revoke a leaver's access at once; so that access is granted, reviewed and revoked under the access policy in Identity & access management | Out to the team |
| Business Support Team | Governance | Business Support's own unresolved matters (hiring decisions and any other), sent on when consensus is still not reached after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team, with the board of directors' answer on the Management Team's referral and notice that a matter has stalled (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Business Support Team | Workplace technology & support | Agreed security events from corporate systems, for Security operations & incident response | Out to the team |
| Business Support Team | Workplace technology & support | The privileged access register, read | Into the Management Team |
| Business Support Team | Workplace technology & support | Notice to suspend disposal and a hold check at disposal; the legal hold check cleared for a leaver | Into the Management Team |
| Business Support Team | Workplace technology & support | Security and access policies | Into the Management Team |
| Business Support Team | Organizational well-being | The aggregate-only policy for anonymised patterns out; coaching patterns, after a privacy check, back | Two-way |
| Business Support Team | Accounting & financial reporting | Advice on the cost allocation method in; the method as set out back | Two-way |
| Business Support Team | Accounting & financial reporting | The Business Support Team's own actuals from the books (payroll cost, supplier, expense, card spend) | Out to the team |
| Business Support Team | Accounting & financial reporting | The agreed operating budget, as a fact the team owns | Into the Management Team |
| Business Support Team | Team budget & profit-share allocation | The effect of a profit-rule or pricing-limit change, explained before the effective date | Into the Management Team |
| Business Support Team | Team budget & profit-share allocation | The Management Team's own share of company-wide distributable profit, from Product economics & profit participation, issued once confirmed against the books (fourth open register, bss4-047) | Into the Management Team |
| Business Support Team | Team budget & profit-share allocation | A profit participation query (a question about the team's own share of company profits, not a product results explanation), to Business Support's Product economics & profit participation; the answer back (The Board, K-29, 10 December 2026; open register 3, bss3-035 B) | Two-way |
| Business Support Team | Disputes & claims | An obligation question that became a dispute, passed whole | Into the Management Team |
| Business Support Team | Strategy | Market and competitor research methods | Into the Management Team |
| Business Support Team | Standards | Reporting standards needed for company-wide reporting, for approval | Into the Management Team |
| Business Support Team | Standards | Published security policies, for the check before a decision | Into the Management Team |
| Business Support Team | Compliance | The obligations register (employment obligations), read directly for people-practice training and materials | Out to the team |
| Business Support Team | Compliance | Privacy review when personal data is found in an inquiry | Into the Management Team |
| Business Support Team | Compliance | The party's screening result, for contract drafting | Out to the team |
| Business Support Team | Payables | An outside training programme bought, for payment | Into the Management Team |
| Business Support Team | Payables | Orders, claims and card spend the team has confirmed against its budget, for payment | Into the Management Team |
| Business Support Team | Governance | A service agreement change or withdrawal the agreement owner does not accept, escalated; Governance's perspective back to both sides | Two-way |
| Business Support Team | Governance | A first TMLU still not agreed after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, sent for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Business Support Team | Talent acquisition | The team's selected hire, handed over by the team only (the Product Team's route) | Into the Management Team |
| Business Support Team | Talent acquisition | The selected person's applicant record, sent by the team after it has selected, through new-hire intake | Into the Management Team |
| Business Support Team | Talent acquisition | Requests for an unpublished role | Into the Management Team |
| Business Support Team | Talent retention | Exit feedback in aggregate, for the team's Membership & hiring | Out to the team |
| Business Support Team | Talent retention | An agreed move between teams, the member's agreement, a withdrawal | Into the Management Team |
| Business Support Team | Employment & separation | Places offered to people affected by a collective measure | Into the Management Team |
| Business Support Team | Employment & separation | Coaching offered for a peer disagreement | Out to the team |
| Business Support Team | Payroll & benefits | Bonus allocations from the team's profit-share allocation | Into the Management Team |
| Business Support Team | Payroll & benefits | Fact of a long absence, of the return and of a non-return, for the team's Responsibilities & TMLUs | Out to the team |
| Business Support Team | Enterprise risk | Notice of a loss that may be insured | Into the Management Team |
| Business Support Team | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input; risk insight back | Two-way |
| Business Support Team | Procurement | Vendor security requirements and the assessment result before the buying choice, from Security policy & risk, as advice and not an approval gate | Into the Management Team |
| Business Support Team | Procurement | The vendor privacy check result before the buying choice, from Privacy & data protection, as advice and not an approval gate | Into the Management Team |
| Business Support Team | Shared services management | Technical Team services, for the service catalog | Out to the team |
| Business Support Team | Shared services management | Service review reports and proposed improvements out, to Service catalog & service levels; adoption or decline back, recorded for follow-up | Two-way |
| Business Support Team | Responsibilities & TMLUs | TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support, quarterly review facilitation); advice only and no approval | Into the Management Team |
| Business Support Team | Membership & hiring | The single-holder flag from the privileged access register, for the team's side of a departure and its handover | Into the Management Team |
| Business Support Team | Procurement | Notice to suspend disposal and the hold check at disposal (one list of holders per team, not one link per record) | Into the Management Team |
| Business Support Team | Governance | Notice to suspend disposal and the hold check at disposal for the corporate records Governance keeps (register of directors and officers, board minutes and resolutions, shareholder register, official mail), Governance being a holder on the Management Team's list (open register 2, mgmt2-027) | Into the Management Team |
| Business Support Team | Payroll & benefits | Quality expectations (advice) and data-problem assessments for HR/payroll data, from Data governance & stewardship | Into the Management Team |
| Business Support Team | Accounting & financial reporting | Quality expectations (advice) and data-problem assessments for financial records, from Data governance & stewardship | Into the Management Team |
| Business Support Team | Payroll & benefits | Privacy referral for the restricted store of the HR/payroll system, with Employment & separation recording employment facts and a named holder under the retention schedule | Out to the team |
| Business Support Team | Talent acquisition | The hire handed over on the first day, to the team's Membership & hiring | Out to the team |
| Business Support Team | Governance | The original TMLU of a member when a termination case concerning the member starts, from the team's Responsibilities & TMLUs (each team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Into the Management Team |
| Business Support Team | Compliance | Notice to suspend disposal in the outside investigation of suspected financial fraud, from Records management & retention: Compliance holds it, and Accounting & financial reporting is given nothing about the hold (L4-21; C-06; fifth open register, mgmt5-012); the notice is also Compliance's confirmation that the hold is placed (mgmt5-010) (CONFIRMATIONS point 5, 10 December 2026) | Into the Management Team |
| Business Support Team | Team budget & profit-share allocation | Usage reports, from Service usage & demand reporting, counted per team and per service only (no named individuals) (Team Management other 17; receiving subdomain confirmed by Board answer C-11) | Into the Management Team |
| Business Support Team | Compliance | The obligations register (the obligations that apply to marketing), read directly for marketing methods and training (Q-097) | Out to the team |
| Business Support Team | Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring (Q-104; Board answer C-06) | Out to the team |
| Business Support Team | Workplace technology & support | Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Business Support Team | Membership & hiring | A screening request for a Management Team hire, to Candidate screening support; the screened candidates back (open register 3, bss3-028) | Two-way |
| Business Support Team | Membership & hiring | Member count at the end of the reporting period, as a number only with no names, to Service usage & demand reporting, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056) | Out to the team |
| Business Support Team | Membership & hiring | A request for hiring-practice training for the Management Team, to People-practice training & materials; the training and materials back (open register 3, bss3-028) | Two-way |
| Business Support Team | Membership & hiring | From Recruiting partner sourcing: fitting recruiting partners with the sourcing advice and the check results (vendor security and privacy impact; passed, not passed or not yet done; no assessment detail); the agreed terms and the signed partner contract back (a terms summary and the contract record's reference, not the contract text); the team's request for a search or for engagement help back, from the team's hiring within procedures; advice only, and Procurement's supplier risk result stays the one that counts (fifth open register, bss5-055, X11) | Two-way |
| Business Support Team | Employment & separation | Notice, to the team's Responsibilities & TMLUs, that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Out to the team |
| Business Support Team | The subdomain that asked (named in the message) | Compliant alternatives to a legal question raised in method help, from Regulatory & compliance advisory; one team-level row, the receiving subdomain named in the message (open register decision bss-064; open register 2, bss2-035) | Into the Management Team |
| Business Support Team | Compliance | A reserved matter the team refers itself, from the subdomain that refers (named in the message), after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Into the Management Team |
| Business Support Team | Payroll & benefits | An internal system's requirements, to Privacy & data protection, before sourcing; the data protection impact check result back, for Payroll & benefits to accept (Shared Operations 12) | Two-way |
| Business Support Team | Accounting & financial reporting | An internal system's requirements, to Privacy & data protection, before sourcing; the data protection impact check result back, for Accounting & financial reporting to accept (Shared Operations 12) | Two-way |
| Technical Team | Shared services management | Service agreements for research, tools and methods, through Packaging & dissemination (Technical service offering) as the single contact point; the agreement names the subdomain that provides each service (the Technical Team runs nothing in production) | Two-way |
| Technical Team | Revenue collection & billing operations | Billing requirements out; the standard billing service back | Two-way |
| Technical Team | Standards | Technical standards; a proposal returned, with the reason; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way |
| Technical Team | Product portfolio management | Technical priorities, including the billing component embedded in each product | Out to the team |
| Technical Team | Enterprise risk | Technical risk (security is Business Support's; each product runs and owns its own reliability); risk insight back | Two-way |
| Technical Team | Talent acquisition | New hires and developing employees placed in the Technical Team | Out to the team |
| Technical Team | Talent retention | Advancement and transfer outcomes, a persistent mentor shortfall among them; role-changing outcomes of onboarding and capability assessment, by name | Into the Management Team |
| Technical Team | Standards | AI agent and backup-and-recovery requirements proposed for approval | Into the Management Team |
| Technical Team | Procurement | Recommendation of vendors every product depends on; its choice binds on technical fit, Procurement confirms the vendor checks and contracts with the vendor (decided 9 December 2026, open point 4) | Into the Management Team |
| Technical Team | Enterprise risk | Emergency referrals in; emergency declaration and coordination out | Two-way |
| Technical Team | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Technical Team | Payables | Supplier, expense and company-card spend reported against the team's budget | Out to the team |
| Technical Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Technical Team | Standards | Proposals to retire a standard, and advice on a team's request for an exception | Into the Management Team |
| Technical Team | Shared services management | A declared mandatory change out, which starts the method; the method for a mandatory change every team must make by a fixed date back | Two-way |
| Technical Team | Shared services management | The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2) | Two-way |
| Technical Team | Governance | Any matter the Technical Team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus (its hiring and research-agenda decisions among them), sent for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team, with the board of directors' answer on the Management Team's referral and notice that a matter has stalled (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Technical Team | Talent acquisition | The team's selected hire, handed over by the team (the Product Team's route); approval, decline or the selected person's withdrawal back, to Membership & hiring (open register 3, mgmt3-057, conflict A7) | Two-way |
| Technical Team | Talent acquisition | A declined placement (recorded by Placed person admission), returned as an uncompleted placement with a team-level reason, whether another ask would be considered and what would have to change, and no comparison of people (decided 9 December 2026, open point 1 and leftovers L1, L2) | Into the Management Team |
| Technical Team | Talent acquisition | Requests for an unpublished role | Into the Management Team |
| Technical Team | Talent acquisition | The skills framework, read to check its fit | Into the Management Team |
| Technical Team | Talent acquisition | The published role and pay framework | Out to the team |
| Technical Team | Talent acquisition | The hire handed over on the first day, to the team's Membership & hiring | Out to the team |
| Technical Team | Workplace technology & support | Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Technical Team | Talent acquisition | Agreed advancement criteria (no member names), also sent to Talent acquisition's role and pay frameworks, and a request for a role missing from the published framework (Talent acquisition receives it and the Management Team decides) | Into the Management Team |
| Technical Team | Talent retention | Exit feedback in aggregate, for the team's Membership & hiring | Out to the team |
| Technical Team | Employment & separation | Places offered to people affected by a collective measure | Into the Management Team |
| Technical Team | Payroll & benefits | Bonus allocations from the team's profit-share allocation | Into the Management Team |
| Technical Team | Payroll & benefits | Fact of a long absence, of the return and of a non-return, for the team's Responsibilities & TMLUs | Out to the team |
| Technical Team | Enterprise risk | Notice of a loss that may be insured | Into the Management Team |
| Technical Team | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input; risk insight back | Two-way |
| Technical Team | Procurement | AI model provider selection in; the provider account under the shared contract out | Two-way |
| Technical Team | Procurement | Supplier-risk findings, for the watch in Component sourcing | Out to the team |
| Technical Team | Procurement | Procurement's published list of shared vendors (vendor and kind of service, no personal data), to Component sourcing (fifth open register, mgmt5-028) | Out to the team |
| Technical Team | Procurement | A vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check, or passes the checks but will not sign on acceptable terms ("returned: terms not agreed"), with the failed check or the reason, returned to the Technical Team; nothing is contracted meanwhile (decided 9 December 2026, leftover L4) | Out to the team |
| Technical Team | Governance | TMLU procedures and their changes | Out to the team |
| Technical Team | Governance | The original TMLU when a termination case opens (the team keeps a copy) | Into the Management Team |
| Technical Team | Compliance | A reserved matter the team refers itself, from the subdomain that refers (named in the message), after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Into the Management Team |
| Technical Team | Shared services management | Service review reports and proposed improvements out, to the Technical subdomain that provides the reviewed service, reached through Packaging & dissemination (Technical service offering) as the single contact point; adoption or decline back, recorded for follow-up | Two-way |
| Technical Team | Shared services management | Notice, from CI/CD practices & pipeline tooling, that tooling for a mandatory change cannot be ready by the fixed date; what gives way back (the date, never one set by law; the scope; or teams proceeding with their own method or proof), decided by the Management Team by consensus (open register 3, mgmt3-040; Board answer C-16). A late method stays on the Technology portability & migration methods row | Two-way |
| Technical Team | Employment & separation | Notice, to the team's Responsibilities & TMLUs, that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Out to the team |
| Technical Team | Strategy | Request for the Management Team's agreement to a research partnership, from Technology research & experiments; the agreement, or the refusal with its reason, back (Q-084; fourth open register, mgmt4-052) | Two-way |
| Technical Team | Product portfolio management | Members available for selection, from Advancement & transfer pathways (Transfer candidate availability), only for forming a new Product Team's first members or rebuilding a team that has lost most of its people: the same counts-and-consent view a selecting team is given, never replacing a running team's own selection (Board answer C-29; Q-126) | Into the Management Team |
| Technical Team | Membership & hiring | A Technical member who moves into the Management Team, through Management's own hiring like any other candidate, from Advancement & transfer pathways: the request; approval, decline or the member's withdrawal back (The Board, K-26, 10 December 2026; open register 3, tech3-037); for a selected, consenting member, the hand-over of the member's skills and remaining development needs, or only that the member declined (fifth open register, tech5-045) | Two-way |
| Technical Team | Employment & separation | End of employment of a person the Technical Team declined, to the team's Membership & hiring: the date and the person reference only, no reason (fifth open register, tech5-042 part 2) | Out to the team |
| Technical Team | Standards | The approved backup and recovery requirements in force, to Reliability & observability practices, for a revision (open register 2, tech2-030; Q-126) | Out to the team |
| Technical Team | Workplace technology & support | Corporate adoption of a recommended item, recorded in the register of recommendations and adoptions in Reusable frameworks & components (The Board, R-28; fourth open register, mgmt4-055) | Out to the team |

## Candidate roles by domain

The candidate roles in the knowledge graph and the domains each works in: a solid line to the role's home domain, a dashed line to each other domain it also works in. None is agreed; the roles, their responsibilities and their capabilities are listed in [`role-map.md`](role-map.md).

<!-- generated-diagrams:roles -->
<a href="diagrams/role-map.svg"><img src="diagrams/role-map.svg" alt="Management Team roles by domain: 38 roles, 54 links to the domains they work in; all accepted" width="100%"></a>
<!-- /generated-diagrams:roles -->

## Editing the diagrams

The tables in this file are the source of the diagrams for subdomain links, external parties and other Durion teams, and [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml) is the source of the role diagram and of the subdomains' domains. These diagrams, and the image blocks above that show them, are generated: never edit them by hand. Edit the table (or the graph), then run from the repository root:

```sh
python3 scripts/generate_diagrams.py
```

It writes the `.dot` files in [`diagrams/`](diagrams/) and, where Graphviz is installed, their SVGs. Keep each table in step. Two diagrams stay hand-kept: `domain-map.dot` and `domain-coupling.dot`. After editing one, regenerate its SVG from the `diagrams/` folder:

```sh
dot -Tsvg domain-coupling.dot -o domain-coupling.svg
```

## Next steps

When this map is agreed:
1. Add the external parties and the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Define each published message (investment case, capacity request, risk report, obligation) as a knowledge-catalog entry.
