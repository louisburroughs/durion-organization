---
id: bss:catalog/capability/security-risk-assessment
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-risk-assessment]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/capability/vendor-security-requirements, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)"]
---

# Security risk assessment

Identifies and rates security risks to Durion's data, systems and products and recommends treatment.

This entry is written for the journey *Contracting an outside service provider* (`pt:journey/outside-service-contracting`, stage 2). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Security policy & risk, in the Data Management & Security domain of the Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

Rated security risk leaves the subdomain by one recorded link: Security policy & risk to the Management Team, "security risk", "Out to the team" (Business Support context map, section 4); the Management context map shows the same link arriving in Enterprise risk, "Security risk", "Into the Management Team". No row carries an assessment, or a request for one, between Security policy & risk and a Product Team: Product Teams receive "security policies" (open question 1).

## Roles

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), "incident and threat evidence for risk ratings".
- Beside it at stage 2 of the journey: the Vendor relationship advisor (vendor selection guidance) and the Vendor security liaison (vendor security requirements). The Team purchasing coordinator (Product Team) is the team's role in the journey.
- Receiving the rated risk: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`, Management Team), per `bss:journey/security-risk-assessment-cycle`, stage 5.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI can identify and rate risks from system and threat data; a role approves ratings and recommended treatment."

## Starts when

- "A scheduled assessment falls due, or a significant change, incident or new threat calls for one" (`bss:journey/security-risk-assessment-cycle`, trigger).
- In `pt:journey/outside-service-contracting`, stage 2 ("Vendor selection and security requirements"): a team has decided to engage an outside service provider that needs a contract, no existing corporate contract covers it (stage 1), and the security risk the provider would bring to Durion's data, systems or product is to be assessed. It was decided on 7 December 2026 (Data Management & Security 12) that the security and privacy checks come before the team's choice of vendor; whether the assessment is made for every provider or only where the data classification calls for it is not recorded (open question 2).
- For a vendor already checked against the vendor security requirements: the gaps and the residual risk are to be assessed (`bss:journey/vendor-security-check`, stage 3).

## Ends when

- The Security risk architect has approved the risks identified, their ratings and the recommended treatment, and the result has gone to whoever owns the matter assessed (`bss:journey/security-risk-assessment-cycle`, outcome: "Current security risks are rated, treatments are recommended to their owners, and the enterprise risk register reflects them").
- In the outside-service journey: the team has the approved assessment of the provider before it negotiates terms (stage 3). The team decides what to do with it.
- The rated security risk has passed to Enterprise risk (context-map row "security risk").

## Exceptions

Settled by a recorded source:

- **No rating and no recommended treatment is passed on until a role has approved it** (graph, mode reason; candidate).
- **An assessment is not a purchase decision and not an approval of a contract.** A Product Team places its own orders and manages its own vendors within its limits ([policy](../policies/procurement-advice-is-advisory.md); domain map, Decisions from review, "Who buys, and who advises?"). The assessment recommends treatment; it chooses no provider and signs nothing.
- **The assessment sets no security policy and no vendor security requirement.** Those are other capabilities of the same subdomain (`bss:capability/security-policy-and-standards`, [`vendor-security-requirements`](vendor-security-requirements.md)).
- **For a vendor, the check comes before the team's choice, and its results reach contract drafting as recommended terms the team adopts** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 12; needs agreement from `bss-procurement-advisory`, `bss-legal` and `bss-people-enablement`).
- **Who accepts a risk left untreated** (Data Management & Security 11): the owning team, only within the risk appetite and where the policy allows, in writing and time-limited, recorded in Security policy & risk; nobody accepts above the appetite.

Not settled; each is an open question:

- The rating scale (gap in `bss:journey/security-risk-assessment-cycle`, stage 3).
- The risk appetite.
- Whether a high rating stops anything beyond what the decisions above say (open question 3).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft): the assessment chooses no provider and approves no purchase.
- Context-map coupling "Data Management & Security → Product Teams: Conformist. Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them" (Business Support context map, section 2), stated as points 4 and 5 of the security policies rule; it does not say an assessment's recommendation binds.
- No rule in any catalog says how security risk is rated, treated or accepted. None was written: no domain map, decision or operating-model text states one.

## Used by

- `pt:journey/outside-service-contracting`, stage 2, "Vendor selection and security requirements"
- `bss:journey/security-risk-assessment-cycle`, stages 1, 3 and 4
- `bss:journey/security-policy-lifecycle`, stage 1
- `bss:journey/security-incident-response`, stages 7 and 8
- `bss:journey/security-testing-cycle`, stage 3
- `bss:journey/vulnerability-remediation`, stage 3
- `bss:journey/policy-non-conformance`, stage 2
- `bss:journey/data-protection-impact-check`, stage 3
- `bss:journey/vendor-security-check`, stage 3
- Other teams' journeys that use it are listed in their journey maps; only the outside-service journey was read for this entry.

## Specification

[`../specifications/security-risk-assessment.feature`](../specifications/security-risk-assessment.feature)

## Contract

[`../contracts/security-risk-assessment.md`](../contracts/security-risk-assessment.md) (draft). Cross-domain contract for the one context-map row that carries security risk out of the subdomain: [`../contracts/security-policy-risk-to-enterprise-risk-security-risk.md`](../contracts/security-policy-risk-to-enterprise-risk-security-risk.md) (draft).

## Evidence

Nothing in the Business Support or Management RAG covers security risk assessment, in any jurisdiction. This entry states no law, standard or contractual duty. Whether US federal or state law, Canadian law, an industry standard or a customer commitment obliges Durion to assess security risk, or the risk a provider brings, is listed as evidence needed.

## Open questions

1. **No context-map row carries a request for an assessment, the provider's evidence or the approved result between Security policy & risk and a Product Team** (or the Technical Team, or Procurement Advisory). In the outside-service journey the result reaches the Team purchasing coordinator by no agreed message.
2. **Whether an assessment is required before a provider contract is negotiated or signed.** Decided (Data Management & Security 12): the security and privacy checks come before the team's choice, and the data classification sets which vendor security requirements apply. Still open: whether every provider is assessed or only those the classification calls for.
3. **What follows a rating.** Decided: the results reach contract drafting as recommended terms the team adopts (Data Management & Security 12), and the owning team accepts a risk left untreated within the appetite (Data Management & Security 11). Still open: whether any rating stops a purchase or a signature, and the appetite.
4. **The rating scale is not defined.** The journey map notes "it should align with the Management Team's enterprise risk method, which this domain does not own". Needs agreement from `mgmt-risk-compliance`.
5. **How this assessment relates to the vendor assessment.** Vendor security requirements "helps assess vendors against" the requirements; this capability rates the risk. At stage 2 both are used and no source orders them or says whether one feeds the other; `bss:journey/vendor-security-check` puts the risk assessment after the evidence is gathered.
6. **Which facts about the provider and the service the team must give**, and whether any is personal data (for example details of the provider's people). This entry assumes none; to be reviewed.
7. **Whether a security risk about one provider goes to the enterprise risk register**, or only risks above some level. Not recorded.
8. **What starts a reassessment** when the provider, the service or the threat changes after the contract is signed.
