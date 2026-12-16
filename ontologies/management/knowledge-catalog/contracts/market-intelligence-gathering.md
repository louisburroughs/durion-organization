---
id: mgmt:catalog/contract/market-intelligence-gathering
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/market-intelligence-gathering
graph_nodes: [mgmt:capability/market-intelligence-gathering]
sources:
  - mgmt:catalog/capability/market-intelligence-gathering
  - mgmt:catalog/specification/market-intelligence-gathering
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/strategic-theme-setting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)
---

# Market intelligence gathering: capability contract

Promises those who draft the corporate strategy that market intelligence and strategic account input are gathered and at hand as evidence, that nothing gathered is passed on as the strategy itself, and that gathering lets nothing out of the company past the disclosure gate.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Market intelligence | What industry analysts and associations report on the market | External party: industry analysts and associations, through an anti-corruption layer | no | when there is any |
| Strategic account input | What large clients and key accounts say that bears on strategy | The Product Team that holds the customer relationship (Strategy & Governance 2); no context-map row carries it yet | Open: whether it can name a person at a customer (entry, open question 4); held in Strategy | when there is any |
| Analytics methods and training | The research methods used to collect and interpret | Business analytics methods & training (Business Support Team); used by Strategy (Marketing & Analytics Enablement 12) | no | when gathering |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The gathered market intelligence | Market intelligence, collected and interpreted, as evidence | Strategy (`mgmt:capability/strategic-theme-setting`); the Chief technology officer and the Portfolio steward for interpretation | no |
| The gathered strategic account input | Strategic account input, as evidence | Strategy (`mgmt:capability/strategic-theme-setting`) | Open, as the input |

No output leaves the Strategy & Governance domain on a context-map row. A Product Team journey uses the capability; no row carries it (open question 2).

## Preconditions

None is recorded: no source names anything that must be true before intelligence is gathered. Which sources and how often are open (entry, open question 2).

## Guarantees

1. Market intelligence that is collected and interpreted is at hand in Strategy to inform the drafting of the corporate themes and goals ("Market intelligence is gathered and is at hand to inform strategy").
2. What is gathered is evidence: it is never passed on as the corporate themes and goals, and the choice remains the Management Team's ("Market intelligence informs the strategy and does not set it"; `mgmt:catalog/contract/strategic-theme-setting`, guarantee 4).
3. *Proposed.* Strategic account input is gathered in a conversation a person holds, and is recorded in Strategy ("Strategic account input is gathered by a person"; rests on the candidate mode).
4. Nothing about Durion is given to an outside party in gathering unless it has passed the disclosure gate; internal plans and the portfolio model are never exposed directly ("Gathering gives nothing out that has not passed the disclosure gate").
5. Input from a key account reaches Strategy only through the Product Team that holds the relationship (Strategy & Governance 2).
6. Gathering uses Business Support's research methods (Marketing & Analytics Enablement 12, recorded in `ontologies/business-support/domain-models/decisions-steward-survey.md`).

## Error behaviour

All codes below are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Market intelligence is asked for and none has been gathered | `mgmt.not-found.market-intelligence-not-gathered` | Nothing is returned in its place | Ask that it be gathered; drafting may go on without it ("when there is any") |
| *Proposed.* An outside source cannot be reached or does not deliver | `mgmt.provider-unavailable.market-source-not-available` | What was gathered before stays as it is; nothing is made up for the gap | Try again later, or go on with the other sources |
| Something about Durion would be given to an outside party and has not passed the disclosure gate | `mgmt.not-ready.market-exchange-not-cleared-at-disclosure-gate` | It does not leave the company (guarantee 4) | Take it through the disclosure gate |
| Gathered intelligence is to be passed on as the corporate themes and goals | `mgmt.not-permitted.market-intelligence-passed-on-as-strategy` | Nothing is passed on as themes and goals (guarantee 2) | Take it to the drafting of themes and goals as evidence |
| *Proposed.* Strategic account input is to be recorded that no person gathered from the key account | `mgmt.not-permitted.account-input-not-gathered-by-a-person` | Nothing is recorded as strategic account input (guarantee 3) | A person holds the conversation with the key account |
| *Proposed.* Which sources are gathered, how often, or what counts as a material change has to be known | `mgmt.undecided.market-intelligence-sources-and-frequency` | Open | Stop and raise the open question (entry, open question 2) |
| *Proposed.* Input from a key account would name a customer | `mgmt.undecided.key-account-input-route-and-customer-data` | Open: the route through the Product Team is settled (guarantee 5); whether a customer may be named is not | Stop and raise the open question (entry, open question 4) |
| *Proposed.* Outside material is to be kept, summarized or passed on and its licence terms are not known | `mgmt.undecided.market-material-licence-terms` | Open | Stop and raise the open question (entry, open question 8) |
| *Proposed.* Who reviews what AI has collected, and when, has to be known | `mgmt.undecided.market-intelligence-review` | Open | Stop and raise the open question (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: guarantee 4 (points 2 and 4).
- Guarantee 2 upholds the Strategic theme setting contract; no policy or invariant in the catalog states it.
- Guarantee 3 rests on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `mgmt:journey/corporate-strategy-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Market intelligence gathering | precedes | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Stage 1 before stage 5: the intelligence informs the drafting (guarantee 1). Not `requires`: theme setting takes it "when there is any" |

Not reported: an edge to Business Support's Analytics method library or Market and competitor research methods (same stage). The graph names Business Support as "source of analytics methods and training", the placement is settled (Marketing & Analytics Enablement 12), but no precondition rests on the methods.

## Links

- Capability entry: [`../capabilities/market-intelligence-gathering.md`](../capabilities/market-intelligence-gathering.md)
- Specification: [`../specifications/market-intelligence-gathering.feature`](../specifications/market-intelligence-gathering.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: steward survey, Strategy & Governance 2; Business Support steward survey, Marketing & Analytics Enablement 12 (analytics methods).
- Cross-domain contracts it relies on: none. The external parties connect through an anti-corruption layer and no contract is written for them; the Business Support row "Analytics methods and training" is owned on Business Support's side and has no contract yet.

## Open questions

1. No precondition could be written; see entry, open question 2.
2. `pt:journey/product-positioning` uses this capability, and no context-map row carries market intelligence from Strategy to a Product Team. Reported as a hand-over with no row.
3. Settled (Strategy & Governance 2): key-account input reaches Strategy through the Product Team that holds the relationship; no context-map row is written for it yet.
4. The hand-over of the gathered intelligence to Strategic theme setting stays inside Strategy; no cross-domain contract is needed.
