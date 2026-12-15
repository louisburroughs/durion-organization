---
id: bss:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team domain map

## Purpose

Durion's Product Teams are meant to approximate **autonomous enterprises**: each runs its own product end to end, sets its own prices within limits, keeps its own profit-and-loss view and makes its own operational and commercial decisions. The Business Support Team is the shared back office those enterprises draw on. It brings financial advice, legal support, coaching and advice, people enablement, marketing and analytics methods, procurement advice, and data management and security together as **services that Product Teams consume as customers**.

Its stance comes from the operating model: help teams achieve their objectives in financially sound and legally compliant ways, *not* restrict or review them by default. "If a path is blocked, help find a viable path forward. Do not simply say no." Enablers explain non-negotiable constraints and help teams meet them, but they do not gain routine veto authority by providing expertise.

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Business Support Team domain map: 29 subdomains grouped into nine domains" width="100%"></a>

## Domains and subdomains

### Service Management
How Product Teams find and request Business Support services. This is what lets Product Teams act as customers rather than reports. Business Support is funded by an agreed percentage of total company profits, so teams are **not charged** for services.

| Subdomain | Responsibility |
| --- | --- |
| Service catalog & service levels | The published list of services, how to request them, the service levels teams can expect and how well they are met, and the limits within which a team may buy a service from outside instead |
| Service usage & demand reporting | What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams) |

### Financial Advisory
Advice that helps each Product Team run its business; the Product Team decides. The money itself (billing, collection, the books, payables and tax) is handled by the Management Team.

| Subdomain | Responsibility |
| --- | --- |
| Product economics & profit participation | Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation, using Financial Advisory's profit definition and the participation percentages and reserve set elsewhere (C-04, P-12, P-37) |
| Pricing, budgeting & expense advisory | Advice on pricing within limits, expenses, budgets and funding, phasing or cost alternatives when a plan doesn't fit. Also advising on the financial effect of a service credit or refund. |

No team-triggered service from Financial Advisory is drawn as a link in any map: a team's request for advice, with the spend report the team itself shares, is carried by the existing two-way row "pricing, expense, budget and funding advice" between Team budget & P&L and Pricing, budgeting & expense advisory, and no new row is added. No link exists between a team pricing limit and the operating budget or profit share; only the notice of a change to the limit is drawn, as the row to Team budget & profit-share allocation (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`, bss-010, bss-055, bss-069).

### Legal
Helps teams design compliant paths. External contracts are signed, and IP assigned, by the Management Team.

| Subdomain | Responsibility |
| --- | --- |
| Contract support | Drafting and negotiating customer, partner and vendor contracts. Contracts within delegated limits are signed under that authority; those above go to the Management Team for signature. Also developing the customer off-boarding process that Product Teams carry out, with Records management & retention supplying the data rules. Also advising on what a contract obliges when a team considers a service credit or refund. |
| Regulatory & compliance advisory | Explaining legal constraints and designing compliant alternatives with teams |
| Intellectual property support | Recording IP and preparing assignments and registrations for Management Team approval |

### Coaching & Advice
Helps self-managing teams work without managers. It also organizes the kaizen and gemba walks through which teams share process improvements with each other.

| Subdomain | Responsibility |
| --- | --- |
| Team & individual coaching | Management coaching for colleagues and teams, helping them build their own sustainable solutions. Also organizing the kaizen and gemba walks through which teams share process improvements with each other. |
| Conflict coaching & advice | Coaching the people in a disagreement and advising them on ways through it, including when a TMLU commitment is not fulfilled. Business Support is never a neutral go-between within a team. |
| Consensus facilitation & escalation support | Helping teams reach consensus. When an issue escalates, the Management Team talks with Business Support first to learn which earlier steps have been taken; it learns the process history, not the content of coaching. Every matter a team cannot settle by consensus goes first to consensus facilitation, then to the Management Team for a decision, binding only on a decision that belongs to the team, after the team and facilitation have both failed (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (The Board, E-0 to E-3, 10 December 2026; `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`); other earlier steps (direct discussion, renegotiation, conflict coaching) are information only (steward survey Coaching & Advice 1). Also coaching the Management Team through its own deadlocks, which it brings here first. |
| TMLU facilitation | Supporting teams through identifying needs, negotiating commitments and the quarterly reviews of the Team Member Letter of Understanding. Teams keep their own TMLU records; Business Support does not hold them. |

### People Enablement
People decisions stay with the Product Teams and the Management Team. Business Support equips them.

| Subdomain | Responsibility |
| --- | --- |
| People-practice training & materials | Training and materials on hiring, interviewing, onboarding and feedback, aligned with the Management Team's role and pay frameworks. Also publishing and versioning its releases and telling teams and screeners what changed, collecting feedback on the materials, and reviewing its outside training providers |
| Candidate screening support | Preliminary filtering of candidates at a team's request, holding the applicant record during screening and carrying out Records management & retention's rules on it; the team makes the hiring decision |
| Recruiting partner sourcing | Finding and helping to engage outside recruiting partners |

### Marketing & Analytics Enablement
Business Support supplies the methods and the training. Product Teams, and the Management Team, produce their own marketing and their own analytics.

| Subdomain | Responsibility |
| --- | --- |
| Marketing methods & training | Shared marketing methods, templates and training that teams use to run their own marketing |
| Business analytics methods & training | Shared analytics methods, reporting standards and training that teams use to produce their own analysis |

### Procurement Advisory
Advice and guidance; the Product Team buys. A team places its own orders and manages its own vendors within its limits, and the Management Team's Payables pays. The Management Team buys for the corporation.

| Subdomain | Responsibility |
| --- | --- |
| Sourcing & purchasing advice | Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits |
| Vendor management advice | Guidance on choosing vendors, on their performance and renewals, and on the security requirements vendors must meet |

### Data Management & Security
Company-wide data and security, for every team including the Technical Team.

| Subdomain | Responsibility |
| --- | --- |
| Data governance & stewardship | Business data ownership, data catalog and quality (product ontologies stay with their teams). Also helping a Product Team when customer data is lost or corrupted without a security breach. |
| Privacy & data protection | Privacy requirements, data protection impact checks and breach notification. It joins the work on a non-breach data loss when personal data is involved. |
| Records management & retention | Retention rules and restricted repositories for company records. The retention schedule and legal holds reach everything Durion holds (customer data inside a product, workplace mail and chat, AI agent logs, team-kept records); whoever holds the record carries out the rule. Legal, Disputes & claims and Compliance may each request a hold. |
| Security policy & risk | Security policies, standards and security risk assessment |
| Security operations & incident response | Monitoring and handling security incidents |
| Identity & access management | Granting, reviewing and revoking access across Durion |

### Team Management
How the Business Support Team runs itself. The same TMLU framework applies to every team. This is the team's own self-management; it mirrors the Management and Finance domains of a Product Team.

| Subdomain | Responsibility |
| --- | --- |
| Consensus decisions & escalation | Making the team's own collective decisions by consensus. Unresolved issues go first to consensus facilitation by a Coaching & Advice member who steps outside the debate and helps the team reach consensus (Business Support carries no message between sides), then to the Management Team for a decision, which returns to the team on a hiring decision. The team's consensus steward (`bss:role/bss-consensus-steward`, chosen by consensus and rotating) sends the matter and records the decision, not the Coaching & Advice facilitator. The decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself). The team never sends a matter to the board of directors itself: the board of directors weighs in only when the Management Team cannot reach consensus (The Board, E-0 to E-3, 10 December 2026; `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, which replaces the earlier route through Governance to the board of directors, Management Strategy & Governance 6, open register 2 pt2-039). |
| Membership & hiring | Selecting and hiring the team's own members within corporate personnel and budget procedures. Also the team's side of a member's resignation, before it passes to Employment & separation. |
| Responsibilities & TMLUs | Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records. Also reallocating responsibilities and planning cover in a member's long absence. |
| Project management | Planning and coordinating the team's own work, matching it to members' commitments and tracking progress |
| Team budget & profit-share allocation | The team's operating budget, and allocating its agreed percentage of total company profits |

## Scope decisions

| Area | Decision |
| --- | --- |
| Legal, coaching, mediation | In scope (from the operating model). Mediation within a team was later replaced by conflict coaching and advice (see Decisions from review). |
| Financial advice | In scope: pricing, expenses, budgets and product economics for Product Teams. |
| Finance transactions | **Management Team**: revenue collection, accounting and financial reporting, payables, and tax. Billing is automated in each product and all revenue is collected centrally. |
| People enablement | In scope, limited to training, materials, preliminary screening and finding recruiting partners. Hiring stays with the team that hires: a Product Team, or the Business Support, Technical or Management Team for its own members. Every team asks for screening and training the same way, from its own selection capability, and Business Support approves nothing about the request (third open register, bss3-028; reworded in the fourth open register, bss4-037). |
| Payroll and benefits | **Management Team**, not Business Support. |
| Marketing and business analytics | Business Support provides **methods and training** only. Product Teams and the Management Team produce their own marketing and analytics. |
| Procurement | **Advice and guidance only.** Product Teams place their own orders and manage their own vendors within their limits. The Management Team buys for the corporation and pays suppliers. Business Support places its own orders in the same way: it buys outside help for its own services from its own team budget, within its limits, through sourcing advice, contract and signature routing (steward survey Service Management 1, Team Management 12). The supplier risk condition covers the corporation's own purchases and the vendors every product depends on, and its result is produced in Procurement (Management Team); a Product Team's own vendor contract within its limits needs no Procurement result, Procurement Advisory gives the team supplier-risk guidance and a checklist on request, and the team makes and keeps its own result (conflicts open points, point 2; `reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`). |
| Data management & security | In scope, all of it. The Technical Team's poster entry "Security, identity & compliance" moves here. |
| Funding | An agreed percentage of total company profits. No charges to teams. |
| Buying services from outside | Allowed, within limits. |
| Contract signature | Delegated authority within limits; above the limits, Management Team signature. |

## Decisions from review

| Question | Decision |
| --- | --- |
| Who sets the limits for outside buying, delegated signature and team pricing? | The **Management Team**. Business Support publishes them in the service catalog. |
| Who provides the billing automation? | The **Technical Team** sources one standard billing service, most likely a third party so card payments (PCI) and sales tax stay with the provider. Each product embeds it. The Technical Team runs nothing: each product runs its own billing, and the Management Team collects revenue centrally. |
| Treasury and cash management | The **Management Team** manages cash flow. |
| Who handles finance transactions? | The **Management Team**: revenue collection, accounting, payables and tax. Business Support keeps financial advice for Product Teams (pricing, expenses, budgets) and product economics, to explain each team's numbers. |
| What is shared on escalation? | The Management Team talks with Business Support on escalation to learn which earlier steps have been taken. Only that process history is shared, not the content of coaching. The steps shown include the fact that a conflict coaching suitability check was made (team, date and result, including "not the applicable step"; no person, content or reasons), shown on escalation only (conflict 3, The Board, 9 December 2026). |
| Who keeps TMLU records? | **Each team keeps its own.** The Management Team holds the original copy for cases that lead to termination. |
| Insurance | Part of the **Management Team's enterprise risk**, not Procurement. |
| Who buys, and who advises? | Activities for the corporation belong to the **Management Team**; advice and guidance for Product Teams belong to Business Support. Procurement & Vendors becomes **Procurement Advisory**: a Product Team places its own orders and manages its own vendors, with Business Support's advice, and the Management Team's Payables pays. |
| How does Business Support run itself? | A **Team Management** domain, mirroring the Product Team's self-management, as in the Management and Technical Teams. |
| Does the Legal domain run disputes and litigation? | No. The **Management Team** owns disputes and litigation as an activity for the corporation. Legal keeps advising Product Teams and supports the case. |
| Does Business Support lead emergencies that cross teams? | No. The **Management Team** declares and coordinates them and makes the binding decisions. Business Support keeps coordinating security incidents below that level. |
| Does Identity & access management hold emergency (break-glass) access? | No. The **Management Team** holds it, in Workplace technology & support. |
| Which Management subdomain holds disputes and litigation? | A new Risk & Compliance subdomain, **Disputes & claims**. Business Support's Legal domain advises and supports. |
| Who owns the end of a customer subscription (off-boarding)? | **Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it.** The subdomain in each team is not yet named. |
| Who owns trade compliance (sanctions screening, export control, product classification)? | **Compliance** owns the programme and the screening; each **Product Team** classifies its own product. Business Support's Legal domain advises. |
| Who measures and improves the company's own processes, and is there a company-wide quality system? | **Each team improves its own processes.** Teams share improvements with each other through kaizen and gemba walks. There is no central quality function. Who organizes the walks is decided in the rows below (Team & individual coaching). A walk is optional and a team's offer or request starts one (steward survey Coaching & Advice 9); a walk shows only the process: no coaching content and nothing that identifies a member, unless that member agrees (steward survey Team Management 14). |
| Who holds the company-wide view of key-person dependency? | Nobody centrally. **Each team manages its own**, including the Management, Business Support and Technical Teams. |
| Who owns customer data that is lost or corrupted inside a product without a security breach? | The **Product Team, with Business Support**, reporting the actions taken back to the Management Team. |
| Who organizes the kaizen and gemba walks through which teams share process improvements? | Business Support's **Coaching & Advice** domain, in **Team & individual coaching**. |
| Which subdomains hold customer off-boarding in each team? | Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules. |
| Which Coaching & Advice subdomain organizes the kaizen and gemba walks? | **Team & individual coaching.** |
| Which Product Team subdomain decides a service credit or refund for a customer? | **Customer success & accounts.** Revenue collection & billing operations issues it through central billing and Business Support advises, as already decided. |
| Is there a separate delegated limit for service credits and refunds? | **No.** Credits and refunds fall under the **team pricing limit** that Governance already sets and Business Support publishes in the service catalog. |
| Where is a team member's resignation handled? | It starts in **the member's own team**, in Membership & hiring, and passes to **Employment & separation** for the employment side. |
| Where does a team member's long absence sit? | **Split.** Administering the leave sits in **Payroll & benefits**. Reallocating the absent member's responsibilities and planning cover sit in **the member's own team**, in Responsibilities & TMLUs. |
| Who may request a legal hold? | Business Support's **Legal** domain, **Disputes & claims** and **Compliance** may each request one directly from Records management & retention. **Tax & statutory filings** goes through Compliance. |
| How far do legal holds and the retention schedule reach? | **Everything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself. **Records management & retention** sets the rules and whoever holds the record carries them out. |
| Which Business Support subdomain helps a Product Team when customer data is lost or corrupted without a security breach? | **Data governance & stewardship** leads. **Privacy & data protection** joins when personal data is involved. |
| Where does Business Support's advice on service credits and refunds sit? | **In two places, by question.** **Contract support** advises on what the contract obliges; **Pricing, budgeting & expense advisory** advises on the financial effect. |
| Does Business Support act as a neutral go-between (a mediator) inside a team? | **No.** Business Support coaches and advises. It is not a neutral go-between within a team. |
| What happens to the Mediation & conflict resolution subdomain? | **It becomes Conflict coaching & advice**: coaching the people in a disagreement and advising them on ways through it. Business Support doesn't mediate. The domain is renamed **Coaching & Advice**; the ids stay the same. |
| Does Business Support arrange outside professional mediators? | **No.** The Professional mediators external party and its link are removed. A team that wants an outside mediator buys one itself, like any outside service within its limits. |
| Is legal advice given in-house or by an outside expert service? | **By a third-party expert service.** The Legal domain's legal-advice capabilities are provided by outside legal experts (a person, AI or any combination); a Business Support role instructs them and approves or works with the result. Recorded on each capability as `provider: third-party`. |
| Is a background check part of Business Support's preliminary candidate screening? | **No.** A background check is carried out only in the Management Team's **Human Resources** domain, after the team has selected, as a published condition of employment. **Candidate screening support never includes it**, so a person is checked once and screening stays advisory. Whether reference checks are part of screening remains open. |
| Where does granting a new employee's access to company systems sit: in Identity & access management, or in the Management Team's Workplace technology & support? (Raised by three domain agents as a cross-team conflict while the journey *Employing a person a team has selected* was written.) | **Split** (4 December 2026). **Identity & access management** grants, reviews and revokes access under the access policy (`bss:capability/access-provisioning`); the policy is set in Security policy & risk, as before. The Management Team's **Workplace technology & support** creates the accounts and issues the device as part of joiner setup, and joiner setup triggers access provisioning. The identity, the one durable record of who or what acts, is created by Identity & access management at or before the new-hire account stage (steward survey Data Management & Security 2). |
| Are preliminary candidate screening and the hand-over of the screened shortlist one capability or two? (4 December 2026) | **One.** Preliminary candidate screening ends by handing the screened shortlist, with the reasons each candidate passed the filter, to the requesting team. The candidate capability *Screened shortlist handover* is folded into it and removed from the graph and the catalog. The screening stays advisory and the team decides. |
| Where does one of the team's own hiring decisions go when the team cannot reach consensus on it? (5 December 2026) | **The same route as a Product Team:** consensus facilitation first (Consensus facilitation & escalation support), then escalation to the Management Team (Governance; the route is now to the Management Team for a decision, see the row of 10 December 2026 below). The same holds for the Technical Team, which now uses consensus facilitation too. Business Support facilitating its own disagreement, first parked, is settled by the row below on the Business Support Team's own members (7 December 2026; steward survey Coaching & Advice 6). Recorded in the Management domain map for all teams. |
| Who may accept a security risk instead of fixing it, and what happens when a team does not follow the agreed path? (7 December 2026) | **The owning team, only within limits.** A team may accept a security risk, in writing and for a limited time, only if the risk is within the risk appetite and the security policy allows it; Security policy & risk records the acceptance. A risk the policy rules out needs an exception, which sits in **Security policy & risk** (as exceptions to a Management standard sit in Standards). Nobody accepts a risk above appetite. A path a team does not follow goes to consensus facilitation, then to Governance, which gives direction and does not decide for the team; the policy keeps binding meanwhile (steward survey Data Management & Security 11; founder intentions I-8, I-10). |
| When the Business Support Team's own members cannot reach consensus, who helps them? (7 December 2026) | **A member who holds a Coaching & Advice responsibility (consensus facilitation or conflict coaching) steps outside the debate and helps the team reach consensus.** That member takes no side on the matter. *Reworded on 10 December 2026 (The Board, K-01):* the 7 December wording said the member "mediates"; the step is facilitation, and Business Support still carries no messages between sides, so "never a neutral go-between within a team" holds for every team. It settles the point parked on 5 December 2026 (Business Support facilitating its own disagreement); if facilitation does not bring consensus, the matter is escalated as before. |
| What are the answers to the steward survey's questions for this team? (7 December 2026) | **The agent teams' responses, as confirmed by The Board**, recorded question by question in [Decisions from review: steward survey](decisions-steward-survey.md). Each row there is a decision of this table. Their knock-on effects on catalog entries, specifications, contracts, tool designs and context maps were carried through, in the later passes, up to 10 December 2026 (carried through on 10 December 2026; see the second open register's confirmations). |
| How are the conflicts between steward-survey decisions settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#conflicts-between-decisions-9-december-2026); where they differ from the earlier rows, they prevail. Conflicts recorded for this team: 1, 2, 3, 4, 5, 6, 10, 11, 12, 13, 20, 23, 24, 25. |
| How are the five points the conflict decisions left open settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#open-points-from-the-conflicts-9-december-2026). Points recorded for this team: 2, 4, 5. |
| How are the points the open-point decisions left unsettled settled? (9 December 2026) | **The agent teams reached consensus and The Board confirmed the answers on 9 December 2026.** Recorded in [Decisions from review: steward survey](decisions-steward-survey.md#what-the-open-points-left-9-december-2026). Points recorded for this team: L4, L5. |
| What is the escalation path when a team cannot reach consensus? (10 December 2026) | **Facilitation, then the Management Team decides; a team never goes to the board of directors itself.** A team other than the Management Team that cannot reach consensus goes to Business Support, then to the **Management Team for a decision**. The decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (The Board, K-03; on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself; if it still has none, no vacancy is opened, nobody is handed over and the team may withdraw the need, K-04). A matter that does not belong to a team (a reserved matter) is not decided this way. A binding decision cannot set a member's TMLU: it is not agreed until the member agrees (K-05). On the profit-share allocation the Management Team decides only when the team and facilitation cannot agree; an allocation the team agrees needs no outside approval (K-06). The board of directors weighs in only when the **Management Team** cannot reach consensus. In each team the Consensus facilitator sends the matter and records the decision; in this team that is the consensus steward, not the Coaching & Advice facilitator (K-02); referrals to the board of directors are recorded on the Management side by the Management Team's Consensus facilitator (K-07). The Management Team's own disagreements keep their path: Business Support coaching, then the CEO or the CTO, then the board of directors. The step before the Management Team is consensus facilitation in every team: a Coaching & Advice member, outside the debate, helps the team reach consensus, and Business Support carries no messages between sides (The Board, K-01, 10 December 2026, which settles the point to confirm and keeps the word "mediation" out of the files). Source: `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md` (E-0 to E-3); details in [Decisions from review: steward survey](decisions-steward-survey.md#the-third-open-register-10-december-2026). It replaces the earlier route (Governance, then the board of directors with each member's position; the outcome binding only on a reserved matter), including Management Strategy & Governance 6 and 7 and open register 2 pt2-039 as far as they say so. |
| What do the runtime policies say: access to a published ontology at run time, data sent to a hosted AI provider, and how long AI agent logs are kept? (14 December 2026; [draft](reviews/runtime-policies/DRAFT.md), [checks](reviews/runtime-policies/check/), [the answers](reviews/runtime-policies/OUTCOME.md)) | **The Board answered every choice**, and the three policies are in the catalog as drafts (`runtime-access-to-a-published-ontology`, `data-sent-to-a-hosted-ai-provider`, `ai-agent-log-retention`). A runtime reads only a published revision through read-only views; operation and permission nodes name permissions, never holders; authorization is checked at retrieval and at execution with the caller's identity. An unattended operation acts for a named person, except noted exceptions for automated system processes (cron, systemd). Security policy & risk grants exceptions, for a limited time with a risk assessment, and reports each to Enterprise risk. A hosted AI provider gets catalog content and minimised customer data only under an approved data-handling entry, personal data only masked, and personal or customer data only with zero data retention in the contract; Product portfolio management sets the IP terms once per provider; Legal drafts the terms; Procurement holds a shared contract, a Product Team its own provider's until it joins the shared list; a refused entry returns the vendor to the Technical Team. Decision logs are kept 13 months, allowed request text 30 days, security-incident logs their own period of at least 2 years; logs and a production agent's action trail hold record ids only; SRE keeps and disposes of them in a Product Team. A product's AI model dependency is recorded in its shipped-component record (Technical decision Architecture & Standards 9), which reads Coaching & Advice 19's "register" in that sense. TypeSafe is not approved. |
| How are data classified, and do security policies other than runtime access have an exception route? (15 December 2026) | **The Board,** on questions from the engineering principles (Technical domain map, `reviews/engineering-principles/`): (1) Business Support adopts a **four-class data classification**: Public, Internal, Confidential and Restricted. Card data stays outside the scale and is held only by the payment provider. Data Management & Security writes it into its data classification policy. (2) **Every security and privacy policy has one exception route.** Security policy & risk decides an exception to any of them, using one exception record (reason, recorded decision, owner, review or expiry date). Where an exception touches an approved standard, Standards is told. |

Open questions parked by the fourth open register (11 December 2026), as the fifth open register left them (11 December 2026). None of them is answered here beyond what is said in the item. Three questions parked by the third open register were settled by the fourth and are no longer open: Contract support reports each deal request to Service usage & demand reporting as a count only, one per team per period, never with deal terms or customer names (bss4-058 A); the first supplier-contract warning goes at once when the notice date the team states is already fewer than 30 days away (bss4-040); and conflict coaching has one event, `bss:event/disagreement-mediation/help-ended` (bss4-041 A). The fifth open register settled a fourth: merging the confidential-service line sends no reason to Enterprise risk, and a reason goes only when the line is withheld (P-16 A, bss5-065; C15).

1. How long the archive keeps a retired method, template, training offer or reporting standard (C10). The fifth open register settled the rule: one period, counted from the date the item is withdrawn, the period the Records management and retention schedule sets for reference material (P-15 A, bss5-064). The figure is for The Board to set and is still open.

2. The number of reporting periods after which a merged confidential-service line is withheld (P-16 A, bss5-065; C15). The fifth open register settled the rule, and a reason goes to Enterprise risk only when the line is withheld; that number is a figure still open.

There are no other open questions left from review. New ones will be added here as the model is used.


## Connections and coupling

How the subdomains connect, which domains are tightly coupled, where anti-corruption layers sit, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).
