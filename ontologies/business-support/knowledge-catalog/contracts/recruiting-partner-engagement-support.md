---
id: bss:catalog/contract/recruiting-partner-engagement-support
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/recruiting-partner-engagement-support
graph_nodes: [bss:capability/recruiting-partner-engagement-support]
sources: [bss:catalog/capability/recruiting-partner-engagement-support, bss:catalog/specification/recruiting-partner-engagement-support, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md]
---

# Recruiting partner engagement support: capability contract

Promises a team that has chosen a recruiting partner help to engage it, through to agreed terms and a signed contract. It sits in Recruiting partner sourcing. The team is the buyer.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for help engaging a partner | That the team has chosen a partner and wants help engaging it | Membership & hiring (Product Team); *Proposed:* the sources name the team, not the subdomain | no | always |
| The chosen partner | Which recruiting partner the team chose (a business, not a person) | The requesting team | no | always |
| The partner's terms | What the partner offers and asks | Recruiting partners & agencies (external party, through an anti-corruption layer) | no | always |
| Partner contract draft | The drafted contract | Contract support (Legal), provided by a third-party expert service | no | always |
| Delegated signature and outside-buying limits | The limits a contract and an order must fit; values not yet defined | Governance (Management Team), published in Service catalog & service levels | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Agreed terms | The terms agreed with the partner | The requesting team | no |
| Signed partner contract | A contract in place with the partner | The requesting team; the partner | no |
| Contract for Management Team signature | A contract above the delegated limits | Governance (Management Team), by way of Contract support | no |

## Preconditions

1. The team has chosen a recruiting partner (scenario "A team engages the recruiting partner it chose").
2. The team has asked Business Support for help engaging it (same scenario).

## Guarantees

1. Terms are agreed and a signed contract with the partner is in place; from then on the partner is the team's vendor, which the team manages itself (scenario "A team engages the recruiting partner it chose").
2. A contract within the delegated signature limits is signed under that authority (scenario "A partner contract within delegated limits is signed under that authority").
3. A contract above the limits goes to the Management Team for signature, and the team is helped to get it there (scenario "A partner contract above delegated limits goes to the Management Team").
4. The Product Team places the order within its limits and the Management Team's Payables pays; Business Support does not buy (scenario "The team buys the partner's service").
5. Drafting and negotiating the contract sits in Contract support; this capability asks for that work and does not do it (entry, "Exceptions").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not chosen a partner | `bss.not-ready.recruiting-partner-not-chosen` | No engagement starts | Chooses a partner (with `bss:capability/recruiting-partner-search` if it wants), then asks again |
| It cannot be told whether the contract is within or above the delegated limits, because the limits have no values | `bss.undecided.delegated-limit-values` | No contract is signed on an assumed limit | Raises the open question (known gap in `CLAUDE.md`) |
| The partner stops before terms are agreed | Open | Open: no source covers it | Open |
| Contract support's third-party expert service cannot deliver the draft | Open: a code for Legal to define | Open | Open |

## Rules enforced

No rule entry of People Enablement's own (entry, "Rules it depends on"). The rules it leans on are not yet catalog entries:

- Contract signature: delegated authority within limits; above them, Management Team signature (domain map, Scope decisions): guarantees 2 and 3. Owned in Legal and the Management Team.
- The Product Team buys, Business Support advises, Payables pays (domain map, Decisions from review): guarantees 1 and 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/recruiting-partner-engagement-support` | Search ends with the team's choice; engagement starts from a chosen partner |

The specification of `bss:capability/preliminary-candidate-screening` has "a recruiting partner the team has engaged" sending a shortlist. That is the partner's output, not this capability's, so no edge to screening is reported.

## Links

- Capability entry: [`../capabilities/recruiting-partner-engagement-support.md`](../capabilities/recruiting-partner-engagement-support.md)
- Specification: [`../specifications/recruiting-partner-engagement-support.feature`](../specifications/recruiting-partner-engagement-support.feature)
- Rules: none in the catalog yet (see Rules enforced).
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Who buys, and who advises?", "Who sets the limits ...?" and "Is legal advice given in-house or by an outside expert service?".
- Cross-domain contracts it relies on: none can be written. See open question 1.

## Open questions

1. **No context-map row links Recruiting partner sourcing to the Product Teams** (see [`recruiting-partner-search.md`](recruiting-partner-search.md), open question 1). No cross-domain contract is written for this service.
2. The values of the outside-buying and delegated-signature limits (known gap in `CLAUDE.md`).
3. Who is the contracting party on Durion's side, and whether one partner contract can serve several teams (entry, open question 3).
4. What a partner contract must say about candidates' personal data: privacy requirements not written; outside law not in the RAG (entry, open question 4).
5. What happens when the partner withdraws, or Contract support's outside provider cannot deliver: no source.
