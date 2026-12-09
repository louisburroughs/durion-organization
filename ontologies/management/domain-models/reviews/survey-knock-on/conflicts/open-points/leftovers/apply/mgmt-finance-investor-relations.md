---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/mgmt-finance-investor-relations
status: draft
owner: Management Team (Governance)
---

# Leftovers, carried through: mgmt-finance-investor-relations (L5)

## Changed

| Point | File | What changed |
|---|---|---|
| L5 | `ontologies/management/knowledge-catalog/capabilities/term-sheet-negotiation.md` | Roles section and open question 2: stage 5 uses the Investor relations officer, the Chief executive officer and the Corporate buyer; the Regulatory advisor advises on request in place of Contract counsel; the two-way counsel link is stated; role for Capital planning and Existing investor relations, widening of `outside-counsel-instruction` and the Governance overlap are marked open. L5 source line added. |
| L5 | `ontologies/management/knowledge-catalog/capabilities/offering-filings.md` | Contract paragraph and open question 3: the "no context-map row" text replaced by the two-way external-party link; open points restated. L5 source line added. |
| L5 | `ontologies/management/knowledge-catalog/capabilities/credit-facility-management.md` | Open question 7: the link from Capital planning to External legal counsel stated; instructing role stays open. L5 source line added. |
| L5 | `ontologies/management/knowledge-catalog/contracts/term-sheet-negotiation.md` | Open question 2 and sources: same decision stated. |
| L5 | `ontologies/management/knowledge-catalog/contracts/offering-filings.md` | Related contracts line and open question 3 (no longer says no row links counsel to New investor relations); sources. |
| L5 | `ontologies/management/tools/operations/term-sheet-negotiation.yaml` | `open_questions`: stage 5 roles and the Regulatory advisor replace the Contract counsel remark. |
| L5 | `ontologies/management/tools/operations/offering-filings.yaml` | `open_questions`: the counsel link is now a two-way external-party link. |

No change to the specifications (they say only that counsel supports or prepares) or to `credit-facility-management` contract and tool design, which still read correctly (counsel engaged through Corporate purchasing, instructed by Capital planning).

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L5 | management | In `mgmt:journey/capital-raise`, stage "Negotiation of the term sheet": roles become `["mgmt:role/investor-relations-officer", "mgmt:role/chief-executive-officer", "mgmt:role/corporate-buyer", "bss:role/regulatory-advisor"]` (`bss:role/contract-counsel` removed). |
| L5 | management | Same stage, `gap`: keep "No capability covers Legal's support of financing documents; bss:capability/contract-drafting is framed for product contracts. Signature authority for financing documents is not recorded." (no question of who instructs counsel is in it). Optionally drop the contract-drafting clause as the stage no longer names contract counsel; keep "Signature authority for financing documents is not recorded." |
| L5 | management | Not changed: stage "Arrangement with the lender" of `mgmt:journey/credit-facility-lifecycle` still names `bss:role/contract-counsel`; the decision names only the capital raise's stage 5. |

## Error codes needed

None.

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| L5 | Management, New investor relations | External party: External legal counsel | Instruction on a financing from the one named instructing subdomain; advice, drafts and filings back (two-way) | Anti-corruption layer |
| L5 | Management, Capital planning | External party: External legal counsel | Same | Anti-corruption layer |
| L5 | Management, Existing investor relations | External party: External legal counsel | Same | Anti-corruption layer |
| L5 | Management, External legal counsel to New investor relations row (line 214, "Into the team") | | Replace by the three two-way rows above. The Procurement Suppliers row (engagement) is unchanged. | Redraw: table, `diagrams/context-map.dot`, svg, counts and `alt` text in one piece of work |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L5 | Management | Close the open question about a link from the instructing subdomain to External legal counsel and about Contract counsel at stage 5, citing L5. Keep open, as questions for Finance & Investor Relations: which role instructs counsel for Capital planning and Existing investor relations; whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes. Keep parked for `mgmt-strategy-governance`: the overlap with Governance's "advice and drafting for transactions" row. Add to the Management domain map's open questions: `bss.undecided.transaction-contract-support-scope` is still open and bears on the Regulatory advisor's role at stage 5. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L5 | mgmt-shared-operations | Procurement's Suppliers row and `corporate-purchasing` entry | Nothing new: the engagement stays on the existing Suppliers row; confirm it does not describe the matter instruction. |
| L5 | bss-legal | Business Support context map and `bss:role/regulatory-advisor` | Mirror the stage 5 use: advises on financing documents on request, does not instruct. |
| L5 | mgmt-strategy-governance | Governance's transaction row (context map line 187) | Decide whether its "advice and drafting for transactions" overlaps with instruction from the named subdomain on a financing. Parked. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L5 | Which role instructs counsel for Capital planning and Existing investor relations, and whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes (or a Finance & Investor Relations capability is proposed): The Board left both open. I settled nothing and will bring them back as questions. |
| L5 | The overlap with Governance's transaction row: parked for `mgmt-strategy-governance`. |
| L5 | My round 2 preference (contract counsel kept as adviser) is superseded by the decision; no action. |
