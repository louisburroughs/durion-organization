---
id: mgmt:domain-model/review/open-register-3/round-1/research-evidence
status: draft
owner: research-librarian
sources:
  - mgmt:rag/research-note-employment-eligibility
  - mgmt:rag/research-note-background-checks
  - mgmt:rag/research-note-payroll-setup-and-withholding
  - mgmt:rag/research-note-employee-records-and-benefits
  - mgmt:rag/research-note-bonus-pay-overtime-and-withholding
  - bss:rag/research-note-selection-and-applicant-records
---

# Open register 3, round 1: research on the 23 evidence items

> **Evidence, not policy.** This file says what the sources say. It decides nothing for Durion. Pages were checked on 10 December 2026, only on hosts in `.claude/research-sources.yaml`. A fetch tool summarised most of them, so check the wording against the source before a rule relies on it. The US states and Canadian provinces involved are not recorded, so no state was surveyed. Where a state rule exists, this file says so and leaves the state open.
>
> The research librarian has no tool that writes files; the main session saved its report here unchanged.

**Result:** evidence found for 1 item (bss3-082), partial evidence for 18, none for 4 (mgmt3-117, bss3-085, bss3-087, pt3-086). The register's duplicates are answered here under the rows they duplicate: pt3-085 under bss3-086, pt3-089 under bss3-088, pt3-090 under bss3-084, and pt3-091 under mgmt3-118.

## mgmt3-112: What happens to an accepted offer when eligibility is not verified

**What the sources say**
- **US federal.** The employer completes Section 2 of Form I-9 within three business days of the start of work. The employee may complete Section 1 any time after accepting the offer. Source: RAG `mgmt:rag/research-note-employment-eligibility`, findings 5 and 6 (8 CFR 274a.2(b)(1)).
- **US federal.** USCIS says an employer *may* end the employment of someone who has not presented acceptable documents, or an acceptable receipt, within three business days after work begins. The wording permits ending the employment; it does not require it. Source: M-274 section 4.0, "Completing Section 2: Employer Review and Verification", https://www.uscis.gov/i-9-central/form-i-9-resources/handbook-for-employers-m-274/40-completing-section-2-employer-review-and-verification (last updated 07/15/2025).
- **US federal.** Knowingly continuing to employ a person who is not authorized to work is unlawful. Source: RAG note, finding 1 (8 U.S.C. 1324a(a)(2)).

**What the sources leave open**
- What legally happens to an offer that was *accepted* before work began is a matter of state contract and employment law. No allow-listed source covers it.
- The E-Verify rule against acting on a pending mismatch: its host, `www.e-verify.gov`, is not allow-listed.
- Canada: provincial law was not found. The federal pages cover only the Social Insurance Number and the checks for temporary foreign workers (RAG note, finding 20).

**RAG note?** Yes, add M-274 section 4.0 to the employment-eligibility note. A separate note on state law waits for the state list.

## mgmt3-113: Whether findings from an outside investigation must be reported to an authority

**What the sources say**
- **US federal.** No general duty to report a crime was found. The closest rule is misprision of felony: it is an offence to *conceal* a known federal felony and fail to make it known promptly to a judge or another federal authority. Penalty: a fine, up to three years in prison, or both. Source: 18 U.S.C. § 4, https://www.law.cornell.edu/uscode/text/18/4. Confidence: stated directly. Whether the rule applies to Durion is a question for `bss-legal`.
- **US federal, sanctions (mandatory reports).** A US person that holds blocked property must report it to OFAC (the Treasury's sanctions office) within 10 business days, and file a yearly report by 30 September covering what it held on 30 June. Source: 31 CFR 501.603(a)–(b), https://www.law.cornell.edu/cfr/text/31/501.603. A rejected transaction must also be reported within 10 business days. Source: 31 CFR 501.604, https://www.law.cornell.edu/cfr/text/31/501.604. OFAC may also demand information at any time. Source: 31 CFR 501.602.
- **US federal, sanctions and export controls (voluntary reports).** Disclosing an apparent violation yourself is voluntary. It halves the base penalty for a violation OFAC does not judge egregious. It counts only with senior management's authorization and before the government finds the violation. Source: OFAC Enforcement Guidelines, 31 CFR Part 501, Appendix A, sections I and V.B.2.a, https://www.law.cornell.edu/cfr/text/31/appendix-A_to_part_501. For export controls the disclosure is also voluntary: the full account is due within 180 days of the first notice, and a deliberate decision not to disclose is a factor that counts against the company. Source: 15 CFR 764.5, https://www.law.cornell.edu/cfr/text/15/764.5.

**What the sources leave open**
- State duties to report.
- Reporting to the SEC, which applies only if Durion has securities obligations.
- Data-breach reporting (see bss3-086).
- Canada: the Criminal Code is on `laws-lois.justice.gc.ca`, which is not allow-listed.

**RAG note?** Yes: "Duties to report to authorities (US federal, sanctions and export controls)", holding 18 U.S.C. 4, 31 CFR 501.602–604, 31 CFR Part 501 Appendix A and 15 CFR 764.5.

## mgmt3-114: What may be said to a blocked party

**What the sources say**
- **US federal.** US persons are generally prohibited from dealing with people and entities on the Specially Designated Nationals (SDN) list. Sanctioned persons can be located anywhere. Source: OFAC FAQs 10 and 91, https://ofac.treasury.gov/faqs/topic/1501.
- **US federal.** The President's sanctions power under IEEPA (the International Emergency Economic Powers Act) cannot regulate personal communications that transfer nothing of value, or the exchange of informational materials. Source: 50 U.S.C. 1702(b)(1) and (b)(3), https://www.law.cornell.edu/uscode/text/50/1702.
- **US federal.** OFAC says this personal-communications exemption appears in some sanctions programmes but not all. Source: OFAC FAQs 4 and 7 (same page). Confidence: stated directly.
- A rejected transaction must still be reported to OFAC (31 CFR 501.604; see mgmt3-113).

**What the sources leave open**
- No US rule was found that bars telling a blocked party it has been blocked. "Tipping-off" rules belong to anti-money-laundering law for financial institutions, which was not researched.
- Each programme's own wording.
- Export-control limits from the Bureau of Industry and Security (BIS).
- Canada: the Special Economic Measures Act is on a host that is not allow-listed.
- Globally: EU and UK rules differ (`www.sanctionsmap.eu` and `www.gov.uk` are allow-listed; not researched).

**RAG note?** Yes: "Dealing and communicating with sanctioned parties", holding the OFAC FAQ page, 50 U.S.C. 1702 and 31 CFR 501.603–604.

## mgmt3-115: Delaware votes on reserved matters, and what makes an IP assignment valid

**What the sources say (US federal, on IP)**
- A patent or patent application is assigned by a written instrument. An assignment not recorded at the USPTO within three months (or before a later purchase) is void against a later buyer who paid value without notice. Source: 35 U.S.C. 261, https://www.law.cornell.edu/uscode/text/35/261.
- A transfer of copyright, other than one by operation of law, is valid only in a writing signed by the owner or the owner's authorised agent. Source: 17 U.S.C. 204(a), https://www.law.cornell.edu/uscode/text/17/204.
- A work an employee makes within the scope of employment is a "work made for hire", and the employer is its author and owner. A commissioned work qualifies only in nine listed categories, with a written agreement both sides sign. Source: US Copyright Office, Circular 30, "Works Made for Hire" (August 2024), https://www.copyright.gov/circs/circ30.pdf, pages 1–2. Software is not one of the nine categories (read from the list). So, read from context, a contractor's code needs a written assignment under §204(a).
- A trademark is assigned together with the goodwill of the business it identifies, in a signed writing, recorded within three months to protect against later buyers. Source: 15 U.S.C. 1060(a)(1), (3), (4), https://www.law.cornell.edu/uscode/text/15/1060.

**What the sources leave open**
- The Delaware General Corporation Law votes needed for each reserved matter (for example amending the certificate of incorporation, mergers, or selling substantially all assets). The text is on `delcode.delaware.gov`, which is not allow-listed.
- Delaware contract-law requirements for an assignment beyond the federal writing rules.
- Canada: Copyright Act and Patent Act text is on `laws-lois.justice.gc.ca` (not allow-listed).

**RAG note?** Yes: "Valid IP assignments (US federal)", holding 35 U.S.C. 261, 17 U.S.C. 204, Circular 30 and 15 U.S.C. 1060. The Delaware votes need an allow-list decision first.

## mgmt3-116: Which states' payroll-tax registrations and new-hire reports apply

**What the sources say**
- **US federal.** A new hire must be reported to the new-hire directory of the state where the employee works, within 20 days. An employer with staff in two or more states that reports electronically may name one state to receive all its reports. Source: RAG `mgmt:rag/research-note-payroll-setup-and-withholding`, findings 14 and 15 (42 U.S.C. 653a).
- **US federal.** Federal sources confirm that states run their own registrations: state tax ids, state income-tax withholding, unemployment insurance with the state workforce agency, and workers' compensation. Source: same note, findings 10 and 16 (SBA and DOL pages).
- **Canada.** Canadian federal payroll set-up is in the same note, findings 19–24; Quebec differs (finding 24).

**What the sources leave open**
- Which states apply turns entirely on where people work, which is not recorded (see bss3-085).
- Delaware's and South Carolina's own registration duties were not researched. South Carolina's agency sites are not allow-listed.

**RAG note?** No new note until the states are known. Then add each state's agency pages, which first need allow-listing.

## mgmt3-117: Who owns the Positivity IP

**What the sources say.** No outside source can answer this: it is a fact that depends on decisions outside Durion. The repository records the following.
- The founders questionnaire treats Positivity as open-source software. Durion's rights would come from the licence and any agreements with the consortium (`governance/Durion Software Solutions — Founders Questionnaire.md`, section 7).
- The C-corp playbook assumed Durion owns all of it (`governance/c-corp-formation-notes.md`, line 11).
- The Management domain map records it as not decided (Decisions from review, 6 December 2026; open question 10).

**What the sources leave open.** The decision itself. Once it is made, the law on assignments in mgmt3-115 and the licence terms in tech3-081 would apply.

**RAG note?** No.

## mgmt3-118: Recovering a bonus already paid (also answers pt3-091)

**What the sources say**
- **US federal.** Wages count as paid only if paid "free and clear". A repayment to the employer that cuts into required minimum wage or overtime breaks federal wage law (the Fair Labor Standards Act). Source: 29 CFR 531.35, https://www.law.cornell.edu/cfr/text/29/531.35. Labor Department Fact Sheet #16 (July 2009) says no deduction may bring pay below those minimums: https://www.dol.gov/agencies/whd/fact-sheets/16-flsa-wage-deductions.
- **US federal.** A 2004 Labor Department opinion letter (FLSA2004-19NA, https://www.dol.gov/sites/dolgov/files/WHD/legacy/files/2004_10_08_19FLSA_NA_recoup.pdf) is described as allowing an employer to recoup an overpayment. Confidence: search summary only, not fetched.
- **US federal.** Whether a bonus counts in the overtime "regular rate" depends on whether it was discretionary. Source: RAG `mgmt:rag/research-note-bonus-pay-overtime-and-withholding`, findings 2–5.
- **Canada (federal law, which covers only federally regulated employers).** Canada Labour Code section 254.1 bars deductions except those it lists. The list includes overpaid wages, and amounts the employee has authorised in writing for a specific sum. A blanket clause in a contract is generally not enough. Where a deduction is not allowed, the employer may sue in the civil courts. Source: ESDC guideline IPG-060, "Deductions from wages or other amounts" (revised 21 February 2023), https://www.canada.ca/en/employment-social-development/programs/laws-regulations/labour/interpretations-policies/deductions-wages.html.

**What the sources leave open**
- State wage-deduction laws, which vary. A Labor Department search summary said the stricter of state and federal law applies where both cover the same ground, but the fetched fact sheet does not say this. No Labor Department table of state deduction rules was found: the state payday table, https://www.dol.gov/agencies/whd/state/payday, does not cover deductions.
- Provincial employment standards.
- Whether a bonus counts as "wages" under a given state's law.

**RAG note?** Yes: "Recovering wages and bonuses already paid (US federal, Canada federal)", holding 29 CFR 531.35, Fact Sheet #16, FLSA2004-19NA (after it is fetched) and IPG-060.

## bss3-081: Separate keeping and retention for eligibility and background-check records

**What the sources say**
- **US federal, Form I-9.** Keep the form until the later of three years after hire or one year after employment ends. Source: RAG employment-eligibility note, finding 12. The USCIS retention page (https://www.uscis.gov/i-9-central/form-i-9-resources/handbook-for-employers-m-274/100-retaining-form-i-9, updated 07/18/2023) says nothing about keeping the form apart from personnel files or about who may see it.
- **US federal, Form I-9.** The form's information may be used only to enforce the laws the statute names. Source: RAG note, finding 14 (8 U.S.C. 1324a(b)(5)).
- **US federal, background reports.** Records about a person that come from a consumer report must be disposed of securely. Source: RAG `mgmt:rag/research-note-background-checks`, finding 9 (16 CFR 682). The one-year EEOC minimum applies. Source: same note, finding 10.
- **US federal, medical information.** Medical information must be kept in separate, confidential files. Source: RAG selection note, finding 5 (ADA).

**What the sources leave open**
- No federal rule was found that requires keeping I-9 or background-check records apart, other than the medical-file rule.
- State rules.
- Canada: the Office of the Privacy Commissioner's retention guidance sets no fixed period (RAG selection note, finding 21).

**RAG note?** No new note. Add the USCIS retention page to the employment-eligibility note.

## bss3-082: What de-identification legally requires

**What the sources say**
- **US federal (FTC).** The FTC's 2012 privacy report treats data as not reasonably linkable to a person when the company does three things: takes reasonable steps to de-identify it, publicly commits not to re-identify it, and bars recipients by contract from re-identifying it. Breaking such a public promise can be acted on under section 5 of the FTC Act. Source: "Protecting Consumer Privacy in an Era of Rapid Change" (March 2012), https://www.ftc.gov/sites/default/files/documents/reports/federal-trade-commission-report-protecting-consumer-privacy-era-rapid-change-recommendations/120326privacyreport.pdf. Confidence: search summary; the PDF was not read.
- **US, California (CCPA).** "Deidentified" means information that cannot reasonably be linked to a particular consumer, provided the business does three things: takes reasonable measures, publicly commits not to re-identify, and binds recipients by contract. Source: Cal. Civ. Code 1798.140(m)(1)–(3), CCPA text effective 1 January 2026, https://cppa.ca.gov/pdf/20260101_ccpa_statute.pdf, pages 23–24. Confidence: stated directly. The CCPA applies only to a business that meets one of its thresholds, such as gross revenue over a set amount (now adjusted), or buying, selling or sharing the data of 100,000 or more consumers (1798.140(d), page 20).
- **US federal, health data (HIPAA), probably not Durion's case.** For health plans and health-care providers covered by HIPAA there are two methods: an expert's determination, or removing 18 listed identifiers. Source: 45 CFR 164.514(a)–(b), https://www.law.cornell.edu/cfr/text/45/164.514.
- **Canada (PIPEDA).** Information is personal if there is a "serious possibility" that someone could be identified from it, alone or combined with other information. Source: OPC Interpretation Bulletin, "Personal Information" (modified 2013-10-11), https://www.priv.gc.ca/en/privacy-topics/privacy-laws-in-canada/the-personal-information-protection-and-electronic-documents-act-pipeda/pipeda-compliance-help/pipeda-interpretation-bulletins/interpretations_02/ (citing Gordon v. Canada (Health), 2008 FC 258). In March 2026 the Privacy Commissioner found that removing names, phone numbers and email addresses was not enough to show data was anonymised. Anonymisation is an ongoing, demonstrable process. Source: PIPEDA Findings #2026-001 (Loblaw), https://www.priv.gc.ca/en/opc-actions-and-decisions/investigations/investigations-into-businesses/2026/pipeda-2026-001/.

**What the sources leave open**
- Definitions in other states' privacy laws. They appear in the IAPP tracker, which could not be read (see bss3-084).
- Quebec's rules on anonymisation.
- Whether Durion meets the CCPA thresholds. That is a fact, not recorded.
- Globally, the GDPR (EU privacy law) treats pseudonymised data as personal data (not researched).

**RAG note?** Yes: "De-identification standards (US federal and California, Canada federal)", holding the FTC 2012 report, CCPA 1798.140, 45 CFR 164.514, the OPC bulletin and Findings #2026-001.

## bss3-083: Which states' securities rules apply to a financing round

**What the sources say**
- **US federal.** Offerings under Rule 506 of Regulation D are "covered securities": states may not require them to be registered or reviewed on their merits (15 U.S.C. 77r(a), (b)(4)(F)). States may still require notice filings, a consent to service of process and fees, and may suspend sales in their state if these are not filed or paid (77r(c)(2)–(3)). Source: https://www.law.cornell.edu/uscode/text/15/77r.
- **US federal.** The SEC says states keep the power to require notice filings and collect fees for Rule 506(b). Form D is due within 15 days of the first sale. Source: "Private placements – Rule 506(b)", SEC (updated 21 September 2026), https://www.sec.gov/resources-small-businesses/exempt-offerings/private-placements-rule-506b.

**What the sources leave open**
- Which states require a notice, and when. Each state sets its own; the SEC points to each state's regulator. Read from context: this follows where the investors are, not Delaware or South Carolina as such. No source fetched states it.
- State anti-fraud law.
- Canada: the exemptions (National Instrument 45-106) are on hosts that are not allow-listed.

**RAG note?** Yes: "Securities offerings and state notice filings", holding 15 U.S.C. 77r and the SEC Rule 506(b) page.

## bss3-084: States and provinces where identifiable customer data may be used in analytics (also answers pt3-090)

**What the sources say**
- **US, California.** A business must tell people, at or before collection, the categories of data it collects, why, and how long it will keep each. It may not use the data for purposes that do not fit the ones disclosed. Use, keeping and sharing must be reasonably necessary and in proportion to those purposes. Source: Cal. Civ. Code 1798.100(a), (c), CCPA PDF page 3 (URL in bss3-082).
- **US, California.** The list of "business purposes" includes analytics services performed for the business, and internal research for technological development. Source: 1798.140(e)(5), (7), page 21.
- **US, California.** Employee data and business-to-business data are no longer exempt from the CCPA: those exemptions ended on 31 December 2022. Source: CPPA FAQ, https://cppa.ca.gov/faq.html. Confidence: search summary.
- **Canada.** PIPEDA consent principles apply (RAG background note, finding 16). Business contact information falls outside PIPEDA only when used solely to reach someone about their work. Source: OPC, "Guidance for businesses doing e-marketing" (modified 2020-01-23), https://www.priv.gc.ca/en/privacy-topics/privacy-laws-in-canada/the-personal-information-protection-and-electronic-documents-act-pipeda/r_o_p/canadas-anti-spam-legislation/casl-compliance-help-for-businesses/casl_guide/.

**What the sources leave open**
- Which other states have comprehensive privacy laws, and on what terms. The IAPP tracker (https://iapp.org/resources/article/us-state-privacy-legislation-tracker/, updated 30 November 2026) exists, but its chart was not readable.
- Provincial laws (Quebec, Alberta, British Columbia).

**RAG note?** Yes: "Using customer data in analysis (California, Canada federal)". Add other states once the tracker can be read.

## bss3-085: The other US states and provinces where people and customers are located

**What the sources say.** This is a fact about Durion, not law, and no outside source can supply it. The repository records only a Delaware entity registered in South Carolina, with a remote US workforce and US customers, possibly Canada later (CLAUDE.md, Jurisdiction).

**What the sources leave open.** The list itself. mgmt3-116, mgmt3-118, bss3-081, bss3-084, bss3-086 to bss3-089, the tech3 rows and the pt3 rows all wait on it.

**RAG note?** No. This is a fact for the Management steward to record.

## bss3-086: Who tells individuals when a business customer's contract covers their data (also answers pt3-085)

**What the sources say**
- **US, California.** The business that controls collection gives the notice at collection (1798.100(a)). Its contract with a service provider must limit use to specified purposes and require the provider to tell the business if it can no longer comply (1798.100(d)). A provider helps the business answer requests, and need not answer a deletion request sent to it directly (1798.105(c)(3)). Source: CCPA PDF pages 3–5 (URL in bss3-082). Read from context: under the CCPA, telling individuals falls to the customer (the business), not to Durion as its service provider.
- **Canada (PIPEDA).** For a breach, the organisation that passed data to a processor is generally the one "in control". It reports to the Privacy Commissioner and notifies individuals, as soon as feasible, where the breach creates a "real risk of significant harm". Breach records are kept for 24 months. A processor that uses the data for its own purposes becomes an organisation in control. Source: OPC, "What you need to know about mandatory reporting of breaches of security safeguards" (modified 2025-08-11), https://www.priv.gc.ca/en/privacy-topics/business-privacy/safeguards-and-breaches/privacy-breaches/respond-to-a-privacy-breach-at-your-business/gd_pb_201810/.

**What the sources leave open**
- US state breach-notification statutes (who notifies: the data owner or the company holding the data for it, and deadlines). They are on state hosts that are not allow-listed.
- What a given customer contract says.

**RAG note?** Yes: "Who notifies individuals: controller and processor (California, Canada federal)", holding the CCPA sections and the OPC breach page.

## bss3-087: Which states and provinces require a named record of who completed legally required training

**What the sources say.** Nothing was found on allow-listed hosts.

**What the sources leave open.** Everything. State training mandates (for example on harassment prevention) are in state codes and on state agency sites, which are not allow-listed.

**RAG note?** No. It needs allow-list candidates: state labour or civil-rights agency sites, once the states are known.

## bss3-088: Rules on advertising and marketing consent (also answers pt3-089)

**What the sources say**
- **US federal, advertising.** Advertising must be truthful and not deceptive or unfair, and claims need objective evidence *before* the ad runs. Endorsements must reflect honest experience, and material connections must be disclosed. Every state has its own consumer-protection law, and state attorneys general enforce it. Source: FTC, "Advertising FAQ's: A Guide for Small Business" (April 2001, edited January 2025), https://www.ftc.gov/business-guidance/resources/advertising-faqs-guide-small-business.
- **US federal, email.** CAN-SPAM uses an opt-out model: no prior consent is needed. It requires accurate headers, honest subject lines, a statement that the message is an ad, a postal address, and an opt-out honoured within 10 business days. Business-to-business email is covered. The penalty is up to $53,088 per email, and using a vendor does not shift liability. Source: FTC, "CAN-SPAM Act: A Compliance Guide for Business" (August 2023, edited January 2024), https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business.
- **US federal, calls and texts.** Autodialled or prerecorded calls to mobile numbers need the called party's prior express consent. Repeated telemarketing calls to numbers that have registered an objection allow a lawsuit for up to $500 per violation. Source: 47 U.S.C. 227(b)(1)(A), (c)(5), https://www.law.cornell.edu/uscode/text/47/227 (only the first 100,000 characters read).
- **Canada.** Under PIPEDA, people generally must consent to their electronic addresses being collected and used for marketing, and may opt out at any time. Harvesting addresses is generally prohibited. CASL (Canada's anti-spam law) has its own consent and unsubscribe rules, enforced by the CRTC. Source: OPC e-marketing guidance (URL in bss3-084). The CRTC says the sender must prove consent. Source: CRTC enforcement advisory (2016), https://www.canada.ca/en/radio-television-telecommunications/news/2016/07/enforcement-advisory-notice-for-businesses-and-individuals-on-how-to-keep-records-of-consent.html (search summary only).

**What the sources leave open**
- CASL's exact rules on consent, sender identification and unsubscribe timing. They are on `fightspam.gc.ca` and the CRTC site, which are not allow-listed.
- State consumer-protection and state "mini-TCPA" laws.
- FCC rules under 47 U.S.C. 227.

**RAG note?** Yes: "Marketing and consent (US federal, Canada federal)", holding the two FTC guides, 47 U.S.C. 227 and the OPC e-marketing page.

## bss3-089: How long records of candidates not hired may or must be kept

**What the sources say**
- **US federal.** The EEOC requires application and hiring records to be kept at least one year, and until a discrimination charge is finally resolved if one is filed. Source: RAG `bss:rag/research-note-selection-and-applicant-records`, findings 15 and 16 (29 CFR 1602.14). Records under the age-discrimination law (ADEA) are kept one year. Source: same note, finding 17.
- **US federal.** No federal maximum period was found. Background-report records must be disposed of securely (RAG background note, finding 9).
- **US, California (new).** The business must disclose how long it keeps each category of personal information, and may not keep it longer than reasonably necessary for the disclosed purpose (1798.100(a)(3)). This covers California job applicants: the employee exemption ended (CPPA FAQ; see bss3-084).
- **Canada (PIPEDA).** No fixed period. Destroy or anonymise data once its purpose ends, but keep data used to make a decision long enough for the person to challenge the decision. Source: RAG selection note, finding 21.

**What the sources leave open.** Other states' rules on keeping records, and provincial law.

**RAG note?** No new note. Add CCPA 1798.100 to the selection note.

## tech3-080: Which privacy and employment law applies to sharing information about a named graduate

**What the sources say**
- **US federal.** No general federal law on sharing an employee's information inside a company was found. If an outside agency prepares a report on the person, the FCRA rules apply. Source: RAG background note, findings 1–8.
- **US, California.** CCPA rights cover California residents who are employees or applicants (CPPA FAQ). Any sharing must be reasonably necessary and fit the purpose disclosed at collection (1798.100(a), (c)).
- **Canada.** PIPEDA covers employee data only in federally regulated businesses. Several provinces have their own laws. Source: RAG selection note, finding 20.

**What the sources leave open**
- State law on references and defamation.
- Other states' privacy laws for employee data.
- Whether a "graduate" is an employee, an applicant or neither. That is a fact for `tech-talent-development`.

**RAG note?** Yes, together with tech3-082: "Sharing employee and graduate information (California, Canada federal)".

## tech3-081: Whether evaluation use under a software licence needs someone to sign for Durion

**What the sources say**
- **US federal.** An electronic signature or record may not be denied legal effect solely because it is electronic. No one is required to use electronic signatures. Source: 15 U.S.C. 7001(a)–(b), https://www.law.cornell.edu/uscode/text/15/7001.
- **US (model state law).** A contract for the sale of goods can be formed in any way that shows agreement, including conduct. Source: UCC 2-204, https://www.law.cornell.edu/ucc/2/2-204. The page does not say which states adopted it, or whether software licences count as "goods".
- **Licence texts.** GPL-3.0 section 9 says no acceptance is needed to receive or run a copy, but modifying or distributing the software counts as accepting the licence. Source: https://opensource.org/license/gpl-3-0. Apache-2.0 defines "You" as whoever exercises its permissions and sets no signature step. Source: https://opensource.org/license/apache-2-0.

**What the sources leave open**
- The state law that governs click-through acceptance, and whether a given commercial evaluation licence binds without a signature. That depends on each licence's terms.
- Who may accept for Durion (signing authority) is a design question, not law.
- Canada: provincial law on electronic commerce and contract formation was not found.

**RAG note?** Yes: "Accepting a licence without a signature", holding 15 U.S.C. 7001, UCC 2-204 and the GPL-3.0 and Apache-2.0 texts.

## tech3-082: Personal-data rules for sending members' profiles to a Management subdomain

**What the sources say.** The same as tech3-080. California's CCPA covers employee data, and sharing must stay necessary and in proportion to a disclosed purpose (1798.100(a), (c)). Read from context: sending data inside one company is not a sale or sharing with a "third party". The CCPA terms were seen but not analysed for this case. In Canada, PIPEDA covers only federally regulated businesses; otherwise provincial law applies (RAG selection note, finding 20).

**What the sources leave open.** Other states, the provinces, and the review of the personal-data flags (a separate work row).

**RAG note?** Same note as tech3-080.

## pt3-086: The legal side of members' interests (conflict of interest)

**What the sources say**
- An ABA article (Business Lawyer, fall 2025) is described in a search summary as saying that Delaware Senate Bill 21 (2025) substantially revised section 144 of the Delaware General Corporation Law, the section on transactions in which directors are interested. The article was not readable (HTTP 403), so this is not verified: https://www.americanbar.org/groups/business_law/resources/business-lawyer/2025-fall/cleansing-effect-shareholder-approval-common-ownership/.
- No federal rule on conflicts of interest for private-sector employees was found.

**What the sources leave open**
- The text of DGCL section 144 and Delaware's duty of loyalty (on `delcode.delaware.gov`, not allow-listed).
- Whether a Team Member Letter of Understanding (TMLU) creates a personal stake. That is a design and legal question for `bss-legal`.
- Canada: the Canada Business Corporations Act (not on an allow-listed host).

**RAG note?** No, until the statute host is allow-listed.

## pt3-087: The accessibility standard that binds in law, and protection for usability-session participants

**What the sources say**
- **US federal.** The Justice Department says the ADA covers what businesses open to the public offer online. It has no regulation that sets a technical standard for them: WCAG and Section 508 are helpful guidance, not a binding benchmark. Source: ADA.gov, "Guidance on Web Accessibility and the ADA" (18 March 2022), https://www.ada.gov/resources/web-guidance/. A 2024 rule for state and local governments exists but does not cover private businesses (same page).
- **US federal.** The Common Rule, which protects people taking part in research, applies to research a federal agency conducts, supports or regulates. Read from context: privately funded usability sessions fall outside it. Source: 45 CFR 46.101(a), https://www.law.cornell.edu/cfr/text/45/46.101.
- **Canada.** The Accessible Canada Act covers federal bodies and federally regulated private businesses. Most other companies fall under provincial law. Source: "Summary of the Accessible Canada Act", https://www.canada.ca/en/employment-social-development/programs/accessible-canada/act-summary.html (search summary).

**What the sources leave open**
- State accessibility laws.
- Whether ADA Title III covers Durion's training and help content. Read from context, this turns on whether Durion's products and services fall under it; `bss-legal` would decide.
- Provincial laws, such as Ontario's accessibility law (AODA).
- Rules on consent and payments for usability sessions (see pt3-092).

**RAG note?** Yes: "Digital accessibility and research participants (US federal, Canada federal)", holding the ADA.gov guidance, 45 CFR 46.101 and the Accessible Canada Act summary.

## pt3-088: Outside law on disposal of product records

**What the sources say**
- **US federal, tax records.** Keep tax records as long as they may matter for any tax law; there is no fixed term. Source: 26 CFR 1.6001-1(a), (e), https://www.law.cornell.edu/cfr/text/26/1.6001-1. The IRS gives 3 years as the general rule, 6 or 7 in stated cases, and 4 for employment tax records. Source: "How long should I keep records?" (reviewed 30 June 2026), https://www.irs.gov/businesses/small-businesses-self-employed/how-long-should-i-keep-records.
- **US federal.** Records derived from consumer reports must be disposed of securely. Source: RAG background note, finding 9.
- **US, California.** Personal data must not be kept longer than reasonably necessary for the disclosed purpose, and the retention period must be disclosed (1798.100(a)(3)).
- **Canada.** Destroy or anonymise data when its purpose ends (RAG selection note, finding 21). Removing names alone does not anonymise (Findings #2026-001; see bss3-082).

**What the sources leave open**
- State laws on disposing of data.
- Retention rules for specific sectors that depend on a product's customers.
- Provincial law.

**RAG note?** Yes: "Retention and disposal of business and customer records", holding 26 CFR 1.6001-1 and the IRS page, with cross-references to the notes already held.

## pt3-092: Consent and incentive law for research with practitioners

**What the sources say**
- **US federal.** The Common Rule covers only research with a federal link (see pt3-087).
- **US federal, tax.** For payments made in 2026, the reporting threshold for Forms 1099-MISC and 1099-NEC rose to $2,000 (it was $600 before), indexed to inflation from 2027. Sources: "Instructions for Forms 1099-MISC and 1099-NEC", https://www.irs.gov/instructions/i1099mec, and "Am I required to file a Form 1099?", https://www.irs.gov/businesses/small-businesses-self-employed/am-i-required-to-file-a-form-1099-or-other-information-return. Confidence: search summary. Which box applies to a participant's payment was not checked.
- **US, California.** "Consent" means a freely given, specific, informed and unambiguous indication. Accepting general terms of use does not count, and neither does agreement obtained through manipulative design (1798.140(h), CCPA PDF page 22). A deletion request may be refused for research that has the person's informed consent, where deleting would seriously impair the research (1798.105(d)(6), page 6).
- **US federal.** Payments to endorsers must be disclosed (FTC advertising guide; see bss3-088). This applies only if participants endorse.

**What the sources leave open**
- State law on research consent.
- Canada: the TCPS2 research-ethics policy covers federally funded research; its host is not allow-listed.
- Whether practitioners are consumers or business contacts under each law.

**RAG note?** Yes: "Research participants: consent and payments", holding 45 CFR 46.101, the IRS 1099 pages and CCPA 1798.140(h) and 1798.105(d).

## Gaps across items

- **State and provincial law.** No item could be answered for a named state or province, because the locations are not recorded (bss3-085) and state code hosts are not allow-listed.
- **Allow-list candidates** (named, not fetched): `delcode.delaware.gov` (Delaware General Corporation Law); `laws-lois.justice.gc.ca` (Canadian statutes); `www.e-verify.gov`; `fightspam.gc.ca` and `crtc.gc.ca` (CASL); `www.ecfr.gov`; state labour, tax, civil-rights and attorney-general sites once the states are known; `ethics.gc.ca` (TCPS2).
- **Pages read only through search summaries** (check before relying on them): the FTC 2012 report, the CPPA FAQ, the IRS 1099 threshold, FLSA2004-19NA, the ABA article on DGCL 144, and the Accessible Canada Act summary.
- **Globally:** the EU GDPR (de-identification, marketing consent, breach roles) and EU and UK sanctions would change bss3-082, bss3-084, bss3-086, bss3-088 and mgmt3-114. Not researched.

## RAG candidates

None has been added; the `add-rag-source` skill adds them when The Board asks.
- **Licence status:** US federal statutes, regulations and agency pages are US government works; Cornell LII's own presentation terms are unknown. The CPPA statute PDF is California state material with reuse terms unknown. canada.ca and priv.gc.ca pages are Crown copyright with reuse terms not checked. The opensource.org licence texts have reuse terms not checked.
- **New notes proposed** (titles as in the sections above):
  - Duties to report to authorities
  - Dealing and communicating with sanctioned parties
  - Valid IP assignments
  - Recovering wages and bonuses already paid
  - De-identification standards
  - Securities offerings and state notice filings
  - Using customer data in analysis
  - Who notifies individuals: controller and processor
  - Marketing and consent
  - Sharing employee and graduate information
  - Accepting a licence without a signature
  - Digital accessibility and research participants
  - Retention and disposal of business and customer records
  - Research participants: consent and payments
- **Additions to existing notes:**
  - Employment eligibility: M-274 sections 4.0 and 10.0.
  - Selection and applicant records: CCPA 1798.100.
