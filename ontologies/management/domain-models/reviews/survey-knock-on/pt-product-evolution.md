---
id: mgmt:domain-model/review/survey-knock-on/pt-product-evolution
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Product Evolution (Product Team)

Decisions carried: `ontologies/product-team/domain-models/decisions-steward-survey.md`, Product Evolution 1 to 20 (written "PE n" below). Paths are under `ontologies/product-team/`; "four files" means the capability entry (`knowledge-catalog/capabilities/`), specification (`knowledge-catalog/specifications/`), contract (`knowledge-catalog/contracts/`) and tool design (`tools/operations/`) of the capability named. All stay `status: draft`. New error codes are written in contracts as plain text ("Proposed code ... not yet in errors.md") and kept out of the tool designs until errors.md defines them.

Not carried, as confirm-only or other domains' work: PE 4 (Technical advice to Standards), PE 17 (no capability of this domain holds those records), PE 20 (billing, well-being, vendor checks). PE 9 is carried only where New product & ontology proposals takes evidence in.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| PE 10, 12, 13 | product-retirement-execution (four files) | Plan held here, switch-off ordered here and carried out by Production infrastructure operation (DevOps), Work planning only schedules; no contract ended without its signed notice; data waits only for approved data rules; harvest before records disposal and switch-off. New inputs, output "order to switch off", precondition 5, guarantees 7 to 9, 4 new scenarios, 2 proposed codes, related edges revised |
| PE 1, 5, 10, 11 | innovation-sharing (four files) | Innovation liaison passes an innovation on without consensus; hand-over ends Local innovation's part and outcome and credit come back from the Technical Team; retirement harvest comes first and covers reusable knowledge, harvested ontology to the Shared semantic model registry; who speaks for a depleted team. 3 scenarios added, 1 replaced; guarantees 4 and 5; undecided harvest-scope code removed |
| PE 10 | innovation-capture (entry, specification, contract) | Retirement as a trigger: capture gathers innovations and reusable knowledge for the harvest; 1 scenario, guarantee 5 |
| PE 6 | local-innovation-trials (four files) | Trials funded from the R&D share once a profit share exists, else from the operating budget; 2 scenarios, precondition 4, guarantee 4; proposed code replaces the undecided funding code |
| PE 1, 7 | new-product-idea-referral (four files) | Referral ends at take-up or a reasoned decline; customer-need and scope-review ideas go straight to New product & ontology proposals; 3 scenarios; 2 proposed codes; approve operation no longer open |
| PE 1, 7, 8, 9 | opportunity-assessment (four files) | Assessment starts on an idea taken up (or from a customer need or scope review); evidence of customer needs required, market study used where it exists; 3 scenarios, precondition 3, guarantee 5, 1 proposed code; approve operation no longer open |
| PE 1, 2, 7 | proposed-ontology-drafting (four files) | Outline drafted in Strategic domain modeling and kept as a draft with the proposing team; 1 scenario, guarantees 6 and 7; approve operation no longer open |
| PE 2 | contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md | Source added; open questions 1 and 3 settled |
| PE 3, 18 | roadmap-item-handoff (four files) | Item handed on only with a measurable intended result; imposed change handed on with its binding date; 2 scenarios, precondition 4, guarantees 6 and 7, 1 proposed code |
| PE 18 | improvement-outcome-review (four files) | Review against the measurable intended result; kaizen walk not reviewed here; 1 scenario, precondition 4, guarantee 6, 1 proposed code |
| PE 3 | roadmap-prioritization (four files) | Imposed change re-prioritized only on Product engineering's assessment; 1 scenario, precondition 3, guarantee 6, 1 proposed code |
| PE 1, 16 | scope-change-initiation (four files) | Roadmap steward starts a scope change without waiting for consensus; 1 scenario, guarantees 6 and 7; approve operation no longer open |
| PE 1, 14 | product-continuity-planning (four files) | Consensus only at the periodic review, steward updates between; transfer plan held in the continuity plan; 1 scenario, guarantees 2 and 7 revised |
| PE 11, 14, 15 | product-handover (four files) | Four conditions for confirming a transfer's handover; on-call and access overlap, Identity & access management grants and revokes; whole catalog history with holds; who speaks for a depleted team. 3 scenarios, guarantees 7 to 9, 2 proposed codes; `pt.undecided.team-side-without-members` removed from contract and operations |
| PE 11 | key-dependency-tracking (four files) | Remaining members, else the Product portfolio management rebuild role, speak for the team; 1 scenario, guarantee 7; `pt.undecided.team-side-without-members` removed from contract and operations |
| PE 19 | product-results-reporting (entry, contract, tool design) | Product P&L input now from Team budget & P&L as an agreed message (`from: pt:subdomain/team-budget-pl`); open question 3 partly settled |
| PE 19 | product-health-assessment (entry, contract, tool design) | Account health (aggregated, no personal data) and P&L reach it through Product roadmap & improvement; open question 3 partly settled |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| PE 10 | Product Team | `pt:journey/product-retirement`: move the harvest stage before "Keeping or disposal of records" and the switch-off; add `pt:capability/innovation-capture` to the harvest stage (applied) |
| PE 10 | Product Team | Remove `product-retirement-execution precedes innovation-sharing`; add `innovation-capture precedes innovation-sharing`, `innovation-sharing precedes pt:capability/production-infrastructure-operation` and `innovation-sharing precedes bss:capability/records-disposal` (applied) |
| PE 10 | Technical | Harvested ontology to `tech:capability/semantic-model-registration` (a `uses` stage in the retirement journey or a typed edge) (not applied: names no journey or edge (the retirement journey is not identified and the choice between a `uses` stage and a typed edge is left open)) (not applied: names no journey or edge (the retirement journey is not identified and the choice between a `uses` stage and a typed edge is left open)) |
| PE 13 | Product Team | Add `product-retirement-execution triggers pt:capability/production-infrastructure-operation` (applied) |
| PE 12 | Business Support | Replace `bss:capability/contract-ending-and-transfer-support precedes pt:capability/product-retirement-execution` by `product-retirement-execution requires contract-ending-and-transfer-support` (applied: business-support: the `precedes` edge is removed; the new `requires` edge sits in the product-team graph) |
| PE 7 | Product Team | `opportunity-assessment requires new-product-idea-referral` and `proposed-ontology-drafting requires new-product-idea-referral` become `new-product-idea-referral precedes` each (applied) |
| PE 2 | Product Team | Add `proposed-ontology-drafting requires pt:capability/strategic-domain-modeling` (applied) |
| PE 18 | Product Team | Add `improvement-outcome-review requires roadmap-item-handoff`; update gap on stage 1 of the improvement-outcome-review journey (intended result settled) (applied) |
| PE 3 | Product Team | Remove `change-impact-tracing precedes roadmap-prioritization`; stage 2 of `pt:journey/external-change-into-roadmap` to use a Product engineering assessment capability (not yet named) (applied: the edge removed; the Product engineering assessment capability is not named, so stage 2 is unchanged) |
| PE 14, 15 | Product Team | `product-handover requires product-continuity-planning` (replaces `parallel_with`), `requires catalog-version-history`, `requires on-call-and-operating-procedures`, `requires bss:capability/access-provisioning`; `bss:capability/access-revocation parallel_with product-handover`; remove product-handover from stage 1 of `pt:journey/product-transfer`; add the Business Support access capabilities to its stage 3 (applied) |
| PE 6 | Product Team | Clear the funding gap on stage 2 of `pt:journey/local-innovation-sharing` (applied) |
| PE 5 | Product Team | `pt:journey/local-innovation-sharing` ends at the hand-over to `tech:journey/innovation-generalization-and-validation`; revise its last stage (not applied: names no exact change (which stages to remove or reword)) |
| PE 5 | Technical | Gap on the report-back stage of `tech:journey/innovation-generalization-and-validation`: outcome and credit reported to Local innovation (not applied: names no capability for the report-back stage; the stage already carries its gap) (not applied: names no capability for the report-back stage; the stage already carries its gap) |
| PE 11 | Product Team | Clear the gap on stage 3 of `pt:journey/product-cover-handover` (who hands over) (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| PE 12 | Product Team | pt.not-ready.contract-ending-notice-not-signed | A contract is to be ended in a retirement without its signed notice (applied) |
| PE 10 | Product Team | pt.not-ready.retirement-harvest-not-done | Switch-off or disposal is ordered before the harvest is done (applied) |
| PE 6 | Product Team | pt.not-ready.innovation-trial-not-funded | A trial has no funding from the R&D share or operating budget; retires pt.undecided.innovation-trial-funding-source (also used by Finance's r-d-fund-allocation) (applied) |
| PE 7 | Product Team | pt.not-permitted.new-product-idea-not-from-innovation | A referral is asked for an idea that did not come from Local innovation; retires pt.undecided.new-product-idea-origin-undefined (applied) |
| PE 7 | Product Team | pt.declined.new-product-idea-declined-with-reasons | New product & ontology proposals declines a referred idea, with reasons (applied) |
| PE 9 | Product Team | pt.not-ready.opportunity-customer-evidence-missing | An assessment has no evidence of customer needs; pt.not-ready.new-product-idea-not-referred is replaced by the existing pt.not-ready.new-product-idea-not-taken-up (update its "Raised by") (applied) |
| PE 3 | Product Team | pt.declined.declared-mandatory-change-not-a-roadmap-item | A declared mandatory change is not handed on as an ordinary roadmap item (applied) |
| PE 18 | Product Team | pt.not-permitted.kaizen-walk-not-reviewed-here | A kaizen walk is brought to Improvement outcome review (applied) |
| PE 3 | Product Team | pt.not-ready.imposed-change-not-assessed | An imposed change is re-prioritized without Product engineering's assessment (applied) |
| PE 14 | Product Team | pt.not-ready.transfer-handover-conditions-not-met | A transfer's handover is to be confirmed and one of the four conditions is missing (applied) |
| PE 15 | Product Team | pt.not-permitted.handover-grants-no-access | The handover is asked to grant or revoke access itself (applied) |
| PE 10 | Product Team | Retire pt.undecided.retirement-harvest-scope-undefined | No longer raised by innovation-sharing (applied) |
| PE 11 | Product Team | Update "Raised by" of pt.undecided.team-side-without-members | No longer raised by product-handover or key-dependency-tracking (applied) |
| SG13 (Management; pass 2) | Product Team | pt.not-ready.venture-ip-assignment-not-executed | A venture hand-over is asked for while an assignment of IP from outside Durion that the venture needs is not executed (raised by authorized-venture-handover) (applied) |
| E&I 14 (Technical; pass 2) | Product Team | pt.not-permitted.local-innovation-trial-outside-sandbox | A trial is to run outside the Product Team's own sandbox, or to use customer data Business Support's privacy rules do not allow; retires pt.undecided.local-innovation-trial-environment-undefined (no other user) (applied) |
| Finance 6 (pass 2) | Product Team | Retire pt.undecided.roadmap-handover-to-budget-not-agreed | No longer raised by roadmap-prioritization (its only user) (applied) |
| Management 7 (pass 2) | Product Team | Update "Raised by" of pt.undecided.decision-revisiting | No longer raised by roadmap-prioritization (now `pt.not-ready.roadmap-order-not-agreed`) (applied) |
| Finance 9 (pass 2) | Product Team | Update "Raised by" of pt.undecided.funding-request-route-not-defined | No longer raised by product-results-reporting or the product-results cross-domain contract; retire if no other file uses it (pt-finance's notes list it) (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| PE 3 | Product engineering | Product roadmap & improvement | Assessment of an imposed change | Inside the Product Team, between domains (applied) |
| PE 5 | Technical generalization & validation (Technical Team) | Local innovation | Outcome and credit of a shared innovation | Into the Product Team (applied: technical) (applied: product-team) |
| PE 10 | Local innovation | Shared semantic model registry (Technical Team) | Harvested ontology of a retired product | Out to the Technical Team (applied: technical) (applied: product-team) |
| PE 13 | Product succession & continuity | DevOps | Order to switch off a retired product | Inside the Product Team, between domains (applied) |
| PE 12 | Contract support (Business Support, Legal) | Product succession & continuity | Signed contract-ending notices | Into the Product Team (service) (applied: product-team) (applied: business-support) |
| PE 12 | Records management / Data management & security (Business Support) | Product succession & continuity | Approved data rules for a retirement | Into the Product Team (published constraint) (applied: product-team) (applied: business-support) |
| PE 9 | Customer feedback & discovery | New product & ontology proposals | Evidence of customer needs | Inside the Product Team, between domains (applied) |
| PE 9 | Marketing | New product & ontology proposals | Market study, where one exists | Inside the Product Team, between domains (applied) |
| PE 6 | Profit participation allocation (or Team budget & P&L) | Local innovation | Trial funding (existing row "R&D fund" ends in Product roadmap & improvement) | Inside the Product Team, between domains (not applied: names two possible source subdomains (Profit participation allocation or Team budget & P&L)) |
| PE 15 | Identity & access management (Business Support) | Product succession & continuity | Receivers' access granted, handing-over team's revoked | Into the Product Team (service) (applied: product-team) (applied: business-support) |
| PE 14, 15 | Catalog stewardship & change control | Product succession & continuity | Complete version history with holds | Inside the Product Team, between domains (applied) |
| PE 14 | SRE | Product succession & continuity | Approved runbooks, on-call | Inside the Product Team, between domains (applied) |
| PE 19 | Team budget & P&L | Product roadmap & improvement | The team's P&L | Inside the Product Team, between domains (applied) |
| PE 19 | Customer success & accounts | Product roadmap & improvement | Account health, aggregated, without personal data | Inside the Product Team, between domains (applied) |
| PE 2 | New product & ontology proposals | Strategic domain modeling | Outline of a proposed ontology (check against existing row "proposed ontology") | Inside the Product Team, between domains (applied, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| PE 6 | Product Team | Any open question on how local innovation trials are funded is closed (applied: no such open question is listed in the domain map; nothing to close) |
| PE 1 | Product Team | Text implying every roadmap, continuity or innovation step needs consensus now states an old position: consensus at the periodic review and to submit a venture; steward and liaison act alone otherwise (applied: the domain map has no text that says every step needs consensus; nothing to correct) |
| PE 2, 7 | Product Team | Where a proposed ontology is drafted and who may refer an idea: closed (applied: no such open question is listed in the domain map; nothing to close) |
| PE 11, 14 | Product Team | Who speaks for a depleted team; what transfer readiness means: closed (applied: no such open question is listed in the domain map; nothing to close) |
| PE 13 | Product Team | Where the retirement plan and switch-off sit: closed (applied: no such open question is listed in the domain map; nothing to close) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| PE 3 | pt-product-development | Product engineering capabilities | A capability that assesses an imposed change for the roadmap |
| PE 13 | pt-product-development | production-infrastructure-operation (four files) | Carries out the switch-off ordered by Product retirement execution |
| PE 20 | pt-product-development | billing integration operation | Billing with the one standard service, revenue collected centrally |
| PE 2 | pt-product-ontology | strategic-domain-modeling | Drafts the outline of a proposed ontology, kept as a draft with the proposing team (applied) |
| PE 3, 16 | pt-product-ontology | change-impact-tracing, approved-knowledge-publishing | Tracing may inform approval; version recorded at approval; in force from release (applied) |
| PE 15 | pt-product-ontology | catalog-version-history | Whole history with holds passes on a transfer (applied) |
| PE 6 | pt-finance | r-d-fund-allocation | Funding rule; retire pt.undecided.innovation-trial-funding-source |
| PE 9 | pt-customer-experience | customer-discovery-research | Evidence of customer needs to New product & ontology proposals |
| PE 19 | pt-customer-experience | customer success capabilities | Account health aggregated without personal data; feedback outcomes to customers |
| PE 9 | pt-go-to-market | market-and-competitor-analysis | Market study used where it exists, not a condition |
| PE 13 | pt-management | work-planning | Schedules retirement steps only (applied) |
| PE 3 | pt-management | mandatory-change-planning | Binding date carried with an imposed change (applied) |
| PE 5, 10 | tech-experimentation-innovation | innovation generalization journey, semantic-model-registration | Report outcome and credit back; receive harvested ontology |
| PE 4, 11, 17 | mgmt-strategy-governance | Product portfolio management, Standards | Rebuild role speaks for an empty team; Technical advice reach; record keeping |
| PE 18 | bss-coaching-advice | kaizen capabilities | Kaizen walks reviewed there, not in Improvement outcome review |
| PE 15 | bss-data-management-security | access-provisioning, access-revocation | Grant and revoke on a transfer with an overlap |
| PE 12 | bss-legal | contract-ending-and-transfer-support (Legal 12) | Signed notices before a contract ends; hold counts as complete |
| PE 20, 17 | mgmt-human-resources, bss-procurement-advisory | well-being support, vendor checks | Their own decisions on sourcing (not applied by bss-procurement-advisory: the row names no exact change; vendor checks are carried by Data Management & Security 12, People Enablement 10 and Shared Operations 6) (not applied by mgmt-human-resources: names no exact change; well-being sourcing was carried by Human Resources 18 in pass 1, and PE 17's "people's assessments in the Management Team's employee record" conflicts with Human Resources 9 and Talent Development 5) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| PE 4, 17, 20 | No capability of this domain holds the matter; left to the owning agents |
| PE 11 | Applied to handover, key dependencies and harvest; not to Product continuity planning, since the decision names assessing, handing over and harvests, not planning (its `pt.undecided.team-side-without-members` row stays) |
| PE 14 | Who confirms the receivers are ready (Continuity steward or Portfolio steward) is not decided |
| PE 15 | Length of the on-call and access overlap is not decided |
| PE 18 | The form of a measurable intended result is not defined |
| PE 3 | The Product engineering capability that assesses an imposed change is not named |
| PE 12 | Business Support's Legal 12 (hold counts as complete; Product portfolio management confirms completion) overlaps retirement execution and is left to bss-legal's pass |
| PE 19 | Context-map rows not written (Pass 1 does not touch context maps); inputs point to subdomains pending the rows |
| All | New error codes are plain text in contracts; tool designs will need them once errors.md defines them. Validators could not be run in this pass (no shell available to this agent) |

## Pass 2: rows from other domains

Paths are under `ontologies/product-team/knowledge-catalog/` and `ontologies/product-team/tools/operations/`. All files stay `status: draft`. Validators could not be run (no shell available to this agent); precondition and guarantee numbers and error codes were checked by hand.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| mgmt-finance-investor-relations | Finance & Investor Relations 8 | product-retirement-execution (entry, specification, contract, tool design) | Vendors ended here; final invoices to Payables, paying cards to Company card administration with the vendors each pays. Guarantee 11, 1 scenario, 2 outputs, a proposed `precedes` to `mgmt:capability/company-card-administration` |
| pt-customer-experience | Customer Experience 9 | product-retirement-execution (same four files) | One off-boarding case per customer in Customer success & accounts, closure called for and approved per customer. Guarantee 10, 1 scenario, 1 output, a proposed `triggers` to `pt:capability/customer-off-boarding` |
| mgmt-strategy-governance | Strategy & Governance 13 | authorized-venture-handover (four files) | Hand-over waits for the executed assignment of IP from outside Durion: input, precondition 4, guarantee 6, 1 scenario, proposed code; related edge to `mgmt:capability/ip-ownership-and-assignment-approval` turned to `requires`; open question 6 partly settled |
| pt-finance | Finance 9 | product-results-reporting (four files); contracts/product-roadmap-improvement-to-product-portfolio-management-product-results.md | Leaves the budget-revision funding stage; extra funding is a separate request to Product portfolio management. Guarantee 5, 1 scenario; funding-request input, output and `pt.undecided.funding-request-route-not-defined` removed from both contracts and two operations; budget-revision related edges withdrawn; open questions settled |
| pt-finance | Finance 6 | roadmap-prioritization (four files) | Agreed roadmap goes to Revenue and cost forecasting (output to `pt:subdomain/team-budget-pl`), guarantee 7, 1 scenario; `pt.undecided.roadmap-handover-to-budget-not-agreed` removed; related edge to revenue-and-cost-forecasting turned to `precedes` |
| pt-management | Management 7 | roadmap-prioritization (four files) | Reopened only by consensus: guarantee 8, 1 scenario; `pt.undecided.decision-revisiting` replaced by `pt.not-ready.roadmap-order-not-agreed` |
| pt-management | Management 6 | contracts/new-venture-proposal.md | Related edge `new-venture-proposal requires pt:capability/consensus-decision-making` added (precondition 2 already required it) |
| pt-product-development | Product Development 11 | product-continuity-planning (entry, contract, tool design) | Input: vendor services the product depends on and vendor failure notice, from Reliability monitoring (SRE). What the plan does with a failure notice is not stated, so no guarantee or scenario. The row named no capability; Product continuity planning is the subdomain's capability that already takes vendor dependencies |
| pt-product-ontology | Product Ontology 13 | scope-change-initiation (four files) | A rule needing remodeling from Catalog stewardship & change control taken in as a candidate scope change: input, precondition 1 widened, guarantee 8, 1 scenario, proposed `triggers` from catalog-error-correction and rule-correctness-review |
| tech-experimentation-innovation | Experimentation & Innovation 14 | local-innovation-trials (four files) | Trial optional, in the team's own sandbox, customer data only as Business Support's privacy rules allow; precondition 5, guarantees 5 and 6, 2 scenarios, privacy-rules input, proposed code replacing `pt.undecided.local-innovation-trial-environment-undefined`; open questions 1 and 5 settled |
| tech-experimentation-innovation | Experimentation & Innovation 2, 14 | innovation-sharing (four files); contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md | Write-up carries the trial result when there is one; adoption report received on the "innovations discovered locally" link and attached to the record. Guarantees 6 and 7, 2 scenarios, 2 inputs, proposed `triggers` from `tech:capability/innovation-adoption-register`. No operation records the adoption report (adding one needs permissions reassembled) |
| tech-talent-development | Talent Development other 19 | proposed-ontology-drafting | No change: new-idea domain models kept in the team's product ontology repository is already stated (Product Evolution 2). Help content and usability material belong to other owners |

Graph changes these imply (for the Product Team and Management knowledge stewards; written after stage A's graph rows were gathered, so listed here for the README):

| Decision | Team graph | Change |
| --- | --- | --- |
| Customer Experience 9 | Product Team | Add `pt:capability/product-retirement-execution triggers pt:capability/customer-off-boarding` (also in pt-customer-experience's notes) (applied) |
| Finance & Investor Relations 8 | Product Team / Management | Add `pt:capability/product-retirement-execution precedes mgmt:capability/company-card-administration` (applied) |
| Strategy & Governance 13 | Product Team | Replace any `authorized-venture-handover precedes mgmt:capability/ip-ownership-and-assignment-approval` by `pt:capability/authorized-venture-handover requires mgmt:capability/ip-ownership-and-assignment-approval` (applied) |
| Finance 9 | Product Team | Remove the six typed edges of product-results-reporting in `pt:journey/budget-revision` (from operating-budget-planning, consensus-decision-making, trade-off-reporting; to mgmt capital-allocation, mgmt team-spending-decisions, team-decision-record) (stage use already in pt-finance's notes) (applied) |
| Finance 6 | Product Team | Replace `roadmap-prioritization parallel_with revenue-and-cost-forecasting` by `roadmap-prioritization precedes revenue-and-cost-forecasting` (applied) |
| Management 6 | Product Team | Add `pt:capability/new-venture-proposal requires pt:capability/consensus-decision-making` (applied) |
| Product Ontology 13 | Product Team | Add `pt:capability/catalog-error-correction triggers pt:capability/scope-change-initiation` and `pt:capability/rule-correctness-review triggers pt:capability/scope-change-initiation` (applied) |
| Experimentation & Innovation 2 | Technical / Product Team | Add `tech:capability/innovation-adoption-register triggers pt:capability/innovation-sharing` (applied: technical graph: the edge starts at a Technical node) |
