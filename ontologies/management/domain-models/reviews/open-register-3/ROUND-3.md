---
id: mgmt:review/open-register-3-round-3
status: draft
owner: Management Team
---

# Third open register: round 3 (the last consent round)

Round 2 settled almost everything (`ROUND-2-OUTCOME.md`). This round covers only what is left: two items with an objection, and confirmations that named agents have not yet given. After this round, anything still open goes to The Board.

## What you do

Find every item below that names you. For each, answer in the same way as round 2 (`ROUND-2-BRIEF.md`): **Can live with** the wording, **Objection** (say exactly why and what wording you could live with), or **Stand aside**. Read the item's full text in `ROUND-2-OUTCOME.md` (section 3 or 4) and, where needed, in `ROUND-2.md` and `round-1/` or `round-2/`. Don't answer policy content (figures, periods, rule text) or role questions. Write `round-3/<your-agent-name>.md` with front matter (`id: mgmt:review/open-register-3-round-3/<agent>`, `status: draft`, `owner: <team>`) and the table `| Id | Response | Wording | Reason |`. Edit no other file.

## Items with an objection

### R3-1 mgmt3-044: `mgmt.undecided.vendor-issue-to-claim-handover`

**Candidate wording** (built from the two objectors' own conditions; full text in `ROUND-2-OUTCOME.md`, section 3): keep the code, narrowed to "it is not defined when a vendor issue, or a finding that a supplier owes the corporation, becomes a claim; the hand-over once it is one is decided (C-19)". It is raised by `lawsuit-and-claim-intake`, `supplier-claim-pursuit` and any other citing file with the same open point, and **not** by `financial-fraud-investigation`, whose citation is removed. The code retires when the point at which a vendor issue becomes a claim is set and every citation is removed in the same apply.

**Answer:** `mgmt-shared-operations`, `mgmt-finance-investor-relations`, `mgmt-risk-compliance`.

### R3-2 Conflict A5 and pt3-047 `containment-decision-side`: who decides containment that takes a product offline

**Candidate wording:** "The team's Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm, and tells Security operations in the same step; it keeps the evidence (logs are not wiped). The team does not wait for Security operations before acting to stop harm that is happening now. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's and are carried out jointly with the team in its product. A team that disagrees uses Security incident escalation, and the decision stands in the meantime."

The open point is the words "are the Security incident responder's" against "are agreed with Security operations". Say which you can live with: (a) as written, (b) "are agreed with Security operations", or both.

**Answer:** `pt-product-development`, `bss-data-management-security`.

## Confirmations still to give

Each was agreed in round 1 by one agent, and another agent named here has not yet consented. Wording is in `ROUND-2.md` (search the id).

| Id | What to confirm | Answer |
| --- | --- | --- |
| pt3-032 | Add the Product Team row Purchasing & outside services → DevOps, "the decision to leave the vendor (the approved vendor exit plan)", one-way | `pt-finance`, `pt-product-development` |
| pt3-033 | Write the optional input row on `architecture-and-framework-selection`: links to the domain decision records the choice rests on, from Domain modeling & context mapping | `pt-product-ontology` |
| tech3-034 | Two-way Technical row: Generalization & validation to a willing Product Team's SRE sandbox (the item out, the outcome back), at that team's choice | `pt-product-development`, `pt-product-evolution` |
| tech3-036 | New Technical row Ontology engineering methods → a Product Team subdomain carrying the method for correcting a wrong catalog entry, with event `tech:event/ontology-rule-correction-method-version-approved` | `pt-product-ontology` |
| tech3-041 | `tech-team-management`'s Proposal: keep the id `tech.not-ready.transfer-selection-not-received` and reword it to mean "no agreed move received", to match the `member-transfer-handover` contract after C-29 | `tech-talent-development` |
| pt3-047 `capacity-cost-tracking-source-undefined` | The per-code disposition in `ROUND-2-OUTCOME.md` section 2.2 | `pt-finance` |
| pt3-047 `failed-migration-or-unaccepted-setup` | As above | `pt-customer-experience`, `bss-data-management-security` |
| pt3-047 `incident-referral-handover-not-agreed` | As above | `pt-management` |
| pt3-047 `data-loss-security-cause-handling` and `test-data-from-customer-or-production` | As above | `bss-data-management-security` |
| pt3-048 `subscription-change-handover-not-agreed` | As above | `pt-customer-experience`, `pt-product-evolution` |
| pt3-037 | `pt-product-development`'s wording fix: the consumer is the operation `record-management-answer`, not the capability | `pt-management` |
| pt3-048 billing row | `mgmt-finance-investor-relations`' Proposal for the row Revenue collection & billing operations → Business analytics (`ROUND-2-OUTCOME.md`, section 4) | `pt-go-to-market`, `bss-data-management-security`, `bss-financial-advisory` |
