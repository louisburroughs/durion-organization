---
id: mgmt:domain-model/review/open-register-2/apply/bss-legal
status: draft
owner: Business Support Team (Legal)
---

# Second open register, apply: bss-legal

Carries the final answers of `FINAL-SET.md` that name `bss-legal` first or change a file Legal owns (bss2-026, bss2-027, pt2-007, pt2-051), and the W rows of `register-business-support.md` that name `bss-legal` first (bss2-028, bss2-030, bss2-065). No shell was available: `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` were not run. Not answered, as they are P, R or E: bss2-025 and bss2-032 (R), bss2-031 (E), bss2-067 (P), bss2-073 (R); the S rows bss2-029, bss2-033 and bss2-034 are settled in the files and need nothing. No file changed here calls Governance a team (Board answer 10); the Board answers on founders, the TMLU original and the TMLU renegotiation rules change no Legal file.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss2-026, bss2-027 | `ontologies/business-support/knowledge-catalog/capabilities/delegated-contract-signing.md` | Exceptions: an unavailable signer's contract passes to another listed holder; a decline on the merits, or no holder able to sign, returns it to the team with the reason (never to Governance as above the limit); the record (who signed, when, under which register entry and limit) is kept here, the signed contract goes to the team, retention set by Records management & retention. "Ends when" widened; open questions 2 and 3 closed; stale "graph change listed" note removed; link to the new cross-domain contract; source lines |
| bss2-026, bss2-027, bss2-028 | `ontologies/business-support/knowledge-catalog/contracts/delegated-contract-signing.md` | New input (the signer's decline) and outputs (contract passed on; contract returned with the reason); the record of the signing now names who signed (personal data yes) and is kept here; guarantees 6, 7 and 8 added; error row `bss.declined.within-limit-signature-declined` (new); stale "edges the graph does not yet hold" note removed; open questions 2, 3 and 4 closed; cross-domain contract linked; source lines |
| bss2-026, bss2-027 | `ontologies/business-support/knowledge-catalog/specifications/delegated-contract-signing.feature` | Four scenarios added (unavailable signer passes on; decline on the merits returns to the team; nobody on the list can sign; record kept in Contract support); header sources and "Not covered" updated (10 scenarios in all) |
| bss2-026, bss2-027, bss2-028 | `ontologies/business-support/tools/operations/delegated-contract-signing.yaml` | Two commands added: `hand-over-to-another-signatory` (guarantees 1, 6) and `decline-within-limit-signature` (guarantee 7; to `pt:subdomain/sales-customer-contracts`), both human-only, `ai_agent: none`; the record of the signing is personal data and carries guarantee 8; `read-signing-record` wording on who signed corrected; hand-over open note cites the cross-domain contract; open questions answered |
| bss2-028 (W) | `ontologies/business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-signed-contract-within-limit.md` | New cross-domain contract on the existing two-way row Contract support to Sales & customer contracts (Business Support map row "Sales and vendor contracts for the signature-limit check ... the signature result back"; Product Team map row "Sales & customer contracts | Contracts for the signature-limit check; signature within the limit ..."): the signed contract with the fact of its authority, or the contract returned with the reason |
| pt2-007 | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | Related capabilities: the two Product Team `requires` edges (already in the graph) listed as rows; the stale "edges the graph does not yet hold" paragraph replaced by a note that the older `parallel_with` from `pt:capability/contract-signature-routing` is superseded and removed; source line |
| pt2-051 | `ontologies/business-support/knowledge-catalog/capabilities/contract-ending-and-transfer-support.md` | "Starts when": at stage 4 of `pt:journey/team-vendor-exit` the capability is used alongside `pt:capability/vendor-data-recovery`, to which it passes the data-return terms; what it replaces there is the Product Team's; source line |
| pt2-051 | `ontologies/business-support/knowledge-catalog/contracts/contract-ending-and-transfer-support.md` | Open question 3 states the decided stage; source line |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt2-007 | product-team | Remove the edge `pt:capability/contract-signature-routing` `parallel_with` `bss:capability/signature-routing` (props basis "bss:journey/contract-request-to-signature stage 6"; near line 25858). The `requires` edge between the same two capabilities (basis conflict 10) stays |
| pt2-051 | product-team | Add `pt:journey/team-vendor-exit` `uses` `pt:capability/vendor-data-recovery`, `props.stage: 4` ("Return of data and closure of the contract"); the stage 4 `uses` of `bss:capability/contract-ending-and-transfer-support` stays. Whether it takes the place of the stage 4 use of `pt:capability/customer-environment-and-data-migration` is `pt-product-development`'s (see Other domains' files) |
| bss2-028 (W) | business-support | Add node `bss:contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit`, type `Document`, label "Contract support to Sales & customer contracts, signed contract within the limit: cross-domain contract", `props: {status: draft, kind: contract, contract_kind: cross-domain}`, `sources: ["bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit"]`; add edge `bss:subdomain/contract-support` `documented_by` that node, following the existing `contract-support-to-sales-customer-contracts-contract-drafts-for-deals` |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss2-026 | business-support | `bss.declined.within-limit-signature-declined` | A contract within the delegated signature limit is not signed because a listed signer declined it on the merits, or no holder of the Contract support signing role on Governance's list can sign; the contract returns to the requesting team with the reason and is never sent to Governance as above the limit. Raised by `bss:catalog/contract/delegated-contract-signing` and `bss:catalog/contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit`. Caller next: revise the contract and ask again, or decide by its own consensus. Retry: after change. Rule: open register 2 bss2-026 (FINAL-SET.md); conflict 10 |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss2-028 (W) | Business Support, Contract support | Product Team, Sales & customer contracts (existing rows: Business Support map section 4 "Sales and vendor contracts for the signature-limit check ... the signature result back"; Product Team map "Sales & customer contracts | Contracts for the signature-limit check; signature within the limit ...") | No new row. Optional rewording of the Product Team side to add "and the signature result back, or the contract returned with the reason", matching the Business Support side and bss2-026; add the new cross-domain contract to the rows' sources if the maps carry one | Reword only, both maps; for the cartographer to confirm or leave |
| pt2-007 | none | none | Removing a graph edge implies no context-map change | None |

## Domain map

None. The Business Support domain map's Contract support row already says contracts within delegated limits are signed under that authority and those above go to the Management Team; no open question in it names what follows a non-signing or where the signing record is kept (as checked in the first register's apply; not re-searched here).

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt2-051 | `pt-product-development` | `pt:journey/team-vendor-exit` (Product Team graph) and `pt:capability/vendor-data-recovery` entry, specification and contract | Stage 4 uses `vendor-data-recovery`; FINAL-SET says `pt-product-development` places it in place of `pt:capability/customer-environment-and-data-migration`; Legal leaves that to it |
| pt2-007 | `pt-go-to-market` | `pt:capability/contract-signature-routing` entry and contract (Product Team catalog) | Drop any Related-capabilities row or note citing the `parallel_with` to `bss:capability/signature-routing`, if one exists (not checked) |
| bss2-027, bss2-028 | `pt-go-to-market` | `pt:capability/customer-contract-register` contract and entry | Its register keeps the signed contract and the fact that it was signed and under which authority (an input from `bss:capability/delegated-contract-signing`), and a returned contract with the reason is not filed as signed |
| bss2-026 | `mgmt-strategy-governance` | `mgmt:capability/signing-authority-register` | Nothing required: the list may name more than one holder of the Contract support signing role so that an unavailable signer can be replaced; who is on it stays its register and a role question (bss2-025) |
| bss2-027 | `bss-data-management-security` | Retention schedule (`bss:capability/retention-schedule-management`) | Set a retention period for the record of a within-limit signing kept in Contract support |
| bss2-065 (W) | `tech-architecture-standards` (Component sourcing agent) | `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`, `realization` | Propose a realization for `bss:capability/delegated-contract-signing` (currently `buy`, set by the writing agent and marked unconfirmed); Legal does not propose one |
| bss2-026, bss2-028 | main session or steward (`generate_tools.py`, `generate_catalog_index.py`) | `ontologies/business-support/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`; catalog `index.md` files | Assemble the two new permissions (`hand-over-to-another-signatory`, `decline-within-limit-signature`) and index the new cross-domain contract. Not run: no shell |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss2-030 (W) | The code meant is `bss.declined.financing-documents-not-drafted-in-contract-support` (the only code bss-119 added). It is used by `contract-drafting` and `contract-negotiation-support` (contracts and tool designs); its `errors.md` meaning already says "does not draft or support them", but its name says only drafting. Question for the steward, not applied: rename it to a name covering both, for example `bss.declined.financing-documents-not-handled-in-contract-support` (the old id then retired by the first-register mgmt-099 rule), or keep the id and rely on the meaning |
| bss2-026 | `bss.declined.within-limit-signature-declined` was a **Proposal** of `bss-legal` until applied; it is now used in two contracts and one tool design and must be defined in `errors.md` (Error codes needed) |
| bss2-025, bss2-032, bss2-073 | Role questions (who signs within the limit; who signs financing documents; the stage 6 role of lawsuit defence): parked under Management open question 13. The candidate `bss:role/delegated-contract-signatory` stands in as owner |
| bss2-031 | Evidence: which US state's securities rules apply to a financing offering is not in the RAG; nothing stated |
| bss2-067 | Policy content: which results apply on the route of a team's own vendor contract; not answered |
| bss2-028 | The new cross-domain contract covers customer contracts only; the signed result of a team's vendor contract to Purchasing & outside services has no cross-domain contract (its own row exists in the Product Team map) |
| bss2-028 | `pt:catalog/contract/customer-contract-register` was not checked for a matching input row; the cross-domain contract notes this |
