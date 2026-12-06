---
id: mgmt:domain-model/review/lawsuit-defence
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Defending a lawsuit or claim against the corporation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/lawsuit-defence` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `mgmt-risk-compliance-1`, `mgmt-risk-compliance-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | When Disputes & claims has instructed outside counsel for a lawsuit, whose legal analysis does the case rest on: the third-party expert service's (through the Legal domain) or that counsel's? Does Legal then supply history and earlier advice only, and may the service's analysis go to counsel? | A specification's outcome (the scenario 'The legal analysis for a case is the third-party expert service's' and guarantee 2), and the stages of mgmt:journey/lawsuit-defence: whether dispute case support at stage 6 comes before or after outside-counsel instruction and what it carries. |
| `bss-legal-1` | What does dispute case support do at stage 2 of mgmt:journey/lawsuit-defence (intake and recording of the claim), before the case is recorded? The journey names the Regulatory advisor there and no source says what is supplied. | A journey's stages: whether the capability is used at stage 2 at all, and whether it requires or runs beside lawsuit and claim intake. |
| `mgmt-risk-compliance-1` | Who in the Management Team decides to settle or withdraw a dispute, and at what level is the board involved? What does the CEO do at stage 7? | The roles at stages 6 and 7 of mgmt:journey/lawsuit-defence, and the outcome of the settlement scenarios in mgmt:catalog/specification/dispute-settlement-and-resolution and defence-direction. |
| `mgmt-risk-compliance-1` | Is a settlement a contract that goes to Above-limit contract signature in Governance, and against which delegated limit for a matter of the corporation's own? | Stage 7 of mgmt:journey/lawsuit-defence (whether Above-limit contract signature is used, and an edge between it and Dispute settlement and resolution). |
| `mgmt-risk-compliance-1` | How much control does the insurer take over the defence, the choice of counsel and a settlement? | Stages 5 to 7 of mgmt:journey/lawsuit-defence and the outcome of the defence-direction, outside-counsel-instruction and settlement specifications. |
| `mgmt-risk-compliance-1` | Which capability pays a settlement or judgment (the journey names supplier payment as the nearest fit)? | Stage 8 of mgmt:journey/lawsuit-defence: a capability may be added, with an owner in Finance & Investor Relations. |
| `mgmt-risk-compliance-1` | How is a claim by an employee or former employee shared with Employment & separation? | The stages of mgmt:journey/lawsuit-defence (a stage or capability in Human Resources may be added). |
| `mgmt-risk-compliance-1` | Does intake wait for Business Support's first legal reading at stage 2, or run beside it? | The edge between lawsuit-and-claim-intake and dispute-case-support, and possibly stage 2 of mgmt:journey/lawsuit-defence (bss-legal-1 asks the same). |
| `mgmt-risk-compliance-2` | Does the insurer choose, approve or pay outside counsel for a claim it covers? | Who acts at stage 5 of mgmt:journey/lawsuit-defence and the outcome of the scenario 'Outside counsel is instructed for a recorded claim on the role holder's choice'. |
| `mgmt-risk-compliance-2` | Is the engagement of outside counsel always a corporate purchase placed in Procurement (so that Corporate purchasing is required at stage 5), or does Disputes & claims engage counsel directly? | Stage 5 of mgmt:journey/lawsuit-defence (whether Corporate purchasing is used and in which order) and the edge between the two capabilities. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | mgmt:subdomain/disputes-claims | bss:subdomain/regulatory-compliance-advisory | That a dispute or claim has been opened and what the case needs (the existing row runs into the Management Team only); and the outcome of the dispute back |
| `bss-legal-1` | pt:subdomain/sales-customer-contracts | bss:subdomain/contract-support | The signed customer contract a dispute concerns, for the contract history |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | external party: external legal counsel (instructed from Disputes & claims) | Case support passed directly to Disputes & claims' outside counsel (bss:journey/dispute-case-support stage 5 names 'Disputes & claims and its outside counsel'); the Management map connects that counsel to Disputes & claims only |
| `bss-legal-1` | bss:subdomain/contract-support | mgmt:subdomain/disputes-claims | Contract and negotiation history for the case; the row names Regulatory & compliance advisory only (inside the Legal domain the two share a model) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/disputes-claims | A lawsuit or claim served on the corporation through the registered agent or official mail |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/accounting-financial-reporting | A claim's exposure, the provisions and costs of a case, and a settlement or award, for the books |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | bss:subdomain/records-management-retention | A request for the records a case needs, and the records produced back (the rows carry legal hold requests only) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/employment-separation | A claim by an employee or former employee (journey 'Leads to') |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/payables | What the corporation must pay under a settlement or judgment |
| `mgmt-risk-compliance-1` | mgmt:subdomain/disputes-claims | mgmt:subdomain/governance | A settlement for signature, and the outcome of a dispute for board reporting |
| `mgmt-risk-compliance-1` | pt:subdomain/sales-customer-contracts | mgmt:subdomain/disputes-claims | A customer disagreement a Product Team refers as a dispute or claim |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/disputes-claims | A supplier failure that has become a claim |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | external party: insurance broker | Notifications and cover through a broker, which the graph's reason names and the context map does not list |
| `mgmt-risk-compliance-2` | mgmt:subdomain/disputes-claims | mgmt:subdomain/procurement | The engagement of outside counsel as a corporate purchase (graph relates_to; journey stage 5) |
| `mgmt-risk-compliance-2` | mgmt:subdomain/disputes-claims | mgmt:subdomain/payables | The review of counsel's bill, or its approval for payment (graph relates_to; journey stage 9) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Whether legal analysis, advice and history are protected from disclosure when they pass between an outside legal service (a person, AI or a combination), a Business Support role that is not a lawyer, Disputes & claims and its outside counsel; and what handling keeps the protection | US federal and the states involved (not listed; Delaware for the entity); then Canada (federal and provincial) | Rules of evidence and procedure and bar guidance (Cornell LII, American Bar Association); Canadian law-society or court sources (candidates for the allow-list) |
| `bss-legal-1` | The duty to preserve and to produce records once a lawsuit or claim is served or expected, and what it reaches | US federal and the states involved (not listed); then Canada | Federal and state rules of civil procedure (Cornell LII); Canadian federal and provincial rules of court |
| `bss-legal-1` | Who may give legal advice or analysis on a live dispute (a person who is not a lawyer, an AI service), and what that means for a third-party expert service | US states involved (not listed); then Canadian provinces | State bar and American Bar Association guidance; provincial law-society rules |
| `bss-legal-1` | Deadlines that bind a defence (time to answer a claim, limitation periods), which no specification here states | US federal and the states involved (not listed); then Canada | Rules of civil procedure and limitation statutes (Cornell LII); Canadian federal and provincial statutes |
| `mgmt-risk-compliance-1` | Service of process on a Delaware corporation and the time to answer a lawsuit or claim once served | US federal (Federal Rules of Civil Procedure), Delaware, and the states involved (not listed); then Canada (federal and provincial rules of court) | Rules of civil procedure and the Delaware Code (Cornell LII; Delaware government site, a candidate for the allow-list); Canadian rules of court |
| `mgmt-risk-compliance-1` | The duty to preserve records once litigation is served or reasonably expected, and what it reaches | US federal and the states involved (not listed); then Canada | Federal and state rules of civil procedure (Cornell LII); Canadian rules of court |
| `mgmt-risk-compliance-1` | Whether legal advice and the record of a case stay protected from disclosure when AI assists and when other subdomains supply material | US federal and the states involved (not listed); then Canada | Rules of evidence and bar guidance (Cornell LII; American Bar Association, a candidate for the allow-list); Canadian law-society sources |
| `mgmt-risk-compliance-1` | What the law says about notifying an insurer of a claim and the effect of late notice, and any insurance the corporation must carry | Delaware and the states involved (not listed); then Canadian provinces | State insurance law and regulator guidance (NAIC; state insurance departments, candidates for the allow-list) |
| `mgmt-risk-compliance-1` | What makes a settlement binding on a corporation, how a judgment is satisfied or appealed, and the deadlines that apply | US federal, Delaware and the states involved (not listed); then Canada | Rules of civil and appellate procedure (Cornell LII); Canadian rules of court |
| `mgmt-risk-compliance-2` | Rules on engaging a law firm for a corporation: conflicts of interest on the firm's side, where counsel may appear, and the engagement terms required | US states involved (not listed), Delaware for the entity, and federal courts; then Canadian provinces | State bar and American Bar Association rules (candidates for the allow-list); Cornell LII for court rules; provincial law-society rules |
| `mgmt-risk-compliance-2` | Whether what passes between the corporation, Business Support's Legal domain, AI tools and outside counsel in a briefing stays protected from disclosure | US federal and the states involved (not listed); then Canada | Rules of evidence and bar guidance (Cornell LII; American Bar Association, candidate); Canadian law-society sources |
| `mgmt-risk-compliance-2` | Whether an insurer's duty to defend lets it choose or approve counsel | States involved (not listed); then Canadian provinces | State insurance law and regulator guidance (NAIC; state insurance departments, candidates for the allow-list) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Legal analysis from two outside parties on one case. ontologies/business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md (the Legal domain's legal analysis comes from the third-party expert service) and ontologies/management/domain-models/context-map.md (External legal counsel gives 'advice and representation back' to Disputes & claims) do not say how the two relate on the same case. Not resolved. Its answer would change a specification's outcome and possibly a journey's stages (see for_steward). |
| `bss-legal-1` | Stage 5 of bss:journey/dispute-case-support hands over to 'Disputes & claims and its outside counsel', while the Management context map connects External legal counsel to Disputes & claims only (external parties connect through an anti-corruption layer). Not resolved; the contract hands over to Disputes & claims only. Its answer would change a journey's stage (bss:journey/dispute-case-support stage 5), not this journey's. |
| `mgmt-risk-compliance-1` | Edge between intake and case support: mgmt:catalog/contract/lawsuit-and-claim-intake reports 'lawsuit-and-claim-intake parallel_with bss:capability/dispute-case-support' at stage 2, while bss-legal-1 (ontologies/business-support/knowledge-catalog/contracts/dispute-case-support.md) reports 'dispute-case-support requires lawsuit-and-claim-intake'. Not resolved; its answer changes an edge and possibly stage 2 of mgmt:journey/lawsuit-defence (in for_steward). |
| `mgmt-risk-compliance-1` | Source of contract history for a case: the Management context map names the Business Support Team without a subdomain for 'Legal advice and case support on disputes and litigation'; the graph relates Contract support as the source of contract history; the journey names Dispute case support in Regulatory & compliance advisory. Changes no stage, owner or outcome; park in ontologies/management/domain-models/domain-map.md. |
| `mgmt-risk-compliance-1` | Legal analysis from two outside parties on one case: Business Support's third-party expert service (ontologies/business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md) and External legal counsel instructed by Disputes & claims (ontologies/management/domain-models/context-map.md). The defence-direction contract takes counsel's advice as the legal judgement; bss-legal-1 reports the same conflict. Its answer could change a specification's outcome (bss-legal-1's for_steward). |
| `mgmt-risk-compliance-1` | Who asks for the legal hold for a case: Disputes & claims at stage 3 of mgmt:journey/lawsuit-defence, or Business Support's Legal hold requester in bss:journey/dispute-case-support; both may under bss:catalog/policy/who-may-request-a-legal-hold. Changes no stage of this journey; park in ontologies/business-support/domain-models/domain-map.md. |
| `mgmt-risk-compliance-2` | Briefing material for counsel: the graph relates Outside counsel instruction to Business Support's Regulatory & compliance advisory for 'the legal background and earlier advice', while bss-legal-1 (ontologies/business-support/knowledge-catalog/capabilities/dispute-case-support.md) asks whether the third-party expert service's legal analysis may go to Disputes & claims' counsel and whose analysis the case rests on. This contract carries background and earlier advice only. Its answer could change a specification's outcome (bss-legal-1's for_steward); not resolved. |
| `mgmt-risk-compliance-2` | Stage 5 of bss:journey/dispute-case-support hands over to 'Disputes & claims and its outside counsel', while the Management context map connects External legal counsel to Disputes & claims only; this contract has Business Support's material reach counsel through Disputes & claims. Changes bss:journey/dispute-case-support stage 5 only, not this journey; park in ontologies/business-support/domain-models/domain-map.md. |

## Found while applying the notes

- edge clash (mgmt-risk-compliance-1): mgmt:capability/lawsuit-and-claim-intake parallel_with bss:capability/dispute-case-support, but the graph holds the reverse as requires, which gives the other order; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | No capability keeps a record of advice the Legal domain has given (journey gap); 'earlier advice' can only be what is found. Whether a capability for it is wanted, and where it sits. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Who asks for the legal hold for a case: Disputes & claims (mgmt:journey/lawsuit-defence stage 3) or the Legal hold requester (bss:journey/dispute-case-support stage 2); both may, and no source says which does or how a double request is avoided. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The row names 'legal advice' beside 'case support'; which Legal capability gives advice to Disputes & claims is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The Management context map names the Business Support Team, not a subdomain, as the source of the row; the Business Support map names Regulatory & compliance advisory, and contract history comes from Contract support. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | A case that identifies a person (employee, former employee, customer who is a person): which subdomain holds the fact, what may go to the outside service, and what Legal supplies beside Employment & separation. For review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether support continues until the dispute is resolved and whether the outcome comes back to Legal. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | Whether a Product Team's dispute with its own vendor, before any referral, is supported here or under contract obligation advice. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The new policy bss:catalog/policy/legal-supports-disputes-run-by-the-management-team states the Legal side of the decision; if the Management catalog states who runs disputes as its own rule, this entry should point to it. Needs agreement from mgmt-risk-compliance. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | What happens when the third-party expert service cannot deliver for a live case. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who asks for a legal hold to be released, and when; what a legal hold request must hold; which side writes the cross-domain contract for the 'Legal hold requests' row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a broker is an external party on the Management context map, how it is engaged (Procurement) and paid, and whether notifications go through it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who may bind insurance cover; placing and renewing cover and risk surveys have no scenarios yet. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | When an insurer must be notified and what follows a claim that is not covered or is declined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who may read a claim record, a case record and a dispute outcome, which can identify the other party; how privilege is kept with AI assistance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a threatened claim or an informal demand is taken in and given a hold. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Appeal of a judgment: in Defence direction or in Dispute settlement and resolution, and who decides. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The limits within which AI weighs settlement options (the secondary mode of Dispute settlement and resolution). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether Defence direction always works through outside counsel (mgmt:journey/escalated-chargeback uses it without Outside counsel instruction), and whether it also directs claims the corporation pursues. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether insurance is one capability or several (placing cover, claims, risk surveys); workers' compensation is state-specific and no capability names it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | bss-legal-1 wrote bss:catalog/policy/legal-supports-disputes-run-by-the-management-team; mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims states the Management side. The two should point to each other. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-2` | Who signs the engagement with a firm, and against which delegated limit (the limits have no values). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-2` | What choosing a firm tests (expertise, places where it may act, conflicts of interest). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-2` | Who approves counsel's bill for payment and how it reaches Payables; whether counsel's invoice arrives on the Suppliers row to Payables or through Disputes & claims. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-2` | What follows when counsel cannot act, does not deliver or is replaced. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-2` | Who besides the Disputes and claims coordinator may read an engagement and its instructions. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
