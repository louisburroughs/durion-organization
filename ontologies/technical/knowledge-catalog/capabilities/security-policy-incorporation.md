---
id: tech:catalog/capability/security-policy-incorporation
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/security-policy-incorporation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Technical standards row; scope decision "Security, identity & compliance"; Decisions from review, "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (design principle 2, "Demonstrate, don't police"; Business Support Team, "Technical standards | security policies | Into the Technical Team"; Management Team, "Technical standards | proposed ⇄ approved standards (Standards) | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Releasing an MCP tool catalog generator, stage 3; Proposing a technical standard, stage 3; Revising an approved technical standard, stage 2; Revising the product-ontology guidelines, stage 3; the two AI agent requirements journeys, stage 2)
  - ontologies/business-support/domain-models/journey-map.md (security policy lifecycle, stage 4)
  - ontologies/management/domain-models/journey-map.md (technical standard approval, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, owner)
  - bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies
  - bss:catalog/contract/security-policy-and-standards
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - tech:catalog/contract/mcp-tool-catalog-generation
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-79)
---

# Security policy incorporation

Builds Business Support's security and privacy policies into the standards the Technical Team proposes (graph description). It carries the published policy into a proposed standard without losing or altering anything in it; it writes no security policy, changes none and makes nothing binding.

## Where it sits

Subdomain **Technical standards**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Business Support's **Security policy & risk** ("setting of the security policies the standards apply"). The published policies reach Technical standards on the context-map row "Technical standards | security policies; a request for a standard, a revision or a retirement, into the one intake | Two-way" (tech3-032) ("Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling"); Business Support owns that row's cross-domain contract, [`security-policy-risk-to-technical-standards-security-policies`](../../../business-support/knowledge-catalog/contracts/security-policy-risk-to-technical-standards-security-policies.md). The proposed standard that carries the incorporated policy goes to the Management Team's **Standards** on the row "proposed ⇄ approved standards (Standards)".

## Roles

- **Accountable:** Standards proposer (`tech:role/standards-proposer`).
- **Contributing:** none in the graph.
- **Named in journeys:** Security risk architect (`bss:role/security-risk-architect`) and Privacy officer (`bss:role/privacy-officer`), Business Support, in the stages that use this capability; Standards steward (`mgmt:role/standards-steward`) in `bss:journey/security-policy-lifecycle`, stage 4.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can map policy clauses into draft standards; a role confirms nothing in Business Support's policy was lost or altered." Here: AI maps the clauses of a published policy into a draft standard, and the Standards proposer confirms or declines the mapping before the draft goes further.

## Starts when

- A technical standard is proposed or revised and a published security or privacy policy bears on it (`tech:journey/technical-standard-proposal`, stage 3; `tech:journey/technical-standard-revision`, stage 2; `tech:journey/product-ontology-guideline-revision`, stage 3; `tech:journey/agent-requirements-proposal` and `tech:journey/ai-agent-requirements-proposal`, stage 2; `mgmt:journey/technical-standard-approval`, stage 1).
- Business Support publishes a security policy that is to be built into technical standards (`bss:journey/security-policy-lifecycle`, stage 4).
- It does not start from `tech:journey/mcp-generator-release`: this capability leaves stage 3 of that journey (Q-119 option B, open register 2 confirmation apply, confirmed by The Board on 10 December 2026, C-30 item 3). The generator check there sits in MCP tool generation (AI & Agent Engineering 3); this capability only carries the policy into a proposed standard, which may be the permission-mapping standard the check uses once Standards approves it (Open questions 1).

## Ends when

The Standards proposer has confirmed that the published policy's clauses are carried into the draft standard with nothing lost or altered, and the draft continues as a proposal to Standards. It binds no team until Standards approves it.

## Exceptions

Settled by a recorded decision, a domain or context map, or a catalog rule:

- **Only a published policy is built in.** The row carries policies Security policy & risk has approved and published; a draft is not built into a standard (`bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies`, error behaviour; `bss:catalog/policy/security-policies-published-once-for-every-team`).
- **The policy is not changed.** Technical standards may read the published policies and build them into standard proposals; it may not keep its own version of a security policy or change one (same contract, Permitted interactions; same policy, point 3).
- **The proposal binds nobody until approved.** Only standards approved in Standards bind teams (Technical domain map, Decisions from review, "Who approves technical standards?"). The published security policy itself binds every team already, as Business Support's policy (same policy, points 2 and 4); incorporation adds nothing to that.
- **No policy covers the need.** Where a proposed standard needs a security policy that does not exist, none is invented here; the need goes to the Security risk architect (`bss.not-found.no-security-policy-covers-question`, same contract).
- **No generator check here.** MCP tool generation tests each generator version against an approved permission-mapping standard before release (steward survey, AI & Agent Engineering 3; Open questions 1).
- **Security sits in Business Support.** Security, identity and compliance moved to Business Support's Data Management & Security; the Technical Team applies its policies in standards and tooling (Technical domain map, scope decision "Security, identity & compliance").

Not settled; each is an open question:

- How privacy requirements reach Technical standards (Open questions 2).
- What happens to an incorporation, or a proposal built on it, when the policy is revised or retired (Open questions 3).
- Whether a security standard binds before it is incorporated into an approved technical standard (Open questions 4).

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft).
- Recorded, not as a catalog entry: "Only approved standards are binding" (Technical domain map, Decisions from review; Management domain map, Standards row).
- Engineering principles (accepted): EP-SEC-11 ([security](../policies/engineering-principles-security.md)); EP-UX-12 ([user experience](../policies/engineering-principles-user-experience.md)).

## Used by

- Written first for `tech:journey/mcp-generator-release`, stage 3. That stage no longer uses this capability (Q-119 option B; C-30 item 3, 10 December 2026): it uses MCP tool catalog generation, where the check runs, and keeps Security policy and standards (Business Support Team). The specification and contract describe the capability itself and stand for the journeys below.
- In the graphs: `tech:journey/technical-standard-proposal` (stage 3), `tech:journey/technical-standard-revision` (stage 2), `tech:journey/agent-requirements-proposal` (stage 2), `tech:journey/ai-agent-requirements-proposal` (stage 2), `tech:journey/product-ontology-guideline-revision` (stage 3), `mgmt:journey/technical-standard-approval` (stage 1) and `bss:journey/security-policy-lifecycle` (stage 4).

## Specification

[`../specifications/security-policy-incorporation.feature`](../specifications/security-policy-incorporation.feature)

## Contract

[`../contracts/security-policy-incorporation.md`](../contracts/security-policy-incorporation.md) (draft). Cross-domain, owned by Business Support: [`security-policy-risk-to-technical-standards-security-policies`](../../../business-support/knowledge-catalog/contracts/security-policy-risk-to-technical-standards-security-policies.md).

## Personal data

None is needed. A policy and a proposed standard state rules, not facts about people. No law is stated here.

## Open questions

1. **The permission-mapping check in the generator release.** Decided (steward survey, AI & Agent Engineering 3): an approved standard sets the permission-mapping rules; MCP tool generation tests each generator version against it before release; a mapping granting more than `permissions.yaml` allows is referred to Business Support's Data Management & Security. The check does not sit here: this capability can only carry the published security policy into the proposed permission-mapping standard. A request to check a generator here is refused with the proposed code `tech.declined.generator-check-sits-in-mcp-tool-generation`, which replaces the retired `tech.undecided.generator-security-check-not-defined` (open register 2, confirmations point 16, 10 December 2026). Decided (Q-119 option B, confirmed by The Board on 10 December 2026, C-30 item 3): this capability leaves stage 3 of `tech:journey/mcp-generator-release`, and the edge `mcp-tool-catalog-generation` `precedes` `security-policy-incorporation` is removed, not redrawn and not made `requires`; the dependency binds through `mcp-tool-catalog-generation` precondition 4 and `tech.not-ready.permission-mapping-standard-not-approved`. The content to propose is set (The Board, P-79, tech3-062, third open register, 10 December 2026, recommended option of `tech-ai-agent-engineering`): six rules (a tool exists only for an operation with a permission entry; it carries exactly that permission; approval stays; no agent-callable tool where the operation allows no agent; the personal-data flag is carried; any widening is a failed test). It is a Technical Team proposal, to go to Standards through `tech:capability/standards-proposal-drafting`, and it binds nobody until Standards approves it. Not yet drafted or submitted.
2. **Privacy requirements.** The graph description and the context-map note name "security and privacy policies", but the only row into Technical standards carries "security policies"; Business Support's "privacy requirements" row goes to Product Teams only. Needs agreement from `bss-data-management-security`.
3. **Revision or retirement of a policy.** Business Support gives notice when a policy is revised or retired (`bss:catalog/contract/security-policy-and-standards`, guarantee 3); what then happens to a proposal or an approved standard that incorporated it is not recorded.
4. **Binding before approval.** Whether a security standard written in Security policy & risk binds teams before it is incorporated into an approved technical standard (`bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies`, open question 1). Needs agreement from `bss-data-management-security` and `mgmt-shared-operations`.
5. **Business Support's view of the mapping.** Journeys name the Security risk architect and the Privacy officer at this stage, but no row carries a draft incorporation back to Security policy & risk; whether Business Support confirms that nothing was lost or altered is not recorded.
