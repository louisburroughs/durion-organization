---
id: bss:catalog/contract/market-and-competitor-research-methods
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/market-and-competitor-research-methods
graph_nodes: [bss:capability/market-and-competitor-research-methods]
sources: [bss:catalog/capability/market-and-competitor-research-methods, bss:catalog/specification/market-and-competitor-research-methods, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-04, bss4-077)]
---

# Market and competitor research methods: capability contract

Promises a team approved methods for sizing a market and analysing competitors and substitute products for its own product, and the Management Team the same methods for its corporate market intelligence (Marketing & Analytics Enablement 12). It sits in Marketing methods & training. Business Support supplies methods, not research: it makes no team's study.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks a research method, or that one no longer fits | Marketing, Business analytics (Product Team); Strategy (Management Team; decided, Marketing & Analytics Enablement 12; the context-map row carries the methods out to Strategy, and no row carries a need back, entry, open question 2) | no | when a method is drafted or revised on a team's need; picking a method up needs no request |
| Analysis methods for what the research produces | Which analytics methods fit the market and customer data a study produces | Business analytics methods & training (candidate role `bss:role/analytics-methods-steward`, same domain) | no | when a method is drafted or revised |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Market and competitor research methods | The approved methods; no study, market size or finding about any competitor | Marketing, Business analytics (Product Team); Strategy (Management Team; Marketing & Analytics Enablement 12, on the row "Market and competitor research methods, for Strategy"). Whether they are published through the Marketing method library is open (entry, open question 3) | no |
| *Proposed.* Proposed method awaiting approval | A drafted new or revised method | Marketing methods steward | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking a method up needs no request and no approval (scenario "A team studies its own market with the methods").
2. *Proposed.* For a method to be provided: the Marketing methods steward has approved it (scenario "A team studies its own market with the methods"; graph mode, candidate).

## Guarantees

1. A team that picks the methods up holds approved methods and makes its own study with them; no team needs an approval to use them (scenario "A team studies its own market with the methods").
2. Business Support makes no market or competitor study for a team; the study stays the team's own work (scenario "Business Support supplies methods, not research").
3. *Proposed.* A draft that is not approved is never among the methods provided (scenario "A method that is not approved is not provided").
4. The Management Team uses the approved methods itself for its corporate market intelligence, with no approval; Business Support makes no study for it (scenario "The Management Team gathers its own corporate market intelligence with the methods"; Marketing & Analytics Enablement 12).
5. A method is revised only through a new approved release, and retired only by an approved retire mark at a scheduled method library review; a method marked to revise stays as last approved until the revision is approved, and a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (Marketing & Analytics Enablement 4; third open register, P-02, draft). Which capability carries the review marks for these methods follows open question 2. No scenario states this yet.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A research method is looked for and none is approved for the need | `bss.not-found.no-research-method-published` | Nothing is presented as a method | Raises the method need; its own study does not wait on the method |
| *Proposed.* A drafted method is to be relied on and the Marketing methods steward has not approved it | `bss.not-ready.research-method-not-approved` | Only approved methods are provided | Takes the draft to approval, or uses an approved method |
| *Proposed.* The Marketing methods steward declines a drafted method | `bss.declined.research-method-draft-not-accepted` | The draft does not stand | Changes the draft and proposes it again |
| Business Support is asked to produce a team's marketing, research or analysis | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods | Makes its own study; may ask for training or for help applying a method |
| *Proposed.* A method would state a legal limit on researching competitors or on using market and customer data, and no source says what it must state | `bss.undecided.legal-limits-of-competitor-research` | No method states a legal rule on a guess | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 2, error `bss.declined.marketing-and-analysis-stay-with-team`.
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2; no policy entry states them yet.
- Business Support steward-survey decision Marketing & Analytics Enablement 12: guarantee 4. Needs agreement from `mgmt-strategy-governance`.
- Business Support steward-survey decision Marketing & Analytics Enablement 4: guarantee 5.

## Related capabilities

Edges within `mgmt:journey/corporate-strategy-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/market-and-competitor-research-methods` | precedes | `mgmt:capability/market-intelligence-gathering` | The methods are selected before the Management Team uses them (`bss:journey/management-team-method-support`, stage 2 before stage 4). Not `requires`: no source makes a method a condition. The capability serves corporate market intelligence (Marketing & Analytics Enablement 12) |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/market-and-competitor-research-methods` | Both at stage 1; no source orders them. Written in the graph's direction |

## Links

- Capability entry: [`../capabilities/market-and-competitor-research-methods.md`](../capabilities/market-and-competitor-research-methods.md)
- Specification: [`../specifications/market-and-competitor-research-methods.feature`](../specifications/market-and-competitor-research-methods.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: none exists for this hand-over. The row to Strategy (Marketing & Analytics Enablement 12) is now in both context maps; no cross-domain contract is written for it yet. The Product Team's side is `pt:catalog/contract/market-and-competitor-analysis`.

## Open questions

1. The row to Strategy (Marketing & Analytics Enablement 12) is now drawn in both teams' context maps (Business Support: "Marketing methods & training | Market and competitor research methods, for Strategy | Out to the team"; Management: "Business Support Team | Strategy | Market and competitor research methods"); it has no cross-domain contract yet (entry, open question 2). `bss.undecided.research-methods-for-corporate-market-intelligence` is retired (second open register, points confirmed, point 16).
2. Whether the methods are published through the Marketing method library (entry, open question 3).
3. Settled (Marketing & Analytics Enablement 4; second open register, points confirmed, point 16): revision through a new approved release, retirement by an approved mark at the scheduled review (guarantee 5); `bss.undecided.method-revision-or-retirement` is retired. Settled in the third open register (10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050); the review point is once a year from publication, and earlier if usage reports show no use for six months (P-03, bss3-051); the Marketing methods steward proposes and approves the mark for these methods (R-04, bss3-072). Settled in the fourth open register (R-04, bss4-077, draft): the Marketing methods steward sets the review date, recording it at publication and bringing it forward when usage reports show six months without use. Still open: which capability marks these methods at the review (open question 2).
4. Legal limits on competitor research and on the use of market and customer data (entry, open question 5). United States federal and state law first, the states not listed; Canada after.
5. Help with applying a method has no input, output or guarantee here: its boundary is not defined (entry, open question 6).
