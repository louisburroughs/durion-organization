---
id: pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/local-innovation
  to: tech:subdomain/technology-research-experiments
  carries: innovations discovered locally
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [pt:subdomain/local-innovation, tech:subdomain/technology-research-experiments]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/product-team/knowledge-graph/graph.yaml, ontologies/technical/knowledge-graph/graph.yaml, pt:catalog/capability/innovation-sharing, pt:catalog/specification/innovation-sharing, pt:catalog/contract/innovation-sharing, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:rag/organizational-operating-model, "ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2)"]
---

# Local innovation to Technology research & experiments, innovations discovered locally: cross-domain contract

Promises Technology research & experiments (Technical Team) that an innovation a Product Team hands over is one the team's accountable role approved for sharing, in the team's own terms; and promises the Product Team that handing it over asks for no approval and assigns nothing.

## Context-map link realized

- Product Team context map, Technical Team: "Local innovation | innovations discovered locally | Out to the Technical Team" (`ontologies/product-team/domain-models/context-map.md`).
- Technical context map, Product Teams: "Technology research & experiments | innovations discovered locally | Into the Technical Team" (`ontologies/technical/domain-models/context-map.md`).

The two maps word what crosses the same way. Each names only its own side's subdomain; together they give the two ends in the front matter. The Product Team graph's edge from `pt:capability/innovation-sharing` names a different Technical subdomain, Generalization & validation; this contract follows the maps (open question 1).

## Owner

Local innovation (Product Team, Product Evolution) owns the meaning of what it exposes: the innovation as the team discovered it. Technology research & experiments is its customer for that fact. What the Technical Team makes of it (the experiment, the general form, the packaged asset) is owned on the Technical Team's side (Technical domain map, Experimentation & Innovation). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The shared innovation | The approved write-up of an innovation discovered in the team, in the team's own terms. *Proposed:* Open: what it must contain (open question 3) | *Proposed:* no (it names no person and no customer) | When the Innovation liaison has approved the write-up (`pt:catalog/contract/innovation-sharing`, precondition 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The adoption report | Whether the shared innovation was generalized and which teams adopted it, sent by Innovation adoption reporting (`tech:capability/innovation-adoption-register`) to the origin team as an agreed message on this link (decisions from the steward survey, Technical Team, Experimentation & Innovation 2). The outcome and credit of a shared innovation, and an experiment's findings, come back from Product Team innovation intake on the row from Generalization & validation to Local innovation (open register, pt-075 and tech-079; open register 2, tech2-044); whether an acknowledgement comes back is still open (open question 2) | no | After the hand-over; nothing in the hand-over waits for it |

## Permitted interactions

This is an **agreed message**: the Product Team hands an innovation over. It is not a request for approval, and nothing in the team's product or roadmap waits on the Technical Team (context-map design rules; the Product Team context map: "The Technical Team runs nothing for the team").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Local innovation (Product Team) | Hand over an innovation whose write-up its accountable role has approved, in the team's own terms | Hand over a write-up that is not approved; assign intellectual property by sharing (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`) |
| Technology research & experiments (Technical Team) | Receive the innovation and investigate it through experiments (Technical domain map; `tech:capability/product-team-innovation-intake`); the Technical Team translates it into a general form at its own boundary (Technical context map, design rule 3) | Reuse the team's internal model as it arrived: "no product's internal model leaks into what other teams reuse" (Technical context map, design rule 3). *Proposed:* Open: whether it may decline an innovation (open question 2) |

What comes back to Product Teams as packaged reusable assets crosses on another row ("Product engineering | packaged reusable assets | Into the Product Team") and is not covered here.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Innovation | Product Team | In the glossary; "not defined further". The Technical glossary has no entry; the Technical context map's shared model for Experimentation & Innovation names "innovation" |
| *Proposed.* Innovation write-up | Product Team | Proposed term; in the Product Team glossary |
| Innovation sharing | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The Innovation liaison has not approved the write-up | `pt.not-ready.innovation-sharing-not-approved` | Nothing: nothing has been handed over |
| The Innovation liaison declined the write-up | `pt.declined.innovation-sharing-not-accepted` | Nothing: nothing is handed over |
| The hand-over is treated as an assignment of intellectual property | `pt.not-permitted.sharing-assigns-no-intellectual-property` | Take the assignment to Intellectual property support (Business Support Team) |
| *Proposed.* The write-up would hold customer information or name a person | `pt.undecided.innovation-write-up-content-undefined` | Nothing until the open question is answered |
| *Proposed.* The Technical Team cannot or does not take the innovation in | Open: the code belongs to the Technical Team's side | Open |

## Links

- Capability contracts on each side: [`innovation-sharing.md`](innovation-sharing.md); Technical side: the contract of `tech:capability/product-team-innovation-intake`, in the Technical catalog.
- Specifications: [`../specifications/innovation-sharing.feature`](../specifications/innovation-sharing.feature)
- Rules: [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Technical Team decisions from the steward survey, Experimentation & Innovation 2; Product Team, Product Evolution 1. Product Team domain map, Product Evolution row "Local innovation"; Technical domain map, Experimentation & Innovation.

## Open questions

1. Which Technical subdomain is the other end: Technology research & experiments (both context maps; where the Technical Team's intake sits) or Generalization & validation (the Product Team graph's edge from `pt:capability/innovation-sharing`). Needs agreement from `tech-experimentation-innovation`.
2. Whether the Technical Team may decline an innovation, and whether an acknowledgement or the findings of an experiment come back on this link or another. *Settled in part (Experimentation & Innovation 2):* the adoption report comes back on this link as an agreed message. *Settled in part (open register 2, tech2-044; open register pt-075, tech-079):* the outcome, the credit and an experiment's findings go back from Product Team innovation intake, on the Technical context map's row from Generalization & validation to Local innovation. Whether the Technical Team may decline, and whether an acknowledgement comes back, stay open. Needs agreement from `tech-experimentation-innovation`.
3. What a write-up must contain, and whether it may hold customer information or name the member who made the discovery. Business Support's security and privacy policies apply to every team; none in a catalog speaks to this hand-over.
4. Whether an innovation must be recorded as Durion IP before it crosses, and who owns what the Technical Team makes of it. Ownership of Durion's IP sits in Product portfolio management (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, point 1); nothing says more. *Settled in part (third open register P-65, pt3-069):* recording as Durion IP runs alongside sharing inside Durion and must come before any disclosure outside Durion. Who owns what the Technical Team makes of it stays open.
5. Whether the same link carries the harvest at a product's retirement when the team may no longer exist to answer the Technical Team's questions (`pt:journey/product-retirement`, stage 9 gap). *Settled in part (Product Evolution 10 and 11):* the harvest reaches the Technical Team through its innovation intake, and the remaining members, or else the role in Product portfolio management that holds the rebuild, speak for the team. Whether this link carries it stays open.
