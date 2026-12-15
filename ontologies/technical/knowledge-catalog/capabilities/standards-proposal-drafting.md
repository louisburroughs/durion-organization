---
id: tech:catalog/capability/standards-proposal-drafting
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/standards-proposal-drafting]
sources:
  - ontologies/technical/domain-models/domain-map.md (purpose "Demonstrate, don't police"; Architecture & Standards, Technical standards; scope decision "Security, identity & compliance"; Decisions from review "Who approves technical standards?", "Who owns AI governance for product AI agents?", "Who sets the backup and recovery requirements every product must meet?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Reference architectures & patterns | Technical standards | proven patterns" and "Architecture decision practice (ADRs) | Technical standards | decisions"; section 2, Architecture & Standards to Management Team, customer-supplier, and Management Team to Product Teams, conformist; section 4, Management Team, "Technical standards | proposed ⇄ approved standards (Standards) | Two-way" and "Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team"; Business Support, "Technical standards | security policies | Into the Technical Team")
  - ontologies/management/domain-models/context-map.md (Technical Team, Standards rows "Technical standards" and "Proposals to retire a standard, and advice on a team's request for an exception")
  - ontologies/technical/domain-models/journey-map.md (Packaging and releasing a validated innovation, stage 7; Proposing a new technical standard, stages 1 to 5; Revising an approved technical standard, stages 1 to 3)
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard; Retiring an approved standard)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason and roles)
  - tech:catalog/capability/pattern-catalog-curation
  - tech:catalog/contract/pattern-catalog-curation
  - tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
  - mgmt:catalog/contract/standards-publication-and-versioning
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-043)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-026, tech3-032, tech3-046, tech3-048)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-052)
---

# Standards proposal drafting

Drafts architectural and coding standards, revisions to approved ones and proposals to retire one, which any team may ask for, and submits them for approval; only approved standards bind teams (graph description). A proposal decides nothing: Standards, in the Management Team, approves or declines it.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain: "Proposing architectural and coding standards. The Management Team's Standards subdomain approves them; only approved standards bind teams. The Technical Team also proposes the retirement of a standard and advises on exceptions" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Standards** (Management Team, Shared Operations), "approval or decline of the proposed standards, revisions and retirements". The Technical context map carries it as "Technical standards | proposed ⇄ approved standards (Standards) | Two-way"; the Management context map words the row differently (Cross-team conflicts in the run notes; Open questions 7). Retirement proposals travel on their own row, "Proposals to retire a standard, and advice on a team's request for an exception" ([cross-domain contract](../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md)).
- **Reference architectures & patterns** (same domain), "source of proven patterns", on the row "proven patterns: Proven patterns become proposed standards". Both subdomains are in Architecture & Standards, whose shared kernel names "Pattern, decision, standard, component" (context map, section 2), so no cross-domain contract is needed for it.

It was decided that there is one path for specialised proposals: specialist subdomains draft AI agent, backup and recovery, and product ontology guideline proposals; Technical standards submits them; Standards decides them in its one approval capability (steward survey, Architecture & Standards 4, amended). Requirements for product AI agents and backup and recovery requirements are submitted by their own Technical standards capabilities (`tech:capability/ai-agent-standards-proposal`, `tech:capability/backup-and-recovery-requirements-proposal`). Product ontology guideline proposals, drafted in Knowledge Engineering, have no capability of their own in Technical standards; this capability, the subdomain's general submitting capability, submits them, with `tech:capability/product-ontology-guideline-drafting` handing its draft to it (decided 9 December 2026, tech-043; Open questions 10).

## Roles

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Reference architect (`tech:role/reference-architect`), "Proven patterns and architecture decisions as source material".
- **On the receiving side:** Standards steward (`mgmt:role/standards-steward`), who brings proposed standards and retirements to an approval decision (Management graph).
- In `tech:journey/innovation-packaging-and-release`, stage 7: Reference architect and Standards proposer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved** (secondary: AI-assisted); provider **in-house**. Reason given there: "AI can draft, revise or propose retirement; a role must own each proposal submitted because approved standards bind every team." A draft prepared with AI is not a proposal until a person holding the Standards proposer role has approved it, and nothing reaches Standards before then.

## Starts when

- In `tech:journey/innovation-packaging-and-release`, stage 7, "Offering as a candidate pattern or standard": a packaged innovation reaches this capability only through the pattern catalog, once proven in use, as a proven pattern (Technical steward-survey decisions, Experimentation & Innovation 7; Open questions 1).
- A request or candidate pattern for a technical standard has been taken in (`tech:journey/technical-standard-proposal`, stage 1 before stage 2), or an approved standard has been reviewed against current practice (`tech:journey/technical-standard-revision`, stage 1 before stage 2). Teams' requests enter through one intake in Technical standards (Experimentation & Innovation 7), held by this capability (Q-123; Open questions 2). This capability, through `record-standard-request`, is the intake at stage 1 of `tech:journey/technical-standard-proposal` and of `mgmt:journey/standard-retirement` (third open register, tech3-026). Whether the intake is at stage 1 or stage 3 of `mgmt:journey/standard-retirement` is open: the graph has stage 3.
- A team asks for a standard to be retired, or the Technical Team finds it obsolete (`mgmt:journey/standard-retirement`, trigger and stage 3); any team may ask (domain maps, Decisions from review).
- Standards has returned a proposal with reasons, and it is redrafted to answer each of them (third open register, tech3-046; Exceptions).

## Ends when

A proposed standard, revision or retirement, approved by the Standards proposer and recording the comments of the teams it would bind, has been submitted to Standards; or the Standards proposer has declined the draft, and nothing is submitted. Standards' decision on it is made in Standards (`mgmt:capability/technical-standards-approval`), by Management Team consensus with the CTO's agreement, and recorded there with its reasons (Management steward-survey decisions, Shared Operations 1); the Management journey's outcome is that the standard is approved, versioned and published, "or it is returned to the Technical Team with reasons" (Management journey map, *Approving a technical standard*).

## Exceptions

Settled by a recorded decision, a domain or context map, a contract or a catalog rule:

- **A proposal binds no team.** Only standards approved in Standards bind teams; proposals that are not approved stay advice (Technical domain map, Decisions from review "Who approves technical standards?"; context map, section 2, Management Team to Product Teams, "Proposals that aren't approved stay advice"). Nothing unapproved is published as a standard (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2).
- **A retirement proposal retires nothing.** The Technical Team proposes a retirement, any team may ask it to, and Standards approves (Technical and Management domain maps, Decisions from review). Until then the standard still applies.
- **A person owns each proposal.** A draft prepared with AI is not submitted until the Standards proposer has approved it (graph mode reason; candidate).
- **Security and privacy policies are taken as given.** Business Support's security and privacy policies are among the constraints a team accepts as they are, and the Technical Team applies them in its standards (`bss:catalog/policy/security-policies-published-once-for-every-team`, points 2 and 4; Technical scope decision "Security, identity & compliance"). Building them in sits in Security policy incorporation (`tech:capability/security-policy-incorporation`), not here.
- **A revision or retirement concerns a published standard.** A change or retirement can be published only for a standard already published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
- **The teams a proposal would bind are heard first.** They comment on the draft without approving it, and their comments are recorded in the proposal; Standards holds no separate consultation (Management steward-survey decisions, Shared Operations 2; Technical, Experimentation & Innovation 7). For a product ontology guideline change, Product Teams' stewards are heard before it goes to Standards (Product Team steward-survey decisions, Product Ontology 18).
- **A packaged innovation comes only as a proven pattern.** It reaches a standard proposal only through the pattern catalog, once proven in use (Experimentation & Innovation 7).
- **Standards decides by consensus with the CTO's agreement.** Every standard, AI agent and backup and recovery requirements included, is decided in Standards by Management Team consensus with the CTO's agreement (Shared Operations 1).
- **Requests travel on the existing standards rows.** A request from another team for a standard, a revision or a retirement comes into the one intake on the existing two-way rows with the Product Team (Product engineering), Business Support (the security policies row) and the Management Team (Standards), widened to carry it. The rows stay a request channel, never an approval gate, and Business Support's security policies remain constraints teams accept as they are (third open register, tech3-032).
- **A returned proposal may come back.** A proposal Standards returned may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons. There is no limit on resubmissions. A new version that does not answer each reason is not submitted (third open register, tech3-046).

Not settled; each is an open question:

- What a proposal holds, including whether a retirement names a successor (Open questions 4).

## Rules it depends on

- [Security policies are published once for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft), points 2 and 4.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1: a packaged innovation is recorded as a recommendation there, which is not a standard.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no Technical catalog entry.
- "The Technical Team proposes a retirement, and any team may ask it to; Standards approves" (Technical and Management domain maps, Decisions from review). Recorded; no catalog entry.
- Engineering principles (accepted): EP-ARC-13 ([architecture](../policies/engineering-principles-architecture.md)); EP-SEC-04 and -10 ([security](../policies/engineering-principles-security.md)).
- No law is stated here.

## Used by

- `tech:journey/innovation-packaging-and-release`, "Packaging and releasing a validated innovation", stage 7, Offering as a candidate pattern or standard, with Pattern catalog curation. The specification and contract are written for this journey, and their general part holds for every use.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-proposal` (stages 1, 2 and 4), `tech:journey/technical-standard-revision` (stage 2), `tech:journey/design-and-accessibility-practice-update` (stage 3), `tech:journey/api-documentation-standard-revision` (stage 2), `mgmt:journey/technical-standard-approval` (stage 1), `mgmt:journey/product-ontology-guideline-approval` (stage 1), `mgmt:journey/regulatory-requirement-to-standard` (stage 3), `mgmt:journey/standard-retirement` (stage 3) and `bss:journey/security-policy-lifecycle` (stage 4).

## Specification

[`../specifications/standards-proposal-drafting.feature`](../specifications/standards-proposal-drafting.feature)

## Contract

[`../contracts/standards-proposal-drafting.md`](../contracts/standards-proposal-drafting.md) (draft). Cross-domain: [`../contracts/technical-standards-to-standards-proposed-and-approved-standards.md`](../contracts/technical-standards-to-standards-proposed-and-approved-standards.md) (draft, written with this entry) and, for retirements, [`../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md`](../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (draft; its retirement side is still marked Open).

## Personal data

None. A proposal names a standard, what it requires and what it draws on; it names no person.

## Open questions

1. **A packaged innovation as a standard proposal.** Settled: a packaged innovation reaches a standard proposal only through the pattern catalog, once proven in use (Experimentation & Innovation 7). The gap at `tech:journey/innovation-packaging-and-release`, stage 7, can be closed (graph change reported by `tech-experimentation-innovation`).
2. **How a request arrives.** Settled in part: teams' requests enter through one intake in Technical standards (Experimentation & Innovation 7), and this capability holds it (Q-123, open register 2 confirmation apply, confirmed by The Board on 10 December 2026; no capability is added; operation `record-standard-request`; contract guarantee 11). A packaged innovation is not taken as a request. Settled since (third open register, 10 December 2026): a request travels on the existing rows with the Product Team (Product engineering, "technical standards"), Business Support ("security policies") and the Management Team ("proposed ⇄ approved standards (Standards)"), each widened to two-way with "a request for a standard, a revision or a retirement, into the one intake (Q-123)" and drawn on both maps by `context-map-cartographer`; it stays a request channel, never an approval gate (tech3-032). This capability (`record-standard-request`) replaces the intake gap at stage 1 of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement` (tech3-026). The mode of `record-standard-request` stays AI-led and human-approved, approved by the Standards proposer (tech3-048).
3. **Consultation before submission.** Settled: the teams a proposal would bind comment on the draft without approving it, and the proposal records their comments; Standards holds no separate consultation (Shared Operations 2; Experimentation & Innovation 7); for a product ontology guideline, Product Teams' stewards are heard (Product Ontology 18). This capability is used at stage 4 of `tech:journey/technical-standard-proposal` to gather them; no context-map row carries them.
4. **What a proposal holds.** No content is recorded for a proposed standard, a revision or a retirement proposal. The Management side publishes a retirement "with its successor named if any" (`mgmt:journey/standard-retirement`, outcome; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 4); whether the proposal names the successor is not recorded (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`, open question 3). Where a proposal is written is settled (fifth open register, tech5-052, 11 December 2026): one file per proposal in `ontologies/technical/domain-models/standards-proposals/<slug>.md`, front matter `id: tech:standards-proposal/<slug>`, `status` (draft, proposed, approved, returned or retired), `owner`, `contributors` and `sources`; a file's status becomes `approved` only once Standards' decision is recorded in the Management domain map (`mgmt-shared-operations`). The first five files are drafted (tech5-020 to tech5-022).
5. **After a decline.** Settled (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons; there is no limit on resubmissions. `tech.undecided.standard-proposal-resubmission-after-decline` retires; a new version that does not answer each reason raises `tech.declined.resubmission-without-response-to-reasons`. How the reasons are kept stays with Standards, which records its decision with its reasons (Shared Operations 1).
6. **Who drafts a working standard from a regulatory requirement.** "Whether Standards drafts the translated standard itself or asks the Technical Team to propose it is not set" (gap, `mgmt:journey/regulatory-requirement-to-standard`, stage 3; `mgmt.undecided.working-standard-drafting-route`).
7. **The two context maps word the row differently.** Technical: "proposed ⇄ approved standards (Standards)", two-way; Management: "Technical standards", out to the Technical Team. Needs agreement from `mgmt-shared-operations`.
8. **The boundary with publication.** Decided (steward survey, Architecture & Standards 5): Standards publishes the approved text; Technical standards publishes guidance naming the testable checks and marks advice for a returned proposal "returned" with the reason. This capability publishes nothing.
9. **Role question, parked:** who holds the Standards proposer role is for the Management domain map's open questions.
10. **Product ontology guideline proposals.** Decided (tech-043, 9 December 2026): this capability is the one that submits product ontology guideline proposals, with `tech:capability/product-ontology-guideline-drafting` handing its draft to it; a context-map row Ontology engineering methods to Technical standards (customer-supplier) is drawn in the Technical map only. Confirm with `mgmt-shared-operations` is no longer needed for the submitting step. `mgmt:journey/product-ontology-guideline-approval` uses it at stage 1. Which Knowledge Engineering capability drafts them is that domain's.
