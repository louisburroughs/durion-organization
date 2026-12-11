---
id: mgmt:review/open-register-5-evidence-review-bss-data-management-security
status: draft
owner: bss:subdomain/records-management-retention
---

# Evidence review: Data Management & Security (11 December 2026)

One flag is cleared, ten are narrowed and ten are kept. No note contradicts a figure, period, limit or rule The Board set, so there are no conflicts. Three points for The Board to watch are listed after the table.

**How the brief's rule 3 was applied.** A finding marked [S] (search summary only) never clears or narrows a flag. A finding marked [C] (carried from earlier research, not read again) may narrow a flag, and is cited as "carried". The one clear (P-43) rests on earlier notes that record their sources as read (`mgmt:rag/research-note-employment-eligibility`, `mgmt:rag/research-note-background-checks`, both checked 4 December 2026).

**What "narrow" leaves.** Each figure below is a choice The Board made. The notes can show that a figure meets the US federal minimum, or that no law sets one. They cannot show why Durion picked that figure. So each narrowed flag still asks for the reason for the figure, and for state law (parked as E-01/E-03).

Paths below are under `ontologies/business-support/knowledge-catalog/`.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `capabilities/access-revocation.md` | What "promptly" means (P-10, bss3-057) | Keep | `bss:rag/research-note-ending-a-leavers-access-nist-ps-4` has only [S] findings, and the text of NIST PS-4 (the control for ending a leaver's access) was not read. Its findings suggest no law sets a time, so the timings are Durion's choice. That must be read from the source before the flag moves. |
| `capabilities/retention-schedule-management.md` | Restricted stores: separate keeping and retention length of check records (no P-id; mgmt-090) | Narrow | `bss:rag/research-note-hiring-and-eligibility-record-keeping` finding 4 (carried): no US federal rule found requiring I-9 and background-check records to be kept apart; medical information is kept apart. Federal periods are now cited under P-43. Still open: state rules. |
| same | Applicant records of candidates not hired, 2 years (P-18, bss3-065) | Narrow | `bss:rag/research-note-selection-and-applicant-records` findings 15 and 17 (read): 1-year federal minimum and no maximum. `bss:rag/research-note-hiring-and-eligibility-record-keeping` finding 2: 2 years meets it. Still open: why 2 years (California asks that the period be disclosed and no longer than reasonably necessary), other states. |
| same | Hiring check and work-eligibility records (P-43, mgmt3-083) | Clear | `mgmt:rag/research-note-employment-eligibility` finding 12 (Form I-9 period, read); `mgmt:rag/research-note-background-checks` finding 10 (29 CFR 1602.14, 1 year, read); `bss:rag/research-note-hiring-and-eligibility-record-keeping` finding 1. The row says "US federal only", and that label stays. |
| same | Management TMLU record, 3 years (P-29, mgmt3-073) | Keep | No note covers it (EVIDENCE-PASS section 6). |
| same | Raw research material, 12 months (P-12, bss3-059) | Narrow | `bss:rag/research-note-using-customer-data-in-analysis` findings 1 (carried) and 6: no US federal limit; California asks for disclosure and no longer than reasonably necessary. `bss:rag/research-note-de-identification-standards` findings 1 to 3: the tests for "de-identified". Still open: Canada (finding 4 is [S] only), other states, why 12 months. |
| same | Usability and research session material (P-52, pt3-057) | Narrow | `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` findings 3 and 6 (carried): no US federal period for recordings; California disclosure rule. `bss:rag/research-note-de-identification-standards` finding 1 (read): masking alone does not make data anonymous in Canada. Still open: other states, Canada's retention rule, why 90 days and 2 years. |
| same | Member feedback on talent practices, 12 months (P-72, tech3-055) | Keep | `tech:rag/research-note-sharing-employee-and-graduate-information` finding 1 says only that such feedback may fall outside 29 CFR 1602.14 unless used in a decision about a person. It gives no source for the period. See watch point 1. |
| same | Declined placement, 2 years (P-74, tech3-057) | Narrow | `tech:rag/research-note-sharing-employee-and-graduate-information` finding 1 (carried) and `bss:rag/research-note-selection-and-applicant-records` finding 15 (read): 1602.14 covers the record, 1-year minimum, met. Still open: states, Canada, why 2 years. |
| same | Retired sandbox records (P-71, tech3-054) | Narrow | `tech:rag/research-note-sandbox-records-retention` findings 1 and 2 (carried): no US federal or Canadian period; California and Canadian rules apply if the records hold personal data. Still open: state law, why these periods, and the access and logging rules, which no note covers. |
| same | Unaccepted customer environment, 30/90 days (P-18, bss4-072) | Keep | No note gives a period for it. The retention-and-disposal note covers only the disposal method (P-53). |
| same | Business Support TMLU record (P-20, bss4-074) | Keep | No note (EVIDENCE-PASS section 6 lists P-20 as unsupported). |
| same | Talent feedback per-item date and hold pause (P-27, P-28, tech4-079) | Keep | No note (section 6 lists P-27 and P-28 as unsupported). |
| same | Declined placement under a legal hold (P-29, tech4-080) | Keep | No note (section 6 lists P-29 as unsupported). |
| same | Retired sandbox records, wider scope (P-24, tech4-076) | Keep | No note (section 6). `tech:rag/research-note-sandbox-records-retention` finding 4 leaves open whether sandbox spending records count as tax records. That is the gap this flag names. |
| `capabilities/records-disposal.md` | Disposal method and proof (P-53, pt3-058) | Narrow | `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` finding 2 (read): no US federal rule found on purging backups early or on a disposal certificate; reasonable measures and vendor checks for consumer-report data (16 CFR 682.3). Still open: state disposal laws, Canada, NIST SP 800-88 (not read). See watch point 2. |
| `policies/privacy-requirements-published-once-for-every-team.md` | Sandbox data lists, item 11 (P-78, tech3-061) | Narrow | `tech:rag/research-note-public-data-about-people-california-and-canada` finding 2 (read): in Canada, public data about a person stays personal information. That supports keeping such data out (rule 16). Still open: the rest of the list, and US law. |
| same | Public data about an identifiable person, rule 16 (P-21 A, tech5-067) | Narrow | Same note, finding 2 (read), answers the Canadian federal part. Still open: US federal and state law. California is held only as a search summary (finding 1). See watch point 3. |
| same | Aggregated feedback minimums, open question 9 (P-26 A, pt5-071) | Keep | No note (section 6 lists P-26). `bss:rag/research-note-de-identification-standards` finding 2 mentions minimum group sizes as a Canadian safeguard, but only as a search summary. No figure is proposed. |

**Counts:** clear 1, narrow 10, keep 10, conflict 0. (Of the narrow results, one flag, the restricted-store line, has no P-id.)

## Points for The Board to watch (not conflicts)

1. **P-72.** If raw talent feedback were ever used in a decision about a person, 29 CFR 1602.14 (US federal) would require keeping it at least 1 year from that decision. That would be longer than "within 12 months". As written, P-72 keeps the feedback apart from progress records, so the note does not contradict it (`tech:rag/research-note-sharing-employee-and-graduate-information`, finding 1, read from context).
2. **P-53.** An earlier note summarises Canadian regulator guidance (not law) as listing the destruction of copies and backups among disposal methods (`bss:rag/research-note-selection-and-applicant-records`, finding 21). P-53 lets backups expire normally. That guidance is not one of the notes named for P-53, and the guidance was not read here, so this is only a point to check when Canada is researched.
3. **P-21 A.** A search summary says California excludes some publicly available information from "personal information". Rule 16 is stricter than that. That does not contradict The Board's rule, but the California finding needs reading before anyone relies on it.

## Files changed

- `capabilities/retention-schedule-management.md`
- `capabilities/records-disposal.md`
- `policies/privacy-requirements-published-once-for-every-team.md`

`capabilities/access-revocation.md` is unchanged. `python3 scripts/validate_catalog.py`: 0 errors.
