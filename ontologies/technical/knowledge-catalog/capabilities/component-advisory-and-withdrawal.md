---
id: tech:catalog/capability/component-advisory-and-withdrawal
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/component-advisory-and-withdrawal]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "Who records the third-party and open-source components products ship?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "frameworks, standard billing integration"; Business Support Team, "security policies")
  - ontologies/technical/domain-models/journey-map.md (Advisory for a faulty shared component)
  - ontologies/business-support/domain-models/journey-map.md (Remediating a known vulnerability)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles, basis "proposal")
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/component-maintenance-and-release
  - tech:catalog/contract/recommended-component-watch
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3)
---

# Component advisory and withdrawal

Warns the teams that adopted a shared component when it is found faulty, and issues a corrected release or withdraws it. It warns and decides between correcting and withdrawing; it fixes, deploys and runs nothing in any product.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- The Product Team's **Product engineering** ("destination of the advisory; fixing of its own product"). The Technical context map carries one row out to that subdomain from here: "Reusable frameworks & components | frameworks, standard billing integration | Out to the team". Whether that row carries an advisory or a withdrawal is not recorded (Open questions 4).
- Business Support's **Security operations & incident response** ("tracking of vulnerabilities; security incident response"). The row "A single vulnerability notice, through component advisory and withdrawal" carries the notice into Reusable frameworks & components.

Inside the same subdomain, the **one register** of what the Technical Team recommended and which teams adopted it gives the teams to warn ([policy](../policies/one-register-of-recommendations-and-adoptions.md); [register contract](../contracts/recommendation-and-adoption-register.md), guarantee 3), and **Component maintenance and release** makes a corrected release ([contract](../contracts/component-maintenance-and-release.md), Inputs, "That a corrected release is needed").

## Roles

- **Accountable:** Component maintainer (`tech:role/component-maintainer`), who "decides to warn, correct or withdraw" (graph mode reason).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Review of the sourcing recommendation behind a faulty component" (graph).
- **In the same stage of `bss:journey/vulnerability-remediation`:** Security incident responder (`bss:role/security-incident-responder`) and Security risk architect (`bss:role/security-risk-architect`), for Vulnerability tracking and Security risk assessment.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with a deterministic secondary mode; provider **in-house**. Reason given there: "AI can draft the warning and the fix and the register gives the recipients; a role decides to warn, correct or withdraw."

## Starts when

- A shared component is found faulty, or a vulnerability in it is reported (`tech:journey/component-fault-advisory`, trigger and stage 1).
- In `bss:journey/vulnerability-remediation`, stage 3 ("Rating and notice to owning teams"): a published vulnerability affects a component the Technical Team maintains and the register shows adopting teams (stage 2). Whether it waits for Security risk assessment's rating is not recorded (Open questions 1).

## Ends when

Every team the register shows as having adopted the component has been sent an approved advisory, and either a corrected release has been asked of Component maintenance and release or the faulty release has been withdrawn; or the drafted advisory has been declined and nothing has been sent. Each team then fixes its own product (`tech:journey/component-fault-advisory`, outcome).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Shared components only.** It covers a shared framework or component in the maintained reusable set (graph description). A third-party or open-source component a product ships on its own is recorded by the product's own team ([policy](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md)) and tracked in Business Support.
- **One owner per item.** Once an item has been taken into the maintained reusable set, this capability both warns its adopters and corrects or withdraws it. While an item is only a packaged innovation, Packaging & dissemination does both (Technical steward-survey decisions, Experimentation & Innovation 3).
- **The register gives the recipients.** Adopting teams come from the one register, which names teams, never a person, and does not stand in for a product's own record of what it ships ([policy](../policies/one-register-of-recommendations-and-adoptions.md), points 1 and 3). The register counts adoption from each team's shipped-component records (steward survey, Architecture & Standards 9).
- **A vulnerability reaches the owning team once.** For a vulnerability, the single notice to owning teams is sent from Vulnerability tracking in Business Support's Security operations & incident response, at once within severity rules with the rating following, and its adopters are found from each team's shipped-component inventory (Business Support steward-survey decisions, Data Management & Security 6). This capability sends no second security notice of its own; how its correction or withdrawal is joined to that notice is not stated (Open questions 1).
- **Provided, not run.** The Technical Team fixes, deploys and runs nothing in a product; a withdrawal or a corrected release changes no product until its own team acts (Technical domain map, purpose and scope decision "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **An advisory by itself binds no team.** Only standards approved in Standards bind, together with Business Support's security and privacy policies, which a team accepts as they are (Technical domain map, "Demonstrate, don't police"; [security policies](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md), point 4). What those policies require of a team that embeds a vulnerable component is not in the repository (Open questions 2).
- **Vulnerability handling sits in Business Support.** Tracking a vulnerability to closure, rating it and responding to an incident sit in Data Management & Security (Technical domain map, scope decision "Security, identity & compliance").
- **A drafted advisory is not an advisory.** A role decides to warn, correct or withdraw (graph mode reason; candidate).

Not settled; each is an open question:

- How a correction or withdrawal for a vulnerability is joined to Vulnerability tracking's single notice (Open questions 1).
- Whether, and by when, an adopting team must act (Open questions 2).
- The hand-overs with no context-map row (Open questions 4).
- Withdrawing the standard billing integration, which every product embeds (Open questions 5).
- What follows an advisory later found wrong (Open questions 6).

## Rules it depends on

- [There is one register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): where the adopting teams come from.
- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [Security policies are published once, for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft): the constraint an adopting team accepts as it is; it states no policy content.
- [The team records the components its product ships](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md) (Product Team, draft): the register is not that record.
- No law is stated. The RAG holds no source on any duty to warn users of software of a vulnerability (see the notes' evidence needed).

## Used by

- `bss:journey/vulnerability-remediation`, "Remediating a known vulnerability", stage 3, Rating and notice to owning teams. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/component-fault-advisory` (stages 1, 3 and 4), `tech:journey/shared-component-lifecycle` (stage 6), `tech:journey/recommended-component-watch` (stage 5), `tech:journey/adopter-fault-notification` (stage 5), `tech:journey/agent-tooling-fault-correction` (stage 4), `tech:journey/agent-tooling-retirement` (stage 1), `mgmt:journey/standard-retirement` (stage 3) and `pt:journey/component-and-dependency-upkeep` (stage 2).

## Specification

[`../specifications/component-advisory-and-withdrawal.feature`](../specifications/component-advisory-and-withdrawal.feature)

## Contract

[`../contracts/component-advisory-and-withdrawal.md`](../contracts/component-advisory-and-withdrawal.md) (draft). No cross-domain contract: no row is shown to carry an advisory out of the team (Open questions 4).

## Personal data

None is held here. The register names teams, never a person; a component is software the Technical Team runs nowhere.

## Open questions

1. **Order within stage 3.** Settled in part: the owning team gets one notice for a vulnerability, sent from Vulnerability tracking at once within severity rules, with the rating following (Data Management & Security 6). How this capability's correction or withdrawal of a shared component is joined to that notice is not stated.
2. **What an adopting team must do.** Whether a team must take a corrected release or stop embedding a withdrawn one, and by when, is not recorded. It depends on Business Support's security policies, whose content is not in the repository, or on an approved standard.
3. **Teams not in the register.** Settled: adoption counts from each team's shipped-component records (Architecture & Standards 9), and for a vulnerability the adopters are found from each team's shipped-component inventory (Data Management & Security 6). The records are read on the row "Shipped-component records, read for adoption" (pt4-061).
4. **Hand-overs without a row.** Whether "frameworks, standard billing integration" carries an advisory or a withdrawal to Product engineering is not recorded.
5. **The standard billing integration.** Every product embeds it ([one standard billing service](../policies/one-standard-billing-service-for-every-product.md)); withdrawing it would leave products without the standard integration. How an advisory and a withdrawal apply to it is not written (Standard billing integration entry, open question 6).
6. **Who confirms the fault, and an advisory found wrong.** Whether a fault is confirmed by Vulnerability tracking (Business Support), by the Component maintainer, or both (`tech:journey/component-fault-advisory`, stage 1, names both), and what follows an advisory later found wrong, are not recorded.
7. **Period.** No time within which an advisory is issued is recorded.
8. **Role question, parked:** who holds the Component maintainer role is for the Management domain map's open questions.
