---
id: mgmt:review/open-register-5-evidence-review-tech-team-management
status: draft
owner: tech:domain/team-management
---

# Evidence review: tech-team-management (11 December 2026)

No flag in my files can be cleared. One flag (P-21, in `errors.md`) could be narrowed, but the brief forbids editing `errors.md`, so it is recorded here and not applied. No file was changed.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/technical/tools/operations/tmlu-record-keeping.yaml` (lines 220, 243) | P-24 (TMLU record kept 3 years) | Keep | No new note covers it. EVIDENCE-PASS section 6 lists P-24 as unsupported. The 3 years comes from Business Support's P-20 A and names no jurisdiction. No state or provincial employment-record law has been checked (E-03 parks it). |
| `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md` (lines 51, 71, 79, 142) | P-24 | Keep | Same reason as above. |
| `ontologies/technical/knowledge-catalog/capabilities/tmlu-record-keeping.md` (line 91) | P-24 | Keep | Same reason as above. |
| `ontologies/technical/knowledge-catalog/contracts/placed-person-admission.md` (guarantee 8) | P-74 (decline record kept 2 years, or 1 year after employment ends) | Keep | `tech:rag/research-note-sharing-employee-and-graduate-information`, finding 1: under US federal law (29 CFR 1602.14), a personnel record must be kept 1 year, so 2 years meets the minimum. But that finding is marked [C]: carried from an earlier register, not read again. Under the brief, that cannot clear a flag on its own. No state law and no Canadian law was found. |
| same file, guarantee 8 | P-29 (legal hold overrides the period) | Keep | No new note covers it. Section 6 lists P-29 as unsupported. |
| `ontologies/technical/knowledge-catalog/capabilities/placed-person-admission.md` (line 60) | P-74 | Keep | Same reason as the contract. The line says the evidence "is not yet in the RAG". That is now partly out of date: a carried US federal finding is in the RAG (the note above, finding 1). The flag stays; a later edit could point to the note. |
| same file, line 60 | P-29 | Keep | Same reason as the contract. |
| `ontologies/technical/knowledge-catalog/contracts/errors.md`, `tech.declined.data-not-allowed-in-sandbox` | P-21 (public data about an identifiable person stays out of a sandbox; tech5-067) | Narrow (not applied: the brief forbids editing `errors.md`) | `tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2 [R]: in Canada (PIPEDA, federal), public data stays personal information, except for a few listed categories. That supports the rule for Canada federal. Still missing: US federal law (not found); California is a search summary only [S] (finding 1); other states are parked (E-03). Finding 1 says California excludes some "publicly available" information from personal information. Durion's rule is stricter than that, so the note does not contradict it. Not a conflict. Proposed wording for whoever may edit the file: "needs evidence for US federal and state law; Canada federal: `tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2". The rule belongs to `tech-experimentation-innovation` (P-21 was its recommendation). |
| same file, `tech.declined.decline-record-under-legal-hold` | P-29 | Keep | No new note. Not edited (`errors.md`). |
| same file, `tech.not-ready.decline-record-retention-period-not-passed` | P-74 | Keep | Same as the P-74 rows above. Not edited (`errors.md`). |

**Counts:** clear 0, narrow 1 (not applied), keep 9, conflict 0.

## For the main session

- **The brief contradicts itself.** `FILES.md` gives me `contracts/errors.md`, but the brief's rules say not to edit `errors.md`. I followed the rule and left the file unchanged.
- Checks: `python3 scripts/validate_catalog.py` was run after this file was written (see the reply).
