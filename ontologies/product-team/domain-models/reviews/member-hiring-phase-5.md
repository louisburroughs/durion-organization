---
id: pt:domain-model/review/member-hiring-phase-5
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a team member, phase 5

Notes from the five domain agents that drafted the catalog entries for the journey *Hiring a team member* (`pt:journey/member-hiring`), the first slice taken through phase 5 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). They are working notes for review, not decisions: glossary terms the agents needed, rules they needed but found no recorded source for, evidence that is missing (kinds of source and jurisdiction to check; nothing here states what a law says), cross-team conflicts left open, and things in the journey or the graph that look wrong. Nothing here is agreed.

## From `pt-management`

Journey: `pt:journey/member-hiring`. Capabilities: `pt:capability/responsibility-allocation` (stage 1), `pt:capability/consensus-decision-making` (stages 1 and 5), `pt:capability/member-selection-and-hiring` (stage 5).

### Glossary terms to add (Product Team glossary)

| Term | Definition | Source |
| --- | --- | --- |
| Collective decision | A decision that belongs to the team as a whole and so must be made by consensus, as opposed to one a member makes within agreed delegated authority. | Operating model, "Consensus, not voting"; domain map, "Consensus decisions & escalation". The line between the two is not defined (open question). |
| Delegated authority (of a member) | What an individual member may decide and do independently, as agreed. | Operating model, "Consensus, not voting": "Individuals act independently within agreed delegated authority." Not in any domain map. |
| Membership need | A gap in the team's responsibilities that the team agrees, by consensus, needs a new member. | Journey map, `pt:journey/member-hiring` trigger and stage 1. A journey term, candidate only. |
| Responsibility | Something the team must get done that a member takes on; allocated by the team among its members. | Domain map, "Responsibilities & TMLUs". No source defines the term or its relation to a TMLU commitment or to a role. |
| Gap / overlap / single-holder responsibility | A responsibility no member holds; one held by more than one member without that being intended; one held by one member only. | Graph description of `pt:capability/responsibility-allocation`; context map link "commitments & gaps". |
| Selection (of a member) | The team's consensus choice of the candidate it wants as a member; distinct from employment, which sits with the Management Team. | Domain map, "Membership & hiring" and reserved column; journey stages 5 and 6. |
| Candidate | A person outside Durion applying to join a team; an external party to Membership & hiring. | Context map, external parties ("Candidates: applications, interviews"). Beware the clash with "candidate capability/role/journey". |
| Vacancy | The opening for a new member, opened within corporate hiring procedures. | Journey map stage 3. Probably a Management Team (Talent acquisition) term; needs agreement from `mgmt-human-resources`. |

The existing glossary entry for **Consensus** says the issue "is escalated to the Management Team" and leaves out the Business Support step that the domain map now records ("Business Support can coach the team through it and advise it; unresolved issues go to the Management Team"). Suggest aligning it.

### Rules needed but with no recorded source

1. What counts as consensus (unanimous agreement, or consent meaning no reasoned objection), who must take part, and how absence is treated.
2. Escalation procedure and criteria for persistent deadlock (domain map open question 2).
3. Whether the hiring need and the candidate selection must each be a collective decision, or may be delegated to a member. The policy `team-selects-its-own-members` point 3 is an inference from two recorded statements, flagged as such for the steward.
4. Corporate personnel and budget procedures a hire must fit (domain map open question 3). Mine depends on `mgmt` `policies/hiring-within-corporate-procedures.md`.
5. Who makes the offer, and whether the Management Team can decline to employ a person the team selected.
6. How an allocation of responsibilities is agreed and where it is recorded; what turns a gap into a membership need.
7. Conflict of interest in a hiring decision (a member with a personal tie to a candidate). The rule comes from the Management Team (context map: "Code of conduct and conflict-of-interest rule") and is not in a catalog.
8. Who interviews, what interview records the team keeps, and for how long.
9. What AI may do when preparing and comparing candidates.
10. The delegation "Allocate responsibilities" is recorded in the domain map but has no rule entry and is not in the brief's list; I did not write one. Candidate: `pt` `policies/team-allocates-its-own-responsibilities.md`.

### Missing evidence (step 17) — kind of source and jurisdiction to check; nothing here states what the law says

| Where it bites | Kind of source | Jurisdiction |
| --- | --- | --- |
| Selection criteria and interview questions used by the team (`member-selection-and-hiring`) | Anti-discrimination in employment: federal statutes and EEOC guidance | US federal first; then each US state where a candidate or the hiring members are located (states unknown: open question); Canada: federal and provincial human rights legislation |
| AI-assisted preparation and comparison of candidates (graph `mode_reason` says "may be restricted by law (jurisdiction to check)") | Rules on automated employment decision tools and AI in hiring; EEOC guidance | US federal; US states and cities with specific rules (to identify); Canada federal and provincial; note EU would change the answer if Durion goes beyond the US and Canada |
| Interview notes, the team's selection record, unsuccessful candidates' records | Record-retention requirements for hiring records | US federal (EEOC record-keeping rules) and states; Canada provincial. Also Business Support's retention schedule (internal, not yet in a catalog) |
| Candidates' personal data handled by team members | Privacy law applying to applicant data | US states (varies; to identify); Canada federal and provincial privacy law |
| Vacancy and pay information shown to candidates (touches the team at stages 3 to 5; rule owner is `mgmt`) | Pay-transparency law | US states and cities (varies); Canada provincial |
| Who counts as an employer decision-maker when a team without managers selects by consensus (liability of members for a hiring decision) | Employment-law commentary or counsel's advice; no single regulator source known | US federal and state; Canada. Flag for `bss` Legal |
| Background or reference checks, if the team takes part in them | Federal consumer-reporting rules and state "fair chance" hiring laws | US federal and states; Canada provincial |
| Work-authorization check of the selected hire (stage 6, `mgmt` side; noted because the team hands over) | Federal employment-eligibility verification rules | US federal; Canada federal |
| Meaning of "consensus" (invariant) | Practitioner sources on consensus and consent decision-making (allow-listed: sociocracyforall.org, holacracy.org, reinventingorganizationswiki.com) — evidence of practice, not a binding rule | Not jurisdictional |
| Whether a no-manager, consensus-run team's decisions bind the Delaware entity in hiring | Delaware entity law and the corporate documents (not yet in the RAG: known gap in `CLAUDE.md`) | Delaware |

The invariant `consensus-not-voting` cites the operating model (`mgmt:rag/organizational-operating-model`) as its RAG source, which is a working draft. No practitioner or other evidence stands behind it yet.

### Cross-team conflicts

None found between the three teams' domain maps on these capabilities. Points to confirm, not conflicts:

- Operating model (Business Support section): "hiring decisions stay with the Product Teams **and the Management Team**". Management domain map: "Hiring decisions stay with the teams". Business Support domain map: "Hiring stays with Product Teams." I read "the teams" as each team hiring for itself (the Management Team for its own members), but the operating-model wording could also mean the Management Team shares in a Product Team's hiring decision. Needs confirmation from `mgmt-human-resources`; it bears directly on open question 5 above (can the Management Team decline a selected hire).
- Operating model says Business Support can "facilitate and mediate"; the Product Team domain map says "coach the team through it and advise it". I followed the domain map (later decision). The graph id `pt:capability/facilitation-and-mediation-requests` keeps the old wording in its slug (ids are stable; label already changed).

### Things in the journey or the graph that look wrong or thin

1. **Journey trigger versus stage 1.** The trigger is "The team identifies, by consensus, a need for a new member", but stage 1 is "Identification of the membership need" using Consensus decision-making. The trigger is the outcome of stage 1. Suggest a trigger such as "a gap in the team's responsibilities or membership is noticed".
2. **Budget check comes after the consensus on need** (stage 2 after stage 1). A team might reasonably want the budget view before deciding it needs a member; the order is a design choice nobody has confirmed.
3. **Stage 5 roles** omit the Team finance steward, though the graph makes that role a contributor to Member selection and hiring (it appears at stage 2 through a different capability). Fine if intended.
4. **`member-selection-and-hiring` is used only at stage 5** though its description covers hiring within procedures and budget, and its graph edges point to Talent acquisition, Candidate screening support and Team budget & P&L (stages 2 to 4 and 6). Either the capability should also appear at stages 3, 4 and 6 (the team's side of opening the vacancy, requesting screening and handing over), or it should be narrowed to selection. Stages 3, 4 and 6 currently list no Product Team capability at all, only the Membership coordinator role.
5. **No stage tells unsuccessful candidates the outcome,** and no stage makes the offer to the selected candidate (stage 6 starts at intake and the employment agreement).
6. **No stage records the decisions.** `pt:capability/team-decision-record` exists but is not used at stage 1 or 5.
7. **No candidate-facing capability in the Product Team** for the context-map external party "Candidates (applications, interviews)"; interviewing is folded into Member selection and hiring without being named in its description.
8. **No state model possible yet**: a vacancy or candidate lifecycle (opened, screened, interviewed, selected, handed over, closed) is implied by the journey's stages but no source names the states. Most of it would belong to `mgmt` Talent acquisition rather than to this domain.
9. **Link depth:** the brief gives cross-team links as `../../<team>/knowledge-catalog/...`; from a file inside `knowledge-catalog/<kind>/` the correct relative path is `../../../<team>/knowledge-catalog/...`, which is what my entries use. Other agents' entries may have followed the brief literally. The linked `mgmt` and `bss` rule files were not checked for existence.
10. **Format note:** the how-to (step 15) shows OKF-style front matter (`type`, `x-durion-*`) and `.feature` files under `specifications/<slug>/` with a specification concept; the brief asked for the simpler layout, which I followed. To reconcile before more journeys are done.

## From `pt-finance`

Capability: `pt:capability/operating-budget-planning` (stage 2, "Check of the hire against the team budget").

### Glossary terms to add

| Term | Definition | Source |
| --- | --- | --- |
| Operating budget | The team's budget for running its product, drafted and agreed by the team by consensus with Business Support's budget advice. Profit participation supplements it. | Product Team domain map, Finance, Team budget & P&L; graph description of `pt:capability/operating-budget-planning`; operating model, profit participation section ("supplementing their normal operating budget"). The existing glossary entry "Profit participation" already uses the term without defining it. |
| Team finance steward (candidate role) | Responsibility for keeping the team's operating budget, forecast and product P&L current and understood, so the team can decide on them by consensus, without authority over members' decisions. | `pt:role/team-finance-steward` in the Product Team graph. Candidate, not agreed. |
| Corporate personnel and budget procedures | The procedures a Product Team's hire must fit. Named but not defined. | Operating model section 08 (delegation table); Product Team domain map, "What the team decides" and open question 3. Belongs to the Management Team's glossary rather than the Product Team's. |

### Rules needed but with no recorded source

1. What it means for a hire to "fit" the team budget, and what the corporate budget procedure for a hire requires (domain map open question 3).
2. What happens to a hire that does not fit the budget when no alternative is found (stop, defer, ask for funding).
3. How a planned hire is costed (published base pay only, or with benefits, employer payroll taxes and equipment).
4. Whether a hire that changes the agreed budget needs a new consensus decision on the budget, separate from the consensus on the membership need.
5. How and when a team asks for funding beyond its budget, and where in the Management Team that is decided.
6. The budget period and when the budget is set.
7. How the agreed budget reaches the Management Team's books.

Recorded statements that could become rule entries but are not on the brief's list, so none was written:

- "The Management Team keeps the books" (Product Team domain map, Finance, Team budget & P&L). Owner would be `mgmt` (mgmt-finance-investor-relations).
- "Purchases stay within the team budget" (Product Team context map, Team budget & P&L to Purchasing & outside services). Owner would be `pt` (pt-finance); it belongs with a purchasing capability, not this journey.
- Business Support "advises and the Product Team decides" and explores "funding, phasing, pricing or cost alternatives" instead of "the budget will not allow it" (operating model section 09, evidence only). Owner would be `bss` (bss-financial-advisory). The third scenario in the specification rests on this; if the steward does not accept the operating model as enough, drop that scenario.

### Missing evidence (step 17; nothing researched, nothing stated about what the law says)

| What would need a source | Kind of source | Jurisdiction to check |
| --- | --- | --- |
| The employer-side costs that make up the cost of a hire (payroll taxes, unemployment insurance contributions, workers' compensation) | Tax authority and labour agency guidance | US federal, then the state where the hire works (state not known: open question). Canada: federal and provincial equivalents differ. |
| Whether benefits must be offered and costed for a hire | Federal benefits and health-coverage rules, state rules | US federal plus the hire's state. Canada: provincial. |
| Whether a pay range must be disclosed when a vacancy is opened, which fixes the figure the budget check uses | Pay-transparency statutes and regulator guidance | US states and some cities (varies by state: open question). Canada: provincial. |
| Classification of the hire (employee or contractor; exempt or non-exempt), which changes the cost budgeted | Wage-and-hour and worker-classification rules | US federal plus the hire's state. Canada: federal or provincial by employer type. |
| How long budget and hiring-decision records must be kept | Record-retention rules; Durion's own retention schedule (Records management & retention, Business Support) | US federal plus state. Canada: provincial. |
| Durion's own corporate personnel and budget procedures | Internal corporate document, not yet in any RAG manifest | Durion (Delaware entity) |
| Durion's published roles and base pay | Internal document, not yet in the RAG | Durion; benchmarked to the South Carolina market for the US |

### Cross-team conflicts

None found. Two points to watch, neither a contradiction:

- The Business Support graph has `bss:capability/budget-planning-advice` ("Helps a team draft and review its budget against its actual product results"). The spec keeps Business Support on the advising side and the team on the deciding side, consistent with that.
- `mgmt:capability/team-spending-decisions` appears in the Product Team journey "Revising the budget for an unplanned need" with a gap saying it is unconfirmed whether it applies to Product Teams. If it does, the Management Team would have a say in a team's spend that the domain maps do not record. Left open; needs agreement from `mgmt-finance-investor-relations` or `mgmt-team-management`.

### Things in the journey or graph that look wrong or thin

1. **Stage 2 of member-hiring uses a planning capability for a check.** "Operating budget planning" is about drafting and agreeing the budget. Checking one hire against an already agreed budget is closer to "Budget tracking and variance", and a hire the budget does not cover is the trigger of the journey "Revising the budget for an unplanned need" (`pt:journey/budget-revision`). The hiring journey has no "Leads to" or branch to budget-revision.
2. **Stage 2 lists no Consensus decision-making capability and no Membership coordinator role**, although the graph makes the Membership coordinator the contributor of "cost of planned hires for the budget" and says the budget is agreed by consensus.
3. **Stage 2 has no stated outcome for a hire that does not fit.** The journey runs straight on to stage 3. `bss:journey/plan-does-not-fit` exists in the Business Support graph and uses this capability, but member-hiring does not point to it.
4. **Order of stages 1 and 2.** The trigger says the team identifies the need by consensus before the budget check, so a team could agree a need it cannot fund. Whether the check should inform the consensus is not recorded.
5. **Relative link depth.** The brief gives other teams' rules as `../../<team>/knowledge-catalog/...`. From a file inside `capabilities/` the correct path is `../../../<team>/knowledge-catalog/...`; the entry uses three levels (`../../../management/knowledge-catalog/policies/...`).
6. **Front-matter format.** The brief's front matter (`id`, `steward`, `graph_nodes`) differs from step 15 of the how-to (`type: Capability`, `x-durion-*` keys). The entry follows the brief.

## From `bss-financial-advisory`

Capability: `bss:capability/budget-planning-advice` (stage 2, "Check of the hire against the team budget").

### Glossary terms to add (Business Support glossary unless noted)

| Term | Definition | Source |
| --- | --- | --- |
| Operating budget | A team's budget for running its work; for a Product Team, held in Team budget & P&L and decided by the team. | PT domain map, Finance, "Team budget & P&L"; BSS domain map, "Team budget & profit-share allocation". Belongs in the Product Team glossary; BSS links to it. No fuller definition is recorded. |
| Product results | A product's actual figures (product-level P&L with consistent cost allocation, built from the books the Management Team keeps) that advice is grounded in. | BSS context map, link Product economics & profit participation → Pricing, budgeting & expense advisory ("product results"); BSS domain map. |
| Budget planning advice | Help for a team to draft and review its budget against its actual product results; the team decides. | BSS graph, `bss:capability/budget-planning-advice`. |
| Advice (as opposed to approval) | What Business Support gives a team; it informs a decision that stays with the team and is never a routine approval gate. | BSS domain map, Purpose and Financial Advisory; BSS context map. |
| Limits | The limits for pricing, outside buying and delegated contract signature, set by the Management Team and published in the service catalog. | BSS domain map, Decisions from review. Belongs to Management; values not defined. |

### Rules needed but with no recorded source

1. The "corporate personnel and budget procedures" a hire must fit: named in the PT domain map and operating model (section 08), content not defined (PT domain map open question 3). The capability links to `mgmt` `policies/hiring-within-corporate-procedures.md` as the brief lists it.
2. Whether a team must ask for budget advice before a hire, or may skip it.
3. Whether the Technical, Business Support and Management Teams may use Financial Advisory for their own budgets (the domain map scopes it to Product Teams; their journeys use it).
4. Which costs of a member are charged to a team's budget or product P&L beyond base pay (cost allocation and profit definitions: PT domain map open question 4).
5. What baseline is used when a product has no actual results yet, and how a not-yet-profitable product's hire is funded (same open question 4).
6. Whether budget advice is recorded, by whom and for how long.
7. Whether a role must review AI-drafted advice before a team relies on it (graph `mode` is a candidate only).
8. A service level for the advice (service catalog, nothing published).
9. A list of the "non-negotiable financial constraints" a team must accept as they are (the operating model names the category, not its content).
10. "If a path is blocked, help find a viable path forward. Do not simply say no." (operating model, section 09) is a recorded statement and could become a Business Support-wide rule entry. Not written here: it is wider than Financial Advisory and its natural home is the entry for `bss:capability/funding-and-phasing-options`, which this journey does not use.

### Missing evidence (step 17): kinds of source to check, not statements of law

Nothing in the three entries is an external constraint, so none of them lacks a required source today. These would be needed once the open questions are answered:

- **Full cost of a hire in a budget:** US federal employer payroll-tax rules (IRS) and state unemployment-insurance contribution rules for each state where members work (states not listed: open question); benefits cost from Durion's own plans (Management Team, Payroll & benefits; not in the RAG). Canada: federal and provincial employer contributions (source not on the allow-list; candidate: canada.ca).
- **Pay figures used in advice:** the Management Team's published roles and base pay (not yet in any RAG or catalog). Whether pay-transparency law affects what is published is for `mgmt-human-resources` and `bss-legal`: US state and local pay-transparency statutes for the states involved; Canada, provincial pay-transparency statutes.
- **Product P&L and cost allocation behind "actual product results":** Durion's own profit and cost-allocation definitions (not defined); US GAAP guidance on segment or product-level reporting and cost allocation (FASB) as background only. Canada or beyond: IFRS (ifrs.org) where a non-US entity reports.
- **Keeping budget advice as a record:** Durion's retention schedule (Records management & retention; not yet in the catalog), which in turn needs US federal and state record-retention rules for financial and employment records; Canada: federal and provincial equivalents.
- **Corporate documents:** the Delaware entity's documents (CLAUDE.md known gap) for any reserved financial authority that would bound a team's budget decision.
- **Corporate personnel and budget procedures:** an internal Durion source that does not exist yet.

### Cross-team conflicts

None found between the Business Support and Product Team maps on this capability. Two points to watch:

- **Scope of customers.** BSS domain map: financial advice is for Product Teams. Journeys in `tech`, `mgmt` and `bss` Team Management use `bss:capability/budget-planning-advice` for those teams' own budgets, and the role description of `bss:role/pricing-and-budget-advisor` says "advising Product Teams". Not a contradiction between maps, but the graphs assume a wider scope than the domain map records. Left open.
- **Operating model wording.** Section 09 still says "coaching and mediation" and "can facilitate and mediate"; the BSS domain map later replaced mediation with conflict coaching and advice. Not relevant to this capability; the domain map wins. No "mediation" wording was used.

### Things in the journey or graph that look odd

1. Stage 2 of `pt:journey/member-hiring` comes after the need is agreed by consensus (stage 1). If the budget check shows the hire does not fit, the journey has no stage or branch for it: `bss:capability/funding-and-phasing-options` is not used by this journey, though `bss:journey/plan-does-not-fit` names "a hire" as a trigger. A "Comes from / Leads to" link to that journey, or the capability at stage 2, seems to be missing.
2. Stage 2's roles list the Team finance steward and the Pricing and budget advisor, but not the Consensus facilitator or Consensus decision-making, although any change to the budget for the hire is a consensus decision.
3. The capability's graph description says "its budget against its actual product results". For the Technical, Business Support and Management Teams there is no product, so the description does not fit the journeys in those teams that use it.
4. The capability has no `relates_to` edge to `pt:subdomain/membership-hiring` (or the equivalent), although two hiring journeys use it. Probably fine (journeys carry the use), noted for completeness.
5. The brief's template lists `policies/`, `invariants/`, `state-models/`, `specifications/`; the how-to (step 15) puts `.feature` files under `specifications/<slug>/` with a specification concept beside them. The brief's flat `specifications/<slug>.feature` was followed.

## From `mgmt-human-resources`

Journey: `pt:journey/member-hiring`. Capabilities: `mgmt:capability/hiring-procedures` and `mgmt:capability/role-and-pay-frameworks` (stage 3), `mgmt:capability/new-hire-intake` and `mgmt:capability/employment-agreements` (stage 6). Everything written is `status: draft`, `steward: TBD`. No outside research was done.

### Glossary terms to add (Management glossary; not edited)

| Term | Definition | Source |
| --- | --- | --- |
| Published role | A role the Management Team has determined and published on the company intranet with its base pay rate; the thing a person is hired into. Distinct from a "role" in the role maps (a named set of responsibilities someone holds). The two senses collide in this journey and need separate terms. | Management domain map, Human Resources; `CLAUDE.md`, "A role is not a person or a position" |
| Base pay | The published pay rate for a role, before any profit sharing. Base pay stays the published rate. | Management domain map, decisions "How are roles and base pay set?" and "How can team members earn more than base pay?" |
| Published pay rate | The known base pay rate for a role: based on the South Carolina market in the US and on the corporate headquarters' market in each other country or region, adjusted yearly for inflation. | Management domain map, Human Resources |
| Pay benchmark | The market a published rate is based on. It does not say where people work. | Management domain map, decision "How are roles and base pay set?" |
| Role and pay frameworks | The set of published roles and their base pay rates that teams hire within; kept in Talent acquisition. | Management domain map, Talent acquisition row |
| Hiring procedures | The corporate procedures every team follows when it selects and hires its own members; kept in Talent acquisition. Content not yet defined. | Management domain map, Talent acquisition row; operating model section 08, "To define" |
| Selected hire | The person a team has selected and passes to Talent acquisition to be taken on. | Management context map, Product Teams and Talent acquisition ("hires the team has selected back") |
| New-hire handover | The message from Talent acquisition to Talent retention when a hire becomes an employee to keep. | Management context map, Talent acquisition to Talent retention |
| Employment agreement | The agreement between the corporation and an employee. The TMLU supplements it and does not replace it. | Management domain map, Employment & separation row; operating model, TMLU section |
| Team removal | A team's decision to remove a member from the team, not the company; it does not terminate employment. (Probably a Product Team glossary term; listed here because the invariant uses it.) | Operating model section 08 |

### Rules needed, with no recorded source

1. What the hiring procedures require. They are "to define" (operating model section 08; Product Team domain map open question 3). Every scenario says only "within the published hiring procedures".
2. What happens when a team's selected hire does not fit the procedures, the team budget or a published role and rate: whether Human Resources may decline or return the hire, and on what grounds.
3. Who makes the offer to the selected person, and who signs the employment agreement for the corporation (the signing list sits with Governance).
4. Whether a team may ask for a role that is not published, and what it does meanwhile.
5. Whether a published rate is one figure or a range per role. "Every role has a known, published pay rate" against "pay and reward decisions within the published pay rates".
6. Who may see the published rates (employees only, or candidates too).
7. When a person counts as employed and when as a team member (signature, start date, first day).
8. What the team hands over at intake, and how Business Support's applicant record reaches Human Resources.
9. Employment eligibility verification and background checks: no capability and no rule.
10. What happens to an employee's employment and role after a team removes them (transfer procedures are "to define").
11. "The TMLU supplements employment agreements and company policies": stated in the operating model only. Not written as an entry; it belongs with the TMLU procedures in Governance (`mgmt-strategy-governance`). One scenario in `employment-agreements.feature` uses it and is marked as resting on the working draft.
12. "Personal data stays inside this domain" (Management domain map, Human Resources): recorded, but not written as an entry because its reach is unclear (see cross-team conflicts, item 2).

### Missing evidence (step 17): kinds of source and jurisdiction to check; nothing here states what the law says

US federal first, then the states involved, then where Canada differs. The US states where people work are not listed, which blocks every state-level item.

| Needed for | Kind of source | Jurisdiction to check |
| --- | --- | --- |
| Hiring procedures: non-discrimination in recruiting, interviewing and selection | Federal anti-discrimination statutes and agency guidance (`www.eeoc.gov`); state and local fair-employment law | US federal; each state where candidates and employees are; Canada: federal and provincial human-rights legislation |
| Hiring procedures: questions and checks a hirer may or may not make (pay history, criminal record, credit, background checks) | Federal consumer-reporting law and agency guidance; state and local law | US federal; states and cities involved; Canada: provincial |
| Hiring procedures: use of AI or automated tools in screening and selection | Agency guidance and state or local law on automated employment decisions | US federal (`www.eeoc.gov`); states and cities involved; Canada: federal and provincial |
| Hiring procedures and Business Support screening: retention and disposal of applicant and hiring records | Federal record-keeping regulations (`www.eeoc.gov`, `www.dol.gov`); state law | US federal; states involved; Canada: federal and provincial privacy and employment-standards law |
| Role and pay frameworks: disclosure of pay in job postings or on request | State and local pay-transparency law | Each US state and city where a role may be filled or advertised (remote roles); Canada: provincial |
| Role and pay frameworks: equal pay for equal or comparable work | Federal equal-pay statute and guidance (`www.eeoc.gov`, `www.dol.gov`); state equal-pay law | US federal; states involved; Canada: federal and provincial pay-equity law |
| Role and pay frameworks: minimum pay and classification of roles for overtime | Federal wage-and-hour law (`www.dol.gov`); state wage-and-hour law | US federal; each state where people work (a single South Carolina benchmark has to be checked against each state's floor); Canada: provincial employment standards |
| Role and pay frameworks: benchmark and inflation data | Official pay and price statistics (`www.bls.gov`) | US (South Carolina market); Canada: national statistics agency, a candidate for the allow-list |
| New-hire intake: employment eligibility and identity verification | Federal immigration and employment-eligibility rules (`www.uscis.gov`); any state verification requirement | US federal; states involved; Canada: federal |
| New-hire intake: new-hire reporting, tax and payroll set-up on hiring | Federal and state rules (`www.irs.gov`, state agencies) | US federal; each state where a hire works; Canada: federal (`www.canada.ca`) and provincial |
| New-hire intake and employment agreements: notices and information an employer must give at hiring | State wage-notice and similar law; federal posting requirements (`www.dol.gov`) | Each US state involved; Canada: provincial |
| Employment agreements: at-will employment and what a written agreement changes | State employment law and case law; outside legal counsel (the Management Team's legal advice is third-party) | Each US state where people work; Canada differs in substance (provincial employment standards and common law; Quebec civil law) |
| Employment agreements: restrictive covenants (non-compete, non-solicit) and intellectual-property assignment terms | Federal agency rules and state law | US federal; each state involved; Canada: provincial |
| Employment agreements: electronic signature and who may sign for a Delaware corporation | Federal and state e-signature law; Delaware corporate law; Durion's own signing-authority list (Governance) | US federal; Delaware; Canada: federal and provincial |
| Employment agreements: classification of the worker as employee | Federal and state tests (`www.dol.gov`, `www.irs.gov`) | US federal; states involved; Canada: federal (`www.canada.ca`) and provincial |
| Only the Management Team ends employment | Federal and state law on ending employment, notice and final pay (`www.dol.gov`); anti-retaliation law | US federal; states involved; Canada differs in substance (notice and severance) |

Beyond the US and Canada: employing people in the EU or the UK would change the answer for employment agreements (written terms), pay transparency and applicant data. Not researched.

### Cross-team conflicts (left open; not resolved here)

1. **Approval gate or published constraint?** The graph's mode reason for `mgmt:capability/new-hire-intake` says "a person approves each hire". The context-map design rule (`CLAUDE.md`) says interfaces to Product Teams are "never routine approval gates", and the Management domain map says "Hiring decisions stay with the teams". If the approval means approving the team's choice, it conflicts with `pt-management`'s side (`ontologies/product-team/domain-models/domain-map.md`); if it means confirming the intake steps, the wording should say so. Files: `ontologies/management/knowledge-graph/graph.yaml` (node `mgmt:capability/new-hire-intake`), `ontologies/management/domain-models/context-map.md`. Needs the user's decision; needs agreement from `pt-management`.
2. **Personal data.** The Management domain map says "Personal data stays inside this domain" (Human Resources). Business Support's People Enablement holds applicant records during screening and disposes of non-hire records (journey stages 4 and 7; Business Support journey map, "Applicant record keeping"). The two cannot both be read literally. Files: `ontologies/management/domain-models/domain-map.md`, `ontologies/business-support/domain-models/journey-map.md`. Needs agreement from `bss-people-enablement` (and Business Support's privacy side).
3. **Legal advice provider.** The Management domain map records that Management gets legal advice from a third-party expert service. `mgmt:capability/employment-agreements` is `provider: in-house`. This is consistent only if the agreement templates are not themselves legal judgement; who approves the templates is not recorded.

### Things in the journey or the graph that look wrong

1. `pt:journey/member-hiring` "Leads to" names "Employment agreement and new-hire intake (Management Team, Human Resources)", but stage 6 of the same journey already uses both capabilities. It is both inside the journey and after it. The Management journey `mgmt:journey/new-hire-employment` is the natural "leads to".
2. The journey's outcome ("the selected person is employed by Durion and is a member of the team") is reached at stage 6, but the journey has no stage for the offer to the selected person and its acceptance, or for eligibility checks. Stage 7 (disposal of non-hire records) runs after the outcome.
3. Stage 3 lists People and pay framework steward (Management Team) as a role in opening a vacancy. If that role acts on each vacancy, it reads as a Management step in every hire; if the team only reads published material, the role does not take part in the stage. Business Support's journey map records the same doubt.
4. Order of the two stage 6 capabilities is circular in the graph: Employment & separation is "source of the employment agreement" for New-hire intake, and Talent acquisition is "source of the selected hire" for Employment agreements. The hiring journey lists intake first; the Management journey splits intake into stages 1 and 7 around the agreement.
5. New-hire intake is accountable to the "People and pay framework steward", a role named for frameworks; it also holds Hiring procedures and Role and pay frameworks. One candidate role is accountable for the rules and for each intake under them. Worth a look when roles are agreed.
6. The graph edge from Role and pay frameworks to Talent retention says "pay decisions within the scales". The domain map says "within the published pay rates"; "scales" is not a term in any domain map and suggests ranges, which is undecided (rule 5 above).
7. The yearly inflation adjustment sits in Talent retention (domain map), while the graph has the Reward and retention specialist contributing to Role and pay frameworks for it, and the Management journey uses Role and pay frameworks for measuring inflation. Where the adjustment decision sits against where the publication sits should be stated once.
8. The catalog README lists `policies/`, `invariants/`, `state-models/` and `specifications/` but not `capabilities/`; the how-to (step 15) also places `.feature` files under `specifications/<slug>/` with a specification concept beside them, while the brief asked for flat `specifications/<slug>.feature`. I followed the brief.
9. The template `ontologies/_templates/catalog-entry.md` has no `rule_kind` or `sources` field; the how-to names the field `x-durion-rule-kind`. I used `rule_kind` as the brief says.

## From `bss-people-enablement`

All entries are `status: draft`, `steward: TBD`. No outside research was done. No glossary, README, graph, domain map or other team's folder was edited.

### Glossary terms to add (bss glossary; not edited)

| Term | Definition | Source |
| --- | --- | --- |
| Preliminary screening | Filtering of candidates at a team's request, with the result handed back to the team; the team makes the hiring decision | bss domain map, Candidate screening support; graph `bss:capability/preliminary-candidate-screening` |
| Candidate | A person who applies for a team's open role; an external party whose applications come into Candidate screening support | bss context map, section 3 |
| Recruiting partner | An outside recruiting partner or agency that a team engages; an external party to Recruiting partner sourcing; sends candidate shortlists into Candidate screening support | bss context map, section 3; domain map, Recruiting partner sourcing |
| Candidate shortlist | The candidates a recruiting partner puts forward for a role | bss context map, section 3 ("candidate shortlists") |
| Screened candidates | What Candidate screening support hands back to the team | bss context map, section 4 ("screened candidates") |
| People-practice materials | Training and materials on hiring, interviewing, onboarding and feedback | bss domain map, People-practice training & materials |
| Screening guides | Guides that make screening follow the same practices teams are trained in | bss context map, section 1 |
| Role and pay frameworks | The Management Team's frameworks that people-practice materials are aligned with (definition belongs in the mgmt glossary; bss should point to it) | bss domain map; bss context map section 4 |
| Non-hire record | The record of a candidate who was not hired (term from the graph only, `basis: proposal`; what it contains is undefined) | graph `bss:capability/non-hire-record-disposal` |
| Retention schedule | The rules, set in Records management & retention, for how long a record is kept (belongs to Data Management & Security; bss-wide term) | bss domain map, Records management & retention and Decisions from review |
| Legal hold | A requested suspension of disposal; may be requested by Legal, Disputes & claims and Compliance | bss domain map, Decisions from review |
| Delegated limits (outside buying, delegated signature) | Limits the Management Team sets and Business Support publishes in the service catalog; values not defined | bss domain map, Decisions from review |

Terms used differently across files: "non-hire" (bss graph) versus "unsuccessful candidates" (pt journey stage 7); "screened candidates" (context map) versus "screened shortlist" (graph) versus "candidate shortlists" (from partners). One term each should be chosen.

### Rules needed but with no recorded source

1. Human review of each screening result "may be required by law" (graph `mode_reason` only). No rule recorded.
2. Whether screening criteria must be checked against equal-employment rules before screening starts.
3. Whether a background or reference check is part of preliminary screening.
4. Whether a team may consider candidates the filter did not pass (implied by "preliminary", never stated).
5. Whether hiring and interviewing training is a condition for interviewing or only offered (treated as offered; a condition would be an approval gate).
6. The retention period for non-hire records, and the form of "evidence" of disposal.
7. What "fits a team's hiring need" means for a recruiting partner; whether a vendor security or privacy check must come before the team's choice.
8. The values of the outside-buying and delegated-signature limits (known gap).
9. What applies to a vacancy or screening in progress when a framework or the law changes.
10. The corporate hiring procedures themselves (operating model: "To define").

Rules that ARE recorded but belong to another domain or team, so I linked or quoted rather than wrote them (candidate entries for their owners):

- Data Management & Security (`bss-data-management-security`): "the retention schedule and legal holds reach everything Durion holds; whoever holds the record carries out the rule"; "who may request a legal hold"; "retention follows privacy rules". Needed by `non-hire-record-disposal`, which currently has no rule entry to link to.
- Procurement Advisory (`bss-procurement-advisory`): "recruiting partners are sourced like any other vendor"; "the Product Team buys, Business Support advises, Payables pays".
- Legal (`bss-legal`) and Management (`mgmt-governance`): "contract signature: delegated authority within limits; above the limits, Management Team signature"; "the Management Team sets the limits, Business Support publishes them".

### Missing evidence (step 17): kind of source and jurisdiction to check; nothing here states what the law says

The bss RAG manifest is empty (`sources: []`). The US states where candidates, team members and roles are located are not listed, which every state item below depends on.

| Capability | What needs a source | Kind of source | Jurisdiction to check |
| --- | --- | --- | --- |
| preliminary-candidate-screening; hiring-and-interviewing-training | Anti-discrimination rules for selection and screening criteria | Regulator guidance and statute (EEOC) | US federal; then each state involved (state fair-employment agencies); Canada: federal and provincial human-rights law |
| preliminary-candidate-screening | Use of automated or AI tools in employment decisions, including any human-review, notice or audit duty | Statute or regulation; regulator guidance (EEOC, FTC) | US federal; states and cities with their own rules (to identify); Canada: federal and provincial privacy law; background note: EU and UK differ |
| preliminary-candidate-screening | Background and reference checks, if they become part of screening | Statute and regulator guidance (FCRA: CFPB, FTC) | US federal; state and local rules on criminal-history and credit checks; Canada: provincial |
| preliminary-candidate-screening; non-hire-record-disposal | Privacy of candidates' personal data: notice, access, deletion | Statute and regulator guidance | US states with privacy statutes that reach applicants (to identify); Canada: federal and provincial privacy law; background: EU, UK |
| non-hire-record-disposal | How long applicant and hiring records must be kept, and when they may be destroyed | Regulation and regulator guidance (EEOC, DOL) | US federal; each state involved; Canada: federal and provincial |
| non-hire-record-disposal | Preservation duty when a charge or claim is made | Regulator guidance; legal advice via the Legal domain's third-party service | US federal and state; Canada |
| role-and-pay-framework-alignment; hiring-and-interviewing-training | Pay disclosure in job postings; limits on asking about pay history; equal pay | Statute and regulator guidance (DOL, state labour agencies) | US federal; each state (and some cities) involved; Canada: provincial |
| hiring-and-interviewing-training | What may and may not be asked in an interview; accommodation of candidates with disabilities | Regulator guidance (EEOC) | US federal; states; Canada: federal and provincial human-rights law |
| recruiting-partner-search; recruiting-partner-engagement-support | Licensing or registration of recruiting or employment agencies; Durion's liability for a partner's screening practices | Statute; regulator guidance | US states involved; Canada: provincial |
| recruiting-partner-engagement-support | Terms a partner contract needs for candidates' personal data | Statute; regulator guidance | US states with privacy statutes; Canada; background: EU, UK |
| all | Durion's own practice evidence: hiring procedures, role and pay frameworks, retention schedule, service catalog limits | Internal documents (Management Team; Records management & retention) | Not yet in any RAG |

Candidate allow-list additions (not used): state fair-employment and labour agency sites, once the states are known; Canadian federal and provincial regulators (for example the Office of the Privacy Commissioner of Canada and the Canadian Human Rights Commission).

### Cross-team conflicts

1. **Trainer on the selection stage.** `pt:journey/member-hiring` stage 5 ("Interviewing and selection of the candidate by the team") lists `bss:role/people-practice-trainer`. The bss domain map says the team makes the hiring decision and Business Support equips. Files: `ontologies/product-team/knowledge-graph/graph.yaml` (journey stages) and `ontologies/business-support/domain-models/domain-map.md` (People Enablement). I read it as "equips before the interview"; needs agreement from `pt-management`.
2. **Who the advisory rule covers.** bss domain map scope decision: "Hiring stays with Product Teams." bss People Enablement text and the operating model: "the Product Teams and the Management Team". The mgmt, bss and tech graphs each have their own hiring journey using the same screening capability. The policy says "the team that asked" and leaves it open. Touches `mgmt-team-management`, `bss-team-management`, `tech-team-management`.
3. **Who holds candidate records.** pt stage 7 lists `pt:role/membership-coordinator` beside `bss:role/candidate-screener`; the bss graph places applicant records in Candidate screening support, while the domain map says "whoever holds the record carries out the rule". Nothing says which records the team holds and which Business Support holds, or what happens when the team did not ask for screening (then Business Support holds nothing and the capability still appears on the stage). Needs `pt-management` and `bss-data-management-security`.
4. **Screening as part of the journey.** pt stage 4 is named "Sourcing and preliminary screening of candidates" as if always done; the bss domain map makes screening "at a team's request". The stage should read as optional.

### Things in the journey or graph that look wrong

- `pt:journey/member-hiring` stage 3 uses `bss:capability/role-and-pay-framework-alignment`, but no Business Support role is on that stage, and the capability is about keeping materials aligned, not about opening a vacancy.
- Stage 4 uses three People Enablement capabilities but not `bss:capability/screening-criteria-definition`, `application-intake`, `screened-shortlist-handover` or `applicant-record-keeping`, which the screening depends on (all `basis: proposal`). Stage 7 disposes of records that no stage of this journey creates.
- Stage 4 roles omit `pt:role/team-purchasing-coordinator`, though engaging a recruiting partner is a purchase by the team (`bss:journey/recruiting-partner-engagement` lists it), and omit any Legal or Procurement Advisory capability.
- Recruiting partners are optional ("if the team wants it" in bss journeys); the pt stage does not say so.
- `non-hire-record-disposal` is `basis: proposal`; the bss domain map's Candidate screening support text says nothing about records.
- The graph's `mode_reason` for `preliminary-candidate-screening` embeds a legal claim ("human review may be required by law") with no source.
- `bss:journey/member-hiring` (Business Support's own hiring) uses the same capabilities at stages 4, 5, 6 and 8; the stage numbers differ from the pt journey because it is a different journey, not an error, but worth knowing when comparing.
- No job-advert or vacancy-publication capability is placed in any domain map (gap already recorded in `bss:journey/candidate-screening-request`).
- No state model was written: no source describes named states for an applicant record, a screening request or a partner engagement. If one is wanted, the applicant record (received, screened, handed back, retained, on hold, disposed) is the obvious candidate, but that would be a proposal, not a recorded lifecycle.
