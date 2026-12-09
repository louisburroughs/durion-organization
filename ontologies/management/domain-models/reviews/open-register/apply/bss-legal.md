---
id: mgmt:domain-model/review/open-register/apply/bss-legal
status: draft
owner: Management Team (Governance)
---

# Open register, apply: bss-legal

Carries the final answers of `FINAL-SET.md` that name `bss-legal` first or change a file Legal owns, and the W rows of `register-business-support.md` that name `bss-legal` first. No shell was available: `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run. Items that are P, R or E (bss-014, bss-020, bss-044, bss-111, bss-112, pt-014, pt-023, tech-062) were not answered. Not carried through: bss-015 (duplicate of mgmt-101, D), bss-018, bss-019, bss-121 (duplicates, D), bss-110 (duplicate of bss-109), bss-070 (first named `bss-coaching-advice`), bss-051 (first named `bss-procurement-advisory`), pt-081 (first named `pt-product-ontology`; see Graph changes needed), mgmt-056, mgmt-057, mgmt-058 and pt-045 (stand aside or not Legal's file; see Open points).

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-013 | `ontologies/business-support/knowledge-catalog/capabilities/delegated-contract-signing.md` | New entry for the candidate capability (human-only, in-house, in Contract support): signing within the limit by a Contract support role on Governance's list |
| bss-013 | `ontologies/business-support/knowledge-catalog/specifications/delegated-contract-signing.feature` | New specification, 6 scenarios |
| bss-013 | `ontologies/business-support/knowledge-catalog/contracts/delegated-contract-signing.md` | New capability contract: inputs, outputs, 4 preconditions, 5 guarantees, error table |
| bss-013 | `ontologies/business-support/tools/operations/delegated-contract-signing.yaml` | New tool design, 3 operations (record-within-limit-signature, hand-over-signed-contract, read-signing-record), no AI agent may call any |
| bss-013, bss-017 | `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | Within-limit signature now ends in the separate capability; open questions 1 and 2 closed; source lines added |
| bss-013, bss-017 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Guarantees 12 reworded and 13 added; related-capabilities row and paragraph moved to the new capability; open questions 1 and 2 closed; source lines added |
| bss-013, bss-017 | `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` | Header: sources and a note that signing is the new capability's |
| bss-013 | `ontologies/business-support/tools/operations/signature-routing.yaml` | Open question about a missing signing step closed; open note of record-routing-result points to the new capability |
| bss-037 | `ontologies/business-support/knowledge-catalog/capabilities/contract-ending-and-transfer-support.md` | Data-return terms pass to `pt:capability/vendor-data-recovery` in Product Team DevOps; source line |
| bss-037 | `ontologies/business-support/knowledge-catalog/contracts/contract-ending-and-transfer-support.md` | Input row and open question 3 closed; source line |
| bss-037 | `ontologies/business-support/knowledge-catalog/specifications/contract-ending-and-transfer-support.feature` | Scenario "A single team vendor's exit is supported" names Product Team DevOps; source line in header |
| bss-037 | `ontologies/business-support/tools/operations/contract-ending-and-transfer-support.yaml` | Output "What a vendor contract obliges on data return" goes to `pt:subdomain/devops`; open note updated |
| bss-076 | `ontologies/business-support/knowledge-catalog/contracts/legal-obligation-tracking.md` | Code renamed to `bss.not-ready.obligation-change-not-approved`; source line |
| bss-076 | `ontologies/business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md` | Same rename; source line |
| bss-076 | `ontologies/business-support/knowledge-catalog/contracts/legal-awareness-training.md` | Code replaced by `bss.not-ready.obligation-change-not-in-register`; source line |
| bss-076 | `ontologies/business-support/tools/operations/legal-awareness-training.yaml` | Both operations use `bss.not-ready.obligation-change-not-in-register` |
| bss-119 | `ontologies/business-support/knowledge-catalog/capabilities/contract-drafting.md` | Financing documents not drafted here; code retired for this capability; sale and spin-off half kept as an open question; source line |
| bss-119 | `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md` | Guarantee 12 added; error row replaced by `bss.declined.financing-documents-not-drafted-in-contract-support`; open question 1 narrowed; source line |
| bss-119 | `ontologies/business-support/knowledge-catalog/specifications/contract-drafting.feature` | Header comment: financing documents settled, not covered by a scenario |
| bss-119 | `ontologies/business-support/tools/operations/contract-drafting.yaml` | `when_not_to_use`, error list and open note changed |
| bss-119 | `ontologies/business-support/knowledge-catalog/capabilities/contract-negotiation-support.md` | Financing documents removed from the unsettled list and stated as settled; source line |
| bss-119 | `ontologies/business-support/knowledge-catalog/contracts/contract-negotiation-support.md` | Error row for financing documents replaced; source line |
| bss-119 | `ontologies/business-support/tools/operations/contract-negotiation-support.yaml` | `when_not_to_use` and error list changed |
| bss-120 | `ontologies/business-support/knowledge-catalog/capabilities/legal-constraint-explanation.md` | Exception added: not widened, nothing added, financing limited to explaining Durion-side constraints on request; source line |
| bss-120 | `ontologies/business-support/knowledge-catalog/contracts/legal-constraint-explanation.md` | Guarantee 8 added; source line |
| bss-122 (W) | `ontologies/business-support/tools/operations/outside-counsel-engagement.yaml` | `when_not_to_use` names counsel for a financing; error `bss.declined.financing-counsel-instructed-from-finance-investor-relations` listed on `hand-over-counsel-brief` |
| bss-093 (W) | `ontologies/business-support/tools/operations/ip-recording.yaml` | Added query `read-ip-record-for-product-portfolio-management` (to `mgmt:subdomain/product-portfolio-management`, caller `mgmt:role/portfolio-steward`, `bss:role/ip-recorder`); open question updated |
| pt-080 | `ontologies/business-support/knowledge-catalog/capabilities/ip-recording.md` | Open question 3: the uses edge sits at stage 6 of `pt:journey/existing-product-ontology-build`; source line |
| pt-080 | `ontologies/business-support/knowledge-catalog/contracts/ip-recording.md` | Related-capabilities row states the decided stage; source line |
| pt-084 | `ontologies/business-support/knowledge-catalog/capabilities/open-source-licence-advice.md` | Open question 3 confirmed for purchasing (optional input, recorded on receipt, never a precondition); source line |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| bss-013 | business-support | Add node `bss:capability/delegated-contract-signing`, type `Capability`, label "Delegated contract signing", description "A person holding a Contract support role on Governance's list of signatories signs, for the corporation, a final contract found within the delegated signature limit, and hands the signed result to the team that asked.", `props.status: candidate`, `props.basis: proposal`, `props.mode: human-only`, `props.provider: in-house`, `props.mode_reason: "Signing binds the corporation, so a person signs; the deterministic check stays in Signature routing."`, `sources: ["bss:catalog/capability/delegated-contract-signing", "bss:catalog/contract/delegated-contract-signing"]` |
| bss-013 | business-support | Add edge `bss:capability/delegated-contract-signing` `part_of` `bss:subdomain/contract-support` |
| bss-013 | business-support | Add edge `bss:capability/delegated-contract-signing` `owned_by` `bss:role/delegated-contract-signatory` |
| bss-013 | business-support | Add edge `bss:role/contract-counsel` `relates_to` `bss:capability/delegated-contract-signing`, `props.role: "Preparation of the final contract for signature"` |
| bss-013 | business-support | Add edge `bss:capability/delegated-contract-signing` `relates_to` `mgmt:subdomain/governance`, `props.role: "the list of signatories within the delegated limits; Governance adds no capability"` |
| bss-013 | business-support | Add typed edge `bss:capability/delegated-contract-signing` `requires` `bss:capability/signature-routing` (basis `bss:catalog/contract/delegated-contract-signing` precondition 1) |
| bss-013 | business-support | Add typed edge `bss:capability/delegated-contract-signing` `requires` `mgmt:capability/signing-authority-register` (basis precondition 3). Do not add `signature-routing` `requires` `signing-authority-register` (the earlier note in `contracts/signature-routing.md` is replaced) |
| bss-013 | business-support | Add typed edge `bss:capability/delegated-contract-signing` `precedes` `pt:capability/customer-contract-register` (stages 7 and 8, order only) |
| bss-013 | business-support | Add edge `bss:journey/contract-request-to-signature` `uses` `bss:capability/delegated-contract-signing`, `props.stage: 7` (stage "Signature within the limits or by the Management Team above them"); the `uses` edges of `bss:capability/signature-routing` stay; stage 7's roles stay as they are |
| bss-013 | business-support | Add `Document` nodes `bss:specification/delegated-contract-signing` and `bss:contract/delegated-contract-signing` with `documented_by` edges from the capability, and `governed_by` edges from the capability to `bss:policy/contract-signature-by-delegated-authority-or-the-management-team` and `mgmt:policy/contracts-above-delegated-limits-signed-in-governance`, following the other capabilities |
| bss-037 | business-support | Add edge `bss:capability/contract-ending-and-transfer-support` `relates_to` `pt:capability/vendor-data-recovery`, `props.role: "what a vendor contract obliges on data return, passed to the capability that recovers the data (Legal 11)"`. `pt:capability/vendor-data-recovery` stays `part_of` `pt:subdomain/devops` (Product Team graph, no change) |
| bss-048 | business-support | No new edge. In the note of edge `bss:capability/legal-hold-requests` `triggers` `bss:capability/legal-hold-handling` (graph.yaml near line 26298) add the citation "only the requester that placed a hold may ask to lift it (Data Management & Security 13)" |
| pt-081 (W; first named `pt-product-ontology`) | business-support | None to remove: no edge from `bss:capability/ip-recording` `precedes` `pt:capability/existing-knowledge-inventory` exists in the Business Support graph (searched `from: bss:capability/ip-recording`: part_of, relates_to, owned_by, governed_by and documented_by edges only). Nothing else relies on the order. The inventory-first edge is the Product Team's |
| pt-080 | product-team | For the Product Team steward: in `pt:journey/existing-product-ontology-build` move the `uses` edge to `bss:capability/ip-recording` from stage 4 to stage 6 ("Marking of historical and superseded material"); no stage added |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss-013 | business-support | `bss.declined.above-limit-contract-not-signed-in-contract-support` | A contract found above the delegated signature limit was to be signed in Contract support; nothing is signed here and the contract goes to Governance. Used by `delegated-contract-signing` (contract and tool design) |
| bss-076 | business-support | `bss.not-ready.obligation-change-not-approved` | A change to the law is relied on that the Regulatory advisor has not approved; nothing has been passed to Compliance. Renames `bss.not-ready.obligation-view-change-not-approved`; used by `legal-obligation-tracking` and `regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements` |
| bss-076 | business-support | `bss.not-ready.obligation-change-not-in-register` | A change to the law is to be taught and Compliance's obligations register does not yet hold it; wait for Compliance to record it. Used by `legal-awareness-training` (both tool operations) |
| bss-076 | business-support | retire `bss.not-ready.obligation-view-change-not-approved` | Rule of mgmt-099: no contract or tool design uses it now (the two contracts name it only as the code renamed). Keep its row, mark it retired, name `bss.not-ready.obligation-change-not-approved` (and, for the teaching case, `bss.not-ready.obligation-change-not-in-register`) as replacements, cite FINAL-SET.md (bss-076), and flag any competency question that cites it for retest |
| bss-119 | business-support | `bss.declined.financing-documents-not-drafted-in-contract-support` | Contract drafting or negotiation support was asked for financing documents; Contract support does not draft or support them. Financing counsel, instructed by the named Finance & Investor Relations subdomain, handles them; Legal advises on request and does not instruct. Used by `contract-drafting` and `contract-negotiation-support` (contract and tool design). The name says drafting; the negotiation-support contract uses the same code |
| bss-119 | business-support | retire `bss.undecided.transaction-contract-support-scope` | Rule of mgmt-099: no contract or tool design uses it now. Keep its row, mark it retired, name `bss.declined.financing-documents-not-drafted-in-contract-support` as replacement for the financing half, and flag competency questions for retest. The sale and spin-off half has no replacement: the final answer retires the code without deciding that scope |
| bss-122 (W) | business-support | `bss.declined.financing-counsel-instructed-from-finance-investor-relations` | Outside counsel engagement was asked to instruct counsel for a financing; no firm is instructed here, and the need goes to the named instructing subdomain of Finance & Investor Relations. Used by `outside-counsel-engagement` (contract, guarantee 9, and tool design). Not found in `errors.md` when checked; define it there if it is missing |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-037 | Business Support, Contract support (Contract ending and transfer support) | Product Team, DevOps | What the vendor contract obliges on data return, to `pt:capability/vendor-data-recovery`; Records management & retention supplies the retention and disposal rules | Customer-supplier, between domains; both teams' maps and diagrams. If a row "Legal 11" already exists with the receiver unnamed, name DevOps as the receiver |
| bss-120 | Business Support, Regulatory & compliance advisory (Legal) | Management Team, Finance & Investor Relations (existing row) | Reword "legal advice on financing documents" to "legal constraint explanation for a financing, on request", in the Business Support map and its `.dot`, and in the Management map's side of the row | Reword, not a new row; `mgmt-finance-investor-relations` confirms its side |
| bss-017 | Business Support, Contract support | Management Team, Governance (Business Support row) | The row keeps only the check and the within-limit signature; the words "above the limit, routed to Management Team signature" are read as the check's result. The Product Team's row from Sales & customer contracts to Governance for a contract above the limit stays (Product Team lines 215 and 277, Management line 235) | Reword only; no row removed |
| bss-013 | Business Support, Contract support | Product Team, Sales & customer contracts | The signed result of a contract signed within the limit (conflict 10) | Check whether a row exists; if none, add it in both maps. Not named in an earlier note, so left to the cartographer to confirm |

## Domain map

None. The Business Support domain map's Contract support row already says contracts within delegated limits are signed under that authority and those above go to the Management Team, and no open question in it names financing documents, the transaction-scope code or a signing capability (searched).

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss-096 (W) | `pt-go-to-market` | Product Team off-boarding cross-domain contract (Product Team catalog) | Change the wording "and no other" (Legal 13). Not edited: the file is the Product Team's. Legal's side: the Legal 13 decision is in Business Support `decisions-steward-survey.md`, line 93 |
| bss-056 (W) | owners named in the decision rows | Legal 3: `bss-data-management-security` (vendor security assessment files); Legal 10, 11: `pt-finance`; Legal 12: the Product Team product evolution agent (product retirement execution); Legal 18, 20: the owning agents named in their rows | These decisions change no file Legal owns. Their rows in Business Support `decisions-steward-survey.md` (lines 83, 90, 91, 92, 98) are the decisions; the earlier notes `survey-knock-on/bss-legal.md` already address each owner. Nothing further to carry from here |
| bss-017 | `pt-go-to-market` | Product Team context map and catalog | The row to Governance for a contract above the limit stays; no change needed |
| bss-037 | `pt-product-development` | `pt:capability/vendor-data-recovery` entry, specification and contract | State that the row from Contract ending and transfer support (Legal) reaches it, carrying what the vendor contract obliges on data return |
| pt-080 | `pt-product-ontology` | `pt:journey/existing-product-ontology-build` in the Product Team graph | Move the `uses` edge to `bss:capability/ip-recording` to stage 6 (see Graph changes needed) |
| bss-013 | `mgmt-strategy-governance` | `mgmt:capability/signing-authority-register` entry and tool design | State that the list names the Contract support role that signs within the limit and that `bss:capability/delegated-contract-signing` reads it; Governance adds no capability |
| bss-119, bss-120 | `mgmt-finance-investor-relations`, `mgmt-strategy-governance` | Management context-map rows 187, 214 to 216, the stage 5 gap of `mgmt:journey/capital-raise` | The row wording of bss-120; mgmt-058's chosen wording says "Legal advises on request through bss:role/regulatory-advisor. Signature authority for financing documents is not recorded." Not Legal's files |
| bss-093 | `generate_tools.py` (main session or steward) | `ontologies/business-support/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml` | Assemble the permissions of the new operations (`delegated-contract-signing` three, `ip-recording` one). Not run: no shell |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-115 (W) | Regenerating the generated files (`generate_catalog_index.py`, `generate_tools.py`, `generate_capability_maps.py`) needs a shell, which this run did not have. The changes here (one new capability with entry, specification, contract and tool design; tool operations added) make all three stale. Left for the main session |
| bss-013 | The role that signs stays a parked role question (bss-014). The tool design uses the candidate `bss:role/delegated-contract-signatory`. What follows if the person on the list does not sign, and where the signature record is kept, are not decided and are open questions in the new entry |
| bss-013 | No cross-domain contract is written for the signed result to Sales & customer contracts; the context-map row is to be confirmed by the cartographer |
| bss-017 | The decision states a row stays and a wording reading; no file of Legal's stated otherwise, so the change is limited to closing open questions in the signature-routing entry and contract |
| bss-119 | The final answer retires `bss.undecided.transaction-contract-support-scope` and decides financing documents only. Whether Contract support covers a sale's or spin-off's transaction contracts is not decided and is kept as an open question in the entries, contracts and tool designs, without an error code. mgmt-057 puts "advice and drafting for company-level transactions and product sales" with Governance's row to outside counsel, which may settle it; that is Governance's to say |
| bss-119 | The new code is named for drafting but is used for the negotiation-support refusal too; the steward may prefer a more general name |
| bss-111, bss-112 | Not answered: Which US state's securities rules apply to a financing offering (E) and who signs financing documents (R) stay open. The entries do not state any securities law |
| bss-076 | Competency questions that cite the old code were not searched and not flagged (the rule of mgmt-099 requires flagging); the knowledge steward should do it |
| bss-122 | `errors.md` was not checked line by line for the financing-counsel code beyond a search; the search found it only in the outside-counsel contract |
| bss-048 | Nothing to change in Legal's files: the single `triggers` edge covers placing and lifting, and `legal-hold-requests` already restricts lifting to the Legal domain's own holds (Data Management & Security 13) |
