---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Conflict decisions applied: Human Resources (`mgmt-human-resources`), conflicts 1, 2, 7, 23, 25

Paths are under `ontologies/management/`. Every changed entry, specification or contract has `OUTCOME.md (conflict <n>)` in its sources; status stays draft. Not run: no shell.

## Changed

| # | File | Change |
|---|---|---|
| 1 | `knowledge-catalog/capabilities/offboarding.md` | Leaver signal goes through joiner-and-leaver setup in WTS, which sends the one signal to IAM; no direct edge to access revocation |
| 1 | `knowledge-catalog/contracts/offboarding.md` | Output row "leaver signal" to WTS (joiner and leaver setup) only; guarantee 8 reworded |
| 1 | `knowledge-catalog/specifications/offboarding.feature` | "Final pay" scenario outline: signal given to joiner-and-leaver setup, which sends one signal to IAM |
| 1 | `tools/operations/offboarding.yaml` | `request-leaver-recovery` guidance and open note reworded |
| 1 | `knowledge-catalog/capabilities/new-hire-intake.md` | Joiner signal to joiner-and-leaver setup, which sends the one signal to IAM |
| 1 | `knowledge-catalog/contracts/new-hire-intake.md` | Output row "joiner signal": WTS only, no direct row to IAM; identity-before-accounts kept |
| 1 | `tools/operations/new-hire-intake.yaml` | `hand-over-joiner-signal` guidance reworded |
| 2 | `knowledge-catalog/capabilities/offboarding.md` | Access revoked when the departure takes effect; handover and hold check do not delay it |
| 2 | `knowledge-catalog/contracts/offboarding.md` | Guarantee 11 reworded (revocation at the effective time; open handover continues from preserved records and break-glass custody) |
| 2 | `knowledge-catalog/specifications/offboarding.feature` | Revocation scenario: departure takes effect with handover unfinished, revocation not delayed |
| 2 | `tools/operations/offboarding.yaml` | `request-leaver-recovery` guidance: revocation at the effective time |
| 7 | `knowledge-catalog/capabilities/technical-team-placement.md` | Role holder decides the placement (A); Technical Team admits by consensus, no comparison; open question 10 added (declined placement) |
| 7 | `knowledge-catalog/contracts/technical-team-placement.md` | Guarantee 7 states admission is not a selection and the role holder decides |
| 7 | `knowledge-catalog/specifications/technical-team-placement.feature` | "No further selection" scenario adds consensus admission, no comparison |
| 7 | `tools/operations/technical-team-placement.yaml` | Open note on the placement operation |
| 23 | `knowledge-catalog/capabilities/employee-record-keeping.md` | Record holds employment facts and role-changing outcomes; no assessment content copied; screening results stay in the applicant record |
| 23 | `knowledge-catalog/contracts/employee-record-keeping.md` | Guarantee 5 reworded to B |
| 23 | `knowledge-catalog/specifications/employee-record-keeping.feature` | No-copy line added; new scenario "Screening results stay in the applicant record" |
| 23 | `knowledge-catalog/contracts/technical-team-placement.md` | Guarantee 8 notes the record also holds employment facts and copies no assessment content |

Conflict 25: no change (stood aside; `offboarding` asks for revocation and closures, carries out none, and already states that closures wait for the hold check).

## Graph changes needed

| # | Change |
|---|---|
| 1 | Do not draw (or remove) `mgmt:capability/offboarding` `triggers` `bss:capability/access-revocation`; keep `mgmt:capability/offboarding` and `mgmt:capability/new-hire-intake` `triggers` `mgmt:capability/joiner-and-leaver-setup` |
| 7 | None (the admission capability, if named, is for `tech-team-management`) |

## Error codes needed

None.

## Context-map links implied

| # | Change |
|---|---|
| 1 | Do not draw the two HR-to-IAM rows (Employment & separation to IAM, Talent acquisition to IAM); keep the HR-to-WTS rows and WTS-to-IAM row; remove them from the Management diagram too if drawn |

## Domain map

| # | Change |
|---|---|
| 7 | Placement row wording: the role holder decides the placement; the Technical Team admits by consensus; admission is not a selection |

## Other domains' files

| # | File or owner | Change |
|---|---|---|
| 1, 2 | `bss-data-management-security`: `access-revocation` entry, contract and specification | Sole sender is WTS; preconditions 1 and 4 read "unless the departure is already effective" |
| 7 | `tech-talent-development`, `tech-team-management` | Retire `tech.undecided.placement-or-own-selection`; wording "admission to the team"; naming an admission capability |
| 23 | `bss-people-enablement` (PE 17) and `pt-product-evolution` | Reword to: assessments and plans stay in the team that makes them; the Management record holds employment facts and role-changing outcomes |
| 25 | `bss-data-management-security`, `mgmt-shared-operations`, cartographer | Leaver journey stage order: revocation first; preservation then hold check; every disposal re-checks holds |

## Open points

| # | Point |
|---|---|
| 7 | How a declined placement returns (Human Resources' stand: back to Employment & separation for another proposal, no new selection); left open |
| 2 | `offboarding` guarantee 10 (leaver signal only after exit feedback is asked, Human Resources 4) was left unchanged: the decision's wording does not mention it, while Human Resources' round-2 note says feedback is not a gate; to confirm with The Board |
| 1 | Content of the leaver signal and the Governance and Payables signals stay open (no row) |
| 25 | None for Human Resources: the middle order is decided (A, preservation then hold check) and applied by the domains that own the stages |
