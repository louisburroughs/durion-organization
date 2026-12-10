---
id: bss:catalog/contract/recruiting-partner-search
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/recruiting-partner-search
graph_nodes: [bss:capability/recruiting-partner-search]
sources: [bss:catalog/capability/recruiting-partner-search, bss:catalog/specification/recruiting-partner-search, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 11), ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)]
---

# Recruiting partner search: capability contract

Promises a team that asks for it the outside recruiting partners that fit its hiring need, so the team can choose one. It sits in Recruiting partner sourcing. The choice is the team's.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request to find recruiting partners | That a team wants outside help to fill a hiring need | Membership & hiring (Product Team); *Proposed:* the sources name the team, not the subdomain | no | always |
| Hiring need | What the team needs filled; what makes a partner "fit" is Open (entry, open question 1) | The requesting team | no | always |
| Sourcing advice | The same advice as for any other outside service, including any vendor the Management Team's Procurement already holds | Sourcing & purchasing advice (Procurement Advisory), back to Recruiting partner sourcing (People Enablement 11) | no | always |
| Partner services on offer | What partners and agencies offer | Recruiting partners & agencies (external party, through an anti-corruption layer) | no | always |
| Check results for a partner who will handle personal data | The privacy impact check and vendor security check results, under the requirements the data classification sets | Data Management & Security: Privacy & data protection (`bss:capability/data-protection-impact-checks`) and Security policy & risk, which holds the vendor check and signs off its result (`bss:capability/vendor-security-requirements`; open register bss-041; second confirmation cycle, C-27) | no | before the team chooses such a partner (Data Management & Security 12); how they travel on to the team is open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Fitting recruiting partners, with the sourcing advice | The partners that fit the need, each recommendation approved by the candidate role `bss:role/recruiting-partner-liaison`, with the sourcing advice and any fitting vendor already held, in one hand-back (People Enablement 11) | The requesting team | no |
| Partner requirements | What the team needs from a partner | Sourcing & purchasing advice | no |
| Notice that no partner fits | That the search found none | The requesting team | no |

## Preconditions

1. The team has a hiring need it wants outside help to fill (scenario "A team is shown recruiting partners that fit its hiring need").
2. The team has asked Business Support to find recruiting partners (same scenario).

## Guarantees

1. The team holds the recruiting partners that fit its need, each recommendation approved; the choice of partner is the team's (scenario "A team is shown recruiting partners that fit its hiring need").
2. The partner requirements go to Sourcing & purchasing advice, and the team receives the same sourcing advice as for any other outside service, through Recruiting partner sourcing, in one hand-back with the fitting partners (scenario "Partners are sourced with the same advice as any other service"; People Enablement 11).
3. If no partner fits, the team is told, and Business Support helps it look for another way to fill the need; it does not simply say no (scenario "No partner fits the need"; domain map, Purpose).
4. Business Support does not choose the partner and does not buy (domain map, Decisions from review, "Who buys, and who advises?").
5. A vendor the Management Team's Procurement already holds that fits the need is listed among the fitting partners; the team may choose it but need not (scenario "A vendor Procurement already holds is listed and the team need not choose it"; People Enablement 11).
6. The search and the recommendation do not wait for the privacy impact check or the vendor security check; those are conditions of engaging a partner who handles personal data (`bss:capability/recruiting-partner-engagement-support`; People Enablement 10).
7. For a partner who will handle personal data, the check results are known before the team chooses; the team's choice of such a partner comes after the checks (scenario "The checks come before the team's choice of a partner who will handle personal data"; Data Management & Security 12).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The search finds no partner that fits | `bss.not-found.no-fitting-recruiting-partner` | The team is told; help to find another way to fill the need is given | Works with Business Support on another way, or changes the need and asks again |
| A partner's fee cannot be tested against the outside-buying limit because the limit has no value | `bss.undecided.delegated-limit-values` | Partners are still shown; nothing says which the team may buy within its limits | Raises the open question (known gap in `CLAUDE.md`) |

## Rules enforced

No rule entry of People Enablement's own (entry, "Rules it depends on"). The rules it leans on are not yet catalog entries:

- "Recruiting partners are sourced like any other vendor" (context map, People Enablement → Procurement Advisory, customer-supplier): guarantee 2. Owned in Procurement Advisory.
- The team chooses and buys within limits the Management Team sets (domain map, Decisions from review): guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/recruiting-partner-engagement-support` | The entry ends with the team's choice; "engaging the chosen partner is" engagement support. No source says a team cannot choose a partner without a search, so it is not `requires` |
| `bss:capability/recruiting-partner-search` | parallel_with | `bss:capability/preliminary-candidate-screening` | Both at stage 4; neither needs the other's output |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3 of `bss:journey/recruiting-partner-engagement`; the guidance explains the check there. Already in the graph |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements` | Stage 2 before stage 3 of `bss:journey/recruiting-partner-engagement` (stage 1 before stage 3 of `bss:journey/recruiting-partner-sourcing-advice`). The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`. *Confirmed 10 December 2026 (C-27 A, C-31 B); for the graph* |

## Links

- Capability entry: [`../capabilities/recruiting-partner-search.md`](../capabilities/recruiting-partner-search.md)
- Specification: [`../specifications/recruiting-partner-search.feature`](../specifications/recruiting-partner-search.feature)
- Rules: none in the catalog yet (see Rules enforced).
- Decisions: Business Support domain map, Decisions from review, "Who buys, and who advises?" and "Who sets the limits for outside buying, delegated signature and team pricing?".
- Cross-domain contracts it relies on: none can be written. See open question 1.

## Open questions

1. **No context-map row links Recruiting partner sourcing to the Product Teams.** The Business Support and Product Team context maps show rows for "people-practice training" and "screened candidates" only; the nearest row, "sourcing and vendor advice", belongs to Sourcing & purchasing advice and Purchasing & outside services. Stage 4 of `pt:journey/member-hiring` nonetheless uses this capability at a team's request. No cross-domain contract is written for it.
2. What makes a partner "fit" a need (entry, open question 1).
3. *Decided 7 December 2026 (People Enablement 10):* the checks are conditions of engaging, not of the search (guarantee 6). *Decided 7 December 2026 (Data Management & Security 12):* they come before the team's choice (guarantee 7). Still open: how the results travel to the team (no context-map row or contract yet), and the error code for a choice asked for before the results are known.
4. Whether a partner must hold a licence or registration to place candidates: outside law not in the RAG; US states and Canadian provinces not listed (entry, open question 4).
