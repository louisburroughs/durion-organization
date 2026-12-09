---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/bss-legal
status: draft
owner: bss-legal
---

# Leftovers, round 1: bss-legal

## L5 (from open point 5): link from the instructing subdomain to External legal counsel; the stage 5 role

**Answer.** Yes, a link is needed, and it is Finance & Investor Relations' to draw: one row per instructing subdomain (New investor relations, Capital planning, Existing investor relations) to the external party External legal counsel, flow "Instruction of financing counsel, placed through Corporate purchasing; advice, documents and filings prepared by counsel back", two-way, through the anti-corruption layer. Today only New investor relations has a row, "Into the team" (Management context map, line 214), and no row carries the instruction out. For stage 5 of `mgmt:journey/capital-raise`, Legal's part is advice on the financing documents, so the existing role `bss:role/regulatory-advisor` fits it better than `bss:role/contract-counsel`.

**Basis.**
- Decision of 9 December 2026, open point 5: `ontologies/business-support/domain-models/decisions-steward-survey.md` line 213 (one named instructing subdomain; the engagement always goes through Corporate purchasing; Legal advises and does not instruct).
- Business Support context map line 272: Legal's link is to Finance & Investor Relations, from Regulatory & compliance advisory, "legal advice on financing documents, on request". Regulatory advice is the subdomain's own scope (domain map: explaining legal constraints and designing compliant alternatives), whereas Contract support is drafting and negotiating customer, partner and vendor contracts.
- Management context map lines 122 to 124 (the three instructing subdomains to Procurement), lines 187 to 188, 209 and 214 (External legal counsel links to Governance, Compliance, Disputes & claims and New investor relations only). Management graph: `mgmt:journey/capital-raise`, stage 5 "Negotiation of the term sheet", roles `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer`, `bss:role/contract-counsel`; its gap text says `bss:capability/contract-drafting` is framed for product contracts.
- Business Support graph: `bss:role/regulatory-advisor`, `bss:role/contract-counsel`, `bss:capability/legal-constraint-explanation` (AI-led and human-approved, third-party provider), `bss:capability/outside-counsel-engagement` (its catalog entry already excludes counsel for a financing, per `apply/bss-legal.md`).
- Round-2 note on P5 and `apply/bss-legal.md` row 58: whether Contract support drafts financing documents stays open; the decision settles only who instructs counsel.

**Proposal.** (Labelled; builds on the decision above; needs agreement from `mgmt-finance-investor-relations` and `mgmt-shared-operations`.)
1. Management draws the link on its side: External legal counsel to each of the three instructing subdomains, flow as in the answer, with Corporate purchasing as the channel for engagement and payment (the existing Procurement rows already cover the purchase). Whether this is three rows or one row naming "the instructing subdomain" is for Management's map to choose; Business Support has no row to change, because External legal counsel is Management's external party and Legal's link goes only to Finance & Investor Relations.
2. In stage 5, replace `bss:role/contract-counsel` with `bss:role/regulatory-advisor`, taking part as the one who explains the legal constraints on the financing documents, on request. No new role. Legal does not sign, instruct counsel or negotiate; the investor relations officer and the CEO keep the negotiation.
3. The gap text of stage 5 then reads: no capability covers Legal's advice on financing documents. The nearest existing capability is `bss:capability/legal-constraint-explanation`, which is framed for a team's own work; whether it is widened or a new capability is proposed (for example "Advice on financing documents") is for Legal's own later review. I propose nothing new now, so the capability map is untouched.
4. Contract Support's drafting of financing documents stays an open question (`bss.undecided.transaction-contract-support-scope`); the role change in item 2 does not answer it.

**What I could not accept.** Keeping `bss:role/contract-counsel` in stage 5 unchanged, because it reads as Legal negotiating or drafting the term sheet, which the decision does not give Legal and which the open scope question leaves undecided. I could accept contract-counsel only if the scope question is decided in favour of drafting.

**Changes in my domain if adopted.** None to the domain map or context map (row 272 already exists). In the Business Support graph, `bss:role/regulatory-advisor` would be listed as contributing to the journey's stage 5 (graph edge handled by the Management graph owner, not edited here). Legal's catalog entry for `legal-constraint-explanation` would need a line saying it also covers advice on financing documents when asked by the instructing subdomain, if item 3 is widened. `bss:role/contract-counsel` loses one journey use.

## Cross-team conflicts

- `mgmt:journey/capital-raise` stage 5 (Management graph) still names `bss:role/contract-counsel` and a gap saying contract-drafting covers product contracts; Business Support's context map (line 272) places the advice in Regulatory & compliance advisory. Answer would change: a journey's stage roles (one role id), not a capability's owner or a specification's outcome. Management and Business Support maps need to agree; needs agreement from `mgmt-finance-investor-relations`.
- The Management context map has External legal counsel linked to New investor relations only, "Into the team"; the decision puts instruction in the hands of any of three subdomains. Answer would change: context-map rows only (none of the journey's stages, owners or outcomes); park in the Management domain map's open questions if not carried through now.

## Open questions

- Which US state's securities rules apply to the offering (state notice filings) and who signs the financing documents are unrecorded; not for Legal to decide.
- Whether Contract support drafts financing documents (unchanged, open).
