---
id: bss:catalog/capability/personal-data-inventory
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/personal-data-inventory]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Privacy & data protection)
  - ontologies/business-support/domain-models/context-map.md (section 1, Data governance & stewardship to Privacy & data protection, data inventory; Security operations & incident response to Privacy & data protection, breach notification triggers)
  - ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 1)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/capability/breach-notification
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
---

# Personal data inventory

Keeps a record of the personal data each product and corporate process holds, whose data it is and which jurisdictions it falls under, so privacy checks and breach decisions start from known facts (graph description, candidate).

This entry is written for one journey: *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 1, "Scoping of the personal data involved"). There the inventory tells the Privacy officer which kinds of personal data an incident touches, whose they are and under which jurisdictions, so that the assessment of notification duties at stage 2 starts from known facts. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

No personal data and no inventory content is stored in this ontology repository (`CLAUDE.md`, working agreements). The inventory is a company record outside it.

## Where it sits

Privacy & data protection subdomain, Data Management & Security domain, Business Support Team: "Privacy requirements, data protection impact checks and breach notification" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Data governance & stewardship, "source of the business data catalog the inventory builds on" (context-map row "Data governance & stewardship | Privacy & data protection | data inventory | Privacy starts from knowing what data exists", inside the domain); to the Product Teams' Product development domain, "declaration of the personal data its product holds" (no context-map row carries it; open question 3); and to Security operations & incident response, "use of the inventory to scope an incident".

## Roles

- Accountable: Privacy officer (`bss:role/privacy-officer`).
- Contributing: Data steward (`bss:role/data-steward`), "Business data catalog as the base of the inventory".
- At this journey's stage 1, the Security incident responder (`bss:role/security-incident-responder`) is also named; the graph edge to Security operations & incident response is "use of the inventory to scope an incident".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-autonomous, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason: "AI can keep the inventory current from catalog and product metadata; a role reviews it periodically and confirms jurisdiction entries." How often the review happens is not recorded (open question 5).

## Starts when

- In general: a catalog entry is marked as holding personal data (the data inventory passed from Data governance & stewardship), or a product or corporate process is to be recorded or kept current. What else starts an update is not recorded (open question 4).
- In this journey: "A security incident is found to involve, or possibly involve, personal data" (journey trigger, candidate), and the personal data involved is to be scoped (stage 1).

## Ends when

- An entry records, for a product or corporate process, the kinds of personal data held, whose data it is and the jurisdictions it falls under, and stands until the Privacy officer's periodic review (graph description and mode reason).
- In this journey: the Privacy officer knows, as far as the inventory records it, which kinds of personal data the incident touches, whose they are and under which jurisdictions, and which of the data touched has no entry. The decision on notification duties stays in Breach notification.

## Exceptions

Settled by a recorded source:

- **The inventory builds on the data catalog.** It starts from the catalog entries marked as holding personal data, kept in Data governance & stewardship (graph edge; context-map row "data inventory"; [Data catalog maintenance](data-catalog-maintenance.md), guarantee 3 of its contract).
- **Entries stand without waiting for a person.** The Privacy officer reviews them periodically and confirms the jurisdiction entries (graph mode reason, candidate).
- **The inventory decides nothing.** Privacy checks and breach decisions *start from* it (graph description); the decision whether to notify sits in [Breach notification](breach-notification.md), and privacy requirements are set and published in Privacy requirements publication ([policy](../policies/privacy-requirements-published-once-for-every-team.md)).

*Proposed* shape, not settled by a source:

- An asset or process with no entry is reported as having no entry, never as holding no personal data.
- A jurisdiction that is not recorded or not yet confirmed is shown as such; no US state or Canadian province is assumed.

Not settled; each is an open question:

- Which jurisdictions can be recorded at all: the US states (and possibly Canadian provinces) whose residents' data Durion holds are not listed (journey gap, stage 2; `CLAUDE.md`, Known gaps).
- Whether "whose data it is" means the kind of person (a customer's users, candidates, employees) or the business customer the data is held for, or both.
- How a Product Team's declaration, or a corporate process's personal data, reaches the inventory.

## Rules it depends on

- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the inventory sets no requirement. No requirement on keeping an inventory is written.
- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft): the inventory builds on the catalog and, like it, takes over no product ontology (*Proposed* reading; the policy names the catalog only).

No external constraint is linked: no source in the RAG says whether any US or Canadian law requires an inventory of personal data, or what it must hold (see Evidence).

## Used by

- `bss:journey/personal-data-breach-notification`, stage 1, "Scoping of the personal data involved", beside Data catalog maintenance (`bss:capability/data-catalog-maintenance`).
- Also, per the graph and not covered by this entry: `bss:journey/security-incident-response` (2), `bss:journey/non-breach-customer-data-loss` (4), `bss:journey/data-protection-impact-check` (2 and 5), `bss:journey/privacy-request-handling` (3), `bss:journey/legal-hold` (2), `bss:journey/business-data-asset-onboarding` (5).

## Specification

[`../specifications/personal-data-inventory.feature`](../specifications/personal-data-inventory.feature)

## Contract

[`../contracts/personal-data-inventory.md`](../contracts/personal-data-inventory.md) (draft)

## Evidence

Nothing in the Business Support or Management RAG says whether a US federal or state law, or Canadian federal or provincial law, requires Durion to keep an inventory or record of the personal data it holds, or what such a record must contain. This entry states no law.

## Open questions

1. **Jurisdictions.** The US states and Canadian provinces of the people whose data Durion holds are not recorded, so jurisdiction entries cannot be completed or confirmed.
2. **"Whose data it is."** Whether the inventory records kinds of people, the business customer the data is held for, or both; and whether it may ever name a person. Assumed not to name a person (*Proposed*).
3. **The Product Team's declaration.** The graph relates the capability to Product development, "declaration of the personal data its product holds"; no context-map row carries a declaration into Privacy & data protection (the only row to Product Teams is "privacy requirements", out to the team). Whether the declaration reaches the inventory through the data catalog or directly is not recorded.
4. **Corporate processes.** The description covers corporate processes (for example the Management Team's employee and applicant records); no context-map row carries what those processes hold into Privacy & data protection.
5. **The review.** How often the Privacy officer reviews the inventory, which jurisdiction entries need confirming, and what follows an entry found wrong after it has been relied on (for example in a breach decision).
6. **What the inventory holds beyond the catalog's marking.** The glossary's "data inventory" is the marked catalog entries; "what else it holds is not recorded".
7. **Who may read the inventory** beyond this journey's roles (for example the affected Product Team, or the Management Team's Compliance).
