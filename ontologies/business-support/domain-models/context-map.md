---
id: bss:model/context-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team context map

How the Business Support Team's subdomains depend on each other, which domains are tightly coupled, where anti-corruption layers (ACLs) keep models apart, and how the team connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

## Design principles

1. **Product Teams are customers.** Product Teams approximate autonomous enterprises, so Business Support offers published services (an open host service) and adapts to each team. Teams never have to adopt Business Support's internal model to use a service. Business Support is funded by an agreed share of total profits, so services are not charged, and teams may buy a service from outside within limits.
2. **Enable, don't gate.** Interfaces carry advice, options and services. The only things a team must accept as they are (conformist) are non-negotiable legal, security, privacy and financial constraints, and even those come with an explanation and help to meet them.
3. **Protect what is confidential.** Coaching content stays behind a confidentiality wall. Only anonymised patterns, agreed outcomes, and on escalation the list of steps already taken, cross it. Teams keep their own TMLU records.
4. **Tight inside, loose between.** Subdomains inside one domain may share a model. Between domains, only agreed messages cross.

## 1. Subdomain connections

Arrows point from the subdomain that provides something to the one that relies on it.

Click a diagram to open it full size. There is one diagram per domain: its subdomains, the links among them, and its links with other domains' subdomains (grey stubs).

<!-- generated-diagrams:subdomain-links -->
**Service Management**

<a href="diagrams/subdomain-links-service-management.svg"><img src="diagrams/subdomain-links-service-management.svg" alt="Business Support Team subdomain links of Service Management: 2 links among its 2 subdomains and 14 links with 11 subdomains of other domains" width="100%"></a>

**Financial Advisory**

<a href="diagrams/subdomain-links-financial-advisory.svg"><img src="diagrams/subdomain-links-financial-advisory.svg" alt="Business Support Team subdomain links of Financial Advisory: 1 link among its 2 subdomains and 4 links with 3 subdomains of other domains" width="100%"></a>

**Legal**

<a href="diagrams/subdomain-links-legal.svg"><img src="diagrams/subdomain-links-legal.svg" alt="Business Support Team subdomain links of Legal: 2 links among its 3 subdomains and 20 links with 14 subdomains of other domains" width="100%"></a>

**Coaching & Advice**

<a href="diagrams/subdomain-links-coaching-mediation.svg"><img src="diagrams/subdomain-links-coaching-mediation.svg" alt="Business Support Team subdomain links of Coaching & Advice: 3 links among its 4 subdomains and 18 links with 12 subdomains of other domains" width="100%"></a>

**People Enablement**

<a href="diagrams/subdomain-links-people-enablement.svg"><img src="diagrams/subdomain-links-people-enablement.svg" alt="Business Support Team subdomain links of People Enablement: 1 link among its 3 subdomains and 14 links with 11 subdomains of other domains" width="100%"></a>

**Marketing & Analytics Enablement**

<a href="diagrams/subdomain-links-marketing-analytics-enablement.svg"><img src="diagrams/subdomain-links-marketing-analytics-enablement.svg" alt="Business Support Team subdomain links of Marketing & Analytics Enablement: 0 links among its 2 subdomains and 10 links with 6 subdomains of other domains" width="100%"></a>

**Procurement Advisory**

<a href="diagrams/subdomain-links-procurement-vendors.svg"><img src="diagrams/subdomain-links-procurement-vendors.svg" alt="Business Support Team subdomain links of Procurement Advisory: 1 link among its 2 subdomains and 10 links with 8 subdomains of other domains" width="100%"></a>

**Data Management & Security**

<a href="diagrams/subdomain-links-data-management-security.svg"><img src="diagrams/subdomain-links-data-management-security.svg" alt="Business Support Team subdomain links of Data Management & Security: 6 links among its 6 subdomains and 19 links with 12 subdomains of other domains" width="100%"></a>

**Team Management**

<a href="diagrams/subdomain-links-team-management.svg"><img src="diagrams/subdomain-links-team-management.svg" alt="Business Support Team subdomain links of Team Management: 0 links among its 5 subdomains and 19 links with 10 subdomains of other domains" width="100%"></a>
<!-- /generated-diagrams:subdomain-links -->

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Service catalog & service levels | Service usage & demand reporting | service usage | Requests are recorded as usage |
| Service usage & demand reporting | Service catalog & service levels | demand for capacity planning | Usage shows where capacity is needed |
| Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services | Coaching is requested like any other service |
| Product economics & profit participation | Pricing, budgeting & expense advisory | product results | Advice is grounded in real product results |
| Product economics & profit participation | Team budget & profit-share allocation | Business Support's own share of company-wide distributable profit, issued once confirmed against the books (P-12) | Business Support receives its own share as every team does, once the figure is confirmed against the books (fifth open register, bss5-052) |
| Regulatory & compliance advisory | Contract support | regulatory terms | Contracts carry the legal constraints |
| Contract support | Intellectual property support | IP clauses | Contracts decide who owns what |
| Regulatory & compliance advisory | Privacy & data protection | explanation of privacy law on request | Privacy rules come from law |
| TMLU facilitation | Conflict coaching & advice | unfulfilled commitments | An unmet commitment goes to conflict coaching after direct discussion and renegotiation |
| Conflict coaching & advice | Consensus facilitation & escalation support | unresolved collective issues | Collective issues that conflict coaching can't settle need consensus facilitation, then escalation |
| Team & individual coaching | Conflict coaching & advice (both ways) | anonymised patterns | The two kinds of coaching learn from each other without naming people |
| Team & individual coaching | Privacy & data protection (both ways) | Stripped coaching pattern for the re-identification check; check passed or not | A coaching pattern leaves coaching only after the check, and the coach hands it over already stripped (fifth open register, bss5-034) |
| People-practice training & materials | Team & individual coaching (both ways) | people-practice coaching | People-practice training and coaching reinforce each other |
| People-practice training & materials | Candidate screening support (both ways) | screening guides; screeners' feedback on the materials and guides back | Screening follows the same practices teams are trained in, and screeners' feedback improves them |
| Business analytics methods & training | Product economics & profit participation | reporting standards | Teams report the same way, so product economics compares like with like |
| People-practice training & materials | Marketing methods & training (both ways) | training approach | Training is designed the same way across people and marketing practice |
| Recruiting partner sourcing | Sourcing & purchasing advice (both ways) | partner requirements; sourcing advice back, listing vendors Procurement already holds | Recruiting partners are sourced with the same advice as any other service |
| Pricing, budgeting & expense advisory | Sourcing & purchasing advice | only the budget line and amount a team shares with its request for sourcing advice; nothing automatically | Sourcing advice works within the team's budget; nothing of a team's budget passes on its own (open register 3, bss3-034) |
| Sourcing & purchasing advice | Vendor management advice | vendors chosen | Advice follows a vendor from selection into the relationship |
| Sourcing & purchasing advice | Contract support (both ways) | vendor contracts | Vendor contracts are drafted with Legal |
| Security policy & risk | Vendor management advice | vendor security requirements | Vendors must meet security requirements |
| Data governance & stewardship | Privacy & data protection | data inventory | Privacy starts from knowing what data exists |
| Privacy & data protection | Records management & retention | retention rules | Retention follows privacy rules |
| Security policy & risk | Security operations & incident response | security policies | Operations enforce the policies |
| Security policy & risk | Identity & access management | access policies | Access follows policy |
| Identity & access management | Records management & retention | access to restricted records | Restricted records need controlled access |
| Security operations & incident response | Privacy & data protection | breach notification triggers | A breach may trigger notification duties |
| Regulatory & compliance advisory | Records management & retention | Legal hold requests, and requests to lift a hold (by the requester that placed it) | Legal may request a hold directly |
| Consensus decisions & escalation | Consensus facilitation & escalation support | the team's own failed consensus on any matter, for consensus facilitation | When Business Support cannot reach consensus on one of its own decisions, it follows the same route as a Product Team: consensus facilitation first, then, only if that fails too, the Management Team's decision (input only on a hiring decision, which goes back to the team). Decided 7 December 2026: a Coaching & Advice member steps outside the debate and helps the team reach consensus |
| Service catalog & service levels | Consensus facilitation & escalation support | requests for consensus facilitation | Facilitation is requested through service request intake |
| Service catalog & service levels | Conflict coaching & advice | requests for conflict coaching | Conflict coaching is requested through service request intake |
| Service catalog & service levels | TMLU facilitation | requests for TMLU facilitation | TMLU facilitation is requested through service request intake |
| Service catalog & service levels | Contract support | the published delegated signature limit | The one limit check in signature routing reads the published limit |
| Marketing methods & training | Service catalog & service levels | review marks (keep, revise, retire) | Methods and training are reviewed like any other service |
| Business analytics methods & training | Service catalog & service levels | review marks (keep, revise, retire) | Methods and training are reviewed like any other service |
| Service usage & demand reporting | Marketing methods & training | usage evidence for the review | The review rests on usage |
| Service usage & demand reporting | Business analytics methods & training | usage evidence for the review | The review rests on usage |
| Candidate screening support | Service usage & demand reporting | screenings delivered, as usage only, no candidate data | Screening is recorded as usage without candidate data |
| Membership & hiring | Service usage & demand reporting | member count at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report | Fourth open register, bss4-056 |
| Contract support | Service usage & demand reporting | count of deal requests per team per period; never deal terms, customer names, values or the request's wording | Fourth open register, bss4-058 (the request still goes straight to Contract support, bss3-047) |
| Product economics & profit participation | Team budget & profit-share allocation | the effect of a profit-rule or pricing-limit change, explained before the effective date | Business Support's own team budget hears of a change before it applies, as every team does |
| Regulatory & compliance advisory | Marketing methods & training | explained constraints (on request) and confirmation of new or changed constraints | Methods follow the legal constraints |
| Privacy & data protection | Marketing methods & training | published privacy requirements; the Privacy officer's help on request; confirmation of new or changed constraints | Methods follow the privacy constraints |
| Marketing methods & training | Regulatory & compliance advisory | legal question referral | Legal questions go to Legal |
| Business analytics methods & training | Regulatory & compliance advisory | legal question referral | Legal questions go to Legal |
| People-practice training & materials | Regulatory & compliance advisory (both ways) | request for an explanation of a changed obligation, and the explanation back, on request only | Materials follow the obligations; Legal explains a change when asked |
| Privacy & data protection | People-practice training & materials | published privacy requirements; the Privacy officer's help on request | Materials follow the privacy requirements |
| Vendor management advice | People-practice training & materials | advice on training provider performance, renewal and exit, on request | Outside training providers are vendors |
| Team budget & profit-share allocation | People-practice training & materials | the Business Support Team's agreed budget, from which outside programmes are bought | Outside programmes are bought within the team's own budget |
| Privacy & data protection | Recruiting partner sourcing | privacy impact check result for a recruiting partner, a condition of engaging | A recruiting partner handles personal data |
| Security policy & risk | Recruiting partner sourcing | vendor security check result for a recruiting partner, a condition of engaging; re-check on a changed requirement | A recruiting partner must pass the vendor security check before signature (open register decision bss-041) |
| Records management & retention | Candidate screening support | retention schedule, disposal method and legal holds for applicant records, which the holder carries out | Applicant records are kept and disposed of under the retention rules |
| Candidate screening support | Membership & hiring | applicants and the applicant record from the first application; the screened shortlist only on request | Business Support's own hires use the same screening |
| Membership & hiring | Candidate screening support | a screening request from the team itself | Business Support's own hires use the same screening (open register 3, bss3-028) |
| Membership & hiring | People-practice training & materials (both ways) | a request for training from the team itself; the training and materials back | Business Support's own hires use the same training (open register 3, bss3-028) |
| Security policy & risk | Contract support | recommended vendor security terms | Vendor contracts carry the security terms |
| Privacy & data protection | Contract support | recommended vendor privacy terms | Vendor contracts carry the privacy terms |
| Records management & retention | Contract support | data rules for customer off-boarding | The off-boarding process carries the data rules |
| Vendor management advice | Contract support (both ways) | exit and data-return terms with a team's vendor | A vendor's exit is advised together with Legal |
| Security operations & incident response | Vendor management advice | summary of a vendor incident's outcome and the notification decision, without the incident record | Vendor advice learns of the incident without seeing its record |
| Security operations & incident response | Sourcing & purchasing advice | summary of a vendor incident's outcome and the notification decision, without the incident record | Sourcing advice learns of the incident without seeing its record |
| Security operations & incident response | Contract support | summary of a vendor incident's outcome and the notification decision, without the incident record | Vendor failure advice uses the outcome |
| Security policy & risk | Consensus facilitation & escalation support | an unfollowed path | A path that is not followed goes to facilitation |
| Data governance & stewardship | Consensus facilitation & escalation support | facilitation on an unfixed data problem, if the owner asks | The owner may ask for facilitation |
| Team & individual coaching | Sourcing & purchasing advice | the need for an outside coach, for Business Support's own capacity or expertise | Outside help is bought with the same advice as any other service |
| Team & individual coaching | Contract support | a contract with an outside coaching provider, routed for signature | Outside contracts are signed through Legal |
| Regulatory & compliance advisory | Sourcing & purchasing advice | the choice of an outside law firm, for Business Support's own capacity | Outside help is bought with the same advice as any other service |
| Team budget & profit-share allocation | Team & individual coaching | the team's own budget, within which outside help is bought | Outside help is bought within the team's own budget |
| Team budget & profit-share allocation | Regulatory & compliance advisory | the team's own budget, within which outside help is bought | Outside help is bought within the team's own budget |
| Team & individual coaching | Consensus decisions & escalation | an outside provider that did not deliver, returned to the choice of remedy | The team chooses the remedy |
| Regulatory & compliance advisory | Consensus decisions & escalation | an outside provider that did not deliver, returned to the choice of remedy | The team chooses the remedy |
| TMLU facilitation | Responsibilities & TMLUs | TMLU needs, negotiation and reviews for the team's own members, by a member not party | Business Support's own TMLUs are facilitated as a Product Team's are |
| Responsibilities & TMLUs | Consensus facilitation & escalation support | a first TMLU not agreed, for facilitation by a Coaching & Advice member outside the debate | A first TMLU that cannot be agreed is facilitated |
| Responsibilities & TMLUs | Conflict coaching & advice | an unmet commitment of the team's own member, for coaching by a member not party | Business Support's own commitments follow the same route |
| Responsibilities & TMLUs | Identity & access management | the member's handover done | Access is revoked when the departure takes effect; the handover names sole-held access and shared secrets (Data Management & Security 9; Conflict 2) |
| Team & individual coaching | Membership & hiring | coaching for a new member, on request | New members can ask for coaching |
| Project management | Team & individual coaching (both ways) | a process improvement to show at a walk, process only, and a request for a walk; improvements shared at walks back | Business Support shares its own improvements at walks, the same as the two-way walk rows for the other teams (open register decision bss-066) |
| Service usage & demand reporting | Team budget & profit-share allocation | usage reports, counted per team and per service only (no named individuals) | Every team receives a usage report (Team Management other 17); receiving subdomain confirmed by Board answer C-11 |
| Records management & retention | Intellectual property support | Notice to suspend disposal and the hold check at disposal, for the licence clearance record and the IP record | Legal hold handling notifies every holder (Data Management & Security 14); agreed by Data Management & Security (Q-082) |
| Service catalog & service levels | Regulatory & compliance advisory | requests for compliant-path design | Compliant-path design is requested through service request intake |

All five Team Management subdomains now have recorded links.

## 2. Domain coupling

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Business Support domain coupling: integration pattern between each pair of domains and with Product Teams" width="100%"></a>

Click the diagram to open it full size.

### Inside each domain

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Service Management | Shared kernel | Service, service level, request, usage |
| Financial Advisory | Partnership | Product P&L, cost allocation, budget, pricing option |
| Legal | Shared kernel | Obligation, contract, clause, IP asset |
| Coaching & Advice | Partnership, behind a confidentiality wall | Engagement and case notes stay inside each subdomain; only anonymised patterns are shared |
| People Enablement | Partnership | Hiring practice, screening criteria |
| Marketing & Analytics Enablement | Partnership | Method, template, reporting standard, training |
| Procurement Advisory | Shared kernel | Vendor, sourcing option |
| Data Management & Security | Shared kernel | Data asset, classification, control, identity |
| Team Management | Partnership | Member, responsibility, commitment, work item, decision (as in a Product Team's Management domain) |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Service Management → Product Teams | **Open host service**, Product Teams are customers | One published catalog and set of service levels for every team. Each team uses it in its own terms. |
| Financial Advisory → Product Teams | **Open host service** | Pricing, expense and budget advice, and each team's P&L explained. The team decides; advice never becomes approval. |
| Marketing & Analytics Enablement → Product Teams and Management Team | **Open host service** | Methods, templates and training are published once. Each team produces its own marketing and analysis with them. |
| Financial Advisory → Procurement Advisory | Customer–supplier | Sourcing advice works within the team's budget. The team buys, and the Management Team's Payables pays. |
| Legal ↔ Procurement Advisory | Partnership | Vendor contracts are drafted together. |
| People Enablement → Procurement Advisory | Customer–supplier | Recruiting partners are sourced like any other vendor. |
| People Enablement ↔ Coaching & Advice | Partnership | Training and coaching reinforce each other. |
| Coaching & Advice → Product Teams and Management Team | **ACL: confidentiality wall** | Business Support supports the process only. Teams keep their own TMLU records, and on escalation the Management Team learns which steps have been taken, never what was said. |
| Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice. |
| Data Management & Security → other domains | **Open host service, published language** | Security and data policies are published once and used by every domain. |
| Data Management & Security → Product Teams | **Conformist** | Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them. |

## 3. External parties

Every external interface goes through an anti-corruption layer: an outside party's terms (a law firm's templates, a vendor's contract, a regulator's notice) are translated at the edge and never become Business Support's model.

<!-- generated-diagrams:external -->
<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Business Support Team external parties: 7 external parties with 12 interfaces to 10 subdomains" width="100%"></a>
<!-- /generated-diagrams:external -->

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Training & coaching providers | Marketing methods & training | external programmes | Two-way |
| External law firms | Contract support | specialist drafting | Two-way |
| External law firms | Regulatory & compliance advisory | specialist advice | Two-way |
| External law firms | Intellectual property support | specialist advice | Two-way |
| Patent & trademark offices | Intellectual property support | registrations | Two-way |
| Recruiting partners & agencies | Recruiting partner sourcing | partner services | Two-way |
| Recruiting partners & agencies | Candidate screening support | candidate shortlists | Into Business Support |
| Candidates | Candidate screening support | applications | Into Business Support |
| Training & coaching providers | People-practice training & materials | programmes, materials | Two-way |
| Training & coaching providers | Team & individual coaching | external coaching, including an outside coach the Business Support Team buys for its own case | Two-way |
| Data protection authorities | Privacy & data protection | notifications, inquiries | Two-way |
| Security vendors & incident responders | Security operations & incident response | monitoring, incident response | Two-way |

## 4. Other Durion teams

Click a diagram to open it full size. There is one diagram per team.

<!-- generated-diagrams:teams -->
**Product Teams**

<a href="diagrams/context-map-team-product-teams.svg"><img src="diagrams/context-map-team-product-teams.svg" alt="Business Support Team interfaces with the Product Teams: 64 interfaces with 24 subdomains" width="100%"></a>

**Technical Team**

<a href="diagrams/context-map-team-technical.svg"><img src="diagrams/context-map-team-technical.svg" alt="Business Support Team interfaces with the Technical Team: 38 interfaces with 18 subdomains" width="100%"></a>

**Management Team**

<a href="diagrams/context-map-team-management.svg"><img src="diagrams/context-map-team-management.svg" alt="Business Support Team interfaces with the Management Team: 91 interfaces with 26 subdomains (1 more in the table not drawn)" width="100%"></a>
<!-- /generated-diagrams:teams -->

### Product Teams

Product Teams are Business Support's customers. Every interface is a service they request or a published constraint with help to meet it. Hiring decisions, pricing within limits, customer relationships, marketing and analysis stay with the team. A team may buy a service from outside within limits; that provider then sits outside this map and its terms are translated at the team's own boundary.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog, service levels | Two-way |
| Service usage & demand reporting | usage reports | Out to the team |
| Service usage & demand reporting | Member count at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056), from each Product Team's Membership & hiring | Into Business Support |
| Security operations & incident response | incident handling, including confirmation to Product engineering that a hardening closes the cause while the incident is open | Two-way |
| Marketing methods & training | marketing methods, templates, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
| Product economics & profit participation | team P&L explained, profit participation, to Team budget & P&L (Profit participation allocation reads it there; Q-089) | Out to the team |
| Pricing, budgeting & expense advisory | expense, budget and funding advice, with Team budget & P&L (pricing advice has its own rows; Q-089) | Two-way |
| Contract support | contract drafts for deals, and advice on customer renewals | Two-way |
| Regulatory & compliance advisory | compliant-path design | Two-way |
| People-practice training & materials | people-practice training; the team's feedback on the materials, and a new or rebuilding team's request for hiring readiness, back | Two-way |
| Candidate screening support | screened candidates; the team's request for screening and notice that its hiring has ended | Two-way |
| Team & individual coaching | coaching | Two-way |
| Conflict coaching & advice | conflict coaching | Two-way |
| TMLU facilitation | TMLU negotiation & reviews; the fact "first TMLU recorded" from the team's Responsibilities & TMLUs | Two-way |
| Sourcing & purchasing advice | sourcing and vendor advice; the team's optional request for budget and limit guidance, with its planned buying and, only if it chooses, its budget line and amount (fourth open register, pt4-052) | Two-way |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Privacy & data protection | privacy requirements | Out to the team |
| Contract support | The customer off-boarding process the team carries out | Out to the team |
| Records management & retention | Data rules for customer off-boarding (what is returned, kept or deleted) | Out to the team |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams; requests for a walk from the team's Project management | Two-way |
| Data governance & stewardship | Help when customer data is lost or corrupted without a security breach | Out to the team |
| Privacy & data protection | Help with a non-breach data loss when personal data is involved | Out to the team |
| Contract support | Advice on what a contract obliges when a service credit or refund is considered | Out to the team |
| Pricing, budgeting & expense advisory | Advice on the financial effect of a service credit or refund | Out to the team |
| Consensus facilitation & escalation support | Facilitation and a check of remaining steps, after the request through service request intake; notice that help has ended, back | Two-way |
| Security operations & incident response | Agreed security events and agent activity, forwarded from the team's SRE through its observability | Into Business Support |
| Security operations & incident response | Customer security reports out of hours, from the team's customer support | Into Business Support |
| Security operations & incident response | Dependency-watch findings and the shipped-component inventory, from Product engineering | Into Business Support |
| Security operations & incident response | A single vulnerability notice | Out to the team |
| Privacy & data protection | The breach decision for customers, to Customer success & accounts; "notice delivered", or a failed delivery (after the retry on the account's other recorded contact), per customer back for the breach record (open register 2, pt2-019) | Two-way |
| Privacy & data protection | The privacy policy governing customer off-boarding, to Customer success & accounts | Out to the team |
| Privacy & data protection | Privacy referral of research or assessment work | Into Business Support |
| Identity & access management | Single-holder flags, to Membership & hiring | Out to the team |
| Identity & access management | Receivers' access granted and the handing-over team's access revoked, for Product succession & continuity | Out to the team |
| Records management & retention | Notice to suspend disposal and the hold check at disposal, to DevOps and Product design & UX (one list of holders per team), including legal holds to preserve before a product's switch-off | Out to the team |
| Records management & retention | Retention schedule and legal holds for research records, to Knowledge acquisition & practitioner research; the report that research records were kept or disposed of, back (fifth open register, pt5-065) | Two-way |
| Records management & retention | Approved data rules for a retirement, to Product succession & continuity | Out to the team |
| Records management & retention | Retention periods for AI agent logs and decision telemetry, and legal holds that pause their disposal, to SRE; the disposal record, back on request (The Board, 14 December 2026) | Two-way |
| Data governance & stewardship | Quality expectations (advice) and data-problem assessments, to DevOps for customer data inside the product | Out to the team |
| Data governance & stewardship | The approved assessment of a wrong catalog entry, to Catalog stewardship & change control | Out to the team |
| Security policy & risk | Requests from Product engineering for an exception to a security policy (among them data other than synthetic or masked data in a sandbox); the decision back | Two-way |
| Product economics & profit participation | Dispute of a figure in an explained P&L, from Team budget & P&L (Q-095) | Into Business Support |
| Contract support | Sales contracts from Sales & customer contracts for the check of the team's approval and the standard terms (no value limit): a standard-terms contract is signed under delegated authority, and one with non-standard terms goes to the Management Team (Governance); vendor contracts for the signature-limit check and signature within the limit, above which the contract goes to Management Team signature (Governance); the signature result back, or the contract returned to the team with the reason when a listed signer declines (open register 2, bss2-026). The check confirms only that the results that apply to the route are on record, without judging them; a Product Team's own vendor contract within its limits needs no Procurement supplier risk result (decided 9 December 2026, open point 2) | Two-way |
| Contract support | Support with a single team vendor's exit, requested by Purchasing & outside services | Two-way |
| Contract support | Signed contract-ending notices, to Product succession & continuity | Out to the team |
| Intellectual property support | The approved inventory from Catalog stewardship & change control, for recording the bundle as Durion IP by notice; licence advice for the bundle, on the team's request (Q-129) | Two-way |
| Intellectual property support | Advice to Domain modeling & context mapping on authorizing reuse of a registered model | Two-way |
| Candidate screening support | Notice of the hand-over from Membership & hiring, which triggers the applicant-record transfer | Into Business Support |
| Recruiting partner sourcing | Fitting recruiting partners with the sourcing advice and the check results (vendor security and privacy impact; passed, not passed or not yet done; no assessment detail), to Membership & hiring; the team's request for a search or for engagement help back (open register 3, bss3-025); the agreed terms and the signed partner contract back, to Membership & hiring (a terms summary and the contract record's reference, not the contract text) (fifth open register, bss5-054) | Two-way |
| Security operations & incident response | Summary of an incident's outcome and the notification decision, without the incident record, to Purchasing & outside services; a conditional input to a team's vendor management, never a precondition | Out to the team |
| Privacy & data protection | Summary of an incident's outcome and the notification decision, without the incident record, to Purchasing & outside services; a conditional input to a team's vendor management, never a precondition | Out to the team |
| Contract support | What a vendor contract obliges on the return of data, to DevOps; Records management & retention supplies the retention and disposal rules | Out to the team |
| Vendor management advice | Supplier-risk guidance and checklist, on request, for a team's own vendor contract, to Purchasing & outside services (advice only, no gate) | Out to the team |
| Regulatory & compliance advisory | Compliant alternatives to a legal question raised in method help, delivered to the team subdomain that asked (named in the message) | Out to the team |
| Intellectual property support | Licence advice, an optional input to a team's purchase, to Purchasing & outside services (advice only, never a gate) | Out to the team |
| Security policy & risk | A request for a vendor check and the vendor's evidence, from Purchasing & outside services; the signed-off result back, as advice before the team's choice and not an approval of the purchase (Q-100; Board answer C-27) | Two-way |
| Pricing, budgeting & expense advisory | Pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back (Q-089) | Two-way |
| Pricing, budgeting & expense advisory | Pricing advice to Pricing & subscriptions: the request from Price setting (and Revenue expectation forecasting); the advice back (Q-089) | Two-way |
| Identity & access management | The AI agent's identity suspended once triage confirms an incident, after the team's own halt control has stopped the agent; the team's request to reinstate the identity, once the Security incident responder agrees to restoring the agent, and the reinstatement back (DMS 3) | Two-way |
| Service catalog & service levels | A request for a catalog service (conflict coaching, consensus or TMLU facilitation, start-up coaching) from the team's Consensus decisions & escalation, raised by a person; acknowledgement and routing back (Coaching & Advice 4) | Two-way |
| Service catalog & service levels | A request for compliant-path design from Product roadmap & improvement; acknowledgement and routing back (round 4b, Product Evolution stage 2 finding) | Two-way |
| Consensus facilitation & escalation support | Offer of consensus facilitation to a new team at start-up; acceptance comes as the team's request through service request intake (Coaching & Advice 4) | Out to the team |

### Technical Team

The Technical Team builds or sources components and runs nothing in production. Its interfaces with Business Support are requirements, policies, access and coaching.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog, with Packaging & dissemination (Technical service offering) as the single contact point (open register 2, bss2-056) | Two-way |
| Product economics & profit participation | profit participation | Out to the team |
| Product economics & profit participation | A profit participation query (a question about the team's own share of company profits, not a product results explanation), from the team's Team budget & profit-share allocation; the answer back (The Board, K-29, 10 December 2026; open register 3, bss3-035 B) | Two-way |
| Security policy & risk | security policies; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way |
| Identity & access management | access requests | Two-way |
| Data governance & stewardship | data assets by reference to the catalog, stewardship, and "data asset retired", with the Shared semantic model registry | Two-way |
| Team & individual coaching | coaching | Two-way |
| Contract support | The customer off-boarding process the tools automate | Out to the team |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams; requests for a walk from the team's Project management | Two-way |
| Consensus facilitation & escalation support | Consensus facilitation when the Technical Team's own consensus fails on any matter (hiring, a research agenda and every other); notice that help has ended, back | Two-way |
| Candidate screening support | A screening request from the Technical Team's Membership & hiring; the screened candidates back (open register 3, bss3-028) | Two-way |
| People-practice training & materials | A request for hiring-practice training from the Technical Team's Membership & hiring; the training and materials back (open register 3, bss3-028) | Two-way |
| Consensus facilitation & escalation support | TMLU facilitation when negotiation or review stalls, for Responsibilities & TMLUs | Two-way |
| Security operations & incident response | Dependency-watch findings | Into Business Support |
| Security operations & incident response | Security-relevant findings from adopters' fault reports, once, from Packaging & dissemination | Into Business Support |
| Security operations & incident response | A single vulnerability notice, to Reusable frameworks & components through component advisory and withdrawal; passed on inside the team | Out to the team |
| Identity & access management | Single-holder flags, to Membership & hiring | Out to the team |
| Identity & access management | Lab access granted to an existing sandbox, for Onboarding & capability assessment | Out to the team |
| Records management & retention | Notice to suspend disposal and the hold check at disposal, to Tools-development sandboxes, Automation & agent tooling and Mentoring & skill growth (one list of holders per team; marked as personal data where the notice names a member) (fifth open register, bss5-056) | Out to the team |
| Privacy & data protection | Privacy referral of research or assessment work | Into Business Support |
| Product economics & profit participation | The effect of a profit-rule or pricing-limit change, explained before the effective date, to Team budget & profit-share allocation | Out to the team |
| Intellectual property support | Licence advice and a pointer to the licence clearance record, for Component sourcing (build or buy) | Out to the team |
| Responsibilities & TMLUs | A transfer reported with the first TMLU marked pending, to the transfer pathway | Out to the team |
| Membership & hiring | Members available for selection, from Advancement & transfer pathways; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, C50) | Two-way |
| TMLU facilitation | TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support, quarterly review facilitation) for the team's Responsibilities & TMLUs; advice only and no approval | Out to the team |
| Security operations & incident response | Referral of a security-relevant generator fault (P-14), an over-granting mapping among them, from MCP tool generation (fourth open register, tech4-052) | Into Business Support |
| Identity & access management | permissions.yaml and the access capabilities, from MCP tool generation | Into Business Support |
| Security operations & incident response | The security-event format, a published constraint (content owned with Security policy & risk), and a practice naming where a security cause passes to Security operations, for Reliability & observability practices; no run-time forwarding by Technical tooling | Out to the team |
| Privacy & data protection | Privacy referral for the restricted stores of assessments, development plans and readiness findings, from Onboarding & capability assessment; runs alongside the assessment and does not stop it | Into Business Support |
| People-practice training & materials | Feedback on Business Support's people-practice materials and training, from Mentoring & skill growth (Learning effectiveness review), aggregated with no member names and no assessment, development-plan or coaching content; feedback, not a gate (open register 2, bss2-042) | Into Business Support |
| Security operations & incident response | A security-relevant finding about recommended agent tooling, once, from Automation & agent tooling, for vulnerability tracking (Experimentation & Innovation 5; agreed by Data Management & Security, Q-082) | Into Business Support |
| Security operations & incident response | A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, from API documentation & contract tooling, for vulnerability tracking (Experimentation & Innovation 5; fifth open register, tech5-064) | Into Business Support |
| Service usage & demand reporting | Usage reports, counted per team and per service only (no named individuals), to Team budget & profit-share allocation (Team Management other 17; receiving subdomain confirmed by Board answer C-11) | Out to the team |
| Service usage & demand reporting | Member count at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056), from the Technical Team's Membership & hiring | Into Business Support |
| Security operations & incident response | A security-relevant finding about recommended observability or monitoring tooling, once, from Reliability & observability practices, for vulnerability tracking (Experimentation & Innovation 5; Q-085) | Into Business Support |
| Contract support | A research agreement request from Technology research & experiments; the signed agreement, or that none was made, back (Q-084) | Two-way |
| Contract support | Unclear licence terms for an evaluation trial, from Automation & agent tooling; Contract counsel's answer back (fourth open register, tech4-046) | Two-way |
| Contract support | Unclear licence terms for an evaluation trial, from Technology research & experiments; Contract counsel's answer back (fourth open register, tech4-046) | Two-way |

### Management Team

The Management Team sets the rules Business Support applies (profit rules, role and pay frameworks, TMLU procedures, and the limits for pricing, outside buying and delegated signature), runs payroll and benefits, handles finance transactions (revenue collection, the books, payables and tax), buys for the corporation, manages cash flow, keeps original TMLUs for cases that lead to termination, and holds reserved decisions (contracts above delegated limits, IP assignment, escalated deadlocks). It also uses Business Support's marketing and analytics methods to produce its own.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service agreements | Two-way |
| Product economics & profit participation | team and corporate books & actuals | Into Business Support |
| Product economics & profit participation | profit rules ⇄ allocations; calculated figures for confirmation against the books, and the confirmation, or the decline with the reason, back; disputes on the rules passed on; a disputed figure where the books are wrong, passed on for correction at source | Two-way |
| Product economics & profit participation | A profit participation query (a question about the team's own share of company profits, not a product results explanation), from the team's Team budget & profit-share allocation; the answer back (The Board, K-29, 10 December 2026; open register 3, bss3-035 B) | Two-way |
| Product economics & profit participation | The Management Team's own share of company-wide distributable profit, to Team budget & profit-share allocation, issued once confirmed against the books (fourth open register, bss4-047) | Out to the team |
| Consensus facilitation & escalation support | escalation: steps already taken, also on Governance's request, with consensus facilitation required and direct discussion not verified by Business Support | Two-way |
| Consensus facilitation & escalation support | Coaching through the Management Team's own deadlocks; the request for the steps already taken, and that help has ended with the steps already taken, back (fourth open register, bss4-042; fifth open register, mgmt5-038) | Two-way |
| Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support |
| Contract support | contracts above delegated limits | Out to the team |
| Marketing methods & training | marketing methods, templates, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
| Intellectual property support | IP assignments and registrations for approval; the decision back | Two-way |
| Regulatory & compliance advisory | obligations: changes in the law passed to Compliance for the obligations register; the register, the single source, read for the template assessment and training | Two-way |
| People-practice training & materials | role & pay frameworks | Into Business Support |
| TMLU facilitation | TMLU procedures | Into Business Support |
| Security policy & risk | security risk; risk insight back | Two-way |
| Privacy & data protection | The published obligations register (privacy obligations), read directly from Compliance (Legal 14) | Into Business Support |
| Regulatory & compliance advisory | Legal advice and case support on disputes and litigation | Out to the team |
| Regulatory & compliance advisory | Legal constraint explanation for a financing, on request, to Finance & Investor Relations (New investor relations, Capital planning or Existing investor relations, whichever is named as instructing); Legal does not instruct financing counsel (decided 9 December 2026, open point 5) | Out to the team |
| Contract support | Contract drafting for vendors every product depends on | Out to the team |
| Sourcing & purchasing advice | Procurement's published list of shared vendors (the providers used across teams), read by sourcing options advice; it decides nothing (The Board, P-16) | Into Business Support |
| Security operations & incident response | Emergency referrals to the Management Team, including an unanswered alert escalated by the emergency route to Enterprise risk; its emergency declaration and coordination back | Two-way |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support |
| Team budget & profit-share allocation | Supplier, expense and company-card spend reported against the team's budget | Into Business Support |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams; requests for a walk from the team's Project management | Two-way |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team |
| Records management & retention | Legal hold requests, and requests from Compliance or Disputes & claims to widen or lift a hold; which records to preserve under a hold on finance records that the Records manager places, from Compliance, never the matter behind it (The Board, C-06; R-01); the notice to suspend disposal back, as Compliance's confirmation that the hold is placed (fifth open register, mgmt5-010) | Two-way |
| Regulatory & compliance advisory | Legal's question whether Accounting & financial reporting may be implicated in a hold on finance records, to Compliance ⇄ the Compliance officer's judgement (R-01) (fifth open register, bss5-047) | Two-way |
| Records management & retention | Legal hold requests, also on behalf of Tax & statutory filings | Into Business Support |
| Identity & access management | The joiner signal (the identity created at or before the accounts) and the accounts created in the Management Team's Workplace technology & support, its leaver, move and hire-not-going-ahead signal, and its request to revoke a leaver's access at once, so that access is granted, reviewed and revoked under the access policy | Into Business Support |
| Consensus decisions & escalation | Business Support's own unresolved matters (hiring decisions and any other), sent on to Governance when consensus is still not reached after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team, with the board of directors' answer on the Management Team's referral and notice that a matter has stalled (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Team & individual coaching | The aggregate-only policy for anonymised patterns (the owning Management subdomain to be confirmed) | Into Business Support |
| Team & individual coaching | Coaching offered for a peer disagreement, from Employment & separation | Into Business Support |
| Team & individual coaching | Coaching patterns after a privacy check, to Organizational well-being | Out to the team |
| Security operations & incident response | Agreed security events from corporate systems, from Workplace technology & support | Into Business Support |
| Identity & access management | Single-holder flags, to Membership & hiring | Out to the team |
| Identity & access management | The privileged access register, read by Workplace technology & support | Out to the team |
| Records management & retention | Notice to suspend disposal and the hold check at disposal, including the legal hold check cleared for a leaver, to Workplace technology & support, to Procurement and to Governance for the corporate records it keeps (one list of holders per team; open register 2, mgmt2-027) | Out to the team |
| Data governance & stewardship | Quality expectations (advice) and assessment of HR/payroll data, to Payroll & benefits, to fix at source in the owning subdomain | Out to the team |
| Data governance & stewardship | Quality expectations (advice) and assessment of financial records, to Accounting & financial reporting, to fix at source in the owning subdomain | Out to the team |
| Privacy & data protection | Privacy referral of research or assessment work | Into Business Support |
| Privacy & data protection | Privacy review when personal data is found in an inquiry, for Compliance | Out to the team |
| Security policy & risk | Published security policies, for Standards' check before a decision | Out to the team |
| Security policy & risk | Security and access policies, to Workplace technology & support | Out to the team |
| Product economics & profit participation | The effect of a profit-rule or pricing-limit change, explained before the effective date, to Team budget & profit-share allocation | Out to the team |
| Product economics & profit participation | Advice on the cost allocation method in, the method as set out back, with Accounting & financial reporting | Two-way |
| Contract support | The list of signatories within the delegated limits, from Governance | Into Business Support |
| Contract support | A sale's terminations and assignments, sent straight to Management Team signature in Governance | Out to the team |
| Contract support | An obligation question that became a dispute, passed whole to Disputes & claims | Out to the team |
| Regulatory & compliance advisory | The party's screening result, from Compliance | Into Business Support |
| Intellectual property support | Durion's one IP record, kept for Product portfolio management (no second register) | Out to the team |
| Marketing methods & training | Market and competitor research methods, for Strategy | Out to the team |
| Business analytics methods & training | Reporting standards needed for company-wide reporting, for Standards' approval | Out to the team |
| People-practice training & materials | The published obligations register (employment obligations), read directly from Compliance | Into Business Support |
| People-practice training & materials | An outside training programme bought, to Payables for payment | Out to the team |
| Service catalog & service levels | A service agreement change or withdrawal the agreement owner does not accept, escalated to Governance; Governance's perspective back to both sides | Two-way |
| Service catalog & service levels | Technical Team services for the service catalog, from Shared services management | Into Business Support |
| Candidate screening support | The selected person's applicant record, sent by the team after it has selected, to Talent acquisition through new-hire intake | Out to the team |
| Membership & hiring | The team's selected hire, handed over by the team only, by the Product Team's route, to Talent acquisition | Out to the team |
| Membership & hiring | A request for an unpublished role, to Talent acquisition | Out to the team |
| Membership & hiring | Places offered to people affected by a collective measure, to Employment & separation | Out to the team |
| Membership & hiring | An agreed move between teams, the member's agreement, or its withdrawal, to Talent retention | Out to the team |
| Responsibilities & TMLUs | The fact of a long absence, of the return and of a non-return, from Payroll & benefits | Into Business Support |
| Consensus decisions & escalation | A first TMLU still not agreed after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, to Governance for the Management Team's decision (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus); the decision back to the team (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Consensus decisions & escalation | Referral of a possible emergency, to Enterprise risk | Out to the team |
| Team budget & profit-share allocation | The agreed operating budget, as a fact the team owns, to Accounting & financial reporting | Out to the team |
| Team budget & profit-share allocation | All the team's actuals from the books (payroll cost, supplier, expense and card spend), from Accounting & financial reporting | Into Business Support |
| Team budget & profit-share allocation | Orders, claims and card spend the team has confirmed against its budget, to Payables for payment | Out to the team |
| Team budget & profit-share allocation | Bonus allocations, to Payroll & benefits | Out to the team |
| TMLU facilitation | TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support, quarterly review facilitation) for the team's Responsibilities & TMLUs; advice only and no approval | Out to the team |
| Service catalog & service levels | Service review reports and proposed improvements from Shared services management; adoption or decline back, recorded for follow-up | Two-way |
| Security policy & risk | Vendor security requirements and the assessment result before the buying choice, to Procurement, as advice and not an approval gate | Out to the team |
| Privacy & data protection | The vendor privacy check result before the buying choice, to Procurement, as advice and not an approval gate | Out to the team |
| Privacy & data protection | Privacy referral for the restricted store of the HR/payroll system, from Payroll & benefits (Employment & separation records employment facts); a named holder under the retention schedule | Into Business Support |
| Regulatory & compliance advisory | Compliant alternatives to a legal question raised in method help, delivered to the team subdomain that asked (named in the message) | Out to the team |
| The subdomain that refers (named in the message) | A reserved matter the team refers itself to Compliance, after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Out to the team |
| Membership & hiring | The hire handed over on the first day, from Talent acquisition | Into Business Support |
| Responsibilities & TMLUs | The original TMLU of a member when a termination case concerning the member starts, to Governance (the team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Out to the team |
| Records management & retention | Notice to suspend disposal in the outside investigation of suspected financial fraud, to Compliance, which holds it; Accounting & financial reporting is given nothing about the hold (L4-21; C-06; fifth open register, mgmt5-012); the notice is also Compliance's confirmation that the hold is placed (mgmt5-010) (CONFIRMATIONS point 5, 10 December 2026) | Out to the team |
| Service usage & demand reporting | Usage reports, counted per team and per service only (no named individuals), to Team budget & profit-share allocation (Team Management other 17; receiving subdomain confirmed by Board answer C-11) | Out to the team |
| Service usage & demand reporting | Member count at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056), from the Management Team's Membership & hiring | Into Business Support |
| Service usage & demand reporting | The reason a confidential-service line is withheld (the periods and "withheld under P-15", no count, no team), to Enterprise risk; none on a merge (The Board, P-16) | Out to the team |
| Responsibilities & TMLUs | The TMLU procedures in force and their changes, from Governance (published once, sent to both TMLU facilitation and Responsibilities & TMLUs; Q-051, option B) | Into Business Support |
| Marketing methods & training | The published obligations register (marketing, advertising, consent and privacy obligations), read directly from Compliance (Q-097) | Into Business Support |
| Membership & hiring | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, from Talent acquisition (Q-104; Board answer C-06) | Into Business Support |
| Candidate screening support | A screening request for a Management Team hire, from the Management Team's Membership & hiring; the screened candidates back (open register 3, bss3-028) | Two-way |
| Recruiting partner sourcing | Fitting recruiting partners with the sourcing advice and the check results (vendor security and privacy impact; passed, not passed or not yet done; no assessment detail), to the Management Team's Membership & hiring; the agreed terms and the signed partner contract back (a terms summary and the contract record's reference, not the contract text); the team's request for a search or for engagement help back, from the team's hiring within procedures; advice only, and Procurement's supplier risk result stays the one that counts (fifth open register, bss5-055, X11) | Two-way |
| People-practice training & materials | A request for hiring-practice training from the Management Team's Membership & hiring; the training and materials back (open register 3, bss3-028) | Two-way |
| Responsibilities & TMLUs | Request for emergency (break-glass) access to a critical account, authorised by a holder of a different role, to Workplace technology & support; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Project management | The team's quarterly risk report, in its own terms, to Enterprise risk; risk insight back (open register 3, bss3-044; Board answer C-14) | Two-way |
| Responsibilities & TMLUs | Notice from Employment & separation that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Into Business Support |
| Privacy & data protection | An internal system's requirements, stated by its owning function (Payroll & benefits or Accounting & financial reporting) before sourcing; the data protection impact check result back, for the owner to accept (Shared Operations 12) | Two-way |

## Candidate roles by domain

The candidate roles in the knowledge graph and the domains each works in: a solid line to the role's home domain, a dashed line to each other domain it also works in. None is agreed; the roles, their responsibilities and their capabilities are listed in [`role-map.md`](role-map.md).

<!-- generated-diagrams:roles -->
<a href="diagrams/role-map.svg"><img src="diagrams/role-map.svg" alt="Business Support Team roles by domain: 38 roles, 41 links to the domains they work in; all accepted" width="100%"></a>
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
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Define each published message as a knowledge-catalog entry: the service catalog (with outside-buying limits), the profit participation statement, the delegated signature limits and the escalation summary.
