---
id: bss:catalog/contract/data-protection-impact-checks
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/data-protection-impact-checks
graph_nodes: [bss:capability/data-protection-impact-checks]
sources: [bss:catalog/capability/data-protection-impact-checks, bss:catalog/specification/data-protection-impact-checks, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/procurement-advice-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-054, bss4-028)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-034, bss5-040)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041)"]
---

# Data protection impact checks: capability contract

Promises a team that asks an approved result of how its plan, or a vendor it is considering, stands against the published privacy requirements, with a compliant path where the plan falls short. It sits in Privacy & data protection. It checks and helps; it sets no privacy requirement, chooses no vendor, and approves or refuses no purchase.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* A request for a check | Which planned feature, process or vendor is to be checked, and for which team | The team that asks; in the recruiting-partner journey, Open: the Recruiting partner liaison or the team. No context-map row carries it (open question 1) | no | always |
| The description of the plan | What is planned, and the kinds of personal data it would collect or use and how | The team that asks. *Proposed:* For a recruiting partner: how the partner would handle candidates' personal data; who describes it is Open (entry, open question 5) | *Proposed:* Open: assumed no, kinds of data only (entry, open question 8) | always |
| The published privacy requirements | What the plan is measured against | Privacy & data protection (same subdomain; `bss:capability/privacy-requirements-publication`). Requirement text is in the accepted policy (points 7 to 17), to be published by the Privacy officer; none is jurisdiction-specific (open question 4) | no | always |
| Data inventory facts | Which data exists and how it is classified, behind the check | Data governance & stewardship, through the Data steward (context map, "data inventory"; same domain, shared model) | no | when the plan touches data already held |
| The security risk view | The security risk of the planned feature, process or vendor | Security policy & risk, through the Security risk architect (graph; same domain) | no | when it bears on the check |
| A stripped pattern to check | A coaching pattern for the re-identification check, already stripped by the coach | Team & individual coaching (Coaching & Advice), at stage 4 of `bss:journey/anonymised-pattern-sharing`; the coach's already-stripped pattern only; no content is kept (fifth open register, bss5-034) | no | when a coaching pattern is to be shared |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved result of the check | The privacy impact found, and which published requirements the plan meets and does not meet | The team that asked. Open: no context-map row (open question 1) | no |
| A compliant path | What the team can do so that the plan meets the published requirements | The team that asked | no |
| Recommended contract terms | For a vendor, the privacy terms the result recommends, which the team decides whether to adopt | Contract drafting (Legal, Contract support) (Data Management & Security 12). Open: no context-map row yet | no |
| *Proposed.* The record of the approval | That the Privacy officer approved the result before it was passed on | Privacy & data protection | no |
| The approved result for a recruiting partner | The partner, the result (passed or not passed) and the date; never the assessment's detail. For a sole trader, the firm's trading name only | Recruiting partner sourcing (People Enablement), read-only, as the event `bss:event/data-protection-impact-checks/privacy-check-result-approved` emitted by `approve-privacy-check-result`, on the existing context-map row (fourth open register, bss4-054) | no |
| Check passed or not passed | Whether a stripped coaching pattern passed the re-identification check; no content of the pattern is kept | Team & individual coaching (Coaching & Advice) (fifth open register, bss5-034) | no |

## Preconditions

1. A team has asked for a check and described the plan and the kinds of personal data involved (scenario "The result of a check reaches the team once the Privacy officer has approved it"). The request is the team's; it is an input fact, never something this capability approves.
2. Privacy requirements have been approved and published (same scenario; `bss:catalog/policy/privacy-requirements-published-once-for-every-team`). Requirement text is in the accepted policy (points 7 to 17), to be published by the Privacy officer; none is jurisdiction-specific (open question 4). Open: whether that text counts as published for this precondition.
3. For a recruiting partner, in `bss:journey/recruiting-partner-engagement`: stage 2 (the partner search) comes before stage 3 (this check), so suitable partners have been found and how a partner would handle candidates' personal data has been described (scenario "A recruiting partner's handling of candidate data is checked before the team chooses"). This is the journey's stage order, not a dependency of the capability: a check of a feature, a process or another vendor needs no partner search (fifth open register, bss5-040 B, 11 December 2026).

## Guarantees

1. An approved result tells the team the privacy impact found and which published requirements the plan meets and does not meet (scenario "The result of a check reaches the team once the Privacy officer has approved it").
2. *Proposed.* No result is passed on until the Privacy officer has approved it (scenario "A result that is not approved is relied on by nobody").
3. Where the plan does not meet a published requirement, the team is given a compliant path with the result, not only a refusal (scenario "A plan that does not meet a requirement is answered with a compliant path"). Open: what follows when no compliant path is found.
4. A check sets and changes no privacy requirement (same scenario).
5. A check of a vendor or a recruiting partner chooses nobody and approves or refuses no purchase (scenario "A recruiting partner's handling of candidate data is checked before the team chooses"; `bss:catalog/policy/procurement-advice-is-advisory`).
6. For a vendor, the approved result reaches the team before it chooses, and reaches contract drafting as recommended terms; the team decides which it adopts (scenario "A vendor's privacy check comes before the choice and reaches contract drafting as recommended terms"; Data Management & Security 12).
7. A privacy referral of a team's research or assessment work runs alongside the work and does not stop it (scenario "A privacy referral runs alongside the work and does not stop it"; Data Management & Security 18).
8. For a recruiting partner who handles personal data, the approved result is a condition of engaging the partner, with the vendor security check: a partner who fails is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite; otherwise another partner is sought; a changed requirement starts a re-check (scenario "A recruiting partner who fails the check is not engaged unless an exception is recorded"; People Enablement 10).

## Error behaviour

New codes are proposed in this run; the others exist in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A check is asked for and the plan, or the kinds of personal data it involves, has not been described | `bss.not-ready.plan-for-privacy-check-not-described` (new) | Nothing is checked on a guess (precondition 1) | Describes the plan, then asks again |
| *Proposed.* A result is to be relied on and the Privacy officer has not approved it | `bss.not-ready.privacy-check-result-not-approved` (new) | No result is passed on (guarantee 2) | Waits for the approval |
| *Proposed.* The Privacy officer declines a proposed result | `bss.declined.privacy-check-result-not-accepted` (new) | No result is passed on. Open: what happens beyond a new check | Has the plan checked again |
| *Proposed.* An approved result is asked for and none is recorded for the plan | `bss.not-found.no-privacy-check-recorded` (new) | No result is stated that has not been approved | Asks for a check |
| *Proposed.* No published privacy requirement covers the plan | `bss.not-found.no-privacy-requirement-published` (existing) | No requirement is stated that has not been published as one (guarantee 4) | Raises the need with the Privacy officer |
| *Proposed.* It cannot be told which jurisdictions' requirements the plan is to be checked against | `bss.undecided.privacy-jurisdictions-in-scope` (existing) | Open | Stops and raises the open question |
| *Proposed.* It is asked whether a planned feature or process may go ahead without a check (not raised for a vendor or recruiting partner, where the check comes before the choice, Data Management & Security 12 and People Enablement 10; a referral of research or assessment work stops nothing; the question for an anonymised pattern shared inside Business Support has its own code, raised by `anonymised-pattern-sharing`: second confirmation cycle, 10 December 2026, Q-102 option A) | `bss.undecided.privacy-check-required` (kept, narrowed to this meaning) | Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* No compliant path is found, or a partner will not meet a requirement, and the team asks what it must do | `bss.undecided.no-compliant-path-found` (new) | The result stands as approved; nobody is chosen or refused (guarantee 5). Open: what follows | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A request, a description or a result is to pass to or from a team or subdomain that no context-map row links to Privacy & data protection for it | `bss.undecided.privacy-check-handover-message` (new) | Open | Stops and raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: precondition 2 and guarantees 3 and 4.
- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 5.
- *Proposed.* Graph mode reason ("a role approves each result"; candidate): guarantee 2 and the two approval errors. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `bss:journey/recruiting-partner-engagement`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/vendor-security-requirements` | parallel_with | `bss:capability/data-protection-impact-checks` | Written in the graph's direction (contract-table review G1-008). Both at stage 3; no source orders them. Redrawn from `vendor-security-requirements-guidance`, which no longer holds the vendor check (third open register, bss3-021 option A; C-27). In the graph (fourth open register, bss4-028) |
| `bss:capability/data-protection-impact-checks` | precedes | `bss:capability/vendor-selection-guidance` | Stage 3 before stage 4: the check comes before the choice (Data Management & Security 12). Not `requires`: the team still chooses |
| `bss:capability/data-protection-impact-checks` | precedes | `bss:capability/contract-drafting` | Results reach drafting as recommended terms (Data Management & Security 12). In the graph |
| `bss:capability/data-protection-impact-checks` | precedes | `pt:capability/team-vendor-management` | Stage 3 before stage 4 (choice of partner by the team) |

## Links

- Capability entry: [`../capabilities/data-protection-impact-checks.md`](../capabilities/data-protection-impact-checks.md)
- Specification: [`../specifications/data-protection-impact-checks.feature`](../specifications/data-protection-impact-checks.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 12 and 18 (7 December 2026). Business Support domain map, Purpose and Scope decisions, "Data management & security".
- Cross-domain contracts it relies on: none. No context-map row carries a check between Privacy & data protection and another domain or team.

## Open questions

1. No context-map row carries a request for a check, the description or the approved result between Privacy & data protection and a Product Team or Vendor management advice (entry, open question 1). No cross-domain contract was written. **Settled for Recruiting partner sourcing** (fourth open register, bss4-054): the approved result reaches it as the event `privacy-check-result-approved`, read-only on this contract, on the existing row; no second contract (as bss4-055 for the vendor check). For a recruiting partner, decided (open register bss-041): Privacy & data protection sends the privacy check on the row "People Enablement 10", to Procurement before signature.
2. When a check is required rather than optional (entry, open question 2).
3. What follows when no compliant path is found (entry, open question 3).
4. Requirement text is in the accepted policy (points 7 to 17), to be published by the Privacy officer; none is jurisdiction-specific, and the jurisdictions in scope are not decided. Whether that text counts as published for precondition 2 is open (entry, open question 4).
5. Who describes a recruiting partner's handling of candidate data (entry, open question 5).
6. Whether the description holds personal data (entry, open question 8).
7. Outside law: which law obliges Durion to assess privacy impact, and when (United States federal and the states involved, which are not listed; then Canada, federal and provincial). The RAG holds nothing on it.
