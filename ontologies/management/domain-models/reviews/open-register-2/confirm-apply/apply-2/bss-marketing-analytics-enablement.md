---
id: mgmt:review/open-register-2-confirm-apply-2-bss-marketing-analytics-enablement
status: draft
owner: bss-marketing-analytics-enablement
---

# Apply 2: bss-marketing-analytics-enablement (Marketing methods & training; Business analytics methods & training)

Items touching this domain: Q-097 (obligations register, round-2 consent, confirmed by The Board), Q-099 / C-11 item 6 (flag reading, confirmed), Q-067 / C-27 (stage 2 of `bss:journey/external-programme-adoption`), Q-106 (no change on this side). Nothing in C-14, C-15 or C-06 is in this domain.

## Changed

- `ontologies/business-support/tools/operations/marketing-compliance-guidance.yaml` (Q-097):
  - Input "Changed marketing obligations" of `propose-constraints` and `check-affected-methods-and-templates`: `from: "open"` becomes `from: "mgmt:subdomain/compliance"`, notes reworded (register read directly; Regulatory & compliance advisory explains only on request, Legal 6; no second channel).
  - `bss.undecided.obligation-view-handover-message` removed from the `errors` of both operations.
  - New `events` block: consumes `mgmt:event/obligations-register-publication/register-version-published`, counterpart `mgmt:subdomain/compliance`, operation `bss:operation/marketing-compliance-guidance/check-affected-methods-and-templates`, `cross_domain_contract: mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations` (the only contract carrying the event; same precedent as `legal-awareness-training.yaml`; that contract names the register's direct readers, line 76).
  - `open_note` of `propose-constraints` and `approve-constraints` and the `open_questions` reworded (open question 5 settled; flag reading confirmed by C-11).
- `ontologies/business-support/knowledge-catalog/contracts/marketing-compliance-guidance.md`: input row "Changed marketing obligations" now from Compliance on the new row; precondition 5 reworded ("identified from the published obligations register and, where needed, explained on request"); error row for `bss.undecided.obligation-view-handover-message` removed; Links reworded; open question 5 settled; open question 4 notes C-11; sources add ROUND-2-OUTCOME (Q-097) and BOARD-ANSWERS (C-11).
- `ontologies/business-support/knowledge-catalog/capabilities/marketing-compliance-guidance.md`: open question 6 settled (Q-097); open question 5 notes C-11; stale "route by which teams are told is not recorded" in Ends when replaced; sources added.
- C-11 item 6 noted (one clause each) in `contracts/marketing-method-library.md` open question 6, `contracts/marketing-template-provision.md` open question 2, `contracts/marketing-methods-training-to-marketing-marketing-methods-training.md` open question 3.
- Specification unchanged (no scenario cites the route or the code).

## Graph changes needed

- C-27 / J9 (Q-067 after Q-100): add `bss:journey/external-programme-adoption` `uses` `bss:capability/vendor-security-requirements`, `props.stage: 2` ("Contract with the provider"). Keep the existing stage-2 `uses` of `bss:capability/vendor-security-requirements-guidance`. Stage 1 gets no check edge.
- C-31 item 2 edge `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements` cites this journey in its basis (stage 1 before 2). The capability is `bss-people-enablement`'s, and I can live with it. Not the optional `sourcing-options-advice` edge (C-31 B).
- None for Q-097. The event is in the tool design only.

## Error codes needed

- Narrow `bss.undecided.obligation-view-handover-message` (`ontologies/business-support/knowledge-catalog/contracts/errors.md` line 443): remove "Marketing methods & training" from its meaning. The code stays for Security policy & risk, Records management & retention and Standards, which are for their owners (Q-097 covers only this subdomain's part). No marketing contract or tool design cites it any more.
- No other add, retire or widen.

## Context-map links implied

- W-14 / Q-097: Compliance (Management Team) to Marketing methods & training (Business Support Team), in both maps, each with its own wording as agreed:
  - Business Support map: "Marketing methods & training | The published obligations register (marketing, advertising, consent and privacy obligations), read directly from Compliance | Into Business Support".
  - Management map: "Business Support Team / Compliance / The obligations register (the obligations that apply to marketing), read directly for marketing methods and training / Out to the team".

## Other domains' files

- `mgmt-risk-compliance`, `ontologies/management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md` line 76: add Marketing methods & training to the direct readers of the published register ("Privacy & data protection, People-practice training & materials and Marketing methods & training read the published register directly ... (Q-097)"). Optional, its choice: write a cross-domain contract for the new row instead. If it does, the `cross_domain_contract` of my consumed event is re-pointed to it.
- `mgmt-risk-compliance`, `ontologies/management/tools/operations/obligations-register-publication.yaml` (events, line 298): no change is required, because the event is mirrored by id. If it lists the register's readers as counterparts, `bss:subdomain/marketing-methods-training` is one of them.
- `bss-legal`, `ontologies/business-support/tools/operations/legal-obligation-tracking.yaml` open question (line 200) and `contracts/legal-obligation-tracking.md` line 54: Marketing methods & training now has its row (Q-097). Reword so that it is no longer listed among the subdomains with no row.

## Open points

- Whether the Compliance to Marketing methods & training row gets its own cross-domain contract (`mgmt-risk-compliance`). Until then the event cites the register's contract with Regulatory & compliance advisory.
- How Legal's explained constraints and the published privacy requirements reach this subdomain (`bss.undecided.privacy-requirements-handover-message`; contract open question 1) stays open. Q-097 does not answer it.
- Q-106: nothing to change on this side. Legal's count-only record for `legal-awareness-training` is Legal's own decision; I asked that it be recorded naming Legal's capability (steward, Business Support decisions section). Named attendance as evidence stays E.
- Evidence: advertising and marketing-consent rules (Q-127, Q-131) stay E. They are parked and not applied here.
