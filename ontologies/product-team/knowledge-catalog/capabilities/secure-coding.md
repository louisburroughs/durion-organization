---
id: pt:catalog/capability/secure-coding
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/secure-coding]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - pt:catalog/contract/incident-response
  - pt:catalog/contract/architecture-and-framework-selection
  - bss:catalog/contract/security-testing
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
---

# Secure coding

Building the product so that it meets the security policies and approved standards it must accept. In the journey *Handling a security incident in the product* (`pt:journey/security-incident-product-side`) it is where the product is hardened once the incident is contained (stage 5, "Recovery and hardening of the product").

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`): "Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards" (domain map).

The graph relates the capability to:

- **Security policy & risk** (Business Support Team): "setting of the security policies". Context-map row "Product engineering | security policies | Into the Product Team", carried by `bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies`.

The capability also works within:

- **Standards** (Management Team): row "Product engineering | approved standards | Into the Product Team", carried by `mgmt:catalog/contract/standards-to-product-engineering-approved-standards`; requests for an exception travel on the row "Product engineering | Requests for an exception to an approved standard; the decision back", through Architecture and framework selection.
- **SRE** (same domain): row "SRE | Product engineering | fixes, sandbox environments". In this journey the fixes a security incident calls for come from Incident response (`pt:catalog/contract/incident-response`, output "Fixes needed during the incident").
- **DevOps** (same domain): row "Product engineering | DevOps | releases". A hardening change is deployed there, not here.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): "Security checks in the delivery pipelines".
- **Named on stage 5 of the journey:** Delivery engineer and Product engineer.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved, with deterministic as the secondary mode; **provider** in-house. Reason given: "Scanners enforce the rules as code and AI fixes findings; a role approves because security failures carry accountability." *Proposed:* the Product engineer, the accountable role, is the role that approves.

## Starts when

- In this journey: the security incident is contained (stage 2) and the product is to be recovered and hardened (stage 5); the fixes the incident calls for have been handed from SRE to Product engineering.
- In other journeys (read for triggers only): a feature is built (`pt:journey/feature-delivery`, stage 5); a vulnerability is fixed (`pt:journey/vulnerability-remediation`, stage 3); findings of a security test are fixed by the owning team (`bss:journey/security-testing-cycle`, stage 4); published privacy requirements are built into product practice (`bss:journey/privacy-requirements-lifecycle`, stage 5).

## Ends when

- A drafted security change has been approved by the Product engineer and passed to DevOps as a release, or declined.
- While the security incident is open, a hardening change is released only once Security operations & incident response has confirmed that it closes the incident's cause (decided 7 December 2026, Product Development 2). What makes the product "hardened" (the journey's outcome, "The product is contained, restored and hardened") is not defined.
- Fixes that come out of the joint post-incident review are built here too, in a stage of their own after the review (same decision).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Policies are accepted as they are.** Security policies are published once, apply to every team, and are among the few constraints a team accepts as given; the team keeps no version of its own ([security policies are published once, for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md); Product Team context map, design principle 3).
- **Only approved standards bind.** Advice, reference architectures and unapproved proposals do not (Product Team glossary, "Approved standard").
- **A departure from an approved standard is an exception request.** A team asks Standards for an exception and Standards decides after the Technical Team's advice; the team never decides it (Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"). The request is made through Architecture and framework selection.
- **Deployment is not done here.** Approved changes go to DevOps as a release (context-map row "releases").
- **A question no published policy covers is not answered with an invented rule.** It is taken to Security policy & risk (`bss.not-found.no-security-policy-covers-question`).

Not settled; each is an open question:

- Whether an interim exception to a published security policy can be asked for, and who grants it (`bss:catalog/policy/security-policies-published-once-for-every-team`, open question 1).
- Where hardening ends and Live product maintenance (patches and dependency upgrades) begins; both are at stage 5.

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (`bss`, application policy).
- Approval of each security change rests on the graph's candidate mode and its reason, not on a catalog rule.
- The exception route rests on the Product Team domain map's Decisions from review; no catalog rule entry is written for it.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/security-incident-product-side` | 5, Recovery and hardening of the product; a new stage after the joint review for the review's fixes (decided, not yet in the graph) |
| `pt:journey/feature-delivery` | 5, Building of the feature |
| `pt:journey/vulnerability-remediation` | 3, Fix, patch or upgrade |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/security-testing-cycle` (4), `bss:journey/privacy-requirements-lifecycle` (5).

## Specification

[`../specifications/secure-coding.feature`](../specifications/secure-coding.feature)

## Contract

[`../contracts/secure-coding.md`](../contracts/secure-coding.md) (draft)

## Open questions

1. **Confirmation of the hardening.** Settled on 7 December 2026 (Product Development 2): while the incident is open, Security operations & incident response confirms that a hardening change closes the cause before it is released, and fixes from the joint review are built in a new stage through this capability. Needs agreement from `bss-data-management-security`.
2. **No security policy content and no approved standard is written,** so nothing yet says what a change is checked against.
3. **Security standards and approved standards.** Whether a security standard written in Security policy & risk binds as a security policy, or only once the Management Team's Standards approves it (`bss:catalog/policy/security-policies-published-once-for-every-team`, open question 2; Management domain map, "Only approved standards bind teams").
4. **Interim exception to a security policy:** whether one can be asked for, and who grants it.
5. **Boundary with Live product maintenance:** which changes after a security incident sit here and which there.
6. **Findings and notices with no row.** Rated security-test findings (`bss:catalog/contract/security-testing`, open question 1) and vulnerability notices from Security operations & incident response reach Product engineering by no context-map row; nor does published privacy guidance (the privacy-requirements row lands in Knowledge acquisition & practitioner research).
7. **Help and shortfalls going back.** The security-policies row runs one way, into the team; how the team asks for help or reports a shortfall is not carried by a row.
8. **Outside law** on how a product holding customer personal data must be secured (US federal and the states involved, which are not listed; then Canada): no source in the RAG.
