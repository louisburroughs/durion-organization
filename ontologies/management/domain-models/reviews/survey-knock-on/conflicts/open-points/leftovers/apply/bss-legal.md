---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/bss-legal
status: draft
owner: bss-legal
---

# Leftovers, apply: bss-legal

Source line for any entry changed: `- ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)`. No entry was changed (see Changed).

## Changed

| Point | File | What changed |
|---|---|---|
| L5 | None | No file of Legal's was edited. The decision changes the Management context map and stage 5 of `mgmt:journey/capital-raise` (Management's files). Legal's own files already say what it needs: `knowledge-catalog/capabilities/outside-counsel-engagement.md`, its contract (guarantee 9) and specification (scenario "Counsel for a financing is not instructed here") state that counsel for a financing is not instructed here and that Legal advises the instructing subdomain on request. `contract-drafting` and `contract-negotiation-support` still stop on `bss.undecided.transaction-contract-support-scope`, which the decision does not settle. `bss:capability/legal-constraint-explanation` is not widened: the decision does not say so. |

## Graph changes needed

| Point | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| L5 | Management (`ontologies/management/knowledge-graph/graph.yaml`, journey `mgmt:journey/capital-raise`, stage 5 "Negotiation of the term sheet", line 2839) | Set the stage's `roles` to `["mgmt:role/investor-relations-officer", "mgmt:role/chief-executive-officer", "mgmt:role/corporate-buyer"]` (both ids exist; `bss:role/contract-counsel` removed). The decision lists `bss:role/regulatory-advisor` as advising on request: add it to the stage's `roles` too, giving `["mgmt:role/investor-relations-officer", "mgmt:role/chief-executive-officer", "mgmt:role/corporate-buyer", "bss:role/regulatory-advisor"]` (id exists in the Business Support graph). |
| L5 | Management, same stage | Reword the stage's `gap` to: "No capability covers Legal's advice on financing documents; the nearest, bss:capability/legal-constraint-explanation, is framed for a team's own work and is not widened by the decision. Whether Contract support drafts financing documents (bss.undecided.transaction-contract-support-scope) and signature authority for financing documents are not recorded." (the old gap said contract-drafting is framed for product contracts, still true, and role change leaves it undecided). |
| L5 | Business Support | None. No node or edge is added or removed; `bss:role/contract-counsel` loses one journey use and `bss:role/regulatory-advisor` gains one, both only through the Management journey's stage roles. |

## Error codes needed

None.

## Context-map links implied

| Point | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| L5 | None for Business Support. Legal's row to Finance & Investor Relations (Business Support context map, from Regulatory & compliance advisory, "legal advice on financing documents, on request") already exists. The new two-way links from New investor relations, Capital planning and Existing investor relations to External legal counsel, through the anti-corruption layer, are in Management's map only (Finance & Investor Relations' to draw). | | | |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L5 | Business Support | None. The Business Support domain map's open question on whether Contract support drafts financing documents stays open and is not closed by L5. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L5 | mgmt-finance-investor-relations | `ontologies/management/domain-models/context-map.md` and `diagrams/context-map.dot` | Replace the one-way row External legal counsel to New investor relations with a two-way ACL link from each of the three instructing subdomains (instruction from the one named instructing subdomain; advice, drafts and filings back); keep the engagement on Procurement's Suppliers row. |
| L5 | mgmt-finance-investor-relations | Management journey map notes for `mgmt:journey/capital-raise` stage 5 | Reflect the roles and gap in the graph rows above (the map is generated; regenerate after the graph changes). |
| L5 | mgmt-shared-operations | Procurement's External legal counsel engagement entries, if any name `bss:role/contract-counsel` for financing | Check and change to `mgmt:role/corporate-buyer` as the engagement route. Not checked by Legal. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L5 | Whether Contract support drafts financing documents (`bss.undecided.transaction-contract-support-scope`) stays open: the decision settles only who instructs counsel and which role advises. |
| L5 | Whether `bss:capability/legal-constraint-explanation` is widened to cover advice on financing documents, or a new capability such as "Advice on financing documents" is proposed, is not decided; Legal proposes nothing new here. |
| L5 | Which role instructs for Capital planning and Existing investor relations, widening `mgmt:capability/outside-counsel-instruction` beyond disputes, and the overlap with Governance's transaction row stay open (Finance & Investor Relations; `mgmt-strategy-governance`). |
| L5 | Which US state's securities rules apply to the offering and who signs the financing documents are unrecorded. |
