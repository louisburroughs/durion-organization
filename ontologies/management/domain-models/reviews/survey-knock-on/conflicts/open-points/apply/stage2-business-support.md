---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/stage2-business-support
status: draft
owner: knowledge-steward (Business Support)
---

# Stage 2, Business Support: open points applied

Notes files read: `bss-legal.md`, `bss-procurement-advisory.md` (the other nine are other teams' and carry no Business Support row to apply).

| Notes file | Conflict (point) | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| bss-legal | 5 | Error codes needed | `bss.declined.financing-counsel-instructed-from-finance-investor-relations` | Applied: defined in `ontologies/business-support/knowledge-catalog/contracts/errors.md` (declined class, beside the dispute-counsel code, same shape; source cites OUTCOME point 5). Placeholder in `contracts/outside-counsel-engagement.md` (error-behaviour row) replaced by the code, marked *new* like its neighbours. |
| bss-legal | 2, 5 | Graph changes needed | None | Nothing to apply. |
| bss-legal | 5 | Context-map links implied | Legal to Finance & Investor Relations advice link | Not mine: the cartographer applies it. |
| bss-legal | 2 | Context-map links implied | Reword "a team vendor's risk back" (Management map) | Not mine: Management cartographer's edit. |
| bss-legal | 2 | Domain map | Open question on supplier risk covering team vendors | Applied together with the bss-procurement-advisory row below (Procurement row, `domain-map.md`). No open question on it was found in the domain map. |
| bss-legal | 5 | Domain map | Open question on who instructs financing counsel | Already done: no such open question in `domain-map.md`. Decision is in its Decisions from review rows. |
| bss-legal | 2 | Other domains' files | `bss-procurement-advisory` entries | Already done: that agent's notes list them as changed. |
| bss-legal | 2, 5 | Other domains' files | Rows for `mgmt-*` files | Not mine (Management folder). |
| bss-legal | 5 | Open points | `tools/operations/outside-counsel-engagement.yaml`: add "or counsel for a financing" to `when_not_to_use`, list the new code | Not applied: not a Stage 2 section, and the assembled `permissions.yaml` and `lexicon.yaml` would need regenerating; no generator run. Left for the generator pass. |
| bss-legal | 5 | Open points | Financing documents as a drafting scope (`bss.undecided.transaction-contract-support-scope`) | Not applied: stays open, as the notes say. |
| bss-legal | 2 | Open points | Which results apply to a team vendor contract route (signature-routing open question 9) | Not applied: stays open. |
| bss-procurement-advisory | P2 | Domain map | Procurement row (`domain-map.md`) | Applied: supplier risk condition scope, Procurement producing the result, no Procurement result for a team's own vendor, guidance and checklist on request, team keeps its own result; cites OUTCOME point 2. |
| bss-procurement-advisory | P2 | Domain map | Close `bss-vendor-exit-02` in `competency-questions.md` | Not applied: that file is not a Stage 2 target (domain map only) and the competency questions are not updated in this run. For the steward. |
| bss-procurement-advisory | P4 | Domain map | No old position | Nothing to change. |
| bss-procurement-advisory | P2 | Context-map links implied | Existing row covers it; no new row | Nothing to apply. |
| bss-procurement-advisory | P2, P4 | Other domains' files | `mgmt-shared-operations`, `pt-finance`, `tech-architecture-standards` files | Not mine (other teams' folders). |

## Check errors left in Business Support files

`python3 scripts/validate_catalog.py`: 0 errors (4,811 error codes). `validate_graphs.py` not run: no graph change. `validate_tools.py` not run: no tools file changed. No generator was run; `errors.md` carries one new code, so generated checks that count error codes (if any) were not rerun.
