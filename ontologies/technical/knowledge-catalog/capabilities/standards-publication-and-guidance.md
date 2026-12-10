---
id: tech:catalog/capability/standards-publication-and-guidance
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/standards-publication-and-guidance]
sources:
  - ontologies/technical/domain-models/domain-map.md (purpose "Demonstrate, don't police"; Architecture & Standards, Technical standards; scope decision "Architecture & platform services"; Decisions from review "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/technical/domain-models/context-map.md (section 2, Management Team to Product Teams, conformist, "Proposals that aren't approved stay advice"; section 4, Product Teams, "Technical standards | technical standards | Out to the team"; Management Team, "Technical standards | proposed ⇄ approved standards (Standards) | Two-way")
  - ontologies/product-team/domain-models/context-map.md (design principle 3; Technical Team, "Product engineering | technical standards | Into the Product Team"; Management Team, "Product engineering | approved standards | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Proposing a new technical standard, stages 6 and 8)
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard, stage 5; Retiring an approved standard, stages 6 and 7)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, mode reason and roles; none agreed)
  - mgmt:catalog/capability/standards-publication-and-versioning
  - mgmt:catalog/contract/standards-publication-and-versioning
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - tech:catalog/capability/standards-proposal-drafting
  - pt:catalog/contract/architecture-and-framework-selection
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-047)
---

# Standards publication and guidance

Publishes guidance to meet approved standards, naming the testable checks, and keeps unapproved proposals clearly marked as advice. The graph description says it "publishes approved standards to teams with help to meet them"; it was decided that Standards publishes the approved text and this capability publishes the guidance (steward survey, Architecture & Standards 5). It approves nothing, and it never presents a proposal as a standard.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Product Development** domain, "work within the approved standards". The context maps carry it as:

- Technical context map, Product Teams: "Technical standards | technical standards | Out to the team".
- Product Team context map, Technical Team: "Product engineering | technical standards | Into the Product Team".

Written as a cross-domain contract with this entry: [`technical-standards-to-product-engineering-technical-standards`](../contracts/technical-standards-to-product-engineering-technical-standards.md).

**The boundary with Standards' own publication is decided.** Standards (Management Team) publishes every approved standard "in one stable, versioned form" to the Product Teams on its own row ("approved standards"; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 1). It was decided that Standards publishes the approved text; the Technical side publishes guidance naming the testable checks, and marks advice for a proposal Standards returns as "returned" with the reason (steward survey, Architecture & Standards 5). This capability does not publish the approved text.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Reference architect (`tech:role/reference-architect`), "Reference architectures and patterns as help to meet the standards"; Design system steward (`tech:role/design-system-steward`), "Guidance on approved accessibility and design standards".
- **On the receiving side:** Product engineer (`pt:role/product-engineer`), in `tech:journey/technical-standard-proposal`, stage 8.
- **Alongside:** Standards steward (`mgmt:role/standards-steward`), in stage 6.

## How it is done

Candidate, from the graph: mode **AI-autonomous** (secondary: deterministic); provider **in-house**. Reason given there: "Publishing approved text and marking proposals as advice is rule-driven; AI can answer teams' questions on meeting a standard." Guidance and answers may be given with no person present; the Standards proposer reviews them afterwards. What follows a review that finds guidance wrong is not recorded (Open questions 4).

## Starts when

- Standards has approved a standard and it is published (`tech:journey/technical-standard-proposal`, stage 6 after the decision in stage 5; `mgmt:catalog/contract/standards-publication-and-versioning`, precondition 1).
- A team works within an approved standard and needs help to meet it (same journey, stage 8, "Help for teams working within the standard").
- A proposed standard is to be shown to teams before Standards has decided it: it is shown only as advice (graph description; context map, section 2). It may be shown, marked "proposed, not approved", from its submission to Standards until Standards decides (third open register, tech3-047; Open questions 3).
- Standards returns a proposal that has been shown as advice: the advice is marked "returned" with Standards' reason (steward survey, Architecture & Standards 5).

## Ends when

Guidance to meet the approved standard, naming its testable checks, is available to the teams; every unapproved proposal this capability shows is marked as advice; and advice for a proposal Standards returned is marked "returned" with the reason (graph description; steward survey, Architecture & Standards 5). Help in stage 8 ends when the team has what it asked for; the team's own choice is recorded in its product (`pt:capability/architecture-and-framework-selection`).

## Exceptions

Settled by a recorded decision, a domain or context map, or a contract:

- **Only an approved standard is given guidance as a standard.** Only standards approved in Standards bind teams (Technical domain map, Decisions from review "Who approves technical standards?"); nothing unapproved is published as a standard (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2).
- **A proposal is shown only as advice.** "Proposals that aren't approved stay advice" (Technical context map, section 2); the Product Team treats a proposed standard as advice (`pt:catalog/contract/architecture-and-framework-selection`, guarantee 2).
- **Guidance adds no requirement and is not a gate.** It is help to meet a published constraint; interfaces to Product Teams are "services or published constraints with help to meet them, never routine approval gates" (`CLAUDE.md`, context-map design rules; Technical domain map, purpose "Demonstrate, don't police").
- **Exceptions are not decided here.** A team asks Standards for an exception, and Standards decides after the Technical Team's advice (domain maps, Decisions from review); that advice sits in `tech:capability/standards-exception-advice`.
- **The team does the work.** Product Teams carry out the work for their own products (scope decision "Architecture & platform services").
- **No person waits before guidance is given.** Review is afterwards (graph mode and mode reason; candidate).
- **Standards publishes the approved text; this capability publishes guidance.** Guidance names the testable checks for the standard. Advice for a returned proposal is marked "returned" with the reason, not withdrawn, so its history stays visible (steward survey, Architecture & Standards 5).
- **When a proposal may be shown.** A proposed standard may be shown to teams, marked as advice ("proposed, not approved"), from its submission to Standards until Standards decides (third open register, tech3-047). Showing it binds nobody.

Not settled; each is an open question:

- How a team's question reaches Technical standards (Open questions 2).
- What follows a review that finds guidance wrong (Open questions 4).
- Guidance on a new version, and how long teams have to move to it (Open questions 5).

## Rules it depends on

- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no catalog entry.
- "Proposals that aren't approved stay advice" (Technical context map, section 2). A context-map row, not a catalog rule.
- No catalog policy or invariant governs this capability, and none was written.
- No law is stated here. Guidance on accessibility standards would rest on the approved standard, not on any law stated in this repository.

## Used by

- `tech:journey/technical-standard-proposal`, "Proposing a new technical standard", stage 6 (Publication and versioning of the approved standard, with Standards publication and versioning) and stage 8 (Help for teams working within the standard, with Architecture and framework selection). The specification and contract are written for this journey, and their general part holds for every use.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-revision` (stage 4), `tech:journey/agent-requirements-proposal` (stage 7), `tech:journey/documentation-and-permissions-check-rollout` (stage 4), `tech:journey/api-documentation-standard-revision` (stage 5), `tech:journey/product-ontology-guideline-revision` (stage 5), `tech:journey/technical-skills-framework-upkeep` (stage 2), `mgmt:journey/technical-standard-approval` (stage 5) and `mgmt:journey/standard-retirement` (stages 6 and 7).

## Specification

[`../specifications/standards-publication-and-guidance.feature`](../specifications/standards-publication-and-guidance.feature)

## Contract

[`../contracts/standards-publication-and-guidance.md`](../contracts/standards-publication-and-guidance.md) (draft). Cross-domain: [`../contracts/technical-standards-to-product-engineering-technical-standards.md`](../contracts/technical-standards-to-product-engineering-technical-standards.md) (draft, written with this entry).

## Personal data

None. Guidance names a standard and how to meet it; a proposal marked as advice names no person. A team's question may come from a person; the answer does not need to carry who asked, and whether it may is not recorded.

## Open questions

1. **The boundary with Standards' publication.** Decided (steward survey, Architecture & Standards 5): Standards publishes the approved text; this capability publishes guidance naming the testable checks and marks returned advice. Stage 6 of `tech:journey/technical-standard-proposal` then needs only Standards publication and versioning, and the graph description of this capability still says it publishes approved standards (both listed in the survey knock-on notes). Which checks a guidance names comes from Standards check definition (stage 7), so guidance follows it.
2. **How a team's question arrives.** The row is "Out to the team" on the Technical map and "Into the Product Team" on the Product Team map; no row carries a team's question into Technical standards. The mode reason has AI answering teams' questions. Until a route is agreed, answers are given only where a question has reached Technical standards by an agreed route (`tech.undecided.standards-question-route-not-defined`).
3. **When a proposal is shown to teams.** Narrowed (Q-004, open register 2 confirmation apply, confirmed by The Board on 10 December 2026): the teams a standard would bind are heard before submission in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034), not here, and `tech.undecided.standards-consultation-before-submission` is removed with no replacement. Settled (third open register, tech3-047, 10 December 2026): a proposed standard may be shown to teams, marked as advice ("proposed, not approved"), from its submission to Standards until Standards decides; contract precondition 2 says so, and `publish-proposal-as-advice` is no longer open. Closed.
4. **What follows a review that finds guidance or an answer wrong** (`tech.undecided.standard-guidance-found-wrong-at-review`).
5. **New versions.** What counts as a new version and how long teams have to move to it is not defined (`mgmt.undecided.standard-version-and-transition-rules`; gap, `tech:journey/technical-standard-revision`, stage 4). Guidance for a superseded version is not dealt with here.
6. **What the row "technical standards" carries.** The Product Team reads it as proposed standards offered as advice (`pt:catalog/contract/architecture-and-framework-selection`, Inputs); the graph description has this capability publishing approved standards with help. Reported in the run notes as a cross-team conflict.
7. **Withdrawing guidance on retirement.** `mgmt:journey/standard-retirement`, stage 7, uses this capability for "Removal of related checks and guidance"; that journey is not taken through phase 5 here.
8. **Role question, parked:** who holds the Standards proposer role is for the Management domain map's open questions.
