---
id: mgmt:catalog/contract/media-relations
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/media-relations
graph_nodes: [mgmt:capability/media-relations]
sources:
  - mgmt:catalog/capability/media-relations
  - mgmt:catalog/specification/media-relations
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/emergency-communications-coordination
  - mgmt:catalog/contract/corporate-communications
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
---

# Media relations: capability contract

Promises journalists, and the corporation, that what the press is told in Durion's name has passed the disclosure gate and is given by a person; that in a declared emergency the press is told only the message approved in Emergency communications coordination; and promises a Product Team that an enquiry about its product brand is referred to it, not answered here. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The media enquiry | What a journalist asks Durion for comment on, and about what (the corporation or a product brand) | External party: journalists (no context-map row; entry, open question 4). When a team member is approached directly: Open (journey gap; entry, open question 3) | yes: the journalist's identity and contact details, kept in Brand & corporate communications | always |
| That the answer has passed the disclosure gate | The outcome of the check against the disclosure policy and against obligations | Governance (`mgmt:capability/disclosure-policy`); Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). Open: how the halves combine | no | before an answer is given |
| The approved outside message for the press | What Durion says to the press about a declared emergency | Brand & corporate communications (`mgmt:capability/emergency-communications-coordination`; same subdomain, shared model) | no | in a declared emergency |
| The approval of the answer | None beyond the gate: a briefing or media answer a person gives needs nothing more (Strategy & Governance 10) | Not applicable | no | not needed |
| *Proposed.* The spokesperson for the enquiry | Which role speaks: the Chief executive officer for the corporation, the Chief technology officer for technology topics (graph; candidates). Open: who assigns, and other topics (entry, open question 2) | Brand & corporate communications | yes, once a named person gives the answer | before an answer is given |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted answer and spokesperson briefing | A draft prepared with AI help; never an answer given | The spokesperson; the disclosure gate | no |
| The answer given | What was said to the journalist in the corporation's name, by which role | External party: journalists (no row; entry, open question 4) | yes: the journalist; the spokesperson named |
| The declining of the enquiry | That the corporation does not comment, recorded | The journalist; Brand & corporate communications | yes: the journalist |
| The referred product-brand enquiry | An enquiry about a product brand, passed to the Product Team | Marketing (Product Team). Open: no context-map row (entry, open question 5) | yes: the journalist |
| The enquiry record | Each enquiry, its outcome (answered, declined or referred), and in a declared emergency what was said, for the review | Brand & corporate communications | yes: the journalist |

## Preconditions

1. A journalist has asked Durion for comment ("An enquiry about Durion is answered by a person..."; journey trigger).
2. For an answer: it has passed the disclosure gate ("An answer that has not passed the disclosure gate does not reach the journalist"; disclosure gate policy, points 2 and 3).
3. For an answer about a declared emergency: the message is the outside message approved for the press in Emergency communications coordination ("In a declared emergency the press is told only the approved outside message"; policy, point 3).
4. For an answer here: the enquiry is about the corporation, not a product brand ("An enquiry about a product brand is referred to the Product Team"; policy, point 2).

## Guarantees

1. Every enquiry ends answered, declined, or referred to the Product Team for its product brand, and is recorded (the first, third and fourth scenarios; journey outcome, candidate).
2. No answer that has not passed the disclosure gate reaches a journalist ("An answer that has not passed the disclosure gate does not reach the journalist").
3. In a declared emergency, the press is told only the approved outside message, and what was said is recorded for the review ("In a declared emergency the press is told only the approved outside message").
4. An enquiry about a product brand is not answered in the corporation's name; publicity for a product brand stays with the Product Team ("An enquiry about a product brand is referred to the Product Team"; graph relation to the Product Team's Marketing).
5. *Proposed:* AI drafts answers and briefings; an answer is given, and the relationship with journalists held, by a person ("An enquiry about Durion is answered by a person..."; graph mode reason, candidate).
6. Media relations decides nothing about the matter it speaks on, and approves no emergency message (Emergency communications coordination approves them) (entry).
7. A media answer a person gives needs no approval beyond the disclosure gate, and in an emergency the approved outside message governs (Strategy & Governance 10).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.communication-not-cleared-at-disclosure-gate`, `mgmt.not-ready.communication-not-approved`, `mgmt.not-permitted.product-brand-communication` and `mgmt.undecided.communication-correction-or-withdrawal` exist; the others are new with this contract. `mgmt.undecided.communication-approver-by-kind` is no longer used here (Strategy & Governance 10).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An answer is to be given and has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing is said to the journalist (guarantee 2) | Takes the answer through the gate |
| In a declared emergency, an answer is to be given that is not the outside message approved for the press | `mgmt.not-ready.communication-not-approved` | Nothing about the emergency is said to the press (guarantee 3) | Takes the message to Emergency communications coordination |
| An answer under a product brand is asked of media relations | `mgmt.not-permitted.product-brand-communication` | Nothing is said in the corporation's name (guarantee 4) | Refers the enquiry to the Product Team |
| It is decided that the corporation will not comment | `mgmt.declined.media-enquiry-declined` | The enquiry is declined and recorded (guarantee 1) | Nothing further; a new enquiry starts again |
| *Proposed.* No rule names the spokesperson for this enquiry | `mgmt.undecided.spokesperson-assignment` | No one is put forward as spokesperson on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An enquiry reached a team member directly and is to be passed on, and no route is agreed | `mgmt.undecided.media-enquiry-routing-from-member` | The enquiry is recorded once it arrives; nothing is said meanwhile | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A product-brand enquiry is to be referred, and no agreed message carries it to the Product Team | `mgmt.undecided.media-enquiry-referral-link-not-agreed` | The enquiry stays recorded; nothing is said in the corporation's name | Stops and raises the open question (entry, open question 5) |
| *Proposed.* An answer already given is to be corrected or withdrawn | `mgmt.undecided.communication-correction-or-withdrawal` | The answer stays as given and recorded | Stops and raises the open question (entry, open question 7) |
| *Proposed.* An enquiry is asked about and none is recorded | `mgmt.not-found.media-enquiry-not-found` | Nothing is returned | Checks whether the enquiry reached Brand & corporate communications |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: preconditions 3 and 4, guarantees 3 and 4.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 2 and guarantee 2.
- Guarantee 5 rests on the graph's mode reason (candidate), not on a catalog rule.
- No external constraint is enforced: no law on statements to the press is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/emergency-communications`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Media relations | requires | Emergency communications coordination (`mgmt:capability/emergency-communications-coordination`) | Precondition 3: in a declared emergency the press is told only the message approved there (stage 4, before delivery at stage 5) |
| Media relations | requires | Disclosure policy (`mgmt:capability/disclosure-policy`) | Precondition 2: an answer reaches a journalist only once it has passed the disclosure gate, whose Governance half is the check against the disclosure policy (stage 3); graph relation "the disclosure policy statements must pass" |
| Media relations | precedes | Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | Stage 5 before stage 6, "Record for the post-emergency review". Order only: what the corporate record holds of the press answers is not recorded |

No edge to Corporate communications or Regulator relationship management, which share stage 5: no source orders or links them.

## Links

- Capability entry: [`../capabilities/media-relations.md`](../capabilities/media-relations.md)
- Specification: [`../specifications/media-relations.feature`](../specifications/media-relations.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review: "Who owns the corporate brand and corporate communications?"; "Who coordinates and approves what Durion says outside during a declared emergency?"
- Cross-domain contracts it relies on: none. No context-map row names journalists as an external party, or carries a product-brand enquiry to a Product Team.

## Open questions

1. Settled (Strategy & Governance 10): an answer a person gives needs no approval beyond the gate.
2. Who is the spokesperson for which enquiry (entry, open question 2).
3. No row names the press, or carries a referral to a Product Team (entry, open questions 4 and 5).
4. Whether media relations also carries released corporate communications to the press (entry, open question 6).
5. Guarantee 5 rests in part on a candidate mode.
6. Needs agreement from `pt-go-to-market` (referral of product-brand enquiries to the team's Marketing) and `mgmt-risk-compliance` (the Compliance half of the gate).
