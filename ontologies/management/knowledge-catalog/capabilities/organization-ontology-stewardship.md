---
id: mgmt:catalog/capability/organization-ontology-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/organization-ontology-stewardship]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance row; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - CLAUDE.md
  - mgmt:catalog/capability/operating-procedure-documentation
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
---

# Organization ontology stewardship

Keeps the proposed constitution and agrees which parts of the organization ontology, produced by the Durion Product Team, become authoritative. (Graph description.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team (Management domain map, Governance row; "Responsibilities confirmed in review": "This organization ontology repository (`durion-organization`) and its tooling | Governance"; since 7 December 2026 the Durion Product Team produces it, and Governance agrees which parts become authoritative). A subdomain says where the responsibility lives; it does not act.

What does not sit here: a product's own ontology (it lives with its Product Team); the ontology methods and validation tooling as methods (Technical Team, Knowledge Engineering); approval of the product-ontology guidelines the repository holds (Standards, Shared Operations); writing and publishing one operating rule's text ([Operating procedure documentation](operating-procedure-documentation.md)).

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical oversight of the repository tooling".
- In the journey *Changing the organization ontology*: the Technical Team's Agent methods engineer, Ontology methodologist and Ontology quality toolsmith, and the Standards steward for a guideline change.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: agents draft changes and scripts validate them; a role holder approves each change because the repository records decisions.

## Starts when

A change to the repository is proposed, or a decision has been taken that the repository must record. In `mgmt:journey/delegated-limit-setting` (stage 6): the decided limits are to be recorded as operating rules. In `mgmt:journey/organization-ontology-change`: a team, agent or reviewer proposes a change to how Durion is organized or to the product-ontology guidelines (candidate trigger).

## Ends when

The change is in the repository, approved by a role holder, with its knock-on effects carried through and the repository's checks passing; or the proposed change is returned with reasons and the repository is unchanged (`mgmt:journey/organization-ontology-change`, outcome; `CLAUDE.md`, Working agreements and Checks).

## Exceptions

Settled by the repository's own rules (`CLAUDE.md`; repository guidance, not a catalog rule):

- A change would move a responsibility between teams: it is not made on a guess. The question is put to the steward and the answer is recorded in a domain map's "Decisions from review".
- A proposal is offered as a decision: it stays a proposal. It becomes a decision only when it is recorded in a "Decisions from review" table.
- A change would put personal data in the repository: it is left out.
- A product-ontology guideline is to be marked Established: only on a recorded decision. The guidelines are proposed by the Technical Team and approved in Standards.

Settled by a recorded decision (Strategy & Governance 3): the Durion Product Team produces the organization ontology and Governance agrees what becomes authoritative. An editorial or generated change becomes authoritative on the approval of the Governance rules role; a scope or responsibility change needs the Management Team's consensus.

Not settled; each is an open question:

- The repository's checks fail on a change a role holder has approved.
- Two recorded decisions contradict each other.

## Rules it depends on

No catalog policy or invariant states the repository's rules; they are repository guidance in `CLAUDE.md` (layer flow, conventions, working agreements, checks). See open question 2.

- Operating model, "Management ontology and corporate constitution" (evidence, not policy): the organization ontology belongs to the Management Team and holds no personal data; "the proposed constitution formalizes authority".
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): a legal obligation is cited from the register, not restated in the repository.

No external constraint is stated: the RAG holds no outside source that bears on keeping the repository.

## Used by

- `mgmt:journey/delegated-limit-setting`, stage 6, "Recording of the limits as operating rules".
- `mgmt:journey/organization-ontology-change` (three stages) and `mgmt:journey/product-ontology-guideline-approval`, per the graph.

## Specification

[`../specifications/organization-ontology-stewardship.feature`](../specifications/organization-ontology-stewardship.feature)

## Contract

[`../contracts/organization-ontology-stewardship.md`](../contracts/organization-ontology-stewardship.md) (draft)

## Open questions

1. Settled on 7 December 2026 (Strategy & Governance 3): it differs by kind of change, as stated under Exceptions. Where the line falls between an editorial change and a scope change in a given case is not recorded.
2. Whether the repository's rules (`CLAUDE.md`) are to become catalog policies. Until then this capability enforces guidance, not catalog rules.
3. Where this capability ends and [Operating procedure documentation](operating-procedure-documentation.md) begins. Both name "the operating rules"; in the limits journey both are used in stage 6. *Proposed reading:* documentation writes and publishes one rule's text with its named owner; stewardship keeps the repository as a whole (maps, graphs, catalogs, agents, tooling, the proposed constitution).
4. The proposed constitution: its content, who ratifies it and whether Delaware (US) law or the corporate documents constrain it are not in the RAG. Nothing is stated here.
5. No context-map row carries ontology methods and validation tooling from the Technical Team's Knowledge Engineering to Governance; the graph relates them. Needs agreement from `tech-knowledge-engineering`.
6. How a guideline decision in Standards reaches the repository's "Decisions from review" (gap in `mgmt:journey/product-ontology-guideline-approval`, stage 3). Needs agreement from `mgmt-shared-operations`.
7. Whether a proposed deviation from a common journey shape may stay in a graph without a decision (Management domain map, Decisions from review, 5 December 2026: not yet decided).
