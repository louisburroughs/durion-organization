---
id: mgmt:catalog/contract/technical-standards-approval
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/technical-standards-approval
graph_nodes: [mgmt:capability/technical-standards-approval]
sources:
  - mgmt:catalog/capability/technical-standards-approval
  - mgmt:catalog/specification/technical-standards-approval
  - tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards
  - tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice
  - tech:catalog/contract/standards-proposal-drafting
  - tech:catalog/contract/security-policy-incorporation
  - mgmt:catalog/contract/standards-publication-and-versioning
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046; R-22)
---

# Technical standards approval: capability contract

Promises the Technical Team that every proposal it submits to Standards gets a decision (approved, or returned with reasons), and promises every team that nothing binds it as a standard unless the Standards steward has approved it, and that approval changes no published security policy. Written for `bss:journey/security-policy-lifecycle`, stage 4. The names "review of the proposal" and "decision record" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed standard or revision | The Technical Team's proposal, as the Standards proposer approved it | Technical standards (Technical Team), on the row "proposed ⇄ approved standards (Standards)" (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`) | no | for a standard or a revision |
| A proposal to retire a standard | That the Technical Team proposes an approved standard be retired | Technical standards, on the row "Proposals to retire a standard, and advice on a team's request for an exception" (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`) | no | for a retirement |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision or a retirement |
| The published security policies | The security policies a proposal must carry unchanged, and is checked against before the decision | Security policy & risk (Business Support), on the row "Published security policies, for the check before a decision" | no | always, for the check (Shared Operations 2) |
| Regulatory requirements | Obligations with their required controls, as Compliance published them | Compliance (context map, Compliance to Standards, "Regulatory requirements") | no | always, for the check (Shared Operations 2) |
| The CTO's agreement | That the CTO agrees with the decision | Chief technology officer (`mgmt:role/chief-technology-officer`) | no | always, for an approval (Shared Operations 1) |
| The Management Team's decision | Approval, or a return with reasons, reached by consensus | Management Team, in Standards | no | always, before anything has effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The review of the proposal, awaiting a decision | Conflicts with the approved standards in force and the impact on teams, the result of the check against security policies and obligations, and the Product Teams' comments the proposal records, prepared with AI help, with a recommendation | Standards steward, for the Management Team | no |
| The approved standard, revision or retirement | What the Management Team approved, with any successor a retirement names | Standards publication and versioning (same subdomain) | no |
| Standards' decision on the proposal | Approved, or returned to the Technical Team with reasons | Technical standards (Technical Team), on the row "proposed ⇄ approved standards (Standards)" | no |
| *Proposed:* The decision record (name and shape) | Which proposal was decided, how, with its reasons (Shared Operations 1) | Standards | no |

## Preconditions

1. A proposal exists: the Technical Team has submitted a proposed standard, revision or retirement that the Standards proposer approved (`tech:catalog/contract/standards-proposal-drafting`, guarantees 1 and 2; scenarios "An approved proposal becomes an approved standard ..." and "An approved retirement passes to publication ...", Given).
2. For a revision or a retirement: the standard concerned is approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
3. For a decision to have effect: the Management Team has made it by consensus, and for an approval the CTO has agreed (Shared Operations 1; scenarios "A review prepared with AI help is not a decision" and "Without the CTO's agreement nothing is approved").
4. For a decision to be read: one has been made (guarantee 7).
5. For any decision: the proposal has been checked against Business Support's security policies and Compliance's obligations (Shared Operations 2; scenario "Nothing is decided before the check against security policies and obligations").

## Guarantees

1. A proposal the Management Team approves by consensus with the CTO's agreement is an approved standard or revision and passes to Standards publication and versioning (scenario "An approved proposal becomes an approved standard and passes to publication"; publication contract, precondition 1; Shared Operations 1).
2. A proposal the Management Team does not approve is returned to the Technical Team with reasons; it binds no team and the approved standards in force are unchanged (scenario "A proposal that is not approved is returned with reasons and binds no team"; Management journey map, *Approving a technical standard*, outcome).
3. Nothing is approved, returned or passed to publication on a review prepared with AI help alone, without the CTO's agreement, or before the check against security policies and obligations (scenarios "A review prepared with AI help is not a decision", "Without the CTO's agreement nothing is approved" and "Nothing is decided before the check against security policies and obligations"; graph mode reason; Shared Operations 1 and 2).
4. A retirement the Management Team approves passes to publication with any successor it names; until a retirement is approved, the standard still applies (scenario "An approved retirement passes to publication and the standard applies until then"; domain map, Decisions from review, retirement).
5. Approval changes no published security policy and Standards keeps no version of one; a change to a security policy is for Security policy & risk (scenario "Approval changes no published security policy"; `bss:catalog/policy/security-policies-published-once-for-every-team`, points 1, 3 and 4).
6. This capability publishes nothing and decides no exception (entry, Where it sits; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 6).
7. Each decision is recorded in Standards with the proposal it decides and its reasons (entry, Ends when; Shared Operations 1). *Proposed* shape.
8. Product Teams' comments reach the decision only through the Technical Team's proposal; Standards runs no consultation of its own (scenario "Product Teams are heard through the Technical Team's proposal"; Shared Operations 2).
9. A returned proposal may be redrafted and put forward again as a new version through the same route, answering each of Standards' recorded reasons, with no limit on how often; a new version that does not answer each recorded reason is declined and the standards in force are unchanged (scenarios "A returned proposal may be put forward again, answering each recorded reason" and "A resubmission that does not answer each recorded reason is declined"; third open register, tech3-046, 10 December 2026).
10. The Standards steward records each consensus decision, with the CTO's agreement; the Management consensus facilitator contributes the team's record of the consensus (scenario "The Standards steward records the consensus decision"; The Board, R-22, 10 December 2026).

Not promised, because nothing recorded supports it: a time by which Standards decides (open question 10); that an approved standard binds before it is published (open question 9).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft arrives that the Standards proposer has not approved | `tech.not-ready.standard-proposal-not-approved` (existing, Technical) | Nothing is decided | Puts the draft to the Standards proposer |
| A decision is asked for, or read, on a proposal Standards has not received | `mgmt.not-found.standard-proposal-not-received` (new) | Nothing is decided or returned | Checks which proposal is meant, or submits it |
| A revision or retirement names a standard that is not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Checks which standard is meant |
| A review prepared with AI help is to be acted on, or a proposal passed to publication, before the Standards steward decides | `mgmt.not-ready.standard-decision-not-made` (new) | Nothing is approved, returned or published (guarantee 3) | Puts the review to the Standards steward |
| A proposal is relied on as binding before it is approved | `mgmt.not-ready.standard-not-approved` (existing) | It binds no team (guarantee 2) | Waits for the decision in Standards |
| The Management Team does not approve a proposed standard or revision | `mgmt.declined.standard-proposal-returned` (new) | Returned with reasons; the standards in force are unchanged (guarantee 2) | The Technical Team considers the reasons; it may redraft and put the proposal forward again as a new version, answering each reason (guarantee 9) |
| The Management Team does not approve a proposed retirement | `mgmt.declined.standard-retirement-not-approved` (new) | The standard still applies (guarantee 4) | Meets the standard. The refusal goes back to the Technical Team on the two-way row Technical Team to Standards; how it reaches a team that asked for the retirement is open |
| Approval is asked to change, restate or keep a version of a published security policy | `mgmt.not-permitted.security-policy-changed-only-in-security-policy-risk` (new) | The security policy is unchanged (guarantee 5) | Takes the change to Security policy & risk |
| *Proposed.* A published security policy is needed in the review and no context-map row carries it to Standards | `bss.undecided.security-policy-handover-message` (existing, Business Support) | Nothing is decided on an assumed link | Stops and raises the open question (open question 3) |
| A decision is asked for before the proposal has been checked against Business Support's security policies and Compliance's obligations | `mgmt.not-ready.standard-check-not-made` | Nothing is approved or returned (guarantee 3) | Has the check made, then asks again |
| An approval is asked for without the Management Team's consensus or without the CTO's agreement | `mgmt.not-ready.standard-decision-not-made` (no consensus); `mgmt.not-ready.cto-agreement-not-given` (no CTO agreement) | Nothing is approved (guarantee 3) | Takes the proposal to the Management Team's consensus, or to the CTO |
| *Proposed.* A proposal carries a security standard and it must be known whether it binds as Business Support's policy or only once approved here | `mgmt.undecided.security-standard-binding-route` (new) | The security policy stands as published; nothing is decided on an assumed rule | Stops and raises the open question (open question 4) |
| A returned proposal is put forward again as a new version that does not answer each of Standards' recorded reasons | `tech.declined.resubmission-without-response-to-reasons` (Technical; added by the third open register, tech3-046) | Nothing is decided on it; the returned proposal stays as returned and the standards in force are unchanged (guarantee 9) | Redrafts the proposal to answer each recorded reason and puts it forward again through the same route |
| *Proposed.* What a proposal must hold, including a successor, is needed to decide it | `tech.undecided.standard-proposal-content-not-defined` (existing, Technical) | Nothing is decided on an assumed content | Stops and raises the open question (open question 6) |
| *Proposed.* A refused retirement is to reach the Technical Team or the team that asked for it and no row carries it back | `mgmt.undecided.retirement-decision-link-not-agreed` (new) | The refusal is recorded; nothing is sent on an assumed link | Stops and raises the open question (open question 7) |
| *Proposed.* A working standard drawn from a regulatory requirement is proposed and it is not decided whether its approval sits here or in Regulatory requirements translation | `mgmt.undecided.working-standard-drafting-route` (existing) | Nothing is approved on an assumed route | Stops and raises the open question (open question 8) |

## Rules enforced

- [`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md): guarantee 5 and `mgmt.not-permitted.security-policy-changed-only-in-security-policy-risk`.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry): guarantees 1 to 3, `mgmt.not-ready.standard-not-approved`.
- "The Technical Team proposes a retirement ...; Standards approves" (Management domain map, Decisions from review; no catalog entry): precondition 1, guarantee 4.
- The capability's candidate mode, reason and owner (graph): precondition 3, guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `bss:journey/security-policy-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical standards approval | requires | Standards proposal drafting (`tech:capability/standards-proposal-drafting`, Technical Team) | Precondition 1: a proposal exists only because that capability submitted it with the Standards proposer's approval (its guarantees 1 and 2) |
| Security policy incorporation (`tech:capability/security-policy-incorporation`, Technical Team) | precedes | Technical standards approval | Stage 4: a confirmed incorporation goes on in the proposal that Standards decides (its Outputs). Not `requires`: not every proposal carries a security policy |
| Security policy and standards (`bss:capability/security-policy-and-standards`, Business Support) | precedes | Technical standards approval | Stage 3 (publication of the policy) before stage 4. The policy reaches Standards on the row "Published security policies, for the check before a decision" |
| Technical standards approval | precedes | Standards check definition (`tech:capability/standards-check-definition`, Technical Team) | Stage 4 before stage 6; checks are defined from the approved standard as published (its Inputs), so publication comes between |

Not reported: an edge with Security risk assessment, Post-incident review, Legal obligation tracking, Security awareness guidance or Security monitoring; no source shows anything passing between them and this capability.

## Links

- Capability entry: [`../capabilities/technical-standards-approval.md`](../capabilities/technical-standards-approval.md)
- Specification: [`../specifications/technical-standards-approval.feature`](../specifications/technical-standards-approval.feature)
- Rules: [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?"; "Who proposes retiring an approved standard, and who decides an exception to one?"; Responsibilities confirmed in review, "Approving technical standards proposed by the Technical Team".
- Cross-domain contracts it relies on: [`technical-standards-to-standards-proposed-and-approved-standards`](../../../technical/knowledge-catalog/contracts/technical-standards-to-standards-proposed-and-approved-standards.md) and [`technical-standards-to-standards-retirement-proposals-and-exception-advice`](../../../technical/knowledge-catalog/contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (Technical Team, draft). None written here: the Management row "Technical standards, out to the team" carries the published standard, which Standards publication and versioning emits, not this capability.

## Open questions

1. Decided: Management Team consensus with the CTO's agreement (Shared Operations 1). Decided (The Board, R-22, 10 December 2026): the Standards steward records the decision, with the CTO's agreement; the consensus facilitator contributes the team record (guarantee 10).
2. Decided: no consultation of Standards' own (Shared Operations 2).
3. The check is required (Shared Operations 2); Business Support's security policies reach Standards from Security policy & risk on the row "Published security policies, for the check before a decision".
4. Whether a security standard binds only once approved here (entry, open question 4).
5. Decided (third open register, tech3-046, 10 December 2026): a returned proposal may be redrafted and put forward again as a new version through the same route, answering each recorded reason, with no limit (guarantee 9).
6. What a proposal holds (entry, open question 6).
7. How a refused retirement goes back (entry, open question 7).
8. Approval of working standards proposed by the Technical Team (entry, open question 8).
9. When an approved standard starts to bind (entry, open question 9).
10. By when Standards decides (entry, open question 10).
11. The two context maps word the Technical Team's standards row differently (entry, open question 11).
