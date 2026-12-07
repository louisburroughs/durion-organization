---
id: pt:catalog/capability/post-incident-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/post-incident-review]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - pt:catalog/capability/incident-response
  - pt:catalog/contract/incident-response
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
---

# Post-incident review

Reviewing incidents and turning what was learned into fixes for the product (graph description).

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to **Product engineering** (same domain, which shares a model): destination of fixes to build. The context-map row "SRE | Product engineering | fixes, sandbox environments" ("Incidents become fixes") carries them.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Incident coordinator (`pt:role/incident-coordinator`), whose description includes the incident's "blameless review".
- **Contributing:** Site reliability engineer (technical findings and reliability follow-ups); Product engineer (fixes built from the review's findings).
- **Named on journey stages, without a graph edge to the capability:** Security incident responder, Business Support Team (`pt:journey/security-incident-product-side`, stage 7, "Joint post-incident review"; `mgmt:journey/cross-team-emergency`, stage 7); Support specialist and Customer success partner (`pt:journey/incident-customer-communication`, stage 5); Catalog steward and Contract and tool curator (`pt:journey/ai-agent-misbehaviour`, stage 4).

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "AI assembles the timeline and drafts findings; people must agree honestly on causes and which fixes to commit to."

## Starts when

- A product incident has been handled (`pt:journey/product-incident`, stage 7, "Blameless post-incident review", after handling in stage 4 and any referral in stage 6).
- A security incident in the product has been handled jointly with security operations (`pt:journey/security-incident-product-side`, stage 7).
- Customer data lost without a breach has been restored and reported (`pt:journey/customer-data-loss`, stage 7, "Review and prevention").
- The product's AI agent has misbehaved (`pt:journey/ai-agent-misbehaviour`, stage 4).
- A declared emergency has been closed and returned to the teams (`mgmt:journey/cross-team-emergency`, stage 7, after stage 6).

## Ends when

The people taking part have agreed on the causes and on which fixes to commit to, and the committed fixes have passed to Product engineering to be built (`pt:journey/product-incident`, stage 8, "Building of the fixes found", in Live product maintenance and Work planning). Lessons for the runbooks pass to On-call and operating procedures (`pt:journey/on-call-arrangement`, stage 4, "Review after incidents and member changes").

## Exceptions

Settled by a recorded decision or a catalog rule:

- **A declared emergency.** The team's review covers its own product side; declaring and coordinating the emergency, and its binding decisions, are the Management Team's, in Enterprise risk ([emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 and 2). The Management journey records that "the post-incident reviews belong to the teams" (gap, `mgmt:journey/cross-team-emergency`, stage 7).
- **Security involved.** The product side is reviewed jointly with Security operations & incident response, on the row "SRE | incident handling | Two-way" (`pt:journey/security-incident-product-side`, stage 7; [cross-domain contract](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md)). Business Support's own review is its capability `bss:capability/post-incident-review`.

Not settled; each is an open question:

- How the lessons of a reviewed declared emergency reach the corporate continuity plan and the risk register: no context-map row carries them from SRE to Enterprise risk.
- How lessons reach the Technical Team, whose journeys start from a Product Team's post-incident review (`tech:journey/agent-incident-learning`, `tech:journey/incident-practice-learning`): settled for reliability lessons (Delivery Practices & Tooling 3), which go directly to Incident practice guidance as an input; the context-map row is still to be confirmed.
- Whether committing to fixes is a collective decision of the team (by consensus) or an agreement among the people taking part.
- Whether every incident is reviewed, or only some.

## Rules it depends on

- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (`mgmt`, application policy, draft).
- [Consensus, not voting](../invariants/consensus-not-voting.md) (`pt`, invariant, draft): applies only if committing to fixes is a collective decision of the team (open question 3).

"Blameless" rests on the candidate role description and on a candidate journey's stage name, not on a catalog rule; that the review agrees on causes and fixes rests on the graph's mode reason.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/cross-team-emergency`, Declaring and coordinating an emergency | 7, Review and feedback into the continuity plan and risk register |
| `pt:journey/product-incident`, Handling a product incident | 7, Blameless post-incident review |
| `pt:journey/security-incident-product-side`, Handling a security incident in the product | 7, Joint post-incident review |
| `pt:journey/customer-data-loss`, Handling customer data loss without a breach | 7, Review and prevention |
| `pt:journey/ai-agent-misbehaviour` | 4, Finding the cause: rule, tool exposure or model |
| `pt:journey/on-call-arrangement` | 4, Review after incidents and member changes |
| `pt:journey/incident-customer-communication` | 5, Closing notice to customers |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/security-incident-response` (7), `tech:journey/agent-requirements-proposal` (1), `tech:journey/agent-incident-learning` (1), `tech:journey/incident-practice-learning` (1).

## Specification

[`../specifications/post-incident-review.feature`](../specifications/post-incident-review.feature)

## Contract

[`../contracts/post-incident-review.md`](../contracts/post-incident-review.md) (draft)

## Open questions

1. **Lessons from a declared emergency to Enterprise risk.** The journey's outcome is that "lessons reach the continuity plan and the risk register", but no capability names a corporate review and no context-map row carries the team's lessons from SRE to Enterprise risk. For the steward: would change stage 7 of `mgmt:journey/cross-team-emergency`. Needs agreement from `mgmt-risk-compliance`.
2. **Lessons to the Technical Team.** Settled (Delivery Practices & Tooling 3): reliability lessons go directly to Incident practice guidance; no context-map row carries them from SRE yet.
3. **Who commits to fixes:** the people taking part, or the team by consensus. Would change the second scenario.
4. **Which incidents are reviewed** (every incident, or by some threshold) is not recorded.
5. **What the review record holds about people.** "Blameless" says nobody is named as to blame, but whether the record names people at all is not recorded.
