---
id: mgmt:domain-model/review/open-register-2/apply/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Second open register, apply: `tech-talent-development`

Carries the final answers of `FINAL-SET.md` that name this agent first in the answer or in the register row (tech2-054, tech2-055, tech2-059), or that change a Talent Development file (bss2-042, bss2-040, tech2-034), and the W rows of `register-technical.md` that name it first (tech2-011, tech2-016, tech2-056). Only Talent Development catalog and tools files were edited (capabilities `part_of` Onboarding & capability assessment, Mentoring & skill growth or Advancement & transfer pathways, and the cross-domain contracts sent from those subdomains). Each changed entry carries the source line `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)`, or, for a W row, `.../open-register-2/register-technical.md (<item id>)`. No graph, `errors.md`, glossary, domain map, context map or generated file was edited. bss2-014 is a stand-aside and changes nothing here. The P, R and E rows naming this agent (tech2-053, tech2-057, tech2-058, tech2-067, tech2-068, tech2-074, tech2-075, tech2-076) were not answered. No capability is added. None of the "Points this register adds" touches a Talent Development file; no Talent Development file says "Governance team".

## Changed

| Item | File | What changed |
|---|---|---|
| tech2-055 | `ontologies/technical/knowledge-catalog/contracts/advancement-and-transfer-reporting.md` | Related capabilities: row added, Advancement criteria definition `precedes` this capability (order only; not `requires`, not `triggers`), basis tech-063, tech-059. Source line added. |
| tech2-055 | `ontologies/technical/knowledge-catalog/contracts/advancement-criteria-definition.md` | Related capabilities: the decided `precedes` edge to Advancement and transfer reporting stated, outside the journey's own table. Source line added. |
| tech2-055, tech2-056 | `ontologies/technical/knowledge-catalog/capabilities/advancement-and-transfer-reporting.md` | Two exceptions added: the second destination has its own event and cross-domain contract; agreed criteria come before the next report (the `precedes` edge). Source lines added. |
| tech2-056 | `ontologies/technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria.md` (new) | Cross-domain contract, draft, for the report's second destination (tech-063 condition): agreed advancement criteria and requests about the role and pay framework (tech-059), no member names, from Advancement & transfer pathways to Talent acquisition (`mgmt:capability/role-and-pay-frameworks`). Context-map row stated as proposed, not drawn. |
| tech2-056 | `ontologies/technical/knowledge-catalog/contracts/advancement-and-transfer-reporting.md` | Outputs "Agreed advancement criteria" and "A request about the role and pay framework" now name the new contract and event for Talent acquisition; open question 0 updated (row still to draw); Links list the new contract; source lines added. |
| tech2-056 | `ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml` | `approve-outcome-report`: output "A request about the role and pay framework" to `mgmt:subdomain/talent-acquisition` added (the contract already sent it there). New event `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported` (emits, `personal_data: false`, counterpart `mgmt:subdomain/talent-acquisition`, the new contract). Open question reworded. |
| tech2-011 | `ontologies/technical/knowledge-catalog/contracts/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments.md` | The error row using `tech.undecided.member-joining-experiment-agreement-not-defined` replaced by two rows: `tech.not-ready.researcher-has-not-agreed-to-host` (Talent Development 8) and `tech.not-ready.member-has-not-agreed-to-join-experiment` (tech-061), the W row's replacement. Required row "Agreement to the member joining" no longer says open; open question 2 closed. The retired code is no longer named in the file. Sources: Talent Development 8, tech-061, tech2-011. |
| bss2-042 | `ontologies/technical/knowledge-catalog/contracts/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback.md` (new) | Cross-domain contract, draft, from Mentoring & skill growth (`learning-effectiveness-review`) to People-practice training & materials (`bss:capability/people-practice-materials-feedback`): only feedback on Business Support's people-practice materials and training, aggregated, no member names, no assessment, development-plan or coaching content; feedback on a member's own development stays in the Technical Team; not a gate. Pattern customer-supplier, Technical Team as customer (cartographer to confirm). Row stated as proposed, not drawn. |
| bss2-042, bss2-040 | `ontologies/technical/knowledge-catalog/capabilities/learning-effectiveness-review.md` | Paragraph added stating the hand-over and its limits, the contract, and that Business Support reads it among the sources of a training gap (bss2-040). Source lines added. |
| bss2-042 | `ontologies/technical/knowledge-catalog/contracts/learning-effectiveness-review.md` | Output "Technical Team's aggregated feedback on the materials and training" (no personal data) to People-practice training & materials; guarantee 8; error row (`tech.declined.outside-learning-effectiveness-review`, reused); Links name the cross-domain contract. Source lines added. |
| bss2-042 | `ontologies/technical/knowledge-catalog/specifications/learning-effectiveness-review.feature` | Scenario "Feedback on Business Support's materials is handed over aggregated" added; source added. |
| bss2-042 | `ontologies/technical/tools/operations/learning-effectiveness-review.yaml` | New command `tech:operation/learning-effectiveness-review/hand-over-materials-feedback` (verb hand-over; caller `tech:role/talent-pathway-steward`; `ai_agent: with_person`; no approval, as the capability is `ai-assisted`; guarantees 5 and 8; permission `tech:permission/learning-effectiveness-review/hand-over-materials-feedback`). New event `tech:event/learning-effectiveness-review/materials-feedback-handed-over` (emits, counterpart `bss:subdomain/people-practice-training-materials`). `events: []` and its open question replaced. Needs `python3 scripts/generate_tools.py` (new permission). |
| tech2-034 | none | My lines are in files of other domains: `tmlu-negotiation.md` (Team Management) already carries both reused codes (lines 84 and 85, citing tech2-034); `practical-experimentation.md` (Experimentation & Innovation) still has the placeholder (see Other domains' files). |
| tech2-054 | none | Option A: the wording stays as it is in the three Team Management specifications; nothing to change. |
| tech2-059 | none | Option A: no stage-note field; the note stays in the journey `description` as now. Nothing to change in a catalog or tools file. |
| tech2-016 | none in Talent Development | `external-training-and-certification` already states the route (tech-061, first open register). The check is of `budget-tracking`, a Team Management capability (see Other domains' files). |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| tech2-055 | Technical | Add edge `tech:capability/advancement-criteria-definition` `precedes` `tech:capability/advancement-and-transfer-reporting`, props `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063, tech-059); open-register-2/FINAL-SET.md (tech2-055)"`, `note: "Agreed criteria, and a request about the role and pay framework, go into the next report. Order only: a report also runs for transfers with no new criteria."` |
| tech2-056 | Technical | Add node `tech:contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` (type `Document`, label "Advancement & transfer pathways to Talent acquisition, agreed advancement criteria: cross-domain contract", props `status: draft`, `kind: contract`, `contract_kind: cross-domain`, sources `["tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria"]`); edge `tech:subdomain/advancement-transfer-pathways` `documented_by` it; edge from it `relates_to` `mgmt:term/published-role` (props `role: "shared-meaning"`). |
| tech2-056 | Management | Add edge `mgmt:subdomain/talent-acquisition` `documented_by` `tech:contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` (as for the Talent retention contract). |
| bss2-042 | Technical | Add node `tech:contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback` (type `Document`, label "Mentoring & skill growth to People-practice training & materials, feedback on materials and training: cross-domain contract", props `status: draft`, `kind: contract`, `contract_kind: cross-domain`, sources `["tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback"]`); edge `tech:subdomain/mentoring-skill-growth` `documented_by` it. |
| bss2-042 | Business Support | Add edge `bss:subdomain/people-practice-training-materials` `documented_by` `tech:contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback`. |

## Error codes needed

| Item | Team | Code | Meaning |
|---|---|---|---|
| tech2-034 | Technical | `tech.not-ready.member-has-no-mentor` (widen) | Meaning becomes: "An experiment is to be chosen, or a first TMLU negotiated, for a member who has no standing pairing with a Mentor; no experiment is chosen and no negotiation is opened." Raised by: add `tech:catalog/contract/tmlu-negotiation` (and `tech:catalog/contract/development-planning`, which already uses it and is not listed). |
| tech2-034 | Technical | `tech.not-ready.development-plan-not-agreed` (raised by) | Add `tech:catalog/contract/tmlu-negotiation` (a first TMLU is not negotiated on an unagreed plan). It is also used, unlisted, by `experiment-based-learning`, `learning-effectiveness-review` and `external-training-and-certification`. |
| tech2-034, tech2-011 | Technical | `tech.not-ready.researcher-has-not-agreed-to-host` (raised by) | Add `tech:catalog/contract/practical-experimentation` (once its placeholder is replaced) and `tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`. |
| tech2-011 | Technical | `tech.not-ready.member-has-not-agreed-to-join-experiment` (raised by) | Add `tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`. |
| tech2-011 | Technical | retire `tech.undecided.member-joining-experiment-agreement-not-defined` (first-register mgmt-099 rule) | No contract or tool design uses it now. Keep the row, mark it retired, replacement `tech.not-ready.member-has-not-agreed-to-join-experiment` (tech-061). Flag the competency question that cites it (`ontologies/technical/domain-models/competency-questions.md`, line 1178) for retest. |
| bss2-042 | Technical | `tech.declined.outside-learning-effectiveness-review`, `tech.not-permitted.coaching-content-not-used` (raised by) | Add `tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback`. |
| tech2-056 | Technical | `tech.not-ready.outcome-report-not-approved`, `tech.declined.advancement-criteria-do-not-match-role-and-pay-framework`, `tech.declined.outside-advancement-and-transfer-reporting` (raised by) | Add `tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria`. |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| bss2-042 | Technical, Mentoring & skill growth | Business Support, People-practice training & materials | Feedback on people-practice materials and training, aggregated (no member names; no assessment, development-plan or coaching content). One row in both maps and both `.dot` files. | Customer-supplier, the Technical Team as customer (the cartographer to confirm; needs agreement from `bss-people-enablement`) |
| tech2-056 | Technical, Advancement & transfer pathways | Management, Talent acquisition | Agreed advancement criteria; requests about the role and pay framework (from the approved advancement and transfer report; no member names). The existing "advancement & transfer outcomes" row stays, to Talent retention. Both maps and both `.dot` files. | Customer-supplier, the Management Team as customer (the cartographer to confirm; needs agreement from `mgmt-human-resources`) |

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
|---|---|---|---|
| tech2-034 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md` (line 76) and `ontologies/technical/tools/operations/practical-experimentation.yaml` | Replace "Code to be defined" with `tech.not-ready.researcher-has-not-agreed-to-host` (reused), and list it in the operation's errors. |
| tech2-034 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md` | Already done (lines 84 and 85 cite tech2-034). Its tool design should list both codes if it does not. |
| tech2-016 | `tech-team-management` | `ontologies/technical/knowledge-catalog/capabilities/budget-tracking.md`, `contracts/budget-tracking.md` | Checked against tech-061: "within an agreed line no new decision is needed" is already stated (entry exception, contract guarantee 9). Not stated: that procurement advice on paid training is advice, not a gate. Add that sentence and the source line `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)`. Tool design needs no change. |
| bss2-042 | `bss-people-enablement` | `ontologies/business-support/knowledge-catalog/contracts/people-practice-materials-feedback.md`; `ontologies/business-support/tools/operations/people-practice-materials-feedback.yaml` | The input "Technical Team's aggregated feedback on the materials and training" names `tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback` (now written); add a consuming event mirroring `tech:event/learning-effectiveness-review/materials-feedback-handed-over`; reword the note and open question that say the contract is not yet written. |
| bss2-040 | `bss-people-enablement` | Business Support glossary, "Training gap" | The wording is that agent's to give (FINAL-SET bss2-040). The Technical side now names the source it cites. |
| tech2-056 | `mgmt-human-resources` | `ontologies/management/knowledge-catalog/contracts/role-and-pay-frameworks.md` (inputs, lines 38 and 39); `ontologies/management/tools/operations/role-and-pay-frameworks.yaml` | Name the cross-domain contract `tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` on both inputs and add a consuming event mirroring `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported`. |

## Open points

| Item | Why it could not be carried through |
|---|---|
| tech2-056, bss2-042 | The two new context-map rows are for `context-map-cartographer`; until they are drawn, both new contracts say their row is proposed. The receiving sides do not yet name a consumed event, so `validate_tools.py` will warn on the two new events. `generate_tools.py` must be run for the new permission. |
| bss2-042 | How small a group of members may be before aggregated feedback could identify one is not stated anywhere; no rule is proposed (it would be policy content). Who may read member feedback and for how long stays P (tech2-057). |
| tech2-055 | The edge is in the contracts only; the graph edge is for the Technical steward. |
| tech2-034 | `practical-experimentation.md` still carries the placeholder; the `researcher-has-not-agreed-to-host` raised-by entry for it waits on that change. |
| tech2-054, tech2-059 | Nothing to change; both keep the current state. |
| tech2-053, tech2-057, tech2-058, tech2-067, tech2-068, tech2-074, tech2-075, tech2-076 | E, P and R rows: not answered. |
