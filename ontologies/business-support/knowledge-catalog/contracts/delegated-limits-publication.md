---
id: bss:catalog/contract/delegated-limits-publication
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/delegated-limits-publication
graph_nodes: [bss:capability/delegated-limits-publication]
sources:
  - bss:catalog/capability/delegated-limits-publication
  - bss:catalog/specification/delegated-limits-publication
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-05)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, P-17; C25)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-02, P-05)
---

# Delegated limits publication: capability contract

Promises whoever checks a contract against the delegated signature limit that the limit in the service catalog is the one the Management Team set; and promises the Management Team that Business Support publishes its limits and never sets, changes or waives one. Limited to the journey *Contract from request to signature* (`bss:journey/contract-request-to-signature`, stage 6). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The limit as set | A limit for outside buying, delegated contract signature or team pricing, as the Management Team set it | Governance, Management Team (`mgmt:capability/delegated-limit-setting`; context-map row "limits: outside buying, signature, pricing"); arrives as `mgmt:event/delegated-limit-setting/limits-set` on `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits` (Q-051 (4)) | no | always, to publish. Open: no limit has a value |
| *Proposed.* Explanatory wording | Words that explain a limit to those who rely on it | Open: the graph says "a person checks explanatory wording"; no source says who writes or checks it (open question 3) | no | Open |
| A wish to read a published limit | That a role checking a contract, a purchase or a price wants the limit. An input fact, not a request Business Support approves | In this journey: Delegated contract signatory (`bss:role/delegated-contract-signatory`) and Contract counsel (`bss:role/contract-counsel`), Contract support | no | when a limit is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published limits | The limits for outside buying, delegated contract signature and team pricing as they stand in the service catalog | Purchasing & outside services, Product Team (context-map row "service catalog, service levels"; cross-domain contract below). In this journey: Contract support (graph: "application of the delegated signature limits"; context-map row "Service catalog & service levels → Contract support, the published delegated signature limit", confirmed as the carrying row by open register bss-016) | no |

## Preconditions

1. The Management Team has set the limit to be published (`mgmt:capability/delegated-limit-setting`; policy, point 1; specification, first scenario). Open: no limit has a value.
2. The limit as set has reached Service catalog & service levels (context-map row "limits: outside buying, signature, pricing | Into Business Support"), as the event `limits-set` under `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits` (Q-051 (4); open question 2, closed).
3. A limit has been published before it is read (specification, second scenario).

## Guarantees

1. A published limit is the limit as the Management Team set it ("A limit the Management Team has set is published in the service catalog as it was set"; graph, reason for the mode, candidate).
2. The limits are published in the one service catalog every team uses, not in a list of their own (same scenario; domain map, Decisions from review, "Who sets the limits ...?").
3. A published limit is available to read, and reading it needs nobody's approval ("The delegated signature limit is there to read when a contract is checked against it"; context map, section 4 and design principle 2).
4. Publishing decides nothing about whether a contract is within a limit or who signs it (same scenario; `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`). The one check of a contract against the delegated signature limit sits in Contract support's Signature routing, which the other capabilities call; it reads the one limit published here, and routing a contract above the limit to Management Team signature is not an approval (decisions-steward-survey.md, Service Management 7, as amended in review; same as Legal 1).
5. Business Support never sets, changes or waives a limit by publishing it or otherwise ("Business Support does not set, change or waive a limit"; policy, points 1 and 2).
6. No separate limit for service credits and refunds is published; they fall under the published team pricing limit ("No separate limit is published for service credits and refunds"; policy, point 3).
7. *Proposed.* Nothing is published as a limit that the Management Team has not set: no value is assumed where none is defined (precondition 1; entry, open question 1). No scenario: what the catalog shows meanwhile is undecided.
8. Each limit (outside buying, delegated signature, team pricing) has one check, which other capabilities call and which reads the value published here; publishing holds no check of its own. Above a limit a team may plan the item, and the Management Team decides it, as for signature ("Each limit's one check reads the value published in the service catalog"; product-team decisions-steward-survey.md, Finance 11).
9. No separate limit is published for Business Support's own buying of outside help or an outside training programme: the one outside-buying limit the Management Team sets applies to every team, Business Support included, and above it the above-limit route applies ("Business Support buys outside help within the one outside-buying limit"; P-05, bss3-053, The Board, 10 December 2026). No figure is given; the limit's value stays open (guarantee 7).

## Error behaviour

`bss.undecided.delegated-limit-values` and `bss.undecided.catalog-change-announcement` exist in [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A limit is to be published or read and the limits have no values | `bss.undecided.delegated-limit-values` | Nothing is assumed about the limit (guarantee 7) | Stops and raises the open question |
| A limit is to be published and the limit as set has not reached Service catalog & service levels | `bss.not-ready.limit-not-received-from-governance` | Nothing is published; the published limits stay as they were | Has the limit set and passed on in Governance (Delegated limit setting), then asks again |
| A limit is read and none has been published | `bss.not-found.limit-not-published` | Nothing is returned in its place | Asks again once the limit is published; no limit is assumed meanwhile |
| Business Support is asked to set, change or waive a limit | `bss.not-permitted.limit-set-only-by-the-management-team` | The published limits stay as the Management Team set them (guarantee 5) | Takes the matter to Governance, where the limits are set |
| A separate limit for service credits and refunds is to be published | `bss.declined.no-separate-limit-for-credits-and-refunds` | None is published; credits and refunds fall under the team pricing limit (guarantee 6) | Reads the team pricing limit |
| *Proposed.* Explanatory wording is to be published with a limit | `bss.undecided.limit-explanatory-wording-check` | The limit itself is published as set (guarantee 1); nothing is promised about the wording | Stops and raises the open question (open question 3) |
| *Proposed.* Those who rely on a limit are to be told that it changed | `bss.undecided.catalog-change-announcement` | The limit is published; nothing is promised about a notice | Reads the published limits; raises the open question |
| *Proposed.* The published limits are to reach a Product Team subdomain other than Purchasing & outside services as an agreed message | `bss.undecided.published-limits-handover-message` | Open: no context-map row and no cross-domain contract carries it. The limits stay readable in the service catalog (guarantee 3). Contract support is no longer open: its row exists (open register bss-016) | Stops and raises the open question (open question 1) |
| *Proposed.* A published limit differs from what the Management Team told a team directly | `bss.undecided.limit-route-to-teams` | Nothing is assumed about which binds | Stops and raises the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: precondition 1; guarantees 2, 5 and 6; the two errors for a limit set outside Governance and for a separate credit and refund limit.
- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`, point 4, and `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, point 3: the delegated signature limit is set in Governance and published here; guarantee 4 leaves signing where those policies put it.
- Enable, don't gate (context map, design principle 2; no catalog entry yet): guarantee 3.
- Guarantee 1 rests on the specification's first scenario (decided, approval round 5c), not on a catalog rule.
- No external constraint is enforced: no law on delegated authority is in the RAG.

## Related capabilities

Edges inside `bss:journey/contract-request-to-signature` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Signature routing (`bss:capability/signature-routing`) | requires | Delegated limits publication | It checks "a contract against the delegated signature limits"; the limit it checks against is the published one (graph description; graph edge to Contract support, "application of the delegated signature limits"; stage 6). It holds the one limit check the other capabilities call (decisions-steward-survey.md, Service Management 7) |
| Delegated limits publication | parallel_with | Signing authority register (`mgmt:capability/signing-authority-register`) | Both are read in stage 6; one says how far delegated authority reaches and the other who may sign, and neither contract takes the other's result as a precondition |
| Delegated limits publication | precedes | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | Stage 6 comes before stage 7. Not `requires`: that contract's precondition 1 rests on Delegated limit setting, not on publication |

No edge to Contract signature routing (`pt:capability/contract-signature-routing`), which shares stage 6: it calls Signature routing (the edge from it, and from Outside service contracting, to Signature routing is `requires`; conflict 10) for the limit check rather than reading the published limit itself (decisions-steward-survey.md, Service Management 7), so it needs no edge to this capability. Delegated limit setting (`mgmt:capability/delegated-limit-setting`) makes precondition 1 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/delegated-limits-publication.md`](../capabilities/delegated-limits-publication.md)
- Specification: [`../specifications/delegated-limits-publication.feature`](../specifications/delegated-limits-publication.feature)
- Rules: [`../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md), [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Business Support domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" and "Is there a separate delegated limit for service credits and refunds?"; Scope decisions, "Contract signature" and "Buying services from outside".
- Cross-domain contracts it relies on: [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft), which lists the published limits as exposed to a Product Team. For the row from Governance, which the Management Team owns: [`mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits`](../../../management/knowledge-catalog/contracts/governance-to-service-catalog-service-levels-delegated-limits.md) (Management side; its event `limits-set` is consumed by `publish-limits`, Q-051 (4)).

## Open questions

1. The row to Contract support (Legal), whose Signature routing reads the delegated signature limit for the one check (Service Management 7), exists in the Business Support context map and needs no new row (open register bss-016). No context-map row carries the published limits to the Product Team's Pricing & subscriptions or Customer success & accounts; the graph names those only as relations. No cross-domain contract was written for them. The Product Team's Sales & customer contracts calls Signature routing for the limit check (same decision) and needs no row for the delegated signature limit.
2. *(Closed, second confirmation cycle, Q-051 (4), 10 December 2026.)* The row "limits: outside buying, signature, pricing" from Governance is realized by `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits`; its event `mgmt:event/delegated-limit-setting/limits-set` is consumed by `publish-limits`. Governance owns what is exposed.
3. The check of explanatory wording: who checks, and whether a limit is published before it (entry, open question 5). No input is required and no guarantee is written for it.
4. The Management context map also sends limits to Product Teams directly, and names a "spending" limit (entry, open questions 3 and 4).
5. The limits' values, and whether a limit differs by team or kind of contract (entry, open question 1). If a limit were set for one named person, the tables' "Personal data" columns would change. The fourth open register (11 December 2026) settled how the upper dollar cap is formed (P-03, mgmt4-063: a rule now; one purchase a team makes alone may not exceed the lower of P-31's 10% of the team's yearly budget and half of P-39's board line, and the same dollar figure caps one discount and one customer's credits and refunds over 12 months; the Management Team sets it, K-18, and reviews it with each yearly budget) and what "one month's fees" means for the credit and refund limit (P-17: the customer's current monthly fee). These are the Management Team's rules: they reach this capability as part of the limit as set (`limits-set`) and are published as set (guarantee 1). No dollar figure exists until the Management Team sets one, so `bss.undecided.delegated-limit-values` still applies. The fifth open register (The Board, 11 December 2026) chose nothing more now (P-05, option A): the limits stay in relative form, and the dollar cap is set at the first operating budget (P-02, option A). Parked (C25): the P-31 row should name the Management Team, not The Board, as the body that sets the cap (K-18) before the cap is published here.
6. Whether a published limit passes through an approved catalog change (entry, open question 9). This contract follows the graph's mode: no approval.
7. Guarantee 7 has no scenario.
8. *(Closed, open register 2, point 23.)* `pt:tools/operations/product-purchasing` consumes `bss:event/delegated-limits-publication/published-limits` on `check-purchase-fit`. Inside Business Support, Signature routing reads the published limit by query (`read-published-limits`), not by event.
