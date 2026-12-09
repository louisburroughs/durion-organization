---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/round-1/pt-finance
status: draft
owner: pt-finance
---

# Round 1: pt-finance (Purchasing & outside services)

## P2 (from conflict 12): supplier risk and team vendors

**Answer.** Supplier risk is a recorded result of Procurement for the corporation's own purchases and the vendors every product depends on. For a Product Team's own vendor it is not a condition of signature by default. A team that buys within its limits has the signature-limit check and, on its own request, a compliance screening of the vendor; supplier risk applies to a team vendor only where Procurement has recorded a result for it. Where the supplier risk result is produced is not mine to say: I can only say that no Product Team subdomain produces it.

**Basis.**
- `conflicts/round-1-collated.md`, Conflict 12, and `conflicts/OUTCOME.md` row 12 (candidate wording agreed; scope and producer left open; Enterprise risk does not assess individual vendors).
- `conflicts/round-2/mgmt-risk-compliance.md`: a team vendor's risk is the team's own delivery or technical risk, reaching Enterprise risk through the team's report, and it is not a condition of signature; the condition covers team vendors only if Procurement records a result for them.
- `ontologies/product-team/domain-models/domain-map.md`, Finance: Purchasing & outside services buys for the product and manages the team's own vendors within its limits, with Business Support's sourcing and vendor advice; Management's Payables pays.
- `ontologies/product-team/domain-models/context-map.md`: Purchasing & outside services sends vendor contracts to the signature-limit check and gets the result back (line 276); asks the Management Team to screen a vendor at selection (line 223); receives contracts with vendors every product depends on (line 198); gets sourcing and vendor advice from Business Support (line 248).
- My round 1 position on conflict 11/12, `conflicts/round-1/pt-finance.md`: one limit check, in `bss:capability/signature-routing`, called for vendor contracts.

**Proposal.** (Invented; builds on the files above; needs The Board's record.)
- Name two kinds of vendor in the wording: a *shared vendor* (every product depends on it, or the corporation buys from it) and a *team vendor* (a Product Team's own, bought within its limits).
- For a shared vendor, the supplier risk result is among the results Procurement records, and Signature routing checks it is on record.
- For a team vendor, Signature routing checks only the limit. Supplier risk is optional: the team may ask Procurement, through Business Support's procurement advice, to assess a vendor, and the result then goes on record. The team keeps responsibility for its own vendor risk and reports it as delivery or technical risk.
- A team vendor above the limit goes to decision and signature as today (context-map line 213), and the decider may ask for the supplier risk result then.
- A team vendor that is also on the published shared-vendor list is treated as a shared vendor.

**What I could not accept.**
- A supplier risk result required before every team purchase: it would be a routine approval gate on a Product Team (CLAUDE.md context-map rule: Product Teams are customers), and slow purchases within the team's limits.
- A second limit check for team vendors, separate from Signature routing.
- Any wording that says the Finance subdomain, or any other Product Team subdomain, produces or judges the supplier risk result.

**Changes in my domain if adopted.**
- Purchasing & outside services: `outside-service-contracting` entry, specification and contract state that a team vendor needs only the limit check, with an optional request for a supplier risk result; shared vendors carry the result. Add a scenario for a team vendor that is on the shared list.
- Product Team context-map rows for the signature-limit check (line 276) and the vendor-screening request (line 223) gain a note on scope; both teams' sides change (Management and Business Support maps), so this needs agreement from `mgmt-shared-operations`, `bss-procurement-advisory` and `mgmt-risk-compliance`.
- Domain-map text: none, unless The Board wants "team vendors" defined there.

**Cross-team conflicts.** None found against `mgmt-risk-compliance`, `bss-legal` or `mgmt-shared-operations` on the answer. `mgmt-shared-operations` could not live with signing before an accepted supplier risk, which the proposal respects for shared vendors only; if it wants the condition on team vendors too, it conflicts with the proposal and with `mgmt-risk-compliance`'s round 2 answer. This would change a specification's outcome (a team's purchase could be blocked or not). I do not pick a winner.
