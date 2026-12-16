---
id: bss:catalog/contract/recruiting-partner-search
status: accepted
steward: bss:role/recruiting-partner-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/recruiting-partner-search
graph_nodes: [bss:capability/recruiting-partner-search]
sources: [bss:catalog/capability/recruiting-partner-search, bss:catalog/specification/recruiting-partner-search, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 11), ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-054, bss5-055)]
---

# Recruiting partner search: capability contract

Promises a team that asks for it the outside recruiting partners that fit its hiring need, so the team can choose one. It sits in Recruiting partner sourcing. The choice is the team's.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request to find recruiting partners | That a team wants outside help to fill a hiring need | Membership & hiring (Product Team), as `pt:event/member-selection-and-hiring/partner-search-requested` (bss3-025; bss5-054); for the Management Team, its Membership & hiring (bss5-055 A) | no | always |
| Hiring need | What the team needs filled; *Proposed:* what makes a partner "fit" is Open (entry, open question 1) | The requesting team | no | always |
| Sourcing advice | The same advice as for any other outside service, including any vendor the Management Team's Procurement already holds | Sourcing & purchasing advice (Procurement Advisory), back to Recruiting partner sourcing (People Enablement 11) | no | always |
| Partner services on offer | What partners and agencies offer | Recruiting partners & agencies (external party, through an anti-corruption layer) | no | always |
| Check results for a partner who will handle personal data | The privacy impact check and vendor security check results, under the requirements the data classification sets | Data Management & Security: Privacy & data protection (`bss:capability/data-protection-impact-checks`) and Security policy & risk, which holds the vendor check and signs off its result (`bss:capability/vendor-security-requirements`; open register bss-041; second confirmation cycle, C-27). The vendor check result arrives as Security policy & risk's event `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, emitted by `approve-vendor-assessment-result`, read here as on the vendor security requirements contract (third open register, bss3-024; kept read-only, fourth open register, bss4-055 A). The privacy impact check result arrives as Privacy & data protection's event `bss:event/data-protection-impact-checks/privacy-check-result-approved`, emitted by `approve-privacy-check-result`, read as on the data protection impact checks contract; it names the partner (for a sole trader, the firm's trading name only), the result and the date (fourth open register, bss4-054) | no | before the team chooses such a partner (Data Management & Security 12); they travel on to the team in the same hand-back as the fitting partners (third open register, bss3-025) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Fitting recruiting partners, with the sourcing advice | The partners that fit the need, *Proposed:* each recommendation approved by `bss:role/recruiting-partner-liaison`, with the sourcing advice and any fitting vendor already held, in one hand-back (People Enablement 11). For a partner who will handle personal data, the same hand-back gives each check's result as passed, not passed or not yet done, with no assessment detail (third open register, bss3-025) | The requesting team | no |
| Partner requirements | What the team needs from a partner | Sourcing & purchasing advice | no |
| Notice that no partner fits | That the search found none | The requesting team | no |

## Preconditions

1. The team has a hiring need it wants outside help to fill (scenario "A team is shown recruiting partners that fit its hiring need").
2. The team has asked Business Support to find recruiting partners (same scenario).

## Guarantees

1. The team holds the recruiting partners that fit its need, *Proposed:* each recommendation approved; the choice of partner is the team's (scenario "A team is shown recruiting partners that fit its hiring need").
2. The partner requirements go to Sourcing & purchasing advice, and the team receives the same sourcing advice as for any other outside service, through Recruiting partner sourcing, in one hand-back with the fitting partners (scenario "Partners are sourced with the same advice as any other service"; People Enablement 11).
3. If no partner fits, the team is told, and Business Support helps it look for another way to fill the need; it does not simply say no (scenario "No partner fits the need"; domain map, Purpose).
4. Business Support does not choose the partner and does not buy (domain map, Decisions from review, "Who buys, and who advises?").
5. A vendor the Management Team's Procurement already holds that fits the need is listed among the fitting partners; the team may choose it but need not (scenario "A vendor Procurement already holds is listed and the team need not choose it"; People Enablement 11).
6. The search and the recommendation do not wait for the privacy impact check or the vendor security check; those are conditions of engaging a partner who handles personal data (`bss:capability/recruiting-partner-engagement-support`; People Enablement 10).
7. For a partner who will handle personal data, the check results are known before the team chooses; the team's choice of such a partner comes after the checks (scenario "The checks come before the team's choice of a partner who will handle personal data"; Data Management & Security 12). The results reach the team in the same hand-back as the fitting partners, each as passed, not passed or not yet done, never with the assessment's detail (scenario "Check results go back with the fitting partners and without assessment detail"; third open register, bss3-025).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The search finds no partner that fits | `bss.not-found.no-fitting-recruiting-partner` | The team is told; help to find another way to fill the need is given | Works with Business Support on another way, or changes the need and asks again |
| *Proposed.* A partner's fee cannot be tested against the outside-buying limit because the limit has no value | `bss.undecided.delegated-limit-values` | Partners are still shown; nothing says which the team may buy within its limits | Raises the open question (known gap in `CLAUDE.md`) |

## Rules enforced

No rule entry of People Enablement's own (entry, "Rules it depends on"). The rules it leans on are not yet catalog entries:

- "Recruiting partners are sourced like any other vendor" (context map, People Enablement → Procurement Advisory, customer-supplier): guarantee 2. Owned in Procurement Advisory.
- The team chooses and buys within limits the Management Team sets (domain map, Decisions from review): guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/recruiting-partner-engagement-support` | The entry ends with the team's choice; "engaging the chosen partner is" engagement support. No source says a team cannot choose a partner without a search, so it is not `requires` |
| `bss:capability/preliminary-candidate-screening` | parallel_with | `bss:capability/recruiting-partner-search` | Both at stage 4; neither needs the other's output (written in the graph edge's direction, as in the screening contract) |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements-guidance` | Stage 2 before stage 3 of `bss:journey/recruiting-partner-engagement`; the guidance explains the check there. Already in the graph |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/vendor-security-requirements` | The search's stage before the check at stage 3 (stage 2 of `bss:journey/recruiting-partner-engagement`, stage 1 of `bss:journey/recruiting-partner-sourcing-advice`). The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`. *Confirmed 10 December 2026 (C-27 A, C-31 B); wording from the third open register, bss3-026 B* |

## Links

- Capability entry: [`../capabilities/recruiting-partner-search.md`](../capabilities/recruiting-partner-search.md)
- Specification: [`../specifications/recruiting-partner-search.feature`](../specifications/recruiting-partner-search.feature)
- Rules: none in the catalog yet (see Rules enforced).
- Decisions: Business Support domain map, Decisions from review, "Who buys, and who advises?" and "Who sets the limits for outside buying, delegated signature and team pricing?".
- Cross-domain contracts it relies on: [`recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md`](recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md) (fourth open register, bss4-014).

## Open questions

1. *Settled (third open register, bss3-025; fourth open register, bss4-014 and pt4-041):* the row "Recruiting partner sourcing to Membership & hiring" is drawn on both maps, and its cross-domain contract is written. The hand-back leaves `approve-partner-recommendation` as the event `bss:event/recruiting-partner-search/partner-recommendation-approved` (a Proposal id, pt4-041) and the Product Team reads it in `pt:operation/member-selection-and-hiring/read-fitting-recruiting-partners`. *Settled 11 December 2026 (fifth open register, bss5-054):* the request arrives as `pt:event/member-selection-and-hiring/partner-search-requested` (`pt-management`'s id). *Decided 11 December 2026 (fifth open register, bss5-055 A):* the same service runs on a new two-way row to the Management Team's Membership & hiring, the request going out from `mgmt:capability/team-hiring-within-procedures`; the row carries advice only, and Procurement's supplier risk result stays the one that counts. Still open: no cross-domain contract, request event or calling role is named for the Management Team's row.
2. What makes a partner "fit" a need (entry, open question 1).
3. *Decided 7 December 2026 (People Enablement 10):* the checks are conditions of engaging, not of the search (guarantee 6). *Decided 7 December 2026 (Data Management & Security 12):* they come before the team's choice (guarantee 7). *Decided 10 December 2026 (third open register, bss3-025):* the results travel to the team in the same hand-back as the fitting partners, as passed, not passed or not yet done, with no assessment detail; the vendor check result is read from `bss:event/vendor-security-requirements/vendor-assessment-result-approved` (bss3-024). *Decided 11 December 2026 (fourth open register, bss4-054 and bss4-055 A):* the privacy impact check result arrives as `bss:event/data-protection-impact-checks/privacy-check-result-approved`; both events are read citing their owners' capability contracts, with no separate People Enablement to Data Management & Security contract. Still open: no error code covers a choice asked for before the results are known.
4. Whether a partner must hold a licence or registration to place candidates: outside law not in the RAG; US states and Canadian provinces not listed (entry, open question 4).
