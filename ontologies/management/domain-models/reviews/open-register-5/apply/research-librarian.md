---
id: mgmt:review/open-register-5-apply/research-librarian
status: draft
owner: Durion Product Team
---

# Research librarian: E-01 and E-02 (11 December 2026)

> Evidence, not policy. Pages fetched 11 December 2026 on allow-listed hosts only, through a fetch summary: check wording before a rule relies on it. US federal and Canada federal only; **states not checked** (E-03 parks the list). No personal data. Nothing invented.

## Changed

- Added `ontologies/management/rag/sources/research-notes/record-retention-legal-hold-sanctions-federal.md` and three manifest entries in `ontologies/management/rag/manifest.yaml` (`mgmt:rag/research-note-record-retention-legal-hold-sanctions`, `mgmt:rag/ecfr-31-501-601`, `mgmt:rag/irs-how-long-should-i-keep-records`). Appended only; the manifest parses.

## E-01: the ten items

| Id | Finding (US federal unless stated) | Answers it? |
|---|---|---|
| bss5-078 | OFAC: transaction records kept at least 10 years; blocked-property records while blocked plus 10 years (31 CFR 501.601, eCFR). What checks a team must run before signing a vendor contract: not stated. Canada statute part: not read. | partly |
| bss5-089 | EEOC: hiring records including applicants not hired kept 1 year (29 CFR 1602.14); ADEA applicant records 1 year (29 CFR 1627.3). Canada, states: not checked. | partly (federal) |
| bss5-090 | ISM and CIPS: the pages fetched (ism.ws home; cips.org returned 403) gave no bid-comparison guidance. Sales tax on quotes: not researched (needs states). | no |
| bss5-091 | As bss5-089, plus the 3-year ADEA payroll period and the plan-records rule. Which period fits the TMLU record is Durion's choice; the sources set minimums for payroll and hiring records, not for TMLUs. | partly |
| tech5-077 | IRS: income-tax records generally 3 years, employment tax at least 4 years, asset records until the limit for the disposal year. Whether sandbox spending records are tax books: the page does not say. Canada: the CRA page URL returned 404, not read. | partly |
| tech5-081 | EEOC legal hold: relevant records kept until final disposition (29 CFR 1602.14). Employee feedback records as such: not stated; read from context only. | partly |
| tech5-082 | Same rule covers applications and test papers of unsuccessful candidates for the same job, so a hold overrides disposal of a decline record when a charge is filed or suit brought. | partly (yes for hiring records) |
| tech5-083 | 1 year from the record or action (later), 1 year after involuntary termination. P-74's "2 years or 1 year after employment ends" is longer than the federal minimum; sources do not say it is required. States, provinces: not checked. | partly |
| pt5-083 | Canada: PIPEDA consent must be meaningful and can be withdrawn; consent demanded only for what the purpose needs. TCPS 2 page (`ethics.gc.ca`) loaded but only as a table of contents, with the site moving to srcr.canada.ca; chapter 3 text not read. US federal and FTC page: not found (FTC URL returned 404). | partly |
| pt5-089 | Canada: same PIPEDA consent finding. US: FTC and California agency pages not read this run. | partly (Canada only) |

## E-02: licence check on the 26 notes (mgmt4-076 to 079, bss4-080 to 094, tech4-090 to 094, pt4-090 to 096)

Result of the check this run:

- **Passes, may be stored:** US federal works: eCFR, OFAC, IRS, EEOC, DOL, USCIS (17 U.S.C. 105 reasoning: federal government works have no US copyright; I did not fetch each agency's own notice).
- **Pass for linking only:** `canada.ca`: terms checked on the Government of Canada terms page. Non-commercial reproduction is allowed with accuracy, credit and a link; commercial redistribution needs written permission; third-party content is excluded. Durion's use is commercial, so link, do not store. `priv.gc.ca` and `laws-lois.justice.gc.ca`: terms page not read; link only.
- **Not settled:** `nist.gov` publications (the terms page does not say they are US Government works; a separate NIST statement exists and was not read); Cornell LII (its licence page returned 404, so Cornell stays "linked only, not stored" as already recorded); OWASP (page names no licence, only a Foundation copyright notice); California statute PDFs and `cppa.ca.gov` (not read).
- **Notes added:** one (above), because every source it cites is a US federal work or linked-only Canadian page. The other 25 notes as proposed in the fourth register were **not added**: their content was held only as a candidate list in `open-register-4/round-1/research-librarian.md`, and the sources they rest on were not re-fetched in this run. Rows with no RAG candidate (mgmt4-080, bss4-081, bss4-085, bss4-090, bss4-092) need nothing.
- Fourth-register note for the steward: `bss:rag/usc-42-2000e-7` records "Government of Canada" for a US Code section; not edited by me.

## Could not do

- State and provincial law (E-03). No state or province researched, no new hosts proposed beyond the earlier candidates.
- Items with no stated question (E-05): bss5-076, tech5-076, pt5-090 wait for their owners to state the legal question.
- bss5-090 bid guidance: no usable page on ISM or CIPS this run.
- Canada federal statute text (`laws-lois.justice.gc.ca` loads now, no section read), CRA retention page (404), TCPS 2 chapter text, FTC and California pages for pt5-083 and pt5-089 (404 or not read).
- The 25 other notes and the NIST, OWASP, Cornell and `priv.gc.ca` licence checks.

## E-04 host status (retry, as The Board answered)

- Loaded this run: `laws-lois.justice.gc.ca`, `ethics.gc.ca` (moving to srcr.canada.ca).
- Not retried: `delcode.delaware.gov`, `fightspam.gc.ca`, `crtc.gc.ca`.
- `www.cips.org` returned 403; `www.ecfr.gov` loaded.

## Graph changes, error codes, context-map links, other domains' files, W rows

None.

## Open points

- E-06 stays undecided; no research done.
- Who adds the other 25 notes and when (next research run, after the NIST, OWASP and Canadian licence checks).
