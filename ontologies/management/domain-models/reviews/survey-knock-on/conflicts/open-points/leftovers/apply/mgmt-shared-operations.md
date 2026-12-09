---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Leftovers L4 and L5: notes of mgmt-shared-operations

## Changed

| Point | File | What changed |
|---|---|---|
| L4 | `ontologies/management/knowledge-catalog/capabilities/supplier-risk-and-exit-planning.md` | Source line added. The exception for a replacement now states the decision: return to the Technical Team with the failed check (supplier risk assessment, exit plan or vendor security and privacy check) and why, nothing contracted meanwhile, recommendation stands as "returned: checks failed" until Build-or-buy evaluation confirms the same vendor or approves a changed one (back on the existing selection row, checks restart), failed check the only reason, Procurement may suggest another vendor only as a candidate, applies only to a vendor every product depends on. Condition-of-signature exception and open question 1 say where a failed check returns. New open question 13 (vendor passes but will not sign on acceptable terms), parked in the Management domain map. |
| L4 | `.../contracts/supplier-risk-and-exit-planning.md` | Source line added. Guarantees 5 and 7 and the two error rows (`mgmt.declined.supplier-risk-above-appetite`, `mgmt.not-ready.vendor-checks-not-passed`) reworded: shared vendor returns to the Technical Team naming the failed check and why; corporate purchase still returns to selection. Open question 8 added (terms not agreeable, not a failed check). |
| L4 | `.../specifications/supplier-risk-and-exit-planning.feature` | Source line added. Scenario "No contract is signed before the supplier risk check is accepted" and "A replacement ... comes from the Technical Team's evaluation" reworded (vendor security and privacy check named). Three scenarios added: return with the failed check and nothing contracted; recommendation confirmed or changed in Build-or-buy evaluation and the checks restart; Procurement's alternative offered only as a candidate. |
| L4 | `.../capabilities/shared-vendor-contract-ownership.md` | Source line added. Exceptions reworded: a failed check returns a shared vendor to the Technical Team with the check and why, recommendation stands as "returned: checks failed". |
| L4 | `.../contracts/shared-vendor-contract-ownership.md` | Source line added. Guarantee 7 and the error row for `mgmt.not-ready.vendor-checks-not-passed` reworded to return to the Technical Team naming the failed check. |
| L4 | `.../specifications/shared-vendor-contract-ownership.feature` | Source line added. Scenario "A vendor whose checks failed is not contracted": returns to the Technical Team with the failed check and why; nothing contracted meanwhile. |
| L5 | `.../capabilities/corporate-purchasing.md` | Source line added. New exception: the engagement stays on Procurement's existing Suppliers row (no Procurement row to External legal counsel); instructions and advice, drafts and filings run on the instructing subdomain's own two-way link; stage 5 of `mgmt:journey/capital-raise` uses `mgmt:role/corporate-buyer` for the engagement and Legal advises on request as `bss:role/regulatory-advisor`; the instructing role for Capital planning and Existing investor relations, widening `outside-counsel-instruction`, and Governance's transaction row stay open. |
| L5 | `.../contracts/corporate-purchasing.md` | Source line added; guarantee 16 states the engagement stays on the Suppliers row and the instructing link is not this capability's. |
| L5 | `.../specifications/corporate-purchasing.feature` | Source line added; two Then lines added to the financing counsel scenario. |

No tool design changed: the `supplier-risk-and-exit-planning` and `corporate-purchasing` operations name no "different vendor" and no counsel link; the return has no operation of its own and none was invented.

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L5 | management | `mgmt:journey/capital-raise` stage 5: roles `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer`, `mgmt:role/corporate-buyer`; remove `bss:role/contract-counsel`, add `bss:role/regulatory-advisor` (as advisory on request); revise the stage's gap text ("No capability covers Legal's support of financing documents"), since who instructs and who advises is settled (also in the Finance & Investor Relations notes). |
| L4 | management | None. (No edge changes: `mgmt:capability/supplier-risk-and-exit-planning` and `mgmt:capability/shared-vendor-contract-ownership` keep their edges to `tech:capability/shared-vendor-selection` and `tech:capability/build-or-buy-evaluation`.) |

## Error codes needed

None. `mgmt.not-ready.vendor-checks-not-passed` and `mgmt.declined.supplier-risk-above-appetite` are existing and keep their meaning; the contracts now say the return goes to the Technical Team for a shared vendor. If the stewards want the meaning in `errors.md` to say so, the row for `mgmt.not-ready.vendor-checks-not-passed` may add "a vendor every product depends on returns to the Technical Team with the failed check and why".

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| L4 | Management, Procurement | Technical Team (Component sourcing, build or buy) | Reword the existing row (Management `context-map.md` line 365 and `diagrams/context-map.dot` label): "A vendor that fails the supplier risk assessment, the exit plan or the vendor security and privacy check, with the failed check and why, returned to the Technical Team; nothing is contracted meanwhile." Strike "a different vendor Procurement wants". No new row. | Existing row, reworded |
| L4 | Technical Team (Component sourcing) | Management, Procurement | Same wording on the Technical `context-map.md` line 236 and its `.dot` label (both teams' sides). The Technical Team's recommendation back to Procurement stays on the existing selection row (Management line 343). | Existing row, reworded |
| L5 | Management, New investor relations; Capital planning; Existing investor relations | External legal counsel (through the anti-corruption layer) | Two-way link from each: instruction on a financing from the one named instructing subdomain; advice, drafts and filings back. Replaces the one-way row from External legal counsel to New investor relations (line 214; `.dot` line 205). The engagement stays on Procurement's existing Suppliers row (line 208); no Procurement to External legal counsel row. (Owned by the Finance & Investor Relations notes; listed so the cartographer sees both sides.) | Replace one row with three |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L4 | Management | Add as an open question: a vendor every product depends on that passes the checks but will not sign on acceptable terms is not a failed check and is not returned; what happens then is parked. |
| L4 | Management | Any text that says a failed check "returns to selection" for a vendor every product depends on, or that Procurement may return a vendor it would rather replace, states the old position: now returns to the Technical Team with the failed check and why. |
| L5 | Management | Close the open point on who instructs financing counsel as far as stated: the engagement is on Procurement's Suppliers row, the instructing subdomain has a two-way link to External legal counsel. Keep open: the instructing role for Capital planning and Existing investor relations, whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, and Governance's transaction row (parked for `mgmt-strategy-governance`). |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L4 | `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/specifications/shared-vendor-selection.feature` and the entry and contract of `tech:capability/shared-vendor-selection` and `tech:capability/build-or-buy-evaluation` | Given and a re-evaluation scenario for "returned: checks failed"; wording of the return on the Technical side (agreed in its own round 1 and 2). |
| L4 | `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md` | Strike any "different vendor Procurement wants" and state the return with the failed check. |
| L4 | `bss-procurement-advisory` | Procurement Advisory entries on vendor dependency advice | The advisory side only suggests another vendor as a candidate for the Technical Team's evaluation; applies only to a vendor every product depends on. |
| L5 | `mgmt-finance-investor-relations` | `outside-counsel-instruction` entry, specification, contract; Finance entries for the three instructing subdomains | The instructing link to counsel, its widening or not, and the instructing role for Capital planning and Existing investor relations. |
| L5 | `bss-legal` | Entries for the role in `mgmt:journey/capital-raise` stage 5 | `bss:role/regulatory-advisor` advising on request replaces `bss:role/contract-counsel`. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L4 | A vendor that passes the checks but will not sign on acceptable terms: parked by the decision in the Management domain map; no rule recorded. |
| L4 | The return has no tool operation: no operation, event or verb exists for "return to the Technical Team", and none was invented. Where it is carried (a new `propose` or `record` operation, or the cross-domain contract) is for the Technical Team's tool design and the stewards. |
| L5 | Which role instructs for Capital planning and Existing investor relations, whether `outside-counsel-instruction` is widened, and the overlap with Governance's transaction row: left open by the decision. |
