---
id: mgmt:domain-model/review/open-register/apply/bss-people-enablement
status: draft
owner: Management Team (Governance)
---

# Open register apply: bss-people-enablement

Items: bss-030, bss-033, bss-038, bss-041, bss-067 (T rows), and W rows bss-031, bss-032, bss-074, bss-090, bss-103. bss-084 names `bss-coaching-advice` first and is not mine; its `generate_tools.py` run is also needed for this agent's new and changed tool designs. mgmt-073 and mgmt-096 name other agents first; my answer to bss-041 is consistent with them. No shell was available: no validator or generator was run. Paths are under `ontologies/business-support/` unless they say otherwise. P, R and E items were not answered. bss-104 (P, limits for outside buying) was left open.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-030, bss-031 | `knowledge-catalog/capabilities/people-practice-materials-feedback.md` (new) | Entry written: sits in People-practice training & materials; mode ai-assisted, no secondary, in-house; roles; starts and ends; Technical Team collects its own member feedback; stage 1 of `mgmt:journey/hiring-procedure-maintenance` use; open questions. |
| bss-031 | `knowledge-catalog/specifications/people-practice-materials-feedback.feature` (new) | Six scenarios: team feedback, screener feedback, gap identified, trainer decides, precedes alignment, Technical Team's members not collected here. |
| bss-031 | `knowledge-catalog/contracts/people-practice-materials-feedback.md` (new) | Inputs, outputs, two preconditions, four guarantees, error row `bss.undecided.training-gap-not-defined` (settles that code: kept for this contract), related edges (both already in the graph). |
| bss-030, bss-031 | `tools/operations/people-practice-materials-feedback.yaml` (new) | Three operations (record-materials-feedback, record-training-gap, read-materials-feedback); mode ai-assisted, in-house, realization `not_decided`; no approval blocks (not an ai-led-human-approved mode). |
| bss-032, bss-033 | `knowledge-catalog/capabilities/training-provider-review.md` (new) | Entry mirroring Recruiting partner performance review; mode ai-autonomous, secondary deterministic, in-house confirmed; trainer decides; wrong summary corrected, recommendations revisited. |
| bss-032 | `knowledge-catalog/specifications/training-provider-review.feature` (new) | Five scenarios. |
| bss-032 | `knowledge-catalog/contracts/training-provider-review.md` (new) | Contract with five guarantees; four error rows use proposed codes listed below. |
| bss-032, bss-033 | `tools/operations/training-provider-review.yaml` (new) | Four operations (two record, two query); approval after effect by `bss:role/people-practice-trainer`; mode ai-autonomous, in-house; realization `not_decided`. |
| bss-038 | `knowledge-catalog/capabilities/recruiting-partner-performance-review.md` | "Used by" marks the `mgmt:journey/hiring-procedure-maintenance` stage 1 use as replaced; open question 1 states the decision. Source line. |
| bss-031 | `knowledge-catalog/capabilities/onboarding-and-feedback-materials.md` | The "new capability" now links to the feedback entry. Source line. |
| bss-031 | `knowledge-catalog/capabilities/external-training-programme-sourcing.md`, `knowledge-catalog/contracts/external-training-programme-sourcing.md` | "No graph node / no entry yet" replaced by the feedback capability and its documents; `bss.undecided.training-gap-not-defined` now raised by the feedback contract; the provider review edge no longer "proposed". Source lines. |
| bss-041, bss-074 | `knowledge-catalog/capabilities/recruiting-partner-engagement-support.md` | Exception names `bss:capability/vendor-security-requirements` in Security policy & risk and the privacy check in Privacy & data protection. Source lines. |
| bss-041, bss-074 | `knowledge-catalog/contracts/recruiting-partner-engagement-support.md` | Vendor check input from Security policy & risk; related `requires` edge to `bss:capability/vendor-security-requirements`; open question 6 closed (code `bss.declined.recruiting-partner-failed-checks` is defined). Source lines. |
| bss-041, bss-074, bss-090 | `tools/operations/recruiting-partner-engagement-support.yaml` | Vendor check input `from` now `bss:subdomain/security-policy-risk`; failed-check code on record-signed-contract; new operation `request-partner-recheck` (guarantee 7); open question updated. |
| bss-090 | `tools/operations/hiring-and-interviewing-training.yaml`, `tools/operations/onboarding-and-feedback-materials.yaml` | New operation `record-release-under-revision` in each (verb record; approval before effect by the trainer, as the mode requires); open question updated. |
| bss-090 | `knowledge-catalog/contracts/hiring-and-interviewing-training.md`, `knowledge-catalog/contracts/onboarding-and-feedback-materials.md` | Source line; open question 5 of the hiring contract notes the new operation. |
| bss-033 | none | Decision keeps the copied mode; the graph node already holds it. |
| bss-067 | none | Only context-map rows (below); no People Enablement file states the old position. |
| bss-103 | none | The gap is in the graph journey (below); no People Enablement catalog file holds it. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| bss-030 | business-support | On node `bss:capability/people-practice-materials-feedback` (label, description, `part_of` `bss:subdomain/people-practice-training-materials`, `owned_by` `bss:role/people-practice-trainer` already exist) set `props.mode: ai-assisted`, no `mode_secondary`, `props.provider: in-house`, `props.mode_reason: "Feedback collection is routine, but identifying the training gap and what to change needs the people-practice trainer; AI helps and the role decides (open register bss-030)."` Status stays `candidate`. |
| bss-033 | business-support | No change: `bss:capability/training-provider-review` already has mode ai-autonomous, `mode_secondary: [deterministic]`, provider in-house. |
| bss-038 | management | `mgmt:journey/hiring-procedure-maintenance`, stage 1: remove `uses` `bss:capability/recruiting-partner-performance-review`; add `uses` `bss:capability/people-practice-materials-feedback` (stage 1). Drop the stage gap "No capability collects the teams' own feedback on the procedures." for Business Support, Product Team and Management Team feedback. (Owned by `mgmt-human-resources`'s journey; needs agreement from `tech-talent-development` and `bss-service-management`.) |
| bss-038 | technical | Not mine: the Technical Team widens `tech:capability/learning-effectiveness-review` (used at stage 2 of `tech:journey/talent-practice-review`) to collect its own members' feedback. No Business Support node. (`tech-talent-development`) |
| bss-041 | business-support | Add edge `bss:capability/recruiting-partner-engagement-support` `requires` `bss:capability/vendor-security-requirements`. |
| bss-103 | business-support | `bss:journey/external-programme-adoption` stage 1 ("Search for a provider and programme"): drop the `gap` ("Whether Business Support buys for itself ... not stated for this case."). Stage 2 ("Contract with the provider"): add `bss:role/people-practice-trainer`, as in `bss:journey/external-training-programme-adoption` stage 4, as the role that decides fit and buys from the Business Support Team's agreed budget within the Management Team's limits. The decision names the role but not the stage; the purchase stage is read as stage 2 for confirmation. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss-032 | Business Support | `bss.not-ready.training-provider-not-engaged` | Results are offered for a training provider whose programme has not been adopted and bought; nothing is collected or summarised. Used by `bss:catalog/contract/training-provider-review` and its tool design. |
| bss-032 | Business Support | `bss.not-found.no-provider-results-held` | A summary or results are asked for and none are held for the provider; the caller is told, nothing put in their place. Same contract. |
| bss-032 | Business Support | `bss.declined.provider-review-does-not-decide` | The review is asked to adopt, renew or end an arrangement or choose a provider; the people-practice trainer decides. Same contract. |
| bss-032 | Business Support | `bss.undecided.provider-performance-measures` | Results are to be collected or summarised and no measure or collection rule is defined; nothing is summarised on an assumed measure. Same contract. |
| bss-031 | Business Support | `bss.undecided.training-gap-not-defined` | Existing code: change its "Used in" column from `bss:catalog/contract/external-training-programme-sourcing` to `bss:catalog/contract/people-practice-materials-feedback`; the code is kept, not retired. |
| bss-074 | Business Support | `bss.declined.recruiting-partner-failed-checks` | Already defined in `errors.md` (row 953) and cited by the engagement-support contract and tool design. No new row; the meaning is as decided. |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-067 (b) | Business Support, Candidate screening support | Management, Talent acquisition | The selected person's applicant record, sent on the team's hand-over notice. In the Business Support map replace the "(to be confirmed)" row at line 308 with this row, the team as sender; mirror it in the Management map (same row as mgmt-078 and mgmt-096 row 1). | Customer-supplier, between domains |
| bss-067 (a) | Business Support, Candidate screening support | Business Support, Membership & hiring | Applicants and the applicant record from the first application, the screened shortlist only on request: row already exists (line 76); confirmed for the team's own hires, no change. | Already present |
| bss-041 | Business Support, Security policy & risk | Business Support, Recruiting partner sourcing | Vendor security check result for a recruiting partner, a condition of engaging; re-check on a changed requirement. Replaces the unnamed sender in "People Enablement 10". (Privacy & data protection's row to Recruiting partner sourcing exists.) | Open host service; conformist for the condition |
| bss-041 | Business Support, Security policy & risk and Privacy & data protection | Management, Procurement | Vendor security requirements and assessment result before the buying choice, as advice, not an approval gate. This is mgmt-073; owned by `bss-data-management-security`, listed here for completeness. | As mgmt-073 |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| bss-041 | Business Support | Any open point that the security subdomain holding the vendor check for recruiting partners is "to be named": closed, it is Security policy & risk through `bss:capability/vendor-security-requirements`. I found no such text in the Business Support domain map, so none to change. |
| bss-067 | Management | The Management domain map open question on the applicant record's receiving subdomain: the Business Support side is decided (row (b)); the receiving subdomain is Talent acquisition (mgmt-078). Management steward to close. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss-038 | `mgmt-human-resources` | `mgmt:journey/hiring-procedure-maintenance` stage 1 (graph) and its review notes | Swap the `uses` edge as in Graph changes needed. |
| bss-038 | `tech-talent-development` | `tech:capability/learning-effectiveness-review` entry, specification, contract, tool design | Widen it to collect the Technical Team's own members' feedback (used at stage 2 of `tech:journey/talent-practice-review`). |
| bss-041 | `bss-data-management-security` | `knowledge-catalog/capabilities/vendor-security-requirements.md` and contract | Say it holds the vendor security check for engaging a recruiting partner that will handle personal data; the check is a condition of engaging. |
| bss-032 | `bss-procurement-advisory` | `knowledge-catalog/capabilities/vendor-performance-review-guidance.md`, `renewal-and-exit-advice.md` | Name `bss:capability/training-provider-review` as the capability that holds the provider results it advises on (they already point to People Enablement's review). Consent was given on the mode (bss-033). |
| bss-084 | `bss-coaching-advice` | assembled tools files | After `generate_tools.py`, the permissions for this agent's new operations (listed in Open points) appear. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-031, bss-032, bss-090 | No shell: `generate_tools.py` was not run, so `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` lack the permissions for the two new tool designs (7 operations plus 4) and for `request-partner-recheck` and the two `record-release-under-revision` operations. 11 permissions in all: `people-practice-materials-feedback` (3), `training-provider-review` (4), `recruiting-partner-engagement-support/request-partner-recheck`, `hiring-and-interviewing-training/record-release-under-revision`, `onboarding-and-feedback-materials/record-release-under-revision`. |
| bss-031, bss-032 | The new tool designs carry `realization: not_decided`: no Component sourcing proposal exists for the two capabilities. The new entries were not added to the generated catalog index. |
| bss-032 | The four provider-review error codes are not yet in `errors.md`; the contract and tool design name them until the knowledge steward adds them. |
| bss-031 | What a training gap is, how often feedback is reviewed, and how long it is kept stay open (entry open questions). The cross-domain contract for the row "people-practice training" carries hiring and interviewing only; feedback has none. |
| bss-103 | Which stage of `bss:journey/external-programme-adoption` is the purchase: the decision names the trainer role but no stage; stage 2 is proposed. |
| bss-104 | P item: limits for outside buying and outside training programmes are policy content; left open. |
| bss-090 | Decision People Enablement 5 also needs a way to send the notice of what changed; approval already carries it, so no extra operation was written. Whether `bss.not-ready.materials-release-under-revision` (defined) is raised on read of a release marked under revision is not said; it is not listed on `read-current-materials`. |
