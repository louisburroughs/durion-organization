---
id: tech:domain-model/review/member-hiring
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a Technical Team member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/member-hiring` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`, `tech-team-management-1`, `tech-team-management-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | What counts as enough experienced mentors for the people in development, and where is it set (the team by consensus, the Talent pathway steward, or the Management Team as part of the operating model's safeguard)? No source sets a measure, or says who counts as an experienced mentor or as a person in development. | The specification's outcome: every scenario assumes a measure exists, and until one does the capability can only stop on tech.undecided.mentor-sufficiency-not-defined. It may also change the candidate mode (deterministic rests on 'a set threshold') and add a capability or owner for setting the measure. |
| `tech-talent-development-1` | Is a mentor shortfall raised automatically, as the candidate mode says, or does the Talent pathway steward confirm it before it reaches Membership & hiring? | The specification's outcome (a confirmation scenario) and the tool design (an approval on record-mentor-shortfall would not fit a deterministic mode). |
| `tech-team-management-1` | Until Governance's conflict-of-interest rule is recorded, does a declared interest stop the selection (as the common contracts say: mgmt.undecided.personal-stake-in-decision, stop and raise the question) or does the member stand aside and the remaining members select (as the graph description of the Technical Team's capability and its candidate journey say)? | The specification's outcome: scenario 'A member stands aside where the rule requires it' and guarantee 3 of the conduct contract; and whether the common consensus and member-selection specifications gain a scenario for a personal stake. |
| `tech-team-management-1` | Is declaring interests a step of every team's selection stage (the Management Team adds decision-conflict-handling at the same stage; the Product Team and Business Support add nothing), and should it then be a slot of the common shape rather than a per-team addition? | The journey's stages: stage 6 of mgmt:journey/common-member-hiring and the deviations of tech:journey/member-hiring. |
| `tech-team-management-1` | When a selection cannot be completed because members have stood aside, does it take the route of a failed hiring consensus (Business Support's consensus facilitation, then escalation; decision of 5 December 2026)? | The specification's outcome for the conduct capability and for Member selection (common). |
| `tech-team-management-2` | tech:journey/staffing-plan-review, which hands to the hiring journey, has a stage 'Team agreement of the staffing plan' before any budget check of a hire. Is agreeing a staffing plan a consensus on the need of the kind the decision of 5 December 2026 excluded before the budget check? | The stages of tech:journey/staffing-plan-review, and whether the slot's guarantee that a stated need is not a consensus decision of its own holds for the Technical Team's filler (specification outcome of common-need-identification as bound here). |
| `tech-team-management-2` | Does a role holder (proposed: the TMLU steward) approve each cover arrangement and each cover gap, in addition to the covering member's own agreement? It rests on the graph's candidate mode only. | The specification's outcomes for tech:capability/responsibility-cover-planning (scenarios 1 and 3) and the approval blocks of its tool design. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth | tech:subdomain/membership-hiring | A raised mentor shortfall, as input to the staffing need (graph: 'action on mentor shortfalls'; journey maps). The Technical context map records no link from any Team Management subdomain inside the team. |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | mgmt:subdomain/employment-separation | A conduct complaint arising in a matter the team is deciding (graph relation 'intake of conduct complaints'; tech:journey/conflict-of-interest-declaration stage 3, mgmt:capability/complaint-intake) |
| `tech-team-management-1` | bss:subdomain/pricing-budgeting-expense-advisory | tech:subdomain/team-budget-profit-share-allocation | Budget advice on the team's request at stage 2 (graph relation 'advice on budgets and expenses'; bss:capability/budget-planning-advice in the shape) |
| `tech-team-management-1` | bss:subdomain/candidate-screening-support | tech:subdomain/membership-hiring | Preliminary candidate screening and the screened shortlist for the team's selection (graph relation of tech:capability/member-selection; stages 4 and 5 of the journey) |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | tech:subdomain/membership-hiring | Who has stood aside from a selection (same domain, so a shared model is allowed; listed only because no source says where the record is held) |
| `tech-team-management-2` | mgmt:subdomain/payroll-benefits | tech:subdomain/responsibilities-tmlus | Notice that a Technical Team member is, or is expected to be, on long absence (never the reason); graph relation 'administration of the absent member's leave', tech:journey/long-absence-cover stage 1 |
| `tech-team-management-2` | tech:subdomain/responsibilities-tmlus | mgmt:subdomain/workplace-technology-support | Critical accounts held by one person or the team alone, for break-glass access custody; graph relation, tech:journey/single-holder-cover-review stage 3 |
| `tech-team-management-2` | mgmt:subdomain/talent-acquisition | tech:subdomain/membership-hiring | People strategy and workforce planning into Staffing needs planning, and the hiring procedures and role and pay frameworks into Vacancy definition; graph relation and journey stage 3 only |
| `tech-team-management-2` | tech:domain/talent-development | tech:subdomain/membership-hiring | Statement of mentor capacity and capability needs into Staffing needs planning (crosses from the Talent Development domain to Team Management; the context map says the Team Management subdomains have no recorded links inside the team) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Which rules apply to records a team keeps about its own members' mentoring load, availability and development status (employee personal data held by a team rather than by Human Resources), and how long they may be kept. | US federal, then the US states involved (not listed); Canada federal and provincial | Regulator guidance on employee personal information and workplace privacy; Business Support's retention schedule once it exists |
| `tech-team-management-1` | Whether any law bears on a member's interest in a candidate in a hiring decision (for example a relative of a member as a candidate), and on recording such declarations. | US federal first, then the states involved (not listed); Canada federal and provincial | Regulator guidance on hiring and conflicts of interest in private employment; none is in the RAG |
| `tech-team-management-1` | The text of Durion's code of conduct and conflict-of-interest rule (set in Governance); nothing in the RAG or a catalog holds it. | Durion internal (Delaware entity) | Governance document, once it exists, added to the Management RAG |
| `tech-team-management-2` | Leave law that bears on a long absence, and what an employer may tell a member's team about the absence (no reason or medical detail is taken in by the capability; no law is stated). | US federal first, then the states involved (not listed); Canada federal and provincial | Regulator guidance on job-protected leave and on confidentiality of employee medical information |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | Common contracts (mgmt:catalog/contract/common-consensus-decision-making and common-member-selection) treat a member's personal stake as undecided and stop (mgmt.undecided.personal-stake-in-decision); the Technical graph's capability description and tech:journey/conflict-of-interest-declaration say the member declares and stands aside and the decision is completed without them. The Technical files keep both: standing aside 'where the rule requires it', and the mgmt code where the rule is silent. Needs agreement from mgmt-strategy-governance. |
| `tech-team-management-1` | The Management Team's hiring journey adds decision-conflict-handling at the selection stage and the Technical Team's adds conduct-and-conflict-of-interest-application; the Product Team and Business Support add nothing there, although both context maps give every team the same rule from Governance. Would change the common shape's stage 6 if resolved. |
| `tech-team-management-2` | No cross-team contradiction met. Inside the Technical Team: tech:journey/staffing-plan-review stage 3 ('Team agreement of the staffing plan') against the decision of 5 December 2026 that the need is not agreed by a consensus of its own before the budget check; put to the steward, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | The safeguard 'enough experienced mentors' is called proposed in the operating model and repeated in the Technical domain map; it has no catalog policy. Whether it becomes one, and of which rule kind, is undecided. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | When the comparison is made (on change, on a schedule, on request) and when a noted fact is out of date. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What withdraws or closes a raised shortfall (a hire, a member prepared to mentor, fewer people in development), and which role does it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The capability is used by five other journeys (mentor-capacity, staffing-plan-review, graduate-and-developing-employee-placement, mentor-development, advancement-and-transfer-reporting); the contract covers the hiring journey only. What a shortfall means for a placement by the Management Team depends on the placement journey's undecided gap (selection or placement). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether the Membership coordinator may read the result of the comparison directly (placement journey, stage 2) or only receives a raised shortfall. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Who holds the Talent pathway steward and Mentor roles (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | No review by Data Management & Security of the personal-data flags on mentor load, availability and development status. | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | No catalog entry (policy) states the decision that Governance sets the code of conduct and the conflict-of-interest rule and every team applies them; it belongs in the Management catalog, so none was written. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | No cross-domain contract exists for the context-map row 'Code of conduct and conflict-of-interest rule' (Governance out to the Technical Team); Governance owns what is exposed, so it is the Management Team's to write. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The graph has no role for 'a member of the team', so the member who declares cannot be named as a caller or as a from/to; operations use 'open' and name only the Consensus facilitator. Also: who facilitates when the facilitator has the interest. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether conduct-and-conflict-of-interest-application precedes consensus-decision-making (tech:journey/team-consensus-decision has declaration at stage 2 before deliberation at stage 3); not reported as an edge because consensus is also used at stage 3 of the hiring journey. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where declarations and standings-aside are recorded, who may see them and how long they are kept; Team decision record keeping has no catalog entry and no context-map row carries Business Support's retention rules to Consensus decisions & escalation. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The three binding entries have no specification of their own (addendum, point 2); validate_catalog.py checks that a capability entry has its specification, so the check may need to accept the slot's specification for a filler. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The membership role contributes to the slot's budget check and consensus, but the Technical graph has no contributing-role edge from tech:role/membership-coordinator to operating-budget-planning or consensus-decision-making (only the journey stages name it). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How the Technical Team's funding becomes an operating budget is not recorded (common operating-budget-planning, difference 7). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The consensus method (for example consent-based) is not decided for the Technical Team (gap in tech:journey/team-consensus-decision stage 3); what is reserved from the team's own decisions is not in its domain map. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Member selection is human-only in the Technical graph; the common contract carries no guarantee that no AI agent selects, ranks or rejects a candidate (Business Support's version does), so nothing in a catalog states it for this team. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether an AI agent may remind members of the conflict-of-interest rule before a decision, given the human-only mode. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Whether the decisions on key-person dependency (each team manages its own) and on a member's long absence (split between Payroll & benefits and the member's own team) should be written as catalog policies, and in which team's catalog; both are recorded for every team. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-2` | What counts as a long absence; how notice of a leave reaches the team without personal or medical detail; what happens when the member asked to cover does not agree and nobody else can; what makes a cover gap one that needs a new member. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Where the view of tool and sandbox access held by one member comes from, and who gives the covering member the access: no graph relation names a source. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Stage 1 of tech:journey/member-hiring uses Responsibility cover planning but does not list its accountable role, the TMLU steward, among the stage's roles. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Staffing needs planning's graph description (skills and number of members for the whole team, including mentors) is wider than the slot (one need for a new member), and it is used by nine other journeys the slot's files were not written for. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | The Team budget steward is a contributing role of Staffing needs planning ('Budget limits on the size of the team'); the slot has no budget role at stage 1 and the budget check is at stage 2. Not a confirmation; whether the contribution stays is open. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Vacancy definition's mode mirrors Business Support's filler; nothing in the Technical Team's maps supports or contradicts it. Whether the role description is approved by the Membership coordinator or by the team is the slot's open question. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-2` | record-cover-gap carries its approval in its own block with no separate approve- operation; whether a propose and approve pair is wanted for a cover gap is for the method. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-2` | Role questions: who holds the TMLU steward and Membership coordinator roles. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
