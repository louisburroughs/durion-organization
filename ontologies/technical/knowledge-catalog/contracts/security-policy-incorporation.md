---
id: tech:catalog/contract/security-policy-incorporation
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/security-policy-incorporation
graph_nodes: [tech:capability/security-policy-incorporation]
sources:
  - tech:catalog/capability/security-policy-incorporation
  - tech:catalog/specification/security-policy-incorporation
  - bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies
  - bss:catalog/contract/security-policy-and-standards
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - tech:catalog/contract/mcp-tool-catalog-generation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-user-experience
---

# Security policy incorporation: capability contract

Promises Standards (Management Team), and every team a standard may later bind, that a proposed technical standard carries Business Support's published security policy with nothing lost or altered, confirmed by the Standards proposer; and promises Security policy & risk that only published policies are used in Technical standards, and that no version of a policy is kept or changed there. Written first for `tech:journey/mcp-generator-release`, stage 3, which no longer uses this capability (Q-119 option B; C-30 item 3, 10 December 2026); the generator check sits in MCP tool generation (guarantee 6; open question 1). The names "mapped draft" and "confirmed incorporation" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published security policy | A security policy or standard every team must meet, with its explanation | Security policy & risk (Business Support), on the row "security policies" (`bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies`) | no | always |
| Notice of a revision or retirement | That a published policy was revised or retired, and what replaces it | Security policy & risk, same row | no | when it happens; *Proposed:* what follows is open (open question 3) |
| The draft standard | The technical standard being proposed or revised | Technical standards, same subdomain (`tech:journey/technical-standard-proposal`, stage 2) | no | always |
| The mapped draft | The policy's clauses mapped into the draft standard with AI help (graph mode reason) | Technical standards, same subdomain | no | always |
| The confirmation or the decline | The Standards proposer's finding that nothing in the policy was lost or altered, or that something was | Standards proposer (`tech:role/standards-proposer`) | no | always, before the proposal goes on |
| *Proposed.* Privacy requirements | Business Support's privacy requirements to build in | Open: no row carries them to Technical standards (open question 2) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The mapped draft, awaiting confirmation | The draft standard with the policy's clauses mapped in | Standards proposer | no |
| A confirmed incorporation | The proposed standard carrying the published policy, confirmed as complete and unaltered | Technical standards, which submits the proposal to Standards on the row "proposed ⇄ approved standards (Standards)" | no |
| *Proposed.* That the mapping does not stand | That the mapping was declined or not confirmed | Technical standards | no |

## Preconditions

1. The security policy is approved and published by Security policy & risk (scenario "Only a published policy is built into a standard"; cross-domain contract, error behaviour).
2. A draft standard exists that the policy bears on (scenario "A published security policy is carried into a proposed standard ...", Given).
3. For the proposal to go on: the Standards proposer has confirmed that nothing in the policy was lost or altered (same scenario; graph owner and mode reason).
4. For a confirmed incorporation to be read: one has been confirmed (guarantee 1).

## Guarantees

1. A proposed standard carries an incorporated policy only once the Standards proposer has confirmed nothing in it was lost or altered (scenario "A published security policy is carried into a proposed standard once the Standards proposer confirms it").
2. *Proposed.* A mapping that is declined or not confirmed is not carried into the proposal; confirmed incorporations and the published policy are unchanged (scenario "A mapping that loses or alters the policy goes nowhere").
3. Only published policies are incorporated; a draft policy is never built into a standard (scenario "Only a published policy is built into a standard"; `bss:catalog/policy/security-policies-published-once-for-every-team`).
4. No version of a security policy is kept in Technical standards, and none is changed there; a change to a policy is for Security policy & risk (scenario "No version of a policy is kept in Technical standards and no policy is changed"; cross-domain contract, Permitted interactions; same policy, point 3).
5. The proposal binds no team until Standards approves it, and incorporation neither adds to nor takes from the force the published policy already has as Business Support's policy (scenario "The proposal binds no team until it is approved in Standards"; Technical domain map, "Who approves technical standards?"; same policy, points 2 and 4).

6. No MCP generator's permission mapping is checked here: MCP tool generation tests each generator version against an approved permission-mapping standard before release, and a mapping granting more than `permissions.yaml` allows is referred to Business Support's Data Management & Security (steward survey, AI & Agent Engineering 3). This capability only carries the published policy into a proposed standard, which may be that permission-mapping standard.

It promises nothing about privacy requirements, or about what follows the revision or retirement of an incorporated policy (open questions 2 and 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft security policy is to be built into a standard | `bss.not-ready.security-policy-not-approved` (existing) | Nothing is incorporated (guarantee 3) | Uses only published policies |
| A proposed standard needs a security policy that does not exist | `bss.not-found.no-security-policy-covers-question` (existing) | No policy is invented (guarantee 4) | Takes the need to the Security risk architect |
| *Proposed.* The incorporation is to go on, or be read as confirmed, before the Standards proposer confirms it (precondition 3) | `tech.not-ready.security-policy-incorporation-not-confirmed` (new) | Nothing goes on in the proposal (guarantee 2) | Takes the mapped draft to the Standards proposer |
| *Proposed.* The Standards proposer finds something lost or altered | `tech.declined.security-policy-incorporation-not-accepted` (new) | Not carried into the proposal; the policy is unchanged (guarantee 2) | Maps the policy again from the published text |
| An incorporation is asked about, confirmed or declined and none exists | `tech.not-found.security-policy-incorporation-not-found` (new) | Nothing is changed | Has the mapping drafted |
| The incorporation is asked to weaken, extend or restate a policy, or to keep a version of it in Technical standards | `tech.declined.security-policy-changed-only-by-security-policy-risk` (new) | Nothing in the policy is changed (guarantee 4) | Takes the change to Security policy & risk |
| A proposal carrying an incorporated policy is relied on as binding before Standards approves it | `mgmt.not-ready.standard-not-approved` (existing) | It binds no team (guarantee 5) | Takes the proposal through Standards |
| A generator's permission mapping is to be checked here against security policy before release | `tech.declined.generator-check-sits-in-mcp-tool-generation` (new, **Proposal**; open register 2, confirmations point 16) | Nothing is described as checked here (guarantee 6) | MCP tool generation tests the generator version against the approved permission-mapping standard (AI & Agent Engineering 3) |
| *Proposed.* Privacy requirements are to be built into a standard | `tech.undecided.privacy-requirements-route-to-technical-standards` (new) | Nothing is incorporated on an assumed route | Stops and raises the open question (open question 2) |
| *Proposed.* An incorporated policy is revised or retired and a proposal or standard built on it is to be kept, redrafted or withdrawn | `tech.undecided.incorporation-after-policy-revision` (new) | The proposal or standard is not changed on an assumed rule | Stops and raises the open question (open question 3) |

## Rules enforced

- [`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md): guarantees 3, 4 and 5.
- "Only approved standards are binding" (Technical domain map, Decisions from review; Management domain map, Standards row): guarantee 5. No catalog entry.
- The accepted specification's first scenario: precondition 3 and guarantee 1. Guarantee 2 rests on a @proposed scenario.
- Engineering principles named by the accepted specification: [security](../policies/engineering-principles-security.md) (EP-SEC-11), [user experience](../policies/engineering-principles-user-experience.md) (EP-UX-12). Which term each enforces is open.

## Related capabilities

Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security policy incorporation | requires | Security policy and standards (`bss:capability/security-policy-and-standards`, Business Support) | Precondition 1: a published policy exists only because Security policy & risk approved and published it (cross-domain contract) |

The edge `mcp-tool-catalog-generation` `precedes` `security-policy-incorporation` is removed and not redrawn, not as `requires` either (Q-119 option B, confirmed by The Board on 10 December 2026): MCP tool generation depends on an **approved** permission-mapping standard (its precondition 4, `tech.not-ready.permission-mapping-standard-not-approved`; AI & Agent Engineering 3), not on this capability, which only carries policy into a proposed standard (guarantee 6). No `requires` edge to a Standards capability is drawn; none is needed under option B.

Not reported: an edge with Sandbox provisioning, Cross-context validation, Component maintenance and release or the Product Team's capabilities; no source shows anything passing between them and this capability.

## Links

- Capability entry: [`../capabilities/security-policy-incorporation.md`](../capabilities/security-policy-incorporation.md)
- Specification: [`../specifications/security-policy-incorporation.feature`](../specifications/security-policy-incorporation.feature)
- Rules: [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"; scope decision "Security, identity & compliance".
- Cross-domain contracts it relies on: [`security-policy-risk-to-technical-standards-security-policies`](../../../business-support/knowledge-catalog/contracts/security-policy-risk-to-technical-standards-security-policies.md) (Business Support, draft). None written for the row "proposed ⇄ approved standards (Standards)": the proposal is submitted by Standards proposal drafting, not by this capability.

## Open questions

1. Decided (steward survey, AI & Agent Engineering 3): the generator check sits in MCP tool generation and release waits on it (guarantee 6); `tech.undecided.generator-security-check-not-defined` is retired here and replaced by the proposed `tech.declined.generator-check-sits-in-mcp-tool-generation` (open register 2, confirmations point 16). Stage 3 of `tech:journey/mcp-generator-release` no longer uses this capability and the `precedes` edge from MCP tool catalog generation is removed (Q-119 option B; C-30 item 3, 10 December 2026; entry, open question 1).
2. How privacy requirements reach Technical standards (entry, open question 2).
3. What follows the revision or retirement of an incorporated policy (entry, open question 3).
4. Whether a security standard binds before incorporation (entry, open question 4).
5. Whether Business Support confirms the mapping (entry, open question 5).
