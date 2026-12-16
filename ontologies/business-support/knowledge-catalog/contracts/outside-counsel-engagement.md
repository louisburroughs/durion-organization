---
id: bss:catalog/contract/outside-counsel-engagement
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/outside-counsel-engagement
graph_nodes: [bss:capability/outside-counsel-engagement]
sources: [bss:catalog/capability/outside-counsel-engagement, bss:catalog/specification/outside-counsel-engagement, bss:catalog/policy/legal-advice-from-third-party-expert-service, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 2)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17)", "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-105)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-02, P-05, P-31)"]
---

# Outside counsel engagement: capability contract

Promises whoever needs expertise the Legal domain does not hold that an external law firm's specialist advice reaches them in Durion's own terms, on a brief a person holding the role has given the firm; and promises that counsel for a dispute or litigation is never instructed here. It sits in Regulatory & compliance advisory. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The specialist need | The question or draft that needs expertise the Legal domain does not hold | Regulatory & compliance advisory; Contract support (specialist drafting); Intellectual property support (specialist IP advice and filings) (graph, contributing roles) | Open: yes where the question identifies a person (entry, open question 7) | always |
| The chosen remedy | That the Business Support Team chose outside help for a capacity shortfall | Team Management (`bss:journey/capacity-shortfall-response`, stage 3). Open: no context-map row carries it (entry, open question 3) | no | in the capacity journey |
| The outside-buying limit | The limit as published in the service catalog | Service catalog & service levels; set by the Management Team | no | For every engagement, tested at the purchase stage before it (Service Management 1; Q-105). No separate Business Support limit; above it, the above-limit route (P-05, third open register). Its form is set (P-31); the dollar cap waits for the first operating budget |
| The completed purchase | That Business Support bought the firm's services from its own team budget, against the published outside-buying limit, through the purchase stage (sourcing advice on request, contract, signature routing) | Team budget & profit-share allocation (Business Support); in a capacity shortfall, the purchase stage of `bss:journey/capacity-shortfall-response` (Service Management 1); otherwise the same route for Business Support's own legal work (Q-105). The Regulatory advisor decides the need and buys (The Board, R-02, bss3-070) | no | always, before the engagement |
| The firm's advice | The specialist advice or drafting, in the firm's own terms | External party: external law firms (context map, section 3) | Open, as the need | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The brief | The question as put to the firm, and what is asked of it | External party: external law firms | Open, as the need |
| The translated advice | The firm's specialist advice in Durion's own terms | The one who needs it: Regulatory & compliance advisory, Contract support or Intellectual property support (one domain, a shared model). Open beyond the Legal domain (entry, open question 10) | no |
| *Proposed.* The record of the engagement | Which need was briefed, that a person holding the role instructed the firm, and that advice came back | Regulatory & compliance advisory. Open: whether and how long it is kept | no |

## Preconditions

1. A question or draft needs expertise the Legal domain does not hold, and the need is stated (entry, "Starts when"; scenario "Specialist advice from an external law firm is given in Durion's own terms").
2. The need is not counsel for a dispute or litigation (scenario "Counsel for a dispute or litigation is not instructed here").
3. Before anything is put to a firm: a person holding the Regulatory advisor role instructs it (scenario "An external law firm is instructed only by a person holding the role").
4. In the capacity journey: the Business Support Team has chosen outside help as the remedy, by consensus (`bss:capability/consensus-decision-making`; scenario "In a capacity shortfall outside counsel follows the team's choice of remedy"). It does not apply where the capability is used in another journey.
5. Business Support has bought the firm's services itself, for its own legal work (advice, drafting and IP work), from its own team budget (Team budget & profit-share allocation) and against the published outside-buying limit, through a purchase stage (sourcing advice on request, contract, signature routing) before the engagement; the same in or out of a capacity shortfall (Service Management 1; second confirmation cycle, Q-105; scenarios "In a capacity shortfall Business Support buys outside counsel from its own budget before the engagement" and "Outside a capacity shortfall Business Support buys outside counsel for its own legal work the same way"). Procurement Advisory gives sourcing options advice, quote comparison and vendor selection guidance on request only, buys nothing and confirms no spend. The limit is the Management Team's outside-buying limit, with no separate Business Support limit (P-05), and its dollar cap is not set yet; the Regulatory advisor decides the need and buys (R-02, bss3-070).
6. The engagement is started by a person holding the role of the capability that owns the service (the Regulatory advisor); the Business Support work coordinator only coordinates (Service Management 2; scenario "The owning role starts the engagement and the work coordinator only coordinates").

## Guarantees

1. The one who needs it has the external law firm's specialist advice in Durion's own terms (scenario "Specialist advice from an external law firm is given in Durion's own terms").
2. The firm's own terms are translated at the edge and never become Business Support's model; the legal judgement in the advice is the firm's and none is added in translation (same scenario; context map, section 3; graph, mode reason "Not legal advice itself").
3. Nothing is put to an external law firm unless a person holding the role instructs it (scenario "An external law firm is instructed only by a person holding the role").
4. Counsel for a dispute or litigation is never instructed here; such a need is referred to the Management Team's Disputes & claims, and a matter that becomes a claim during an engagement passes there (Risk & Compliance 14; Q-105; scenarios "Counsel for a dispute or litigation is not instructed here" and "A matter that becomes a claim passes to Disputes & claims"). The "one counsel relationship" of People Enablement 17 is Business Support's advisory one; disputes and inquiries keep their own route.
5. In a capacity shortfall it follows the team's choice of remedy and does not make it (scenario "In a capacity shortfall outside counsel follows the team's choice of remedy").
6. It pays nobody and sets, changes or waives no limit: payment sits in the Management Team's Payables and the limits are the Management Team's (entry, "Ends when" and Exceptions; no scenario of its own).
7. In a capacity shortfall outside counsel may take more of the work, but never stands in for the Business Support roles: a person holding a Business Support role still instructs it and approves its work, and cover for that role is the team's own capacity planning (Legal 17; scenario "In a capacity shortfall outside counsel takes more of the work and never stands in for the roles").
8. In a capacity shortfall, a firm that does not deliver returns the matter to the team's choice of remedy (stage 3 of `bss:journey/capacity-shortfall-response`); no advice is written in its place (Service Management 2; scenario "A firm that does not deliver returns the matter to the choice of remedy").

9. Counsel for a financing is never instructed here; the need is referred to Finance & Investor Relations, where one named subdomain instructs it through Corporate purchasing, and Legal advises that subdomain on request without instructing (open point 5; scenario "Counsel for a financing is not instructed here").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The need is not stated clearly enough to brief a firm | `bss.not-ready.specialist-need-not-stated` (*new*) | Nothing is put to a firm. *Proposed shape:* no scenario covers it | States the question or draft and what is asked, then asks again |
| The need is for counsel on a dispute or litigation | `bss.declined.dispute-counsel-instructed-from-disputes-claims` (*new*) | No firm is instructed here (guarantee 4) | Takes the need to the Management Team's Disputes & claims |
| The need is for counsel on a financing | `bss.declined.financing-counsel-instructed-from-finance-investor-relations` (*new*) | No firm is instructed here (guarantee 9) | Takes the need to the named instructing subdomain of Finance & Investor Relations |
| A brief is to go to a firm and no person holding the role has instructed it | `bss.not-permitted.law-firm-instructed-without-role-holder` (*new*) | Nothing has been put to the firm (guarantee 3) | Takes the brief to a person holding the Regulatory advisor role |
| The firm does not deliver its advice | `bss.provider-unavailable.external-law-firm-not-delivered` (*new*) | No advice is passed on, and none is written in its place (guarantee 2). In a capacity shortfall the matter returns to the choice of remedy (guarantee 8); *Proposed:* elsewhere, open | In a capacity shortfall, the team chooses a remedy again (stage 3); *Proposed:* elsewhere, open (entry, open question 9) |
| *Proposed.* Translated advice is asked for and none is recorded for the need | `bss.not-found.no-specialist-advice-recorded` (*new*) | Nothing is returned | Checks whether a firm was briefed |
| *Proposed.* The fee cannot be tested against the outside-buying limit because the limit has no value | `bss.undecided.delegated-limit-values` | Nothing is assumed about the limit | Stops and raises the open question |
| *Proposed.* The brief would carry a person's identity to the firm | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 7) |
| Outside help is asked for to stand in for the Legal domain's own roles in a capacity shortfall | `bss.declined.outside-counsel-as-capacity-stand-in` (replaces `bss.undecided.outside-counsel-as-capacity-remedy`) | No instruction or approval moves to the firm (guarantee 7) | Keeps instruction and approval with a Business Support role; finds cover in Team capacity planning |

## Rules enforced

- Business Support domain map, Decisions from review, "Does the Legal domain run disputes and litigation?", and the Management domain map's decision on who instructs outside counsel in disputes: precondition 2, guarantee 4 and the declined error. A recorded decision; no catalog rule states it yet.
- Context map, section 3 (anti-corruption layer): guarantee 2. Not a catalog rule.
- Guarantee 3 rests on the accepted entry (Exceptions, "A person holding the role instructs the firm") and a decided scenario, not on a catalog rule.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: related, not enforced here. Whether an external law firm is that service is the policy's open question 1.

## Related capabilities

Only edges to capabilities of `bss:journey/capacity-shortfall-response`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-decision-making` | precedes | `bss:capability/outside-counsel-engagement` | Stage 3, "Choice of remedy", before stage 4, "Reallocation or outside help". Not `requires`: precondition 4 holds only in this journey, and the capability is used in five others with no choice of remedy |
| `bss:capability/team-capacity-planning` | precedes | `bss:capability/outside-counsel-engagement` | Stage 3 before stage 4. Order only |
| `bss:capability/outside-counsel-engagement` | requires | `bss:capability/signature-routing` | Steward survey Service Management 1: outside help is bought through a purchase stage (sourcing advice, contract, signature routing) before the engagement; the provider is under a signed contract first |
| `bss:capability/outside-counsel-engagement` | triggers | `bss:capability/consensus-decision-making` | Steward survey Service Management 2: a provider that does not deliver returns the matter to the choice of remedy (stage 3) |

No edge is reported to `bss:capability/responsibility-allocation` or `bss:capability/external-coach-engagement`, which share stage 4: they are other remedies, and no source orders them. None is reported to the capabilities of stage 5 (`bss:capability/staffing-needs-identification`, `bss:capability/vacancy-definition`): hiring "where the shortfall is lasting" is another remedy, not a step that outside help leads to.

## Links

- Capability entry: [`../capabilities/outside-counsel-engagement.md`](../capabilities/outside-counsel-engagement.md)
- Specification: [`../specifications/outside-counsel-engagement.feature`](../specifications/outside-counsel-engagement.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md) (related)
- Decisions: Business Support domain map, Decisions from review, "Does the Legal domain run disputes and litigation?"; "Which Management subdomain holds disputes and litigation?"; Scope decisions, "Buying services from outside"
- Cross-domain contracts it relies on: none exists. The external-party rows "External law firms | Regulatory & compliance advisory | specialist advice | Two-way" (and the two like it for Contract support and Intellectual property support) have no contract.

## Open questions

1. *Closed by Legal 17:* outside counsel may take more of the work and never stands in for the roles (guarantee 7).
2. *Closed by Service Management 1 and, outside a shortfall, by Q-105 (second confirmation cycle, 10 December 2026):* Business Support buys outside counsel for its own legal work from its own team budget, against the published outside-buying limit, through a purchase stage before the engagement; signature routing decides who signs. `bss.undecided.outside-counsel-buying-and-budget` is retired with no replacement. *Which role buys: answered by The Board (R-02, bss3-070, third open register):* the Regulatory advisor. The limit's dollar figure stays `bss.undecided.delegated-limit-values` until The Board sets the cap (P-31).
3. No context-map row carries the chosen remedy from Team Management to the Legal domain (entry, open question 3).
4. Whether an external law firm is the third-party expert service, and whether this capability is the one that puts that service in place (entry, open question 4).
5. Personal data in a brief (entry, open question 7).
6. Whether a Product Team, the Technical Team or the Management Team may ask for outside counsel through this capability (entry, open question 10).
7. What happens when the firm cannot deliver; whether the advice is kept (entry, open questions 8 and 9).
8. Outside law on engaging lawyers and on the confidentiality of advice passed on: no source in the RAG (US states first, then Canada).
