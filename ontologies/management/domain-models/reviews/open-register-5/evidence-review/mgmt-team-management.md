---
id: mgmt:review/open-register-5-evidence-review-mgmt-team-management
status: draft
owner: mgmt:subdomain/responsibilities-tmlus
---

# Evidence review: mgmt-team-management (11 December 2026)

All eight files carry flags for only two policy rows from the third open register: P-27 (a member's own TMLU is a personal stake, mgmt3-071) and P-29 (a Management TMLU record is kept 3 years, mgmt3-073). None of the 19 new notes covers either row. `EVIDENCE-PASS.md` section 6 lists P-26 to P-29 under "Flags the notes cannot support". So every flag stays as it is, and no file was changed.

| File | Flag (P-id) | Result | Note cited / reason |
| --- | --- | --- | --- |
| `ontologies/product-team/domain-models/decisions-steward-survey.md` | P-27 (mgmt3-071), line 410 | Keep | No new note covers whether a member counts in consent on their own TMLU (a governance rule, not a legal point). The brief also bars edits to decisions files. The other flags in this file (P-11, P-12, P-33 to P-37, P-48, P-52, P-53, P-57 to P-60, P-65, and fifth-register P-26 and P-28) belong to other agents. Not reviewed here. |
| `ontologies/management/domain-models/decisions-steward-survey.md` | P-27 (mgmt3-071), line 487 | Keep | Same reason as above. Decisions file, not edited. |
| `ontologies/management/domain-models/decisions-steward-survey.md` | P-29 (mgmt3-073), line 489 | Keep | `bss:rag/research-note-hiring-and-eligibility-record-keeping` (finding 1) covers hiring and background-check records under 29 CFR 1602.14 (US federal). That finding is marked [C], carried rather than read again, so it can't clear a flag by itself. It also doesn't say whether a TMLU counts as a personnel or employment record. Decisions file, not edited. The other flags in this file belong to other agents. |
| `ontologies/management/knowledge-catalog/contracts/member-tmlu-agreement.md` | P-27, guarantee 7 | Keep | No new note on how a personal stake works in consent decisions. |
| `ontologies/management/knowledge-catalog/capabilities/member-tmlu-agreement.md` | P-27, open point 5 | Keep | Same as the contract. |
| `ontologies/management/knowledge-catalog/specifications/member-tmlu-agreement.feature` | P-27, comment at line 50 | Keep | Same as the contract. |
| `ontologies/management/knowledge-catalog/contracts/member-tmlu-record-keeping.md` | P-29, guarantee 9 | Keep | The flag names the gap: no law in the RAG treats a TMLU as an employment record. That is still true. The new note's 1602.14 finding is carried and covers hiring records only. The older note `mgmt:rag/research-note-employee-records-benefits` gives the one-year federal minimum for personnel records, but it is not new and doesn't classify a TMLU. Open question 6 stays open. |
| `ontologies/management/knowledge-catalog/capabilities/member-tmlu-record-keeping.md` | P-29, retention period | Keep | Same as the contract. |
| `ontologies/management/knowledge-catalog/specifications/member-tmlu-record-keeping.feature` | P-29, comment at line 108 | Keep | Same as the contract. |

## Counts

- Clear: 0
- Narrow: 0
- Keep: 9 flags in 8 files (P-27: 5 flags, P-29: 4 flags)
- Conflict: 0

## Notes

- I found no conflicts. No note contradicts the 3-year period or the personal-stake rule.
- Two things would let the P-29 flags narrow or clear. First, US federal research, read fresh rather than carried, on whether an agreed responsibility record such as a TMLU is a "personnel or employment record" under 29 CFR 1602.14. Second, state law for the states where members work (parked under E-03), and then Canadian law.
- Business Support's P-20 and the Technical Team's P-24 reuse P-29's rule. So any future evidence on P-29 also bears on `bss-team-management` and `tech-team-management`.
