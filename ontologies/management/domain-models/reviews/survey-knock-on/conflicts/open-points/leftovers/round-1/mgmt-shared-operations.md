---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/mgmt-shared-operations
status: draft
owner: mgmt-shared-operations
---

# Round 1: mgmt-shared-operations (L4, L5)

Proposals until The Board confirms them. Not read: the other members' files in `round-1/`.

## L4: a vendor that fails Procurement's checks returns to the Technical Team

**Answer.** The earlier recommendation does not fall as a technical finding, but it can no longer be the basis for a contract: the Technical Team's choice binds on technical fit only, and a failed check means the vendor cannot go to contract, so the Technical Team makes a new recommendation (its own decision, in Build-or-buy evaluation). "A different vendor Procurement wants" should stop being a reason for a return: Procurement confirms the checks and does not choose, so the only reason Procurement returns a vendor is a failed check, stated with the check that failed.

**Basis.**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`, P4 (Technical recommends and its choice binds on technical fit; Procurement confirms the checks and contracts; "a vendor that fails the checks returns to the Technical Team"; Procurement's confirmation is "of the checks, not of the Technical Team's choice").
- `ontologies/management/knowledge-catalog/contracts/supplier-risk-and-exit-planning.md`: precondition 1; the failure rows `mgmt.declined.supplier-risk-above-appetite` ("a failed check before signature returns to selection") and `mgmt.not-ready.vendor-checks-not-passed` ("nothing is signed"); guarantee 9 (findings on a shared component's vendor go to `tech:capability/recommended-component-watch`, and a changed recommendation is approved in Build-or-buy evaluation, not in Procurement).
- Context maps: Management `context-map.md` line 365 (Technical Team to Procurement, "out to the team"), line 343 (the recommendation, into Procurement); Technical `context-map.md` line 236 (Component sourcing, into the Technical Team), line 211.
- Graph: `mgmt:capability/supplier-risk-and-exit-planning`, `mgmt:capability/shared-vendor-contract-ownership`, `tech:capability/build-or-buy-evaluation`, `tech:capability/recommended-component-watch`; journey `mgmt:journey/shared-vendor-contracting` (stage 1 selection by the Technical Team, stage 2 screening, security and supplier risk).

**Proposal.**
1. How each side learns. Procurement to Technical: the return carries the vendor, the check that failed (supplier risk assessment, exit plan, or the vendor security and privacy check) and the reason, on the existing Technical Team to Procurement row; nothing is signed meanwhile. Technical to Procurement: the new recommendation on the existing row 343, which starts the checks again from the beginning for the new vendor. A recommendation is "returned for a new recommendation", not withdrawn: the Technical Team alone decides whether the old one is withdrawn or replaced, and records it in Build-or-buy evaluation.
2. Reword the row (Management line 365, Technical line 236) to: "A vendor that fails the supplier risk assessment, the exit plan or the vendor checks, with the check that failed, returned for a new recommendation." The words "or a different vendor Procurement wants" go.
3. Where Procurement wants to raise an alternative (price, terms, a risk finding on the chosen vendor that is not a failure), it goes to the Technical Team as input to Build-or-buy evaluation through the supplier-risk findings that already feed `recommended-component-watch`, never as a return.
4. A vendor that passes the checks but will not sign on terms the corporation can accept is not a failed check. Whether that is also a reason to return is a point I cannot settle from the decisions (see below).

**What I could not accept.** That Procurement can return a vendor because it prefers another: that is Procurement choosing, which P4 gave to the Technical Team. And that a failed check by itself voids the Technical Team's technical-fit finding.

**Changes in my domain if adopted.**
- Management `context-map.md` line 365 and its `diagrams/context-map.dot` label reworded; the same row in the Technical `context-map.md` line 236 and its diagram (both teams' sides).
- `mgmt:capability/supplier-risk-and-exit-planning` contract: say in the failure rows that the return names the failed check; drop any mention of "a different vendor" if present. Entry and specification of `shared-vendor-contract-ownership` checked for the same words.
- Open for The Board: the terms-not-agreeable case (point 4 above), put to `tech-architecture-standards` and `bss-procurement-advisory`.

**Cross-team conflicts.** None found in what I read. Both context maps use the old wording and must change together (nothing else changes: no journey stage, capability owner or specification outcome; the specification of the return in the supplier-risk contract is unchanged).

## L5: financing counsel, the link, and the stage 5 role

**Answer.** Yes, draw a link from each of the three subdomains that can be the named instructing subdomain (New investor relations, Capital planning, Existing investor relations) to External legal counsel, two-way: instructions out, advice and documents back, as the Disputes & claims link already does. Procurement stays the route for the engagement itself (letter, fees, orders). For stage 5 of `mgmt:journey/capital-raise` the roles should be `mgmt:role/investor-relations-officer` (instructs, because New investor relations is the instructing subdomain for a raise from new investors) and `mgmt:role/chief-executive-officer`, plus `mgmt:role/corporate-buyer` for the engagement; `bss:role/contract-counsel` stays only as the advisor on request, not as the one who instructs or negotiates.

**Basis.**
- OUTCOME.md, P5 (one instructing subdomain named and recorded per engagement; engagement always through Corporate purchasing; Legal advises and does not instruct).
- Management `context-map.md`: lines 122 to 124 (the three subdomains to Procurement), 287 to 289 (Legal advice on request, into each of the three), 214 (External legal counsel to New investor relations, "into the team" only, "financing documents and offering filings prepared by counsel"), 209 (Disputes & claims to External legal counsel, two-way, the precedent), 98 (Disputes & claims to Procurement for the engagement, the precedent for both routes).
- `ontologies/management/domain-models/diagrams/context-map.dot`: lines 205 (LEGAL to NIR, forward) and 164 (LEGAL to DC, both).
- Graph: `mgmt:journey/capital-raise` stage 5, roles `mgmt:role/investor-relations-officer`, `mgmt:role/chief-executive-officer`, `bss:role/contract-counsel`; `mgmt:role/corporate-buyer`; `mgmt:capability/corporate-purchasing`; `mgmt:capability/outside-counsel-instruction` (described for disputes only).
- Domain map line 182: the Management Team gets legal advice from a third-party expert service and a Management role instructs it.

**Proposal.**
1. Links: replace the one-way row 214 by two-way rows (instructions on the financing matter out; documents, filings and advice back) for each of the three subdomains, each marked "when the named and recorded instructing subdomain". The counsel connects through an anti-corruption layer like every external party. Add the matching edges in `context-map.dot`.
2. Procurement's side: the engagement terms, orders and invoices with counsel are a corporate purchase. I propose they are carried by the existing Procurement to Suppliers row (Management line 208) with counsel as a kind of supplier, and not by a new row; if the steward prefers counsel to be shown on its own, a Procurement to External legal counsel row would be added instead. Choose one.
3. Stage 5 roles: the instructing role in each case is whichever role holds the named instructing subdomain's responsibility; for this journey that is `mgmt:role/investor-relations-officer`. I could not check which existing role would instruct for Capital planning (`mgmt:role/treasurer` is a candidate) or Existing investor relations: that is for `mgmt-finance-investor-relations`. No new role is proposed. Remove `bss:role/contract-counsel` from the stage's roles and say in the stage that Legal advice is on request (context-map rows 287 to 289); or keep it only if the journey model allows an advisory participant, which I leave to `bss-legal`. Stage 5's gap text ("No capability covers Legal's support of financing documents") should also be revised, since P5 settled who instructs and who advises.
4. The capability that instructs financing counsel: `mgmt:capability/outside-counsel-instruction` is described for disputes ("a dispute"). Either its description is widened to financing counsel instructed by the named subdomain, or a new capability in Finance & Investor Relations is proposed. That is the Finance agent's domain; I only note it.

**What I could not accept.** Any reading in which Procurement instructs counsel on the substance of a financing, or in which Legal instructs (P5: Legal advises and does not instruct). And a link from counsel to Procurement alone with no link to the instructing subdomain, which would hide who gives instructions.

**Changes in my domain if adopted.**
- Procurement side only: wording of rows 122 to 124 unchanged; possibly a Procurement to External legal counsel (or Suppliers) row, and a short note in the corporate purchasing entry that financing counsel is engaged here on the named subdomain's instruction. `mgmt:capability/corporate-purchasing` and `mgmt:role/corporate-buyer` are the only ids touched.
- Other domains' side (needs agreement from `mgmt-finance-investor-relations` and `bss-legal`): the three counsel rows (context map and diagram), stage 5 of `mgmt:journey/capital-raise` and its `journey-map.md` (regenerated), the `outside-counsel-instruction` description.

**Cross-team conflicts.** `bss:role/contract-counsel` in `mgmt:journey/capital-raise` stage 5 contradicts P5 if read as instructing; it is consistent if read as advice on request. It would change a journey's stage roles; nothing else.
