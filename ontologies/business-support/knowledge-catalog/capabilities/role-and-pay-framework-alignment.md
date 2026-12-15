---
id: bss:catalog/capability/role-and-pay-framework-alignment
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/role-and-pay-framework-alignment]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model]
---

# Role and pay framework alignment

Keeps training and materials consistent with the Management Team's role and pay frameworks, so that what a team reads about roles and pay when it hires matches what the Management Team has published.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: none recorded on the capability. In the journeys that use it, `mgmt:role/people-and-pay-framework-steward` appears beside it as the source of the frameworks.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI compares materials against the Management Team's frameworks and drafts corrections; a role approves each change because pay wording carries accountability."

## Starts when

- The Management Team publishes or changes a role and pay framework; or
- training or materials are written or revised; or
- a team is about to use the materials for a vacancy (in `pt:journey/member-hiring`, stage 3).

## Ends when

The training and materials say the same as the current frameworks, and each correction has been approved.

## Exceptions

- A difference is found that looks like a fault in the framework itself. The framework is the Management Team's: the difference is referred to the Management Team, and the materials are not made to say something the framework does not.
- Not decided: what a team does with a vacancy already open when a framework changes (see Open questions).

## Rules it depends on

- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft)
- [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (mgmt)

## Used by

- `pt:journey/member-hiring`, stage 3, "Consensus to open, and opening of the vacancy within corporate hiring procedures"
- `pt:journey/bonus-structure-and-payout`, stage 1
- `bss:journey/hiring-practice-training`, stage 3
- `bss:journey/onboarding-feedback-training`, stage 2
- `bss:journey/people-practice-materials-upkeep`, stage 2
- `bss:journey/framework-or-law-change-realignment`, stage 2
- `bss:journey/external-training-programme-adoption`, stage 5
- `mgmt:journey/role-and-pay-framework-publication`, stage 7
- `mgmt:journey/new-role-request`, stage 4

## Specification

[`../specifications/role-and-pay-framework-alignment.feature`](../specifications/role-and-pay-framework-alignment.feature)

## Contract

[`../contracts/role-and-pay-framework-alignment.md`](../contracts/role-and-pay-framework-alignment.md) (draft)

## Open questions

1. How does People Enablement learn that a framework has changed? No agreed message exists (gap in `bss:journey/framework-or-law-change-realignment`).
2. Is the capability really used when a vacancy is opened (`pt:journey/member-hiring`, stage 3), or does the team simply rely on materials already aligned?
3. What happens to a vacancy that is open when a framework changes is not decided.
4. Pay wording in hiring materials may be subject to outside rules (pay disclosure in job postings, equal pay). No source is in the RAG; see the missing-evidence list.
