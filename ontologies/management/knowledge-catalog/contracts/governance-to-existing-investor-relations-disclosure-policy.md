---
id: mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/existing-investor-relations
  carries: "Disclosure policy"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/existing-investor-relations
  - mgmt:capability/disclosure-policy
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Existing investor relations; section 2, Finance & Investor Relations to investors and regulators)
  - ontologies/management/domain-models/domain-map.md (Governance; Existing investor relations)
  - mgmt:catalog/capability/disclosure-policy
  - mgmt:catalog/specification/disclosure-policy
  - mgmt:catalog/contract/disclosure-policy
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
---

# Disclosure policy: cross-domain contract

Governance makes the disclosure policy in force known to Existing investor relations, so that what is said to investors and shareholders stays within it. It promises nothing about the content of any report.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Existing investor relations | Disclosure policy | Controls what may be said to investors |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern from Finance & Investor Relations to investors and regulators as an anti-corruption layer, the disclosure gate.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the disclosure policy. Existing investor relations (Finance & Investor Relations domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/disclosure-policy` (graph edge to Existing investor relations, "reporting to investors under the policy"). Receiving capability: `mgmt:capability/investor-reporting` (candidate); the event `mgmt:event/disclosure-policy/disclosure-policy-in-force`, emitted by `mgmt:operation/disclosure-policy/publish-policy`, is consumed by `mgmt:operation/investor-reporting/propose-investor-report` (named by `mgmt-finance-investor-relations`; Q-050, second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The disclosure policy in force | What information may leave the company and to whom, as far as it concerns investors and shareholders | no | When a policy is in force (disclosure policy contract, guarantee 1). Open: none is recorded yet |
| That the policy has changed | A fact about the policy | no | When a change is decided |

A draft is never exposed as the policy (disclosure policy contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Existing investor relations on this link | Open (open question 2) | no | Open |

## Permitted interactions

Kind of interface: a published constraint between two domains of one team. Existing investor relations reports under it as it is published.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the disclosure policy in force and its changes | Pass a draft as the policy; write or approve an investor report |
| Existing investor relations | Read the policy and report to investors and shareholders under it | Change the policy, or expose internal plans or the portfolio model directly |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Disclosure gate | Management | The gate in Governance and Compliance that anything leaving the company passes |
| Disclosure policy | none | Named by the domain map and this row; in no glossary; content not recorded |
| Portfolio | Management | Always the product portfolio |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The policy is asked for and none is in force | `mgmt.not-found.disclosure-policy-not-in-force` | Existing investor relations stops; what it may report meanwhile is open |
| The policy changes while a report prepared under the earlier one has not gone out | `mgmt.undecided.disclosure-policy-changed-while-relied-on` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`disclosure-policy`](disclosure-policy.md). Existing investor relations: none written yet (`mgmt:capability/investor-reporting`).
- Specifications: [`../specifications/disclosure-policy.feature`](../specifications/disclosure-policy.feature)
- Rules: [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?".

## Open questions

1. The content of the disclosure policy is not recorded, so nothing can yet be exposed.
2. Whether Governance needs anything back on this link (for example what was reported). Nothing records it. The opposite row, "The investors' board nominations", is a different link.
3. Whether an investor report passes the disclosure gate case by case, or is prepared under the published policy without a check of each report. The row says "Disclosure policy"; the journeys (`mgmt:journey/investor-reporting-cycle`, stage 4) add a clearance. Needs agreement from `mgmt-finance-investor-relations`.
4. New investor relations (pitches, due diligence) has no row to Governance for the policy, though `mgmt:journey/capital-raise` uses it.
