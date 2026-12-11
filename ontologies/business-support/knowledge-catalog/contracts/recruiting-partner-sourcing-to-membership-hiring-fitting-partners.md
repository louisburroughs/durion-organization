---
id: bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/recruiting-partner-sourcing
  to: pt:subdomain/membership-hiring
  carries: fitting recruiting partners with the sourcing advice and the check results; the agreed terms and the signed partner contract; the team's request for a search or for engagement help back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/recruiting-partner-sourcing, pt:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/recruiting-partner-search, bss:catalog/contract/recruiting-partner-search, bss:catalog/capability/recruiting-partner-engagement-support, bss:catalog/contract/recruiting-partner-engagement-support, pt:catalog/capability/member-selection-and-hiring, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 11; Data Management & Security 12; bss3-024, bss3-025), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-054, bss4-055, pt4-041), ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (pt4-041), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-054), ontologies/management/domain-models/reviews/open-register-5/round-1/pt-management.md (bss5-054, event ids)]
---

# Recruiting partner sourcing to Membership & hiring, fitting recruiting partners: cross-domain contract

Promises a Product Team that asks for it the outside recruiting partners that fit its hiring need, with the sourcing advice and the result of each check, in one hand-back, so the team can choose a partner itself. It also takes in the team's request for a search, or for help engaging the partner it chose. Written in the fourth open register (bss4-014), for the row decided in the third (bss3-025).

## Context-map link realized

- Business Support context map, Product Teams: "Recruiting partner sourcing | Fitting recruiting partners with the sourcing advice and the vendor check results (passed, not passed or not yet done; no assessment detail), to Membership & hiring; the team's request for a search or for engagement help back (open register 3, bss3-025) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Membership & hiring | Fitting recruiting partners with the sourcing advice and the vendor check results ...; the team's request for a search or for engagement help back (open register 3, bss3-025) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree. Both name only the vendor check result. The fifth open register (bss5-054) adds the agreed terms and the signed partner contract going back to Membership & hiring; the rows should say so (open question 3). The fourth open register (bss4-054, pt4-041) adds the privacy impact check result to the same hand-back; the rows should be widened to say "the check results (vendor and privacy)" (see open question 1).

## Owner

Recruiting partner sourcing (Business Support Team, People Enablement) owns the meaning of "fitting recruiting partners" and of the hand-back. Membership & hiring (Product Team) is its customer and owns its request. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Fitting recruiting partners, with the sourcing advice | The partners that fit the team's hiring need, each recommendation approved, with the sourcing advice and any fitting vendor the Management Team's Procurement already holds (People Enablement 11). Event `bss:event/recruiting-partner-search/partner-recommendation-approved`, emitted by `bss:operation/recruiting-partner-search/approve-partner-recommendation` (a Proposal id, pt4-041) | no; partners are businesses. For a sole trader, the firm's trading name only (bss4-054) | When the recommendation is approved, after a request |
| Check results for each fitting partner who will handle personal data | The vendor security check and the privacy impact check, each as passed, not passed or not yet done, never the assessment's detail (bss3-025, bss4-054) | no | In the same hand-back as the fitting partners |
| Notice that no partner fits | That the search found none, with help to find another way to fill the need | no | When the search finds none |
| Agreed terms and signed partner contract | One notice once the contract is signed: a summary of the agreed terms and the contract record's reference, not the contract text (business documents). Event `bss:event/recruiting-partner-engagement-support/partner-contract-signed`, emitted by `bss:operation/recruiting-partner-engagement-support/record-signed-contract` (fifth open register, bss5-054) | no; partners are businesses. For a sole trader, the firm's trading name only (bss4-054) | When a contract within the delegated limits is signed |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request to find recruiting partners, with the hiring need | That the team wants outside help to fill a hiring need, and what it needs filled | no | To start a search; no request, no search. Event `pt:event/member-selection-and-hiring/partner-search-requested`, emitted by `pt:operation/member-selection-and-hiring/request-partner-search` (fifth open register, bss5-054; ids as `pt-management` proposed them) |
| Request for help engaging a partner, with the chosen partner | That the team has chosen a partner (a business, not a person) and wants help engaging it | no | To start engagement support. Event `pt:event/member-selection-and-hiring/partner-engagement-help-requested`, emitted by `pt:operation/member-selection-and-hiring/request-partner-engagement-help` (fifth open register, bss5-054) |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate: no source makes a search or engagement help a condition of hiring.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team) | Ask for a search or for engagement help, or not; read the hand-back in `pt:operation/member-selection-and-hiring/read-fitting-recruiting-partners` (pt4-041); choose a partner, or none, by the team's consensus; buy the chosen partner's service through Outside service contracting within its limits (P-31 and P-11, pt4-041) | Hand the choice of partner to Business Support |
| Recruiting partner sourcing | Search, recommend and hand back the fitting partners with the sourcing advice and the check results; help engage the partner the team chose | Choose the partner; buy; pass on any detail of a vendor or privacy assessment; engage a partner who will handle personal data before both checks are passed or the failure is covered as `recruiting-partner-engagement-support` precondition 3 allows |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Recruiting partner | Business Support | A business, not a person |
| Sourcing advice | Business Support | From Sourcing & purchasing advice, through Recruiting partner sourcing (People Enablement 11) |
| Vendor security check | Business Support | Held in Security policy & risk |
| Privacy impact check | Business Support | Held in Privacy & data protection |
| Selection (of a member) | Product Team | The team's consensus choice; a partner's shortlist never decides |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The search finds no partner that fits | `bss.not-found.no-fitting-recruiting-partner` | Works with Business Support on another way, or changes the need and asks again |
| The team asks for engagement help before it has chosen a partner | `bss.not-ready.recruiting-partner-not-chosen` | Chooses a partner, then asks again |
| A partner's fee cannot be tested against the outside-buying limit because the upper dollar cap has no value | `bss.undecided.delegated-limit-values` | Raises the open question; partners are still shown |

## Links

- Capability contracts on the Business Support side: [`recruiting-partner-search.md`](recruiting-partner-search.md); [`recruiting-partner-engagement-support.md`](recruiting-partner-engagement-support.md).
- Product Team side: the contract for `pt:capability/member-selection-and-hiring` (query `read-fitting-recruiting-partners`, pt4-041), written by the Product Team's agent.
- Check results read on: `bss:catalog/contract/vendor-security-requirements` and `bss:catalog/contract/data-protection-impact-checks`, read-only (bss4-055 A, bss4-054).
- Specifications: [`../specifications/recruiting-partner-search.feature`](../specifications/recruiting-partner-search.feature); [`../specifications/recruiting-partner-engagement-support.feature`](../specifications/recruiting-partner-engagement-support.feature).

## Open questions

1. Both maps' row label names only the vendor check result; the privacy impact check result travels in the same hand-back (bss4-054, pt4-041). The cartographer should widen the label in both maps to "the check results (vendor and privacy)".
2. *Decided 11 December 2026 (fifth open register, bss5-054):* the Product Team's request events are `partner-search-requested` and `partner-engagement-help-requested` (`pt-management`'s ids). They warn 'consumed, not emitted' until the Product Team's operations emit them.
3. *Decided 11 December 2026 (fifth open register, bss5-054):* the row also carries the agreed terms and the signed partner contract back, as one notice `bss:event/recruiting-partner-engagement-support/partner-contract-signed`. The cartographer widens the row label in both maps. The same service for the Management Team's Membership & hiring (bss5-055 A) is a new row with no contract of its own yet.
4. The event id `bss:event/recruiting-partner-search/partner-recommendation-approved` is a Proposal (pt4-041) until the contract is agreed.
5. Whether a partner must hold a licence or registration to place candidates is outside law not in the RAG (US states and Canadian provinces not listed).
