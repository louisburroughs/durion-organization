---
id: mgmt:domain-model/review/capital-raise
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Raising capital from new investors

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/capital-raise` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `mgmt-finance-investor-relations-2`, `mgmt-risk-compliance-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Who submits an offering filing and answers the securities regulator afterwards: New investor relations (context-map row 'Securities regulators, New investor relations: Offering filings') or Compliance's Regulatory filings and inspections, which the journey also uses in stage 6? | The capabilities of stage 6 of mgmt:journey/capital-raise and the outcome of the offering-filings specification (scenario 'An offering filing is submitted once the accountable role holder has approved it') |
| `mgmt-finance-investor-relations-1` | When does an investor count as committed, and does the handover to Existing investor relations belong at stage 6 (with the filing, as the capability's description has it) or at stage 8 (as the journey places it)? | Stages 6 and 8 of mgmt:journey/capital-raise and the handover scenarios of the offering-filings specification |
| `mgmt-finance-investor-relations-1` | Who may agree and sign a term sheet and financing documents for the company, and do the terms need the board's or the Management Team's approval first? | The outcome of the term-sheet-negotiation specification (scenario 'A term sheet is agreed for the company by a person who may bind it') and possibly a stage between 5 and 6 |
| `mgmt-finance-investor-relations-1` | Who supplies legal support of financing documents: an outside legal service (decision on Management legal advice), Business Support's Contract counsel (journey stage 5), or nobody inside term sheet negotiation (graph: in-house)? | The provider of mgmt:capability/term-sheet-negotiation or a new capability and its owner in stage 5 |
| `mgmt-finance-investor-relations-2` | In stage 7 of the capital raise, is receiving the capital part of Treasury controls administration (which the graph describes as maintaining procedures, accounts and release controls), or of Cash flow and treasury management, which tracks receipts? | The capability of stage 7 of mgmt:journey/capital-raise and the scenario 'Capital from a raise is received into a bank account operated under the bank mandate' |
| `mgmt-finance-investor-relations-2` | Who may release a payment run under the bank mandate, and does the release sit in Treasury controls administration or in Payment run planning? | The owner of the release and whether this specification gains a release scenario |
| `mgmt-risk-compliance-1` | What does Regulatory filings and inspections do in stage 6 of the capital raise? The context map gives the offering filing to New investor relations and gives Compliance only the securities and offering rules, and the routine-filing journey excludes offering filings. Options: (a) remove it from stage 6; (b) keep it for other compliance filings or notices the raise makes due; (c) give Compliance a named part in preparing or reviewing the offering filing. | The stages of mgmt:journey/capital-raise (stage 6), and under (c) the outcome of the offering-filings specification and a new context-map row. Needs agreement from mgmt-finance-investor-relations. |
| `mgmt-risk-compliance-1` | How do Compliance's and Governance's halves of the disclosure gate become one decision, and which of them tells the one who brought the material? (Already raised from Governance's side for mgmt:capability/disclosure-policy.) | The outcome of the outbound-disclosure-compliance-check and disclosure-policy specifications, and stage 4 of mgmt:journey/outbound-disclosure-check; in the capital raise, when stage 3 is done. Needs agreement from mgmt-strategy-governance. |
| `mgmt-risk-compliance-1` | In a capital raise, which material passes the gate: only the written pitch materials at stage 3, or also the due diligence answers (stage 4), the term sheet (stage 5) and the offering filing (stage 6)? | Which stages of mgmt:journey/capital-raise use the two gate capabilities, and whether due-diligence-support and offering-filings require the compliance check. |
| `mgmt-risk-compliance-1` | Where does the line run between a routine inspection or notice and a government inquiry or audit? | Which capability handles a notice (regulatory-filings-and-inspections or government-inquiry-response), so a specification's outcome. Not needed for the capital raise itself. |
| `mgmt-strategy-governance-1` | How is a change to the board's membership approved: a board resolution, a shareholder vote or an investor agreement? | The specification's outcome for board-membership-changes (no scenario states who decides) and the stages of mgmt:journey/board-membership-change (stage 3 uses Shareholder vote administration). |
| `mgmt-strategy-governance-1` | In a capital raise, do new investors' board seats reach Governance as a nomination through Existing investor relations after the investor handover, or directly from New investor relations? | Stage 8 of mgmt:journey/capital-raise (whether the board change follows the handover or sits beside it). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | The disclosure policy and clearance of pitch material and of an offering filing (the row carries the policy to Existing investor relations only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/new-investor-relations | Signing authority for a term sheet and financing documents (the row carries it to Capital planning only) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/governance | mgmt:subdomain/accounting-financial-reporting | That an outside auditor has been arranged, and findings that call for a change to the statements |
| `mgmt-finance-investor-relations-1` | external party: external legal counsel | mgmt:subdomain/new-investor-relations | Preparation of an offering filing, and legal advice on a term sheet (External legal counsel is linked to Governance, Compliance and Disputes & claims only) |
| `mgmt-finance-investor-relations-1` | bss:subdomain/contract-support | mgmt:subdomain/new-investor-relations | Legal support of financing documents (journey stage 5 names Contract counsel; subdomain assumed, no row) |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/brand-corporate-communications | mgmt:subdomain/new-investor-relations | The Brand and communications steward's part in pitch material (journey stage 3 role) |
| `mgmt-finance-investor-relations-2` | mgmt:subdomain/capital-planning | mgmt:subdomain/payroll-benefits | Release of payroll payments under the payment-release controls (graph edge only) |
| `mgmt-finance-investor-relations-2` | mgmt:subdomain/capital-planning | mgmt:subdomain/compliance | The treasury controls for testing, and the test results back (graph edge only) |
| `mgmt-finance-investor-relations-2` | mgmt:subdomain/capital-planning | mgmt:subdomain/governance | That the bank has put a change of authority into effect; that capital from a raise was received (for the corporate records) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/new-investor-relations | mgmt:subdomain/compliance | The pitch and its materials brought for the compliance check, and the outcome back (capital raise, stage 3). The only row between the two is 'Compliance to New investor relations, Securities and offering rules'. |
| `mgmt-risk-compliance-1` | any subdomain that prepares material for an outside audience (Brand & corporate communications, Existing investor relations, Capital planning for covenant reports, others) | mgmt:subdomain/compliance | Material brought to Compliance's half of the disclosure gate, and the outcome back. No row; the footing is the design text of context map sections 2 and 3. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/governance | The outcome of Compliance's half of the disclosure gate, to be combined with Governance's half (and Governance's outcome the other way). No row links the two for the shared gate. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/new-investor-relations | mgmt:subdomain/compliance | Whatever is asked of Regulatory filings and inspections beside Offering filings in stage 6 of the capital raise; what crosses is not stated. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance | mgmt:subdomain/compliance | A regulator's or government agency's notice received as official mail (registered agent and official mail sit in Governance), passed to Compliance; and corporate records as content for a routine filing. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/compliance | Employee-record content for a routine compliance filing (mgmt:journey/regulatory-filing, stage 2). Personal data; Human Resources sends Risk & Compliance aggregates only. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | mgmt:subdomain/existing-investor-relations | That the board's membership has changed, for notice to investors (journey board-membership-change, stage 5) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/new-investor-relations | mgmt:subdomain/governance | Board seats agreed with new investors in a capital raise (capital-raise, stage 8); the only nominations row comes from Existing investor relations |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Which accounting standards and which statements a privately held Delaware corporation prepares, and whether and when an audit is required or expected by investors | US (federal; Delaware); then Canada | FASB (US GAAP), AICPA auditing standards; IFRS Foundation and CPA Canada for Canada |
| `mgmt-finance-investor-relations-1` | Which offering filings a private raise needs, with which regulators and by when, including state-level notice filings where investors are located | US federal securities law and the states involved (not listed); then Canadian provincial securities law | SEC rules and guidance (sec.gov, investor.gov); state securities regulators; Canadian securities administrators |
| `mgmt-finance-investor-relations-1` | Which prospective investors may be approached and by what means, and what may or must be said to them in a pitch | US federal and the states involved; then Canada | SEC rules and guidance; Canadian securities administrators |
| `mgmt-finance-investor-relations-1` | What a term sheet binds a company to, and who must authorize an issue of securities | Delaware (US) for the entity; then Canada | Delaware General Corporation Law and the corporate documents (not in the RAG) |
| `mgmt-finance-investor-relations-2` | What a bank requires before it accepts a change to an account, a mandate or the people who may release payments, and what corporate act authorizes it | US (Delaware for the entity; the banks are not named); then Canada | Delaware General Corporation Law and the corporate documents (not in the RAG); bank account agreements |
| `mgmt-finance-investor-relations-2` | Whether any rule binds how capital paid in by investors is received and held before securities are issued | US federal securities law and the states involved; then Canada | SEC rules and guidance; state securities regulators |
| `mgmt-risk-compliance-1` | What a company may or must say to prospective investors when raising capital privately, and what makes a statement in pitch or offering materials unlawful (anti-fraud and general solicitation rules). | US federal | Statute and regulation (securities law, via www.law.cornell.edu) and the securities regulator's guidance. The regulator's own site is not on the research allow-list: candidate for it. |
| `mgmt-risk-compliance-1` | State securities ('blue sky') rules on offering materials and notice filings for each state where a prospective investor is located. | US states (not listed) | State statutes and state securities regulators' guidance; the states involved must be listed first. |
| `mgmt-risk-compliance-1` | Which filing or notice an exempt offering requires with the federal securities regulator and with states, who must sign it and by when. | US federal and US states (not listed) | Regulation and the regulator's form instructions. Needed mainly by mgmt:capability/offering-filings; it also decides what Compliance's part in stage 6 could be. |
| `mgmt-risk-compliance-1` | Rules on offering materials and reports of exempt distributions when a prospective investor is in Canada. | Canada (provincial securities law; provinces not listed) | Provincial securities regulators' national instruments. No Canadian securities regulator is on the research allow-list: candidate for it. |
| `mgmt-risk-compliance-1` | Which routine corporate and regulatory filings bind a Delaware corporation with a remote US workforce (for example annual corporate reports, foreign qualification in states where it does business, employer registrations), their due dates and who may sign each. | US: Delaware, US federal, and each state involved (not listed) | State statutes and the state agencies' instructions; outside counsel's identification for the obligations register. |
| `mgmt-risk-compliance-1` | Whether an AI-prepared filing must be signed or certified by a named natural person, and what that person attests. | US federal and US states (not listed); Canada where it differs | The instructions of each filing; counsel's identification. |
| `mgmt-risk-compliance-1` | What a regulator's routine inspection may require the corporation to produce, and when a notice legally becomes an inquiry or audit. | US federal and US states (not listed); Canada where it differs | The statutes of the agencies concerned; counsel's identification. |
| `mgmt-strategy-governance-1` | How a director of a Delaware corporation is elected, appointed to a vacancy or newly created seat, and removed, and what must be recorded. | United States (Delaware, for the entity) | Delaware General Corporation Law (official state code) and Durion's certificate of incorporation and bylaws, which are not in the RAG |
| `mgmt-strategy-governance-1` | Whether investors' rights to put members on the board rest on an investor agreement, and what securities or disclosure rules bear on a board change after a raise. | United States (federal and Delaware); Canada where investors or an offering are Canadian | Regulator guidance; the financing documents |
| `mgmt-strategy-governance-1` | Director residency or other director requirements if Durion registers or incorporates in Canada. | Canada (federal and the province involved) | Federal or provincial corporations statute |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Offering filings: ontologies/management/domain-models/context-map.md connects Securities regulators to New investor relations for offering filings, while the journey stage 6 also uses Compliance's mgmt:capability/regulatory-filings-and-inspections (written in this batch by mgmt-risk-compliance). Which submits is not recorded; the two contracts may each claim the submission. Would change stage 6's capabilities; needs agreement from mgmt-risk-compliance. |
| `mgmt-finance-investor-relations-1` | Term sheet negotiation: the graph records the capability as in-house; the domain-map decision on Management legal advice says legal substance comes from a third-party expert service; the journey map names Business Support's Contract counsel (bss-legal), whose contract drafting is framed for product contracts. Would change the capability's provider or add a capability; needs agreement from bss-legal. |
| `mgmt-risk-compliance-1` | ontologies/management/domain-models/journey-map.md, mgmt:journey/capital-raise stage 6 uses mgmt:capability/regulatory-filings-and-inspections for 'Offering filing with securities regulators', while mgmt:journey/regulatory-filing ('Leads to') and the Management context map (Securities regulators and New investor relations, Offering filings) keep offering filings in New investor relations (mgmt-finance-investor-relations). Same team, two domains; it would change the journey's stage 6, so it is in for_steward. Not resolved here. |
| `mgmt-risk-compliance-1` | The disclosure gate is described as one gate in Governance and Compliance (context map section 3), but the context map's section 2 row 'Finance & Investor Relations to investors and regulators, ACL: disclosure gate' speaks only of the disclosure policy, and no row links Governance and Compliance. mgmt-strategy-governance's files (capabilities/disclosure-policy.md, contracts/disclosure-policy.md) record the same gap; the two sides are consistent with each other and neither says how the halves combine. It would change both specifications' outcomes, so it is in for_steward. |
| `mgmt-risk-compliance-1` | No conflict found with Business Support's Legal or Data Management & Security agents' files for these two capabilities; bss:journey/personal-data-breach-notification uses the compliance check at stage 4 and was not examined in this run (only its graph edge was read). |

## Found while applying the notes

- edge clash (mgmt-risk-compliance-1): mgmt:capability/investor-pitching requires mgmt:capability/outbound-disclosure-compliance-check, but the graph holds triggers for the same pair; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Where the decision to raise sits (journey gap, stage 2); investor pitching stops on it but its own scenarios do not change. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Which statements, accounting standards and periods; whether anyone beyond the Financial controller approves the statements; correction of approved statements. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether statements given in a raise must be audited. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What the investor record holds of a pitch, a negotiation and a handover; where the shareholder register is kept (journey gap, stage 8). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Whether an undertaking of confidence comes before pitch material is shown, and what may be said beyond cleared material. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The existing code mgmt.undecided.disclosure-clearance-for-due-diligence is reused for pitch material; its wording in errors.md needs widening. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The mode rule puts an approval block on every command of an AI-led capability (drafts, hand-backs, hand-overs); whether that is wanted is for the Technical Team's method. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-2` | What the treasury procedures and the payment-release controls are (number of authorizations, amounts); the delegated limits are not defined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-2` | Who tells the bank of a change of authority, and whether a removal takes effect before it is approved (also open in the Governance cross-domain contract). | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-2` | The bookkeeping contract does not take capital received as an input; both ends are in Finance & Investor Relations, so the contract needs the input, not a context-map row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What the compliance check does when no obligation is published for the subject and place (nothing on securities and offering rules is in the obligations register; the US states and Canadian provinces are not listed). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What tells material 'returned for change' from material 'stopped', whether stopped material may be brought again, and whether a clearance survives a change to the material or a new audience. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the compliance check, or a filing, may hold personal data, given that Human Resources sends Risk & Compliance aggregates only; needs agreement from bss-data-management-security on the privacy side. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who signs a routine filing for the corporation, and whether the approving role and the signatory are the same (role question; journey gap in mgmt:journey/regulatory-filing stage 4). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What follows a late or rejected filing; the journey's 'on time' rests on no rule. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether filings, inspections and notices are one capability or three; the graph has one. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the compliance check needs outside counsel for some material (context map: External legal counsel and Compliance, Regulatory advice; graph provider: in-house). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Material that cannot wait: the emergency journeys use the compliance check and no faster path is recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The decision 'Compliance always leads a government inquiry and is the single point of contact' has no policy entry; it belongs with mgmt:capability/government-inquiry-response when that capability is written. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The existing code mgmt.not-ready.disclosure-gate-not-passed is worded for a covenant report; it is reused for a routine filing and its meaning in errors.md needs widening (also noted by the due diligence contract). The policy disclosure-gate-for-what-leaves-the-company asks for mgmt-risk-compliance's agreement to its point 2: nothing in the two new entries contradicts it, but it is not agreed until the steward approves. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The glossary's 'Disclosure gate' and 'Cleared for release' await confirmation by this domain: as used in the new files they are consistent; 'cleared against obligations' is proposed as the narrower term for Compliance's half. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | No cross-domain contract was written: neither capability exposes anything over a context-map row. The row 'Compliance to New investor relations, Securities and offering rules' belongs to obligations-register-publication and still has no contract; 'Regulators & government agencies and Compliance' is an external-party row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The cross-domain contract for the row 'The investors' board nominations' is owned on the Existing investor relations side and is not written; needs agreement from mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Board membership changes and Corporate records keeping both draft and approve a register change under the same accountable role; whether that is one approval or two. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | No capability applies the conflict-of-interest rule to a board nominee; the journey stages the check on the capability that sets the rule. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Where the shareholder register is kept (existing gap, capital-raise stage 8). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
