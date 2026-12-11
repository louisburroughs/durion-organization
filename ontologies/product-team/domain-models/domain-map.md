---
id: pt:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Product Team domain map

## Purpose

Product Teams are the point of Durion's operating model. Each one **approximates an autonomous enterprise**: it owns the operational and commercial lifecycle of one product (development and DevOps, sales and marketing, and customer support), has no traditional managers, decides collectively by **consensus, never by voting**, and shares in its product's profits. Every team has a product ontology at its core, which preserves its knowledge independently of implementation.

This model applies to every Product Team. It describes how a team runs, not what its product knows: each product's own ontology (for example Workshop, Positivity's ontology) lives with the product and follows the [product ontology guidelines](../../../guidelines/product-ontology/README.md).

Autonomy has edges. The Management Team holds reserved decisions; Business Support and the Technical Team enable without gating; and a team accepts as given only approved standards, security and privacy policy, and legal and financial obligations.

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Product Team domain map: 27 subdomains grouped into seven domains" width="100%"></a>

## Domains and subdomains

### Product Development
Development and DevOps. The team builds, deploys and runs its product; the Technical Team supplies practices and tooling but runs nothing.

| Subdomain | Responsibility |
| --- | --- |
| Product design & UX | Designing the product's user experience and interface, and keeping the product's own design system, using the Technical Team's design methods where they help |
| Product engineering | Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards |
| DevOps | Deploying and running the product in production, including its pipelines and embedded billing integration |
| SRE | Site reliability engineering: keeping the product reliable, and handling incidents with Business Support's security operations where security is involved. SRE also provides the team's own product-development sandboxes, its non-production environments for development and testing. |

### Go-to-Market
Sales and marketing. The team produces its own marketing and analysis using Business Support's methods and training.

| Subdomain | Responsibility |
| --- | --- |
| Marketing | The team's own positioning, materials and campaigns, grounded in the product ontology |
| Sales & customer contracts | Winning customers and agreeing terms. Business Support drafts contracts. Signature routing checks that the team's own approval is on record and that every term is within the published standard terms; it checks no value (C-01, P-41, fourth open register, 11 December 2026). A contract on the standard terms is signed under delegated authority by a Contract support role on Governance's list of delegated signatories (Sales receives the signed result; conflict 10, 9 December 2026), and the Management Team signs a contract with any term outside them, whatever its value. The contract register includes the service levels promised to each customer. |
| Pricing & subscriptions | Setting prices and plans within the Management Team's pricing limits. Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally. |
| Business analytics | The team's own analysis of usage, customers and results |

### Customer Experience
Support and customer relationships.

| Subdomain | Responsibility |
| --- | --- |
| Customer support | Answering customers and guiding resolution, using the product ontology to interpret questions |
| Customer success & accounts | Keeping customers successful, renewals and expansion. Also deciding service credits and refunds within the team pricing limit, and carrying out customer off-boarding. |
| Customer feedback & discovery | Turning questions, complaints and signals into needs for the roadmap |
| Customer onboarding & education | Onboarding new customers, and the user guides, help content and training they learn the product from, written from the product ontology. Also leading customer-specific setup (configuration, data migration, integration, customer acceptance), for new customers and for expansions that need it, with Product engineering and DevOps. |

### Product Ontology
The team is accountable for its product ontology. The Technical Team supplies the methods and tooling; the [product ontology guidelines](../../../guidelines/product-ontology/README.md) set the rules. Decision rights are agreed once by consensus in Ontology bundle setup; the first model, the context map and agent tool exposures need team consensus; ordinary entries are approved in Catalog stewardship & change control under those rights (steward survey, Product Ontology 1).

| Subdomain | Responsibility |
| --- | --- |
| Domain modeling & context mapping | Strategic domain modeling, subdomains, bounded contexts and their relationships. The Model decision record holds modeling and boundary choices and each business rule's decision as a DDR; ADRs stay in Product engineering's ADR set. |
| Knowledge acquisition & practitioner research | RAG sources and AI-assisted interviews and observation of practitioners, with the privacy safeguards. Recruitment and any incentive sit here (Practitioner interviews and observation). |
| Catalog stewardship & change control | The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact. Also reviewing that a rule is right, using the Technical Team's method. It gathers all findings into one pre-release report for Release planning. |
| Contracts & MCP tool catalog | Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog. Access capabilities are kept in Permissions catalog maintenance and the lexicon is generated in MCP catalog generation. |

### Management
How a team without managers governs itself. This is the team's own self-management, not the Management Team.

| Subdomain | Responsibility |
| --- | --- |
| Consensus decisions & escalation | Making collective decisions by consensus. When consensus fails, Business Support can coach the team through it, advise it and facilitate (a Coaching & Advice member, outside the debate, helps the team reach consensus; Business Support carries no messages between sides). If the team and facilitation both fail, the team's Consensus facilitator sends the matter to the Management Team for a decision and records that decision. The decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team. The team never sends a matter to the board of directors; the board of directors weighs in only when the Management Team cannot reach consensus (The Board, 10 December 2026, E-0 to E-3; [`open-register-3/REVISIT.md`](../../management/domain-models/reviews/open-register-3/REVISIT.md)). |
| Membership & hiring | Selecting and hiring members within corporate personnel and budget procedures, selecting members from the Technical Team, arranging exchanges, and removing a member from the team (which does not end their employment). Also the team's side of every member's departure, before it passes to Employment & separation. |
| Responsibilities & TMLUs | Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records. Also reallocating responsibilities and planning cover in a member's long absence, handing responsibilities back on return, and covering a non-return. |
| Project management | Planning and coordinating the team's own work: turning roadmap items into planned work, matching it to members' commitments, and tracking progress and trade-offs for the team's decisions. It also assembles the team's one risk report for each cycle, agreed by the team's consensus and sent to Enterprise risk in the Management Team (leftover decision L3, 9 December 2026). The team manages its own projects; there is no project manager role above it. |

### Finance

| Subdomain | Responsibility |
| --- | --- |
| Team budget & P&L | The team's operating budget and its product P&L, with Business Support's advice. The Management Team keeps the books. |
| Profit participation allocation | Allocating the team's share of net subscription profits to marketing, bonuses or R&D, and setting its bonus structure within corporate rules |
| Purchasing & outside services | Buying for the product and managing the team's own vendors within its limits, with Business Support's sourcing and vendor advice. The Management Team's Payables pays. |

### Product Evolution

| Subdomain | Responsibility |
| --- | --- |
| Product roadmap & improvement | Improving the product within its existing scope, informed by strategy, feedback and analysis |
| Local innovation | Innovations discovered in the team, shared with the Technical Team to generalize and reuse |
| New product & ontology proposals | Proposing a new ontology or application. The Management Team decides whether to authorize a new venture. |
| Product succession & continuity | Keeping a successful product supported. The Management Team decides on splitting the team, recruiting successors, transferring the product, or whether a team is failing. |

## What the team decides, and what is reserved

From the operating model:

| Delegated to the Product Team | Reserved outside the Product Team |
| --- | --- |
| Select and hire members within corporate personnel and budget procedures | Terminate employment; sign external contracts above delegated limits or assign IP |
| Remove a member from the team (not the company); recruit available members or arrange exchanges | Decide matters outside the team or exercise corporate signature authority |
| Allocate responsibilities; decide the marketing approach and product pricing within limits | Replace the product mandate with an entirely new product; declare a team failing |
| Allocate its profit participation to marketing, bonuses and R&D; decide its bonus structure within corporate rules | Abandon a product or materially change corporate obligations without approval |

## Decisions from review

| Question | Decision |
| --- | --- |
| Who covers design and user experience? | The team designs its own product: a new Product Development subdomain, **Product design & UX**. The Technical Team supplies design methods and reusable design systems. |
| Who onboards customers and writes user guides and help content? | A new Customer Experience subdomain, **Customer onboarding & education**. |
| Who places a team's orders and manages its vendors? | **The Product Team itself**, within its limits, with Business Support's advice. The Management Team's Payables pays. |
| Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)? | **The Product Team itself**, within delegated limits. The Management Team issues the credit or refund through central billing, and Business Support advises. |
| Who records the third-party and open-source components the product ships? | **The Product Team**, using tooling from the Technical Team. |
| Who owns the product's AI agent in production? | **The Product Team** owns and oversees its own agent, within AI standards that the Technical Team proposes and the Management Team approves. It also meets the approved backup and recovery requirements. |
| What is reserved to the Management Team in an emergency? | Declaring and coordinating an emergency that crosses teams or cannot wait for consensus, making the binding decisions, approving outside messages (the team still delivers messages to its own customers), holding break-glass access, running mandatory cross-team changes, and arranging cover when the team cannot run its product. The team keeps handling its own product incidents below that level. |
| Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)? | The **Product Team**, in Product succession & continuity. Product portfolio management still decides the retirement. |
| Who decides customer credit and what happens on non-payment? | Neither is a case-by-case decision. Customers pay subscription fees by **card on file or prepayment**, so there is no customer credit, and **non-payment stops service**. |
| Who owns the end of a customer subscription (off-boarding)? | **Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it.** The subdomain in each team is not yet named. |
| Who owns sales partners (resellers, referral partners, marketplaces)? | **Out of scope for now.** The leaning is that each Product Team manages its own when the need arises. |
| Who owns trade compliance (sanctions screening, export control, product classification)? | **Compliance** owns the programme and the screening; each **Product Team** classifies its own product. Business Support's Legal domain advises. |
| Who measures and improves the company's own processes, and is there a company-wide quality system? | **Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function. Who organizes the walks is an open question. |
| Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? | **Product portfolio management.** |
| Who holds the company-wide view of key-person dependency? | Nobody centrally. **Each team manages its own**, including the Management, Business Support and Technical Teams. |
| Who owns customer data that is lost or corrupted inside a product without a security breach? | The **Product Team, with Business Support**, reporting the actions taken back to the Management Team. |
| Who organizes the kaizen and gemba walks through which teams share process improvements? | Business Support's **Coaching & Advice** domain, in **Team & individual coaching**. |
| Which subdomains hold customer off-boarding in each team? | Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules. |
| Who stops and resumes service on non-payment, and who tells the customer? | The process is mostly automated and **Revenue collection & billing operations** does all of it, including telling the customer, mostly in-app. The Product Team does not act but can see what has happened to its customers. |
| Which Management subdomain receives the report after customer data is lost or corrupted without a security breach? | **Enterprise risk.** |
| Which Product Team subdomain decides a service credit or refund for a customer? | **Customer success & accounts.** Revenue collection & billing operations issues it through central billing and Business Support advises, as already decided. |
| Is there a separate delegated limit for service credits and refunds? | **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog. |
| Where is a team member's resignation handled? | It starts in **the member's own team**, in Membership & hiring, and passes to **Employment & separation** for the employment side. |
| Where does a team member's long absence sit? | **Split.** Administering the leave sits in **Payroll & benefits**. Reallocating the absent member's responsibilities and planning cover sit in **the member's own team**, in Responsibilities & TMLUs. |
| How far do legal holds and the retention schedule reach? | **Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out. |
| Who proposes retiring an approved standard, and who decides an exception to one? | Same path as approval. The **Technical Team** proposes a retirement, and any team may ask it to; **Standards** approves. A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice. |
| Who watches the risk from AI agents and from the AI model providers they depend on? | **Split by ownership.** Each **Product Team** reports its own agents' risk to **Enterprise risk**, as it does other product risk. The Technical Team's **Automation & agent tooling** watches model providers and tells the teams when a model changes or is ending. |
| Where does the method for checking that an ontology rule is right, not only consistent, come from? | The method is supplied from the Technical Team's **Ontology quality & validation tooling**. The review itself sits in the Product Team's **Catalog stewardship & change control**. |
| Where does customer-specific setup sit when a new customer starts (configuration, data migration, integration, customer acceptance)? | In **Customer onboarding & education**, with the integrations in **Product engineering** and the data migration and environment in **DevOps**. |
| Which Product Team subdomain keeps the record of service levels promised to customers? | **Sales & customer contracts**, as part of the contract register. SRE and Pricing & subscriptions read from it. |
| Which Business Support subdomain helps a Product Team when customer data is lost or corrupted without a security breach? | **Data governance & stewardship** leads. **Privacy & data protection** joins when personal data is involved. |
| Where does Business Support's advice on service credits and refunds sit? | **In two places, by question.** **Contract support** advises on what the contract obliges; **Pricing, budgeting & expense advisory** advises on the financial effect. |
| Can the Management Team decline to employ a person the team has selected? | **Only against specific published conditions of employment** (for example a background check or the right to work in the jurisdiction, where insurance, risk or the law require them). The Management Team approves each hire at intake on those conditions and **does not otherwise substitute its judgment for the team's**; the choice of person stays with the team. The conditions are still to be defined (see the Management Team's domain map). |
| Who makes the offer to the person the team has selected? | **The Management Team, in Talent acquisition, on the team's selection.** The team chooses the person and hands the selection over; the offer of employment comes from the corporation as employer, with the published role, base pay and conditions of employment. The offer does not reopen the team's choice. Decided 4 December 2026 (mirrors the Management Team's domain map). |
| Does the team have its own capability for each slot of the common hiring shape? (5 December 2026) | **Yes: every team fills every slot.** *Membership need identification* and *Vacancy definition* added as candidate capabilities in Membership & hiring. Recorded in the Management domain map for all teams. |
| What are the answers to the steward survey's questions for this team? (7 December 2026) | **The agent teams' responses, as confirmed by The Board**, recorded question by question in [Decisions from review: steward survey](decisions-steward-survey.md). Each row there is a decision of this table. Their knock-on effects on catalog entries, specifications, contracts, tool designs and context maps were carried through on 10 December 2026 (open register 2, confirmation 24). |
| How are the conflicts between steward-survey decisions settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#conflicts-between-decisions-9-december-2026); where they differ from the earlier rows, they prevail. Conflicts recorded for this team: 3, 6, 8, 9, 10, 14, 15, 16, 18, 19, 24. |
| How are the five points the conflict decisions left open settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#open-points-from-the-conflicts-9-december-2026). Points recorded for this team: 2, 3. |
| How are the points the open-point decisions left unsettled settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#what-the-open-points-left-9-december-2026). Points recorded for this team: L3. |
| Where does a matter go when the team cannot reach consensus? (10 December 2026) | **To Business Support for facilitation (a Coaching & Advice member outside the debate), then, only if the team and facilitation have both failed, to the Management Team for a decision on a decision that belongs to the team; never to the board of directors.** The team's Consensus facilitator sends the matter to the Management Team and records its decision. The decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team. The board of directors weighs in only when the Management Team cannot reach consensus. Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#the-third-open-register-10-december-2026) (E-0 to E-3). It replaces every earlier decision that sent a team's matter to Governance and then to The Board (open register, tech-066 and pt-116; open register 2, pt2-039, Strategy & Governance 6 and 7, confirmation 6; C-32 as far as it concerns the board's answer binding a team). |
| How are the points still unsettled after the second open register settled? (10 December 2026) | **The agent teams reached consensus; The Board gave its own answers on policy content, roles and evidence and accepted the recommended option where one stood.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#the-third-open-register-10-december-2026). Where they differ from the earlier rows, they prevail. |
| What did The Board confirm after the third open register? (10 December 2026) | **The escalation path is corrected** (K-01, K-03 to K-05, K-07): Business Support's "mediation" is facilitation by a Coaching & Advice member outside the debate, who carries no messages between sides; the Management Team decides only a decision that belongs to the team, and only after the team and facilitation have both failed, and then its decision binds; on a hiring decision it is input and the matter goes back to the team (with no consensus, no vacancy is opened, nobody is handed over and the team may withdraw the need); a Management decision cannot set a member's TMLU; the Management Team's Consensus facilitator records a referral to the board of directors. **Other answers touching this team:** an agreed profit-share allocation needs no outside approval (K-06); vendor exit plan, renegotiation and exit rest on the team's consensus (K-14); leavers are paid a bonus pro rata (K-15); a Product Team's own trial may run in production behind a switch for consenting customers (K-16); P-31's signature limit covers purchases only, and a customer contract follows Sales & customer contracts' own approval (K-17); the Management Team, not the board of directors, sets the upper dollar cap on delegated limits (K-18); the 60 and 30 days at a retirement are minimums (K-19); recordings and masked notes follow P-52, other raw material P-12 (K-20); a credit or refund is booked as a cost (K-23); P-40 governs a meeting with a personal stake and P-27 the record (K-24); the stage and branch changes applied in the third register stand (K-25). Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#points-confirmed-confirmations-3). |

## Open questions

The operating model lists these as still to define, and they set the real edges of a team's autonomy:

1. **The limits.** Pricing, spending, outside buying and delegated contract signature. The Management Team sets them; their values aren't defined yet. The check method is settled (steward survey, Finance 11): one check against the service catalog, and above it the Management Team decides; the values are still undefined.
2. **Escalation procedure.** The criteria for a persistent deadlock are settled: no such test exists, and the team and facilitation having both failed is enough (P-34; what an escalation holds is P-35; the receiving role is the Management consensus facilitator, R-12; fourth open register, 11 December 2026). **Settled by The Board on 10 December 2026 (third open register, E-0 to E-3; [`open-register-3/REVISIT.md`](../../management/domain-models/reviews/open-register-3/REVISIT.md)); this replaces the earlier wording of this question** (open register, tech-066 and pt-116; open register 2, pt2-039, Strategy & Governance 6 and 7, confirmation 6; C-32 as far as it concerns the board's answer binding a team). The path is: direct discussion and consensus facilitation first (for every matter, and any member may escalate once facilitation has failed); then Business Support's facilitation (a Coaching & Advice member outside the debate; K-01); then the **Management Team decides**. The Consensus facilitator sends the matter to the Management Team and records its decision. The Management Team's decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team. When a hiring decision still has no consensus after that input, no vacancy is opened, nobody is handed over and the team may withdraw the need (K-04). A Management decision cannot set a member's TMLU; the TMLU is not agreed until the member agrees (K-05). A reserved matter, which does not belong to a team, is not decided this way (K-03). A reserved matter is referred, not escalated (Strategy & Governance 7; Q-046). The Product Team never sends a dispute to the board of directors: the board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side. Also settled (fourth open register, 11 December 2026): selecting a Technical Team member is a hiring decision; an escalated selection returns to the team with the Management Team's input, and no hand-over follows until the team reaches consensus (K-03, K-04; pt4-037).
3. **Hiring and transfer procedures**, including how a team selects a member from the Technical Team. Answered as draft policy content (third open register, 10 December 2026; The Board accepted the recommended options). Budget half, P-19: a team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; no corporate approval; if it does not fit, the vacancy is not opened. Procedure, P-48: one short procedure following the decided hiring stages, with a transfer annex; a Technical Team member is selected by consensus on the same job-related criteria as an outside hire, and the Technical Team's hand-over and readiness finding come first. US federal law on selection criteria is covered by `bss:rag/research-note-selection-and-applicant-records`. P-48 still needs evidence: US state law and Canadian federal and provincial law on selection criteria are not checked.
4. **Profit definitions:** distributable profit, cost allocation, treatment of losses and reserves, and funding for products that aren't yet profitable. Partly answered (steward survey, Business Support: Financial Advisory 2 and 10): no profit participation figure until a product has profit, and an interim, provisional cost allocation is used until the method is agreed. The definitions themselves stay open.
5. **Incubation and failure criteria** for new products and failing teams. Incubation criteria are settled (fourth open register, 11 December 2026, P-36 and C-08): the figures are set per venture at authorization, with a standing default review. Failure criteria for failing teams are not covered by those answers and stay open.
6. **Team constitution:** the proposed document formalizing each team's authority. Answered as draft policy content (third open register, P-50, 10 December 2026; The Board accepted the recommended option): one constitution kept by Governance, with a short annex per team type; it holds only what is already decided, by reference, and limit values stay in the service catalog. No Product Team capability file states it.
7. **From the contracts for *Hiring a team member*** (first phase 6 slice): where the journey goes after a decline at intake or a withdrawal (still open), what follows when a planned hire does not fit the budget, and whether the need or the selection may be delegated to one member. Listed with the parked points in the [phase 6 review notes](reviews/member-hiring-phase-6.md). Answered (open register, pt-123 and pt-124, `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`): after "does not fit", Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit; the need's approval sits with the membership role (a role, not one person; who holds it is a role question), the role description is agreed inside the consensus to open the vacancy, selection is always collective and never delegated, and only preparing (screening, interviewing, drafting) may be delegated, the consensus then covering the result. Answered further (open register 2, pt2-024, Board answer 5): the revised draft budget never opens the vacancy in the hiring journey that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check.
8. **Delivery risk and Enterprise risk** (open register 2, pt2-036; `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md`, "Still open"): `pt:capability/release-deployment` still `relates_to` `mgmt:subdomain/enterprise-risk` ("destination of delivery risk"), and `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` still exists, although delivery risk now reaches Enterprise risk only inside the team's risk report (pt-029; pt2-017 and pt2-036). **Decided 10 December 2026 (open register 2, confirmation 10):** the edge is removed and `devops-to-enterprise-risk-delivery-risk` is retired; the periodic delivery-risk input from Release planning and rollback carries delivery risk. Stage 7 of `pt:journey/production-release` is not changed by the decision and is a question for The Board.
9. **Where a break-glass row starts** (third open register, R2-4.18, parked): `pt-product-evolution` may prefer the row for a use of the two-person rule to start in Product succession & continuity rather than in Responsibilities & TMLUs. It changes only the starting subdomain. **Closed** (pt4-040, fourth open register, 11 December 2026): the row starts in Responsibilities & TMLUs as drawn.
10. **Subscriptions at a retirement** (third open register, R3-W5, parked): whether the off-boarding row (Customer success & accounts to Pricing & subscriptions) and the widened row for a change or ending of a subscription already carry each subscription's end at a retirement, so that `pt.undecided.subscription-change-handover-not-agreed` covers only a hand-over to another team. **Closed** (pt4-042, fourth open register, 11 December 2026): yes, the two rows together carry each subscription's end, and the code is narrowed to a hand-over or transfer to another team.

## Connections and coupling

How the subdomains connect, the coupling between domains, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).
