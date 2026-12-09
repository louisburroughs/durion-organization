---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Apply notes: `tech-talent-development` (conflicts 7, 17, 23)

## Changed

| Conflict | File | What changed |
|---|---|---|
| 7 | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` | The role holder decides the placement (no further selection); the team admits by consensus, "admission to the team", no comparison; declined-placement return left open. Source added. |
| 7 | `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md` | Summary, input, precondition 2, error row and open questions 1 and 2 reworded from "proposed" to "decided by the role holder"; admission with no comparison. Source added. |
| 7 | `ontologies/technical/knowledge-catalog/specifications/graduate-intake.feature` | Two Given steps reworded to "decided". |
| 7 | `ontologies/technical/tools/operations/graduate-intake.yaml` | Purpose and when_to_use reworded. |
| 7 | `ontologies/technical/knowledge-catalog/capabilities/new-hire-onboarding.md` | Exception and open question 1 reworded; no comparison. Source added. |
| 7 | `ontologies/technical/knowledge-catalog/contracts/new-hire-onboarding.md` | Summary and error row reworded. Source added. |
| 7 | `ontologies/technical/knowledge-catalog/specifications/new-hire-onboarding.feature` | Two steps reworded to "decided by the role holder". |
| 7 | `ontologies/technical/tools/operations/new-hire-onboarding.yaml` | Purpose and decision note reworded. |
| 17 | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` | Exception added: Research partnership coordination is used in stage 4 only where a recorded research partnership exists; feedback to that partner needs Management agreement and a research agreement. Source added. |
| 17 | `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md` | Guarantee 6 states the condition; a hiring university is not a research partner. |
| 17 | `ontologies/technical/knowledge-catalog/specifications/graduate-intake.feature` | Scenario "A hiring university is not a research partner" added. |

## Graph changes needed

| Conflict | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| 7 | tech | Name an admission capability in Membership & hiring (for `tech-team-management`); keep the admission stage in `tech:journey/graduate-intake` (stage 2) and the other Technical placement journey. |
| 17 | tech | `tech:journey/graduate-intake` stage 4: keep the `uses` of `tech:capability/research-partnership-coordination` as conditional, with a stage note (or `props`): "only where a recorded research partnership exists; feedback to that partner needs Management agreement and a research agreement". Replace the feedback gap with the Talent Development 11 rule. |

## Error codes needed

None.

## Context-map links implied

| Conflict | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| 7 | Technical, Membership & hiring | Technical, Onboarding & capability assessment | The team's admission (already named as an input without a row; same domain, so one model may be shared) | Inside one domain, no new row needed unless `tech-team-management` and the cartographer want one |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
|---|---|---|
| 7 | Technical | Placement row adds admission by the Technical Team's consensus, no comparison; retire `tech.undecided.placement-or-own-selection`. |
| 7 | Management | HR 8 stays unchanged (the role holder decides the placement). |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 7 | `tech-team-management` | Membership & hiring capability files | Name the admission capability; record admission by consensus with no comparison; reword "proposes" where the guarantee reads so. |
| 7 | `tech-team-management` | `ontologies/technical/knowledge-catalog/capabilities/member-selection.md` and `commitment-matching`, `responsibility-allocation`, `tmlu-negotiation` specifications (steps "the Management Team has proposed a person's placement") | Reword to "the role holder has decided the placement" if the owner agrees. |
| 7 | `mgmt-human-resources` | `mgmt:catalog/contract/technical-team-placement` and the placed-people contract | Guarantees that read "proposed" may need "decided", with admission by the Technical Team after. |
| 17 | `tech-experimentation-innovation` | Research partnership coordination entry | Keeps the condition "only where a recorded research partnership exists". |
| 17 | `mgmt-strategy-governance` | Management agreement for partner feedback | Confirms the condition on feedback. |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 7 | How a declined placement returns is left open by the outcome (Management, Employment & separation). |
| 7 | Which Membership & hiring capability records admission is for `tech-team-management`. |
| 7 | Only my domain's two onboarding capabilities were reworded; other Technical files with "proposed placement" belong to other agents. |
| 17 | The stage note is in the graph, not in a file my domain may edit. |
| 23 | No change: Technical assessments, plans and findings stay in the team's own record (TD 5 stands); the Product Team wording of PE 17 ("employment facts and role-changing outcomes") is for `pt-product-evolution`. |
