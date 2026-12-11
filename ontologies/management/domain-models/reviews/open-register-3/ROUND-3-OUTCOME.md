---
id: mgmt:review/open-register-3-round-3-outcome
status: draft
owner: Management Team
---

# Third open register: round 3 outcome

Round 3 (`ROUND-3.md`) asked 13 agents about the two items still disputed after round 2 and the confirmations still owed. **Everything is settled by consent.** No team item goes to The Board as a disagreement. Two items still need The Board's confirmation because they change a specification's outcome (marked below). Answers are in `round-3/`.

## Settled

| Id | Settled answer | Agents consenting |
| --- | --- | --- |
| R3-1 mgmt3-044 | Keep `mgmt.undecided.vendor-issue-to-claim-handover`, narrowed to "it is not defined when a vendor issue, or a finding that a supplier owes the corporation, becomes a claim; the hand-over once it is one is decided (C-19)". It is raised by `lawsuit-and-claim-intake`, `supplier-claim-pursuit` and any other citing file with the same open point, and not by `financial-fraud-investigation`. The code retires when the point is set and every citation is removed in the same apply. **For the apply:** remove the fraud investigation's citations in `knowledge-catalog/capabilities/financial-fraud-investigation.md` (open question 5), `knowledge-catalog/contracts/financial-fraud-investigation.md` (lines 77 and 85), `tools/operations/financial-fraud-investigation.yaml` (line 144), `domain-models/competency-questions.md` (line 2317) and `errors.md`. When a vendor issue becomes a claim stays open as a policy point. | `mgmt-shared-operations`, `mgmt-finance-investor-relations`, `mgmt-risk-compliance` |
| R3-2 Conflict A5, pt3-047 `containment-decision-side` | Option (a): "The team's Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm, and tells Security operations in the same step; it keeps the evidence (logs are not wiped). The team does not wait for Security operations before acting to stop harm that is happening now. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's and are carried out jointly with the team in its product. A team that disagrees uses Security incident escalation, and the decision stands in the meantime." `bss-data-management-security` objected to option (b); `pt-product-development` can live with (a). **The Board confirms** (it changes the outcome of `incident-response`). | `pt-product-development`, `bss-data-management-security` |
| pt3-032 | Add the Product Team row Purchasing & outside services → DevOps, "the decision to leave the vendor (the approved vendor exit plan)", one-way. | `pt-finance`, `pt-product-development` |
| pt3-033 | Write the optional input row on `architecture-and-framework-selection` (links to the domain decision records the choice rests on). | `pt-product-ontology` |
| tech3-034 | Two-way Technical row: Generalization & validation to a willing Product Team's SRE sandbox (the item out, the outcome back), at that team's choice. | `pt-product-development`, `pt-product-evolution` |
| tech3-036 | New Technical row Ontology engineering methods → a Product Team subdomain carrying the correction method. **Use the event id as written in round 2:** `tech:event/ontology-rule-correction-method/method-version-approved` (`ROUND-3.md` misspelt it). | `pt-product-ontology` |
| tech3-041 | Keep the id `tech.not-ready.transfer-selection-not-received` and reword it to "no agreed move received". Noted: it overlaps `tech.not-ready.member-not-selected-by-receiving-team`; a later merge is possible. | `tech-team-management`, `tech-talent-development` |
| pt3-047 `capacity-cost-tracking-source-undefined` | As in `ROUND-2-OUTCOME.md` 2.2. | `pt-finance` |
| pt3-047 `failed-migration-or-unaccepted-setup` | As in 2.2: a failed or declined migration is rolled back and nothing goes live; the next step with the customer stays in Customer onboarding & education. How long an unaccepted environment is kept is retention content (P). | `pt-customer-experience`, `bss-data-management-security` |
| pt3-047 `incident-referral-handover-not-agreed` | As in 2.2. | `pt-management` |
| pt3-047 `data-loss-security-cause-handling`, `test-data-from-customer-or-production` | As in 2.2. | `bss-data-management-security` |
| pt3-048 `subscription-change-handover-not-agreed` | Widen row 112; narrow the code to the wind-down or hand-over half. Noted by `pt-product-evolution`: if the off-boarding row (line 100) and row 112 already carry each subscription's end at a retirement, the code covers only a hand-over to another team; if the apply does not settle that, park it in the Product Team domain map's open questions. | `pt-customer-experience`, `pt-product-evolution` |
| pt3-037 | The consumer is the operation `record-management-answer`, not the capability. | `pt-management` |
| pt3-048 billing row | Add the row Revenue collection & billing operations → Business analytics with `mgmt-finance-investor-relations`' wording ("billing and revenue data for the team's own product only … read-only; not the booked revenue … customer personal data only as Business Support's privacy policy allows"). Notes, not conditions: billed and collected amounts will differ from booked revenue in a period; the privacy policy should say payment card data does not pass on this row. | `pt-go-to-market`, `bss-data-management-security`, `bss-financial-advisory` |

## Still open

None among the team items. The policy (P), role (R) and evidence (E) items go to The Board in `CHOICES.md`.
