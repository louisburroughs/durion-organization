---
id: mgmt:review/open-register-5-round-2/bss-procurement-advisory
status: draft
owner: Business Support Team
---

# Round 2: bss-procurement-advisory

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-027 | Can live with | (a), with `mgmt-shared-operations`'s condition: use arrives on "Payables → Procurement" only if a payment record carries the vendor and the kind of service; if not, use is reported on the request row. | It is my round 1 answer. P-16 counts a second team "of any Durion team", and Payables already sees every team's own purchases. Sourcing & purchasing advice carries nothing, so advice stays out of the path (enables, not gates). Whether the record carries the kind of service is for `mgmt-finance-investor-relations` to confirm. |
| mgmt5-028 | Can live with | (a), with `mgmt-shared-operations`'s Proposal: `record-shared-vendor-listing` emits `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` (vendor and kind of service, no personal data) to Product Teams, to Sourcing & purchasing advice on the row already drawn, and to Component sourcing on a new row. | Once the id is agreed, this domain adds the matching `consumes` entry on `issue-sourcing-options` in `sourcing-options-advice.yaml` (apply-4 Open points 5); the advice reads the list and decides nothing (P-16 A). The Technical row is for `tech-team-management` and the cartographer. |
| bss5-049 | Can live with | Remove the edge to `mgmt:capability/team-spending-decisions`. Keep `above-limit-purchase-decision` as the decision and `above-limit-contract-signature` beside it as the step that follows. I drop my round 1 note "only where the contract also exceeds the signature limit" and take `mgmt-strategy-governance`'s wording. | All three answers agree on the edges; only the note differs. P-31 sets the signature limit within the buying limit (10% of yearly budget, 12 months or less, standard terms), so every purchase above the buying limit also needs signature above the limit, and my "only where" was wrong for this journey. |
| bss5-061 | Can live with | B (`bss-data-management-security`): "An outside business, which may be a sole trader, ... A sole trader is recorded by trading name only." I can also live with A. | B follows a recorded decision: bss4-054 already treats a sole-trader recruiting partner as a vendor named by trading name only (`data-protection-impact-checks.yaml`), so "not recorded" would leave the vendor and privacy checks unsure. B adds no personal data. |
| X3 (bss5-061) | Can live with | Side B, as above. | No conflict remains on my side once I take B. |
| X15 (mgmt5-027) | Can live with | (a); no sides. | P-16 counts any Durion team; option (b) covers Product Teams only. Both answering agents chose (a), so the point is closed if `context-map-cartographer` draws the request row for teams other than Product Teams. |

## Cross-team conflicts

None. A note, not a conflict: `technical/tools/operations/shared-vendor-selection.yaml` and `licence-clearance-record-keeping.yaml` set personal-data flags on the footing that a vendor is an organization. If B is adopted for bss5-061, `tech-architecture-standards` may want to check those flags against "recorded by trading name only". It changes no journey stage, owner or outcome; park it in the Technical domain map's open questions.
