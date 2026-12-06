---
id: bss:domain-model/review/external-training-programme-adoption
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Bringing in an outside people-practice training programme

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/external-training-programme-adoption` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-people-enablement-1`, `bss-procurement-vendors-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-people-enablement-1` | Is External training programme sourcing one capability or three (gap identification, provider search and judgment of fit, adaptation)? It is used at stages 1, 2 and 5 with other capabilities in between. | The journey's stages and the capability list; the typed edges, which cannot show the order of a capability that recurs. |
| `bss-people-enablement-1` | Who decides that an outside programme is adopted or not adopted: the people-practice trainer on a judgment of fit, or the Business Support Team by consensus because its budget is spent? | The outcome of the scenario 'A decision not to adopt is recorded' and a possible consensus stage before contracting. |
| `bss-people-enablement-1` | Does Business Support buy an outside programme through its own Team budget or through the Management Team's corporate purchasing (the journey's stage 4 gap)? | The capabilities and owner of stage 4, and where the fact 'the programme has been obtained' comes from. |
| `bss-procurement-vendors-1` | Does Vendor management advice cover Business Support's own vendors (here the outside training provider, asked for by the People-practice trainer), or only Product Teams' vendors as the domain map scopes it? If Business Support's own buying goes through the Management Team's corporate purchasing (the gap at stage 4), is the provider then managed in Procurement? | Stage 6 of bss:journey/external-training-programme-adoption (this capability and Renewal and exit advice might leave it, replaced by the Management Team's corporate vendor management) and the specification's Background and scenarios. |
| `bss-procurement-vendors-1` | Is tracking a vendor against agreed measures (the graph's deterministic secondary mode) done only by the team, or also in Vendor management advice? | Would add scenarios and operations to this capability, or a new capability. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-people-enablement-1` | bss:subdomain/service-usage-demand-reporting | bss:subdomain/people-practice-training-materials | The demand view that shows a training gap (journey stage 1). |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/sourcing-purchasing | The stated training need, and back the sourcing options and the comparison of quotes (journey stage 2). The existing row is from Recruiting partner sourcing only. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/vendor-management | The provider judged to fit, for the security and privacy check (stage 3) and later the review of its results (stage 6). |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/contract-support | The provider and programme to be contracted (stage 4), and back the fact that the programme has been obtained. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/team-budget-profit-share-allocation | The cost of the programme to set against the Business Support Team's operating budget (stage 4); the Team Management subdomains have no recorded links. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/marketing-methods-training | A provider and programme search for marketing or analytics training (bss:journey/external-programme-adoption, stage 1); the existing row carries 'training approach' only. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | tech:domain/talent-development | Which programmes Business Support already offers (tech:journey/external-training-and-certification, stage 2); subdomain on the Technical side not identified. |
| `bss-procurement-vendors-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/vendor-management | The request for guidance on reviewing an outside training provider, and the vendor under review (stage 6) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/people-practice-training-materials | Vendor performance review guidance for the training provider (stage 6) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | pt:subdomain/purchasing-outside-services | Vendor performance review guidance: the row 'sourcing and vendor advice' names Sourcing & purchasing advice, not Vendor management advice |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/vendor-management | The request for guidance and the vendor under review; the only row is one-way, out to the team |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-people-enablement-1` | What the law requires before one party adapts or rewrites another party's training materials, and what a licence must grant. | United States (federal) first; Canada (federal) second | Regulator or official guidance on copyright in adapted works; not on the current allow-list, so a candidate source must be named. |
| `bss-people-enablement-1` | Whether passing facts about participants to an outside training provider brings privacy duties, and which. | United States (federal and the states involved, not listed); Canada | Privacy regulator guidance (for example the FTC for the United States); Business Support's Privacy & data protection to confirm. |
| `bss-procurement-vendors-1` | Any outside standard or practice for measuring and reviewing supplier performance that the standing review method would rest on; the RAG holds none. | none (practice, not law); United States first, then Canada, if any legal point arises | Standards body or professional body (for example a procurement institute's guidance on supplier performance management) |
| `bss-procurement-vendors-1` | Whether results of a training programme that describe how named participants fared, if used to review the provider, are personal data of employees and what handling they need. | United States (federal and the states involved, not listed); then Canada | Regulator guidance on employee personal information |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-people-enablement-1` | The Technical Team's journey map (tech:journey/external-training-and-certification, stage 2) treats this capability as a list of programmes Business Support offers to the Technical Team; the Business Support domain map scopes it to people-practice training and the context map has no row to the Technical Team. Changes no stage, owner or outcome here; parked in the Technical Team's domain map. |
| `bss-procurement-vendors-1` | The Business Support domain map scopes Procurement Advisory to advice for Product Teams, while bss:journey/external-training-programme-adoption (and bss:journey/external-programme-adoption, bss:journey/recruiting-partner-performance-cycle) uses vendor guidance for Business Support's own vendors; the Management policy mgmt:catalog/policy/corporate-buying-sits-in-procurement leaves open where Business Support buys for itself. Files: ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md. Would change the journey's stage 6. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-people-enablement-1` | Whether the provider's security and privacy check and the contract are conditions of adaptation, or only come earlier in the journey. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | How an adapted outside programme is released to teams; publishing and versioning of materials has no capability. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Whether this capability covers marketing and analytics programmes (used at stage 1 of bss:journey/external-programme-adoption). | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The Technical Team's journey uses this capability to check programmes already offered; no context-map row links the two. | ontologies/technical/domain-models/domain-map.md |
| `bss-people-enablement-1` | The row 'training approach' (both ways) with Marketing methods & training has no cross-domain contract and names no owner of what is exposed; none was written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | What flows out to a training provider on the two-way external row is not listed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | What a training gap is and what happens when a provider cannot deliver. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Roles named beside the capability in journey stages (service demand analyst, sourcing advisor, marketing and analytics trainer) have no graph edge to it; role questions. | ontologies/management/domain-models/domain-map.md |
| `bss-people-enablement-1` | Contract guarantee 7 (nothing about an individual is held) has no scenario. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The validator could not be run in this session (no shell); the tool design was checked by reading scripts/validate_tools.py only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | No review method, checklist, template, measure or review cadence is written; the guidance has nothing agreed to tailor from. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the Vendor relationship advisor's review after the effect covers, how often, and what follows when guidance is found wrong. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | How the result of a team's vendor review reaches Renewal and exit advice other than by the team stating it. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What 'the provider's results' are at stage 6 for a training programme, and whether any are personal data. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor can be an individual; if so, inputs and outputs of vendor guidance are personal data. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether the guidance is recorded, where and for how long; its service level; where the standing method is published. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Candidate role names (Vendor relationship advisor, Procurement guidance curator) are not agreed. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
