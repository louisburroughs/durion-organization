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

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Management Team domain map: 27 subdomains grouped into six domains" width="100%"></a>

## Domains and subdomains

### Human Resources
The Management Team owns employment, payroll and benefits. Hiring decisions stay with the teams, and Business Support equips them. Personal data stays inside this domain.

The hiring and pay model: the Management Team determines the roles and their base pay and publishes them on the company intranet. Every role has a known, published pay rate, based on the South Carolina (US) market and adjusted yearly for inflation. Team members can add to their earnings through profit sharing, both team and corporate: Product Team members share in their product's profits and not in corporate profits, while the Management Team, like the Business Support and Technical Teams, is included in corporate profit sharing. The same hiring and pay model applies in other countries, but the South Carolina rates do not carry over: there, base pay is based on the market of Durion's corporate headquarters in that country or region.

| Subdomain | Responsibility |
| --- | --- |
| Talent acquisition | The hiring procedures and the role and pay frameworks that teams hire within: determining the roles and their base pay rates (based on the South Carolina market in the US, and on the market of the corporate headquarters in each other country or region) and publishing them on the company intranet. Also taking on the people a team has selected, and placing new hires and developing employees in the Technical Team |
| Talent retention | Keeping people: pay and reward decisions within the published pay rates, including the yearly inflation adjustment, informed by engagement signals and by the Technical Team's advancement and transfer outcomes |
| Organizational well-being | Benefits and well-being programmes, protection and support for people who raise a complaint, and aggregate people-risk signals for enterprise risk (never individual data) |
| Payroll & benefits | Payroll and benefits administration, including paying the bonuses teams allocate from their profit participation |
| Employment & separation | Employment agreements, employee relations (receiving conduct and wage complaints, investigating them and deciding outcomes short of termination), the decision to terminate employment (reserved to the Management Team) and carrying it out, and offboarding. It draws on the original TMLUs that Governance holds. |

### Strategy & Governance

| Subdomain | Responsibility |
| --- | --- |
| Strategy | Corporate strategy: the themes and goals the portfolio and capital follow, informed by investors, strategic partners, key accounts and market intelligence |
| Governance | Delegated and reserved authority and the operating rules: the limits for outside buying, delegated contract signature and team pricing; signing contracts above delegated limits; resolving escalated deadlocks; the TMLU procedures, and the original TMLUs for cases that lead to termination; the disclosure policy; board reporting; the proposed constitution; and this organization ontology repository (`durion-organization`) and its tooling |
| Product portfolio management | The portfolio of products and Product Teams: investment cases, authorizing new ventures, succession, transfer and retirement of products, and determining whether a team is failing. It owns Durion's intellectual property and approves the IP assignments Business Support prepares. |
| Brand & corporate communications | The Durion Support Services corporate brand (logos, design system and style guide) and its rules, and corporate communications. Product brands, such as Positivity, stay with their Product Teams. |

### Risk & Compliance

| Subdomain | Responsibility |
| --- | --- |
| Enterprise risk | Enterprise risk and risk appetite reporting, drawing delivery, financial, technical, security and aggregate people risk from every domain and team; and insurance |
| Compliance | Legal and regulatory obligations and the controls that meet them, published once for every domain; filings, inspections and control testing with regulators and auditors |

### Finance & Investor Relations
The money itself. Financial advice to Product Teams belongs to Business Support.

| Subdomain | Responsibility |
| --- | --- |
| Capital planning | Capital allocation and funding envelopes for the portfolio, cash flow and treasury, credit facilities and payment runs |
| New investor relations | Raising capital: pitches, due diligence, term sheets and offering filings |
| Existing investor relations | Reporting to investors and shareholders under the disclosure policy: use of capital, portfolio progress, financial statements, votes and feedback |
| Revenue collection & billing operations | Running billing through the standard billing service and collecting all revenue centrally |
| Accounting & financial reporting | The books: per-team and consolidated accounts, the period close and financial statements. It owns the profit participation rules that Business Support applies when it calculates each team's share. |
| Payables | Paying suppliers, for the corporation's own purchases and for the purchases Product Teams make within their limits |
| Tax & statutory filings | Tax returns and statutory financial filings; sales tax is handled by the billing provider |

### Shared Operations
What the Management Team provides to, or runs for, the whole corporation.

| Subdomain | Responsibility |
| --- | --- |
| Standards | Approving the technical standards the Technical Team proposes, and turning regulatory requirements into working standards. Only approved standards bind teams. |
| Shared services management | The service agreements with the Business Support and Technical Teams for the services they provide |
| Workplace technology & support | The corporation's workplace technology for a remote workforce: devices, company software and services, and support for the people who use them, within Business Support's security and access policies |
| Procurement | Buying for the corporation and managing its vendors, for example workplace devices and company software. Product Teams buy for themselves within their limits, with Business Support's advice. |

### Team Management
How the Management Team runs itself. The same TMLU framework applies to every team. This is the team's own self-management; it mirrors the Management and Finance domains of a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Consensus decisions & escalation | Making the Management Team's own collective decisions by consensus. How its own deadlocks are resolved is an open question. |
| Membership & hiring | Selecting and hiring the team's own members within corporate personnel and budget procedures |
| Responsibilities & TMLUs | Allocating responsibilities among Management Team members. The operating model proposes the TMLU for Management Team members too; that is not yet ratified. |
| Project management | Planning and coordinating the team's own work, matching it to members' commitments and tracking progress |
| Team budget & profit-share allocation | The Management Team's own operating budget, and allocating its share of corporate profits to whatever the team decides, with the board's approval. Corporate retained funds belong to Capital planning. |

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

1. How the Management Team's own deadlocks are resolved.
2. Whether Management Team members have TMLUs (proposed in the operating model, not ratified).
3. Which Management subdomain uses Business Support's analytics methods. The context map places it in Strategy until decided.
4. Whether there are pay adjustment bands for employees in high-wage areas of the US. To be decided once Durion has products.
5. How the Management Team's share of corporate profits is set and who agrees it. Tabled for now.
6. Which Management subdomains hold three responsibilities decided on 3 December 2026 and not yet placed: disputes and litigation, emergency declaration and coordination, and arranging cover for a product whose team cannot run it.

## Connections and coupling

How the subdomains depend on each other, and where domains must be kept apart with anti-corruption layers, is in [`context-map.md`](context-map.md).

## Next steps

Give each subdomain its own domain model in this folder.
