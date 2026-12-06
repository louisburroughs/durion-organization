---
id: mgmt:domain-model/review/strategic-partnership-planning
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Planning a strategic partnership

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/strategic-partnership-planning` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who decides to pursue or decline a strategic partnership: the Management Team by consensus (the rule), or the CEO (the graph's accountable role)? Setting it would add an entry to the list of decisions that belong to the CEO or the CTO (open question 6, tabled). | The specification's outcome (first scenario) and contract precondition 3; the record-partnership-decision operation's input. |
| `mgmt-strategy-governance-1` | Does a research partnership with a university or the research community count as a strategic partnership needing the Management Team's agreement? Options: (a) yes, every research partnership; (b) only above a threshold or where it binds the corporation; (c) no, it stays in the Technical Team and Strategy is only informed. Raised by the Technical Team's Experimentation & Innovation agent; needs agreement from tech-experimentation-innovation. | The stages of tech:journey/research-partnership (stage 2 kept, made conditional or removed) and the outcome of that journey's Research partnership coordination specification. |
| `mgmt-strategy-governance-1` | When the partner is blocked in sanctions screening, does the partnership stop, or may negotiation go on while a match awaits Compliance's decision? | The stages of mgmt:journey/strategic-partnership-planning (whether stages 2 and 3 run in order or in parallel) and the specification's outcome. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Product Teams, Business Support Team, Technical Team, mgmt:subdomain/existing-investor-relations | mgmt:subdomain/strategy | A potential strategic partner brought by a team or an investor (journey trigger). The only Existing investor relations to Strategy row carries investor feedback. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/compliance | The potential partner, for sanctions and export screening, and the result back (journey stage 2). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/enterprise-risk | The risk a planned partnership carries (journey stage 2). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | bss:subdomain/contract-support | The partnership to be negotiated and drafted, and the draft terms back (journey stage 3). Business Support's rows to the Management Team run to Governance and Procurement only. |
| `mgmt-strategy-governance-1` | tech:subdomain/technology-research-experiments | mgmt:subdomain/strategy | A proposed research partnership for alignment with strategic partnerships, and the answer back (tech:journey/research-partnership stage 2); already reported by the Technical Team. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether antitrust or competition rules bear on an alliance between Durion and another company, including what may be shared with a potential partner before agreement. | US federal and the states involved (not listed); then Canada (federal) | Regulator guidance on collaborations among competitors (US federal antitrust agencies; Canada's Competition Bureau) |
| `mgmt-strategy-governance-1` | Who may bind a Delaware corporation to a partnership agreement, and whether the board must approve one. | US, Delaware | Delaware General Corporation Law and Durion's corporate documents (bylaws, board resolutions), not yet in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | None found with related agents. The Technical Team's journey tech:journey/research-partnership uses this capability at stage 2 on the question whether a research partnership is a strategic partnership; the Management side has no recorded answer either, so the two maps do not contradict each other (raised under for_steward). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether a partnership agreement counts as a contract above a team's delegated limit, and whether the board approves a partnership; already open in the above-limit signature entry (question 5). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What a partnership plan holds, how long it is kept, and whether the partner profile holds personal data (contact persons, owners); flagged personal_data true in the tool design until decided. Needs bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether 'alliances and joint plans' from partnership planning should be a typed input to Strategic theme setting (its contract takes them from the external party, 'when there is any'); no edge reported. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The external-party row 'Strategic partners / Strategy / Alliances, joint plans / Two-way' has no cross-domain contract; no precedent exists for a contract with an external party. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which subdomain takes on a strategic partner after agreement when the matter comes back into scope. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Role question: whether the CEO alone takes a partnership forward, or the CTO for technology partners. | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-strategy-governance-1` | New policy mgmt:catalog/policy/strategic-partnerships-planned-up-to-agreement was written; a governed_by edge from the capability to it is for the main session. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
