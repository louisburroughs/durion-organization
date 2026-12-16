# Round 6 apply notes: bss-people-enablement

Open questions a row says to "remove" are kept as "*Settled:* ..." under their number, so the numbers other text cites stay stable.

## Error codes

- `bss:catalog/contract/hiring-and-interviewing-training`, Error behaviour, "An outside training provider cannot deliver a programme": the Code cell is still "Open". The other contracts use `bss.undecided.outside-training-programme-not-delivered` for the same case (external-training-programme-sourcing; onboarding-and-feedback-materials). Whether to use it here is for the error vocabulary and the steward; row marked *Proposed.* (source row bss-people-enablement:59).
- `bss:catalog/contract/recruiting-partner-engagement-support`, Error behaviour, "The partner stops before terms are agreed" and "Contract support's third-party expert service cannot deliver the draft": no code ("Open"; the second "a code for Legal to define"). Rows marked *Proposed.* (bss-people-enablement:129, :130).
- `bss:catalog/contract/training-provider-review`: the four codes are now cited as defined (errors.md lines 976-979, bss-people-enablement:169). No change to errors.md needed.

## Graph edges

- BSS graph: edge `bss:capability/role-and-pay-framework-alignment` precedes `bss:capability/hiring-and-interviewing-training` (line 22809) has note "Stage 3 before stage 5"; the hiring capability is at stage 6 of `pt:journey/member-hiring`. Proposed note: "Stage 3 before stage 6; alignment corrects the materials where they differ." (bss-people-enablement:97, :96).
- BSS graph: edge `bss:capability/non-hire-record-disposal` requires `bss:capability/preliminary-candidate-screening` (line 22839): its reason (non-hire records held only because screening ran) does not hold for Business Support Team roles (Team Management 1). Whether to keep it is for the graph; the contract row is marked *Proposed.* and the `requires` `bss:capability/applicant-record-keeping` row is added (bss-people-enablement:66).
- BSS graph: edge `bss:capability/external-training-programme-sourcing` precedes `tech:capability/external-training-and-certification` (line 27795): its note says "Open whether it serves the Technical Team"; added to the contract as a *Proposed.* row (bss-people-enablement:56).
- Management graph: edge `mgmt:capability/common-member-selection` from `hiring-and-interviewing-training` (BSS line 23352) is `precedes`, while the BSS-team pair is `parallel_with` (line 23286); the graph note flags the difference ("see conflicts"). Both added as written; not resolved here (bss-people-enablement:63).

## Context-map rows

- None needed from these rows: the rows cited (BSS 110, 116, 117-118, 119, 243, 244, 282, 283, 333, 402, 406; PT 322, 323, 367, 369) already exist and the contracts now quote them.
- Still without a row (unchanged, recorded as open in the contracts): privacy requirements and access rules to Candidate screening support; the end of the Business Support Team's own hiring to Candidate screening support; the Technical and Management Teams' end-of-hiring events; onboarding and feedback training for the Technical and Management Teams; sourcing advice and quote comparison into People-practice training & materials; partner results to or from Recruiting partner sourcing.

## Glossary

- "Non-hire record" vs "unsuccessful candidates' records": one term still to be chosen (Business Support glossary); Shared meaning row marked *Proposed.* in `candidate-screening-support-to-membership-hiring-screened-candidates` (bss-people-enablement:29).

## Unclear fixes

- `bss:catalog/contract/role-and-pay-framework-alignment`, Inputs, missing "role competencies" (bss-people-enablement:95): the provider (`mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`) exposes role competencies; the row's text is open. No row added; needs wording, and agreement from `mgmt-human-resources` only if their side changes.
- `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`, Introduction ("onboarding and feedback training ... outside this slice"; bss-people-enablement:91): text open; left as is. Open question 4 reworded as the row suggested.
- Same contract, new Required row "Request for hiring readiness": its wording beyond the context-map row is open (`bss:journey/new-team-hiring-readiness`); the When cell is marked *Proposed:* (bss-people-enablement:88; merged with pt-management-b:148 per CHANGES.md).
- `bss:catalog/contract/applicant-record-keeping`, Outputs, "The selected person's applicant record" (bss-people-enablement:18): changed as the row gave; per CHANGES.md R3 the context-map row's words "sent by the team" stand, so no context-map change follows.

## Progress

done: bss:catalog/contract/applicant-record-keeping, 8 marked proposed, 5 changes
done: bss:catalog/contract/application-intake, 5 marked proposed, 2 changes
done: bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates, 2 marked proposed, 2 changes
done: bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates, 3 marked proposed, 6 changes
done: bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates, 2 marked proposed, 1 change
done: bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates, 2 marked proposed, 2 changes
done: bss:catalog/contract/external-training-programme-sourcing, 10 marked proposed, 2 changes
done: bss:catalog/contract/hiring-and-interviewing-training, 2 marked proposed, 4 changes
done: bss:catalog/contract/non-hire-record-disposal, 2 marked proposed, 5 changes
done: bss:catalog/contract/onboarding-and-feedback-materials, 10 marked proposed, 5 changes
done: bss:catalog/contract/people-practice-materials-feedback, 0 marked proposed, 1 change
done: bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training, 0 marked proposed, 3 changes
done: bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training, 2 marked proposed, 6 changes
done: bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training, 0 marked proposed, 1 change
done: bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training, 0 marked proposed, 2 changes
done: bss:catalog/contract/preliminary-candidate-screening, 4 marked proposed, 6 changes
done: bss:catalog/contract/recruiting-partner-engagement-support, 4 marked proposed, 4 changes
done: bss:catalog/contract/recruiting-partner-performance-review, 14 marked proposed, 3 changes
done: bss:catalog/contract/recruiting-partner-search, 4 marked proposed, 2 changes
done: bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners, 2 marked proposed, 4 changes
done: bss:catalog/contract/role-and-pay-framework-alignment, 2 marked proposed, 3 changes
done: bss:catalog/contract/screening-criteria-definition, 3 marked proposed, 4 changes
done: bss:catalog/contract/training-provider-review, 6 marked proposed, 3 changes
