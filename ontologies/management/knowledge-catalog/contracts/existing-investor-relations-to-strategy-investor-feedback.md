---
id: mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/existing-investor-relations
  to: mgmt:subdomain/strategy
  carries: "Investor feedback"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/existing-investor-relations
  - mgmt:subdomain/strategy
  - mgmt:capability/investor-feedback-handling
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Existing investor relations to Strategy; section 2, the disclosure gate)
  - ontologies/management/domain-models/domain-map.md (Existing investor relations; Strategy)
  - mgmt:catalog/capability/investor-feedback-handling
  - mgmt:catalog/specification/investor-feedback-handling
  - mgmt:catalog/contract/investor-feedback-handling
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Investor feedback: cross-domain contract

Existing investor relations makes the feedback investors and shareholders have given known to Strategy, so that investor expectations inform the strategy. It promises nothing about what the strategy then says.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Existing investor relations | Strategy | Investor feedback | Investor expectations inform strategy |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The two subdomains are in different domains (Finance & Investor Relations; Strategy & Governance), so only this agreed message crosses.

## Owner

Existing investor relations subdomain, Finance & Investor Relations domain, Management Team. It owns the meaning of what investors said. Strategy (Strategy & Governance domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/investor-feedback-handling` (graph edge to Strategy, "destination of investor feedback"). Receiving capability: `mgmt:capability/investor-feedback-intake` (Strategy).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Investor feedback | What investors and shareholders expect and have said, *Proposed:* confirmed by the accountable role holder in Existing investor relations. *Proposed:* Open: attributed to an investor, or themes only (open question 1) | *Proposed:* Open; flagged yes until decided | When feedback has been gathered and confirmed (investor feedback handling contract, guarantees 1 and 2) |

*Proposed:* An unconfirmed summary is never exposed as the investors' feedback (investor feedback handling contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The wish to have investor feedback for the strategy | That the strategy is being renewed or questioned (trigger of `mgmt:journey/corporate-strategy-cycle`) | no | When Strategy asks. *Proposed:* Open: whether feedback is also passed without being asked for, after each report (`mgmt:journey/investor-reporting-cycle`, stage 6, suggests so) |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Existing investor relations | Pass on feedback it has gathered and confirmed | *Proposed:* Pass an unconfirmed summary as the investors' feedback |
| Existing investor relations | | Set or change a theme or goal, or promise an investor anything about the strategy: that sits in Strategy (domain map) |
| Strategy | Read the feedback and weigh it in the strategy | Treat the feedback as an instruction: it informs the strategy |
| Strategy | Ask for feedback when the strategy is renewed or questioned | Gather feedback from investors directly: investors reach Strategy only through Existing investor relations (Strategy & Governance 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Investor feedback | none | Used in the context-map row and the graph; proposed for the Management glossary in this run's notes |
| Disclosure policy | Management | What may be said to investors; set in Governance |
| Strategic themes | Management | What Strategy sets; feedback informs them and does not set them |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Feedback is asked for and none has been gathered | `mgmt.not-found.investor-feedback-not-gathered` | Strategy waits or asks that feedback be gathered; what it does meanwhile is open |
| *Proposed.* Feedback naming the investor who gave it is asked for | `mgmt.undecided.investor-feedback-attribution` | Stop and raise the open question |
| *Proposed.* Feedback that is not about strategy is to be passed on this link | `mgmt.undecided.investor-feedback-outside-strategy` | Stop and raise the open question |

## Links

- Capability contracts on each side: Existing investor relations: [`investor-feedback-handling`](investor-feedback-handling.md). Strategy: [`investor-feedback-intake`](investor-feedback-intake.md).
- Specifications: [`../specifications/investor-feedback-handling.feature`](../specifications/investor-feedback-handling.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md) (for what is said to investors; nothing on this link leaves the company).
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"; steward survey, Strategy & Governance 2.

## Open questions

1. Whether feedback crosses attributed to an investor or as themes only, and so whether personal data crosses this link.
2. Settled (Strategy & Governance 2): no; investor input reaches Strategy only through Existing investor relations.
3. Whether Strategy returns anything on this link (for example what became of the feedback, for a reply to investors). Nothing records it; the row runs one way.
4. Whether feedback passes on request, after every report, or both.
