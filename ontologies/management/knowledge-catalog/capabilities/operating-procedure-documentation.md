---
id: mgmt:catalog/capability/operating-procedure-documentation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/operating-procedure-documentation]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in review, this organization ontology repository)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/README.md
  - CLAUDE.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
---

# Operating procedure documentation

Documents and publishes the corporation's operating rules and procedures, with a named owner for each, in the organization ontology's knowledge catalog.

It writes down what was decided; it decides no rule. The graph marks the capability as a proposal of the domain agent (`basis: proposal`), not as one named in the domain map.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Governance holds "delegated and reserved authority and the operating rules" and "this organization ontology repository (`durion-organization`) and its tooling" (Management domain map, Governance row; Responsibilities confirmed in review).

The graph relates the capability to the Technical Team's Ontology engineering methods ("source of the methods for modelling and cataloguing") and to Standards ("approval of the standards that procedures refer to").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Corporate secretary (`mgmt:role/corporate-secretary`; "Procedures for the corporate records and signing authority").
- "Each named owner approves the text" (graph, mode reason): the owner of a rule is whoever is named for it; no rule has a named owner yet.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can write and publish procedures from recorded decisions; each named owner approves the text before it becomes authoritative."

## Starts when

One of these (each from a candidate journey):

- A need to change an operating rule is taken in (`mgmt:journey/operating-rule-revision`, stage 1, "Intake of the change need").
- A rule or procedure has been decided and is to be documented and published (same journey, stage 5; `mgmt:journey/business-model-revision`, stage 5; `mgmt:journey/delegated-limit-setting`, stage 6; `mgmt:journey/board-reporting-cycle`, stage 6).

## Ends when

The rule or procedure is in the knowledge catalog with a named owner, its text approved by that owner, and published; or the text is declined and the catalog is unchanged. Announcing it to the teams is Internal corporate announcements (journey stage 5); updating what teaches it is Business Support's (stage 6).

## Exceptions

Settled by a source:

- **Only what is decided is documented as a rule.** "Once agreed, meaning goes into the knowledge catalog"; RAG "is never policy on its own"; domain models are drafts until the Management Team agrees them; "a proposal becomes a decision only when it is recorded in a 'Decisions from review' table" (repository guidance, `CLAUDE.md`).
- **No personal data.** The organization ontology "holds no personal data" (operating model, "Management ontology and corporate constitution"); no individual TMLUs, personnel records or coaching content are stored in it (`CLAUDE.md`).
- **Text the owner has not approved is not authoritative** (graph, mode reason; candidate).

Not settled; each is an open question:

- A rule has no named owner. No role is agreed, so none can be named today.
- The owner declines the text. *Proposed:* the catalog is unchanged and the earlier text stands.
- A decided rule contradicts an entry already in the catalog.

## Rules it depends on

No new rule is written. The layer flow and the no-personal-data rule are repository guidance and the operating model, not catalog entries.

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): a legal obligation is cited from the register, not restated as an operating rule (journey stage 1 uses Obligations register publication).
- [TMLU procedures and originals sit in Governance](../policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft): one of the rules documented; no TMLU is.
- The catalog templates, the error scheme and the methods for modelling and cataloguing are Technical Team proposals, not standards Standards has approved (`CLAUDE.md`, Known gaps).

## Used by

- `mgmt:journey/operating-rule-revision`, stages 1 and 5.
- `mgmt:journey/business-model-revision`, stage 5; `mgmt:journey/board-reporting-cycle`, stage 6; `mgmt:journey/delegated-limit-setting`, stage 6.

## Specification

[`../specifications/operating-procedure-documentation.feature`](../specifications/operating-procedure-documentation.feature)

## Contract

[`../contracts/operating-procedure-documentation.md`](../contracts/operating-procedure-documentation.md) (draft)

## Open questions

1. **Who the named owner of a rule is.** Roles are candidates and none is agreed; whether the owner is a role, and whether the steward named in a catalog entry's front matter is that owner, is not recorded (every entry has `steward: TBD`).
2. **What makes a text authoritative**: the owner's approval (graph), the steward's approval of a catalog entry (`CLAUDE.md`: nothing is agreed until the steward approves it), or both. They may be the same act.
3. **Intake of a change need** (journey stage 1) is staged on this capability. Whether taking in a change need is documentation or belongs to the capability that sets the rule is not recorded. *Proposed:* a change need is recorded against the rule it concerns and passed to that rule's capability.
4. **Which rules count as operating rules.** The journey names reserved authority, the disclosure policy, the code of conduct, the conflict-of-interest rule and the TMLU procedures; the capability also serves delegated limits, the business model and board reporting procedures.
5. **Publication.** The catalog is in a repository; what "published to every team" requires beyond the catalog and the announcement is not recorded.
6. **The methods are proposals.** The catalog format this capability writes to is not an approved standard; a change by Standards would change the documents.
7. **Retention** of superseded rule texts: the retention schedule's reach over the organization ontology is not stated here.
