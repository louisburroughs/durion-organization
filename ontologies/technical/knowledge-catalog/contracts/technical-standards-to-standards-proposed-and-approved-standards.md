---
id: tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technical-standards
  to: mgmt:subdomain/standards
  carries: "proposed ⇄ approved standards (Standards)"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technical-standards, mgmt:subdomain/standards]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/journey-map.md, tech:catalog/capability/standards-proposal-drafting, tech:catalog/specification/standards-proposal-drafting, tech:catalog/contract/standards-proposal-drafting, mgmt:catalog/contract/standards-publication-and-versioning, ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md]
---

# Technical standards to Standards, proposed and approved standards: cross-domain contract

Promises the Management Team's Standards subdomain the technical standards and revisions the Technical Team proposes, each approved by the Standards proposer before it is sent; and leaves every decision on a proposal, and every publication, to Standards.

## Context-map link realized

- Technical Team context map, Management Team: "Technical standards | proposed ⇄ approved standards (Standards) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Standards | Technical standards | Out to the team" (`ontologies/management/domain-models/context-map.md`).

The two maps word the row differently and disagree on the direction: the Technical map has proposals going to Standards and approved standards coming back; the Management map has technical standards going out to the Technical Team only. This contract copies the Technical map's wording and does not choose between them (Open questions 1). Retirement proposals travel on another row, with their own contract ([`technical-standards-to-standards-retirement-proposals-and-exception-advice`](technical-standards-to-standards-retirement-proposals-and-exception-advice.md)); requirements for product AI agents and backup and recovery requirements travel on the row "AI agent and backup-and-recovery requirements proposed for approval", which this contract does not cover.

## Owner

Technical standards (Technical Team, Architecture & Standards) owns the meaning of a proposal as sent: "Proposing architectural and coding standards" (Technical domain map). Standards (Management Team, Shared Operations) is its customer and owns the decision and the approved standard: "The Management Team's Standards subdomain approves them; only approved standards bind teams" (Technical domain map; Decisions from review "Who approves technical standards?"). The approved standard as published is governed by `mgmt:catalog/contract/standards-publication-and-versioning`, not here. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/standards-proposal-drafting`. Receiving capability: `mgmt:capability/technical-standards-approval` (no catalog entry yet).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A proposed standard or revision | The Technical Team's proposal of a technical standard, or of a revision to an approved one. Open: what it holds (Open questions 2) | no | Once the Standards proposer has approved it (capability contract, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Standards' decision on the proposal | Approved, or returned to the Technical Team with reasons (Management journey map, *Approving a technical standard*, outcome) | no | After Standards has decided. Open: by when (Open questions 3) |
| The approved standard concerned | The standard and version in force | no | For a revision (`mgmt:capability/standards-publication-and-versioning`) |
| A request for a standard, a revision or a retirement | That the Management Team asks for one, and why, into the one intake in Technical standards (`record-standard-request`). A request channel, never an approval gate | no | When the Management Team asks (third open register, tech3-032: this row is widened to carry it; the cartographer draws the wording on both maps) |

## Permitted interactions

Kind of interface: an **agreed message** between the Technical Team and the Management Team (context map, section 2: Architecture & Standards to Management Team, customer-supplier). It is not an approval gate on any team: a proposal binds nobody, and only what Standards approves binds teams.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical standards | Send a proposed standard or revision approved by the Standards proposer; receive Standards' decision | Send a draft the Standards proposer has not approved; approve or publish a standard; treat a proposal as binding on any team |
| Standards (Management Team) | Approve a proposal or return it with reasons; publish what it approves | Publish a proposal it has not approved as a standard (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2) |
| Either side | | Treat a proposal as an approved standard |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved standard | Product Team glossary (candidate term; the Management glossary may be the better home) | Used as defined there |
| Proposed standard | Technical Team | Proposed term; not yet in a glossary (run notes) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A draft is sent before the Standards proposer has approved it | `tech.not-ready.standard-proposal-not-approved` | Has nothing to decide; waits for a proposal |
| A proposal is treated as binding, or published, before Standards approves it | `tech.declined.standard-proposal-binds-no-team` | Decides the proposal in Standards; publication follows approval |
| A proposal is asked for that was not sent | `tech.not-found.standard-proposal-not-found` | Checks which proposal is meant |
| A revision names a standard that is not approved and published | `mgmt.not-found.standard-not-published` | Checks which standard is meant |
| A returned proposal is sent again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (new; third open register, tech3-046; replaces the retired `tech.undecided.standard-proposal-resubmission-after-decline`) | Has nothing new to decide; the returned proposal stays as returned until a new version answers each reason |

## Links

- Capability contracts on each side: Technical Team: [`standards-proposal-drafting.md`](standards-proposal-drafting.md). Management Team: `mgmt:capability/technical-standards-approval`, not written; [`standards-publication-and-versioning`](../../../management/knowledge-catalog/contracts/standards-publication-and-versioning.md) for what follows approval.
- Specifications: [`../specifications/standards-proposal-drafting.feature`](../specifications/standards-proposal-drafting.feature)
- Rules: none in a catalog.
- Decisions: Technical and Management domain maps, Decisions from review, "Who approves technical standards?"

## Open questions

1. **Wording and direction.** Technical map: "proposed ⇄ approved standards (Standards)", two-way; Management map: "Technical standards", out to the Technical Team. Which is meant, and whether one row or two, is for both teams. Needs agreement from `mgmt-shared-operations`.
2. **What a proposal holds.** No content is recorded (capability entry, open question 4).
3. **By when Standards decides,** and whether the Product Teams comment before approval ("How Standards reviews a proposal ... is not set in the domain map", gap, `mgmt:journey/technical-standard-approval`, stage 2).
4. **After a return.** Settled (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and sent again as a new version through this row, answering each of Standards' recorded reasons, with no limit on resubmissions (capability contract, guarantee 12).
5. **The Management side** is stated only as its context map, domain map, journey map and existing contract state it; `mgmt:capability/technical-standards-approval` has no contract yet. Needs agreement from `mgmt-shared-operations`.
