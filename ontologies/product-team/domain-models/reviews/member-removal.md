---
id: pt:domain-model/review/member-removal
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Removing a member from the team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/member-removal` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Must resolution (direct discussion, TMLU review, coaching or conflict coaching) be attempted before a team decides a removal, or is it offered only where asked? (pt:journey/member-removal, stage 1, gap; also raised by pt:catalog/contract/member-removal-from-team.) | The journey's stages (whether stage 1 is a required stage) and the specification's outcome: today the edge to member removal is mere order and conflict coaching is no precondition of a removal. |
| `bss-coaching-mediation-1` | Who must ask for conflict coaching: may the members who raise a removal be coached without the member concerned, or one person in a disagreement without the other, or must every person in it ask? | The specification's outcome (who is coached in stage 1 of a removal) and the first precondition of the contract. |
| `bss-coaching-mediation-1` | Is 'Business Support is never a neutral go-between within a team' limited to disagreements inside one team, or does it also hold between people of different teams and between teams? (The journey bss:journey/disagreement-mediation is triggered by 'colleagues or teams'.) | The specification's outcome for a disagreement that crosses teams (scenario 'The Conflict coach is never a neutral go-between' is written for one team only). |
| `pt-management-1` | Must a TMLU review be held, or resolution otherwise attempted, before the team may decide a removal (gap on pt:journey/member-removal, stage 1)? | The journey's stages (stage 1 becomes a condition of stage 2), the edge tmlu-review to member-removal-from-team (precedes becomes requires) and the outcome of the removal specification. |
| `pt-management-1` | How does a revision found by a review become the member's TMLU: through TMLU negotiation, by the team's consensus, or by agreement with the colleagues affected? pt:journey/tmlu-review has a consensus stage; responsibility-reallocation, member-exchange and long-absence-cover have none. | The stages of four journeys and the specification's outcome (today a review only finds that a revision is needed). |
| `pt-management-1` | Does the reviewed member take part in the review's result and in any decision on their own TMLU, and what follows when the member disagrees with the result? | The specification's outcome (no scenario is written for disagreement) and stage 2 of pt:journey/member-removal, which has the same gap. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/mediation-conflict-resolution | A routed request for conflict coaching. The one row routes 'coaching and conflict coaching services' to Team & individual coaching; none reaches Conflict coaching & advice. |
| `bss-coaching-mediation-1` | pt:subdomain/responsibilities-tmlus | bss:subdomain/mediation-conflict-resolution | A request for conflict coaching from the TMLU steward (pt:journey/member-removal stage 1 names pt:role/tmlu-steward beside the Conflict coach); the Product Team map places the conflict coaching link at Consensus decisions & escalation only. |
| `bss-coaching-mediation-1` | bss:subdomain/mediation-conflict-resolution | tech / mgmt / bss Team Management subdomains | Conflict coaching for the other teams' people; no row carries it (not used by this journey). |
| `pt-management-1` | mgmt:subdomain/governance | pt:subdomain/responsibilities-tmlus | The TMLU procedures (review interval, who takes part, how a result is reached); the Management map's contract carries them to Business Support's TMLU facilitation only |
| `pt-management-1` | pt:subdomain/responsibilities-tmlus | pt:subdomain/profit-participation-allocation | Whatever a TMLU review passes to profit share and bonus allocation (pt:journey/tmlu-review, 'Leads to'); the context-map row 'bonus structure' runs the other way |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether what is said in conflict coaching is protected from disclosure, or must be disclosed in a dispute or to an authority | US federal and the states where people work (not listed); Canada federal and provincial | Statute, court rule or regulator guidance; none in the RAG |
| `bss-coaching-mediation-1` | Whether something said in conflict coaching that amounts to a conduct, discrimination, harassment or wage complaint gives the employer knowledge it must act on, whatever the confidentiality wall says | US federal and the states where people work (not listed); Canada federal and provincial | Regulator guidance (employment and labour authorities); none in the RAG |
| `bss-coaching-mediation-1` | Whether any law bears on a team's removal of a member preceded, or not preceded, by an attempt at resolution | US federal and the states where people work (not listed); Canada by province | Regulator or statute; none in the RAG (also open question 9 of pt:catalog/contract/member-removal-from-team) |
| `pt-management-1` | Whether a record of a review of a member's commitments is an employment or performance record that the employer must keep, for how long, and whether the employee may see it | US federal and the states involved (not listed); Canada federal and by province | Regulator guidance on personnel-record retention and access (for example the US Equal Employment Opportunity Commission's recordkeeping rules; state labour departments; Canadian federal and provincial privacy and employment-standards regulators) |
| `pt-management-1` | What a fair process requires before a member is removed from a team where the removal may lead to termination (notice of the concern, a chance to respond), and whether peer review evidence may be used | US federal and the states involved (not listed); Canada federal and by province | Regulator or statute; for Canada, employment-standards and human-rights regulators |
| `pt-management-1` | Whether an AI agent comparing a named employee's commitments with delivered work is automated processing subject to notice, assessment or audit rules | US states involved (not listed); Canada federal and by province; the EU and the UK if Durion goes beyond the US and Canada | Regulator guidance on automated employment decision tools and employee privacy |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The operating model (mgmt:rag/organizational-operating-model, 'Consensus, not voting' and the proposed progression before a membership decision) has Business Support 'facilitate and mediate' and names 'Business Support mediation' as a step; the Business Support domain map (Decisions from review) later replaced mediation within a team by conflict coaching and advice. The domain map records the later decision and the files follow it. Changes nothing further; park in ontologies/business-support/domain-models/domain-map.md. |
| `bss-coaching-mediation-1` | Product Team context map places conflict coaching at Consensus decisions & escalation; pt:journey/member-removal stage 1 has the TMLU steward (Responsibilities & TMLUs) as the Product Team role beside the Conflict coach. Would change a capability's caller, not its owner or a specification's outcome; park in ontologies/product-team/domain-models/domain-map.md. Needs agreement from pt-management. |
| `bss-coaching-mediation-1` | Business Support context map, section 1: 'Service catalog & service levels / Team & individual coaching / coaching and conflict coaching services' routes conflict coaching requests to a subdomain other than the one that holds conflict coaching (Conflict coaching & advice). Internal to Business Support; changes no stage or outcome; park in ontologies/business-support/domain-models/domain-map.md. Needs agreement from bss-service-management. |
| `pt-management-1` | The graph description of pt:capability/tmlu-review says the review revises a TMLU 'when responsibilities change', while pt:catalog/contract/tmlu-record-keeping records a TMLU only from negotiated commitments passed on, and pt:journey/tmlu-review agrees revisions by consensus first. The contract here has the review find that a revision is needed and change nothing. Same question as the Technical Team's tmlu-review contract, open question 3. Would change: a specification's outcome. |
| `pt-management-1` | The operating model's progression names 'Business Support mediation'; the Business Support domain map (Decisions from review) replaced mediation with conflict coaching and advice, and the plan for pt:journey/member-removal still names the capability bss:capability/disagreement-mediation (the Product Team journey map labels it Conflict coaching). The domain map is the later decision; ids are stable. Would change: nothing; park in ontologies/business-support/domain-models/domain-map.md. |
| `pt-management-1` | The Business Support domain map describes TMLU facilitation as supporting 'the quarterly reviews', while the review interval belongs to the TMLU procedures, which the Management domain map gives to Governance and which are not recorded. Whether 'quarterly' is decided or carried over from the operating model's proposal is not clear. Would change: a specification's outcome (when a scheduled review is due); needs agreement from mgmt-strategy-governance and bss-coaching-advice. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | How a request for conflict coaching reaches the subdomain: the service-catalog row's destination is Team & individual coaching, and whether a person may go to the Conflict coach directly without a recorded request is not said. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | When a conflict coaching engagement ends, who says so, what is kept of it and for how long; what intake and usage reports may record of a request that by itself shows named people are in a disagreement. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether the go-between decision and the no-outside-mediator decision should be policy entries in the Business Support catalog; they are cited from the domain map's Decisions from review only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Ids keep the earlier names (bss:capability/disagreement-mediation, bss:subdomain/mediation-conflict-resolution, bss:role/mediator, bss:journey/disagreement-mediation, pt:capability/facilitation-and-mediation-requests) while the labels say conflict coaching; by decision the ids stay. Files and contract ids therefore carry 'mediation' in their names. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | A person in a disagreement who asks for themselves has no role in a graph; the tool design names pt:role/consensus-facilitator and pt:role/tmlu-steward as callers. A role question. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Guarantees 6 (no AI agent) and 7 (no outside mediator arranged) of the capability contract have no scenario. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | The interval of a scheduled review, who takes part and who may ask for one: content of the TMLU procedures, which Governance owns and no catalog holds. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What an AI agent may read of a member's TMLU to prepare a comparison, and who in the team may see a TMLU. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Where the result of a review is kept and for how long (part of the TMLU record or not). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What a review passes to Profit share and bonus allocation, if anything. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | The Business Support cross-domain contract for 'TMLU negotiation & reviews' covers negotiation only; the reviews and the row 'coaching' still need their contracts from the Business Support Team. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Role question: who holds the TMLU steward role, and whether 'member' needs a role of its own. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | The checks (validate_catalog.py, validate_tools.py) were not run by this agent: it has no shell. The main session should run them on the four files. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
