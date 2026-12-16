---
id: mgmt:catalog/contract/industry-and-analyst-relations
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/industry-and-analyst-relations
graph_nodes: [mgmt:capability/industry-and-analyst-relations]
sources:
  - mgmt:catalog/capability/industry-and-analyst-relations
  - mgmt:catalog/specification/industry-and-analyst-relations
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/contract/market-intelligence-gathering
  - mgmt:catalog/contract/corporate-communications
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journey)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
---

# Industry and analyst relations: capability contract

Promises industry analysts and industry groups, and the corporation, that what they are told in Durion's name has passed the disclosure gate, never exposes internal plans or the portfolio model directly, and is given by a person; and promises Strategy that what analysts and associations tell Durion arrives as market intelligence in Durion's own terms. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter for a briefing | What is to be said in the corporation's name to industry analysts or an industry group | Strategy & Governance (shared kernel); the subdomain whose matter it is. Open: no row brings a matter from another domain | *Proposed:* Open: depends on the matter | for a briefing |
| That the briefing has passed the disclosure gate | The outcome of the check against the disclosure policy and against obligations | Governance (`mgmt:capability/disclosure-policy`), whose one decision takes Compliance's check (`mgmt:capability/outbound-disclosure-compliance-check`) as an input (Strategy & Governance 10) | no | before a briefing is given |
| The approval of the briefing | None beyond the gate (Strategy & Governance 10) | Not applicable | no | not needed |
| What analysts and associations tell Durion | Their view of the market, as they give it | External party: industry analysts & associations (context-map row "Market intelligence", into the team; through an anti-corruption layer) | yes: the analyst's or representative's identity, kept in Strategy | when given |
| The relationship or participation | Which analysts and which trade or industry groups the corporation has a relationship with or takes part in. Open: who decides to join or leave (entry, open question 3) | Strategy | yes: contact details of analysts and representatives | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared briefing | A draft *Proposed:* prepared with AI help; never a briefing given | The role holder who will give it; the disclosure gate | no |
| The briefing given | What was said in the corporation's name, to which analysts or group, by which role | External party: industry analysts & associations. Open: no outward context-map row (entry, open question 2) | yes: the recipients; the role holder named |
| The withholding of a briefing | That a briefing is not given, and why | Strategy; the subdomain whose matter it is | no |
| The market intelligence received | What analysts and associations said, translated into Durion's terms | Strategy (`mgmt:capability/market-intelligence-gathering`; same subdomain, shared model) | no, once translated |
| The relationship record | Each relationship and participation, and each briefing given | Strategy | yes: analysts and representatives |

## Preconditions

1. For a briefing: there is something to say in the corporation's name to industry analysts or an industry group, and it is not under a product brand (journey trigger, "an industry briefing"; policy `outside-communications-in-the-corporations-name`, points 1 and 2).
2. For a briefing given: it has passed the disclosure gate ("A briefing that has not passed the disclosure gate does not leave the company"; disclosure gate policy, points 2 and 3; graph relation "the disclosure policy that briefings must pass").
3. For a briefing given: it does not expose an internal plan or the portfolio model directly ("Internal plans and the portfolio model are not exposed to analysts"; disclosure gate policy, point 4).
4. For market intelligence taken in: it comes from industry analysts or associations, through an anti-corruption layer (context-map row and design rule; "What analysts and associations tell Durion comes into Strategy as market intelligence").

## Guarantees

1. No briefing that has not passed the disclosure gate reaches analysts or an industry group ("A briefing that has not passed the disclosure gate does not leave the company").
2. Neither an internal plan nor the portfolio model reaches analysts or an industry group directly ("Internal plans and the portfolio model are not exposed to analysts").
3. A briefing is given, *Proposed:* and the relationships are held, by a person; *Proposed:* AI only helps prepare briefings and follow-ups ("A briefing that has passed the disclosure gate is given to analysts by a person"; graph mode reason).
4. Every briefing ends given or withheld with reasons, and is recorded ("A briefing that has passed the disclosure gate is given to analysts by a person"; journey outcome, "released through the right channel, or withheld with reasons"; journey stage 4, "Release and record").
5. What analysts and associations tell Durion is recorded in Strategy as market intelligence in Durion's own terms, and informs the strategy without setting it ("What analysts and associations tell Durion comes into Strategy as market intelligence"; Management glossary, "Market intelligence").
6. Nothing is said here under a product brand (policy `outside-communications-in-the-corporations-name`, point 2; entry, Exceptions).
7. A briefing a person gives needs nothing beyond the disclosure gate (Strategy & Governance 10).
8. Financial analysts sit in Existing investor relations, not here; this capability holds industry analysts and industry groups (Strategy & Governance 10).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.communication-not-cleared-at-disclosure-gate`, `mgmt.declined.internal-plan-or-portfolio-model-not-for-release`, `mgmt.declined.communication-withheld`, `mgmt.not-permitted.product-brand-communication`, `mgmt.undecided.communication-correction-or-withdrawal` and `mgmt.undecided.market-material-licence-terms` exist; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A briefing is to be given and has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing reaches the analysts or the group (guarantee 1) | Takes the briefing through the gate |
| A briefing would expose an internal plan or the portfolio model directly | `mgmt.declined.internal-plan-or-portfolio-model-not-for-release` | It is held back (guarantee 2) | Changes the briefing |
| The role holder decides the briefing is not to be given | `mgmt.declined.communication-withheld` | The briefing is withheld with reasons and recorded (guarantee 4) | Changes the briefing and brings it again, or drops it |
| A briefing under a product brand is asked of this capability | `mgmt.not-permitted.product-brand-communication` | Nothing is said in the corporation's name (guarantee 6) | The Product Team briefs under its own brand |
| *Proposed.* A briefing is to be given to analysts or an industry group, and no agreed link carries it out of the company | `mgmt.undecided.analyst-briefing-link-not-agreed` | Nothing is given on an assumed link | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The corporation is to join or leave a trade or industry group, and no rule says who decides or what it may commit to | `mgmt.undecided.industry-group-participation-decision` | No participation is started or ended on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Analyst or association material is to be kept, summarized or passed on and its licence terms are not known | `mgmt.undecided.market-material-licence-terms` | The material is not passed on | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A briefing already given is to be corrected or withdrawn | `mgmt.undecided.communication-correction-or-withdrawal` | The briefing stays as given and recorded | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A relationship, participation or briefing is asked about and none is recorded | `mgmt.not-found.industry-relationship-not-found` | Nothing is returned | Checks whether it was recorded in Strategy |

## Rules enforced

- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: preconditions 2 and 3, guarantees 1 and 2.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: precondition 1 and guarantee 6.
- Precondition 4 and guarantee 5 rest on the context-map design rule for external parties (no catalog entry). Guarantee 3 rests on the graph's mode reason (candidate), not on a catalog rule.
- No external constraint is enforced: no law on statements to analysts or on exchanges in trade and industry groups is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/corporate-communication-release`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Industry and analyst relations | requires | Disclosure policy (`mgmt:capability/disclosure-policy`) | Precondition 2: a briefing is given only once it has passed the disclosure gate, whose one decision is given in Disclosure policy (stage 2); graph relation "the disclosure policy that briefings must pass" |
| Industry and analyst relations | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Precondition 2: the gate is "in Governance and Compliance" (disclosure gate policy, point 2); Compliance's half is this check (stage 2). The gate gives one decision in Disclosure policy with this check as an input (Strategy & Governance 10) |

No edge to Corporate communications or Media relations: a briefing a person gives needs nothing beyond the gate (Strategy & Governance 10). The link to Market intelligence gathering (guarantee 5) is outside this journey and is not recorded as an edge here.

## Links

- Capability entry: [`../capabilities/industry-and-analyst-relations.md`](../capabilities/industry-and-analyst-relations.md)
- Specification: [`../specifications/industry-and-analyst-relations.feature`](../specifications/industry-and-analyst-relations.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md), [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md)
- Cross-domain contracts it relies on: none. The one context-map row with industry analysts & associations is an external party's input into Strategy; no row carries a briefing out.

## Open questions

1. Settled (Strategy & Governance 10): a briefing a person gives needs nothing beyond the gate.
2. *Settled* (Strategy & Governance 10): financial analysts sit in Existing investor relations (guarantee 8).
3. No outward row to industry analysts & associations (entry, open question 2).
4. Who decides participation in a trade or industry group, and what it may commit the corporation to (entry, open question 3).
5. Guarantee 3's clauses on AI help and on who holds the relationships rest on the mode.
6. Needs agreement from `mgmt-risk-compliance` (the Compliance half of the gate).
