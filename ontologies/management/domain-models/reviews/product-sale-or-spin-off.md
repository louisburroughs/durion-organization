---
id: mgmt:domain-model/review/product-sale-or-spin-off
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Selling or spinning off a product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-sale-or-spin-off` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Do contract drafting and contract negotiation support cover the transaction contracts of a product's sale or spin-off? Their descriptions name customer, partner and vendor contracts; a buyer is none of these, and the Management journey map already says (for financing documents) that contract drafting 'is framed for product contracts'. | Stage 3 of mgmt:journey/product-sale-or-spin-off (it would have no drafting or negotiation capability, or need a new one), and the specifications of contract-drafting and contract-negotiation-support, which hold no sale scenario until this is settled. |
| `bss-legal-1` | In a sale, are the notices, terminations and assignments of customer and vendor contracts prepared during negotiation (stage 3), before the transaction is approved and signed (stage 4), or only after? The Business Support journey starts them on the Management Team's decision. | The stage at which contract-ending-and-transfer-support is used in mgmt:journey/product-sale-or-spin-off, and precondition 1 and scenario 1 of its specification. |
| `bss-legal-1` | Are the IP assignments for a sale prepared before the transaction contracts (stage 2 before stage 3), when 'contracts decide who owns what' makes the contracts' IP clauses an input to the assignment? bss:journey/contract-ending-on-product-retirement-or-sale prepares both in one stage. | The order of stages 2 and 3 of mgmt:journey/product-sale-or-spin-off, and whether ip-assignment-preparation requires contract-drafting. |
| `bss-legal-1` | Is contract ending and transfer support (a proposal, not in the domain map) limited to a product's retirement, sale or spin-off, as described, or does it also serve a vendor exit, one customer's off-boarding and a contract's closure, as seven journeys use it? | The capability's description and specification outcome (precondition 1 requires a portfolio decision), and the stages of those seven journeys. |
| `bss-legal-1` | Does IP assignment preparation for a sale wait for a recorded decision to sell, or start on the strategic case? | Whether product-sale-and-spin-off is a requires or a precedes for ip-assignment-preparation, and the specification's sale scenario. |
| `mgmt-strategy-governance-1` | Does the sale or spin-off of a product need the board's approval before the transaction contracts are signed, and does board reporting come before signature in stage 4? | The stages of mgmt:journey/product-sale-or-spin-off (stage 4 would split and order), and the outcome of the above-limit contract signature specification (a scenario that nothing is signed before the board approves). |
| `mgmt-strategy-governance-1` | May the sale or spin-off of a product be announced before the transaction contracts are signed or the transaction is closed, and does the announcement rest on the decision, the signature or the closing? | The stage order of mgmt:journey/product-sale-or-spin-off (stage 7) and the outcome of the corporate communications specification. |
| `mgmt-strategy-governance-1` | How do Governance's check against the disclosure policy and Compliance's check against obligations combine into one decision at the disclosure gate, and who tells the submitter? | The outcome of the disclosure policy and corporate communications specifications (what 'has passed the disclosure gate' means); possibly the owner of the combined decision. |
| `mgmt-strategy-governance-1` | Is checking material against the disclosure policy part of the capability 'Disclosure policy' (which the graph describes only as defining the policy), or a capability of its own? | A capability's scope and possibly its owner; the journeys already use Disclosure policy for the check. |
| `mgmt-strategy-governance-1` | Does 'a contract that exceeds a team's delegated signature limit' also cover contracts the corporation itself makes (a company-level transaction, a settlement, a corporate purchase), which have no team limit? | The specification's first precondition and which journeys may use the capability. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/intellectual-property-support | The need for the IP assignments a sale or spin-off requires (the row 'IP assignments for approval' runs one way, out of Business Support) |
| `bss-legal-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/intellectual-property-support | The Management Team's decision on a prepared assignment (approved or declined) and the fact of its execution, so that the IP record can be updated |
| `bss-legal-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/contract-support | The request for the transaction contracts of a sale or spin-off and for support in negotiating them, with the deal facts |
| `bss-legal-1` | bss:subdomain/contract-support | mgmt:subdomain/product-portfolio-management | Draft transaction contracts and negotiation positions for a sale or spin-off (the Management rows with Contract support are 'contracts above delegated limits' to Governance and shared-vendor drafting to Procurement) |
| `bss-legal-1` | mgmt:subdomain/product-portfolio-management | bss:subdomain/contract-support | The portfolio decision to retire, sell or spin off a product, which starts the preparation of notices, terminations and assignments |
| `bss-legal-1` | pt:subdomain/sales-customer-contracts | bss:subdomain/contract-support | The list of signed customer contracts a portfolio decision affects (the row 'contract drafts for deals' names drafts only) |
| `bss-legal-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/contract-support | The list of the team's vendor contracts a portfolio decision affects; also requests for drafting and negotiation support for the team's own vendor contracts (no row at all between the two) |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/product-succession-continuity | The prepared notices, terminations and assignments for the Product Team to carry out |
| `bss-legal-1` | bss:subdomain/contract-support | pt:subdomain/sales-customer-contracts | Negotiation positions on customer contract terms (the row names drafts only) |
| `bss-legal-1` | bss:subdomain/contract-support | tech:team | Draft contracts and negotiation support for the Technical Team's journeys (build or buy, billing-service sourcing, shared-vendor reselection, research partnership); the Technical Team has no contract-drafting row with Business Support |
| `bss-legal-1` | external party: buyer or spin-off entity | bss:subdomain/contract-support | The counterparty's terms in a sale or spin-off; no context map names a buyer as an external party, and none names customers or vendors as external parties of Contract support |
| `bss-legal-1` | external party: third-party legal expert service | bss:subdomain/contract-support | Drafts, positions and prepared documents; the context map names 'External law firms' (specialist drafting, specialist advice) and it is not recorded whether the service is that party. Same for Intellectual property support |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance (above-limit contract signature) | bss:subdomain/contract-support and the Product Team that brought the contract | The signed contract, or the return with reasons. The context-map rows carry contracts in for signature; only the Product Team row is two-way, and the Business Support row is 'Into the Management Team' only. |
| `mgmt-strategy-governance-1` | the subdomain whose matter is communicated (Finance & Investor Relations, Human Resources, Risk & Compliance) | mgmt:subdomain/brand-corporate-communications | The matter to communicate in the corporation's name. Only 'Declared emergencies' from Enterprise risk has a row. |
| `mgmt-strategy-governance-1` | any subdomain that prepares material for an outside audience | mgmt:subdomain/governance (disclosure gate) | The material brought to the gate, and the outcome back. Only 'Disclosure policy' to Existing investor relations has a row. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | The outcome of Governance's half of the shared disclosure gate, and Compliance's half back. The context map names the shared gate in text but has no row between the two subdomains. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | The disclosure policy for pitches and due-diligence material (used by mgmt:journey/capital-raise); no row. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | What an assignment of intellectual property needs to be valid and effective (form, signature, recording with an office), for copyright, patents and trademarks. | US federal first; then Canada federal | Statute and regulator guidance (Cornell LII for the US Code; USPTO; US Copyright Office; WIPO Lex for Canada) |
| `bss-legal-1` | Whether a customer or vendor contract can be assigned to a buyer or spin-off without the other party's consent, and what notice ending a contract needs. | US states involved (not listed; Delaware for the entity); then the Canadian provinces involved | State statute or uniform law text (Cornell LII, UCC) and bar association guidance |
| `bss-legal-1` | Whether the sale or spin-off of a product (a sale of assets) needs board approval or a shareholder vote, and who may sign for the corporation. | Delaware (US), and the corporate documents | Delaware General Corporation Law text; the corporation's certificate and bylaws (not in the RAG) |
| `bss-legal-1` | Who may give legal advice or draft legal documents for another, and how advice passed on by a role that is not a lawyer is protected from disclosure. | US states involved (not listed); then Canada | State bar rules and American Bar Association model rules |
| `bss-legal-1` | What happens to customers' personal data held under a contract when the contract passes to a buyer or spin-off. | US federal and the states involved (not listed); then Canada federal; note the EU and UK if customers there are added | Regulator guidance (FTC; Canada's privacy regulator, a candidate for the allow-list) |
| `bss-legal-1` | Sanctions and export-control checks on a buyer of a product and its technology. | US federal | OFAC and BIS guidance |
| `mgmt-strategy-governance-1` | Who may sign for and bind a corporation, and whether an officer's authority to sign must rest on a board resolution or the bylaws | US, Delaware (the entity); Canada where a Canadian entity or counterparty is involved | Delaware General Corporation Law and the corporate documents (certificate, bylaws, board resolutions), which are not in the RAG |
| `mgmt-strategy-governance-1` | Whether the sale or spin-off of a product (a sale of assets or of a subsidiary) needs board approval or a shareholder vote | US, Delaware; Canada (federal and provincial corporate law) for comparison | Delaware General Corporation Law; the corporate documents and investor agreements |
| `mgmt-strategy-governance-1` | How a contract signature is validly given at a distance (electronic signatures) for a remote company | US federal and the states involved (not listed); Canada federal and provincial | statute or regulator guidance on electronic signatures |
| `mgmt-strategy-governance-1` | What a privately held company may or must disclose to investors, and limits on selective disclosure and on statements made while raising capital | US federal securities law and state securities law (states not listed); Canada provincial securities law | securities regulator rules and guidance (www.sec.gov; www.iosco.org is on the allow-list for principles only) |
| `mgmt-strategy-governance-1` | Rules on public statements by a company (deceptive statements, endorsements) that a corporate communication must respect | US federal and state; Canada federal | consumer-protection regulator guidance (candidate for the allow-list: www.ftc.gov; competition-bureau.canada.ca) |
| `mgmt-strategy-governance-1` | Whether employees or customers must be told of a product's sale within a set time, and what a buyer's confidentiality terms usually restrict | US federal and the states involved (not listed); Canada | regulator guidance; outside counsel's advice (not a RAG source) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | ontologies/management/knowledge-graph/graph.yaml (mgmt:journey/product-sale-or-spin-off: IP assignments in stage 2, contract ending in stage 3) and ontologies/business-support/knowledge-graph/graph.yaml (bss:journey/contract-ending-on-product-retirement-or-sale: both in stage 4) order IP assignment preparation and contract ending differently. Would change a journey's stages. |
| `bss-legal-1` | bss:journey/contract-request-to-signature drafts (stage 4) before negotiating (stage 5); pt:journey/lead-to-signed-contract negotiates (stage 3) before drafting (stage 4); mgmt:journey/product-sale-or-spin-off puts both in stage 3. Would change stages; no edge was reported between the two capabilities. |
| `bss-legal-1` | The Management journey map says, for financing documents, that bss:capability/contract-drafting 'is framed for product contracts', yet mgmt:journey/product-sale-or-spin-off uses it for transaction contracts in stage 3. Would change the journey's stages or the capability's description. |
| `bss-legal-1` | The description of bss:capability/contract-ending-and-transfer-support (a product's retirement, sale or spin-off) and its use by pt:journey/customer-off-boarding, pt:journey/contract-closure, pt:journey/team-vendor-exit, bss:journey/recruiting-partner-exit, bss:journey/vendor-renewal-or-exit-advice, mgmt:journey/corporate-vendor-lifecycle and mgmt:journey/supplier-exit, where no product ends. Would change a specification's outcome. |
| `bss-legal-1` | Where Durion's IP record is kept: the Business Support graph puts recording in Intellectual property support (bss:capability/ip-recording); mgmt:catalog/contract/ip-ownership-and-assignment-approval leaves the holder open (mgmt.undecided.ip-record-holder) and notes the two graphs disagree. Would change a capability's owner; already with the steward from the Management run. |
| `bss-legal-1` | Registrations: the Business Support domain map says 'assignments and registrations for Management Team approval'; the Management domain map and both context-map rows name assignments only. No effect on this journey; parked in the Management domain map by the earlier run. |
| `mgmt-strategy-governance-1` | Management context map lists 'Business Support Team, Governance: Contracts above delegated limits, for signature' as Into the Management Team only, while the journeys (mgmt:journey/above-limit-contract-signature outcome) return the contract signed or with reasons; the Product Team row is two-way. Would change: none of stages, owner or outcome; park in the Management domain map (a context-map direction to correct). |
| `mgmt-strategy-governance-1` | The graph describes mgmt:capability/disclosure-policy as defining the policy, while mgmt:journey/outbound-disclosure-check and other journeys use it as the check of material; Compliance's graph node calls the gate 'shared with Governance'. Would change: a capability's scope and possibly owner (see for_steward). |
| `mgmt-strategy-governance-1` | Existing investor relations is described as reporting 'under the disclosure policy' (domain map; a published constraint), while mgmt:journey/investor-reporting-cycle stage 4 adds a case-by-case clearance. Needs agreement from mgmt-finance-investor-relations. Would change: a specification's outcome on the investor-reporting side. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | The existing code bss.provider-unavailable.legal-expert-service-not-delivered is worded for an explanation ('no explanation is passed on'); it is now raised by four more contracts (ip-assignment-preparation, contract-drafting, contract-negotiation-support, contract-ending-and-transfer-support) and the three cross-domain contracts. Its meaning and raised_by need widening; it also answers the code recruiting-partner-engagement-support left for Legal to define. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Existing codes reused, to add to their raised_by: bss.undecided.delegated-limit-values (contract-ending-and-transfer-support); mgmt.not-permitted.ip-assignment-outside-management-team, mgmt.not-permitted.ip-licensing-out-of-scope and mgmt.undecided.ip-record-holder (ip-assignment-preparation); mgmt.not-ready.ip-assignment-not-prepared and mgmt.declined.ip-assignment-not-approved (the IP cross-domain contract); mgmt.withdrawn.product-sale-abandoned (contract-ending-and-transfer-support). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | A new policy was written, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, from the Contract support row and the 'Contract signature' scope decision. The Management agent is writing above-limit-contract-signature in the same run and may state the same rule from its side; the two should point to each other, not restate. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether the third-party expert service is the context map's 'External law firms' party, and which capability puts it in place (outside-counsel-engagement is in-house). Same open question as the legal-advice policy; now blocks events for four more capabilities. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The existing policy legal-advice-from-third-party-expert-service lists only legal-constraint-explanation in graph_nodes; the four capabilities written here also depend on it. Not edited (not this run's file to change). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What the Contract counsel's and the IP recorder's approval covers (fit with the facts and Durion's terms, or also legal soundness). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in drafts, assignments and lists of affected customer contracts: which subdomain holds it and what may go to the outside service. Every such fact is marked personal data in the tool designs, for review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Retention of drafts, positions, prepared assignments and prepared notices: the retention schedule sets no period. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Which subdomain holds the delegated signature authority within the limits, which role signs above them, and whether notices, terminations and assignments follow the same limits as new contracts. The limit has no value. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | A sale or spin-off is negotiated in confidence: who in Business Support may know of it and read its drafts and positions depends on Governance's disclosure policy, being written in the same run. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Not written as a cross-domain contract: 'vendor contracts' between Sourcing & purchasing advice and Contract support (both ways, a partnership; neither side alone owns what is exposed). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Contract drafting and contract negotiation support share stage 3 with contract ending; no edge among the three was reported because no source orders them. The tool designs name Sales & customer contracts as the requesting subdomain because it is the only one a context-map row carries. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What ends negotiation support and what is handed over then; whether Contract counsel or the outside service may deal with a counterparty directly (no anti-corruption layer is recorded for counterparties). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | How contract ending and transfer support relates to off-boarding-process-development when a product's retirement ends many subscriptions at once. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The validators were not run in this run (no shell); the YAML and the links were written to the templates and the finished examples and should be checked by the apply step. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The values of the delegated signature limits and how a contract is measured against one. bss.undecided.delegated-limit-values is reused; Governance sets the limits, so the main session may want the code owned in the Management vocabulary. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who on the list of signatories signs which contract, and who approves which kind of corporate communication (role questions). | ontologies/management/domain-models/domain-map.md (open question 7) |
| `mgmt-strategy-governance-1` | The content of the disclosure policy, who decides it, and which material must pass the gate (board pack, covenant report, contract or due-diligence material sent to a buyer, a Product Team's own customer messages, internal announcements). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No cross-domain contract was written for 'Business Support Team, Governance: Contracts above delegated limits, for signature' (Contract support owns what is exposed; bss-legal's side) or for the combined Product Teams and Governance row (limits out; contracts and escalated deadlocks in), which mixes three capabilities in one row. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | mgmt.not-ready.disclosure-gate-not-passed exists but is worded for a covenant report only; mgmt.not-ready.communication-not-cleared-at-disclosure-gate was added beside it. One general code may serve both. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Existing codes reused whose 'Raised by' should gain mgmt:catalog/contract/above-limit-contract-signature: bss.undecided.delegated-limit-values, mgmt.undecided.transaction-signatory-not-named. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where a contract signed above a limit is registered when it is not a Product Team's customer contract (journey gap), and whether a contract holds personal data. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The mode rule puts an approval block on every command of an AI-led capability, including the draft review and the release; the Technical Team's method may want propose operations exempt. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Outside audiences (the public, the press) are not named as external parties under Brand & corporate communications in the Management context map; a buyer is not named either. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Three policies were written from the domain and context maps (contracts above delegated limits; the disclosure gate; communications in the corporation's name). The disclosure-gate policy touches Compliance and Finance & Investor Relations and needs agreement from mgmt-risk-compliance and mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
