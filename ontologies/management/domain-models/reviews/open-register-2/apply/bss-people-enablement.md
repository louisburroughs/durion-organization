---
id: mgmt:domain-model/review/open-register-2/apply/bss-people-enablement
status: draft
owner: Management Team (Governance)
---

# Second open register apply: bss-people-enablement

Items: bss2-040, bss2-042 and bss2-047 (T rows in `FINAL-SET.md`), and the W row bss2-044 (`register-business-support.md`). No other item in `FINAL-SET.md` names this agent first or changes a People Enablement file. The P items bss2-041 (how often feedback is reviewed and how long it is kept) and bss2-046 (limits for outside buying) were not answered and stay open. bss2-043 and bss2-045 were already settled (S). None of the points this register adds (Governance is not a team; founders are not hired; the TMLU original; the superseded Technical decision; the two TMLU renegotiation rules) touches a People Enablement file, and none of the files changed says "Governance team". No shell was available, so no validator or generator was run. Paths are under `ontologies/business-support/` unless they say otherwise.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss2-047 | `knowledge-catalog/contracts/hiring-and-interviewing-training.md` | Guarantee 6: every read of a release marked "under revision" succeeds with a notice. New error row `bss.not-ready.materials-release-under-revision` (notice, not a refusal; the read returns the release with its mark). Open question 5 states the decision. Source line. |
| bss2-047 | `knowledge-catalog/specifications/hiring-and-interviewing-training.feature` | New scenario "A release under revision is read with a notice, not refused". Source line. |
| bss2-047 | `knowledge-catalog/capabilities/hiring-and-interviewing-training.md` | Open question 5: "no operation yet for the mark" corrected (`record-release-under-revision` exists) and the decision stated. Source line. |
| bss2-047 | `tools/operations/hiring-and-interviewing-training.yaml` | `read-current-materials`: code listed (as a notice, explained in `open_note`), output "Release version and 'under revision' mark" to Membership & hiring and Candidate screening support, guarantee 6 added. |
| bss2-047 | `knowledge-catalog/contracts/onboarding-and-feedback-materials.md` | Guarantee 7: reads succeed with a notice. New error row for the code. Open question 4 states the decision and corrects "no operation yet". Source line. |
| bss2-047 | `knowledge-catalog/specifications/onboarding-and-feedback-materials.feature` | New scenario "A release under revision is read with a notice, not refused". Source line. |
| bss2-047 | `knowledge-catalog/capabilities/onboarding-and-feedback-materials.md` | Open question 4: same correction and decision as the hiring entry. Source line. |
| bss2-047 | `tools/operations/onboarding-and-feedback-materials.yaml` | `read-current-materials`: code listed (as a notice, in `open_note`), output "Release version and 'under revision' mark", guarantee 7 added. |
| bss2-047 | `knowledge-catalog/contracts/people-practice-training-materials-to-membership-hiring-training.md` | Error row: the team reads a release marked "under revision" and receives it with its mark and the notice. Source line. |
| bss2-040, bss2-042 | `knowledge-catalog/capabilities/people-practice-materials-feedback.md` | Training gap defined in Exceptions with the decided wording; open question 1 closed (review frequency left to bss2-041); the Technical Team's aggregated feedback from `tech:capability/learning-effectiveness-review` arrives through Mentoring & skill growth, with its limits; feedback on a member's own development stays in the Technical Team. Source lines. |
| bss2-040, bss2-042 | `knowledge-catalog/specifications/people-practice-materials-feedback.feature` | Header no longer says the gap is undefined. Gap scenario: names no member, not measured against an assessed need. New scenario "The Technical Team's aggregated feedback on the materials is received". Technical scenario: a member's own development stays in the Technical Team. Source lines. |
| bss2-040, bss2-042 | `knowledge-catalog/contracts/people-practice-materials-feedback.md` | New input from Mentoring & skill growth (aggregated, no names, no assessment, development-plan or coaching content). Guarantees 1, 2 and 4 reworded. Error row `bss.undecided.training-gap-not-defined` removed ("No error row"). Links name the Technical Team's cross-domain contract still to be written. Open questions 1 to 3 restated. Source lines. |
| bss2-040, bss2-042 | `tools/operations/people-practice-materials-feedback.yaml` | `record-materials-feedback`: input from `tech:subdomain/mentoring-skill-growth`. `record-training-gap`: code removed, `open: false`. Open questions updated. |
| bss2-040 | `knowledge-catalog/capabilities/external-training-programme-sourcing.md` | Open question 4 notes the definition. Source line. |
| bss2-040 | `knowledge-catalog/contracts/external-training-programme-sourcing.md` | Open question 4: the code is retired and no contract raises it. Source line. |

## Graph changes needed

None.

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss2-040 | Business Support | `bss.undecided.training-gap-not-defined` | Retire it under the first-register mgmt-099 rule. No contract or tool design uses it now. Keep the row, mark it retired, replacement: none (a training gap is defined in the Business Support glossary, bss2-040). No competency question cites it. |
| bss2-047 | Business Support | `bss.not-ready.materials-release-under-revision` | Existing row. Set "Retry?" to "no". Set "caller does next" to "Uses the release knowing it is under revision, or waits for the revised release." State that it is a notice, not a refusal: the read succeeds and returns the release with its mark. Add to "Used in": `bss:catalog/contract/hiring-and-interviewing-training`, `bss:catalog/contract/onboarding-and-feedback-materials` and `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`. |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss2-042 | Technical, Mentoring & skill growth (`tech:capability/learning-effectiveness-review`) | Business Support, People-practice training & materials (`bss:capability/people-practice-materials-feedback`) | Feedback on Business Support's people-practice materials and training only. It is aggregated, with no member names and no assessment, development-plan or coaching content. It is feedback, not a gate. Add one row to both teams' context maps and both `.dot` diagrams. The Business Support map has it in section 4, Technical Team. | Customer-supplier, the Technical Team as customer (cartographer to confirm) |

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss2-042 | `tech-talent-development` | New cross-domain contract in `ontologies/technical/knowledge-catalog/contracts/` (from `tech:subdomain/mentoring-skill-growth` to `bss:subdomain/people-practice-training-materials`, following the from-side convention), with the contract, tool design and entry of `tech:capability/learning-effectiveness-review` | Write the one narrowed contract. It carries only aggregated feedback on Business Support's materials and training, with no member names and no assessment, development-plan or coaching content. Feedback on a member's own development stays in the Technical Team. The receiving side is `bss:capability/people-practice-materials-feedback`, whose contract and tool design already name the input. |
| bss2-040 | Business Support knowledge steward | `knowledge-catalog/glossary.md`, row "Training gap" | Replace the definition with: "A need for people-practice training, shown by feedback from teams (among them the Technical Team's aggregated report from `tech:capability/learning-effectiveness-review`) or screeners on the materials, that the current in-house people-practice materials do not cover; it is stated by the people-practice trainer and names no member." Drop "What counts as a gap is not defined". The lexicon follows when it is regenerated. |
| bss2-044 | `tech-component-sourcing` | `tools/operations/people-practice-materials-feedback.yaml`, `tools/operations/training-provider-review.yaml` | Propose a realization for both. Both are now `not_decided`. This is work only; no decision is needed. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss2-042 | The cross-domain contract belongs in the Technical catalog (from-side), so this agent did not write it. The new row's message name is not fixed in the decision. The cartographer confirms the pattern. No event is added to `people-practice-materials-feedback.yaml` until the contract exists. |
| bss2-044 | No realization proposal exists yet, so both tool designs stay `realization: not_decided`. |
| bss2-041, bss2-046 | P items: how often feedback is reviewed, how long it is kept, and the limits for outside buying are policy content. They stay open and were not answered. |
| bss2-040, bss2-042, bss2-047 | No shell. The validators, `generate_catalog_index.py` and `generate_tools.py` were not run. Three scenarios were added, one in each of the hiring, onboarding and feedback specifications. No permission changed. |
