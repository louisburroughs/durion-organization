---
id: bss:catalog/capability/access-review
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/access-review]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management, bss:catalog/capability/access-provisioning, bss:catalog/capability/access-revocation]
---

# Access review

Periodically checks that each person and agent still needs the access they hold.

This entry is written for the journey *Introducing, running and retiring an internal system* (`mgmt:journey/internal-system-lifecycle`, stage 5). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Identity & access management, in the Data Management & Security domain of the Business Support Team: "Granting, reviewing and revoking access across Durion" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

By decision (domain map, Decisions from review, 4 December 2026), Identity & access management "grants, reviews and revokes access under the access policy"; the policy is set in Security policy & risk, and the Management Team's Workplace technology & support creates the accounts. One context-map row carries "the joiner signal and the accounts created in the Management Team's Workplace technology & support, so that access is granted, reviewed and revoked under the access policy" into Identity & access management (Business Support context map, section 4; mirrored in the Management context map). No row carries the result of a review back (open question 1).

## Roles

- Accountable: Access administrator (`bss:role/access-administrator`). This is the role the journey names at stage 5.
- Contributing: Data steward (`bss:role/data-steward`), "data owners' confirmation of continued need for access to their data".
- Beside it at stage 5: the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who runs the system and administers its accounts (Company software administration).
- Who confirms need for a system (rather than for data), and who confirms it inside a team without managers, is a role question that is not decided (gap in `bss:journey/access-review-cycle`, stage 2; open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, with a deterministic secondary mode; **in-house**. "Rules and AI compare access held with roles and usage and propose removals; a role confirms each review."

## Starts when

- "An access review falls due, or a risk, incident or reorganisation calls for one" (`bss:journey/access-review-cycle`, trigger). How often a review falls due is not recorded (open question 3).
- In `mgmt:journey/internal-system-lifecycle`, stage 5 ("Running and periodic access review"): an internal system is running with accounts and access in place (stage 3), and a review of who holds access to it falls due.

## Ends when

- The Access administrator has confirmed the review: for each access held, whether it is still needed, and which removals are proposed.
- Access found to be no longer needed has been passed on for removal. The removal itself is another capability, [Access revocation](access-revocation.md) (`bss:journey/access-review-cycle`, stage 3).
- In the internal-system journey: the review of the system's access is confirmed and the system goes on running. Who in Workplace technology & support is told the result is open (open question 1).

## Exceptions

Settled by a recorded source:

- **A review's result stands only once a role has confirmed it** (graph, mode reason; candidate).
- **A review removes nothing itself.** Access is removed in Access revocation (`bss:journey/access-review-cycle`, stage 3, lists Access revocation alone).
- **A review covers people and agents** (graph description: "each person and agent").
- **Emergency (break-glass) access is not reviewed here**: it is not held in Identity & access management but in the Management Team's Workplace technology & support ([policy](../policies/emergency-access-not-held-in-identity-access-management.md)).
- **Need is measured against the access policy**, which is set in Security policy & risk ([policy](../policies/access-follows-access-policy.md)). Apart from access at run time ([Access to a published ontology at run time](../policies/runtime-access-to-a-published-ontology.md)), no access policy content is written.

Not settled; each is an open question:

- How often a review is due, and for which systems (open question 3).
- Who confirms that access is still needed (open question 2).
- What happens when need is neither confirmed nor denied (open question 4).

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft): what access held is compared with.
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft): outside the review.
- Business Support domain map, Decisions from review, 4 December 2026 (the split between Identity & access management and Workplace technology & support): recorded, the basis for where this review sits.
- No rule in any catalog says how often access is reviewed. None was written: no domain map, decision or operating-model text states one.

## Used by

- `mgmt:journey/internal-system-lifecycle`, stage 5, "Running and periodic access review"
- `bss:journey/access-review-cycle`, stages 1 and 2
- `bss:journey/restricted-record-custody`, stage 3
- `bss:journey/applicant-record-lifecycle`, stage 3
- Other teams' journeys that use it are listed in their journey maps; only the internal-system journey was read for this entry.

## Specification

[`../specifications/access-review.feature`](../specifications/access-review.feature)

## Contract

[`../contracts/access-review.md`](../contracts/access-review.md) (draft). No cross-domain contract was written: the one context-map row runs into Business Support, so what it exposes (the accounts created) is owned on the Management Team's side.

## Evidence

Nothing in the Business Support or Management RAG covers periodic review of access, in any jurisdiction. This entry states no law, standard or contractual duty. Whether US federal or state law, Canadian law, an industry standard or a customer commitment obliges Durion to review access, and how often, is listed as evidence needed. The internal systems named in the journey (HR/payroll and finance) hold personal and financial data, so the point matters there first.

## Open questions

1. **No context-map row carries the result of a review, or a list of the accounts on a system at review time, between Identity & access management and Workplace technology & support.** The one row carries "the joiner signal and the accounts created", into Business Support. Whether "the accounts created" covers every account on an internal system, at any time, is not recorded. Needs agreement from `mgmt-shared-operations`.
2. **Who confirms that access is still needed.** The graph names data owners (through the Data steward) for access to their data. For an internal system the journey names the owning functions (HR/payroll, finance) as holders of "configuration and data"; whether they confirm need is not recorded. Inside a team without managers it is a role question, parked in the Management domain map.
3. **How often a review is due, and for which systems.** "Periodically" is the only word recorded.
4. **What happens when need is neither confirmed nor denied in time**: whether access stays or is removed.
5. **Whether a system's own administrator access (held in Workplace technology & support) is inside the review.** The Management context map says "staff access to any company system sits in Workplace technology & support", while the decision of 4 December 2026 puts reviewing in Identity & access management. See Access follows access policy, open question 2. Reported as a cross-team conflict.
6. **How an AI agent's access is reviewed**: against which role or responsibility, and who confirms its need. Needs agreement from `tech-ai-agent-engineering` for agents' identities.
7. **Whether usage is looked at.** The graph's mode reason says access held is compared "with roles and usage"; whether a person's use of a system may be read for a review, and what privacy requirement bears on that, is not recorded.
8. **How long the record of a review is kept**: no retention period is published.
