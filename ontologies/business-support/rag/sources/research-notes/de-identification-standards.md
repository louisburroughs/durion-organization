---
id: bss:rag/research-note-de-identification-standards
kind: research-note
status: draft
owner: TBD
reviewed: 2026-12-11
journeys: []
---

> **Evidence, not policy.** A research note by the research librarian (evidence pass of the fifth open register, 11 December 2026). It is Durion's own summary: no source text is stored, every source is linked. It decides nothing. US federal, California and Canada federal only; **other states and provinces are not covered** (E-03 parks them). Each finding carries a mark: **[R]** page read again on 11 December 2026 through a fetch summary; **[C]** carried from the research files of the third and fourth open registers (`open-register-3/round-1/research-evidence.md`, `open-register-4/round-1/research-librarian.md`) and not read again; **[S]** known only from a search summary, page text not read. Check the wording against the source before a rule relies on it.

# De-identification standards (US federal, California, Canada federal)

Applies to: Business Support (Data Management and Security, Coaching and Advice), Technical Team (masking, tech4-090). Rows covered: bss4-080, bss4-087, tech4-090.

## Findings

1. **[R] Canada (PIPEDA): information is personal if there is a "serious possibility" someone could be identified from it, alone or with other data.** Removing names or other identifiers does not by itself make data anonymous. Source 1.
2. **[C] Canada: in March 2026 the Privacy Commissioner found that removing names, phone numbers and email addresses was not enough to show data was anonymised.** Anonymisation is an ongoing, demonstrable process. Source 2. A finding on mobility data (Public Health Agency of Canada, 2022-23) adds that de-identification alone is generally not enough without safeguards such as contracts and minimum group sizes **[S]**. Source 3.
3. **[C] California: data is "deidentified" only if it cannot reasonably be linked to a consumer and the business takes reasonable measures, publicly commits not to re-identify, and binds recipients by contract** (Civil Code 1798.140(m)). The CCPA applies only to a business that meets one of its thresholds; whether Durion does is not recorded. Source 4.
4. **[S] US federal: the FTC's 2012 privacy report uses the same three-part test.** Breaking a public promise can be acted on under section 5 of the FTC Act. Source 5 (PDF not read).
5. **[C] US federal health law (HIPAA) has two methods, but only for covered health entities** (45 CFR 164.514). Probably not Durion's case. Source 6.
6. **No law found that names a masking method for data handed to a sandbox (tech4-090).** The purpose rules apply: California (use must fit disclosed purposes and be necessary and proportionate, 1798.100(c)) **[C]** and PIPEDA (use beyond the identified purposes needs consent) **[C]**. Read from context: data that passes the de-identification tests falls outside these rules, which supports masking before hand-over.
7. **Coaching patterns (bss4-080):** whether a stripped pattern is still personal information is a fact for each case; in small teams re-identification risk is higher (read from context).

## Not found

Other states' definitions, Quebec, GDPR (pseudonymised data is personal data there; not researched).

## Sources

1. OPC, Interpretation Bulletin "Personal Information", https://www.priv.gc.ca/en/privacy-topics/privacy-laws-in-canada/the-personal-information-protection-and-electronic-documents-act-pipeda/pipeda-compliance-help/pipeda-interpretation-bulletins/interpretations_02/ (Government of Canada; link only)
2. PIPEDA Findings #2026-001, https://www.priv.gc.ca/en/opc-actions-and-decisions/investigations/investigations-into-businesses/2026/pipeda-2026-001/
3. OPC mobility-data investigation, https://www.priv.gc.ca/en/opc-actions-and-decisions/investigations/investigations-into-federal-institutions/2022-23/pa_20230529_phac/
4. California CCPA statute, https://cppa.ca.gov/pdf/20260101_ccpa_statute.pdf (state material; link only)
5. FTC, Protecting Consumer Privacy in an Era of Rapid Change (2012), https://www.ftc.gov/sites/default/files/documents/reports/federal-trade-commission-report-protecting-consumer-privacy-era-rapid-change-recommendations/120326privacyreport.pdf
6. 45 CFR 164.514, https://www.law.cornell.edu/cfr/text/45/164.514
