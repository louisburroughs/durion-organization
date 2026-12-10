---
id: mgmt:domain-model/review/open-register-2/round-2/pt-product-development
status: draft
owner: Durion Product Team (Product Development)
---

# Round 2: pt-product-development

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt2-017 | Can live with | candidate, with either parenthesis | Close reading: I can live with the merged wording. The parenthesis and the capability named in `team-risk-reporting` ("DevOps, through the existing row" becomes the named capability on the new row) follow whichever capability pt2-036 settles on, so "(from release deployment)" is acceptable if pt2-036 lands on A. |
| pt2-032 | Can live with | candidate | It is my round 1 Proposal, and `pt-go-to-market` gives the same fields for the Pricing & subscriptions side; the route stays as FINAL-SET pt-052 settled (the `requires` edge, no new row). The stale "SRE -> Pricing & subscriptions" row is noted under Cross-team conflicts, not a condition. |
| pt2-036 | Can live with | B preferred; can live with A | B names `release-planning-and-rollback`, which "weighs deployment risk" (graph description), while `release-deployment` is deterministic. I can live with A because `release-deployment` already carries the "Delivery risk" output row (its contract), provided that row is rerouted to `team-risk-reporting` and its open question 2 closed by pt-029; under either option add the `basis` (FINAL-SET pt-029) and note "An input to the team's risk report." to both edges. |
| pt2-050 | Can live with | candidate | Close reading: I can live with it as agreed. Matches my round 1 answer: row at Product Team context map line 95 (Product Evolution 3), "open register pt-053" added to its source, and the entry set stays with Product Development because the capability is `part_of` `pt:subdomain/product-engineering`. |
| bss2-014 | Can live with | candidate (B) | Two stores with one named holder each follows FINAL-SET bss-061 (Board choice) and Conflict 24 / FINAL-SET pt-010; the glossary and contract open question 7 changes are mine and are in the wording. |
| tech2-032 | Can live with | candidate (A) | Pipelines sit in DevOps (domain map) and the row "pipeline tooling, CI checks" exists in both maps; contract guarantee 5 (DPT 4) already says so. Who runs the check stays a role question. |
| pt2-011 | Can live with | candidate | It is my round 1 wording on the Product Team side and rests on Management contract guarantee 9 and operation `record-emergency-closure`; rule mgmt-099 lets the code leave this contract once nothing here uses it. |
| pt2-047 | Can live with | B preferred; can live with A, with one added clause | A is a literal reading of FINAL-SET bss-039 (my own earlier answer), and both options keep disposal inside Product Development. To live with A, add: "Before an agent-log entry is disposed of, `pt:capability/production-ai-agent-oversight` confirms that no open AI-agent incident or review still needs it", so the oversight contract's guarantees 3 to 5 become that input rather than being dropped (otherwise the trail could be disposed of under an open incident). |
| pt2-051 | Can live with | candidate (A) | `vendor-data-recovery` sits in DevOps (FINAL-SET bss-037) and its accountable role is already on stage 4; `customer-environment-and-data-migration` sets up a new customer's environment and does not belong there. `pt-finance` owns the journey. |

## Cross-team conflicts

- pt2-036 (reported by `pt-management`): `pt:capability/release-deployment` still `relates_to` `mgmt:subdomain/enterprise-risk` ("destination of delivery risk"), and the cross-domain contract `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` still exists, although after leftover L3 and FINAL-SET pt-029 delivery risk reaches Enterprise risk only inside the team's risk report. **Proposal:** remove that `relates_to` edge and retire or rewrite that contract as pt-032 did for `financial-risk-reporting`; needs agreement from `mgmt-risk-compliance`. It changes no journey stage, owner or outcome beyond the stage 7 gap "What delivery risk is reported to Enterprise risk, and when", which pt-029 already answers; park it in the Product Team domain map's open questions if not taken up.
- pt2-032 (Product Team only, not cross-team): the Product Team context map still carries "SRE -> Pricing & subscriptions: Confirmation that a plan's service levels can be delivered" (Go-to-Market 6) against FINAL-SET pt-052; work for `context-map-cartographer`. Changes none; park in the Product Team domain map's open questions.
- pt2-011: the Management cross-domain contract `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` still marks the closure row "Open"; `mgmt-risk-compliance`'s file. Changes none.
