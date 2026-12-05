---
id: mgmt:domain-model/review/product-team-rebuild
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Rebuilding a Product Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-team-rebuild` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `pt-management-1`, `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | What happens when the member and the team do not reach agreement in a TMLU negotiation, in particular a first TMLU in a rebuilt team: conflict coaching, consensus facilitation, back to Product portfolio management, or nothing recorded? | The specification's outcome (no scenario covers it today; code bss.undecided.tmlu-negotiation-without-agreement) and possibly stage 5 of mgmt:journey/product-team-rebuild, which has no exit for it. |
| `bss-coaching-mediation-1` | In a rebuilt team, are the team's needs identified before commitments are negotiated (bss:capability/tmlu-needs-identification is not in stage 5), and who is 'the team' on the other side of each negotiation when nearly every member is new and was chosen in Product portfolio management? | Stage 5 of mgmt:journey/product-team-rebuild (a capability added to the stage, or a stage before it) and the first scenario's Given. |
| `bss-coaching-mediation-1` | May TMLU facilitation keep any note of a facilitated negotiation, and if so what, given that engagement and case notes stay inside each subdomain and Business Support holds no TMLU record? | The specification's outcome for 'Business Support holds no TMLU record' and what the record and propose operations may store. |
| `pt-management-1` | How does a negotiated TMLU become the member's TMLU: by a consensus decision of the whole team (pt:journey/tmlu-agreement stage 3, candidate) or by agreement between the member and the colleagues affected (operating model, 'acceptance procedures to be ratified')? | A specification outcome (no scenario states agreement) and the stages of mgmt:journey/product-team-rebuild and pt:journey/team-rebuild, which have no stage for Consensus decision-making or TMLU record keeping after the negotiation. |
| `pt-management-1` | In a rebuilt team where most or all members are new, who holds the team's side of each negotiation, and does the Portfolio steward take any part until membership returns to the team? | A specification outcome (the scenario for a rebuilt team) and possibly a contributing role on stage 5 of mgmt:journey/product-team-rebuild. |
| `pt-management-1` | Must the rebuilt team's TMLUs be agreed before hiring returns to the team (stage 5 as a condition of stage 6)? | The typed edge between TMLU negotiation and Member selection and hiring (precedes or requires) and the gap on stage 6. |
| `pt-product-evolution-1` | In a rebuild, is the passing of product knowledge to the new members a case of Product handover (remaining members hand over to formed members), or is it all New member onboarding? The graph's description of Product handover names only a decided transfer and cover; mgmt:journey/product-team-rebuild uses both capabilities at stage 4. | Stage 4 of mgmt:journey/product-team-rebuild (one capability or two) and the last scenario of the product-handover specification, which rests on the candidate journey alone. |
| `pt-product-evolution-1` | Who does the team's side (assessing what remains at stage 1, handing over at stage 4) when the team has lost most of its people and nobody holds the Continuity steward role: the remaining members, the Portfolio steward, or the people arranged as cover? | The owner acting for pt:capability/key-dependency-tracking and pt:capability/product-handover in stages 1 and 4 of mgmt:journey/product-team-rebuild, and the outcome of both specifications (no scenario states it today). |
| `pt-product-evolution-1` | What is the Portfolio steward given at stage 1 as 'what remains': the team's agreed key dependency findings as they stand (naming remaining members), a fresh assessment, or a summary that names nobody; and does it need a context-map row from Product succession & continuity to Product portfolio management? | The outcome of the key-dependency-tracking specification (no rebuild scenario is written) and whether stage 1 of the journey uses Key dependency tracking or a capability of its own. |
| `pt-product-evolution-1` | Is the Continuity steward's agreement enough for a key dependency finding and its remedy to stand, or must the team agree them by consensus (pt:journey/product-health-and-continuity-review, stage 5)? | The outcome of scenarios 1 and 2 of the key-dependency-tracking specification and the approver in its tool design. |
| `pt-product-evolution-1` | Who confirms that the receivers of a product are ready (the Continuity steward, the Portfolio steward or the receivers themselves), and on what showing? | The outcome of scenario 1 of the product-handover specification and precondition 3 of its contract. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | tech:subdomain/responsibilities-tmlus | bss:subdomain/tmlu-facilitation | A request for facilitation of a TMLU negotiation, and the facilitation back (the graph has tech:journey/first-tmlu-agreement and tech:journey/new-hire-onboarding-and-assessment using the capability; the Technical Team table of the context map has no TMLU facilitation row) |
| `bss-coaching-mediation-1` | mgmt:subdomain/responsibilities-tmlus | bss:subdomain/tmlu-facilitation | A request for facilitation of a Management Team member's TMLU negotiation (mgmt:journey/mgmt-member-tmlu); the only row between the Management Team and TMLU facilitation carries the TMLU procedures; subdomain id assumed, not checked in the Management graph |
| `bss-coaching-mediation-1` | bss:subdomain/responsibilities-tmlus | bss:subdomain/tmlu-facilitation | A request for facilitation of one of the Business Support Team's own TMLU negotiations; section 1 of the context map has no such link |
| `bss-coaching-mediation-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/tmlu-facilitation | A request for TMLU facilitation routed from intake; the existing row names Team & individual coaching only ('coaching and conflict coaching services') |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | bss:subdomain/service-usage-demand-reporting | That a facilitation was used, for usage and demand reporting; no row, and how the use of a confidential service is shown is itself undecided |
| `pt-management-1` | pt:subdomain/responsibilities-tmlus (TMLU negotiation) | mgmt:subdomain/product-portfolio-management | Any report to the Portfolio steward that the rebuilt team's TMLUs are negotiated or agreed (the rebuild journey's stage 5 precedes the return of hiring at stage 6); nothing is written as crossing, because no context-map row carries it. |
| `pt-management-1` | mgmt:subdomain/governance (TMLU procedures) | pt:subdomain/responsibilities-tmlus | The TMLU procedures a negotiation would follow. The Business Support map has 'TMLU procedures' into TMLU facilitation; the Product Team map has no row bringing them to Responsibilities & TMLUs directly. |
| `pt-product-evolution-1` | pt:subdomain/responsibilities-tmlus | pt:subdomain/product-succession-continuity | Who holds which responsibility, and which are held by one member only (input of key dependency tracking; crosses from the Management domain to Product Evolution) |
| `pt-product-evolution-1` | pt:subdomain/devops | pt:subdomain/product-succession-continuity | Which production accounts and provider access exist and who holds each |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/responsibilities-tmlus | The agreed key dependency findings, for reallocation (pt:journey/responsibility-reallocation, 'Comes from') |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/workplace-technology-support | The critical accounts identified, for break-glass custody |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/enterprise-risk | The product's continuity risk (a single-holder dependency reported as risk) |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | What remains covered when a team has lost most of its people (an input the Management contract for Product Team rebuilding takes 'always') |
| `pt-product-evolution-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/product-succession-continuity | The decision to transfer the product or split the team (the row that carries succession decisions ends in New product & ontology proposals) |
| `pt-product-evolution-1` | pt:subdomain/membership-hiring | pt:subdomain/product-succession-continuity | That the team is being rebuilt and which formed members have joined, so the product's knowledge can be handed to them |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | open | The product handed over (ontology, knowledge, running procedures) to a receiving team, to the people arranged as cover, or to a buyer |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | That a product handover is confirmed (pt:journey/product-transfer stage 7) |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | tech:subdomain/shared-semantic-model-registry | Notice that the governing team of a shared model has changed after a handover (gap on stage 1 of tech:journey/shared-model-governance-handover) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether commitments agreed in a TMLU negotiation have any effect as terms of employment, and whether the TMLU or notes of its negotiation are employment records with retention or access duties | US (Delaware for the entity; federal; the states where members work, not listed); Canada (federal and by province) | Regulator or statute text on employment records and on agreements that supplement an employment agreement |
| `bss-coaching-mediation-1` | Whether any law restricts or conditions the use of AI in a matter that bears on a person's work commitments (the operating model only proposes that AI must not make consequential personnel decisions) | US (federal and the states and cities involved, not listed); Canada (federal and by province) | Regulator guidance or statute on automated tools in employment decisions |
| `bss-coaching-mediation-1` | Whether what is said to an in-house facilitator in a workplace negotiation is protected from disclosure in a dispute, so that the confidentiality wall can promise what it says | US (the states involved, not listed); Canada (by province) | Statute or court rule on confidentiality of facilitated or mediated workplace discussions; www.adr.org for practice rules |
| `pt-management-1` | Whether and how a TMLU is an employment record, and what an employer must or may keep of it or disclose | US federal and the states involved (not listed); Canada by province | Regulator guidance on personnel and employment records (for example EEOC recordkeeping guidance; provincial employment standards and privacy regulators) |
| `pt-management-1` | Whether a negotiated commitment to a team could be read as changing terms of employment | US (state contract and employment law, states not listed); Canada by province | Legal advice or regulator guidance; for Business Support's Legal domain and mgmt-human-resources |
| `pt-product-evolution-1` | What applies to a team's record of which named employee alone holds a responsibility, knowledge or access (who may see it, how long it is kept, whether it may be reported to the Management Team as risk). | US federal and the states involved (not listed); Canada (federal and provincial) | Regulator guidance on employee personal information and employment records |
| `pt-product-evolution-1` | What personal data (practitioner research material, named contacts at customers) may pass with product knowledge to a receiving team, to cover from outside the team, or to a buyer of the product. | US federal and the states involved (not listed); Canada (federal and provincial) | Privacy regulator guidance; Durion's customer contract terms and research consent terms (not in the RAG) |
| `pt-product-evolution-1` | Whether customer contracts need notice or consent when a product moves between Durion teams or to a buyer (assignment and change-of-control terms). | US (Delaware and the states of the customers, not listed); Canada | Durion's customer contract terms; contract-law source held by Business Support's Legal domain |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The graph id of the Conflict coaching & advice subdomain is still bss:subdomain/mediation-conflict-resolution (ids are stable by decision); the agent run name 'bss-coaching-mediation' likewise predates the rename to Coaching & Advice. Not a contradiction in meaning; reported only so readers are not misled. |
| `bss-coaching-mediation-1` | bss:journey/new-team-hiring-readiness review notes record that mgmt:journey/product-team-rebuild returns hiring to the team only at its last stage, while TMLUs are negotiated at stage 5 by a team that did not choose its own members; whether a team that cannot yet select for itself can be 'the team' in a TMLU negotiation is not settled between mgmt-strategy-governance and pt-management. Would change stage 5's place in the journey. |
| `pt-management-1` | pt:journey/tmlu-agreement (Product Team journey map, candidate) has a TMLU agreed by the team's consensus; the operating model has the member agree expectations with 'affected colleagues'. The domain maps record no decision. Changes a specification outcome; put to the steward. |
| `pt-management-1` | pt:journey/team-rebuild ends 'with agreed TMLUs and responsibilities' while mgmt:journey/product-team-rebuild ends when the team 'has resumed its own selection and hiring' and has no agreement or recording stage; the two journeys' stages for the same event differ (Product Team and Management journey maps). Changes a journey's stages. |
| `pt-product-evolution-1` | mgmt:catalog/contract/product-team-rebuilding takes 'What remains of the team' as an input 'always' from Product succession & continuity (Product Team) and says it is 'held there', yet no context-map row in either team's map carries it, and the Management context map says of the portfolio that 'no personal data flows back'. The Product Team contract (pt:catalog/contract/key-dependency-tracking) therefore lets no fact about a named holder leave the team on that link (pt.undecided.key-dependency-report-not-agreed). The two contracts do not agree on whether the input is available. Would change: the outcome of a specification (stage 1 of mgmt:journey/product-team-rebuild). Needs agreement from mgmt-strategy-governance. |
| `pt-product-evolution-1` | The graph description of pt:capability/product-handover names two cases (a decided transfer; cover), while mgmt:journey/product-team-rebuild (Management graph) uses it at stage 4 for a rebuild. Would change: a journey's stages. Put to the steward (first question). |
| `pt-product-evolution-1` | The Product Team context map lands 'venture, succession & failure decisions' in New product & ontology proposals, while the domain map and the graph place carrying out a succession in Product succession & continuity; the Management context map words the same row as 'decisions on new ventures, succession and failure' to Product Teams with no Product Team subdomain. Would change none of the three now; park in ontologies/product-team/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | How a request for TMLU facilitation arrives (through Service catalog & service levels like coaching, or directly); the existing row names Team & individual coaching only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether TMLU facilitation serves the Technical Team, the Management Team (whose TMLUs are not ratified) and the Business Support Team's own negotiations; the graph's journeys use it and no context-map row carries it. For Business Support's own, the like point for hiring is already parked. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether 'never a neutral go-between within a team' (decided for conflict) bears on a facilitator between a member and the team in a negotiation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether the agreed commitments are an 'agreed outcome' that may cross the confidentiality wall, and to whom. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The TMLU procedures have no catalog entry and no cross-domain contract; Governance's to write (needs agreement from mgmt-strategy-governance). | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The operating model's proposals on AI in TMLU work (restricted AI access; no consequential personnel decisions by AI) are not recorded decisions. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The contract reuses bss.undecided.confidential-request-record, bss.undecided.service-request-withdrawn-or-changed and mgmt.undecided.management-tmlu-not-ratified; their 'raised by' columns in the errors.md files do not yet name bss:catalog/contract/tmlu-commitment-negotiation-support. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The new policy bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record was written from the domain map and context map; the policies index and the graph (Rule node, governed_by edge) do not yet hold it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The event bss:event/tmlu-commitment-negotiation-support/facilitation-ended is emitted with no consuming side named in the Product Team's tool design for pt:capability/tmlu-negotiation (written in parallel). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What follows when the member and the team cannot agree on commitments (the operating model's progression covers a commitment not fulfilled, not a failed negotiation). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The line between TMLU negotiation and TMLU review when responsibilities change; whether Responsibility allocation must come before the negotiation. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The content of the TMLU procedures (what a negotiation must cover, whether the operating model's template applies, review cadence). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What AI may draft in a TMLU negotiation (graph secondary mode ai-assisted) and what an agent may see of a member's commitments; every operation is designed with ai_agent none. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | No graph role stands for the member whose TMLU is negotiated; who holds the TMLU steward role. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | The cross-domain contract for the row 'TMLU negotiation & reviews' (Responsibilities & TMLUs with TMLU facilitation) is Business Support's to write; this run wrote none and emits no event. What the facilitator is told about the member is open. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | The policy pt:catalog/policy/team-keeps-its-own-tmlu-records does not list pt:capability/tmlu-negotiation in graph_nodes or Governs; not edited in this run. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Guarantees 6 and 7 of the contract have no scenario. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | The reused codes pt.undecided.team-side-without-members and pt.not-permitted.matter-reserved-outside-team are now also raised by pt:catalog/contract/key-dependency-tracking (the first) and pt:catalog/contract/product-handover (both); their 'Raised by' cells in errors.md need those contract ids. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | A new policy was written, pt:catalog/policy/team-manages-its-own-key-person-dependency, from the decision row that is in all four domain maps; the other three teams have no entry for their side, and a single Management entry might be preferred. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Three decided rules that these contracts rest on have no catalog entry, and each is the Management Team's to write: break-glass access is held in Workplace technology & support; cover is arranged in Product portfolio management; the Management Team decides on splitting the team, recruiting successors and transferring the product. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | The context-map row 'Cover for a product whose team cannot run it' (Product portfolio management to Product succession & continuity) has no cross-domain contract; the Management Team owns what is exposed, so it was not written in this run. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | What makes an account critical, when a dependency threatens support of the product, and whether key dependency tracking runs on a schedule are not defined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a dependency on a single vendor or provider is tracked in Key dependency tracking or only in Purchasing & outside services (pt:journey/team-vendor-exit uses the capability at stage 1). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What passes with a product handover beyond the ontology, knowledge and running procedures (customer contracts, vendor arrangements, production access, budget, profit participation), the hand-back from cover, and a handover to a buyer outside Durion. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Role question: who holds the Continuity steward role, and whether it can be held from outside the team during cover or a rebuild. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Personal-data flags on both tool designs (which member is a single holder; identity of cover and formed members) have not been reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | The mode of Key dependency tracking (AI-led and human-approved) puts an approval block on record-dependency-reduced; whether the rule-based listing of single-holder access belongs under the secondary mode (deterministic) is for the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
