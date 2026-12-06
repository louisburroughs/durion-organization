---
id: bss:domain-model/review/trade-compliance-advice
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advice on sanctions and export-control constraints

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/trade-compliance-advice` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`, `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | Does Compliance review a Product Team's classification before holding it, or record it as given? | The specification's outcome for a handed-back classification (a review stage or not in pt:journey/product-trade-classification stage 5), and whether the interface becomes an approval gate the context-map rules forbid without a recorded decision. |
| `mgmt-risk-compliance-1` | What does the trade-compliance programme cover: which restrictions, which parties and which transactions are screened? | The outcome of every screening scenario: until it is recorded no party can be cleared (mgmt.undecided.screening-scope-not-defined). |
| `pt-product-development-1` | Does Compliance review a Product Team's classification, or record it as given? | A specification's outcome (scenario 'The approved classification is passed back to Compliance') and possibly the stages of pt:journey/product-trade-classification and bss:journey/trade-compliance-advice (stage 4) |
| `pt-product-development-1` | Which changes to the product call for a new classification? | A specification's outcome (scenario 'The classification is kept current when the characteristics it rests on change') |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/compliance | Trade-compliance advice for the programme (the journey's trigger 'Compliance asks for advice'); the rows 'Legal obligations' and 'Privacy obligations' do not name it. |
| `pt-product-development-1` | pt:subdomain/product-engineering | bss:subdomain/regulatory-compliance-advisory | A question for trade-compliance advice on the classification, with the product's technical characteristics, and the approved advice back (graph relates_to 'advice on the classification'; no context-map row) |
| `pt-product-development-1` | pt:subdomain/product-engineering | mgmt:subdomain/compliance | The product's classification back: the row exists (Product Team and Management context maps) but its only cross-domain contract covers the screening half; the classification half has no contract |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Which US sanctions programmes and export-control rules bind a Delaware software company selling to US customers, and what a programme must contain to meet them (screening lists, product classification of software and encryption, record keeping). | US federal | ofac.treasury.gov and bis.gov (Export Administration Regulations) guidance |
| `mgmt-risk-compliance-1` | Where Canadian sanctions and export-control rules differ, for customers in Canada. | Canada federal | Government of Canada sanctions and export-control guidance (not on the allow-list; candidate) |
| `mgmt-risk-compliance-1` | Whether any US state adds trade-compliance obligations for a remote workforce or customers; the states involved are not listed. | US states (not listed) | state statutes via law.cornell.edu or state sites |
| `pt-product-development-1` | Which export-control and sanctions rules govern how a software product is classified, including any rule on encryption or on the components a product ships | US federal | Regulator publication (US Bureau of Industry and Security, www.bis.gov, on the allow-list) |
| `pt-product-development-1` | Where Canada's export-control rules on classifying a software product differ from the US rules | Canada federal | Regulator publication (Global Affairs Canada); not on the allow-list, candidate |
| `pt-product-development-1` | Whether a wrong classification carries legal consequences for the corporation, as the graph's mode reason says, and of what kind | US federal; Canada federal | Regulator publication |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-risk-compliance-1` | The two journeys order advice and programme differently: bss:journey/trade-compliance-advice has advice at stage 2 and the programme at stage 4; pt:journey/product-trade-classification publishes the programme at stage 1 and advice at stage 3. Reported, not resolved. |
| `mgmt-risk-compliance-1` | The Product Teams and Compliance row: the Product Team context map places it in Product engineering, while both graphs place customer screening in Sales & customer contracts (already reported by the screening contract); for the programme and classification half the maps and the graph agree on Product engineering. |
| `pt-product-development-1` | Edge direction between the programme and the classification differs by journey: in pt:journey/product-trade-classification the programme's guidance (stage 1) comes before classification, in bss:journey/trade-compliance-advice the programme (stage 4) comes after it. Only classification precedes programme was reported; mgmt-risk-compliance, writing the programme in parallel, may report the other direction. Changes no journey's stages, owner or outcome; park in ontologies/management/domain-models/domain-map.md. |
| `pt-product-development-1` | The existing cross-domain contract for the Compliance and Product engineering row (Management catalog) says the classification half belongs to the trade-compliance programme's run, while by decision the classification is owned by the Product Team; if mgmt-risk-compliance writes a contract for that half in parallel, it would govern a fact the Product Team owns. Changes no journey's stages or outcome; park in ontologies/product-team/domain-models/domain-map.md. |

## Found while applying the notes

- edge clash (pt-product-development-1): pt:capability/product-trade-classification precedes mgmt:capability/trade-compliance-programme, but the graph holds requires for the same pair; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | One context-map row (Product Teams and Compliance) is now realized by two cross-domain contracts, screening and programme-and-classification; split the row or merge the contracts. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The existing code mgmt.undecided.screening-scope-not-defined is now also raised by mgmt:catalog/contract/trade-compliance-programme; its raised_by column in errors.md should add it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The existing screening cross-domain contract's open question 3 (no contract for the programme half) is answered by the new programme-and-classification contract; that file was not edited in this run. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | How outside counsel is engaged for trade-compliance work (and whether through Procurement), and what happens when counsel does not deliver. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | How the programme relates to the obligations register: whether sanctions and export obligations are published in the register and the programme refers to them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a programme change obliges teams to reclassify and by when, and whether a classification under an earlier version still holds for screening. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The content of the classification guidance; the Product Team's open point on which product changes trigger reclassification depends on it. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | No triggers for revising the programme are recorded (entry 'Starts when' proposes counsel's changed view or an obligations register change). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | No edge reported to bss:capability/trade-compliance-advice: this journey puts advice before the programme (stage 2 then 4), pt:journey/product-trade-classification puts it after (stage 1 then 3). | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the classification half of the row 'the product's classification back' gets its own cross-domain contract owned by Product engineering, or is added to the Management contract for the row | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What the programme publishes for a team to classify against (classification guidance), and whether it is a precondition of classifying | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the person who approves a classification may be the one who described the product | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Where and for how long the team keeps its classification and its history | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which Technical Team tooling, if any, helps match technical characteristics to classification criteria | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
