---
id: bss:domain-model/review/recruiting-partner-engagement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Finding and engaging a recruiting partner for a team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/recruiting-partner-engagement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `bss-procurement-vendors-1`, `pt-finance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Is a data protection impact check required before a team engages a recruiting partner (or any vendor) that will handle personal data, or is it a service the team may ask for? | The specification's outcome (a scenario where engagement waits for the check) and the edges to vendor selection guidance and team vendor management (precedes or requires). |
| `bss-data-management-security-1` | What follows when no compliant path is found, or a partner will not meet a privacy requirement? | The specification's outcome for a failed check, and possibly a stage of the journey. |
| `bss-procurement-vendors-1` | Two capabilities check a vendor against the security requirements: Vendor security requirements guidance (Vendor management advice, Vendor security liaison) and Vendor security requirements (Security policy & risk, Security risk architect approves each result). bss:journey/recruiting-partner-engagement stage 3 uses only the first; pt:journey/outside-service-contracting stage 2 uses only the second. Which holds the check, and which role approves its result? | A capability's owner (the check sits in one of the two), the approving role in both specifications, and which capability each journey's stage uses. |
| `bss-procurement-vendors-1` | Is the vendor security check (and the privacy impact check beside it) required before a team chooses or contracts a recruiting partner, and does stage 3 run for every partner found or only when the team asks? | Whether stage 3 of bss:journey/recruiting-partner-engagement is a condition of stage 4 (vendor-selection-guidance requires the check, instead of precedes), and a scenario in the vendor-security-requirements-guidance specification. |
| `bss-procurement-vendors-1` | In bss:journey/recruiting-partner-engagement, does sourcing options advice reach the team directly, or only through Recruiting partner sourcing together with the fitting partners? Stage 2 names no Product Team role. | Whether stage 2 hands back once or twice, and who receives the output in the sourcing-options-advice specification. |
| `bss-procurement-vendors-1` | How do the vendors held in the Management Team's Procurement for every product become known to sourcing advice, and must a team consider or use one before buying elsewhere? | The outcome of the scenario 'The advice points to a vendor already held for every product', and a context-map row between Sourcing & purchasing advice and the Management Team's Procurement. |
| `pt-finance-1` | In 'Purchase and payment set-up' (stage 6), may a purchase be passed to Payables before anything is received, as for a recruiting partner paid on results or on signature? The graph puts confirmation of receipt first. | The specification of Purchase submission for payment (second scenario, precondition 2) and whether stage 6 of bss:journey/recruiting-partner-engagement uses the submission and Team purchase payment at all at that point. |
| `pt-finance-1` | Is an order approved by the Team purchasing coordinator alone (graph mode) or agreed by the team's consensus (two Business Support journeys pair Product purchasing with Consensus decision-making)? | The specification of Product purchasing (approval scenarios) and whether Consensus decision-making joins stage 6. |
| `pt-finance-1` | Where is the supplier's invoice matched to the order and the receipt: in the team (graph mode reason) or in Payables (Management context map and journey)? | The outcome of Purchase submission for payment (what is passed on) and of Team purchase payment. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/recruiting-partner-sourcing | bss:subdomain/privacy-data-protection | A request for a data protection impact check of a recruiting partner, with the description of how the partner would handle candidate data |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | bss:subdomain/recruiting-partner-sourcing | The approved result of the check and any compliant path |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | pt:team | The approved result of a data protection impact check and its compliant path for the team that asked (the only row is 'privacy requirements') |
| `bss-data-management-security-1` | bss:subdomain/privacy-data-protection | bss:subdomain/vendor-management | The approved result of a check on a vendor, for the vendor guidance given at the same stage |
| `bss-procurement-vendors-1` | mgmt:subdomain/procurement | bss:subdomain/sourcing-purchasing | Which vendors every product depends on are held in the Management Team's Procurement, so that sourcing options can point a team to one (graph relates_to edge on the capability; no row in either team's context map). |
| `bss-procurement-vendors-1` | bss:subdomain/sourcing-purchasing | pt:subdomain/membership-hiring | Sourcing advice for a recruiting partner reaching the team that asked with a hiring need. The row 'sourcing and vendor advice' lands in Purchasing & outside services; no row links Recruiting partner sourcing or Sourcing & purchasing advice to Membership & hiring for it. |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/vendor-management | A team's request for an explanation or a vendor check, the vendor it is considering and the vendor's evidence; and the explanation and the approved check result back. No row runs between Vendor management advice and a Product Team. |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/security-policy-risk | A vendor check result passed on for a security risk assessment or the handling of a vendor that does not conform (bss:journey/vendor-security-check, stages 3 and 4). The only row runs the other way and carries the requirements. |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/privacy-data-protection | The vendor and what it will handle, shared between the security check and the privacy impact check at stage 3 of bss:journey/recruiting-partner-engagement. No row links the two subdomains. |
| `pt-finance-1` | mgmt:subdomain/governance (or bss:subdomain/service-catalog-service-levels) | pt:subdomain/purchasing-outside-services | The outside-buying limit an order is tested against: the Product Team map routes limits through Consensus decisions & escalation, and the service-catalog row names no limit. |
| `pt-finance-1` | mgmt:subdomain/payables | pt:subdomain/purchasing-outside-services | What became of a purchase passed for payment (waiting, paid, stopped): both maps show the link one-way. |
| `pt-finance-1` | external party: supplier of goods | pt:subdomain/purchasing-outside-services | Orders for goods: the context map names 'Outside service providers' only. |
| `pt-finance-1` | tech:subdomain (Component sourcing: build or buy) | pt:subdomain/purchasing-outside-services | The build-or-buy position for a technical component before an order. |
| `pt-finance-1` | bss:subdomain/signature-routing side (Contract support) | pt:subdomain/purchasing-outside-services | That the provider contract has been signed, before the order (stage 5 to stage 6). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Which law obliges Durion to assess privacy impact before a new use of personal data or before engaging a vendor that handles it, and when. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator text (state privacy regulators such as the California Privacy Protection Agency; the Office of the Privacy Commissioner of Canada) |
| `bss-data-management-security-1` | What a recruiting partner or agency handling candidates' personal data on an employer's behalf must meet, and what the employer must put in the contract. | United States federal and the states involved (not listed); then Canada federal and provincial | Regulator guidance on service providers and on applicant data |
| `bss-procurement-vendors-1` | Whether a recruiting or staffing agency must hold a licence or registration to place candidates, which would bear on the sourcing routes open to a team. | United States (the states involved, which are not listed); Canada (provincial) | State and provincial labour regulator publications |
| `bss-procurement-vendors-1` | What Durion owes when a vendor such as a recruiting partner handles candidates' personal data on its behalf (contract terms, security safeguards, checks before engagement). | United States (federal and the states involved, which are not listed); Canada (federal and provincial) | Privacy regulator guidance (US Federal Trade Commission and state regulators; Office of the Privacy Commissioner of Canada) |
| `bss-procurement-vendors-1` | Whether any law, standard or customer commitment obliges Durion to check a vendor's security before engaging it, and which evidence (for example an independent assurance report) is recognised. | United States (federal and the states involved); Canada | Regulator guidance; standards body text (AICPA for SOC reports, ISO for 27001) |
| `pt-finance-1` | What makes an order placed by a team member bind the corporation, and who may place one | US (Delaware for the entity; the state of the supplier, not listed); Canada (province of the supplier) | Corporate documents and delegation of authority; state or provincial contract law |
| `pt-finance-1` | Sales and use tax on goods and services a team buys, and information reporting on payments to suppliers who are individuals | US federal and the states involved (not listed); Canada federal and provincial (GST/HST, PST) | Tax authority guidance (IRS; state revenue departments; Canada Revenue Agency) |
| `pt-finance-1` | Privacy requirements for the personal data of a supplier who is an individual, crossing to Payables | US states involved (not listed); Canada (PIPEDA and provincial law) | Business Support privacy requirements resting on regulator sources |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-procurement-vendors-1` | Vendor check held twice: ontologies/business-support/knowledge-catalog/capabilities/vendor-security-requirements.md (bss-data-management-security; Security risk architect approves each assessment result) and ontologies/business-support/knowledge-catalog/capabilities/vendor-security-requirements-guidance.md (this agent; the graph has 'a role approves each assessment' with the Vendor security liaison accountable). Both are written as the graph describes them; the two would give a team two differently approved results for one vendor. The answer would change a capability's owner and a specification's outcome, so it goes to the steward now. Needs agreement from bss-data-management-security. |
| `bss-procurement-vendors-1` | The cross-domain contract security-policy-risk-to-vendor-management-vendor-security-requirements lets Vendor management advice read and explain the requirements; it leaves open whether an assessment request or result crosses by that row. This agent's contract has Vendor management advice produce a check result itself, which that contract neither permits nor forbids. Same question as above; no winner picked. |
| `bss-procurement-vendors-1` | The graph relates bss:capability/sourcing-options-advice to mgmt:subdomain/procurement (pointing a team to vendors every product depends on), while neither the Business Support nor the Management context map has a row between Sourcing & purchasing advice and Procurement, and the domain map says the Management Team buys for the corporation. Whether a team may or must use such a vendor is the Management Team's to say (mgmt-shared-operations). The answer would change a specification's outcome. |
| `pt-finance-1` | Receipt before payment: the Product Team graph has the team confirm what was received (pt:capability/purchase-submission-for-payment), while mgmt:catalog/contract/team-purchase-payment leaves 'who confirms that what was bought was received before payment' undecided (mgmt.undecided.receipt-confirmation-before-payment). Not a contradiction, but the two contracts do not yet say the same thing; the answer would change a specification's outcome on the Management side. |
| `pt-finance-1` | Invoice matching: the Product Team graph's mode reason has the team match order, receipt and invoice; the Management context map and journey have the supplier's invoice arrive and be processed in Payables (Supplier invoice processing). Files: ontologies/product-team/knowledge-graph/graph.yaml and ontologies/management/domain-models/context-map.md. Would change a specification's outcome. |
| `pt-finance-1` | Route of the limits: the Product Team context map carries limits through Consensus decisions & escalation; the Product Team graph relates Product purchasing to Governance directly; Business Support publishes limits in the service catalog. Changes no stage or owner; parked. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | Who describes a recruiting partner's handling of candidate data: the partner, the Recruiting partner liaison or the team. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether one request covers both the vendor security guidance and the privacy check at stage 3, and which role gives the team the combined answer (needs agreement from bss-procurement-advisory). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the personal data inventory is updated after a check of a vendor. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | No privacy requirement is published and the jurisdictions in scope are not decided, so no check can be made today. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the description of a plan can hold personal data; assumed kinds of data only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | No list of sourcing routes is recorded and the self-service guide to them is not written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What makes a purchase 'unusual or large' enough for a person to join sourcing advice; what the role reviews after advice is given and what follows when it is found wrong. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The context-map row 'partner requirements' (Recruiting partner sourcing to Sourcing & purchasing advice) has no cross-domain contract; what is exposed is owned in Recruiting partner sourcing, so bss-people-enablement would write it. What partner requirements contain is not defined. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether 'recruiting partners are sourced with the same advice as any other service' (a context-map reason) becomes a catalog policy, and of which kind. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The context-map row from Sourcing & purchasing advice to Vendor management advice carries 'vendors chosen'; the graph hands over 'vendors under consideration'. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which teams may ask for sourcing options advice and vendor security guidance: Business Support's own buying, the Technical Team and the Management Team appear as users of advice the domain map scopes to Product Teams. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | How a buying need that is a technical component reaches the Technical Team's build-or-buy decision. | ontologies/technical/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What follows when a vendor does not meet a security requirement, and which evidence from a vendor is acceptable (recorded gaps in bss:journey/vendor-security-check). | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor's evidence holds personal data, whether a vendor or a sourcing option can be one person, and whether advice and check results are recorded, where and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Stages 2 and 3 of bss:journey/recruiting-partner-engagement name no Product Team role; role question. | ontologies/management/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | The capability bss:capability/vendor-selection-guidance, used at stage 4 of this journey, was written in the run for pt:journey/outside-service-contracting (batch b7/1); its files and new error codes are in that run's notes, and its edges within this journey are listed here. | none (information for the main session) |
| `bss-procurement-vendors-1` | Existing error codes reused by the two new contracts need them added to 'Raised by' in errors.md: bss.undecided.delegated-limit-values, bss.undecided.team-budget-handover-to-sourcing, bss.undecided.build-or-buy-routing-of-buying-request, bss.undecided.advice-for-other-teams (sourcing-options-advice); bss.not-ready.vendor-security-requirements-not-approved, bss.not-found.no-vendor-security-requirement-published, bss.not-ready.vendor-evidence-not-provided, bss.undecided.vendor-evidence-acceptable, bss.undecided.vendor-non-conformance-handling, bss.undecided.vendor-security-requirements-handover-message, bss.undecided.advice-for-other-teams (vendor-security-requirements-guidance). | ontologies/business-support/knowledge-catalog/contracts/errors.md (main session) |
| `pt-finance-1` | The outside-buying limit has no value and what follows above it is not recorded. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What a 'small routine buy' is, and whether such an order may be placed with no person present (secondary mode of Product purchasing). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Who may confirm receipt, and when a person's confirmation is needed (a role question). | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | What is passed for payment when a delivery is partial or disputed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Budget lines are not defined, so 'matching of submitted purchases to the budget lines' cannot be specified. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Whether a team orders for itself under a contract with a vendor every product depends on. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | Whether 'Purchase for payment' (Management glossary, Procurement's fact) also names what a Product Team passes on; and 'supplier' versus 'vendor'. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | The two context maps word the row differently ('purchases for payment'; 'Purchases the team has made within its limits, for payment'). | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | No operation cancels or changes an order already placed; no source describes it. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
