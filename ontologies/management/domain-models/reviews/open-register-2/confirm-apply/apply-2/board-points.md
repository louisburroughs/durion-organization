# Board points D-01 to D-13: what was applied (10 December 2026)

Source: `BOARD-ANSWERS.md`, "Points to confirm after the second apply".

## Applied
- D-01: Product Team graph, `pt:journey/emergency-referral` stage 4 now `uses` `pt:capability/incident-intake-and-reporting`; "Used by" and open question 7 updated in both entries.
- D-02: `own-deadlock-handling` contract (error row, open question 6). The guarantees are not reworded; the Management domain map's open question 13 does not hold this point.
- D-03: outcome of `bss:journey/unresolved-issue-escalation` and `tech:journey/unresolved-issue-escalation` (C-32 wording).
- D-04: stage 5 of `mgmt:journey/mgmt-key-person-dependency` renamed, the risk register `uses` edge and the risk officer role removed, `hands_to` changed.
- D-05: `termination-decision/notify-team-of-case-start` (kind event, verb notify, human-only), `offboarding/record-device-not-returned-decision`, `team-vendor-management/record-vendor-review` (with a consumed event entry). Open.
- D-06: three Management edges and one Product Team edge (`condition: only above the outside-buying limit`).
- D-07: branch `above-limit-purchase` and branched `uses` edge in the Product Team graph; stage 4 gap; entry "Used by".
- D-13: branch `above-limit-price` and branched `uses` edge on `pt:journey/price-and-plan-change`, stage 4 gap, entry "Used by" (same pattern as D-07).
- D-08: context-map rows (Management, Product Team, Business Support). The Pricing drop was already in place.
- D-09: nothing to change. D-10: errors.md, contract, tool design. D-11: two rows in the Technical context map.
- Decisions rows added to each team's `decisions-steward-survey.md`.

## Not applied, or left open
- D-12 stays open.
- D-11 retirement: `tech.undecided.experiment-findings-handover-not-agreed` is still cited by `practical-experimentation` (contract error table, open question 3, tool design); no replacement is named, so it is not retired.
- D-05: no event is written for the two Management operations (no cross-domain contract exists); the context-map rows for the device-not-returned decision are not drawn; the Management and Product Team contracts and entries were not changed beyond the termination contract's open question 6 (record-vendor-review uses existing guarantee 4). The D-05 output receivers for non-Management teams are listed as `responsibilities-tmlus` of each team.
- D-04: the stage 5 gap was kept as already worded; whether `aggregate-people-risk-reporting` stays is for `mgmt-human-resources`.
- D-02: nothing recorded in the domain map's open question 13 (it did not hold the point).
- D-07: stage-4 variant roles from the proposal were not added (no roles, as instructed).
