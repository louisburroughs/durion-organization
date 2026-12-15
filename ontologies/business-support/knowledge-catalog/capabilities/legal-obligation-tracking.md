---
id: bss:catalog/capability/legal-obligation-tracking
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/legal-obligation-tracking]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md, ontologies/management/knowledge-graph/graph.yaml, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/privacy-requirements-published-once-for-every-team, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, mgmt:catalog/capability/obligations-register-publication, bss:catalog/contract/privacy-requirements-publication, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)"]
---

# Legal obligation tracking

Watches the law for changes that bind Durion and passes them to the Management Team's Compliance, whose obligations register is the single source.

The capability is a proposal of the domain agent (graph, `basis: proposal`); the domain map does not name it. The steward survey decided on 7 December 2026 (Legal 14) that Compliance's obligations register is the single source: Regulatory & compliance advisory watches the law and passes changes to Compliance, which updates the register and declares any mandatory change; Privacy & data protection reads the register. This capability keeps no view or register of its own.

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`).
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Obligations arising from signed contracts".
- Other teams and domains, from the graph: the Management Team's Compliance, "ownership of compliance; two-way exchange of obligations"; Privacy & data protection (Business Support), "destination of legal requirements to turn into privacy rules".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Deciding which obligations bind Durion is legal judgement from the outside service; a role holder approves changes to the view." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

"A law, regulation or binding obligation affecting Durion is enacted, amended or newly applies (for example on entering a new US state or Canada)" (`bss:journey/legal-obligation-tracking`, trigger).

In `bss:journey/contract-template-upkeep` it is used in stage 1, "Collection of changes in law, obligations and negotiation experience", when "a review falls due, the law or an obligation changes, or negotiations show a clause no longer works" (trigger).

It also starts when Compliance makes a new published version of the obligations register available ([cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Exposed).

## Ends when

The Regulatory advisor has approved the assessment of a change in the law and it has been passed to Compliance, which updates the register and declares any mandatory change (Legal 14). That "templates, privacy rules and team advice reflect it" (`bss:journey/legal-obligation-tracking`, outcome) is reached in other capabilities: Privacy & data protection reads the register, and a template carrying regulatory terms is held in contract template maintenance until the change behind it is assessed here (Legal 4).

## Exceptions

Settled by a recorded source:

- **Which obligations bind Durion is the outside service's judgement**, and an assessment is passed to Compliance only when a Business Support role has approved it ([policy](../policies/legal-advice-from-third-party-expert-service.md); graph mode reason).
- **The obligations register is not published or changed here.** Obligations and the controls that meet them sit in Compliance and are published once ([Management policy](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md), points 1 and 2). Regulatory & compliance advisory passes back what it learns of new or changed obligations ([cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Required).
- **Privacy requirements are not set here.** Legal requirements go to Privacy & data protection, where privacy requirements are set and published (context map, section 1, "legal requirements"; [policy](../policies/privacy-requirements-published-once-for-every-team.md)).
- **Tracking changes nothing itself.** Templates are revised in contract template maintenance, standards in the Management Team's Standards, the retention schedule in Records management & retention (`bss:journey/legal-obligation-tracking`, stages 3 and 4; `bss:journey/retention-and-disposal-cycle`, stage 1).
- **A tracked obligation is not a gate on a team.** The Regulatory advisor's responsibility is held "without holding a veto" (graph, role description); legal obligations reach teams as published constraints with an explanation and help to meet them (context map, design principle 2).

- **The register is the single source** (Legal 14). There is no separate view to differ from it; Compliance declares a mandatory change that comes from a legal obligation, and Shared services management publishes it (conflict 13).
- **Advice on an obligation is on request** (Legal 6). The obligation binds whether or not advice was asked.

Not settled; each is an open question:

- The outside service cannot deliver, or the Regulatory advisor does not accept its assessment.
- A change applies in a US state where it is not recorded whether Durion has people or customers.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team, draft).
- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft).

## Used by

- `bss:journey/contract-template-upkeep`, stage 1, "Collection of changes in law, obligations and negotiation experience"
- Business Support: `bss:journey/legal-obligation-tracking` (stages 1 and 2), `bss:journey/privacy-requirements-lifecycle` (1), `bss:journey/security-policy-lifecycle` (1), `bss:journey/retention-and-disposal-cycle` (1), `bss:journey/marketing-rule-change-update` (1)
- Management: `mgmt:journey/obligation-adoption` (1 and 2), `mgmt:journey/regulatory-requirement-to-standard` (1)

## Specification

[`../specifications/legal-obligation-tracking.feature`](../specifications/legal-obligation-tracking.feature)

## Contract

[`../contracts/legal-obligation-tracking.md`](../contracts/legal-obligation-tracking.md) (draft). The context-map row to Privacy & data protection is realized in [`../contracts/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md`](../contracts/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md) (draft); the link with Compliance in the Management catalog's [cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md).

## Evidence

The repository does not record which laws bind Durion. The RAG's research notes cover employment eligibility, background checks, applicant records, advance notice of a workforce reduction, bonus pay and benefit programmes (US and Canada, federal level only); none is a register of obligations, and no state or provincial law is held. This entry states no law.

## Open questions

1. *Closed by Legal 14:* there is no view beside the register. Regulatory & compliance advisory watches the law and passes changes to Compliance; the register is the single source.
2. Watching the law sits here (Legal 14). Which sources are watched and how often, and whether the third-party expert service does the watching or only the assessment, stay open.
3. Which US states' law the view must cover: the states where Durion's people and customers are located are not listed. For Canada, which provinces.
4. *Closed by Legal 14 (contract guarantee 9):* no row is needed from Regulatory & compliance advisory to Security policy & risk, Marketing methods & training or the Management Team's Standards; they read Compliance's published register. For Marketing methods & training the row Compliance to Marketing methods & training, the register read directly, was agreed in the second confirmation cycle (Q-097); Regulatory & compliance advisory explains only on request and is no second channel. The rows that exist from here are to Contract support ("regulatory terms", inside Legal), Privacy & data protection ("legal requirements"), Records management & retention ("Legal hold requests" only) and Compliance ("obligations", two-way).
5. Whether "Obligations arising from signed contracts" (the Contract counsel's contribution) belong in the same view as obligations from law, and whether the register holds them.
6. What the Regulatory advisor's approval of a change covers, what happens when the service cannot deliver, and whether any time limit applies.
7. How this capability relates to the Management Team's `mgmt:capability/obligations-register-publication`, which "identifies" obligations: two capabilities claim identification (raised by `mgmt-risk-compliance`; see the review notes of `bss:journey/framework-or-law-change-realignment`).
8. *Closed by Legal 14:* no view is kept here. What record of the assessments passed to Compliance is kept stays open.
