---
id: mgmt:review/open-register-5-evidence-review-mgmt-risk-compliance
status: draft
owner: mgmt:subdomain/compliance
---

# Evidence review: Risk & Compliance (11 December 2026)

**Result: all 15 flags stay.** None of the 19 new research notes supports them, so no file was changed. No note contradicts a figure, period, limit or rule The Board set.

The evidence pass lists P-04 and P-21 among the flags the notes cannot support (`../EVIDENCE-PASS.md`, section 6). The one note that touches these topics is the sanctions note (`mgmt:rag/research-note-sanctions-reporting-dealing-and-compliance-programmes`). Under "Not found" it says that no allow-listed source sets standards for outside investigators. Its only finding on reporting a crime (finding 1, misprision of felony, US federal) is marked [C]: carried from earlier, not read again. A carried finding cannot clear a flag by itself (brief, rule 3).

The "P-06" in section 6 is the fourth register's late-review row (mgmt4-066), not the risk appetite row. The risk appetite row is P-06 of the fifth register (mgmt5-046). No note covers a risk appetite scale.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/management/tools/operations/controller-fraud-outside-investigation.yaml` (step open_note, investigator) | P-21 (mgmt3-065), P-04 (mgmt4-064), E-07 | Keep | Section 6 lists both as unsupported; the sanctions note found no standard for outside investigators. |
| same file (step open_note, reporting) | mgmt2-035 | Keep | Only source is the sanctions note's finding 1, which is [C] and about crime in general, not fraud reporting. Whether and by whom to report is still undecided. |
| `ontologies/management/knowledge-catalog/contracts/controller-fraud-outside-investigation.md` (guarantee 13) | P-21 | Keep | No source for the three tests (independence period, credential, declaration). |
| same file (guarantee 14) | P-04 | Keep | No source for choosing by comparing two firms. |
| same file (open question 1) | P-21, P-04, E-07 | Keep | Privilege and credentials not researched; US and Canada not checked. |
| same file (open question 4) | mgmt2-035 | Keep | As for the operation above. |
| `ontologies/management/knowledge-catalog/capabilities/risk-appetite-reporting.md` (Exceptions) | P-06 of the fifth register (mgmt5-046) | Keep | No note sources the level words averse, cautious and open. The three financial measures against P-22's limit of two tolerances is a clash between two Board answers, not with a note; it stays as open question 1. |
| `ontologies/management/knowledge-catalog/capabilities/controller-fraud-outside-investigation.md` (Exceptions, three tests) | P-21 | Keep | As for guarantee 13. |
| same file (Exceptions, how chosen) | P-04, E-07 | Keep | As for guarantee 14. |
| same file (Exceptions, reporting) | mgmt2-035, E-07 | Keep | As above. The sentence "none is in the RAG yet" is now out of date: the sanctions note covers the E-07 topic "duties to report", but only with a carried finding. |
| same file (open question 1) | P-21, P-04 | Keep | As above. |
| same file (open question 4) | mgmt2-035 | Keep | As above. |
| `ontologies/management/knowledge-catalog/specifications/controller-fraud-outside-investigation.feature` (header, not covered) | mgmt2-035 | Keep | As above. |
| same file (comment above the P-21 scenarios) | P-21 | Keep | As for guarantee 13. |
| same file (comment above the P-04 scenarios) | P-04 | Keep | As for guarantee 14. |

**Counts:** clear 0, narrow 0, keep 15, conflict 0.

## For The Board

- The capability's sentence that no research note on duties to report is in the RAG is now out of date. Updating it would cite the sanctions note without clearing the flag. I left it unchanged because the brief says to leave a flag that is kept.
- To clear the investigator flags, someone must research two things: when an investigator is engaged through outside counsel to protect privilege, and which fraud or forensic credentials count. For reporting, finding 1 must be read again and fraud-specific duties researched. Both need US and Canada sources. No allow-listed source was found this pass.
