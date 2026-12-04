---
id: mgmt:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Management Team domain map

## Purpose

The Management Team holds **reserved authority; it is not a line-management layer**. It retains what belongs to the corporation as a whole: strategy, governance, the product portfolio, capital and investors, finance transactions, risk and compliance, standards approval, employment, payroll and benefits, and the corporation's own operations. It resolves issues escalated when teams cannot reach consensus, and in certain circumstances it acts to maintain each team's autonomy and performance.

One rule separates it from the Business Support Team: **activities for the corporation belong to the Management Team; advice and guidance for Product Teams belong to Business Support.**

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Management Team domain map: 28 subdomains grouped into six domains" width="100%"></a>

## Domains and subdomains

### Human Resources
The Management Team owns employment, payroll and benefits. Hiring decisions stay with the teams, and Business Support equips them. Personal data stays inside this domain.

The hiring and pay model: the Management Team determines the roles and their base pay and publishes them on the company intranet. Every role has a known, published pay rate, based on the South Carolina (US) market and adjusted yearly for inflation. Team members can add to their earnings through profit sharing, both team and corporate: Product Team members share in their product's profits and not in corporate profits, while the Management Team, like the Business Support and Technical Teams, is included in corporate profit sharing. The same hiring and pay model applies in other countries, but the South Carolina rates do not carry over: there, base pay is based on the market of Durion's corporate headquarters in that country or region.

| Subdomain | Responsibility |
| --- | --- |
| Talent acquisition | The hiring procedures and the role and pay frameworks that teams hire within: determining the roles and their base pay rates (based on the South Carolina market in the US, and on the market of the corporate headquarters in each other country or region) and publishing them on the company intranet. Also taking on the people a team has selected, and placing new hires and developing employees in the Technical Team. Also people strategy and workforce planning for the company as a whole. |
| Talent retention | Keeping people: pay and reward decisions within the published pay rates, including the yearly inflation adjustment, informed by engagement signals and by the Technical Team's advancement and transfer outcomes |
| Organizational well-being | Benefits and well-being programmes, protection and support for people who raise a complaint, and aggregate people-risk signals for enterprise risk (never individual data). Also workplace health and safety day to day; Compliance tracks the obligations and reporting. |
| Payroll & benefits | Payroll and benefits administration, including paying the bonuses teams allocate from their profit participation. Also recording time worked and leave. It administers the leave in a long absence, and owns the configuration and data of the HR/payroll system. |
| Employment & separation | Employment agreements, employee relations (receiving conduct and wage complaints, investigating them and deciding outcomes short of termination), the decision to terminate employment (reserved to the Management Team) and carrying it out, and offboarding. It draws on the original TMLUs that Governance holds. Also the record of where each person works, collective measures when many people leave at once, and outplacement. Its employee relations work includes reports about Governance. Also the employment side of a resignation that starts in the member's team, and investigating a complaint about a Management Team member unless the complaint is about a C-level executive. |

### Strategy & Governance

| Subdomain | Responsibility |
| --- | --- |
| Strategy | Corporate strategy: the themes and goals the portfolio and capital follow, informed by investors, strategic partners, key accounts and market intelligence. Also benchmarking against other companies, and company-level restructuring, mergers, acquisitions and exit. |
| Governance | Delegated and reserved authority and the operating rules: the limits for outside buying, delegated contract signature and team pricing; signing contracts above delegated limits; resolving escalated deadlocks; the TMLU procedures, and the original TMLUs for cases that lead to termination; the disclosure policy; board reporting; the proposed constitution; and this organization ontology repository (`durion-organization`) and its tooling. Also the corporation's own records and authority to act (the register of directors and officers, board minutes and resolutions, the registered agent and official mail, and the list of who may sign for or bind the company, including the bank mandate); the code of conduct and the conflict-of-interest rule, which every team applies; arranging the outside auditor, who reports to the board; and receiving complaints about Management Team members. C-level executives decide the outcome of a complaint about a member below C-level, and the board decides for C-level executives. To start, the C-level executives are a CEO and a CTO; consensus stays the rule, and Governance keeps the list of decisions that belong to the CEO or the CTO. The board sets the C-level roles; to start, the board is the founders and whoever the investors decide to put on it. A complaint about a C-level executive goes to the board, which manages an external investigator. Service credits and refunds fall under the team pricing limit. |
| Product portfolio management | The portfolio of products and Product Teams: investment cases, authorizing new ventures, succession, transfer and retirement of products, and determining whether a team is failing. It owns Durion's intellectual property and approves the IP assignments Business Support prepares. Also arranging cover for a product whose team cannot run it, forming the first members of a new Product Team or rebuilding one, and selling or spinning off a product. |
| Brand & corporate communications | The Durion Support Services corporate brand (logos, design system and style guide) and its rules, and corporate communications. Product brands, such as Positivity, stay with their Product Teams. |

### Risk & Compliance

| Subdomain | Responsibility |
| --- | --- |
| Enterprise risk | Enterprise risk and risk appetite reporting, drawing delivery, financial, technical, security and aggregate people risk from every domain and team; and insurance. Also the corporation's own continuity plan, and declaring and coordinating an emergency that crosses teams or cannot wait for consensus. It receives a Product Team's report after customer data is lost or corrupted without a security breach. Each Product Team reports its own AI agents' risk to it. |
| Compliance | Legal and regulatory obligations and the controls that meet them, published once for every domain; filings, inspections and control testing with regulators and auditors. Also tracking health and safety obligations and reporting; the fraud-prevention strategy that Finance operates; the trade-compliance programme (sanctions screening and export control), for which each Product Team classifies its own product; and leading the response to any government inquiry or audit as the single point of contact, with the subject's owner supplying facts and records. It may request a legal hold directly, also on behalf of Tax & statutory filings. |
| Disputes & claims | Disputes and litigation for the corporation: receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims against suppliers. Business Support's Legal domain advises and supports. It covers every claim by or against the company, whoever the other party is, and takes over a card chargeback from Revenue collection & billing operations only if it becomes a legal claim, which is when the third-party billing provider hands the issue back to Durion. It may request a legal hold directly. |

### Finance & Investor Relations
The money itself. Financial advice to Product Teams belongs to Business Support.

| Subdomain | Responsibility |
| --- | --- |
| Capital planning | Capital allocation and funding envelopes for the portfolio, cash flow and treasury, credit facilities and payment runs. The corporation's own capital spending is planned in the Management Team's own budget, not here. |
| New investor relations | Raising capital: pitches, due diligence, term sheets and offering filings |
| Existing investor relations | Reporting to investors and shareholders under the disclosure policy: use of capital, portfolio progress, financial statements, votes and feedback |
| Revenue collection & billing operations | Running billing through the standard billing service and collecting all revenue centrally. Customers pay subscription fees by card on file or by prepayment, so there is no customer credit; non-payment stops service. Stopping and resuming service for non-payment is mostly automated and done here, including telling the customer, mostly in-app; the Product Team can see it. It handles card chargebacks as routine and hands one to Disputes & claims only if it becomes a legal claim. The billing service is separate from the finance system: its configuration and data sit here. |
| Accounting & financial reporting | The books: per-team and consolidated accounts, the period close and financial statements. It owns the profit participation rules that Business Support applies when it calculates each team's share. Also fraud controls: preventing, detecting and investigating financial fraud under Compliance's strategy. It owns the configuration and data of the finance system. |
| Payables | Paying suppliers, for the corporation's own purchases and for the purchases Product Teams make within their limits. Also reimbursing employee expenses and issuing and controlling company cards, with the spend reported back to each team against its budget. |
| Tax & statutory filings | Tax returns and statutory financial filings; sales tax is handled by the billing provider |

### Shared Operations
What the Management Team provides to, or runs for, the whole corporation.

| Subdomain | Responsibility |
| --- | --- |
| Standards | Approving the technical standards the Technical Team proposes, and turning regulatory requirements into working standards. Only approved standards bind teams. It also approves the retirement of a standard and decides a team's request for an exception, after the Technical Team's advice. |
| Shared services management | The service agreements with the Business Support and Technical Teams for the services they provide |
| Workplace technology & support | The corporation's workplace technology for a remote workforce: devices, company software and services, and support for the people who use them, within Business Support's security and access policies. Also planning and reviewing the company's internal systems, and disposing of old equipment. It administers the platform of the HR/payroll and finance systems (accounts, integrations, vendor contact), and staff accounts and access to the billing provider's console. |
| Procurement | Buying for the corporation and managing its vendors, for example workplace devices and company software. Product Teams buy for themselves within their limits, with Business Support's advice. |

### Team Management
How the Management Team runs itself. The same TMLU framework applies to every team. This is the team's own self-management; it mirrors the Management and Finance domains of a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Consensus decisions & escalation | Making the Management Team's own collective decisions by consensus. When the team deadlocks, it first brings the matter to Business Support for coaching through it; if that doesn't resolve it, the CEO or the CTO decides, depending on the domain the matter belongs to and how weighty it is. |
| Membership & hiring | Selecting and hiring the team's own members within corporate personnel and budget procedures. Also the team's side of a member's resignation, before it passes to Employment & separation. |
| Responsibilities & TMLUs | Allocating responsibilities among Management Team members. The operating model proposes the TMLU for Management Team members too; that is not yet ratified. Also reallocating responsibilities and planning cover in a member's long absence. |
| Project management | Planning and coordinating the team's own work, matching it to members' commitments and tracking progress |
| Team budget & profit-share allocation | The Management Team's own operating budget, and allocating its share of corporate profits to whatever the team decides, with the board's approval. Corporate retained funds belong to Capital planning. The corporation's own capital spending is planned here; routine spending is decided inside the team and larger items go to the board. |

## Decisions from review

| Question | Decision |
| --- | --- |
| Where does product portfolio management sit? | In **Strategy & Governance**. It manages the portfolio of products and product teams (Positivity, Product B, Product C), not financial investments, so it belongs with the strategy it carries out. Its link to capital planning is defined in the [context map](context-map.md). |
| Is investor relations its own domain? | No. New and existing investor relations are part of **Finance & Investor Relations**, with capital planning and the finance transactions (revenue collection, accounting, payables, tax), because all of them concern raising, collecting and accounting for money. |
| Does Standards belong with governance or shared services? | With shared services, in **Shared Operations**. Both are services the Management Team provides to every other team. |
| Are strategy and governance one subdomain? | No. They are separate subdomains in one domain, **Strategy & Governance**. |
| How are domains and subdomains held in the knowledge graphs? | As `Domain` and `Subdomain` nodes, added to the shared schema: a subdomain is `part_of` its domain, and a domain is `owned_by` its team. This applies to all four team graphs. |
| Where is Durion located? | The legal entity is incorporated in **Delaware, USA**, from 1 January 2027. Team members work **remotely across the US** to start. Customers are in the **US only** to start, possibly Canada next. Corporate documentation will follow into the RAG and the knowledge catalog. |
| Which jurisdiction do agents apply? | **The US is primary and Canada secondary; global goals stay in the background.** This replaces always comparing the EU, the US and the UK. |
| What happens to the original poster's capability nodes? | They are **deleted** from all four graphs. The v1 poster and the git history keep the record. |
| Who owns employment termination? | A new Human Resources subdomain, **Employment & separation**: employment agreements, the termination decision and its execution, and offboarding. |
| Who approves IP assignments and owns Durion's intellectual property? | **Product portfolio management.** Business Support's Legal domain prepares assignments and registrations. |
| Who owns the TMLU procedures? | **Governance**, which also holds the original TMLUs for termination cases. |
| Who owns the profit participation rules? | **Accounting & financial reporting.** Business Support applies them. |
| Who owns the corporate brand and corporate communications? | A new Strategy & Governance subdomain, **Brand & corporate communications**. Product brands stay with their Product Teams. |
| Who runs workplace technology and buys for the corporation? | The **Management Team**, in two new Shared Operations subdomains: **Workplace technology & support** and **Procurement**. The rule: activities for the corporation belong to the Management Team; advice and guidance for Product Teams belong to Business Support. Product Teams place their own orders and manage their own vendors within their limits, and Payables pays. |
| How do the Management, Business Support and Technical Teams run themselves? | Each gets a **Team Management** domain mirroring the Product Team's self-management: Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, and Team budget & profit-share allocation (the Management Team's was first named Team budget; renamed below). |
| How are roles and base pay set? | The **Management Team** determines the roles and their base pay and publishes them on the company intranet (**Talent acquisition** keeps the role and pay frameworks). Every role has a known, published pay rate based on the **South Carolina (US) market**, adjusted yearly for inflation. South Carolina is the pay benchmark; it does not say where people work. |
| How can team members earn more than base pay? | Through **profit sharing, team and corporate**. Base pay stays the published rate for the role. |
| Is the Management Team included in corporate profit sharing? | **Yes.** This replaces the earlier reading that the Management Team has no profit share. Its Team Management subdomain is renamed from Team budget to **Team budget & profit-share allocation**, matching Business Support and the Technical Team. |
| Do Product Team members share in corporate profits? | **No.** Product Team members share in their own product's profits only. |
| What may the Management Team's profit share be used for? | **Whatever the team decides.** It is not limited to payments to members. |
| The Management Team sets the profit rules it is paid under. Is there a check? | **Yes: the board approves.** |
| Does the hiring and pay model change by country? | No. Durion uses the **same hiring and pay model in other countries**. |
| Do the South Carolina rates carry over to other countries? | **No.** In another country or region, base pay is based on the market of Durion's **corporate headquarters in that country or region**. The South Carolina benchmark is for the US only. |
| Who owns disputes and litigation: receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims against suppliers? | The **Management Team**, as an activity for the corporation. Business Support's Legal domain keeps advising Product Teams and supports the case. |
| Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions? | The **Management Team**, as a reserved authority. Product Teams and Business Support keep handling their own product and security incidents below that level. |
| Who owns employee relations: receiving conduct or wage complaints, investigating them, deciding outcomes short of termination and protecting people who report? | **Human Resources**, added to its existing subdomains rather than a new one: mainly **Employment & separation** (complaints, investigation, outcomes) and **Organizational well-being** (protection and support). |
| Who keeps a product running when its Product Team cannot? | The **Management Team arranges cover** case by case from whoever is available. There is no standing operator, and the Technical Team still runs nothing in production. |
| Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked? | It follows the standards path: the **Technical Team proposes, Standards approves**. Each Product Team owns and oversees its own agent within those standards. |
| Who owns business continuity? | Product backup and recovery requirements follow the standards path (the Technical Team proposes, **Standards** approves) and each Product Team meets them. The corporation's own continuity plan sits with **Enterprise risk**. |
| Who owns what Durion owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)? | The **Product Team**, within delegated limits. **Revenue collection & billing operations** issues the credit or refund through central billing, and Business Support advises. |
| Who coordinates and approves what Durion says outside during a declared emergency? | **Brand & corporate communications**, for every outside audience. Product Teams still deliver messages to their own customers. |
| Who holds emergency (break-glass) access to critical accounts held by one person or one team? | The **Management Team**, in **Workplace technology & support**. |
| Who runs a change that every Product Team must make by a fixed date? | **Shared services management** declares it mandatory and tracks it to the date. The Technical Team supplies the method and tooling, and each Product Team does the work in its own product. |
| Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider? | **Procurement**, including supplier risk and exit planning. The Technical Team keeps selecting the vendor and Business Support's Legal drafts. |
| Who records which third-party and open-source components each product ships? | Each **Product Team**, for its own product, using tooling from the Technical Team. The Technical Team keeps a register of what it has recommended and who adopted it. |
| Which Management subdomain holds disputes and litigation? | A new Risk & Compliance subdomain, **Disputes & claims**. Business Support's Legal domain advises and supports. |
| Which Management subdomain declares and coordinates an emergency? | **Enterprise risk**, alongside the corporate continuity plan. |
| Which Management subdomain arranges cover for a product whose team cannot run it? | **Product portfolio management.** |
| Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)? | The **Product Team**, in Product succession & continuity. Product portfolio management still decides the retirement. |
| Who keeps the corporation's own records and the list of who may bind it (directors and officers, minutes and resolutions, registered agent and official mail, signatories and the bank mandate)? | **Governance.** Capital planning operates the bank controls under that authority. |
| Who sets the code of conduct and the conflict-of-interest rule for consensus decisions? | **Governance** sets both. Every team applies them, and Human Resources uses the code in investigations. |
| Who owns time worked, leave and the record of where people work? | Split inside Human Resources: time worked and leave in **Payroll & benefits**; the work-location record in **Employment & separation**. |
| Who owns people strategy, workforce planning, collective redundancy and outplacement? | Human Resources: people strategy and workforce planning in **Talent acquisition**; collective measures and outplacement in **Employment & separation**. |
| Who owns workplace health and safety? | **Organizational well-being** runs it day to day; **Compliance** tracks the obligations and reporting. |
| Who owns employee expenses, company cards and financial fraud? | All three sit in Finance: expenses and cards in **Payables**, fraud controls in **Accounting & financial reporting**. **Compliance** is responsible for the fraud-prevention strategy. Finance reports the spend back to the teams against their budgets. |
| Who decides customer credit and what happens on non-payment? | Neither is a case-by-case decision. Customers pay subscription fees by **card on file or prepayment**, so there is no customer credit, and **non-payment stops service**. |
| Who owns the end of a customer subscription (off-boarding)? | **Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it.** The subdomain in each team is not yet named. |
| Who owns sales partners (resellers, referral partners, marketplaces)? | **Out of scope for now.** The leaning is that each Product Team manages its own when the need arises. |
| Who owns trade compliance (sanctions screening, export control, product classification)? | **Compliance** owns the programme and the screening; each **Product Team** classifies its own product. Business Support's Legal domain advises. |
| Who owns lobbying, community relations and benchmarking? | Lobbying and community relations are **out of scope for now**. Benchmarking sits with **Strategy**. |
| Who measures and improves the company's own processes, and is there a company-wide quality system? | **Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function. Who organizes the walks is an open question. |
| Who plans the company's internal (non-product) systems and disposes of old equipment? | **Workplace technology & support** takes both. |
| Who owns restructuring, mergers, acquisitions and exit? | **Product portfolio management** for product-level moves (selling or spinning off a product); **Strategy** for company-level ones. |
| Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? | **Product portfolio management.** |
| Who holds the company-wide view of key-person dependency? | Nobody centrally. **Each team manages its own**, including the Management, Business Support and Technical Teams. |
| Who leads when a government agency opens an inquiry or audit? | **Compliance always leads** and is the single point of contact. The subdomain that knows the subject supplies the facts and records. |
| Who owns customer data that is lost or corrupted inside a product without a security breach? | The **Product Team, with Business Support**, reporting the actions taken back to the Management Team. |
| Is there an independent audit of Durion's books and controls? | **Governance arranges it**: an outside auditor who reports to the board. |
| Who handles a complaint about a Management Team member? | **Governance** takes complaints about Management Team members. **Human Resources** takes reports about Governance. |
| Who organizes the kaizen and gemba walks through which teams share process improvements? | Business Support's **Coaching & Advice** domain, in **Team & individual coaching**. |
| Which subdomains hold customer off-boarding in each team? | Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules. |
| Who stops and resumes service on non-payment, and who tells the customer? | The process is mostly automated and **Revenue collection & billing operations** does all of it, including telling the customer, mostly in-app. The Product Team does not act but can see what has happened to its customers. |
| Which Management subdomain receives the report after customer data is lost or corrupted without a security breach? | **Enterprise risk.** |
| Who decides the outcome of a complaint about a Management Team member? | There is still some hierarchy in management: **C-level executives decide for team members below C-level, and the board decides for C-level executives.** |
| Which roles are C-level executives? | To start, a **CEO** and a **CTO**. |
| How do the executives fit a Management Team that decides by consensus? | **Named authority in specific areas.** Consensus stays the rule, and **Governance** keeps the list of decisions that belong to the CEO or the CTO. The only entry named so far is the outcome of a complaint about a member below C-level. |
| Which Coaching & Advice subdomain organizes the kaizen and gemba walks? | **Team & individual coaching.** |
| Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers? | **Hand-over on escalation.** Revenue collection & billing operations handles a chargeback as routine and hands it to **Disputes & claims** only if it becomes a legal claim. Disputes & claims covers every claim by or against the company, whoever the other party is. |
| Who sets the C-level roles? | The **board**. To start, the board is the founders and whoever the investors decide to put on it. |
| When does a card chargeback become a legal claim? | When the **third-party billing provider hands the issue back to Durion**. From then it is a legal claim that the Management Team handles, in **Disputes & claims**. |
| Which Product Team subdomain decides a service credit or refund for a customer? | **Customer success & accounts.** Revenue collection & billing operations issues it through central billing and Business Support advises, as already decided. |
| Is there a separate delegated limit for service credits and refunds? | **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog. |
| Where is a team member's resignation handled? | It starts in **the member's own team**, in Membership & hiring, and passes to **Employment & separation** for the employment side. |
| Where does a team member's long absence sit? | **Split.** Administering the leave sits in **Payroll & benefits**. Reallocating the absent member's responsibilities and planning cover sit in **the member's own team**, in Responsibilities & TMLUs. |
| Who may request a legal hold? | Business Support's **Legal** domain, **Disputes & claims** and **Compliance** may each request one directly from Records management & retention. **Tax & statutory filings** goes through Compliance. |
| How far do legal holds and the retention schedule reach? | **Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out. |
| Where does investigating a complaint about a Management Team member sit? | In **Employment & separation** by default. A complaint about a C-level executive is investigated by an external investigator managed by the **board** (see the later row). Where the outcome is decided is unchanged. |
| Who proposes retiring an approved standard, and who decides an exception to one? | Same path as approval. The **Technical Team** proposes a retirement, and any team may ask it to; **Standards** approves. A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice. |
| Who runs the corporation's HR/payroll and finance systems? | **Split by layer.** **Workplace technology & support** administers the platform (accounts, integrations, vendor contact). **Payroll & benefits** and **Accounting & financial reporting** own the configuration and the data of their own system. |
| Who plans the corporation's own capital spending? | The Management Team's own **Team budget & profit-share allocation** subdomain, like any team's budget. **Capital planning** stays with the portfolio. |
| Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed? | **Out of scope for now**, like sales partners. |
| Who watches the risk from AI agents and from the AI model providers they depend on? | **Split by ownership.** Each **Product Team** reports its own agents' risk to **Enterprise risk**, as it does other product risk. The Technical Team's **Automation & agent tooling** watches model providers and tells the teams when a model changes or is ending. |
| Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date? | **Technology portability & migration methods** supplies the method and **CI/CD practices & pipeline tooling** supplies the tooling. |
| Does a subdomain say who does the work? | **No.** A subdomain says where a responsibility lives. Who does the work inside it is a role question; candidate roles are in the [role map](role-map.md), none agreed yet, and role questions stay parked (open question 7) instead of being answered with a subdomain. |
| Where does approval of the corporation's own capital spending sit? | **Split by size.** Routine spending is decided inside the Management Team; larger items go to the **board**. |
| Is the standard billing service part of the finance system? | **No, it is separate.** Its configuration and data sit in **Revenue collection & billing operations** and the vendor relationship stays with Procurement. **Workplace technology & support** handles staff accounts and access to the provider's console. |
| Where does Business Support's advice on service credits and refunds sit? | **In two places, by question.** **Contract support** advises on what the contract obliges; **Pricing, budgeting & expense advisory** advises on the financial effect. |
| Can a Management Team member's complaint be investigated from inside? | **Nobody investigates a complaint about themselves.** A complaint about a C-level executive is investigated by an external investigator managed by the **board**. Further special cases are not modelled. |
| Are the board member, the outside auditor and the registered agent roles? | **Yes, all three are roles.** Their home domain is Strategy & Governance, where Governance keeps board reporting, arranges the outside auditor and holds the registered agent and official mail. |
| Can someone outside Durion hold a role, given that external parties connect through an anti-corruption layer? | **Yes, both apply.** A role says what someone answers for, and an external party says how the organization talks to them. An outside firm (for example the outside auditor or the registered agent) holds its role and still connects as an external party through an anti-corruption layer. Who holds a role, inside or outside, is a separate fact from the role. |
| Where do changes to the board's membership (adding and removing board members) sit? | **Governance**, which keeps the register of directors. Existing investor relations contributes the investors' board nominations. |
| How are the Management Team's own deadlocks resolved? | **First, Business Support coaches the team through it** (Consensus facilitation & escalation support). **If that doesn't resolve it, the CEO or the CTO decides**, depending on the domain the matter belongs to and how weighty it is. Which matters count as weighty enough is not set here. |
| How is a capability's degree of automation recorded? | With two attributes on each capability. **Mode** says how the work is done: deterministic (programmable), AI-autonomous, AI-led and human-approved, AI-assisted, or human-only. **Provider** says who does it: in-house, or a third-party expert service (legal and regulatory, tax, audit and the like), which may itself be a person, AI or any combination. For a third-party capability the mode describes Durion's part in it. Bought software is not a provider value; build or buy is a separate question for later. |
| Can a capability have more than one mode? | **Yes.** It has one primary mode, the one that determines how much of a person's time it needs, and optional secondary modes. Capabilities are not split by mode. |
| Does the Management Team get its legal advice in-house or from an outside expert service? | **From a third-party expert service**, as Business Support does. Where the substance of a Management capability is legal advice or legal judgement, outside legal counsel provides it and a Management role instructs them and approves or works with the result. Recorded on each such capability as `provider: third-party`. |
| Does new-hire intake approve the hire a team has selected? | **Yes, but only against specific published conditions of employment.** The Management Team approves each hire before employing the person, and may decline only where a published condition is not met (for example conditions that insurance, risk or the law are expected to require, such as a background check or the right to work in the jurisdiction). **Otherwise it does not substitute its judgment for the team's**: the choice of person stays with the team. The approval sits in **Talent acquisition** (new-hire intake). The conditions themselves are still to be defined. |
| Do the checks and the approval of a hire come before or after the employment agreement? | **Before.** The checks against the published conditions of employment and the approval at intake are completed first; the employment agreement is prepared and signed only for an approved hire, so no agreement exists that might have to be undone. |
| Where does a background check on a hire sit? | **Only in Human Resources**, after the team has selected, as a published condition of employment. Business Support's preliminary candidate screening never includes it. Within Human Resources the capability graph places it in **Employment & separation** (candidate; to confirm). |
| How do insurers' requirements reach the published conditions of employment? | **Through Enterprise risk.** Insurers connect to Enterprise risk, which passes the conditions that insurers and the risk position require to **Talent acquisition**, where the conditions of employment are kept and published. Compliance supplies the conditions the law requires. |
| When is employment eligibility verified, given that the other checks come before the employment agreement? | **After the offer is accepted, and before or at the start of work.** The background check and the approval stay before the employment agreement; the hire is approved **on condition that eligibility is verified**. This refines the decision that checks come before the agreement, following the evidence gathered for the hiring journey (`mgmt:rag/research-note-employment-eligibility`; US federal; evidence, not legal advice). |
| Who makes the offer to the person a team has selected: the team or the Management Team? | **The Management Team, in Talent acquisition, on the team's selection.** The corporation is the employer, and the offer carries the published role, its base pay and the published conditions of employment. The team still chooses the person; the offer does not reopen that choice. Decided 4 December 2026, from the contracts for the hiring journey. Where the offer falls in the order of checks, approval and agreement is **to be decided** (left open on 4 December 2026; open question 9). |
| Where does granting a new employee's access to company systems sit: in Workplace technology & support, or in Business Support's Identity & access management? (Raised by three domain agents as a cross-team conflict while the journey *Employing a person a team has selected* was written.) | **Split** (4 December 2026). **Workplace technology & support** creates the new employee's accounts and issues the device, as part of joiner setup (`mgmt:capability/joiner-and-leaver-setup`, `mgmt:capability/device-provisioning-and-lifecycle`). Business Support's **Identity & access management** grants, reviews and revokes access under the access policy (`bss:capability/access-provisioning`); the access policy stays with Business Support (Security policy & risk). Joiner setup triggers access provisioning. The existing wording "staff access to any company system sits in Workplace technology & support" is read as the accounts and their administration; what an account may reach is granted in Identity & access management. |
| Is hiring a team member one journey for all four teams, or one per team? (4 December 2026) | **One shape.** The four teams' hiring journeys were proposed separately and drifted apart; nothing recorded says they should differ. Common journeys are to be described once as an abstract shape, with a concrete shape per team that differs only where a difference is deliberate and recorded. The Product Team journey is the starting pattern. The method (how the abstract and concrete shapes are represented and checked) is to be proposed by the Technical Team's Knowledge Engineering domain and is not yet decided. |

## Responsibilities confirmed in review

| Responsibility | Subdomain |
| --- | --- |
| Payroll and benefits administration | Payroll & benefits |
| Cash flow and treasury | Capital planning |
| Revenue collection: running billing through the standard billing service and collecting all revenue centrally | Revenue collection & billing operations |
| The books: per-team and consolidated accounts, the period close and financial statements | Accounting & financial reporting |
| Paying suppliers for the corporation's purchases and for purchases Product Teams make within their limits | Payables |
| Tax returns and statutory financial filings; sales tax is handled by the billing provider | Tax & statutory filings |
| Insurance | Enterprise risk |
| Setting limits for outside buying, delegated contract signature and team pricing | Governance |
| Holding original TMLUs for cases that lead to termination (teams keep their own records otherwise) | Governance |
| Approving technical standards proposed by the Technical Team | Standards |
| This organization ontology repository (`durion-organization`) and its tooling | Governance |

## Open questions

1. *Resolved:* how the Management Team's own deadlocks are resolved (see Decisions from review).
2. Whether Management Team members have TMLUs (proposed in the operating model, not ratified).
3. Which Management subdomain uses Business Support's analytics methods. The context map places it in Strategy until decided.
4. Whether there are pay adjustment bands for employees in high-wage areas of the US. To be decided once Durion has products.
5. How the Management Team's share of corporate profits is set and who agrees it. Tabled for now.
6. Which other decisions belong to the CEO or the CTO, beyond the outcome of a complaint about a member below C-level. Tabled for now.
7. Roles: who does the work inside a subdomain. Candidate roles are proposed in each team's role map (for example the [Management role map](role-map.md)), but none is agreed, so these stay open. Role questions raised so far: who in a team takes a member's resignation; how a complaint passes from intake to investigation; who supplies chargeback evidence; who in a team asks Standards for an exception, reports its AI agents' risk and takes model-provider notices; who carries out a legal hold on records a team holds; who feeds adoptions into the Technical Team's register.
8. Parked from the first phase 5 slice (*Hiring a team member*); none changes the journey, and each waits until contracts or tools need it:
   - How Compliance's obligations register and the published conditions of employment relate when a condition is required by law: whether the register is the single source and the condition cites it, or the condition is published only in Talent acquisition. Touches `mgmt:capability/obligations-register-publication` and `mgmt:capability/conditions-of-employment-publication`.
   - How "personal data stays inside this domain" (Human Resources) fits an outside screening provider holding check results and Business Support holding applicant records during screening, and which retention and privacy rules cover check results and verification records. Touches `mgmt:capability/pre-employment-background-check`, `mgmt:capability/employment-eligibility-verification` and Business Support's Records management & retention and Privacy & data protection.
   - Whether a screening provider is added to the context map as an external party, bought through Procurement and subject to Business Support's vendor security requirements.
   - Whether the employment-eligibility and background checks sit in Employment & separation (as the capability graph has them) or beside intake in Talent acquisition.
   - Whether the other journeys that use new-hire intake (the other teams' hiring, a new venture's first members, a team rebuild) use the three check capabilities, and whether the conditions apply to a transfer or member exchange.
9. From the first phase 6 slice (contracts for *Hiring a team member*): the questions the agents put to the steward (where the journey goes after a decline or a withdrawal; how the selected person's applicant record reaches Human Resources; what happens to a signed agreement when eligibility is not verified; whether a hire can be approved while no condition is published; which Enterprise risk capability is the source of the conditions insurers require), the hand-overs that have no context-map row, the disagreements between the teams' context maps on the Talent acquisition rows, and the parked points, including the Technical Team's proposals for the contract template, the error scheme and the graph types to put to Standards. **To be decided, left open by the steward on 4 December 2026:** whether the offer of employment comes before the checks and approval (a conditional offer) or after them; the journey lists it as stage 2 without fixing the order. All are listed in the [phase 6 review notes](../../product-team/domain-models/reviews/member-hiring-phase-6.md); none is decided.

## Connections and coupling

How the subdomains depend on each other, and where domains must be kept apart with anti-corruption layers, is in [`context-map.md`](context-map.md).

## Next steps

Give each subdomain its own domain model in this folder.
