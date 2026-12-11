---
id: mgmt:review/open-register-3-apply/confirm-bss
status: draft
owner: Business Support Team (knowledge steward)
---

# Third open register, confirmations: Business Support steward

Source: `CONFIRMATIONS-3.md` (K-01 to K-29), `LEFT-OPEN-3.md` Part 1, `steward-bss.md` and the `bss-*` notes. Only Business Support files changed. Checks: `validate_graphs.py` 0 errors (2 Management branch warnings); `validate_catalog.py` 0 errors; `validate_tools.py` 0 errors.

## Carried through

- **K-01 (facilitation, not mediation).** "Mediation" in the escalation route is now "facilitation by a Coaching & Advice member who steps outside the debate" in the Business Support capabilities, contracts, specifications and tool designs (consensus facilitation and decision making, escalation, TMLU negotiation, profit share allocation and the related contracts). The own-team facilitation contract no longer says Business Support "mediates"; it states that no message is carried between sides. The 7 December 2026 domain-map row is reworded and marked as replaced. Names that keep the word on purpose: the capability and subdomain ids and labels (`disagreement-mediation`, `mediation-conflict-resolution`), the role `bss:role/mediator` and the Product Team's `facilitation-and-mediation-requests`.
- **K-02.** The consensus steward (R-12) sends the matter and records the decision; the "point to confirm" is settled in the escalation entry and the domain map.
- **K-03, K-04.** "Binds the team, except on a hiring decision, where it is direction" replaced everywhere in Business Support files by: binds only on a decision that belongs to the team, after the team and facilitation both failed; on hiring it is input and the matter goes back to the team. K-04 (no vacancy, nobody handed over, the need may be withdrawn) is in the domain map; the capability entries already said so.
- **K-05.** The TMLU "point to confirm" is settled in the consensus facilitation, TMLU commitment negotiation support entries and contract.
- **K-06.** Settled in the profit share allocation entry (open question 7) and contract (open question 6).
- **K-08.** Access provisioning entry (open question 10 settled), contract guarantee 6 and tool design note.
- **K-09.** Added as rule 12 of the privacy requirements policy.
- **K-11, K-13.** Legal hold handling entry (open question 12 settled) and contract; Privileged access register entry now has a Workplace technology & support role carry out break-glass use.
- **K-17.** Signature policy (point 5), Signature routing entry and contract: the limit covers purchases only; how it fits the single check and P-62 is left open.
- **K-18.** "The Board sets the cap" is now "the Management Team sets the cap" in 15 or so files (entries, contracts, tool design, errors file).
- **K-20.** Retention schedule management open question 12 settled.
- **K-21.** Privacy requirements policy rule 11 and open question 6 settled.
- **K-23.** "Lowers revenue" is now "booked as a cost" in the profit participation, credit and refund, and pricing-advice files and the profit participation specification.
- **K-24.** Added to the open questions on a member's personal stake (consensus decision making, member selection, profit share allocation).
- **K-29.** Noted in the Product results explanation contract; the context-map row already names Product economics & profit participation.
- Domain map: rows for Consensus decisions & escalation, the 7 December row and the 10 December row reworded (K-01 to K-07). `decisions-steward-survey.md`: new sub-heading "Points confirmed (CONFIRMATIONS-3)" with 18 rows.

## Not done, and why

- K-07, K-10, K-12, K-14 to K-16, K-19, K-22, K-25 to K-28: no Business Support file is affected.
- The journey `bss:journey/credit-refund-financial-effect` stage 3 is still named "Assessment of the effect on revenue, P&L and participation"; K-23 makes this inexact. Renaming a stage is for The Board (noted in the credit and refund advice entry, open question 2).
- Error code descriptions in `contracts/errors.md` still carry the old "lowers revenue" and "direction" wording in retired rows (history kept).
- The graph edge `bss:capability/tmlu-negotiation` to Consensus facilitation & escalation support still reads `role: a first TMLU not agreed, for mediation`; it mirrors a context-map row, so the cartographer should reword both together.
- The decisions file's E-2 row of the third register still reads "direction"; it is the record of what the Board said on the day and K-03 row supersedes it.
- Who sends the matter in the Technical and Product Teams, and the Management side's records (K-07), belong to those stewards.
- `generate_catalog_index.py` now reports the Business Support `contracts/index.md` as stale (a changed title or summary, and an earlier slip of mine, now fixed, changed text there). The main session should run the generators: `generate_catalog_index.py` and `generate_agents.py` (the domain map rows changed).
