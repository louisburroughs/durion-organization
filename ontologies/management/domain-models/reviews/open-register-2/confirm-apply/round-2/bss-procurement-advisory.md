---
id: mgmt:review/open-register-2-confirm-round-2-bss-procurement-advisory
status: draft
owner: bss-procurement-advisory
---

# Round 2: bss-procurement-advisory

Procurement Advisory (Sourcing & purchasing advice, Vendor management advice) responds to the items [`../ROUND-2.md`](../ROUND-2.md) lists for it, following [`../ROUND-2-BRIEF.md`](../ROUND-2-BRIEF.md). Read alongside: this agent's round-1 file [`../round-1/bss-procurement-advisory.md`](../round-1/bss-procurement-advisory.md) and the round-1 files of `bss-data-management-security`, `bss-people-enablement`, `bss-legal` and `pt-finance`. No other file was edited. No policy content (figures, limits, periods or rule text) is given.

Items: Q-014, Q-047, Q-052, Q-067, Q-100, Q-101, Q-105, Q-126, Q-130. **No objection on any of them.**

| Item | Status in ROUND-2 | Response |
| --- | --- | --- |
| Q-014 | Not a team question | **Stand aside.** No Procurement Advisory code is involved. It stays with The Board as collated. |
| Q-047 | Agreed | **Stand aside.** None of the codes is Procurement Advisory's. |
| Q-052 | Agreed | **Can live with** the candidate wording. See the note below. |
| Q-067 | Agreed | **Can live with** the candidate wording (the rule: existing `uses` edges to `vendor-security-requirements-guidance` stay; a `uses` edge to `bss:capability/vendor-security-requirements` is added where a stage carries out the check; ordering edges move to the capability that holds the check; nothing is applied until Q-100 is agreed). See the note below. |
| Q-100 | Agreed | **Can live with** option (a), including `bss-data-management-security`'s read-only addition and the new row. See the note below. |
| Q-101 | Differ | **Can live with A or B.** See the note below. |
| Q-105 | Agreed | **Can live with** the candidate wording. See the note below. |
| Q-126 | Agreed | **Stand aside.** None of the codes is Procurement Advisory's. |
| Q-130 | Agreed | **Stand aside.** None of the codes is Procurement Advisory's. |

## Notes

### Q-100

The read-only addition proposed by `bss-data-management-security` keeps `read-vendor-check-result` in `vendor-security-requirements-guidance`. It is a query that lets Vendor management advice explain the signed-off result to a team. In round 1 I proposed removing that operation, but keeping it is not wrong for this domain, because it never produces, approves or declines a result. That leaves one approval, in Security policy & risk, and no relay or gate here. The new two-way row, Product Team Purchasing & outside services to Security policy & risk ("request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase"), answers my round-1 need 2. It still needs agreement from `pt-finance`, and the cartographer draws it.

Two points follow, and neither is an objection:

- **The check codes.** `bss-data-management-security` uses its own decline code (`bss.declined.vendor-assessment-result-not-accepted`). So the six check codes cited only by the removed operations retire with them.
- **The mode change.** My round-1 Proposal stands only as a Proposal for the steward: with only explanation and a read left, the capability's mode would move from AI-led and human-approved to AI-autonomous.

### Q-067

The candidate wording matches my round-1 rule. `bss-data-management-security`'s point 5 leaves the stage-order edges from `sourcing-options-advice` and `recruiting-partner-search` to the guidance in place, which is compatible with what I wrote. My added edge, `bss:capability/sourcing-options-advice` `precedes` `bss:capability/vendor-security-requirements`, can be applied with the rest or left for the steward. I don't insist on it.

The edges in other agents' graphs or from their capabilities still need their agreement:

- `pt-finance`;
- `bss-marketing-analytics-enablement`;
- `tech-experimentation-innovation`;
- `bss-people-enablement`.

### Q-052

I accept the operations `pt-finance` chose (its Q-053 rows 1, 6, 8 to 14), including the one that differs from my round-1 pointer. `budget-and-limit-guidance` goes to `pt:operation/product-purchasing/check-purchase-fit`, not to `operating-budget-planning`. The emitter's counterpart is Purchasing & outside services, so `pt-finance`'s reading is the better one. Two more points:

- **The vendor check result.** Under Q-100 (a), `vendor-check-result` is replaced by Security policy & risk's signed-off result. `pt-finance` keeps the same receiving operation (`outside-service-contracting/request-contract`), and I can live with that.
- **Renewal advice.** The renewal half of `renewal-and-exit-advice` has no consumer until `pt.undecided.vendor-renewal-decision-route` (a role question) is settled. Until then, the "emitted, not consumed" warning on that half is intended.

### Q-101

Both options keep the security and privacy checks before the decision to adopt and the purchase. Neither puts Vendor management advice in the path as a gate: under both it helps on request. The stage order and the meaning of the fit judgment belong to `bss-people-enablement` and `bss-data-management-security`, so I take no side between A and B.

### Q-105

`bss-legal` asked me to agree that Procurement Advisory's sourcing advice is on request, not a gate, on this route. I agree. Procurement Advisory buys nothing and confirms no spend.

On `bss-legal`'s alternative (Procurement in the Management Team holds the one counsel relationship), I stand aside. It is for `mgmt-shared-operations` and `mgmt-risk-compliance`. If any agent reads either version as moving a buying responsibility between teams, it goes to The Board. Which role buys is still role question bss-014.

## Cross-team conflicts

None new.
