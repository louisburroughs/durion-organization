---
id: mgmt:catalog/capability/regulatory-requirements-translation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/regulatory-requirements-translation]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards row; Decisions from review, "Does Standards belong with governance or shared services?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Standards, "Regulatory requirements"; section 2)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and mode; none agreed)
  - mgmt:catalog/capability/obligations-register-publication
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/capability/standards-publication-and-versioning
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
---

# Regulatory requirements translation

Turns the regulatory requirements published in Compliance into working standards that teams can apply.

It translates and approves the result; it does not identify obligations, define their required controls or publish anything. Obligations and their required controls are identified and published in Compliance (`mgmt:capability/obligations-register-publication`); an approved working standard is published in Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`).

## Where it sits

Standards subdomain, Shared Operations domain, Management Team (domain map, Standards row: "turning regulatory requirements into working standards. Only approved standards bind teams"). A subdomain says where the responsibility lives; it does not act. The graph relates it to Compliance as "source of the regulatory requirements", and the context map carries that link: Compliance to Standards, "Regulatory requirements", "Rules become working standards" (section 1).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "technical judgement on the resulting working standards".
- Upstream, not in this capability: the Compliance officer (`mgmt:role/compliance-officer`) publishes the obligations and their required controls.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft a working standard from published requirements; a role holder must confirm each draft, because errors bind teams and carry compliance risk.

So the work has two parts: a draft is made from the regulatory requirement (a working standard, or a finding that existing standards already meet it), and the draft has effect only when it is approved. Like every standard, a working standard is decided in Standards by Management Team consensus with the CTO's agreement, and Standards records the decision with its reasons (decisions-steward-survey.md, Shared Operations 1).

## Starts when

Compliance hands Standards a regulatory requirement: a new or changed obligation, with its required controls, that bears on how products or shared services are built or run (context map, Compliance to Standards; `mgmt:journey/regulatory-requirement-to-standard`, trigger).

In `mgmt:journey/obligation-adoption` it is used at stage 4, after the required controls are defined (stage 3) and before the obligation is published in versioned form (stage 5). The other journeys start it only after publication. Decided (Risk & Compliance 12): translation starts only after the obligation is published, so `mgmt:journey/obligation-adoption` is to place publication before translation (a graph change for the steward).

## Ends when

One of two approved outcomes (the second from the outcome of `mgmt:journey/regulatory-requirement-to-standard`):

- an approved working standard that meets the requirement is passed to Standards publication and versioning; or
- Standards records that existing approved standards already meet the requirement, and no new standard is drafted.

## Exceptions

Settled by the sources:

- A draft is not approved, or is declined at approval: it is not passed to publication and binds no team ("Only approved standards bind teams"; graph mode, candidate).
- A requirement that Compliance has not published or handed over is not translated as a regulatory requirement: obligations sit in Compliance and are published once (policy, point 1; graph description, "published in Compliance").
- The CTO does not agree with a draft: it is not approved (Shared Operations 1).

Not settled; each is an open question:

- The requirement reaches Standards before the obligation is published: translation does not start; it starts only after publication (Risk & Compliance 12).
- The requirement depends on a US state or a Canadian province; the places involved are not listed.
- A privacy, legal or marketing requirement reaches Standards from Business Support; no context-map row carries it.
- An obligation changes and an approved working standard already rests on its earlier version.

## Rules it depends on

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the requirement is used as Compliance published it; the working standard does not restate or change the obligation (points 1 and 2).
- "Only approved standards bind teams" (Management domain map, Standards row). Recorded in the domain map; no catalog entry yet.
- Strategy & Governance to Shared Operations is conformist (Management context map, section 2): Standards' authority comes from Governance ("Approval of standards", section 1).

Laws themselves: none is stated here. This capability turns published obligations into working standards; it states no US, Canadian or other law.

## Used by

- `mgmt:journey/obligation-adoption`, stage 4, "Translation into working standards".
- `mgmt:journey/regulatory-requirement-to-standard`, stages 2 ("Assessment against existing standards") and 3 ("Drafting of the working standard with the Technical Team").
- `mgmt:journey/mandatory-cross-team-change`, stage 1, "Recognition of the forcing change".
- `bss:journey/legal-obligation-tracking`, stage 3, "Exchange with the Management Team's compliance owner".
- `bss:journey/marketing-rule-change-update`, stage 1, "Identification of the change and its obligations".
- `bss:journey/privacy-requirements-lifecycle`, stage 2, "Translation into privacy requirements".

## Specification

[`../specifications/regulatory-requirements-translation.feature`](../specifications/regulatory-requirements-translation.feature)

## Contract

[`../contracts/regulatory-requirements-translation.md`](../contracts/regulatory-requirements-translation.md) (draft). No cross-domain contract: the link from Compliance is inside the Management Team and Compliance owns what it exposes; the working standard reaches teams through Standards publication and versioning.

## Open questions

1. **When translation starts.** `mgmt:journey/obligation-adoption` places translation (stage 4) before the obligation is published in versioned form (stage 5); the graph description ("requirements published in Compliance"), `mgmt:journey/regulatory-requirement-to-standard` (trigger: "Compliance publishes") and the register's contract (regulatory requirements pass to Standards when a version is approved) place it after. Which order holds changes the journey's stages.
2. **Who drafts the working standard.** Whether Standards drafts it itself or asks the Technical Team to propose it is not set (`mgmt:journey/regulatory-requirement-to-standard`, stage 3 gap). The domain map gives Standards the translation and the Technical Team the proposing of technical standards. If the Technical Team proposes, the approval may belong in Technical standards approval rather than here. The survey option confirmed as Shared Operations 1 says "Technical standards approval takes every decision" and that under it "working standards from law are proposed by the Technical Team"; the decision as recorded says only that every standard is decided in Standards. Whether the approval moves from this capability is left to the steward.
3. **The CTO's part.** Decided (Shared Operations 1): a working standard is approved only by Management Team consensus with the CTO's agreement.
4. **Requirements from Business Support.** Three Business Support journeys use this capability (privacy requirements, legal obligation tracking, marketing rules), but the Business Support context map has no row to Standards and the Management map has none from Business Support to Standards. Whether Business Support's requirements reach Standards only through Compliance is not decided.
5. **Boundary with Business Support's privacy requirements.** In `bss:journey/privacy-requirements-lifecycle`, stage 2, privacy requirements are published by Business Support (`bss:capability/privacy-requirements-publication`) and also translated here; which of the two a team applies, and whether a privacy requirement is a Management-approved standard, is not stated.
6. **Places.** The US states and Canadian provinces where people and customers are located are not listed, so no working standard may assume a state or province.
7. **When the obligation changes.** How an approved working standard is revised when the obligation under it changes, and whether that is a new version, is open (shared with `mgmt:catalog/capability/standards-publication-and-versioning`, open question 4).
8. **Whether a working standard is a "technical standard".** The Technical Team context-map row carries "Technical standards" out to the team; whether working standards travel by the same row is not stated.
9. **What the approval covers**: that the draft meets the published requirement, or also that it is workable for teams. The graph gives the mode only.
