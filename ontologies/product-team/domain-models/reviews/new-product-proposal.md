---
id: pt:domain-model/review/new-product-proposal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Proposing a new product or ontology

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/new-product-proposal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-go-to-market-1`, `pt-product-evolution-1`, `pt-product-ontology-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Does research the team starts itself (customer discovery research) sit in Customer feedback & discovery? The capability is a proposal; the domain map's wording for the subdomain covers only questions, complaints and signals that arrive, and interviews and observation with privacy safeguards are described only for Knowledge acquisition & practitioner research. | The capability's owner (subdomain and accountable role) |
| `pt-customer-experience-1` | Where do privacy safeguards for customer research sit: a new capability, the existing Research privacy safeguards widened beyond practitioner research, or inside customer discovery research itself? | Stage 2 of pt:journey/customer-discovery-research (a capability added or the gap closed) and the specification's outcome (no safeguard scenario could be written) |
| `pt-customer-experience-1` | In a new product proposal, must the evidence of customer needs in the opportunity assessment rest on discovery research, or may it rest on feedback already held? | Whether opportunity assessment 'requires' customer discovery research (now 'parallel_with') and the assessment's specification |
| `pt-customer-experience-1` | May customer discovery research reach people who are not customers of the existing product, as a new product idea may need, or does that sit with Marketing (Prospects) or practitioner research? | Stage 2 of pt:journey/new-product-proposal (which capability is used) and the specification's outcome |
| `pt-go-to-market-1` | Is an approved market study a condition of the opportunity assessment (and so of the venture proposal), or only something the team may do alongside it? The journey puts both at stage 2; the assessment's contract names no market study and no context-map row carries one from Marketing to New product & ontology proposals. | The specification's outcome (a scenario that an assessment without a market study supports no proposal), an edge 'opportunity-assessment requires market-and-competitor-analysis' in place of parallel_with, and a new context-map row |
| `pt-go-to-market-1` | Does Market and competitor analysis (described as studying 'the product's market') cover the market of a product outside the existing mandate, or should the study of a new product idea's market sit in New product & ontology proposals as part of the opportunity assessment? | The capabilities used at stage 2 of pt:journey/new-product-proposal and possibly the owner of that work (Business analyst or Venture proposer) |
| `pt-product-evolution-1` | Does an idea that comes from a customer need or a scope review, with no innovation behind it, pass through New product idea referral (in Local innovation), or does it reach New product & ontology proposals another way? The journey's trigger names all three origins; the capability and the only context-map row name innovations. | Stage 1 of pt:journey/new-product-proposal (a second capability or a wider one), and precondition 1 of this capability's specification and contract. |
| `pt-product-evolution-1` | Does the referral end when the Innovation liaison passes the idea on, or when the Venture proposer takes it up, and may the Venture proposer decline it? Opportunity assessment's precondition says 'referred'; Proposed ontology drafting's says 'taken up' (two different error codes). | The specification's first scenario and guarantee 1; possibly a take-up step in stage 1; which of pt.not-ready.new-product-idea-not-referred and pt.not-ready.new-product-idea-not-taken-up stands. |
| `pt-product-evolution-1` | Must the team agree a referral by consensus, or does the Innovation liaison's decision suffice (context map: 'The roadmap and proposals are collective decisions'; the graph mode reason says a role holder decides)? | The specification's outcome (who approves) and the approver in the tool design; possibly Consensus decision-making at stage 1. |
| `pt-product-ontology-1` | Which capability models a proposed ontology at stage 3 of pt:journey/new-product-proposal: Strategic domain modeling (as the journey has it) or Scope change modeling, whose graph description ('...or a new ontology is proposed'), relation to New product & ontology proposals ('source of the proposed ontology') and Venture proposer contribution all point to it? Strategic domain modeling has no graph relation to New product & ontology proposals. | Stage 3 of pt:journey/new-product-proposal (which capability it uses), and the fifth scenario, guarantee 5 and the third output of this capability, which would move to Scope change modeling. |
| `pt-product-ontology-1` | Does a draft division for a new product idea need the team's consensus before it supports the outline of the proposed ontology, or is the Domain modeler's draft (with the Venture proposer's approval of the outline) enough? The graph's mode reason says the division is made by consensus; Proposed ontology drafting follows a single role's approval (its open question 3). | The outcome of the specification's fifth scenario and guarantee 5 (only an agreed division would be available for the outline), and possibly a use of Consensus decision-making at stage 3. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/product-design-ux | Discovery findings as design input (graph edge 'use of discovery findings in product design'; no context-map row) |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/new-product-ontology-proposals | Discovery findings as evidence of customer needs for the opportunity assessment (pt:journey/new-product-proposal, stage 2); also the research request in the other direction |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/knowledge-acquisition-practitioner-research | Discovery findings to be turned into ontology evidence (graph role edge of the Practitioner researcher) |
| `pt-customer-experience-1` | bss:subdomain/privacy-data-protection | pt:subdomain/customer-feedback-discovery | Published privacy requirements for customer research (the existing row lands in Knowledge acquisition & practitioner research only) |
| `pt-customer-experience-1` | external party: customers | pt:subdomain/customer-feedback-discovery | Interviews, surveys and observation with customers (Customers connect only to Sales & customer contracts, Customer support and Customer success & accounts) |
| `pt-go-to-market-1` | pt:subdomain/marketing | pt:subdomain/new-product-ontology-proposals | A market study for the assessment of a new product idea (pt:journey/new-product-proposal, stage 2). Crosses from Go-to-Market to Product Evolution; no context-map row and no graph edge. |
| `pt-go-to-market-1` | mgmt:subdomain/strategy | pt:subdomain/marketing | Corporate-level market intelligence (graph edge 'gathering of corporate-level market intelligence'); direction not stated, and no row in either team's context map. |
| `pt-go-to-market-1` | open (sources of market evidence) | pt:subdomain/marketing | Market evidence from outside sources. The Product Team context map names no external party supplying it to Marketing (only Prospects and Marketing channels & agencies). |
| `pt-product-evolution-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/new-product-ontology-proposals (or pt:subdomain/local-innovation) | A customer need that points to a product outside the existing mandate (named in the journey's trigger). The only row from Customer feedback & discovery into Product Evolution goes to Product roadmap & improvement ('feedback & needs'). |
| `pt-product-ontology-1` | pt:subdomain/domain-modeling-context-mapping | pt:subdomain/new-product-ontology-proposals | The draft division of a new product idea's domain, for the outline of the proposed ontology (the only context-map row runs the other way, 'proposed ontology'). Also reported by the run that wrote Proposed ontology drafting. |
| `pt-product-ontology-1` | pt:subdomain/consensus-decisions-escalation | pt:subdomain/domain-modeling-context-mapping | That the team has agreed the division of the domain by consensus (the graph's mode reason has the team decide by consensus; the context map has no row from Consensus decisions & escalation to any Product Ontology subdomain). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | What the law requires when a company interviews, surveys or observes people at its business customers for research: what participants must be told and agree to, and how what they said may be used and kept. | US federal and the US states involved (not listed); then Canada (federal and the provinces involved) | Privacy regulator guidance and the statutes themselves |
| `pt-customer-experience-1` | Whether and when a research conversation may be recorded, and whose agreement is needed. | US federal and each US state involved (not listed); then Canada | Statute or regulator guidance |
| `pt-customer-experience-1` | Rules on contacting people at customers or non-customers to invite them to a survey or interview by electronic message or telephone. | US federal; then Canada (federal) | Regulator guidance |
| `pt-customer-experience-1` | Accessibility expectations when research sessions and surveys are offered to participants with disabilities. | US federal; then Canada | Regulator or standards-body guidance |
| `pt-go-to-market-1` | What limits apply to gathering and using information about competitors for a market study (for example confidential information, the terms of use of a source, and exchanging information with competitors). | US federal and the states involved (not listed); then Canada federal and provinces | Regulator guidance (the Federal Trade Commission for the US; the Competition Bureau for Canada, not on the research allow-list) and statute |
| `pt-go-to-market-1` | Licence and reuse terms for published market data and analyst reports used as market evidence, and what may be stored in the team's RAG. | US federal (copyright) and contract terms of each source; Canada where it differs | Regulator or statute, and the terms of the sources chosen |
| `pt-go-to-market-1` | Privacy requirements where market evidence would name a person (someone at a competitor or a prospect). | US federal and state (states not listed); Canada federal and provincial | Regulator guidance; Business Support privacy requirements (bss-data-management-security) |
| `pt-product-ontology-1` | Who owns a domain model drafted for a new product idea (as intellectual property) before a venture is authorized and when it is declined; no source in the RAG, so no law is stated in any file. | US (Delaware for the entity, federal; the states involved are not listed); Canada second | Regulator or statute text on ownership of works made by employees, and Durion's corporate documents (not yet in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-customer-experience-1` | Product Team context map lands Business Support's 'privacy requirements' in Knowledge acquisition & practitioner research only, while pt:journey/customer-discovery-research (stage 2) uses bss:capability/privacy-requirements-publication for a capability in Customer feedback & discovery, and the Business Support policy says the requirements apply to every team. Files: ontologies/product-team/domain-models/context-map.md, ontologies/business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md (its open question 1). Would change a specification's outcome (the safeguards scenario); needs agreement from Business Support's domain agent for Data Management & Security and from pt-product-ontology. |
| `pt-product-ontology-1` | Inside the Product Team graph, not across teams: pt:journey/new-product-proposal uses Strategic domain modeling at stage 3, while the graph's description and relations for Scope change modeling ('or a new ontology is proposed'; 'source of the proposed ontology') place the modelling of a proposed ontology there. Reported, not resolved (for_steward, first question). |
| `pt-product-ontology-1` | guidelines/product-ontology/02-lifecycle.md (proposed by the Technical Team; tech-knowledge-engineering) puts defining subdomains in step 2, with bounded contexts; ontologies/product-team/knowledge-graph/graph.yaml puts dividing the domain into subdomains in Strategic domain modeling (step 1's name). Its answer would change none of: a journey's stages, a capability's owner, a specification's outcome; parked in the Technical domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | No context-map row carries discovery findings out of Customer feedback & discovery (to Product design & UX, New product & ontology proposals, Knowledge acquisition & practitioner research); the graph edges exist. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | No external-party row connects Customers to Customer feedback & discovery. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether discovery findings may identify a customer or a person; proposed as problems by kind with no named person, not reviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether anyone confirms findings before use, and whether the Product designer shares accountability for framing the research question. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Venture proposer and Product marketer (journey stage 2) and the Privacy officer (customer research journey, stage 2) have no graph edge to the capability; none was given a permission. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How long research material is kept, and what happens on a participant's withdrawal or too few participants. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether a support matter revealed in research passes to Customer support, and how. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Business Support capability entry and cross-domain contract for privacy requirements cite pt:journey/customer-discovery-research, stage 2, as a use by Knowledge acquisition & practitioner research; the capability used there is in Customer feedback & discovery. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | The journey names the Venture proposer and the Product marketer at stage 2 and not the Business analyst, whom the graph makes accountable; the Venture proposer has no edge to the capability and was given no permission. | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-go-to-market-1` | The accountable role (Business analyst) is described as working with analytics methods (Business analytics) while the capability sits in Marketing; whether the capability belongs in Marketing or Business analytics is not questioned by any source. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The domain map statement 'The team produces its own marketing and analysis using Business Support's methods and training' has no catalog policy; one could be written (application-policy, Go-to-Market) and linked from this entry. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | What a market study must contain, whether it must follow a published method, when it is too old to rely on, and whether a study is made on a regular cycle. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether the team agrees a study by consensus or only the positioning and prices it informs. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No cross-domain contract exists for the row 'Marketing / marketing methods, training / Into the Product Team'; Business Support (Marketing methods & training) owns what is exposed, so it was not written here. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | The other journeys that use the capability (pt:journey/product-positioning, pt:journey/price-and-plan-change, bss:journey/marketing-method-lifecycle, bss:journey/method-application-help) were not taken through phase 5; the entry and contract were written to hold for them, but their edges are not reported. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The personal-data flags (all false) rest on the proposal that a study names no person; not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | Where the line between inside and outside the existing product's scope falls, and how the scope is stated (pt.undecided.new-product-scope-boundary already exists). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What happens to an innovation found to be within the existing scope (no row from Local innovation to Product roadmap & improvement; same domain, so not a cross-domain hand-over) or within another Product Team's product. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether an innovation referred as a new product idea is also shared with the Technical Team (Innovation sharing), and in which order. Needs agreement from tech-experimentation-innovation. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a local trial (pt:capability/local-innovation-trials, 'before sharing or proposing it') must come before a referral. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a referral must contain, and whether it may name the member who made the discovery. Proposed: it names no person; personal-data flags not reviewed by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | pt:capability/innovation-capture makes precondition 1 true but is used by no stage of pt:journey/new-product-proposal and has no catalog entry; no edge to it is reported. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | The existing error pt.declined.idea-within-existing-product-scope is reused here; its meaning in errors.md may be worded for Opportunity assessment only and its raised_by list needs pt:catalog/contract/new-product-idea-referral added (also for pt.undecided.new-product-scope-boundary). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What a model must contain before it can be agreed, and what consensus on a model requires (who takes part; whether every later change to the division needs consensus). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Guide 2 puts subdomains in step 2 (with bounded contexts); the graph puts dividing into subdomains in Strategic domain modeling and bounded contexts in Bounded context mapping. The entry follows the graph. Touches the Technical Team's guide: needs agreement from tech-knowledge-engineering. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-ontology-1` | The entry, specification and contract were written for pt:journey/new-product-proposal only; the eight other journeys that use the capability (research framing, placement of meaning, shared-asset adaptation, drawing the domain map, the Technical Team's coaching and method-release journeys) have not been examined, in particular whether each needs the team's consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | No cross-domain contract exists for the row 'Ontology engineering methods / ontology methods, coaching' (both teams' context maps). The Technical Team owns what is exposed, so it was not written in this run. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-ontology-1` | No context-map row brings the product ontology guidelines into Domain modeling & context mapping, although the Domain modeler keeps the model consistent with them (published standard; approved in the Management Team's Standards subdomain). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Which team's Domain modeling & context mapping does the work for a new product idea, the proposing team's or the new team's after authorization (open in the cross-domain contract for 'proposed ontology', its question 1). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What becomes of the model of a new product idea when the proposal is declined or withdrawn; no withdrawn code or operation was written. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The Venture proposer is named at stage 3 and reads the draft division, but has no graph edge to Strategic domain modeling; given the read permission as a contributor on the journey's evidence only. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who holds the candidate roles Domain modeler, Practitioner researcher and Catalog steward is a role question. | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | The cross-domain contract new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology says no capability contract exists on the receiving side; one now does (pt:catalog/contract/strategic-domain-modeling). That file belongs to another run and was not edited. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
