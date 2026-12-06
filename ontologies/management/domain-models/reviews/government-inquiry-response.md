---
id: mgmt:domain-model/review/government-inquiry-response
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Responding to a government inquiry or audit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/government-inquiry-response` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-finance-investor-relations-1`, `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | For a government inquiry, do records held by the subdomain that knows the subject (for example Tax & statutory filings, Payroll & benefits, Employment) go to Compliance directly, as the decision and the Management context-map rows say, with Records production supplying only what is held in Records management & retention and its restricted repositories; or does Records production gather from every holder? | The specification's outcome (what a hand-over covers and what 'not found' means) and whether stage 3 needs a collection step from other holders |
| `bss-data-management-security-1` | Must a review for personal data by the Privacy officer come before every hand-over of records to Compliance? The capability's own journey has the stage and this journey's stage 3 names the Privacy officer, but no rule makes it a condition. | The specification's outcome (a further precondition and scenario for the hand-over) and possibly a capability at stage 3 of mgmt:journey/government-inquiry-response (Data protection impact checks is not used there) |
| `mgmt-finance-investor-relations-1` | Once a tax authority has raised an assessment, enquiry or audit, does anything pass directly between the tax authority and Tax & statutory filings? The context map's external-party row (Tax authorities, 'Filings, assessments', two-way) and the decision that Compliance is the single point of contact read differently; the files follow the decision. | The specification's outcome (scenarios 3 and 4 say nothing is answered from Tax & statutory filings) and stage 1 of mgmt:journey/tax-assessment-or-audit; possibly the context-map row. |
| `mgmt-finance-investor-relations-1` | Where is the line between a routine exchange with a tax authority (for example a question on a filed return) and an assessment, enquiry or audit that Compliance leads? | Which capability owns the exchange (Tax & statutory filings' filing capabilities or Compliance's government inquiry response) and when this capability starts. |
| `mgmt-risk-compliance-1` | Is outside counsel for a government inquiry instructed from Compliance or from Disputes & claims? | Stage 4 of mgmt:journey/government-inquiry-response (it would add Outside counsel instruction or a Compliance capability) and possibly that capability's owner. |
| `mgmt-risk-compliance-1` | Who agrees a penalty or settlement with a government agency, and is the board involved? | Stage 6 of the journey (a capability is missing) and the outcome of the closing scenario of Government inquiry response. |
| `mgmt-risk-compliance-1` | Does Regulator relationship management only keep a record, or does it also deliver notices to regulators (it is used in 'Delivery' stages of emergency communications and breach notification)? | The specification's outcome for Regulator relationship management (scenario 'The history conducts no dealing') and the stages of those two journeys. |
| `mgmt-risk-compliance-1` | Which capability releases a legal hold when an inquiry closes, and who asks for it? | Stage 7 of the journey, which names the release and has no capability for it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | mgmt:subdomain/compliance | bss:subdomain/records-management-retention | The production request for a government inquiry or audit |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | mgmt:subdomain/compliance | The records handed over for the inquiry, and the record of what was handed over where the requester may read it |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | open (any team or subdomain that holds records the inquiry calls for) | The request to a holder for records it holds, and the records back (gap in bss:journey/records-production stage 4) |
| `bss-data-management-security-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/records-management-retention | Advice on what must and need not be handed over (graph edge; the only row between the two carries legal hold requests) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/tax-statutory-filings | That a government inquiry or audit on a tax matter is open, and which facts and records the response needs. The two rows between the subdomains run from Tax & statutory filings to Compliance only. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/tax-statutory-filings | mgmt:subdomain/compliance | A notice of an assessment, enquiry or audit that reached Tax & statutory filings from a tax authority (journey mgmt:journey/tax-assessment-or-audit, stage 1). The existing rows carry facts and records and the need for a hold, not the notice. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/compliance | mgmt:subdomain/tax-statutory-filings | That the legal hold was requested, placed or lifted; and, the other way, the wish to have the hold lifted when the tax matter ends. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | An official notice that opens an inquiry or audit, received through the registered agent or official mail |
| `mgmt-risk-compliance-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/compliance | Facts and records for a government inquiry on an employment subject |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | Corporate records for a government inquiry |
| `mgmt-risk-compliance-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/compliance | Facts and records for a privacy inquiry |
| `mgmt-risk-compliance-1` | bss:subdomain/records-management-retention | mgmt:subdomain/compliance | The records Records production hands over for an inquiry |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/accounting-financial-reporting | The outcome of an inquiry that creates a liability, for a provision |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/governance | The outcome of an inquiry, for board reporting |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/disputes-claims | An inquiry that has turned into litigation (same domain; listed because no rule says when) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/tax-statutory-filings | mgmt:subdomain/compliance | Its dealings with tax authorities, for the regulator history |
| `mgmt-risk-compliance-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/compliance | Notices delivered to a data protection authority, for the regulator history |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | What a government agency may demand in an inquiry or audit, the time allowed to produce records, the form of production, and what may lawfully be withheld (privilege, confidentiality) | US federal and the states involved (not listed); Canada federal and provincial | statute or regulation of the agencies concerned, and regulator guidance |
| `bss-data-management-security-1` | Whether and when personal data may be disclosed to a government agency without the person's consent or notice, and any duty to tell the person | US federal and the states involved (not listed); Canada (PIPEDA and provincial law) | privacy statute and regulator guidance (state privacy regulators; Office of the Privacy Commissioner of Canada) |
| `bss-data-management-security-1` | What must be recorded about a disclosure of records to a government agency, and how long that record must be kept | US federal and the states involved; Canada | statute, regulation or a records-management standard |
| `bss-data-management-security-1` | What follows a failure to produce records an agency demands, or their loss after the duty to preserve arose | US federal and the states involved; Canada | statute, court rules or regulator guidance |
| `mgmt-finance-investor-relations-1` | What a federal tax authority may ask for in an examination, the time limits for answering, and the corporation's rights during it | US federal | Internal Revenue Service publications and the Internal Revenue Manual |
| `mgmt-finance-investor-relations-1` | State tax audits and assessments (income, franchise, sales and use, payroll taxes): procedures and time limits | Delaware for the entity and the US states involved (not listed) | State revenue department guidance |
| `mgmt-finance-investor-relations-1` | How long tax records must be kept and the duty to preserve records once an assessment, enquiry or audit is open | US federal and the states involved; Canada | Internal Revenue Service and Canada Revenue Agency guidance on books and records |
| `mgmt-finance-investor-relations-1` | Audits, reassessments and objections by the tax authority | Canada (federal; provinces involved) | Canada Revenue Agency guidance |
| `mgmt-finance-investor-relations-1` | Whether personal data in records may be supplied to a tax authority, and under which safeguards | US federal and states involved; Canada | Privacy regulator guidance; Business Support's privacy policy (not in the RAG) |
| `mgmt-risk-compliance-1` | What the law requires of a response to a government agency's inquiry, subpoena or audit request: deadlines, who may respond, and the consequences of not answering. | US federal and each US state involved (states not listed); Canada federal and provincial | statute or regulation of the agency concerned; regulator guidance |
| `mgmt-risk-compliance-1` | When a duty to preserve records arises once an inquiry or audit is opened or anticipated, and what it covers. | US federal and state; Canada federal and provincial | statute, court rules, regulator guidance |
| `mgmt-risk-compliance-1` | Whether communications with counsel during an inquiry are privileged and how privilege is kept when facts are gathered across subdomains and with AI assistance. | US federal and state; Canada | rules of evidence, case law summaries, bar guidance |
| `mgmt-risk-compliance-1` | Whether a data protection authority must be answered by a named privacy contact rather than a general compliance contact. | US states with privacy laws (not listed); Canada (PIPEDA and provincial) | regulator guidance |
| `mgmt-risk-compliance-1` | What may lawfully be kept about an official's contact details in a record of dealings. | US states involved; Canada | privacy regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | The Management domain map decision ('The subdomain that knows the subject supplies the facts and records') and its context-map rows (Tax & statutory filings and Payroll & benefits to Compliance, 'Facts and records for a government inquiry') route records to Compliance directly, while the journey mgmt:journey/government-inquiry-response uses bss:capability/records-production at the same stage and the graph makes Records management & retention the finder of records 'from the retained records and restricted repositories'. Not a contradiction in terms, but the two routes are not delimited. Files: ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml. Would change a specification's outcome; listed in for_steward. |
| `bss-data-management-security-1` | Order of legal advice: bss:journey/records-production places advice on what must be produced before the search (stage 2); mgmt:journey/government-inquiry-response places legal advice after the gathering (stage 4). Files: both teams' graph.yaml and journey-map.md. Would change the order of a journey's stages only if the advice is a condition of the hand-over; parked in the Management domain map. |
| `mgmt-finance-investor-relations-1` | Inside the Management maps, not between teams: context-map.md section 3 connects Tax authorities to Tax & statutory filings two-way ('Filings, assessments'), while domain-map.md, Decisions from review, makes Compliance the single point of contact for every government inquiry or audit. Reported, not resolved; the files follow the decision. |
| `mgmt-risk-compliance-1` | Privacy inquiries: the Management domain map decides that Compliance always leads any government inquiry or audit as the single point of contact; Business Support's context map connects 'Data protection authorities' to Privacy & data protection with 'notifications, inquiries' (two-way). Files: ontologies/management/domain-models/domain-map.md (Decisions from review) and ontologies/business-support/domain-models/context-map.md (External parties). Its answer would change a capability's owner for a privacy inquiry and stage 6 of the Business Support breach-notification journey. Needs agreement from bss-data-management-security. |
| `mgmt-risk-compliance-1` | Tax inquiries: the context map connects 'Tax authorities' to Tax & statutory filings ('Filings, assessments'), and mgmt:journey/tax-assessment-or-audit starts with a hand-over to Compliance as single point of contact. Whether a routine assessment is an 'inquiry or audit' is not stated. Its answer would change the stages of mgmt:journey/tax-assessment-or-audit. Needs agreement from mgmt-finance-investor-relations. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | No context-map row carries a production request into Records management & retention or the records out to Compliance, Disputes & claims or Governance; a row is needed in both teams' maps before a cross-domain contract can be written. | ontologies/business-support/domain-models/domain-map.md (needs agreement from mgmt-risk-compliance) |
| `bss-data-management-security-1` | Who may make a production request is not decided (the journey trigger names Compliance, Disputes & claims and Governance as candidates); unlike legal holds, no Decisions from review row lists the requesters. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether advice from Regulatory & compliance advisory comes before a hand-over (the capability's own journey) or after the gathering (stage 4 of the inquiry journey). | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether more than the Records manager's approval is needed for a hand-over, and what happens when the Records manager and Compliance disagree. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What a production request and the record of a hand-over contain, who may read the record and how long it is kept; no retention period is written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | 'Retained records' and 'company record' are not defined. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How time-limited access for a production is asked for, how long it lasts and how it is removed; the inquiry journey names neither Access provisioning nor Access revocation at stage 3. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether a person whose personal data is in records handed over is told. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The decision 'Compliance always leads and is the single point of contact' had no catalog policy when this run wrote; the entry and contract cite the Decisions from review row. If mgmt-risk-compliance writes the policy in this batch, the entry's 'Rules it depends on' should link it. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | Stage 7 gap 'No capability names the release of a legal hold': Legal hold handling covers lifting a hold; nothing ties the end of production to the request to lift. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | The entry, specification, contract and tool design cover the government inquiry journey only; production for a dispute, an independent audit, a breach notification and the Product Team journeys is not written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Role question: the tool design lists the Records manager as caller of both the proposing and the approving operation; whether a different role prepares the hand-over is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether a contested tax assessment becomes a matter for Disputes & claims (gap in mgmt:journey/tax-assessment-or-audit, stage 5). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an outside tax adviser takes part in an assessment and who instructs it; the use of an outside tax preparer is not decided for filings either. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the need for a legal hold must state, and who asks for the hold to be lifted when the tax matter ends (no capability names the release). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether more than the Financial controller's approval is needed before facts and records go to Compliance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which security, privacy and retention requirements bind the facts and records supplied; the personal-data flags are precautionary and unreviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The decision 'Compliance always leads every government inquiry' has no policy entry in the Management catalog; it is Risk & Compliance's to write. This run cites the decision row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The cross-domain contracts name mgmt:catalog/contract/government-inquiry-response as the receiving capability contract; it was being written by mgmt-risk-compliance in the same run and was not read. Its wording of the receipt of facts and records and of the hold request should be checked against these two contracts. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The tool design has no operation for passing on a notice that reached Tax & statutory filings, because no context-map row carries it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The line between a routine inspection or notice and an inquiry or audit is not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether facts and records about a named employee may reach Compliance for an inquiry, given that Human Resources sends Risk & Compliance aggregates only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Which side writes the cross-domain contract for the rows 'Legal hold requests' (Compliance and Disputes & claims to Records management & retention): the requester or the holder of the hold. None was written; Business Support's legal-hold-handling contract leaves the same point open. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Regulator relationship management has basis 'proposal': whether it stands as a capability or is part of the two capabilities that have the dealings. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What closes an inquiry and what its record holds; who may read it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | How an outside auditor's audit (arranged in Governance) relates to 'inquiry or audit' in the decision that Compliance always leads. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | A new policy entry was written from the recorded decision: mgmt:catalog/policy/compliance-leads-every-government-inquiry (application-policy, draft). The catalog index needs regenerating. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
