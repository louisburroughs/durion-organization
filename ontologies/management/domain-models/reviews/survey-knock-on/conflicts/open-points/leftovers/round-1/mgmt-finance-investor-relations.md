---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/mgmt-finance-investor-relations
status: draft
owner: mgmt-finance-investor-relations
---

# Round 1: mgmt-finance-investor-relations (point L5)

## L5: link from the instructing subdomain to External legal counsel, and the role at stage 5 of `mgmt:journey/capital-raise`

**Answer.** Yes, draw the link, from each of the three possible instructing subdomains (New investor relations, Capital planning, Existing investor relations) to the external party External legal counsel, through the anti-corruption layer, with the flow "instruction on a financing and the counsel's advice, drafts and filings back" (two-way). It sits beside, not instead of, the Procurement link: the engagement (contract, terms, payment) goes through Corporate purchasing, and the matter instruction goes to counsel from the one subdomain named and recorded for that engagement. For stage 5, the roles that take part are `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer` and, as adviser only, `bss:role/contract-counsel`; add `mgmt:role/corporate-buyer` for the engagement itself. No new role is needed.

## Basis

- `ontologies/management/domain-models/decisions-steward-survey.md`, "Open points from the conflicts", point 5: by the matter, one instructing subdomain named and recorded; always through Corporate purchasing; Legal advises and does not instruct.
- Conflict 26 row (same file): "No role id is added."
- `ontologies/management/domain-models/context-map.md`: the external-party table has only line 214 (External legal counsel to New investor relations, "Into the team", "Financing documents and offering filings prepared by counsel"). Capital planning and Existing investor relations have no external-counsel row, although point 5 lets either be the instructing subdomain. The context map also has rows to Procurement (lines 122-124), Disputes & claims (125-127) and Compliance (128) for this decision.
- Design rule in `CLAUDE.md`: external parties always connect through an anti-corruption layer.
- Graph: `mgmt:journey/capital-raise` stage 5 ("Negotiation of the term sheet") lists `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer`, `bss:role/contract-counsel`, and carries a gap saying no capability covers Legal's support of financing documents. Stage 6 (offering filing) lists the investor relations officer and compliance officer. `mgmt:role/corporate-buyer` exists (graph line 2684) and the outside-counsel-instruction entry already names it for Corporate purchasing.
- `bss:role/contract-counsel` exists (Business Support graph line 1982), described as drafting and negotiating product contracts and advising on what a contract obliges. That fits "advises", not "instructs".

## Proposal

(Invented, inside my domain only. Needs agreement from `mgmt-shared-operations` for the Procurement side and from `bss-legal` for the stage 5 adviser.)

1. Context map: change line 214 from "New investor relations" only to the three subdomains, flow reworded to "Instruction on a financing, from the one named instructing subdomain; financing documents and offering filings, advice and drafts back", direction two-way. Add the matching diagram edges. This also fixes line 214's "Into the team", which does not describe an instruction going out.
2. The link carries the instruction only after Corporate purchasing has engaged the counsel (the engagement stays the Procurement link). The anti-corruption layer is the instruction as Durion states it, not the counsel's own file formats or advice letters. Counsel's advice comes back as an advice record to the instructing subdomain.
3. Stage 5 roles: keep `mgmt:role/investor-relations-officer` (instructs, as the holder of New investor relations' work; for a credit facility or an existing-shareholder matter the stage is not used, so the role differs by matter and is for the journey's own deviation text) and `mgmt:role/chief-executive-officer`; keep `bss:role/contract-counsel` with the note "advises on the financing documents; does not instruct financing counsel"; add `mgmt:role/corporate-buyer` for the engagement through Corporate purchasing. Rewrite the stage gap to: "No capability covers Legal's advice on financing documents; contract-drafting is framed for product contracts. Signature authority for financing documents is not recorded." (the outside-counsel-instruction question is closed by point 5).
4. The journey `capital-raise` is the New investor relations case, so its named instructing subdomain is New investor relations. Credit facility and existing-shareholder matters are not journeys yet and are not drawn here.

## What I could not accept

Nothing so far. I would not accept a new role (the decision says none is added) or a Legal to financing counsel instruction link (the decision says Legal does not instruct). A link from Capital planning or Existing investor relations that carries no flow different from New investor relations' would be redundant only if the three were one subdomain; they are not, so I keep three.

## Changes in my domain if adopted

- `ontologies/management/domain-models/context-map.md` (external-party table, line 214 and two added rows; counts in the text and image alt) and `diagrams/context-map.dot` and its svg; Shared Operations and Business Support maps if they mirror the row.
- `ontologies/management/knowledge-graph/graph.yaml`: stage 5 of `mgmt:journey/capital-raise` (roles and gap text) only, if The Board confirms.
- Finance catalog entries `term-sheet-negotiation` and `offering-filings` (wording of who instructs), when asked.

## Cross-team conflicts

- Context map line 187 gives External legal counsel to Governance as "advice and drafting for transactions", which overlaps a financing transaction. Which of Governance or the instructing subdomain instructs counsel on a financing transaction should be stated; I read point 5 as settling it for financing (the instructing subdomain), but `mgmt-strategy-governance` should confirm. It changes a link's wording, not a journey's stages or a capability's owner; park it in the Management domain map's open questions.
- `bss:role/contract-counsel` is described for product contracts. Using it for financing documents is for `bss-legal` to accept (its existing gap says Legal has no capability for it).
