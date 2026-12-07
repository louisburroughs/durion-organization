---
id: tech:catalog/capability/standards-proposal-drafting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/standards-proposal-drafting]
sources:
  - ontologies/technical/domain-models/domain-map.md (purpose "Demonstrate, don't police"; Architecture & Standards, Technical standards; scope decision "Security, identity & compliance"; Decisions from review "Who approves technical standards?", "Who owns AI governance for product AI agents?", "Who sets the backup and recovery requirements every product must meet?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Reference architectures & patterns | Technical standards | proven patterns" and "Architecture decision practice (ADRs) | Technical standards | decisions"; section 2, Architecture & Standards to Management Team, customer-supplier, and Management Team to Product Teams, conformist; section 4, Management Team, "Technical standards | proposed ⇄ approved standards (Standards) | Two-way" and "Technical standards | Proposals to retire a standard, and advice on a team's request for an exception | Out to the team"; Business Support, "Technical standards | security policies | Into the Technical Team")
  - ontologies/management/domain-models/context-map.md (Technical Team, Standards rows "Technical standards" and "Proposals to retire a standard, and advice on a team's request for an exception")
  - ontologies/technical/domain-models/journey-map.md (Packaging and releasing a validated innovation, stage 7; Proposing a new technical standard, stages 1 to 5; Revising an approved technical standard, stages 1 to 3)
  - ontologies/management/domain-models/journey-map.md (Approving a technical standard; Retiring an approved standard)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, mode reason and roles; none agreed)
  - tech:catalog/capability/pattern-catalog-curation
  - tech:catalog/contract/pattern-catalog-curation
  - tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
  - mgmt:catalog/contract/standards-publication-and-versioning
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
---

# Standards proposal drafting

Drafts architectural and coding standards, revisions to approved ones and proposals to retire one, which any team may ask for, and submits them for approval; only approved standards bind teams (graph description). A proposal decides nothing: Standards, in the Management Team, approves or declines it.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain: "Proposing architectural and coding standards. The Management Team's Standards subdomain approves them; only approved standards bind teams. The Technical Team also proposes the retirement of a standard and advises on exceptions" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Standards** (Management Team, Shared Operations), "approval or decline of the proposed standards, revisions and retirements". The Technical context map carries it as "Technical standards | proposed ⇄ approved standards (Standards) | Two-way"; the Management context map words the row differently (Cross-team conflicts in the run notes; Open questions 7). Retirement proposals travel on their own row, "Proposals to retire a standard, and advice on a team's request for an exception" ([cross-domain contract](../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md)).
- **Reference architectures & patterns** (same domain), "source of proven patterns", on the row "proven patterns: Proven patterns become proposed standards". Both subdomains are in Architecture & Standards, whose shared kernel names "Pattern, decision, standard, component" (context map, section 2), so no cross-domain contract is needed for it.

It was decided that there is one path for specialised proposals: specialist subdomains draft AI agent, backup and recovery, and product ontology guideline proposals; Technical standards submits them; Standards decides them in its one approval capability (steward survey, Architecture & Standards 4, amended). Requirements for product AI agents and backup and recovery requirements are submitted by their own Technical standards capabilities (`tech:capability/ai-agent-standards-proposal`, `tech:capability/backup-and-recovery-requirements-proposal`). Product ontology guideline proposals, drafted in Knowledge Engineering, have no capability of their own in Technical standards; this capability, the subdomain's general submitting capability, submits them (a reading of the decision, which names the subdomain, not the capability; Open questions 10).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** Reference architect (`tech:role/reference-architect`), "Proven patterns and architecture decisions as source material".
- **On the receiving side:** Standards steward (`mgmt:role/standards-steward`), who brings proposed standards and retirements to an approval decision (Management graph).
- In `tech:journey/innovation-packaging-and-release`, stage 7: Reference architect and Standards proposer.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved** (secondary: AI-assisted); provider **in-house**. Reason given there: "AI can draft, revise or propose retirement; a role must own each proposal submitted because approved standards bind every team." A draft prepared with AI is not a proposal until a person holding the Standards proposer role has approved it, and nothing reaches Standards before then.

## Starts when

- In `tech:journey/innovation-packaging-and-release`, stage 7, "Offering as a candidate pattern or standard": a packaged innovation has been released and recorded (stages 1 to 6). *When* a packaged innovation should go forward as a standard proposal is a recorded gap of that stage (Open questions 1).
- A request or candidate pattern for a technical standard has been taken in (`tech:journey/technical-standard-proposal`, stage 1 before stage 2), or an approved standard has been reviewed against current practice (`tech:journey/technical-standard-revision`, stage 1 before stage 2). How a team's request reaches Technical standards is a recorded gap (Open questions 2).
- A team asks for a standard to be retired, or the Technical Team finds it obsolete (`mgmt:journey/standard-retirement`, trigger and stage 3); any team may ask (domain maps, Decisions from review).

## Ends when

A proposed standard, revision or retirement, approved by the Standards proposer, has been submitted to Standards; or the Standards proposer has declined the draft, and nothing is submitted. Standards' decision on it is made in Standards (`mgmt:capability/technical-standards-approval`); the Management journey's outcome is that the standard is approved, versioned and published, "or it is returned to the Technical Team with reasons" (Management journey map, *Approving a technical standard*).

## Exceptions

Settled by a recorded decision, a domain or context map, a contract or a catalog rule:

- **A proposal binds no team.** Only standards approved in Standards bind teams; proposals that are not approved stay advice (Technical domain map, Decisions from review "Who approves technical standards?"; context map, section 2, Management Team to Product Teams, "Proposals that aren't approved stay advice"). Nothing unapproved is published as a standard (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2).
- **A retirement proposal retires nothing.** The Technical Team proposes a retirement, any team may ask it to, and Standards approves (Technical and Management domain maps, Decisions from review). Until then the standard still applies.
- **A person owns each proposal.** A draft prepared with AI is not submitted until the Standards proposer has approved it (graph mode reason; candidate).
- **Security and privacy policies are taken as given.** Business Support's security and privacy policies are among the constraints a team accepts as they are, and the Technical Team applies them in its standards (`bss:catalog/policy/security-policies-published-once-for-every-team`, points 2 and 4; Technical scope decision "Security, identity & compliance"). Building them in sits in Security policy incorporation (`tech:capability/security-policy-incorporation`), not here.
- **A revision or retirement concerns a published standard.** A change or retirement can be published only for a standard already published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).

Not settled; each is an open question:

- When a packaged innovation goes forward as a standard proposal (Open questions 1).
- How a team's request for a standard or a retirement reaches Technical standards (Open questions 2).
- Whether the teams a standard would bind are consulted before submission (Open questions 3).
- What a proposal holds, including whether a retirement names a successor (Open questions 4).
- What happens after Standards declines a proposal (Open questions 5).

## Rules it depends on

- [Security policies are published once for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft), points 2 and 4.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1: a packaged innovation is recorded as a recommendation there, which is not a standard.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no Technical catalog entry.
- "The Technical Team proposes a retirement, and any team may ask it to; Standards approves" (Technical and Management domain maps, Decisions from review). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/innovation-packaging-and-release`, "Packaging and releasing a validated innovation", stage 7, Offering as a candidate pattern or standard, with Pattern catalog curation. The specification and contract are written for this journey, and their general part holds for every use.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-standard-proposal` (stage 2), `tech:journey/technical-standard-revision` (stage 2), `tech:journey/design-and-accessibility-practice-update` (stage 3), `tech:journey/api-documentation-standard-revision` (stage 2), `mgmt:journey/technical-standard-approval` (stage 1), `mgmt:journey/regulatory-requirement-to-standard` (stage 3), `mgmt:journey/standard-retirement` (stage 3) and `bss:journey/security-policy-lifecycle` (stage 4).

## Specification

[`../specifications/standards-proposal-drafting.feature`](../specifications/standards-proposal-drafting.feature)

## Contract

[`../contracts/standards-proposal-drafting.md`](../contracts/standards-proposal-drafting.md) (draft). Cross-domain: [`../contracts/technical-standards-to-standards-proposed-and-approved-standards.md`](../contracts/technical-standards-to-standards-proposed-and-approved-standards.md) (draft, written with this entry) and, for retirements, [`../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md`](../contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (draft; its retirement side is still marked Open).

## Personal data

None. A proposal names a standard, what it requires and what it draws on; it names no person.

## Open questions

1. **A packaged innovation as a standard proposal.** "When a packaged innovation should go forward as a standard proposal is not decided; only Standards-approved standards bind" (gap, `tech:journey/innovation-packaging-and-release`, stage 7). No context-map row carries a packaged innovation from Packaging & dissemination to Technical standards; the only recorded route for something proven to become a proposed standard is through the pattern catalog ("proven patterns"). Until decided, no scenario drafts a proposal from a packaged innovation. For the steward: it decides whether stage 7 can end with a proposed standard.
2. **How a request arrives.** "No capability for receiving and triaging standards requests from any team; the domain map says any team may ask but not how a request arrives" (gap, `tech:journey/technical-standard-proposal`, stage 1); also "No intake capability for retirement requests from other teams" (gap, `mgmt:journey/standard-retirement`, stage 1). No context-map row carries a request from a Product Team or Business Support into Technical standards.
3. **Consultation before submission.** "No capability covers consulting Product Teams on a draft before submission; whether consultation is required is not decided" (gap, `tech:journey/technical-standard-proposal`, stage 4). Any consultation could not become a routine approval gate (`CLAUDE.md`, context-map design rules).
4. **What a proposal holds.** No content is recorded for a proposed standard, a revision or a retirement proposal. The Management side publishes a retirement "with its successor named if any" (`mgmt:journey/standard-retirement`, outcome; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 4); whether the proposal names the successor is not recorded (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`, open question 3).
5. **After a decline.** A proposal may be "returned to the Technical Team with reasons" (Management journey outcome); whether it may be redrafted and submitted again, and how the reasons are kept, is not recorded.
6. **Who drafts a working standard from a regulatory requirement.** "Whether Standards drafts the translated standard itself or asks the Technical Team to propose it is not set" (gap, `mgmt:journey/regulatory-requirement-to-standard`, stage 3; `mgmt.undecided.working-standard-drafting-route`).
7. **The two context maps word the row differently.** Technical: "proposed ⇄ approved standards (Standards)", two-way; Management: "Technical standards", out to the Technical Team. Needs agreement from `mgmt-shared-operations`.
8. **The boundary with publication.** Decided (steward survey, Architecture & Standards 5): Standards publishes the approved text; Technical standards publishes guidance naming the testable checks and marks advice for a returned proposal "returned" with the reason. This capability publishes nothing.
9. **Role question, parked:** who holds the Standards proposer role is for the Management domain map's open questions.
10. **Product ontology guideline proposals.** The decision (steward survey, Architecture & Standards 4) has Technical standards submit them; that this capability is the submitting step is a reading, to be confirmed with `tech-knowledge-engineering` and `mgmt-shared-operations`. `mgmt:journey/product-ontology-guideline-approval` would gain this capability at its submission stage (survey knock-on notes). Which Knowledge Engineering capability drafts them is that domain's.
