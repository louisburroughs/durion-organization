---
id: mgmt:review/open-register-5-evidence-review-tech-experimentation-innovation
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: tech-experimentation-innovation (11 December 2026)

The two new research notes narrow the public-data flag (P-21) but clear nothing. The sandbox-records flags (P-71, and P-24's periods) stay, because every finding in the records note is carried from earlier files, not read again. No note contradicts a figure, period, limit or rule The Board set.

Notes used:

- Public data about people: `tech:rag/research-note-public-data-about-people-california-and-canada`. Finding 2 (Canada, read again): under PIPEDA, Canada's federal private-sector privacy law, public data stays personal information outside a few listed kinds. Finding 1 (California) is from a search summary only.
- Sandbox records: `tech:rag/research-note-sandbox-records-retention`. All four findings are carried [C]: no US federal or Canadian federal rule sets a period for sandbox records; where records hold personal data, keep no longer than needed (California, PIPEDA); otherwise only a legal hold applies.

Paths below are under `ontologies/technical/`.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `tools/operations/sandbox-provisioning.yaml` (`open_note`) | P-21 (tech4-093) | Narrow | Canada federal cleared with the public-data note, finding 2. Still flagged: US federal and state law (California known only from a search summary; no other state covered). |
| `knowledge-catalog/contracts/sandbox-provisioning.md` (open question 3) | P-21 | Narrow | As above; note added to `sources`. |
| `knowledge-catalog/specifications/sandbox-provisioning.feature` (header) | P-21 | Narrow | As above. |
| `knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md` (point 4) | P-21 | Narrow | As above; note added to `sources`. |
| same policy ("Not settled", P-21 line) | P-21 | Narrow | As above. |
| same policy (point 6) | P-71, P-24 periods (tech4-091) | Keep | Records note findings are carried [C] only. Wording changed from "no research note covers" to name the note and say why it does not settle the point; note added to `sources`. |
| same policy ("Where it comes from", third register) | P-71 | Keep | Same reason. |
| same policy ("Not settled", P-24 line) | P-24 periods (tech4-091, tech5-077) | Keep | No period set for these kinds; the spending-records research (tech5-077) has not returned; the note's tax finding is carried. |
| `knowledge-catalog/capabilities/sandbox-upkeep.md` (records bullet) | P-71 | Keep | Carried findings only. |
| same capability (open question 5) | P-24 periods (tech4-091, tech5-077) | Keep | As for the policy's P-24 line. |
| same capability (open question 8) | P-71 | Keep | Wording changed to name the note and say its findings are carried; note added to `sources`. |
| `knowledge-catalog/contracts/sandbox-upkeep.md` (published retention period) | P-71 | Keep | Carried findings only. |
| same contract (precondition 4) | P-71 | Keep | Same reason. |
| same contract (guarantee 7) | P-71 | Keep | Same reason. |
| `tools/operations/sandbox-upkeep.yaml` (record-store note) | P-71 | Keep | Same reason. |
| same file (`open_note`) | P-71 | Keep | Same reason. |
| `knowledge-catalog/specifications/sandbox-upkeep.feature` (header, P-71) | P-71 | Keep | Same reason. |
| same specification (header, P-24) | P-24 periods | Keep | Same reason. |

**Counts:** clear 0, narrow 5, keep 13, conflict 0.

## Points for The Board (not conflicts)

- **P-21 and California.** The search summary says California excludes some publicly available information from "personal information". The Board's rule is stricter: it keeps all public data about an identifiable person out of a sandbox. A policy may be stricter than the law, so this is not a contradiction. Nothing was changed.
- **Different P-21s.** `EVIDENCE-PASS.md` section 6 lists "P-21" among flags no note supports and maps the public-data note to P-78. The flag in these files is the fifth register's P-21 (tech5-067), whose question is evidence row tech4-093, the row the public-data note covers. Section 6's P-21 may be a different register's P-21. I used the note on that basis.
