---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/bss-service-management
status: draft
owner: Management Team (Governance)
---

# Apply 2, step 1: `bss-service-management` (Service Management, Business Support Team)

10 December 2026. Carries the second confirmation cycle into the Service Management domain's own files only, from [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md) and [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md). Items that touch this domain: Q-051 points (4) and (5) (W-65), Q-110 (W-54), Q-111 (W-55), C-11 item 5 (Q-081), and C-21 and C-22 as background (Q-075, owned by `mgmt-shared-operations`). Also row 23 of `../mgmt-strategy-governance.md` and the `service-agreement-changed` row of `../mgmt-shared-operations.md`, which are the same as Q-051 (4) and (5). Q-014, Q-047, Q-126 and Q-130 (round 2 and 3 items on which this agent stood aside) touch no Service Management file. No C-xx choice adds a capability, an operation or a journey stage in this domain. Nothing invented; the graph, `errors.md`, glossaries, domain map, decisions files and context maps are not edited here. The checks were not run from this pass (no shell); the steward's run covers them.

## Changed

**Q-051 (4): `limits-set` consumed by `publish-limits`**
- `ontologies/business-support/tools/operations/delegated-limits-publication.yaml`: new `events` entry, `consumes` `mgmt:event/delegated-limit-setting/limits-set`, cross-domain contract `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits`, counterpart `mgmt:subdomain/governance`, operation `bss:operation/delegated-limits-publication/publish-limits`. Input note of "The limit as set" and the `publish-limits` open note reworded (the message from Governance is settled; the values stay open). The open question "an input fact, not a consumed event" is replaced by a settled note. The stale point 23 note is marked closed (`pt:tools/operations/product-purchasing` already consumes `published-limits`).
- `ontologies/business-support/knowledge-catalog/contracts/delegated-limits-publication.md`: the input row, precondition 2, Links and open question 2 (closed) now name the Management cross-domain contract and the event; open question 8 (point 23) closed.
- `ontologies/business-support/knowledge-catalog/capabilities/delegated-limits-publication.md`: open question 8 closed.

**Q-051 (5) and Q-111: `service-agreement-changed` consumed by `propose-service-level`; provisional levels for any service**
- `ontologies/business-support/tools/operations/service-level-definition.yaml`: new `events` entry, `consumes` `mgmt:event/service-agreement-management/service-agreement-changed`, cross-domain contract `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`, counterpart `mgmt:subdomain/shared-services-management`, operation `bss:operation/service-level-definition/propose-service-level`. `record-service-level` keeps the agreement as an input fact and consumes no event (its input note says so). The outdated note "the Management row has no cross-domain contract" is replaced. `bss.undecided.service-level-without-service-agreement` removed from the `errors` of `propose-service-level`, `record-service-level` and `publish-service-level`; guarantees 10 and 11 added to the operations; input notes and open notes reworded (any service may be published provisional; which role marks a level agreed is a role question). No new operation and no approval step (Q-111).
- `ontologies/business-support/knowledge-catalog/contracts/service-level-definition.md`: sources; input row for the service agreement (event and contract named; any service may be provisional); precondition 3 widened to any Business Support service and to a level the Technical Team drafts; guarantee 8 widened the same way; new guarantee 10 (on a changed agreement a level is proposed against the agreement in force and recorded without the provisional mark, through the existing path, no new approval; guarantee 2 applies from then on) and guarantee 11 (a provisional level describes the service offered and never makes a Technical Team method or tooling binding on a team); the error row for `service-level-without-service-agreement` removed, with a "settled and no longer raised" note; Links name the Management cross-domain contract; open question 2 closed (what stays open: the role, and a first agreement has no event yet); open question 3 records C-21 and C-22 without saying which event carries a renewal or realignment; open question 8 notes `tech-experimentation-innovation`'s round-2 agreement.
- `ontologies/business-support/knowledge-catalog/capabilities/service-level-definition.md`: sources; Exceptions widened to any service (Q-111) with the changed-agreement path, the open-exception bullet for other services removed; open questions 2 and 8 closed; open question 3 records C-21 and C-22.
- `ontologies/business-support/knowledge-catalog/specifications/service-level-definition.feature`: header (sources, scope, "Not covered") updated; three scenarios added that restate the Q-111 wording only: "Any service's level may be published provisional before its service agreement is in force", "A changed service agreement brings a provisional level into step with it", "A provisional service level makes nothing binding on a team". Scenario count +3 (7 to 10).

**Q-110: usage records and reports hold no personal data**
- "subject to confirmation by Data Management & Security" removed, with both conditions written in (the requester's name and the request as the team worded it are never copied into a usage record or report; small-team counts follow the data classification, policy content still open), in:
  - `ontologies/business-support/knowledge-catalog/capabilities/service-usage-recording.md` (Exceptions, Personal data, open question 8 closed);
  - `ontologies/business-support/knowledge-catalog/contracts/service-usage-recording.md` (output row, guarantee 8, open question 6);
  - `ontologies/business-support/tools/operations/service-usage-recording.yaml` (open question);
  - `ontologies/business-support/knowledge-catalog/capabilities/team-usage-reporting.md` (Exceptions, Personal data);
  - `ontologies/business-support/knowledge-catalog/contracts/team-usage-reporting.md` (input row, guarantee 8, the confidential-service error row narrowed to small-team counts, open question 5 closed);
  - `ontologies/business-support/tools/operations/team-usage-reporting.yaml` (input note, open notes, open question on personal data settled);
  - `ontologies/business-support/knowledge-catalog/contracts/service-usage-demand-reporting-to-team-budget-pl-usage-reports.md` (open question 4 closed).
- `bss.undecided.usage-report-readers`: already retired in `errors.md` (Confirmation 16); no contract or tool design in this domain cites it. The two "is to be retired" sentences now say it is retired.
- `bss.undecided.confidential-service-use-in-usage-report` stays open, narrowed in the contract text to the small-team rule (Q-110).

**C-11 item 5 (Q-081): receiving subdomain of usage reports confirmed**
- `ontologies/business-support/tools/operations/team-usage-reporting.yaml`: `issue-usage-report` gains three outputs "The usage report" to `bss:subdomain/team-budget-profit-share-allocation`, `tech:subdomain/team-budget-profit-share-allocation` and `mgmt:subdomain/team-budget` (no event and no cross-domain contract for them yet); open notes and open question reworded; the stale point 23 note is marked closed (`pt:tools/operations/budget-tracking-and-variance` already consumes `usage-report`).
- `ontologies/business-support/knowledge-catalog/contracts/team-usage-reporting.md` (output row, open question 2), `.../capabilities/team-usage-reporting.md` (Exceptions, open question 2) and the cross-domain contract (open questions 5 and 6): the rows are drawn and the receiving subdomain confirmed; what stays open is a cross-domain contract for the three teams.

## Graph changes needed

- None required by a source. No capability, journey stage, owner or mode in Service Management changes.
- For the Business Support steward, only if wanted (no source names them; not asked): `relates_to` edges from `bss:capability/team-usage-reporting` to `bss:subdomain/team-budget-profit-share-allocation`, `tech:subdomain/team-budget-profit-share-allocation` and `mgmt:subdomain/team-budget`, role "destination of the usage reports", mirroring the existing edge to `pt:subdomain/team-budget-pl`, now that C-11 item 5 confirms the receiving subdomain.

## Error codes needed

- **Retire (proposed reading of W-55, steward to confirm):** `bss.undecided.service-level-without-service-agreement`. W-55 says "reword the code"; Q-111 decides every case the code covered (any service's level is published provisional; once the agreement is in force the decline `bss.declined.service-level-out-of-step-with-agreement` applies), and what is left (which role marks a level agreed) is a role question, not an error. After this pass no contract or tool design cites it (it was cited only by `service-level-definition`). Replacement: none; source Q-111, second confirmation cycle, 10 December 2026. If the steward reads "reword" as keeping the code, there is no case left in this domain that raises it, so it would need a new meaning from a source.
- **Already retired, nothing to do:** `bss.undecided.usage-report-readers` (Confirmation 16; Q-110 confirms).
- **Keep open:** `bss.undecided.confidential-service-use-in-usage-report` (until the rule on small-team counts exists; Q-110). Its `errors.md` meaning may be narrowed to "how counts of a confidential service that could point to one person in a small team are shown" (the steward's choice).
- No code to add or widen.

## Context-map links implied

- C-11 item 5 (Q-081), all three rows already drawn; remove "receiving subdomain to be confirmed" (cartographer):
  - Business Support map line 136 (inside the team): Service usage & demand reporting to Team budget & profit-share allocation (`bss:subdomain/team-budget-profit-share-allocation`), "usage reports, counted per team and per service only (no named individuals)".
  - Business Support map line 314 and Technical map line 249: Service usage & demand reporting to Team budget & profit-share allocation (`tech:subdomain/team-budget-profit-share-allocation`), usage reports, out to the team.
  - Business Support map line 397 and Management map line 410: Service usage & demand reporting to Team budget & profit-share allocation (`mgmt:subdomain/team-budget`), usage reports, out to the team.
- No new row. Q-051 (4) and (5) ride on existing rows ("limits: outside buying, signature, pricing | Into Business Support" and "service agreements | Two-way").

## Other domains' files

- `mgmt-shared-operations`, `ontologies/management/knowledge-catalog/contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md`: name `bss:operation/service-level-definition/propose-service-level` as the receiver of `service-agreement-changed` (Q-051 (5)); open question 4 (service standards) is answered by C-22 on `tech-experimentation-innovation`'s condition, theirs to word. `ontologies/management/tools/operations/service-agreement-management.yaml` open question 1: a first-agreement operation and event (W-55; and the renewal and realignment operations of Proposal 21(f) after C-21 and C-22) are work in Shared services management; once one exists, `bss-service-management` names its receiving operation (expected `propose-service-level`, to be agreed then).
- `mgmt-strategy-governance`, `ontologies/management/knowledge-catalog/contracts/governance-to-service-catalog-service-levels-delegated-limits.md`: may name `bss:operation/delegated-limits-publication/publish-limits` as the receiver of `limits-set` (Q-051 (4); row 23 of its notes).
- Business Support steward: `ontologies/business-support/domain-models/competency-questions.md` line 373 and `decisions-steward-survey.md` line 179 still say "subject to confirmation by Data Management & Security"; the decisions file gets the Q-110 row in the new section, and the competency question is for retest.

## Open points

- Which role marks a provisional level agreed, and which roles of the Technical, Management and Business Support Teams read usage reports: role questions, Management open question 13 (R).
- How small-team counts are shown in a usage report: policy content for Data Management & Security (P; Data Management & Security 18).
- No cross-domain contract carries usage reports to the Business Support, Technical or Management Teams' Team budget & profit-share allocation; the event `usage-report` still names the Product Team as counterpart only.
- A first service agreement has no event; until Shared services management writes one, only a changed agreement reaches `propose-service-level`.
- Which Technical Team subdomain drafts a Technical service's levels (bss2-056) stays open.
- `../pt-go-to-market.md`: if a contract request ever goes through Service request intake (its open question 3), `service-request-intake.yaml` would consume `pt:event/opportunity-management/contract-request-and-deal-facts`; not decided, nothing applied.
- Not run: `validate_catalog.py`, `validate_tools.py`, `generate_tools.py`, `generate_catalog_index.py` (no shell in this pass). The new `issue-usage-report` outputs and the two consumed events should be checked there.
