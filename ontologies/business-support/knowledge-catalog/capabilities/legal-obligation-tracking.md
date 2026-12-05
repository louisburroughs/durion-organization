---
id: bss:catalog/capability/legal-obligation-tracking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/legal-obligation-tracking]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/context-map.md, ontologies/management/knowledge-graph/graph.yaml, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/privacy-requirements-published-once-for-every-team, mgmt:catalog/policy/obligations-published-once-for-every-domain, mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations, mgmt:catalog/capability/obligations-register-publication, bss:catalog/contract/privacy-requirements-publication]
---

# Legal obligation tracking

Keeps a current view of the legal obligations that bind Durion and exchanges it with the Management Team's compliance owner.

The capability is a proposal of the domain agent (graph, `basis: proposal`); the domain map does not name it. The Management Team's Compliance holds the obligations register and publishes it once for every domain ([Management policy](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md)); how this view stands beside that register is not settled (open question 1).

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`).
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Obligations arising from signed contracts".
- Other teams and domains, from the graph: the Management Team's Compliance, "ownership of compliance; two-way exchange of obligations"; Privacy & data protection (Business Support), "destination of legal requirements to turn into privacy rules".

## How it is done

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Deciding which obligations bind Durion is legal judgement from the outside service; a role holder approves changes to the view." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

"A law, regulation or binding obligation affecting Durion is enacted, amended or newly applies (for example on entering a new US state or Canada)" (`bss:journey/legal-obligation-tracking`, trigger).

In `bss:journey/contract-template-upkeep` it is used in stage 1, "Collection of changes in law, obligations and negotiation experience", when "a review falls due, the law or an obligation changes, or negotiations show a clause no longer works" (trigger).

It also starts when Compliance makes a new published version of the obligations register available ([cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Exposed).

## Ends when

"Durion's obligations view is current, Compliance has it" (`bss:journey/legal-obligation-tracking`, outcome, first part): the change to the view has been approved by the Regulatory advisor and what Business Support has come to know has been passed to Compliance. That "templates, privacy rules and team advice reflect it" (same outcome) is reached in other capabilities.

## Exceptions

Settled by a recorded source:

- **Which obligations bind Durion is the outside service's judgement**, and a change to the view stands only when a Business Support role has approved it ([policy](../policies/legal-advice-from-third-party-expert-service.md); graph mode reason).
- **The obligations register is not published or changed here.** Obligations and the controls that meet them sit in Compliance and are published once ([Management policy](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md), points 1 and 2). Regulatory & compliance advisory passes back what it learns of new or changed obligations ([cross-domain contract](../../../management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md), Required).
- **Privacy requirements are not set here.** Legal requirements go to Privacy & data protection, where privacy requirements are set and published (context map, section 1, "legal requirements"; [policy](../policies/privacy-requirements-published-once-for-every-team.md)).
- **Tracking changes nothing but the view.** Templates are revised in contract template maintenance, standards in the Management Team's Standards, the retention schedule in Records management & retention (`bss:journey/legal-obligation-tracking`, stages 3 and 4; `bss:journey/retention-and-disposal-cycle`, stage 1).
- **A tracked obligation is not a gate on a team.** The Regulatory advisor's responsibility is held "without holding a veto" (graph, role description); legal obligations reach teams as published constraints with an explanation and help to meet them (context map, design principle 2).

Not settled; each is an open question:

- The view and the published obligations register differ (`mgmt.undecided.register-and-advisory-view-differ`).
- The outside service cannot deliver, or the Regulatory advisor does not accept its assessment.
- A change applies in a US state where it is not recorded whether Durion has people or customers.
- How a legal change becomes a mandatory change for teams (gap in `bss:journey/legal-obligation-tracking`, stage 5).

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

1. What the "current view" is beside the obligations register. The Management policy says other domains "do not keep a version of their own", and the Management cross-domain contract says Regulatory & compliance advisory may not "publish, change or keep its own version of the register". Whether the view is a working record of changes not yet in the register, a reading of the published register, or something else is not recorded; nor is which side is the source when they differ.
2. How a change in the law comes to be known (who watches which sources, and how often), and whether the third-party expert service does the watching or only the assessment.
3. Which US states' law the view must cover: the states where Durion's people and customers are located are not listed. For Canada, which provinces.
4. No context-map row carries the view, or a changed obligation, from Regulatory & compliance advisory to Security policy & risk, to Marketing methods & training or to the Management Team's Standards; the rows that exist are to Contract support ("regulatory terms", inside Legal), Privacy & data protection ("legal requirements"), Records management & retention ("Legal hold requests" only) and Compliance ("obligations", two-way).
5. Whether "Obligations arising from signed contracts" (the Contract counsel's contribution) belong in the same view as obligations from law, and whether the register holds them.
6. What the Regulatory advisor's approval of a change covers, what happens when the service cannot deliver, and whether any time limit applies.
7. How this capability relates to the Management Team's `mgmt:capability/obligations-register-publication`, which "identifies" obligations: two capabilities claim identification (raised by `mgmt-risk-compliance`; see the review notes of `bss:journey/framework-or-law-change-realignment`).
8. Whether the view is kept, where, and in what form (the form of the published language for an obligation is itself open in the Management context map).
