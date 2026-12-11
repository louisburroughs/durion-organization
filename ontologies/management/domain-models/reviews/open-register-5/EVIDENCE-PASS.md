---
id: mgmt:review/open-register-5-evidence-pass
status: draft
owner: mgmt:subdomain/governance
sources: [apply/research-librarian.md, LEFT-OPEN-5.md, ../open-register-4/round-1/research-librarian.md]
---

# Evidence pass, fifth open register (11 December 2026)

> Evidence, not policy. By the research librarian, from pages on the allow-list read through a fetch summary on 11 December 2026. Check wording before a rule relies on it. US federal, California and Canada federal only; states and provinces stay parked (E-03). No personal data. The "needs evidence" flags in the ontology are **not** changed; their owners decide.

## 1. Licence checks: what was settled

The question was whether text may be stored as a RAG copy or only linked. Every note added below is Durion's own summary with links, so none stores source text; the results say what a later text copy could do.

| Site | Page and date | What it says | Result |
|---|---|---|---|
| `www.nist.gov` | https://www.nist.gov/oism/copyrights and https://www.nist.gov/open/copyright-fair-use-and-licensing-statements-srd-data-software-and-technical-series-publications (2026-12-11) | Site content "may be distributed or copied" except material marked copyrighted; credit requested. Technical-series publications by NIST staff are "not subject to copyright protection within the United States"; NIST reserves rights abroad and grants a royalty-free right to reprint. Some publications have outside authors who may hold copyright. Cite as "Republished courtesy of the National Institute of Standards and Technology". | **May be stored**, with credit, except marked or outside-author items. Check each publication. |
| `owasp.org` | https://owasp.org/www-project-top-10-for-large-language-model-applications/ (2026-12-11) | The LLM project page names no licence, only "(c) 2026 OWASP Foundation Inc. All rights reserved". https://owasp.org/policy/general-disclaimer and https://owasp.org/www-project-top-10-the-game/ say OWASP content is CC BY-SA 4.0 (share-alike, credit); the disclaimer also mentions CC BY-SA 2.5 for original articles. | **Link only** for the LLM Top 10 pages until the project states a licence. Where a CC BY-SA 4.0 page is stored, credit it and share the copy on the same terms. |
| `www.law.cornell.edu` | https://www.law.cornell.edu/lii/terms/copyright_and_attribution (2026-12-11; the old terms path returned 404) | LII-made material is CC BY-NC-SA 2.5 (no commercial use); LII asserts no copyright in US Government works but does claim its markup and added features; text held by other institutions follows their conditions; commercial users must ask LII. | **Link only** for Cornell pages. To store US federal text, take it from the agency or a government host. |
| `www.priv.gc.ca` | https://www.priv.gc.ca/en/privacy-and-transparency-at-the-opc/terms-and-conditions-of-use/ (2026-12-11) | Non-commercial reproduction is free if accurate, with title and author credited and a statement that it comes from the OPC site. Commercial redistribution needs prior written permission. Third-party content and official symbols excluded. | **Link only** (Durion's use is commercial). |
| `laws-lois.justice.gc.ca` | Reproduction of Federal Law Order (SI/97-5), https://laws-lois.justice.gc.ca/eng/regulations/si-97-5/page-1.html (2026-12-11) | Anyone may reproduce enactments, consolidations and decisions of federal courts and tribunals without charge or permission, if due diligence is used on accuracy and the copy is not presented as the official version. The Order does not mention commercial use, neither allowing nor excluding it. | **May be stored** on those two conditions (read from the Order's text; the page does not address commercial use, so ask `bss-legal` if that matters). |

Not re-checked: each US agency's own notice (the 17 U.S.C. 105 reasoning from the fifth-register note stands); `canada.ca` (earlier check: link only); the CPPA statute PDF (California state material, reuse terms unread, link only). Seen for the knowledge steward: the licence field of `bss:rag/usc-42-2000e-7` still says "Government of Canada" for a US Code section. Not edited here.

## 2. Hosts not retried before

| Host | Result 2026-12-11 |
|---|---|
| `delcode.delaware.gov` | Loads. Title 12, Chapter 11, Subchapter II (Unclaimed Property) read, including the presumption periods in section 1133. Used in the unclaimed-property note. |
| `fightspam.gc.ca` | `/eng/home` returned 404. A page found by search (`/eic/site/030.nsf/eng/00008.html`) redirects permanently to `fightspam-combattrelepourriel.ised-isde.canada.ca`, a host **not on the allow-list**; not fetched. Allow-list candidate. |
| `crtc.gc.ca` | `/eng/com500/faq500.htm` and `/eng/com500/guide.htm` returned 403. CASL periods are in the marketing note as search-summary only. |
| `ethics.gc.ca` | TCPS 2 chapter 3 (consent) loads as text; a banner says the site is moving to `srcr.canada.ca` (candidate host). Articles 3.1 and 3.2 used in two Product Team notes. |
| `laws-lois.justice.gc.ca` | Loads; the Order page read. Statute sections (Canada Labour Code 254.1, Patent Act, CASL) still not read. |

## 3. Broken links

- **FTC.** The page that returned 404 earlier is not named in the repo. The three FTC links the repo holds (CAN-SPAM guide, advertising FAQ, "Using consumer reports") all load now. **Nothing relinked.** The CAN-SPAM guide was re-read and is used in the marketing note.
- **CRA retention page.** The repo's link (`mgmt:rag/canada-keeping-records-where-keep-your-records-long-request`, and `employee-records-benefits.md`) loads now (six years from the end of the last tax year). **Nothing relinked.** The current CRA guide RC188, https://www.canada.ca/en/revenue-agency/services/forms-publications/publications/rc188/keeping-records.html, is cited as a second source.
- **TCPS 2 chapter text.** Reachable (chapter 3 read). Chapters 1, 2 and others not read.

## 4. Notes added (19, covering 26 rows of the fourth register that had a candidate)

Each is in the team's `rag/sources/research-notes/` with a `rag/manifest.yaml` entry (licence "Internal Durion research note; paraphrases public sources, which are linked and not stored", reviewed 2026-12-11). Findings are marked [R] read again today, [C] carried from the third or fourth register files, or [S] search summary only.

| Team | Note (slug) | Rows |
|---|---|---|
| Management | unclaimed-property-which-state-may-claim | mgmt4-076 |
| Management | recovering-wages-and-bonuses-already-paid | mgmt4-077, 078 |
| Management | sanctions-reporting-dealing-and-compliance-programmes | mgmt4-078, 079 |
| Management | valid-ip-assignments-us-federal | mgmt4-078, pt4-096 |
| Business Support | de-identification-standards | bss4-080, 087, tech4-090 |
| Business Support | vendor-contracts-sanctions-screening-and-processor-terms | bss4-083 |
| Business Support | ending-a-leavers-access-nist-ps-4 | bss4-082 |
| Business Support | securities-offerings-and-state-notice-filings | bss4-088 |
| Business Support | using-customer-data-in-analysis | bss4-084, 089 |
| Business Support | who-notifies-individuals-controller-and-processor | bss4-091 |
| Business Support | marketing-and-consent | bss4-093 |
| Business Support | hiring-and-eligibility-record-keeping | bss4-086, 094 |
| Technical | public-data-about-people-california-and-canada | tech4-093 |
| Technical | least-privilege-for-ai-agent-tools | tech4-094 |
| Technical | sharing-employee-and-graduate-information | tech4-092 |
| Technical | sandbox-records-retention | tech4-091 |
| Product Team | digital-accessibility-and-research-participants | pt4-091 |
| Product Team | retention-and-disposal-of-product-and-customer-records | pt4-092 |
| Product Team | research-participants-consent-and-payments | pt4-093, 094 |

The earlier proposal "26 notes" counted rows, not documents: rows with the same topic share one note. **Rows with no note, with reason:** mgmt4-080, bss4-081, bss4-085, bss4-090, bss4-092 (no question answerable by research, or no candidate); pt4-090 (the existing selection note already covers it). **Gaps inside added notes:** the OFAC framework (PDF unreadable as text), NIST PS-4 and AC-6 text, the FTC 2012 report, IPG-060 and CCPA definitions are [S] or [C] only; CASL periods are [S]. **Not confirmed:** the $2,000 Form 1099-MISC threshold for research incentives. The IRS page read points to Publication 1099 and shows $2,000 only for Form 1099-NEC, so the note does not state it.

Validators after the changes: `validate_catalog.py` 0 errors; `validate_graphs.py` 0 errors, 0 warnings.

## 5. Still not done

- State and provincial law (E-03). E-05 items bss5-076, tech5-076, pt5-090 (no stated question). E-06.
- bss5-090 bid guidance: ISM and CIPS not retried (CIPS returned 403 before).
- Canada statute text; CASL from the regulator's own page; FTC 2012 report; OFAC framework text; NIST PS-4, AC-6, SP 800-88 text; HIPAA and other [C] sources not read again.
- Text copies of any source: none stored; the licence table above says where one could be.
- **Process note.** A web search returned `genai.owasp.org` and the OWASP page redirected to `owasp.github.io`. Neither is on the allow-list. I read the OWASP LLM06 text at the `owasp.github.io` redirect (same content as the listed page) and one OWASP licence footer at `genai.owasp.org`. The licence result above does not rely on that footer. The owners may add either host to `.claude/research-sources.yaml` or discard the reading.

## 6. "Needs evidence" flags the new notes could now support

Flags are on policy rows in the four `decisions-steward-survey.md` files and the contracts and operations that cite them. **Not changed.** "Partly" means the note supplies part of the evidence; no row is fully answered. Rows are listed once even where several teams carry them.

| Flag | New note(s) | What it supports |
|---|---|---|
| P-11 (vendor checks before a contract) | vendor-contracts-sanctions-screening-and-processor-terms; sanctions-reporting-dealing-and-compliance-programmes | Screening and processor-contract duties; what checks a team must run is not stated. |
| P-12, P-16 | using-customer-data-in-analysis; de-identification-standards | Retention of raw research material; whether stripped patterns stay personal information. |
| P-18 | hiring-and-eligibility-record-keeping | Two years meets the federal one-year minimum. |
| P-33 to P-38 | unclaimed-property-which-state-may-claim | Only the suspense-money part (mgmt4-076); the timing figures themselves have no source. |
| P-43, P-45, P-47, P-58, P-59 | hiring-and-eligibility-record-keeping; recovering-wages-and-bonuses-already-paid | Retention periods; floor on recovering pay and device costs; Canada federal deductions. |
| P-48 | none new (existing selection note) | Already covered. |
| P-52, P-53 | retention-and-disposal-of-product-and-customer-records; digital-accessibility-and-research-participants | No federal period for recordings; disposal measures; no proof rule found. |
| P-57, P-60 | research-participants-consent-and-payments | Voluntary participation and consent; recording consent; incentive reporting not confirmed. |
| P-65 | valid-ip-assignments-us-federal | Writing and recording rules; outside disclosure before patent filing. |
| P-71, P-72, P-74 | sandbox-records-retention; sharing-employee-and-graduate-information | No rule sets a sandbox period; 1602.14 for declined placements. |
| P-78 | public-data-about-people-california-and-canada | Public data and personal data. |
| P-79 | least-privilege-for-ai-agent-tools | Supports rules 1-4 and 6 of the permission-mapping standard; rule 5 has no source. |
| P-10 (check whether flagged) | ending-a-leavers-access-nist-ps-4 | No law sets a time; NIST leaves the period to the organisation. |

Flags the notes cannot support: P-04, P-06, P-09, P-20, P-21, P-24, P-26 to P-29, P-39, P-42, P-44 (no new source here; P-20 and P-39 have earlier notes).

## The Board on the off-list reading (11 December 2026)

The Board added `owasp.github.io` to `.claude/research-sources.yaml` for the Technical agents (`tech-ai-agent-engineering`, `tech-delivery-practices-tooling`), because `owasp.org` serves its project pages there. The least-privilege note stays as written. `genai.owasp.org` was not added; no result relies on it.
