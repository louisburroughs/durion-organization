---
id: bss:catalog/capability/vendor-security-requirements
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/vendor-security-requirements]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/privacy-requirements-published-once-for-every-team, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 3)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 18)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-073)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-067, Q-100)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-024, bss3-025, P-13, R-11)"]
---

# Vendor security requirements

Defines the security requirements vendors must meet and helps assess vendors against them.

This entry is written for the journey *Contract from request to signature* (`bss:journey/contract-request-to-signature`, stage 3). What the capability does in the fourteen other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Security policy & risk, in the Data Management & Security domain of the Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The requirements leave the subdomain by one recorded link: Security policy & risk to Vendor management advice, "vendor security requirements", "Vendors must meet security requirements" (Business Support context map, section 1). Vendor management advice, in Procurement Advisory, gives "guidance ... on the security requirements vendors must meet" (domain map); that guidance is a different capability, Vendor security requirements guidance ([Vendor security requirements guidance](vendor-security-requirements-guidance.md)). The graph also relates this capability to the Management Team's Procurement, for "the corporation's own vendors and ... vendors every product depends on". **Decided 9 December 2026 (open register mgmt-073, bss-041):** two links run into Procurement, from Security policy & risk (the security check, held here by this capability) and from Privacy & data protection (the privacy check), carrying the vendor security requirements and the assessment result before the buying choice, as advice and not an approval gate; they replace the existing row from "Business Support Team" to Procurement. The same security subdomain is the sender in the row "People Enablement 10" for a recruiting partner's check. The context-map rows are drawn by the cartographer; no cross-domain contract exists for them yet (open question 2).

## Roles

- Accountable: Security risk architect (`bss:role/security-risk-architect`), "responsibility for Durion's security policies and standards and for security risk assessments, offered to Product Teams with help to meet them". **The Board, 10 December 2026 (R-11, bss3-079):** the Security risk architect signs off a vendor security check; the Privacy officer contributes where personal data is involved.
- Contributing: Vendor security liaison (`bss:role/vendor-security-liaison`), "translation of the requirements into vendor checks and vendor evidence review". This is the role the journey names at stage 3.
- Contributing: Privacy officer (`bss:role/privacy-officer`), "privacy requirements for vendors handling personal data".
- Beside it at stage 3: the Regulatory advisor (`bss:role/regulatory-advisor`), accountable for the legal and trade side of the same stage. The Contract counsel (`bss:role/contract-counsel`) drafts the contract at stage 4.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI can assess vendor evidence against the requirements; a role approves the requirements and each assessment result."

## Starts when

- Vendor security requirements are to be written or changed. What starts that (a changed security policy, a risk assessment, an incident, a law) is not recorded (open question 6).
- A team asks for a vendor to be assessed against the published requirements (`bss:journey/vendor-security-check`; `bss:journey/vendor-security-assessment`, trigger: a team "considers buying from or renewing a vendor that will touch Durion data or systems").
- In `bss:journey/contract-request-to-signature`, stage 3 ("Identification of the regulatory, trade and privacy terms the contract must carry"): a contract request has been taken in and a starting template chosen (stages 1 and 2), and the published vendor security requirements that bear on the contract are to be identified before drafting (stage 4). **Order** (open register bss-102, from Data Management & Security 12): the data classification is applied first, because it sets which vendor security requirements apply; the security and privacy checks come before the team's choice; their results reach contract drafting as recommended terms the team adopts.

## Ends when

- For the requirements: the requirements the Security risk architect has approved are published.
- For an assessment: the team that asked has an approved result saying which published requirements the vendor's evidence meets and what is missing (`bss:journey/vendor-security-check`, outcome: "The team knows whether the vendor meets the requirements and what is missing, and decides what to do").
- In the contract journey: the published requirements that bear on the contract are known to the Vendor security liaison before the contract is drafted. How they reach Contract support is not recorded (open question 2).

## Exceptions

Settled by a recorded source:

- **Nothing is a vendor security requirement until it is approved and published**, and no assessment result is passed on until it is approved (graph, mode reason; candidate).
- **An assessment result is not a purchase decision.** A Product Team places its own orders and manages its own vendors within its limits; the Management Team buys for the corporation ([policy](../policies/procurement-advice-is-advisory.md); domain map, Decisions from review, "Who buys, and who advises?"). The result says what is met and what is missing. Security policy & risk signs off the result, not the purchase (Business Support steward survey, Legal 3).
- **A result of "not met" is a risk the owning team handles** (Legal 3): by an exception recorded in Security policy & risk, by a compensating control, or by not buying; nobody accepts it above the risk appetite. The security, privacy and sanctions checks bind the vendor choice; other checks advise (Product Team steward survey, Go-to-Market 18).
- **The vendor security check for a recruiting partner sits here** (Business Support steward survey, People Enablement 10, as amended in review): with the privacy impact check, it is a condition of engaging any recruiting partner who handles personal data. A partner who fails is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; otherwise another partner is sought. A changed requirement starts a re-check.
- **The capability drafts and signs no contract.** Contract terms are drafted in Contract support (domain map, Legal); this capability changes only the published requirements and its own assessment results.
- **Privacy requirements are not set here.** They are published in Privacy & data protection ([policy](../policies/privacy-requirements-published-once-for-every-team.md)); the Privacy officer contributes them for vendors that handle personal data (graph).
- **The vendor check is held here, not in the guidance** (The Board, 10 December 2026, C-27; Q-100 option (a)): the evidence is checked and the result signed off in Security policy & risk; Vendor security requirements guidance explains, helps gather evidence and reads the signed-off result. A Product Team gets the result back on its own row as advice before its choice, never as an approval of the purchase or a precondition of its contract request.
- **The data classification sets which vendor security requirements apply** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 12). The classification is set in [Data classification](data-classification.md).
- **The security and privacy checks come before the team's choice of vendor, and their results reach contract drafting as recommended terms the team adopts** (Data Management & Security 12; needs agreement from `bss-procurement-advisory`, `bss-legal` and `bss-people-enablement`). The team still chooses and buys; the terms are recommended, not imposed.
- **A vendor that receives no personal or restricted data gets a light check** (The Board, 10 December 2026, P-13, bss3-060; policy content, draft): a self-declaration only, recorded with the purchase. A renewal is re-checked only if what the vendor receives or reaches has changed, 24 months have passed, or an incident has occurred. The figure is an agent's Proposal The Board accepted; the research behind it is not in the repository.
- **The signed-off result is published as one event** (third open register, 10 December 2026, bss3-024): `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, emitted when the result is approved. A Product Team's Purchasing & outside services receives it on its own cross-domain contract, [`security-policy-risk-to-purchasing-outside-services-vendor-check`](../contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md), as a conditional input of its contract request, never a precondition. Vendor management advice reads the same event, read-only, on the existing vendor security requirements contract. A recruiting partner's result goes back to the team as passed, not passed or not yet done, with no assessment detail (bss3-025).

Not settled; each is an open question:

- The content of the requirements: none is in the repository.
- Whether the requirements bear on a customer or partner contract, where Durion is not the buyer (open question 1).- Which evidence from a vendor is acceptable (open question 4).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft): the result of an assessment chooses no vendor and approves no purchase. Its "What it does not change" section records that the non-negotiable security constraints still apply, with an explanation and help to meet them.
- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the source of the privacy side of a vendor's requirements.
- Context-map coupling "Data Management & Security → other domains: Open host service, published language" and "→ Product Teams: Conformist" (Business Support context map, section 2), stated as points 4 and 5 of the security policies rule.
- No rule in any catalog states that vendors must meet security requirements. The only text is the context-map row's reason, "Vendors must meet security requirements". No policy was written from it: a context-map reason is not a domain-map statement, a decision or the operating model (open question 7).

## Used by

- `bss:journey/contract-request-to-signature`, stage 3, "Identification of the regulatory, trade and privacy terms the contract must carry"
- `bss:journey/vendor-security-assessment`, stage 2
- `bss:journey/vendor-security-check`, stage 1
- `bss:journey/vendor-selection-advice`, stage 3
- `bss:journey/contract-template-upkeep`, stage 3
- `bss:journey/external-training-programme-adoption`, stage 3
- `bss:journey/buying-rule-change-propagation`, stage 1
- `mgmt:journey/internal-system-lifecycle`, stage 2
- `mgmt:journey/corporate-vendor-lifecycle`, stage 2
- `mgmt:journey/shared-vendor-contracting`, stage 2
- `pt:journey/outside-service-contracting`, stage 2
- `tech:journey/agent-framework-recommendation`, stage 2
- `tech:journey/model-integration-provision`, stage 1
- `tech:journey/build-or-buy-decision`, stage 2
- `tech:journey/billing-service-sourcing-and-integration`, stage 2
- `bss:journey/recruiting-partner-engagement`, stage 3
- `bss:journey/recruiting-partner-sourcing-advice`, stage 3
- `bss:journey/external-programme-adoption`, stage 2
- `tech:journey/technology-scouting-to-experiment`, stage 3 (a `uses` edge only)
- Open: `pt:journey/product-purchase-to-payment`, stage 3. The Board asked for this use (10 December 2026, C-27), but the accepted journey uses only Vendor security requirements guidance there. Whether the edge is added or this line is removed is for `pt-finance` and the graph steward.

## Specification

[`../specifications/vendor-security-requirements.feature`](../specifications/vendor-security-requirements.feature)

## Contract

[`../contracts/vendor-security-requirements.md`](../contracts/vendor-security-requirements.md) (draft). Cross-domain contract for the one context-map row that carries the requirements out of the subdomain: [`../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md`](../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md) (draft).

## Evidence

Nothing in the Business Support or Management RAG covers security requirements for vendors, in any jurisdiction. This entry states no law, standard or contractual duty. Whether US federal or state law, Canadian law, a payment-card or other industry standard, or a customer commitment obliges Durion to set or check security requirements for its vendors is listed as evidence needed.

## Open questions

1. **What this capability gives a customer or partner contract.** Stage 3 of the contract journey uses it for every contract request, and the journey covers customer, partner and vendor contracts. The capability is about vendors. Whether it applies only when the counterparty is a vendor, or also when a customer asks Durion to accept the customer's own security terms (where Durion is the vendor), is not recorded. The stage's name ("regulatory, trade and privacy terms") does not mention security terms at all.
2. **No context-map row carries the requirements to Contract support** or to the Technical Team. For the Management Team's Procurement the rows are decided (mgmt-073, bss-041; see Where it sits). For a Product Team it is decided (second confirmation cycle, 10 December 2026, Q-100; C-27): a two-way row Purchasing & outside services to Security policy & risk, "request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase", drawn by the cartographer; no cross-domain contract yet. It is decided (Data Management & Security 12) that the check results reach contract drafting as recommended terms; the row that carries them is still to be added. Product Teams and the Technical Team receive "security policies"; whether vendor security requirements are part of those is not recorded.
3. **What follows when a vendor does not meet a requirement.** Decided (Legal 3): the owning team handles it by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. The gap in `bss:journey/vendor-security-check`, stage 4, is closed by it.
4. **Which evidence from a vendor is acceptable** is not recorded (gap in `bss:journey/vendor-security-check`, stage 2), nor how a vendor's evidence reaches Security policy & risk: no external-party row links a vendor to this subdomain, so the evidence comes through the team that asks.
5. **Whether an assessment is required before a vendor contract is signed.** Decided (Data Management & Security 12): the checks come before the team's choice, and which requirements apply follows the data classification. In the contract journey the decision moves the check ahead of stage 3; the journey's stages are to be brought in line.
6. **Two capabilities assess vendors.** Decided (The Board, 10 December 2026, C-27; Q-100 option (a), with the consent of `bss-procurement-advisory` and `pt-finance`): this capability holds the vendor check and the Security risk architect signs off its result; Vendor security requirements guidance keeps only explanation, help working out which evidence to gather, and the read-only `read-vendor-check-result`, and produces and approves no result. Which role signs off is answered (The Board, 10 December 2026, R-11): the Security risk architect, with the Privacy officer contributing where personal data is involved. The graph's description of the guidance capability ("a role approves each assessment") is to be brought in line by its owner.
7. **Whether "vendors must meet security requirements" becomes a catalog policy**, in which team, and of what kind. It is a context-map reason today.
8. **What starts a change to the requirements**, how a change is made known, and what happens to vendors already assessed or contracted under the earlier version.
9. **Whether a vendor's evidence holds personal data** (for example details of the vendor's people). This entry assumes the assessment holds none; to be reviewed.
10. **The content of the vendor security requirements** is not in the repository, so no requirement can be stated or applied today.
