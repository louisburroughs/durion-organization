---
id: mgmt:catalog/contract/technical-standards-approval
status: draft
steward: TBD
version: 0.1.0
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
---

# Technical standards approval: capability contract

Promises the Technical Team that every proposal it submits to Standards gets a decision (approved, or returned with reasons), and promises every team that nothing binds it as a standard unless the Standards steward has approved it, and that approval changes no published security policy. Written for `bss:journey/security-policy-lifecycle`, stage 4. The names "review of the proposal" and "decision record" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A proposed standard or revision | The Technical Team's proposal, as the Standards proposer approved it | Technical standards (Technical Team), on the row "proposed ⇄ approved standards (Standards)" (`tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards`) | no | for a standard or a revision |
| A proposal to retire a standard | That the Technical Team proposes an approved standard be retired | Technical standards, on the row "Proposals to retire a standard, and advice on a team's request for an exception" (`tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice`) | no | for a retirement |
| The approved standard concerned | The standard and version in force | Standards (`mgmt:capability/standards-publication-and-versioning`) | no | for a revision or a retirement |
| The published security policies | The security policies a proposal must carry unchanged | Open: Security policy & risk (Business Support) publishes them; no context-map row carries them to Standards (open question 3) | no | Open |
| Regulatory requirements | Obligations with their required controls, as Compliance published them | Compliance (context map, Compliance to Standards, "Regulatory requirements") | no | when a proposal bears on an obligation |
| Technical judgement | The CTO's judgement on the proposal (graph, contributing role) | Chief technology officer (`mgmt:role/chief-technology-officer`) | no | Open: whether it is a condition of approval (open question 1) |
| The Standards steward's decision | Approval, or a return with reasons | Standards steward (`mgmt:role/standards-steward`) | no | always, before anything has effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The review of the proposal, awaiting a decision | Conflicts with the approved standards in force and the impact on teams, prepared with AI help, with a recommendation | Standards steward | no |
| The approved standard, revision or retirement | What the Standards steward approved, with any successor a retirement names | Standards publication and versioning (same subdomain) | no |
| Standards' decision on the proposal | Approved, or returned to the Technical Team with reasons | Technical standards (Technical Team), on the row "proposed ⇄ approved standards (Standards)" | no |
| The decision record | Which proposal was decided, how, and the reasons for a return | Standards | no |

## Preconditions

1. A proposal exists: the Technical Team has submitted a proposed standard, revision or retirement that the Standards proposer approved (`tech:catalog/contract/standards-proposal-drafting`, guarantees 1 and 2; scenarios "An approved proposal becomes an approved standard ..." and "An approved retirement passes to publication ...", Given).
2. For a revision or a retirement: the standard concerned is approved and published (`mgmt:catalog/contract/standards-publication-and-versioning`, preconditions 2 and 3).
3. For a decision to have effect: the Standards steward has made it (graph mode reason; scenario "A review prepared with AI help is not a decision").
4. For a decision to be read: one has been made (guarantee 7).

## Guarantees

1. A proposal the Standards steward approves is an approved standard or revision and passes to Standards publication and versioning (scenario "An approved proposal becomes an approved standard and passes to publication"; publication contract, precondition 1).
2. A proposal the Standards steward does not approve is returned to the Technical Team with reasons; it binds no team and the approved standards in force are unchanged (scenario "A proposal that is not approved is returned with reasons and binds no team"; Management journey map, *Approving a technical standard*, outcome).
3. Nothing is approved, returned or passed to publication on a review prepared with AI help alone (scenario "A review prepared with AI help is not a decision"; graph mode reason).
4. A retirement the Standards steward approves passes to publication with any successor it names; until a retirement is approved, the standard still applies (scenario "An approved retirement passes to publication and the standard applies until then"; domain map, Decisions from review, retirement).
5. Approval changes no published security policy and Standards keeps no version of one; a change to a security policy is for Security policy & risk (scenario "Approval changes no published security policy"; `bss:catalog/policy/security-policies-published-once-for-every-team`, points 1, 3 and 4).
6. This capability publishes nothing and decides no exception (entry, Where it sits; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 6).
7. Each decision is recorded with the proposal it decides and, for a return, its reasons (entry, Ends when). *Proposed* shape.

Not promised, because nothing recorded supports it: who besides the Standards steward must agree (open question 1); that teams are consulted before approval (open question 2); a time by which Standards decides (open question 10); that an approved standard binds before it is published (open question 9).

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft arrives that the Standards proposer has not approved | `tech.not-ready.standard-proposal-not-approved` (existing, Technical) | Nothing is decided | Puts the draft to the Standards proposer |
| A decision is asked for, or read, on a proposal Standards has not received | `mgmt.not-found.standard-proposal-not-received` (new) | Nothing is decided or returned | Checks which proposal is meant, or submits it |
| A revision or retirement names a standard that is not approved and published | `mgmt.not-found.standard-not-published` (existing) | Nothing is decided | Checks which standard is meant |
| A review prepared with AI help is to be acted on, or a proposal passed to publication, before the Standards steward decides | `mgmt.not-ready.standard-decision-not-made` (new) | Nothing is approved, returned or published (guarantee 3) | Puts the review to the Standards steward |
| A proposal is relied on as binding before it is approved | `mgmt.not-ready.standard-not-approved` (existing) | It binds no team (guarantee 2) | Waits for the decision in Standards |
| The Standards steward does not approve a proposed standard or revision | `mgmt.declined.standard-proposal-returned` (new) | Returned with reasons; the standards in force are unchanged (guarantee 2) | The Technical Team considers the reasons; whether it may send it again is open |
| The Standards steward does not approve a proposed retirement | `mgmt.declined.standard-retirement-not-approved` (new) | The standard still applies (guarantee 4) | Meets the standard; how the refusal reaches the Technical Team is open |
| Approval is asked to change, restate or keep a version of a published security policy | `mgmt.not-permitted.security-policy-changed-only-in-security-policy-risk` (new) | The security policy is unchanged (guarantee 5) | Takes the change to Security policy & risk |
| A published security policy is needed in the review and no context-map row carries it to Standards | `bss.undecided.security-policy-handover-message` (existing, Business Support) | Nothing is decided on an assumed link | Stops and raises the open question (open question 3) |
| It must be known who approves (Management Team consensus or the CEO or the CTO) or whether the CTO must agree | `mgmt.undecided.standard-approval-authority` (new) | Nothing is approved on an assumed authority | Stops and raises the open question (open question 1) |
| It must be known who is consulted before approval, or whether Product Teams comment | `mgmt.undecided.standard-review-consultation` (new) | Nothing is approved on an assumed rule | Stops and raises the open question (open question 2) |
| A proposal carries a security standard and it must be known whether it binds as Business Support's policy or only once approved here | `mgmt.undecided.security-standard-binding-route` (new) | The security policy stands as published; nothing is decided on an assumed rule | Stops and raises the open question (open question 4) |
| A returned proposal is sent again | `tech.undecided.standard-proposal-resubmission-after-decline` (existing, Technical) | The returned proposal stays as returned | Stops and raises the open question (open question 5) |
| What a proposal must hold, including a successor, is needed to decide it | `tech.undecided.standard-proposal-content-not-defined` (existing, Technical) | Nothing is decided on an assumed content | Stops and raises the open question (open question 6) |
| A refused retirement is to reach the Technical Team or the team that asked for it and no row carries it back | `mgmt.undecided.retirement-decision-link-not-agreed` (new) | The refusal is recorded; nothing is sent on an assumed link | Stops and raises the open question (open question 7) |
| A working standard drawn from a regulatory requirement is proposed and it is not decided whether its approval sits here or in Regulatory requirements translation | `mgmt.undecided.working-standard-drafting-route` (existing) | Nothing is approved on an assumed route | Stops and raises the open question (open question 8) |

## Rules enforced

- [`bss:catalog/policy/security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md): guarantee 5 and `mgmt.not-permitted.security-policy-changed-only-in-security-policy-risk`.
- "Only approved standards bind teams" (Management domain map, Standards row; no catalog entry): guarantees 1 to 3, `mgmt.not-ready.standard-not-approved`.
- "The Technical Team proposes a retirement ...; Standards approves" (Management domain map, Decisions from review; no catalog entry): precondition 1, guarantee 4.
- The capability's candidate mode, reason and owner (graph): precondition 3, guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `bss:journey/security-policy-lifecycle`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical standards approval | requires | Standards proposal drafting (`tech:capability/standards-proposal-drafting`, Technical Team) | Precondition 1: a proposal exists only because that capability submitted it with the Standards proposer's approval (its guarantees 1 and 2) |
| Security policy incorporation (`tech:capability/security-policy-incorporation`, Technical Team) | precedes | Technical standards approval | Stage 4: a confirmed incorporation goes on in the proposal that Standards decides (its Outputs). Not `requires`: not every proposal carries a security policy |
| Security policy and standards (`bss:capability/security-policy-and-standards`, Business Support) | precedes | Technical standards approval | Stage 3 (publication of the policy) before stage 4. Not `requires`: no row carries the policy to Standards (open question 3) |
| Technical standards approval | precedes | Standards check definition (`tech:capability/standards-check-definition`, Technical Team) | Stage 4 before stage 6; checks are defined from the approved standard as published (its Inputs), so publication comes between |

Not reported: an edge with Security risk assessment, Post-incident review, Legal obligation tracking, Security awareness guidance or Security monitoring; no source shows anything passing between them and this capability.

## Links

- Capability entry: [`../capabilities/technical-standards-approval.md`](../capabilities/technical-standards-approval.md)
- Specification: [`../specifications/technical-standards-approval.feature`](../specifications/technical-standards-approval.feature)
- Rules: [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?"; "Who proposes retiring an approved standard, and who decides an exception to one?"; Responsibilities confirmed in review, "Approving technical standards proposed by the Technical Team".
- Cross-domain contracts it relies on: [`technical-standards-to-standards-proposed-and-approved-standards`](../../../technical/knowledge-catalog/contracts/technical-standards-to-standards-proposed-and-approved-standards.md) and [`technical-standards-to-standards-retirement-proposals-and-exception-advice`](../../../technical/knowledge-catalog/contracts/technical-standards-to-standards-retirement-proposals-and-exception-advice.md) (Technical Team, draft). None written here: the Management row "Technical standards, out to the team" carries the published standard, which Standards publication and versioning emits, not this capability.

## Open questions

1. Who approves, and whether the CTO must agree (entry, open question 1; domain map, open question 6).
2. Consultation before approval (entry, open question 2).
3. No row carries Business Support's security policies to Standards (entry, open question 3).
4. Whether a security standard binds only once approved here (entry, open question 4).
5. Resubmission after a return (entry, open question 5).
6. What a proposal holds (entry, open question 6).
7. How a refused retirement goes back (entry, open question 7).
8. Approval of working standards proposed by the Technical Team (entry, open question 8).
9. When an approved standard starts to bind (entry, open question 9).
10. By when Standards decides (entry, open question 10).
11. The two context maps word the Technical Team's standards row differently (entry, open question 11).
