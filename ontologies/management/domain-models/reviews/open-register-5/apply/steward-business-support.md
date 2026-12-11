---
id: mgmt:review/open-register-5-apply-steward-business-support
status: draft
owner: mgmt:subdomain/governance
---

# Fifth open register, apply step 2: steward for Business Support

Read: all 30 notes in this folder, `APPLY.md`, the sources it names. Not touched: other teams' files, context-map tables, generated files. `validate_graphs.py`: 0 errors. `generate_agents.py`: run.

## Applied

**errors.md** (`ontologies/business-support/knowledge-catalog/contracts/errors.md`)
- Added `bss.not-permitted.pattern-not-checked-for-walk` (bss5-035; meaning as in the `bss-coaching-advice` note; Proposed shape).
- Added `bss.not-ready.notice-period-not-ended` (bss5-039; candidate wording from `bss-marketing-analytics-enablement`). Cited by six contracts and six tool designs.
- Widened `bss.declined.records-under-legal-hold`: "Raised by" now includes `people-practice-materials-feedback` (bss5-053). Meaning unchanged.
- Retired `bss.undecided.signature-limit-for-contract-change-or-ending` (bss5-045; no replacement; guarantee 18 of `signature-routing`). Grep: no contract table or tool design, in any team, cites it.
- Retired `bss.undecided.own-profit-share-on-membership-change` (P-08; no replacement). No contract table or tool design cites it. Still cited by `ontologies/business-support/domain-models/competency-questions.md` only (flagged for retest under bss5-013).
- Narrowed `bss.undecided.own-emergency-referral-route`: the link now has a contract; the code stays only for "what makes an issue one that cannot wait for consensus" (`bss-team-management`).
- `bss.undecided.vendor-check-required` (bss5-014): already retired in the fourth register; row kept. Still named in prose and in `competency-questions.md` and review notes only.
- `bss.undecided.p-l-view-readers`: already retired; `bss.not-permitted.p-l-view-reader-not-named` exists.

**Graph** (`ontologies/business-support/knowledge-graph/graph.yaml`)
- `bss:journey/anonymised-pattern-sharing`, stage 4 gap: reworded. `bss:capability/data-protection-impact-checks` holds the check (bss5-034 C), the coach hands over the stripped pattern, the walk receives only a checked pattern (bss5-035), P-16 still needs evidence (bss5-075). The `uses` edge already existed.
- `bss:journey/over-limit-purchase-advice`, stage 3: removed the `uses` edge to `mgmt:capability/team-spending-decisions` (bss5-049); removed `mgmt:role/financial-controller` from the stage roles and reworded the gap (R-05; accountable CEO, contributing Corporate secretary). Kept `above-limit-purchase-decision` and `above-limit-contract-signature`.
- New edge `bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget` ("destination of the Management Team's own share", bss5-062 edge 1).
- New edge `bss:capability/team-risk-reporting` `relates_to` `mgmt:capability/risk-insight-sharing` (bss5-062 edge 2).
- New edge `bss:role/bss-membership-coordinator` `relates_to` `bss:capability/team-usage-reporting` (member count, number only; R-01). The other three roles' edges belong to their own teams' stewards.
- New Concept node `bss:term/deadlock-of-the-management-team` (for the glossary pointer entry).
- No new role nodes.

**Glossary** (`ontologies/business-support/knowledge-catalog/glossary.md`)
- Added the pointer entry "Deadlock (of the Management Team)" (bss5-060): C-01 definition; route "Business Support's coaching, then the CEO or the CTO, then the board of directors"; cited to `own-deadlock-handling` guarantees 16 and 17 and E-1, not to the "Consensus (Management Team)" entry.
- bss5-019: already in place. "Help has ended" has an entry, and "Steps already taken" already says facilitation is a step for every matter. Nothing to add.
- bss5-018: the glossary no longer holds the word "direction" for a hiring decision. Nothing to change.

**Domain map and role map**
- `domain-models/domain-map.md`: C15 taken off the parked list as settled; added open question 2, the number of periods after which a merged confidential-service line is withheld (P-16; figure still open). C10 text was already correct (rule settled, figure open).
- Two-boards sweep in `domain-map.md` (lines 99 and 168) and `role-map.md` and the graph (consensus steward role description): "The Board" changed to "the board of directors" where it describes a step in the human teams' process. Decision citations kept. `context-map.md` prose: no "The Board" for a human step; nothing to change. `python3 scripts/generate_agents.py` run (29 agents written).

## Not applied (with reason)

- **Context-map and generated files:** not mine (cartographer, main session). Rows listed in the notes under "Context-map links implied" are for the cartographer.
- **Optional `documented_by` edges** from `bss:subdomain/consensus-decisions-escalation` and `bss:subdomain/membership-hiring` to the new contracts (`bss-team-management`): no source asks for them.
- **Mirror edge** from `bss:subdomain/contract-support` for the Technical contract `technology-research-experiments-to-contract-support-unclear-licence-terms` (`tech-experimentation-innovation`): "the steward's call"; no source decides, and the Technical contract has no event named (its open question 1).
- **Role-to-capability edges** for `pt:role/membership-coordinator`, `tech:role/membership-coordinator`, `mgmt:role/management-membership-steward`: other teams' stewards.
- **bss5-016** (retire the three credit-or-refund codes together): waits for the dollar cap figure (P-02).
- **Fourth-register RAG note** (`bss:rag/usc-42-2000e-7` said "Government of Canada"): the manifest already reads "US federal government work". Nothing to do.
- **Shared meaning rows in the deadlock-coaching contract** (`consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`): left to `bss-coaching-advice` (their Stage 2). Term ids to use: `bss:term/help-has-ended` and `bss:term/deadlock-of-the-management-team`.
- **Rows for domain agents** (the many "Other domains' files" rows addressed to `bss-*`, `mgmt-*`, `pt-*`, `tech-*` agents): not a steward's.
- **Stray files:** `find` shows no `*.tmp-unused` or similar in the Business Support catalog or tools folders.
- **Two-boards sweep, remaining "The Board" wording left on purpose:** "set by The Board each year" for the product reserve (P-37) in `profit-participation-calculation` (capability, contract, tool design), and "figure for The Board to set" (P-15, P-16, P-28) in several capability entries and `retention-schedule-and-legal-holds-reach-everything.md`. They record a figure The Board set or will set, which reads as a decision citation. Whether the yearly setting should read "the board of directors" is not decided by any source (P-03 says "the board of directors sets it each year" for the Management Team's share only).

## Still open

1. `bss-data-management-security` open point: the scenario "In an outside fraud investigation Compliance holds the hold notice" still ends "Accounting & financial reporting is told only which records to preserve", which no longer holds after mgmt5-012 A. No source gives the new wording; for `bss-data-management-security` or `mgmt-risk-compliance`.
2. `competency-questions.md` still cites the two codes retired above and `bss.undecided.vendor-check-required` (bss5-013 retest).
3. Capability `anonymised-pattern-sharing`, open question 3 (privacy check), still says the home journey puts the check "at stage 2". The graph has it at stage 4 (bss4-063). The wording is `bss-coaching-advice`'s file; the contract's open question 3 should say the check is held by `data-protection-impact-checks` (their Stage 2 and `bss-data-management-security`'s row).
4. `validate_catalog.py` still reports 9 errors, none from my edits: the Business Support one is `service-catalog-publication.md` citing `mgmt.declined.service-agreement-change-not-agreed`, which is not in any `errors.md` (Management's steward). Others are Product Team and Technical codes.
5. bss5-043 operation id `notify-deal-request-count` against the consented `report-deal-request-count`: the tool check accepts no `report` verb (`bss-legal` open point 1).
6. P-29: whether the cost allocation method is adopted now or when Accounting issues the policy (`bss-financial-advisory` open point 1); `bss.not-ready.cost-allocation-method-not-in-force` kept as it is.
