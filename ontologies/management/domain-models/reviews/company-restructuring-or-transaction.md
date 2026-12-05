---
id: mgmt:domain-model/review/company-restructuring-or-transaction
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Company-level restructuring, merger, acquisition or exit

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/company-restructuring-or-transaction` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-strategy-governance-1`, `mgmt-strategy-governance-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Does Due diligence support (described for 'prospective investors', in New investor relations) cover the other party's diligence on Durion in a company-level merger, acquisition or exit, or is that a different capability led from Strategy? | Stage 3 of mgmt:journey/company-restructuring-or-transaction (which capability it uses, and so the capability's owner there), and the outcome of the due diligence specification, which now has no scenario for a counterparty. |
| `mgmt-finance-investor-relations-1` | Which company-level transactions need a shareholder or investor vote, who establishes that for a given transaction, and what is reported to investors about a transaction beyond the vote's outcome? (Delaware law and the corporate documents are not in the RAG.) | Whether stage 5 of the journey occurs and what Investor reporting does in it; the outcome of the shareholder-vote and investor-reporting specifications (no scenario states how a count decides or what a transaction report holds). |
| `mgmt-finance-investor-relations-1` | Who certifies the outcome of a shareholder or investor vote: the Investor relations officer (the capability's accountable role) or the Corporate secretary, who keeps the corporate records and takes part in the notice? | The approver in the shareholder-vote specification and tool design, and possibly where certification sits (Existing investor relations or Governance). |
| `mgmt-strategy-governance-1` | Does the receipt and routing of official mail (including a lawsuit served on the corporation) wait for the Corporate secretary's approval, or does it follow rules with no approval (the graph's secondary mode, deterministic)? | The specification's outcome for official mail (scenario 5) and the approval on record-official-mail-item |
| `mgmt-strategy-governance-1` | What do the corporate records keep about a matter concerning a person (for example a complaint about a C-level executive): only that a decision was made, or nothing? | A specification outcome (no scenario written); mgmt:journey/management-member-complaint stage 6 |
| `mgmt-strategy-governance-1` | Where is the shareholder register kept: in Governance with the corporate records, or in Existing investor relations? | A capability's owner (a new or widened capability); mgmt:journey/capital-raise stage 8 |
| `mgmt-strategy-governance-1` | The plan file lists four capabilities for this run (above-limit-contract-signature, corporate-communications, corporate-records-keeping, disclosure-policy); this run's block lists only corporate-records-keeping. Only that one was written. Are the other three covered by another run? | Whether journey stages 7 and 8 have their capabilities written |
| `mgmt-strategy-governance-2` | When a person with signing authority leaves, is the authority removed from the register at once on the signal (by rule), or only once an authorized person has approved the change? | The specification's outcome for 'The list is kept current when a person with signing authority leaves' (when the removal takes effect), and whether the removal is a deterministic operation or an approved one in the tool design. |
| `mgmt-strategy-governance-2` | Does a change to the list of who may sign or to the bank mandate need a board resolution, the CEO's approval, or neither (and who approves a change that concerns the CEO)? | The stages of mgmt:journey/signing-authority-change (a board stage, with Board reporting and Corporate records keeping) and the approver in the signing authority register's specification and tool design. |
| `mgmt-strategy-governance-2` | Is the approval of the internal capability assessment the CEO's own decision, or the Management Team's consensus decision? | The outcome of the first two scenarios of the internal capability assessment specification, and whether Consensus decision-making joins stage 1 of the restructuring journey and stage 3 of the strategy cycle. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | The disclosure policy and the clearance of information for release to a prospective investor (the context map carries the disclosure policy to Existing investor relations only). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | Corporate records asked for in due diligence (mgmt:journey/capital-raise, stage 4, uses Corporate records keeping). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/strategy | mgmt:subdomain/new-investor-relations | The request to support the other party's diligence in a company-level transaction (mgmt:journey/company-restructuring-or-transaction, stage 3). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/strategy | mgmt:subdomain/existing-investor-relations | A company-level transaction that needs a shareholder vote or is to be reported to investors (stage 5; also the matter needing a vote from Governance's Board reporting in mgmt:journey/shareholder-vote, stage 1). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/governance | The certified outcome of a shareholder or investor vote, for the corporate records (the only row from Existing investor relations to Governance carries the investors' board nominations). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/strategy | The certified outcome of a vote on a company-level transaction, for the transaction's lead (the only row to Strategy carries investor feedback). |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/governance | An investor report, voting materials or a due diligence answer on its way through the disclosure gate in Governance and Compliance, and the clearance back (the map states the gate as a rule, not as rows). |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | Official notices that create obligations or open an inquiry (graph edge only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/disputes-claims | Lawsuits and claims served on the corporation (graph edge only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/tax-statutory-filings | The corporate records used in statutory filings (graph edge only) |
| `mgmt-strategy-governance-1` | bss:subdomain/records-management-retention | mgmt:subdomain/governance | The retention rules and legal holds, carried out in Governance on the corporate records (graph edge only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | Corporate records shown in due diligence by prospective investors (mgmt:journey/capital-raise stage 4; journey only) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/existing-investor-relations | mgmt:subdomain/governance | The outcome of a shareholder vote, for the corporate records (mgmt:journey/shareholder-vote stage 4; journey only) |
| `mgmt-strategy-governance-2` | mgmt:subdomain/accounting-financial-reporting | mgmt:subdomain/strategy | The corporation's financial position, as a source of the internal capability assessment (graph edge 'source of the financial position') |
| `mgmt-strategy-governance-2` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/strategy | The enterprise risk picture, as a source of the internal capability assessment (graph edge; the only existing row from Enterprise risk into the domain is 'Risk appetite reporting' to Governance) |
| `mgmt-strategy-governance-2` | mgmt:subdomain/employment-separation | mgmt:subdomain/governance | The signal that a person with signing authority joins, changes role or leaves (graph edge 'signal when a person with authority leaves'; the candidate journey mgmt:journey/signing-authority-change also names Workplace technology & support's joiner and leaver setup as a source) |
| `mgmt-strategy-governance-2` | mgmt:subdomain/governance | bss:subdomain/contract-support | The check of who may sign when a contract is prepared (graph edge; bss:journey/contract-request-to-signature stage 6). Existing rows carry the delegated limits out and contracts above the limits in, not this check |
| `mgmt-strategy-governance-2` | mgmt:subdomain/governance | mgmt:subdomain/strategy | Not a missing row (same domain, shared kernel): the check of who may sign a company-level transaction passes with no agreed message; noted only |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which company-level transactions (merger, sale of substantially all assets, dissolution, charter amendment) need a stockholder vote, with what notice, record date, quorum and majority, and when consent in writing may replace a meeting. | Delaware (US), for the entity | State corporation statute; the Delaware Code's site is not on the research allow-list (candidate to add) |
| `mgmt-finance-investor-relations-1` | What the charter, bylaws and investor agreements of Durion Support Services require for investor consents, class votes and information rights (report content and dates). | Delaware (US); the corporate documents | Corporate documents (not yet in the RAG) |
| `mgmt-finance-investor-relations-1` | What stockholders of a Delaware corporation are entitled to be told or to inspect, and where and how the stock ledger must be kept. | Delaware (US) | State corporation statute (allow-list candidate, as above) |
| `mgmt-finance-investor-relations-1` | What federal securities law requires of information given to prospective investors and counterparties in due diligence for a private offering or a transaction, and of materials sent to holders for a vote. | US federal; the states involved (not listed) for state securities law | Regulator (www.sec.gov; www.investor.gov) |
| `mgmt-finance-investor-relations-1` | Where Canada differs: shareholder approval of fundamental changes, shareholder information rights, and securities rules on offerings to Canadian investors. | Canada federal and the provinces involved (not listed) | Government of Canada (www.canada.ca); provincial securities regulators are not on the allow-list (candidates to add) |
| `mgmt-finance-investor-relations-1` | Whether personal data about employees, customers or shareholders may be given to a prospective investor or counterparty in due diligence, and under which safeguards. | US federal and the states involved (not listed); Canada federal | Privacy regulator guidance; for Business Support's Data Management & Security to gather |
| `mgmt-strategy-governance-1` | What records a corporation must keep (minutes, resolutions, registers of directors and officers, a stock ledger), in what form, where, and who may inspect them | US, Delaware (the entity) | Delaware General Corporation Law (Delaware Code, Title 8) and Delaware Division of Corporations guidance; host not on the research allow-list, candidate for it |
| `mgmt-strategy-governance-1` | The duty to have a registered agent, what the agent must receive, and how a change of agent is made and recorded | US, Delaware; and each US state where Durion registers to do business (states not listed) | Delaware Code, Title 8; state secretaries of state |
| `mgmt-strategy-governance-1` | Which company-level transactions (merger, sale of substantially all assets, dissolution) need a board resolution and a shareholder vote, and what must be recorded | US, Delaware | Delaware General Corporation Law; Durion's certificate of incorporation and bylaws (not in the RAG) |
| `mgmt-strategy-governance-1` | How long corporate records must be kept | US federal and Delaware; Canada if Durion registers there | Statute and regulator guidance; Records management & retention's schedule (no period written) |
| `mgmt-strategy-governance-1` | Corporate record and agent-for-service duties if Durion registers to carry on business in Canada | Canada (federal and the province involved, not listed) | Provincial extra-provincial registration statutes and registrar guidance |
| `mgmt-strategy-governance-2` | Who may bind a corporation and by what act a person is given or loses that authority (officers' authority, board resolutions, what the certificate of incorporation and bylaws may say), and whether a change of signatories must be resolved by the board. | US, Delaware (the entity) | Delaware General Corporation Law and the Delaware Division of Corporations; Durion's own corporate documents (not yet in the RAG) |
| `mgmt-strategy-governance-2` | What a bank must or does require to accept or change the persons authorized on a company's accounts (identification of signers and controlling persons, resolutions). | US federal, plus the state where the bank account is held (not listed) | Federal banking and financial-crime regulators' rules and guidance |
| `mgmt-strategy-governance-2` | Where Canada differs on who may bind a corporation doing business there and on what a Canadian bank requires for account signers, should Durion hold accounts or contract in Canada. | Canada federal and the provinces involved (not listed) | Federal corporate and financial regulators; provincial corporate registries |
| `mgmt-strategy-governance-2` | Whether signing a tax return, a regulatory filing or an insurance binding for the corporation is limited by law to particular officers (the other journeys that use the register record this as a gap). | US federal and the states involved; then Canada | Tax authority and regulator instructions for each filing |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | The journey mgmt:journey/company-restructuring-or-transaction uses mgmt:capability/due-diligence-support at stage 3 for a transaction, while the graph describes that capability as answering 'prospective investors' and places it in New investor relations; the journey's own gap says no capability covers diligence by Durion on a target. Files: ontologies/management/domain-models/journey-map.md and ontologies/management/knowledge-graph/graph.yaml. Its answer would change the journey's stage 3 (see for_steward). |
| `mgmt-finance-investor-relations-1` | Which subdomain gives investor reporting the use of capital: the Management context map's row runs from Capital planning; the graph edge and the Financial controller's role edge name Accounting & financial reporting (funding envelope accounting). Both are inside Finance & Investor Relations. Changes none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/management/domain-models/domain-map.md. |
| `mgmt-finance-investor-relations-1` | The Management context map carries the disclosure policy from Governance to Existing investor relations only, while the journeys mgmt:journey/capital-raise (stage 3) and mgmt:journey/outbound-disclosure-check apply it to New investor relations' material as well. Touches mgmt-strategy-governance (needs agreement from that agent). Changes none of the three; park in ontologies/management/domain-models/domain-map.md. |
| `mgmt-strategy-governance-1` | None with another team's map. Within the Management Team: the journey map gives the Brand and communications steward as the role for Corporate records keeping in mgmt:journey/emergency-communications stage 6, while the graph's owned_by role is the Corporate secretary. Changes none of this journey's stages; park in the Management domain map. |
| `mgmt-strategy-governance-2` | No contradiction between teams' maps was met. Near-conflict to watch: the Business Support graph and journey (bss:journey/contract-request-to-signature, stage 6) use mgmt:capability/signing-authority-register for the check 'against the delegated signature limits', while the Management maps describe the register as the list of who may bind the company and put the limits in a separate capability (mgmt:capability/delegated-limit-setting, published by Business Support). Whether delegated signatories and their limits are in this register is not stated in either team's map; it changes no stage or owner now. Park in ontologies/management/domain-models/domain-map.md and ontologies/business-support/domain-models/domain-map.md. |
| `mgmt-strategy-governance-2` | Same-batch overlap, not a conflict: run mgmt-strategy-governance-1 writes above-limit-contract-signature and corporate-records-keeping; this run reports the edge 'above-limit-contract-signature requires signing-authority-register' and links neither file, so wording of that edge may differ between the two runs' notes. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Where the share register (who holds shares and may vote) is kept; Governance keeps directors and officers but the share register is not named (gap in mgmt:journey/capital-raise, stage 8). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How anything leaving through Finance & Investor Relations reaches the disclosure gate in Governance and Compliance, and what the gate tests; the same gap already recorded for the board pack and the covenant report. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | mgmt.not-ready.disclosure-gate-not-passed is defined in errors.md for a covenant report only; the three contracts of this run reuse it for a due diligence answer, an investor report and voting materials, so its meaning and 'Raised by' cell need widening. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The glossary terms 'Disclosure policy', 'Cleared for release' and 'Portfolio progress' belong to Strategy & Governance (and the gate partly to Risk & Compliance); the definitions offered here need agreement from mgmt-strategy-governance and mgmt-risk-compliance, and may duplicate terms that agent's run proposes for the same journey. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an undertaking of confidence must be in place before a due diligence release, who signs it, and whether what was released is kept in the investor record. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an investor report, a recorded vote outcome or a due diligence answer may contain personal data (how a named investor voted; employee data); for Business Support's Data Management & Security and Human Resources to say. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The mode rule puts an approval block on the propose and issue steps as well as on the approval itself in all three tool designs; whether one human approval suffices is for the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Shareholder vote administration has seven operations, more than the usual five, because the materials and the outcome each need their own approval. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Only mgmt:journey/company-restructuring-or-transaction was examined in full; the home journeys (capital-raise, investor-reporting-cycle, shareholder-vote) and board-membership-change may add inputs, outputs and scenarios. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | No policy was written for 'only information approved under the disclosure policy leaves the company': the rule is on the context map and belongs to Governance; the three entries cite the map. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The decision 'Governance keeps the corporation's own records' has no policy entry; none was written here so as not to collide with the run writing the signing authority register, which rests on the same Decisions row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No context-map rows for official notices to Compliance, lawsuits and claims to Disputes & claims, corporate records to Tax & statutory filings, or retention rules and legal holds from Records management & retention to Governance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No capability tracks the acknowledgement of a routed item; no anti-corruption layer is named for a registered agent held by an outside provider. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Who may read the corporate records, and what a prospective investor is shown. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Retention, disposal, correction and legal hold of a corporate record have no operation: no period or procedure is recorded. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether an officer of the corporation must hold the Corporate secretary role (a role question). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | mgmt:journey/emergency-communications stage 6 names the Brand and communications steward beside Corporate records keeping; whether a post-emergency review record is a corporate record is not stated. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What is kept when the board declines a matter or a transaction is abandoned. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | What an internal capability assessment must cover, where 'operations' and non-technical 'competencies' come from, and whether it covers the Business Support and Technical Teams. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | Whether one standing assessment serves the strategy cycle and each transaction, and who may read an assessment made for a transaction in negotiation (depends on the disclosure policy, not yet recorded). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | The capability Internal capability assessment is basis: proposal; no domain map names it. Whether it is kept, or folded into Strategic theme setting or Company benchmarking, is for the steward when Strategy's capabilities are agreed. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | Who is on the list of who may sign, for which kinds of matter and amounts; whether Business Support's delegated contract signatories are on it; depends on the delegated signature limits, which are not yet defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | Four codes now say 'nobody is named to sign': mgmt.undecided.signing-authority-not-named (employment agreement), mgmt.undecided.ip-assignment-signatory, mgmt.undecided.transaction-signatory-not-named and the new general mgmt.undecided.signing-authority-not-defined. Whether the three specific ones fold into the general one is for a consolidation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | What 'the bank mandate' holds and how it differs from the list of signatories; who tells the bank of a change; whether Governance hears back that the bank has put a change into effect; whether Payables and Payroll & benefits get the authority from Capital planning or check it with Governance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | The register names people: it is personal data held in Governance, outside Human Resources. Which retention rule covers past entries, and how 'personal data stays inside this domain' (Human Resources) fits the leaver signal reaching Governance. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | Whether the anti-corruption layer in Finance (context map, section 2, worded for the investment case) applies to the link Governance to Capital planning. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | The tool template cannot express an update made by rule with nobody calling it; the register's proposals are designed as unattended commands of the Corporate secretary's role. For the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-strategy-governance-2` | Roles of other candidate journeys that check signing authority (Financial controller for tax returns, Compliance officer for regulatory filings, Enterprise risk officer for insurance binding) are not listed as callers of the check until those capabilities are written. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
