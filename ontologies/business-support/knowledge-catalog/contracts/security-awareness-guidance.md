---
id: bss:catalog/contract/security-awareness-guidance
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-awareness-guidance
graph_nodes: [bss:capability/security-awareness-guidance]
sources:
  - bss:catalog/capability/security-awareness-guidance
  - bss:catalog/specification/security-awareness-guidance
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Security awareness guidance: capability contract

Promises a person who has to meet Durion's security policies that the explanation received comes from the published policies and approved awareness material only, that it changes no policy and grants no access, and that no rule is invented where no policy speaks. Written for one journey: equipping a new joiner (`mgmt:journey/workplace-joiner-equipping`, stage 6, "First-day support").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The question or need for guidance | What the new joiner asks about a security policy, or that a joiner is in first-day support and needs the policies explained | Open. The stage names the Workplace support agent (Workplace technology & support, Management Team); no context-map row carries it (open question 1) | no. Whether it names the joiner is open (open question 3) | always |
| The published security policies | The approved security policies and standards that apply. Their content is not in the repository | Security policy & risk (Security policy and standards, same subdomain) | no | always |
| *Proposed.* Approved awareness material | Awareness material the Security risk architect has approved | Security policy & risk | no | when material exists for the policy |
| Lessons from incidents | What incidents have shown, for awareness material, without naming a person | Security incident responder (Security operations & incident response, same domain) | no | when material is drafted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The guidance given | An explanation of the published policy that covers the question, naming the policy | The new joiner. Open: by which route, directly or through the Workplace support agent (open question 2) | no |
| *Proposed.* That no published policy covers the question | A statement that the published policies hold no rule on the question | The new joiner, by the same route | no |
| *Proposed.* The guidance given, for review | What was explained and from which policy and material, for the review of outcomes | Security risk architect | Open (open question 3): no, unless a record names who was guided |

No fact about the joiner's identity, device or access is needed to explain a policy. If a record that a named person received guidance were kept, it would be personal data; none is defined.

## Preconditions

1. A question or a need for guidance is at hand (entry, "Starts when"; scenario "A new joiner's question is answered from the published security policies", Given).
2. A published security policy covers the question (same scenario, Given). Partly true: beyond the accepted security policies in the catalog, no policy content is written (entry, open question 5).
3. *Proposed.* Any awareness material used has been approved by the Security risk architect (scenario "Awareness material is used only once the Security risk architect has approved it").

## Guarantees

1. Guidance is drawn from the published security policies and approved awareness material and names the policy it explains ("A new joiner's question is answered from the published security policies").
2. *Proposed.* Unapproved awareness material is not used ("Awareness material is used only once the Security risk architect has approved it").
3. No security policy is set, changed or waived by guidance ("Guidance changes no security policy and grants no access").
4. No access is granted by guidance ("Guidance changes no security policy and grants no access").
5. *Proposed.* Where no published policy covers the question, no rule is stated and the joiner is told so ("A question no published policy covers is not answered with an invented rule").
6. *Proposed.* The guidance given can be read afterwards by the Security risk architect for the review of outcomes (graph mode reason; *Proposed* shape, no scenario covers it).
7. Guidance is not a condition of the joiner's device, accounts or access: nothing waits on it (entry, Exceptions; context-map design rules).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No published security policy covers the question | `bss.not-found.no-security-policy-covers-question` | No rule is stated (guarantee 5) | Takes the question to the Security risk architect; where it goes after that is open (open question 4) |
| *Proposed.* Awareness material exists for the policy and is not approved | `bss.not-ready.awareness-material-not-approved` | The material is not used (guarantee 2); the published policy is still explained | Waits for the approval, or relies on the published policy alone |
| Guidance is asked to set aside or change a policy, or to grant access | `bss.declined.guidance-changes-no-policy-and-grants-no-access` | Nothing is changed and nothing is granted (guarantees 3 and 4) | Takes a proposed policy change to Security policy and standards; takes an access request to Identity & access management |
| *Proposed.* A set first-day explanation is asked for and what a joiner must be told is not defined | `bss.undecided.joiner-security-guidance-content` | Only questions asked are answered; no required content is assumed | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Guidance is to pass to a joiner or a subdomain no context-map row reaches | `bss.undecided.security-guidance-handover-message` | The guidance exists in Security policy & risk; nothing is reported as handed over | Stops and raises the open question (open question 1) |
| *Proposed.* A record that a named person received guidance is asked for | `bss.undecided.security-guidance-record-of-person` | No such record is made | Stops and raises the open question (open question 3) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: the reason a joiner equipped in Workplace technology & support needs the policies explained; input "The published security policies".
- `bss:catalog/policy/access-follows-access-policy`: guarantee 4 and its error.
- Context-map coupling, Data Management & Security to Product Teams ("Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them"): guarantees 3 and 7. Stated as points 4 and 5 of `bss:catalog/policy/security-policies-published-once-for-every-team`.
- The graph's mode (AI-autonomous; secondary AI-led and human-approved, candidate): guarantees 2 and 6.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security awareness guidance | parallel_with | Workplace user support (`mgmt:capability/workplace-user-support`) | Both are used at stage 6, "First-day support"; no source orders them |

Not reported, because the sources do not show it: any `requires` or `precedes` edge with Access provisioning, Identity lifecycle management or Joiner and leaver setup (stage 3). Nothing says access waits on guidance or guidance on access.

## Links

- Capability entry: [`../capabilities/security-awareness-guidance.md`](../capabilities/security-awareness-guidance.md)
- Specification: [`../specifications/security-awareness-guidance.feature`](../specifications/security-awareness-guidance.feature)
- Rules: [`../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md`](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md), [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md)
- Decisions: none specific to this capability. Business Support domain map, Security policy & risk row; context map, section 2.
- Cross-domain contracts it relies on: none. The context-map rows "Security policy & risk, security policies, Out to the team" reach Product Teams and the Technical Team; none reaches the Management Team, so no cross-domain contract was written for this journey (open question 1).

## Open questions

1. No context-map row carries the question in, or the guidance out, between Security policy & risk and Workplace technology & support or a joiner of the Management Team or of Business Support (entry, open question 3). Needs agreement from `mgmt-shared-operations`.
2. Whether the joiner receives guidance directly or through the Workplace support agent (entry, open question 2).
3. Whether anything is recorded about a named person (entry, open question 4).
4. Where a question no published policy covers goes after the Security risk architect (entry, open question 6).
5. Precondition 2 is not yet true: no security policy content is written (entry, open question 5).
6. What stage 6 uses the capability for: a set first-day explanation or answers to questions (entry, open question 1).
7. What the review of outcomes covers and how often (entry, open question 9).
