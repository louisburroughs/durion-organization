---
id: bss:catalog/contract/policy-non-conformance-handling
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/policy-non-conformance-handling
graph_nodes: [bss:capability/policy-non-conformance-handling]
sources: [bss:catalog/capability/policy-non-conformance-handling, bss:catalog/specification/policy-non-conformance-handling, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/contract/security-risk-assessment, bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)", bss:catalog/policy/one-exception-route-for-security-and-privacy-policies]
---

# Policy non-conformance handling: capability contract

Promises a team that cannot yet meet a published security or privacy policy that its shortfall is recorded, the risk it leaves open is assessed, and a path to meeting the policy is worked out with it; and promises Enterprise risk the open risk once its assessment is approved. It sits in Security policy & risk. It sets no policy aside, grants no exception and carries out none of the team's work.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The report of the shortfall | Which published security or privacy policy a team cannot yet meet, for which product or system, and what is missing | The team (graph: Product Development, "report of the shortfall"), or Security operations & incident response (monitoring) or Security testing (same domain, shared model). Open: no context-map row carries a team's report in (open question 1) | no. Open: to be reviewed where a shortfall concerns a named person's access (entry, open question 8) | always |
| The published policy concerned | The security policy or privacy requirement in force | Security policy & risk (same subdomain); Privacy & data protection for a privacy requirement (same domain) | no | always |
| The approved assessment of the risk left open | The risk the shortfall leaves open, its rating and the recommended treatment | Security risk assessment (`bss:capability/security-risk-assessment`, same subdomain) | no | always |
| The Privacy officer's assessment | The privacy side of a shortfall against a privacy requirement | Privacy & data protection, through the Privacy officer (graph) | no | for a privacy shortfall |
| *Proposed.* The rated risk that shows a shortfall | A risk rated in a security risk assessment that shows an owning team does not meet a policy | Security risk assessment, in `bss:journey/security-risk-assessment-cycle`, stage 4. Open: which rated risks count (entry, open question 4) | no | in the risk-assessment cycle |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The record of the shortfall | The policy concerned, the shortfall, the risk left open and its state (open or met) | Security policy & risk | no |
| The agreed path | What the team will do to meet the policy, worked out with it | The team. Open: no context-map row carries it back (open question 1) | no |
| The open risk | The risk the shortfall leaves open, as rated in the approved assessment | Enterprise risk, Management Team (context map, "security risk"; cross-domain contract) | no |
| The record of the team's risk acceptance | That the owning team accepted the risk, in writing and time-limited, within the risk appetite and where the policy allows (Data Management & Security 11) | Security policy & risk | no |
| An unfollowed path, for facilitation | That the team has not followed the agreed path, with the steps already taken | Consensus facilitation & escalation support (Business Support), then, sent by the team's Consensus facilitator, the Management Team for a decision that binds the team (Data Management & Security 11; escalation path E-0 to E-3, The Board, 10 December 2026, superseding "then Governance"). Open: no context-map row yet | no |

## Preconditions

1. The policy concerned is published; a draft binds nobody (scenario "A gap against a draft policy is not recorded as a non-conformance"; glossary, "Draft security policy").
2. *Proposed.* The shortfall has been described: which policy, for which product or system, and what is missing (scenario "A team's shortfall is recorded and a path to meeting the policy is agreed with the team", Given). *Proposed shape.*
3. Before the open risk is passed on *Proposed:* or the path agreed: the risk left open has been assessed and the assessment approved by the Security risk architect (`bss:catalog/contract/security-risk-assessment`, guarantee 2; scenario "The open risk reaches Enterprise risk only as an approved assessment"). The rating scale is not defined, so this cannot hold today (`bss.undecided.security-risk-rating-scale`).
4. For a privacy shortfall: the Privacy officer has taken part in the assessment (scenario "A shortfall against a privacy requirement is assessed with the Privacy officer").

## Guarantees

1. A described shortfall against a published policy is recorded with the risk it leaves open and the path agreed with the team, and is followed up until the policy is met (scenario "A team's shortfall is recorded and a path to meeting the policy is agreed with the team").
2. Recording a shortfall and agreeing a path never set the published policy aside: it still applies to the team as published, and the record is not given as an exception (scenario "Recording a shortfall does not set the policy aside"; `bss:catalog/policy/security-policies-published-once-for-every-team`, point 4).
3. No shortfall is recorded against a draft policy (scenario "A gap against a draft policy is not recorded as a non-conformance").
4. The open risk is passed to Enterprise risk only from an assessment the Security risk architect has approved (scenario "The open risk reaches Enterprise risk only as an approved assessment"). Open: whether every open risk is passed (entry, open question 9).
5. The team carries out the agreed path; this capability helps and follows up, carries out none of the team's work and is not a routine approval gate (scenario "A team's shortfall is recorded and a path to meeting the policy is agreed with the team"; graph, Product Development "carrying out of the agreed path"; context map, Conformist row).
6. A team's acceptance of a security risk is recorded only when it is within the risk appetite, in writing, time-limited and allowed by the policy; a risk above the appetite is accepted by nobody and the shortfall stays open ("The owning team accepts a security risk only within the appetite, in writing and for a limited time"; Data Management & Security 11).
7. An agreed path that is not followed goes to consensus facilitation, then to the Management Team for a decision, which binds the team; the policy keeps binding throughout ("An agreed path that is not followed goes to consensus facilitation, then to the Management Team for a decision"; Data Management & Security 11; E-0 to E-3, 10 December 2026).
8. A team's request for an exception to a security policy is taken here as an exception request while the published policy applies; a legal obligation is not excepted here (scenario "A team that cannot meet a security policy asks for an exception, and a legal obligation is not excepted"; Shared Operations 3).

## Error behaviour

Codes marked *existing* are in `contracts/errors.md`; the others are new and proposed in this run.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A shortfall is reported without saying which policy, for what, and what is missing | `bss.not-ready.policy-shortfall-not-described` | Nothing is recorded on a guess (precondition 2) | Describes the shortfall, then reports it again |
| The policy concerned is a draft | `bss.not-ready.security-policy-not-approved` (existing) | No shortfall is recorded (guarantee 3) | Applies only published policies |
| *Proposed.* No published security policy covers the matter reported | `bss.not-found.no-security-policy-covers-question` (existing) | No shortfall is recorded against an invented rule | Takes the need to the Security risk architect |
| *Proposed.* No published privacy requirement covers the matter reported | `bss.not-found.no-privacy-requirement-published` (existing) | No shortfall is recorded against an invented rule | Raises the need with the Privacy officer |
| The open risk is to be passed on, or a path agreed, before the assessment of the risk is approved | `bss.not-ready.security-risk-assessment-not-approved` (existing) | Nothing is passed to Enterprise risk (guarantee 4) | Waits for the approval |
| *Proposed.* The risk left open is to be rated and no rating scale is defined | `bss.undecided.security-risk-rating-scale` (existing) | Open | Stops and raises the open question |
| *Proposed.* A record of a shortfall is asked for and none is recorded | `bss.not-found.no-policy-non-conformance-recorded` | No shortfall is stated that was not recorded | Reports the shortfall |
| *Proposed.* A team asks for an exception to a security policy, or the open risk is to be accepted, and the risk appetite is not set | `mgmt.undecided.risk-appetite-not-set` (existing, Management Team; replaces `bss.undecided.security-policy-exception-route` and `bss.undecided.security-risk-treatment-and-acceptance`, whose questions Data Management & Security 11 settles) | The policy applies as published (guarantee 2); nothing is accepted against an assumed appetite and the shortfall stays recorded as open | Raises the open question with Enterprise risk; who accepts, where exceptions sit and where acceptance is recorded are decided (Data Management & Security 11) |
| A team's acceptance is above the risk appetite, not in writing or not time-limited | `bss.declined.security-risk-acceptance-outside-appetite` (new, also Vulnerability tracking) | Nothing is recorded as accepted; the shortfall stays open (guarantee 6) | The team follows the path, or makes a valid acceptance |
| *Proposed.* A team asks for an interim exception to a privacy requirement | `bss.undecided.privacy-requirement-exception` (existing) | The requirement applies as published | Meets the requirement as published; raises the open question |
| *Proposed.* The unfollowed path is to go to consensus facilitation and no context-map row carries it yet | `bss.undecided.policy-non-conformance-handover-message` | The shortfall stays recorded as open and the policy keeps binding (guarantee 7) | Raises the open question; the route itself is decided |
| Business Support is asked to carry out the team's path for it | `bss.declined.non-conformance-path-carried-out-by-team` | Nothing is done in the team's product or system (guarantee 5) | The team carries out the path, with help |
| *Proposed.* A report, the agreed path or the follow-up is to pass to or from a team or subdomain that no context-map row links to Security policy & risk for it | `bss.undecided.policy-non-conformance-handover-message` | Open | Stops and raises the open question (open question 1) |
| *Proposed.* The shortfall also concerns an approved technical standard | `bss.undecided.non-conformance-standards-referral` | The security or privacy shortfall is handled here; nothing is decided on the standard | Stops and raises the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/security-policies-published-once-for-every-team`: guarantees 2, 3 and 5 (accepted as given; help, not a gate).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 2 for privacy requirements; precondition 4.
- `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`: guarantee 8 (the exception request is taken in Security policy & risk).
- *Proposed.* Graph mode reason ("Agreeing a path with a team and judging the risk left open needs a person"; candidate): the agreed path is recorded by a person. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `bss:journey/security-risk-assessment-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/policy-non-conformance-handling` | requires | `bss:capability/security-risk-assessment` | Precondition 3: the open risk is passed on and the path agreed only from an approved assessment of the risk left open |
| `bss:capability/policy-non-conformance-handling` | precedes | `mgmt:capability/enterprise-risk-register` | Stage 4 before stage 5 ("Report to enterprise risk"); the open risk arrives through the row "security risk" |
| `bss:capability/policy-non-conformance-handling` | triggers | `bss:capability/consensus-facilitation` | An agreed path that is not followed goes to consensus facilitation (Data Management & Security 11) |

## Links

- Capability entry: [`../capabilities/policy-non-conformance-handling.md`](../capabilities/policy-non-conformance-handling.md)
- Specification: [`../specifications/policy-non-conformance-handling.feature`](../specifications/policy-non-conformance-handling.feature)
- Rules: [`../policies/security-policies-published-once-for-every-team.md`](../policies/security-policies-published-once-for-every-team.md), [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 11 (7 December 2026). Business Support domain map, Data Management & Security; context map, section 2, "Data Management & Security → Product Teams: Conformist".
- Cross-domain contracts it relies on: [`security-policy-risk-to-enterprise-risk-security-risk.md`](security-policy-risk-to-enterprise-risk-security-risk.md) (the open risk). [`security-policy-risk-to-product-engineering-security-policies.md`](security-policy-risk-to-product-engineering-security-policies.md) carries the policies out to the team; no contract carries a shortfall back, because no row does.

## Open questions

1. No context-map row carries a team's report of a shortfall into Security policy & risk, or the agreed path and the follow-up back to it, for Product Teams, the Technical Team or the Management Team (entry, open question 1).
2. The risk appetite and which policies allow an exception; who accepts, where exceptions sit and where acceptance is recorded are decided (Data Management & Security 11; entry, open question 2). Until the appetite is set, the Management code `mgmt.undecided.risk-appetite-not-set` is raised in place of the retired `bss.undecided.security-policy-exception-route` and `bss.undecided.security-risk-treatment-and-acceptance` (10 December 2026, The Board's point 16). Every security and privacy policy has one exception route in Security policy & risk (The Board, 15 December 2026).
3. Decided (Business Support steward survey, Legal 3; confirmed 10 December 2026 under The Board's point 16): a vendor's "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. It is recorded here as a shortfall like any other, so `bss.undecided.vendor-non-conformance-handling` is no longer raised (entry, open question 3).
4. Which rated risks are recorded as shortfalls (entry, open question 4).
5. The row that carries an unfollowed path to consensus facilitation (the route is decided, Data Management & Security 11), and how a shortfall that also concerns an approved technical standard meets the Management Team's Standards exception and non-conformance handling (entry, open questions 5 and 7).
6. Which team role reports a shortfall and agrees the path (entry, open question 6; parked as a role question).
7. Whether a report can hold personal data (entry, open question 8).
8. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial) or customer commitment requires a shortfall to be recorded, reported or closed in a set time. The RAG holds nothing on it.
