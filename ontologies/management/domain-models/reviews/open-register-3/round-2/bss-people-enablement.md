---
id: mgmt:review/open-register-3-round-2/bss-people-enablement
status: draft
owner: Business Support Team
---

# Round 2: bss-people-enablement

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss3-022 | Can live with | A (preferred); B only with the wording change shown | Our capability still cites one of the five codes: `record-signed-contract` in `bss/tools/operations/recruiting-partner-engagement-support.yaml` and the error table of `recruiting-partner-engagement-support.md` use `bss.not-found.no-vendor-check-result`, so a partner who will handle personal data is not engaged without a check. Under B I can live with it only if the same apply re-points that citation to a named code that keeps the same meaning ("no signed-off vendor check result exists"); retiring it with no replacement would leave our engagement step with no way to refuse. |
| bss3-024 | Can live with | candidate | The event `vendor-assessment-result-approved`, added read-only to the existing vendor security requirements contract, is what our recruiting-partner capabilities need to consume, and it is the event our wording for bss3-025 relies on. It keeps the check a conditional input, not an approval gate on the team. |
| bss3-025 | Can live with | candidate | This is our round-1 answer: the check results go back to the requesting team in the same hand-back as the fitting partners, as passed, not passed or not yet done, with no assessment detail. It needs consent from `bss-data-management-security` and `pt-management`; I would change it only if they need the result as a separate message. |
| bss3-026 | Can live with | candidate (B) | Our round-1 answer: "the search's stage before the check at stage 3" holds in both journeys that use the edge (`recruiting-partner-engagement` and `recruiting-partner-sourcing-advice`), where "Stage 2 before stage 3" holds in only one. |
| bss3-027 | Can live with | candidate | Our round-1 answer: reuse `pt:event/member-selection-and-hiring/hiring-ended` with a reason (option B of pt3-036), and start non-hire record retention when that event arrives, whatever the reason. It depends on `pt-management` accepting a reason on the event (conflict B6); if it prefers a separate event, I can live with that too, since only the event id our `non-hire-record-disposal` consumes would change. The retention period itself is not answered here (bss3-089, E). |
| bss3-028 | Can live with | candidate | Our round-1 answer: each team asks for screening or training from its own selection capability with its own events, as the Product Team does under Q-112, and Business Support approves nothing about the request (it enables rather than gates). It needs consent from `bss-team-management`, `tech-team-management` and `mgmt-team-management` for their own selection capabilities. |

## Cross-team conflicts

- **B6 (bss3-027, pt3-036, open question 8 of `pt:catalog/contract/member-selection-and-hiring`).** Our candidate assumes `pt-management` accepts a reason on `hiring-ended`. This is not a contradiction yet, only a dependency. If `pt-management` chooses a separate event, the only change is the event id that `bss:capability/non-hire-record-disposal` consumes. It changes no journey's stages, no capability's owner and no specification's outcome. If it stays open, park it in the Business Support domain map's open questions (`ontologies/business-support/domain-models/domain-map.md`).
- **B2 (outside-buying limits).** I am named here, but the figures are policy content (P) waiting on mgmt3-075. I give no figure. I ask only that whatever limit applies to engaging a recruiting partner is the same one Procurement Advisory applies.
