---
id: mgmt:review/open-register-5-evidence-review-bss-team-management
status: draft
owner: bss:domain/team-management
---

# Evidence review: bss-team-management (11 December 2026)

Every "needs evidence" flag in my six files stays. The flags sit on two Board answers: P-09 (third register: which commitment facts Team Management may pass to Work-to-commitment matching) and P-20 (fourth register, bss4-074: a TMLU record is kept 3 years after the member leaves or is replaced; the marked copy follows it, P-44). Both flags ask about **state law** (state privacy law for P-09; state or provincial employment-record and contract-claim periods for P-20, parked as E-02 and E-03).

`EVIDENCE-PASS.md` section 6 names no new note for either. It lists P-09, P-20 and P-44 under "Flags the notes cannot support". I checked the two new notes closest to the topic anyway:

- `bss:rag/hiring-and-eligibility-record-keeping` covers US federal, California and Canada federal only, and says other states and provinces are not covered. Its personnel-record finding (29 CFR 1602.14, one year) is carried [C], not read again, and is about hiring records, not a member agreement. It does not clear P-20.
- `tech:rag/least-privilege-for-ai-agent-tools` supports narrow access grants for AI agents, which the files already require (bss2-060). It says nothing about state privacy law, which is what the P-09 flag asks.

No files were changed. `validate_catalog.py`: 0 errors.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `business-support/tools/operations/tmlu-record-keeping.yaml` (read-commitment-facts open_note) | P-09 | Keep | No note covers state privacy law where members work; section 6 lists P-09 as not supportable |
| `business-support/tools/operations/tmlu-record-keeping.yaml` (retention schedule input note) | P-20, P-44 | Keep | No note covers state or provincial employment-record or contract-claim periods (E-02, E-03 parked) |
| `business-support/tools/operations/tmlu-record-keeping.yaml` (dispose operation open_note) | P-20 | Keep | As above |
| `business-support/knowledge-catalog/contracts/work-to-commitment-matching.md` (open question 1) | P-09 | Keep | As for P-09 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (input: retention schedule) | P-20, P-44 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (precondition 3) | P-20 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (guarantee 4) | P-20 | Keep | As for P-20 above; the federal hiring-record minimum in `bss:rag/hiring-and-eligibility-record-keeping` is carried [C] and does not concern TMLUs |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (guarantee 8) | P-09 | Keep | As for P-09 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (sources paragraph) | P-20 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (open question 2) | P-20 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` (open question 8) | P-09 | Keep | As for P-09 above; Data Management & Security's confirmation of the wider list is also still owed |
| `business-support/knowledge-catalog/capabilities/tmlu-record-keeping.md` (how long a record is kept) | P-20, P-44 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/capabilities/tmlu-record-keeping.md` (open question 2) | P-20 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/policies/business-support-team-keeps-its-own-tmlu-records.md` (rule 5) | P-09 | Keep | As for P-09 above |
| `business-support/knowledge-catalog/policies/business-support-team-keeps-its-own-tmlu-records.md` (rule 6) | P-20 | Keep | As for P-20 above |
| `business-support/knowledge-catalog/specifications/tmlu-record-keeping.feature` (retention comment) | P-20 | Keep | As for P-20 above |

**Counts:** clear 0, narrow 0, keep 16, conflict 0.

What would clear these flags: research into the privacy and employment-record law of the states where members work, which waits on the list of states (E-03, parked by The Board).
