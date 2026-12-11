---
id: mgmt:domain-model/review/open-register-5/round-1/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Round 1: bss-procurement-advisory

Rows answered: T 4 (mgmt5-027, mgmt5-028, bss5-049, bss5-061), P 0, R 1 (bss5-072). No P row and no "Kind in doubt" row names this agent.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| mgmt5-027 | Answer (this domain's position; the Management agents decide) | **(a), using rows that exist where they can.** A team's *use* of a provider reaches Procurement on the existing row Payables → Procurement ("Payment records, including teams' own purchases, for the spend overview", Shared Operations 8, management context map line 131). The input "That a second team uses a provider, or asks to use it" of `mgmt:operation/shared-vendor-contract-ownership/record-shared-vendor-listing` then names `from: mgmt:subdomain/payables` for use. A team's *request* to use a provider comes from that team's own purchasing to Procurement: for Product Teams, the two-way row Product Teams ↔ Procurement (line 316); for another team with no such row, the cartographer draws one. `mgmt-shared-operations` names the event. Sourcing & purchasing advice does not carry it, whichever option is chosen. Not (b): it covers Product Teams only. | P-16 counts a second team "of any Durion team", so a Product-Team-only report misses Technical, Business Support and Management purchases. Payables already sees every team's own purchases, so for use no new row is needed. Sourcing options advice "reads the list and decides nothing" (P-16 A). A team need not ask for advice, so passing the signal through Business Support would make advice a gate. Whether payment records show the "same kind of service" is for `mgmt-shared-operations` to confirm. | mgmt-shared-operations; context-map-cartographer |
| mgmt5-028 | Answer (partly already settled) | **(a).** The Business Support half is already drawn: management context map line 375 and Business Support context map line 359 ("Procurement's published list of shared vendors ..., read by Sourcing & purchasing advice; it decides nothing"). Still open: (1) `mgmt-shared-operations` names the emitted event on `record-shared-vendor-listing`, which today outputs only to `pt:subdomain/purchasing-outside-services`. This domain then adds the matching `consumes` entry on `bss:operation/sourcing-options-advice/issue-sourcing-options` in `sourcing-options-advice.yaml`. (2) The cartographer draws a matching row from Procurement to the Technical Team. | P-16 defines "used across teams" by the list, for any Durion team, so every team that buys for itself needs it. The Technical Team buys through Component sourcing (build or buy). Without the event id, the input `from: mgmt:subdomain/procurement` in `sourcing-options-advice.yaml` has nothing to consume (apply-4 Open points 5). The Technical half is for the Management and Technical agents. This domain can live with either option for it. | mgmt-shared-operations; context-map-cartographer; Technical agents (Component sourcing) for the Technical row |
| bss5-049 | Answer | Stage 3 of `bss:journey/over-limit-purchase-advice`: **remove** the `uses` edge to `mgmt:capability/team-spending-decisions`. **Keep** the edge to `mgmt:capability/above-limit-contract-signature`, with the edge note "only where the contract also exceeds the team's delegated signature limit; signature, not the purchase decision". Keep `mgmt:capability/above-limit-purchase-decision` as the stage's decision edge. Reword the stage gap to drop "whether the two other stage 3 capabilities stay". | `team-spending-decisions` is "what the Management Team spends its own operating budget on" (management graph). A Product Team's above-limit purchase is not that. The advice tells a team every route it needs above a limit (guarantee 10 of `budget-and-limit-guidance`). A purchase above the buying limit can also need a signature above the signature limit, and pt4-054 keeps the two routes apart. So the signature edge stays, marked as a separate route. | mgmt-strategy-governance; mgmt-shared-operations |
| bss5-061 | Answer | **A. Adopt** the Proposal as written for `business-support/knowledge-catalog/glossary.md` "Vendor": "An outside business from which a Durion team buys a good or an outside service, under a contract the team holds within its limits, or one the Management Team's Procurement holds for anything used across teams (P-16). Whether a vendor can be one individual is not recorded." | It rests on the domain map (the team buys within its limits), Procurement Advisory 4 and P-16, and it adds nothing new. The open point (one individual as a vendor) is stated, not guessed. `bss-data-management-security`'s vendor-check contract points to the term, so its agreement is needed. If it wants the vendor-check scope in the definition, B (revise) adds one clause and leaves the rest as it is. | bss-data-management-security; steward-business-support |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| (none) | No P row names `bss-procurement-advisory` | | | |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| bss5-072 | Proposal | **A (recommended). Remove `mgmt:role/financial-controller` from stage 3.** Accountable role: `mgmt:role/chief-executive-officer` (decides, R-31). Contributing: `mgmt:role/corporate-secretary` (records the exception and returns it to the team, R-31). **B.** Keep `mgmt:role/financial-controller` at stage 3 as a contributing role only, to confirm the team's budget figures behind the request. It does not decide. | R-31 names only the CEO and the Corporate secretary. The Financial controller's responsibility is the integrity of the books, the close and the statements (management graph), not deciding a purchase. Nothing in the stage needs it unless the Management agents want a figures check (B). `mgmt-strategy-governance` should propose, as the row says. This is this domain's draft for it. | mgmt-strategy-governance; mgmt-finance-investor-relations (holder of the Financial controller role, if B) |

## Cross-team conflicts

- mgmt5-027: the register's option (b), "the Product Team's own report carries it", covers only Product Teams. P-16 (BOARD-ANSWERS, fourth register) counts a second team "of any Durion team". This is reported here, not resolved.
- None other found. Round 1 has no other answers in this folder yet to compare with.
