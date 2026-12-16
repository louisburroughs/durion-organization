# Round 6 apply notes: bss-legal-b

done: bss:catalog/contract/ip-recording, 12 marked proposed, 2 changes
done: bss:catalog/contract/ip-registration-preparation, 9 marked proposed, 0 changes
done: bss:catalog/contract/legal-awareness-training, 9 marked proposed, 1 change
done: bss:catalog/contract/legal-constraint-explanation, 5 marked proposed, 2 changes
done: bss:catalog/contract/legal-hold-requests, 9 marked proposed, 1 change
done: bss:catalog/contract/legal-obligation-tracking, 8 marked proposed, 3 changes
done: bss:catalog/contract/licence-clearance-recording, 7 marked proposed, 1 change
done: bss:catalog/contract/off-boarding-process-development, 9 marked proposed, 2 changes
done: bss:catalog/contract/open-source-licence-advice, 7 marked proposed, 1 change
done: bss:catalog/contract/outside-counsel-engagement, 6 marked proposed, 2 changes
done: bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, 6 marked proposed, 0 changes
done: bss:catalog/contract/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, 3 marked proposed, 8 changes
done: bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design, 3 marked proposed, 3 changes
done: bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests, 3 marked proposed, 4 changes
done: bss:catalog/contract/signature-routing, 9 marked proposed, 1 change
done: bss:catalog/contract/trade-compliance-advice, 7 marked proposed, 0 changes

## Error codes

- **ip-registration-preparation, Error behaviour, "The asset is not yet Durion's and the assignment it needs has not been executed"** (bss-legal-b:27): the term is decided (Strategy & Governance 13; decided scenario "A filing waits for an executed assignment") but has no code. A *not-ready* code is needed in Business Support `errors.md`, and `bss.undecided.ip-registration-before-assignment` is to be retired there. Fix open: no code given. In the contract, only the code cell is marked `*Proposed:*`.
- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Error behaviour, "Case analysis is asked of the Legal domain once outside counsel is instructed"** (bss-legal-b:109): decided (Risk & Compliance 15; decided scenario in dispute-case-support.feature) but has no code. A code is needed in `errors.md`, replacing `bss.undecided.case-analysis-service-or-dispute-counsel`. Fix open. Only the code cell is marked `*Proposed:*`.
- **regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design, Error behaviour, "No compliant alternative is found"** (bss-legal-b:121): `bss.undecided.no-compliant-path-found` is replaced in this contract by "Code needed (the same code as `bss:catalog/contract/compliant-path-design`, error row "No compliant alternative is found"; not yet in errors.md)". The code itself is open; `errors.md` should keep the undecided code for Data protection impact checks only.
- **legal-obligation-tracking, `bss.declined.obligation-view-change-not-accepted`** (bss-legal-b:64): the code still names the retired "view" (Legal 14). Renaming it is open.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, `bss.not-ready.privacy-legal-requirements-not-received`**: kept, with the next step changed to "read the register; where no obligation covers the matter, ask on request" (CHANGES (c)). Whether the code's description in `errors.md` should be reworded to match is for the steward.

## Context-map rows

- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements** (CHANGES (c); bss-legal-b:111 to 113; bss-data-management-security-b:259 to 262): the contract is narrowed to "an explanation of a legal requirement, on request" (Legal 14, Legal 6). The Business Support context-map row "Regulatory & compliance advisory | Privacy & data protection | legal requirements" (context-map.md line 72) and the contract's `context_map_link.carries: legal requirements` still read the old wording. The row is to be redrawn separately (CHANGES (c)); `carries` follows once the row is redrawn.
- **regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design** (pt-product-evolution-b:198): the Product Team context map (line 383) also carries the request to Service catalog & service levels. Whether the plan reaches Regulatory & compliance advisory directly on this row or through Service catalog & service levels is open, for `bss-legal` and `bss-service-management`; no text given, so the contract is unchanged.

## Glossary

- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Shared meaning "Case support"** (bss-legal-b:105): proposed for the Business Support glossary; not in it. Marked `*Proposed.*`.
- **Same contract, "Dispute; Claim"** (bss-legal-b:106): whether the Management glossary defines them is open. Marked `*Proposed.*`.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, "Legal requirements (for privacy)"** (bss-legal-b:116): the glossary says its relation to Compliance's obligations is open; after the narrowing (CHANGES (c)) the glossary entry may need rewording. Marked `*Proposed.*`.

## Left as written (fix unclear or open)

- **regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support, Links** (bss-legal-b:110): the Management capability contracts' paths were not checked; the text "their contracts are written in the same run by their own agent; not checked here" is left. Fix open.
- **ip-registration-preparation, Open questions 4 and 6** (bss-legal-b:31): left open, as the row says; not a term to mark.
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, Required row 2** (bss-legal-b:115): not marked proposed. bss-data-management-security-b:261 (applied, per CHANGES (c)) settles it as "On request (Legal 6)".
- **regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements, Context-map link realized** (bss-legal-b:114) and **regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests, Owner** (bss-legal-b:129): already carry `*Proposed:*` in the text, so nothing was added.
- **Partial marks:** legal-awareness-training guarantee 1 (second half); legal-hold-requests error rows "outside service cannot deliver" (the "Waits" step) and "requester does not approve" (the next step); off-boarding-process-development guarantee 6 (the unattended case); outside-counsel-engagement error row "firm does not deliver" (the "elsewhere" case); signature-routing guarantee 8 (the telling); records-management legal-hold contract, Records management & retention "May not" (the open clause).
