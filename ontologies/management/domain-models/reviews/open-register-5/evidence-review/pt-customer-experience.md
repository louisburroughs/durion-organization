---
id: mgmt:review/open-register-5-evidence-review-pt-customer-experience
status: draft
owner: mgmt:subdomain/governance
sources: [BRIEF.md, FILES.md, ../EVIDENCE-PASS.md]
---

# Evidence review: pt-customer-experience (11 December 2026)

Only one flag could be narrowed: the safeguards for customer discovery research (P-57). The rest stay as they are, because no new note covers them or the notes that do were carried over from earlier registers and not read again. There are no conflicts with a figure The Board set.

P-ids are counted per register, so a P-id here is not the same as a P-id with the same number in `EVIDENCE-PASS.md` section 6. That section uses the third register's numbers, which is why "P-18", "P-26" and "P-42" there mean other rows.

All paths are under `ontologies/product-team/`.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `knowledge-catalog/contracts/customer-discovery-research.md` (guarantee 7, open question 1) | Safeguards for discovery research (register 3, P-57; pt5-083) | Narrow | `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4, both read again. US federal law allows recording with one party's consent, and Canada's research-ethics policy (TCPS 2) asks for voluntary consent, the right to withdraw and full information first. Both fit P-57's points on taking part voluntarily and hearing what happens first. Still missing: state law (some states need every party's consent to a recording; E-03), Canadian privacy law (finding 5 was carried, not read again), whether TCPS 2 applies to Durion at all, and the consent rules for non-customers. |
| `knowledge-catalog/capabilities/customer-discovery-research.md` | P-57 (register 3) | Narrow | As above. |
| `knowledge-catalog/specifications/customer-discovery-research.feature` (header and P-57 comment) | P-57 (register 3) | Narrow | As above. |
| `knowledge-catalog/contracts/customer-discovery-research.md` (guarantees 7 and 9, open question 7) | Fresh consent and team consensus before a new use; who may approach non-customers (register 4, P-42; pt5-083) | Keep | Only carried findings bear on it: Canada's privacy law asks for express consent for an unexpected use (finding 5) and California's definition of consent (finding 3). Carried findings don't clear a flag. No source says whether the rule meets consent law for non-customers. |
| `knowledge-catalog/capabilities/customer-discovery-research.md` | P-42 (register 4) | Keep | As above. |
| `knowledge-catalog/specifications/customer-discovery-research.feature` (header, P-42 comment) | P-42 (register 4) | Keep | As above. |
| `tools/operations/customer-discovery-research.yaml` | P-42 (register 4; pt5-083) | Keep | As above. |
| `knowledge-catalog/contracts/customer-discovery-research.md` (guarantee 8) | Recordings 90 days, masked notes 2 years, what "masked" means (register 3, P-52) | Keep | `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` finds no federal period for research recordings (finding 6) and California's "no longer than reasonably necessary" rule (finding 3). Both were carried, not read again. Its one finding that was read again (16 CFR 682.3) covers only consumer-report data. For The Board: `bss:rag/research-note-de-identification-standards`, finding 1 (read again), says that under Canada's privacy law, removing names and identifiers does not make data anonymous. So masked notes are still personal data. This doesn't contradict P-52, which defines "masked", not "anonymous". |
| `knowledge-catalog/capabilities/customer-discovery-research.md` | P-52 (register 3) | Keep | As above. |
| `knowledge-catalog/specifications/customer-discovery-research.feature` (P-52 comment) | P-52 (register 3) | Keep | As above. |
| `knowledge-catalog/contracts/customer-off-boarding.md` (guarantee 11, settled point 3) | A subscription ends 90 days after the stop, with reminders at 30 and 60 days (register 3, P-34) | Keep | Section 6 says the unclaimed-property note covers only the suspense-money part of P-33 to P-38, and that "the timing figures themselves have no source". Its 5-year abandonment periods (Delaware) are about money owed, not this period, so there is no conflict. |
| `knowledge-catalog/capabilities/customer-off-boarding.md` | P-34 (register 3) | Keep | As above. |
| `knowledge-catalog/specifications/customer-off-boarding.feature` | P-34 (register 3) | Keep | As above. |
| `knowledge-catalog/contracts/stopped-service-customer-handling.md` (guarantee 6) | A paid service not resumed within 4 hours becomes an incident (register 3, P-33) | Keep | As above: no source for the timing figures. |
| `knowledge-catalog/contracts/stopped-service-customer-handling.md` (guarantee 7) | P-34 (register 3) | Keep | As above. |
| `knowledge-catalog/capabilities/stopped-service-customer-handling.md` | P-34 (register 3) | Keep | As above. |
| `knowledge-catalog/specifications/stopped-service-customer-handling.feature` | P-34 (register 3) | Keep | As above. |
| `knowledge-catalog/contracts/feedback-collection-and-consolidation.md` (guarantee 6) | Minimum group sizes for aggregated feedback (register 5, P-26) | Keep | Section 6 names no note for this flag. The de-identification note mentions minimum group sizes as a safeguard only in a carried and search-summary finding (finding 2), and gives no legal threshold. |
| `knowledge-catalog/specifications/feedback-collection-and-consolidation.feature` | P-26 (register 5) | Keep | As above. |
| `tools/operations/feedback-collection-and-consolidation.yaml` | P-26 (register 5) | Keep | As above. |
| `knowledge-catalog/contracts/support-performance-measurement.md` (guarantee 8, open question 2) | Law on surveying customers about satisfaction (register 4, P-39; pt5-056, pt5-089) | Keep | No note covers pt5-089. Section 6 lists P-39 among the flags the notes cannot support. |
| `knowledge-catalog/capabilities/support-performance-measurement.md` | P-39 (register 4; pt5-089) | Keep | As above. |
| `knowledge-catalog/specifications/support-performance-measurement.feature` | P-39 (register 4; pt5-089) | Keep | As above. |
| `tools/operations/support-performance-measurement.yaml` | P-39 (register 4; pt5-089) | Keep | As above. |
| `knowledge-catalog/contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md` | A failed or declined setup is disposed of after 30 days, or at most 90 if the customer asks for a retry (register 4, P-18) | Keep | Section 6 names no note for this flag. The retention-and-disposal note bears on the disposal method (P-53), not on the 30-day period. |

## Counts

Rows count each flag in each file, so one policy can appear on several rows. The flags still open are: P-42, P-52, P-33, P-34, P-26 (register 5), P-39 and P-18 (register 4).

- Clear: 0
- Narrow: 3 (P-57)
- Keep: 22
- Conflict: 0

## Notes

- Changed: the P-57 flags in the contract, capability entry and specification for customer discovery research. The research-participants note was added to the `sources` of the contract and the capability entry. `validate_catalog.py`: 0 errors. The index is up to date.
- pt5-089 (survey law) has no research note. Durion's marketing-and-consent note (`bss:rag/research-note-marketing-and-consent`) may bear on a survey sent by e-mail under Canada's anti-spam law (CASL), but section 6 doesn't name it here, so it wasn't used.
