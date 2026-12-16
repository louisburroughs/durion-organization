---
id: bss:catalog/contract/security-testing
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-testing
graph_nodes: [bss:capability/security-testing]
sources: [bss:catalog/capability/security-testing, bss:catalog/specification/security-testing, bss:catalog/policy/procurement-advice-is-advisory, mgmt:catalog/policy/corporate-buying-sits-in-procurement, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)"]
---

# Security testing: capability contract

Promises the owning team of a product or system rated findings from an independent security test, approved by the Security risk architect, and promises Security operations & incident response the same findings to track. It sits in Security policy & risk. An outside tester does the test; this contract covers Durion's side: the approved scope handed over, the findings received, rated and approved. It fixes nothing, buys nothing and accepts no risk.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The reason for a test | Which product or system is to be tested and why (a test falls due, a release, a new system, a risk assessment, certification readiness) | Security policy & risk for a test that falls due or a risk assessment; otherwise open: no context-map row carries a request from a Product Team or the Management Team (open question 1) | no | always |
| *Proposed.* The published security policies | What the product or system is tested against | Security policy & risk (same subdomain; `bss:capability/security-policy-and-standards`). None is in the repository | no | when they bear on the scope |
| *Proposed.* What the certification standard requires of testing | The readiness criteria a certification sets | Open: no row from Standards or Compliance; no certification standard is in the RAG (open question 3) | no | for certification readiness |
| *Proposed.* That an outside tester is engaged | That a tester is under contract for the test | Open: who buys is not decided (open question 2) | no | always |
| The tester's findings | What the test found, in the tester's terms | External party: outside security tester. No external-party row exists (open question 4) | Open: assumed no (open question 6) | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The approved test scope | What is tested, how far, and in what period | The outside tester; the record stays in Security policy & risk | no |
| The rated findings | Each finding, its rating and the product or system it concerns | The owning team (open: no row, open question 1); Security operations & incident response (same domain, shared model) | Open: assumed no |
| *Proposed.* The record of the approvals | That the Security risk architect approved the scope and the rated findings | Security policy & risk | no |

## Preconditions

1. A test is called for: it has fallen due, or a release, a new system, a risk assessment or certification readiness calls for one (entry, Starts when). A team's request is an input fact, never something this capability approves.
2. *Proposed.* An outside tester is engaged under a contract. Open: who buys and signs is not decided (entry, open question 2).
3. *Proposed.* A rating scale exists to rate findings by. Open: none is defined (entry, open question 5), so this cannot hold today.

## Guarantees

1. *Proposed.* Nothing is handed to the outside tester until the Security risk architect has approved the scope (scenario "An outside tester receives a test scope only once the Security risk architect has approved it").
2. Rated findings are passed to the owning team to treat and to Security operations & incident response to track only once the Security risk architect has approved them (scenario "Rated findings are passed on once the Security risk architect has approved them").
3. *Proposed.* Findings whose ratings are not approved are given to nobody as rated findings (scenario "Findings that are not approved are relied on by nobody").
4. Security testing fixes no finding and changes no product or system; fixing sits with the owning team (scenario "Security testing fixes no finding and buys nothing").
5. Security testing chooses, buys and signs nothing (same scenario; `bss:catalog/policy/procurement-advice-is-advisory`).
6. The tester's findings are translated into Durion's terms at the edge; the tester's terms do not become Business Support's model (entry, Exceptions; Business Support context map, section 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A scope is to be handed over and the Security risk architect has not approved it | `bss.not-ready.security-test-scope-not-approved` | Nothing is handed to the tester (guarantee 1) | Waits for the approval |
| *Proposed.* The Security risk architect declines a proposed scope | `bss.declined.security-test-scope-not-accepted` | Nothing is handed over | Revises the scope and proposes it again |
| *Proposed.* A scope is to be handed over and no outside tester is engaged | `bss.not-ready.no-outside-security-tester-engaged` | Nothing is handed over | Has a tester engaged; who buys is open |
| *Proposed.* It must be known who buys or signs for a test | `bss.undecided.security-test-buyer` | Nothing is bought or signed (guarantee 5) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The scope, the hand-over or the findings must pass to or from an outside tester, for which no external-party row exists | `bss.undecided.outside-security-tester-link` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The outside tester does not carry out the test or return findings | `bss.provider-unavailable.outside-security-tester-not-delivered` | No finding is invented; the test stands as not done | Follows up with the tester under its contract; what else follows is open |
| *Proposed.* Findings are to be relied on and their ratings are not approved | `bss.not-ready.security-test-findings-not-approved` | Nothing from them is passed on (guarantee 3) | Waits for the approval |
| *Proposed.* The Security risk architect declines the proposed ratings | `bss.declined.security-test-findings-not-accepted` | Nothing from them is passed on | Has the findings rated again |
| *Proposed.* A finding is to be rated and no rating scale is defined | `bss.undecided.security-risk-rating-scale` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Rated findings or a readiness result are to pass to a team or subdomain that no context-map row links to Security policy & risk for them | `bss.undecided.security-test-findings-handover-message` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A test for certification readiness is scoped and what the certification standard requires is not known | `bss.undecided.certification-readiness-test-criteria` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Results of a test are asked for and none is recorded | `bss.not-found.no-security-test-recorded` | No result is stated that has not been approved | Asks for a test |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 5 and the error `bss.undecided.security-test-buyer`.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 5, where the test is of the corporation's own systems.
- Graph mode reason ("a Durion role approves scope and the rated findings passed to the owning team"; candidate): guarantees 1 to 3 and the approval errors. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/certification-and-external-audit`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/security-testing` | parallel_with | `mgmt:capability/control-testing` | Both at stage 3 (readiness assessment); no source orders them or says one feeds the other (entry, open question 7) |
| `bss:capability/security-testing` | precedes | `mgmt:capability/certification-and-external-audits` | Readiness (stage 3) before the external audit (stage 4). Not `requires`: no row carries the findings to Standards (entry, open question 1) |

## Links

- Capability entry: [`../capabilities/security-testing.md`](../capabilities/security-testing.md)
- Specification: [`../specifications/security-testing.feature`](../specifications/security-testing.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md), [`../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 11. Business Support domain map, Scope decisions, "Data management & security"; Decisions from review, "Who buys, and who advises?".
- Cross-domain contracts it relies on: none. The rated risk that a risk assessment draws from the findings reaches Enterprise risk through [`security-policy-risk-to-enterprise-risk-security-risk.md`](security-policy-risk-to-enterprise-risk-security-risk.md), owned by Security risk assessment.

## Open questions

1. No context-map row carries a test request, the rated findings or a readiness result between Security policy & risk and a Product Team, the Technical Team or the Management Team's Compliance, Standards or Workplace technology & support (entry, open question 1).
2. Who buys and signs for a test (entry, open question 2).
3. What a certification standard requires of security testing, and who sets the readiness scope (entry, open question 3).
4. No external-party row for outside security testers (entry, open question 4).
5. The rating scale is not defined, so precondition 3 cannot hold today (entry, open question 5).
6. Whether findings may hold personal data (entry, open question 8).
7. Settled (Data Management & Security 11): a finding that is not fixed is accepted only by the owning team, within the risk appetite and where the policy allows, in writing and time-limited, recorded in Security policy & risk.
8. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), industry standard or customer commitment obliges Durion to test its security, or how. The RAG holds nothing on it.
