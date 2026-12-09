---
id: mgmt:domain-model/review/open-register-2/round-1/bss-procurement-advisory
status: draft
owner: Business Support Team
---

# Round 1: bss-procurement-advisory

| Id | Response (Answer / Already settled / Not a team question / Stand aside) | The answer, the decision, or the kind | Reason and sources |
| --- | --- | --- | --- |
| bss2-052 | Answer | **B.** On node `bss:capability/renewal-and-exit-advice` add `props.mode_secondary: [deterministic]` (primary mode stays `ai-led-human-approved`). In `tools/operations/renewal-and-exit-advice.yaml`, operation `bss:operation/renewal-and-exit-advice/issue-advice-not-ready-warning` names `mode: deterministic`, keeps `ai_agent: unattended`, and its `approval` becomes `required: false` with `moment: after_effect` (the Vendor relationship advisor reviews after it is sent); its `open_note` loses the sentence on the approval. The approval before release of the advice itself (`propose-`/`approve-`/`decline-renewal-and-exit-advice`) is unchanged. | Procurement Advisory 3 (`ontologies/business-support/domain-models/decisions-steward-survey.md`) says the team is always warned before a notice date and that unapproved advice is not released: the approval protects the advice, not the warning. The warning carries no advice, is triggered by two facts (the team's own notice date and that the advice is not approved), and a person's approval could make it arrive after the date, defeating the decision. Following the secondary-mode pattern of `mgmt-082` (`../open-register/CONFIRMATIONS.md` rows 1 and 6), `scripts/validate_tools.py` checks the operation against its named mode, and a deterministic command carries no approval rule. Source of the question: `../open-register/LEFT-OPEN.md` (`bss-091`); `../open-register/apply/bss-procurement-advisory.md` (bss-091 note). How long before the date the warning goes stays open (contract open question 11). |

## Cross-team conflicts

None. The register row names `mgmt-shared-operations` as co-decider; this answer reuses only the secondary-mode pattern it proposed for `mgmt-082` and changes nothing on its side.
