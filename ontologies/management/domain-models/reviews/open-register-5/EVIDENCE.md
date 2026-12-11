---
id: mgmt:domain-model/review/open-register-5/evidence
status: draft
owner: Management Team (Governance)
---

# Fifth open register: the 41 evidence items, and what The Board can answer

Written by the research librarian on 11 December 2026. No research was done for this note and no RAG note was added. I read the E section of `README.md`, `open-register-4/CHOICES.md` (E-01 to E-04), `open-register-4/BOARD-ANSWERS.md`, `.claude/research-sources.yaml` and the four RAG manifests. Where I name a host as the likely place for an answer, that is my reading of the host's name on the allow-list, not something I have checked by opening it.

## Short answer

- 41 evidence items. Most can start at once for US federal law (and Canadian federal law where the host loads). Almost all of them leave the state and provincial part open.
- Four things hold the rest back: a licence check (E-01), the list of states and provinces (E-02), five hosts that did not load (E-03), and three items whose legal question is not yet stated. One item is a decision, not research.
- I group the 41 items into 6 questions for The Board (EV-1 to EV-6, below).

## What the fourth register decided, and where it stands

| Fourth register answer (The Board, 11 December 2026) | What it said | Carried out? | Still blocks? |
|---|---|---|---|
| E-01, add the research notes after a licence check (option A) | 26 rows. Add each note once its sources' licence is known. US federal pages and NIST may be stored. Link, do not store, Cornell LII, canada.ca, priv.gc.ca, California statute PDFs and OWASP until their terms are checked. | **No.** None of the proposed notes is in any manifest. The newest research notes are dated 4 and 5 December (employment eligibility, background checks, payroll, records and benefits, workforce reduction, bonus and overtime, benefit programme, selection of candidates). There is no entry for unclaimed property, NIST, OFAC, OWASP, the FTC 2012 report or the California privacy agency. The licence check was done only in part: the Cornell LII entries were corrected to "US federal government work; linked only, not stored" (item L4-32 in `LEFT-OPEN-4.md`). Canadian pages (canada.ca, priv.gc.ca) still read "reuse terms not checked; linked only". | Yes. Rows say "waits on the E-01 licence check": bss5-075, 077, 079, 081, 082, 086, tech5-075, 076, 078, 079, 080, pt5-080. |
| E-02, park the list of states (option A) | Keep state and provincial law parked. Answers stay federal only and say so. | Yes, in force. Nothing was researched for a named state or province. | Yes. Every state-law question waits. See EV-3. |
| E-03, keep five hosts listed and retry (option A) | `delcode.delaware.gov`, `laws-lois.justice.gc.ca`, `fightspam.gc.ca`, `crtc.gc.ca`, `ethics.gc.ca` stay on the allow-list and are read in a later session. | Half. All five are still on the allow-list. No manifest entry comes from any of them, so no later read has been recorded. | Yes. bss5-088, pt5-081, 082, 084, 086 name it. |
| E-04, Positivity IP owner | "Currently undecided". | Stands. It is a decision, not research (mgmt5-067). | Yes, but only The Board can move it. |

The fourth register had 31 evidence rows. The fifth has 41.

## Evidence in hand that the items below can build on

- US federal sources recorded as "US federal government work; linked only, not stored": 13 DOL pages, 14 EEOC, 12 IRS, 9 USCIS, 1 FTC, 1 CFPB, 1 SBA, 57 Cornell LII pages.
- Canadian sources recorded as "Government of Canada; reuse terms not checked; linked only": 18 `www.canada.ca` pages and 3 `www.priv.gc.ca` pages.
- Hosts with no licence recorded at all (no entry in any manifest): nist.gov, csrc.nist.gov, ofac.treasury.gov, www.fasb.org, www.ecfr.gov, cppa.ca.gov, owasp.org, www.cips.org, www.ism.ws, www.sec.gov, the five hosts that did not load, and the rest of the list.
- The Technical and Product Team manifests are empty (`sources: []`). Their evidence items lean on what Management and Business Support already hold, for example `mgmt:rag/eeoc-recordkeeping-1602-14`, `mgmt:rag/dol-fact-sheets-21-flsa-recordkeeping`, `mgmt:rag/ftc-disposal-rule-682`, `bss:rag/opc-retention-disposal`, `mgmt:rag/dol-whd-fmla` and `bss:rag/eeoc-tests-selection`.
- The allow-list has only one US state host that is not for federal law: `delcode.delaware.gov` (Delaware) and `cppa.ca.gov` (California privacy agency). It has no host for any other state, and none for a Canadian province (`laws-lois.justice.gc.ca` covers federal statutes only). State and provincial research needs new hosts, which I would name as allow-list candidates once The Board gives the list.

## The 41 items

Group letters refer to the questions below. "Licence" is what the RAG manifests record for the host today. "Waits on" is the main thing holding the item.

### Group 1: research now on hosts that loaded (10 items)

| Id | Question the research answers | Jurisdiction | Allow-listed host(s) | Licence on record | Waits on |
|---|---|---|---|---|---|
| bss5-078 | Which checks must be on record before a team signs its own vendor contract, and what does sanctions screening of every counterparty require? | US federal, then Canada | ofac.treasury.gov, www.bis.gov, www.ecfr.gov; Canada: laws-lois.justice.gc.ca (did not load), www.un.org | None recorded | Nothing for the US part. The Canadian statute part waits on E-03. No source in the RAG yet |
| bss5-089 | How long may or must records of candidates not hired be kept? | US federal, states involved, Canada | www.eeoc.gov, www.ecfr.gov; Canada: www.canada.ca | EEOC: US federal, linked only. canada.ca: reuse terms not checked | Federal part can run now; EEOC recordkeeping is already held (`mgmt:rag/eeoc-recordkeeping-1602-14`). State part on E-02 |
| bss5-090 | What do CIPS and ISM say about comparing bids, and which states' sales tax shows on a quote? | Bid practice: none. Sales tax: US states, Canada (GST/HST and provincial) | www.cips.org, www.ism.ws; sales tax: www.streamlinedsalestax.org, www.canada.ca | None recorded for CIPS, ISM or the sales tax board | Bid guidance can run now. Which states apply waits on E-02 |
| bss5-091 | Which employment-record retention law applies to the Team Management record (P-20)? | US federal, states involved, Canada | www.dol.gov, www.eeoc.gov, www.ecfr.gov, www.canada.ca | DOL and EEOC: US federal, linked only. canada.ca: not checked | Federal part can run now (records already held). State part on E-02 |
| tech5-077 | Are sandbox spending records tax books, and how long must they be kept? | US federal, states involved, Canada | www.irs.gov (employment-tax recordkeeping pages are held; spending-record pages are not), www.canada.ca | IRS: US federal, linked only. canada.ca: not checked | Federal part can run now. State part on E-02 |
| tech5-081 | How does a legal hold affect deletion of employee feedback (P-28)? | US federal, Canada secondary | www.law.cornell.edu, www.ecfr.gov, www.eeoc.gov | Cornell: US federal, linked only. ecfr and EEOC: see above | Nothing stated. I do not know yet which rule applies; the row says "needs evidence" |
| tech5-082 | Does a legal hold override disposal of a decline record (P-29)? | As tech5-081 | As tech5-081 | As tech5-081 | Nothing stated. The figure itself is tech5-083 |
| tech5-083 | What supports keeping a decline record 2 years from the decline, or 1 year after employment ends if later (P-74)? | US federal, states involved, Canada by province | www.eeoc.gov, www.dol.gov, www.ecfr.gov, www.canada.ca | As above | Federal part can run now. State and province part on E-02 |
| pt5-083 | Do voluntary participation and the stated limits meet consent rules for non-customers in discovery research (P-57, P-42)? | US federal and state, then Canada | www.ftc.gov, www.ecfr.gov; Canada: www.priv.gc.ca | FTC: US federal, linked only. priv.gc.ca: not checked | Federal part can run now. The row does not name the host the Canadian ethics rules need; `ethics.gc.ca` is the likely one and did not load |
| pt5-089 | Which consent and privacy rules bind a customer satisfaction survey (P-39)? | US federal and state, then Canada | www.ftc.gov, cppa.ca.gov (California), www.priv.gc.ca | FTC: US federal, linked only. priv.gc.ca: not checked. cppa.ca.gov: none | Federal and California part can run now. Other states on E-02 |

### Group 2: partly researched in the fourth register; the note waits for the licence check (11 items)

| Id | Question the research answers | Jurisdiction | Allow-listed host(s) | Licence on record | Waits on |
|---|---|---|---|---|---|
| bss5-075 | Is a stripped coaching pattern still personal information? | US state employee-privacy law (states not listed); Canada federal and provincial private-sector law | www.ftc.gov, cppa.ca.gov, www.priv.gc.ca, iapp.org | FTC: federal, linked only. priv.gc.ca: not checked. cppa.ca.gov and iapp.org: none | E-01 (note), E-02 (states) |
| bss5-077 | Does any law set a time for ending a leaver's access ("promptly", P-10)? | US federal, then Canada | www.nist.gov, csrc.nist.gov | None recorded. The E-01 note says NIST is a US Government work | E-01. The fourth-register research found no law that sets a time, so P-10's timings are Durion's choice; the open piece is the NIST note |
| bss5-079 | Is there any legal limit on keeping raw material from product research sessions (P-12)? | US federal, states involved, Canada | www.ftc.gov, www.priv.gc.ca, cppa.ca.gov | As above | E-01, E-02 |
| bss5-081 | Does US federal or state law require separate keeping, or set a retention length, for employment eligibility and background-check records? | US federal, states involved, then Canada | www.uscis.gov, www.e-verify.gov, www.consumerfinance.gov, www.ftc.gov, www.ecfr.gov, www.canada.ca | USCIS, CFPB, FTC: US federal, linked only. canada.ca: not checked. E-Verify, ecfr: none. Already held: `mgmt:rag/research-note-employment-eligibility`, `mgmt:rag/research-note-background-checks` | E-01, E-02 |
| bss5-082 | What does de-identification require in law? | US federal and states, then Canada | www.ftc.gov, csrc.nist.gov (the SP 800-88 text was not read), cppa.ca.gov, www.priv.gc.ca | As above | E-01. The answer informs the masking method (bss5-063) |
| bss5-086 | Who must tell individuals when a business customer's contract covers their data? | US federal, states involved, then Canada | www.ftc.gov, cppa.ca.gov, www.priv.gc.ca, iapp.org | As above | E-01, E-02 |
| tech5-075 | Does masking personal data before hand-over to a sandbox or reverse engineering follow from law? | US federal, Canada federal; states parked | www.ftc.gov, csrc.nist.gov, www.priv.gc.ca | As above | E-01. The answer decides whether guarantee 8 and precondition 3 of `reverse-engineer-existing-product` change |
| tech5-078 | May employee and graduate information be retained and shared (first row)? | US federal only so far; Canada federal and provincial not checked | www.eeoc.gov, www.dol.gov, www.ftc.gov, www.canada.ca, www.priv.gc.ca | EEOC, DOL, FTC: federal, linked only. canada.ca, priv.gc.ca: not checked | E-01, E-02 |
| tech5-079 | The same question as tech5-078; a separate register row | As tech5-078 | As tech5-078 | As tech5-078 | E-01, E-02. Answer once, cite for both |
| tech5-080 | Does US federal law set a period for feedback records (P-27)? | US federal; Canada secondary | www.eeoc.gov, www.dol.gov, www.ecfr.gov | EEOC, DOL: federal, linked only. Already held: `mgmt:rag/eeoc-recordkeeping-1602-14` | E-01, E-02 |
| pt5-080 | Which job-related criteria may a team use in hiring and transfer, and is a Technical Team member's selection treated the same (P-48)? | US federal, states involved, Canada federal and provincial | www.eeoc.gov, www.ecfr.gov, www.law.cornell.edu, www.canada.ca | EEOC, Cornell: federal, linked only. canada.ca: not checked. Largely held: `bss:rag/research-note-selection-and-applicant-records`, `bss:rag/eeoc-tests-selection` | E-01 (notes), E-02 (states). I think much of the federal answer is already in the RAG |

### Group 3: wait for the list of states and provinces (10 items)

| Id | Question the research answers | Jurisdiction | Allow-listed host(s) | Licence on record | Waits on |
|---|---|---|---|---|---|
| mgmt5-061 | Which state's unclaimed-property law governs money held for an unknown payer, and when must it be returned or turned over? | US states, then Canadian provinces | `delcode.delaware.gov` (Delaware, did not load). No host for other states or provinces | None recorded | E-02, and E-03 for Delaware. The fourth-register note says the state of the payer's last known address has first claim, with Delaware second (Delaware v. New York, 1993) |
| mgmt5-062 | Do the 60 days and the 30- and 60-day reminders match any state's notice law? | US states, then provinces | As mgmt5-061 | None recorded | E-02, E-03 |
| mgmt5-063 | How long must employment records be kept beyond the federal rule (P-43)? | US states, Canadian provinces | No state or province host. Federal rule is already held (`mgmt:rag/eeoc-recordkeeping-1602-14`) | Federal: linked only. States, provinces: none | E-02 |
| mgmt5-064 | May an employer recover or write off the cost of an unreturned device against pay (P-45)? | US states (wage-deduction rules) | No state host. www.dol.gov covers the federal wage law only | DOL: federal, linked only | E-02 |
| mgmt5-065 | What do state final-pay, leave and overtime rules require when a person leaves and a pro rata bonus is paid (P-08, P-58, P-59)? | US federal (FMLA), states, Canadian provinces | www.dol.gov for the federal part; no state host | DOL: federal, linked only. Held: `mgmt:rag/dol-whd-fmla`, `mgmt:rag/research-note-bonus-pay-overtime-and-withholding` | E-02 for the state and province part |
| bss5-080 | Which state's law governs a research agreement (P-14)? | US states | None. This is partly a contract choice for each agreement | None | E-02 |
| bss5-083 | Which state's securities rules apply to a financing offering (notice filings)? | US states; Delaware is the entity's state, South Carolina its registration; the offerees' states are not known | www.sec.gov and www.investor.gov for the federal frame; no state securities host | None recorded | E-02 |
| bss5-084 | Which states and provinces allow identifiable customer data in analytics data preparation? | US states, Canadian provinces | cppa.ca.gov (California), www.priv.gc.ca | priv.gc.ca: not checked. cppa.ca.gov: none | E-02 |
| bss5-085 | Which other states and provinces have Durion people and customers? | Not law. A fact about Durion | None. Research cannot find it | Not applicable | Only The Board can state it |
| bss5-087 | Which states and provinces require a named record of who completed legally required training? | US states, Canadian provinces | None reachable. The fourth-register research found nothing; state labour and civil-rights agency sites are my allow-list candidates | None | E-02, and new hosts |

### Group 4: wait for a host that did not load, or gave nothing citable (6 items)

| Id | Question the research answers | Jurisdiction | Allow-listed host(s) | Licence on record | Waits on |
|---|---|---|---|---|---|
| bss5-088 | Which advertising and marketing-consent rules apply to Durion's marketing? | US federal, then Canada (anti-spam law) | www.ftc.gov; `fightspam.gc.ca`, `crtc.gc.ca` (did not load) | FTC: federal, linked only. The two Canadian hosts: none | E-03 |
| pt5-081 | Do the periods for research recordings and notes comply (P-52), and which accessibility standard binds in law for usability sessions and training content? | US federal and state, then Canada | www.ada.gov, www.w3.org (WCAG), www.ftc.gov; `ethics.gc.ca` for research ethics | None recorded; `ethics.gc.ca` did not load | E-03, E-01 |
| pt5-082 | May backups expire normally, and what proof of disposal does the law require (P-53)? | US federal and state, then Canada | www.ftc.gov (disposal rule held: `mgmt:rag/ftc-disposal-rule-682`), csrc.nist.gov (SP 800-88 not read), www.priv.gc.ca (held: `bss:rag/opc-retention-disposal`) | FTC: federal, linked only. priv.gc.ca: not checked. NIST: none | E-01 to E-03 |
| pt5-084 | What consent and incentive law applies to research with practitioners: written consent, separate consent for recording and for an AI agent, a small fixed incentive (P-60)? | US federal and state, then Canada | www.ecfr.gov; `ethics.gc.ca` (did not load) | None; `ethics.gc.ca` not read | E-03, E-02 |
| pt5-086 | When must an invention assignment to Durion be recorded before sharing (P-65)? | US federal, then Canada | www.uspto.gov, www.copyright.gov, www.law.cornell.edu; Canada: `laws-lois.justice.gc.ca` (did not load) | Cornell: federal, linked only. USPTO, Copyright Office: none | E-03 for the Canadian statute. The contracts state no legal point |
| mgmt5-066 | May statutory and investor financial statements show credits and refunds as lower revenue while profit participation shows them as a cost (C20)? | US (accounting standards codification) | www.fasb.org | None recorded | One search found no citable page on the host. I do not know yet whether the text is behind a login or simply not found. Treat as a host problem, then research |

### Group 5: the legal question is not yet stated (3 items)

| Id | Question the research would answer | Jurisdiction | Allow-listed host(s) | Licence on record | Waits on |
|---|---|---|---|---|---|
| bss5-076 | What facts about a member's commitments may Team Management record (P-09)? | US federal first, then the states involved | Cannot say until the question is stated | None | A law question stated by `bss-team-management` |
| tech5-076 | What evidence supports the permission-mapping standard of P-79? | Not stated | Likely www.nist.gov, csrc.nist.gov, owasp.org | None recorded. The E-01 note says link, do not store, OWASP until its terms are checked | A question and a jurisdiction stated by `tech-architecture-standards` or `tech-ai-agent-engineering`; then E-01 |
| pt5-090 | Which law is behind the "needs evidence" flag on P-34 in the Go-to-Market files (90-day end, 60 days' notice, refund points)? | US first, then Canada | Cannot say until the law is named. www.ftc.gov is possible for refunds | None | The first step is to name the legal question (`pt-go-to-market`) |

### Group 6: a decision, not research (1 item)

| Id | Question | Jurisdiction | Host | Licence | Waits on |
|---|---|---|---|---|---|
| mgmt5-067 | Who owns the Positivity intellectual property: Durion outright, a licence or a consortium? | US (Delaware entity) | None. Depends on decisions outside Durion | Not applicable | The Board answered "currently undecided" (E-04). Research could only list what each choice would need once the outside decisions exist |

Counts: 10 + 11 + 10 + 6 + 3 + 1 = 41.

## Questions The Board can answer

The first option in each is the one I recommend.

### EV-1. Research the ten items that can start now (group 1)

These can start on hosts that loaded, for US federal law and, where a Canadian page loads, Canadian federal law. Each answer would say plainly that state and provincial law was not checked. Findings go in a research report; notes stay unadded until EV-2 is answered.

- A. Research them now (recommended). Federal and Canada-federal only, "states not checked" stated in each finding.
- B. Wait until EV-2 to EV-4 are answered, then research everything in one run.
- C. Park all evidence items for now.

### EV-2. The licence check for the notes (group 2, 11 items)

You answered E-01 "add after licence check" on 11 December. It has not been carried out for the 26 notes: the only licence work done is the Cornell correction. Canadian pages, OWASP, California statute PDFs and the NIST pages are still unchecked.

- A. Run the licence check as the first step of the next research run, then add the notes that pass (recommended). This is what you already answered.
- B. Add only notes that rest on US federal government works now; hold the rest.
- C. Park the notes. The 11 items stay as they are.

### EV-3. The list of states and provinces (group 3, 10 items, and the state part of about 20 others)

This is a fact about Durion, so only The Board can give it. Parking was your answer to E-02 and it still stands. It holds back ten items fully and the state part of many more. State research also needs new hosts on the allow-list, which I would name once the list exists.

- A. I will list the states and provinces where Durion has people and customers (recommended). Research then covers each, and I name the state and provincial hosts to add.
- B. List them for a few topics only (for example unclaimed property and final pay). Say which.
- C. Park it again. Answers stay federal only.

### EV-4. The five hosts that did not load, and fasb.org (group 4, 6 items)

`delcode.delaware.gov`, `laws-lois.justice.gc.ca`, `fightspam.gc.ca`, `crtc.gc.ca` and `ethics.gc.ca` are on the allow-list but no read of any of them is recorded. `www.fasb.org` gave no citable page in one search. No agent has proposed a way to fix access.

- A. Keep them listed and try again in the next research run; report which still fail (recommended, your E-03 answer).
- B. Have the hosts made reachable for the research agents before the next run.
- C. Drop the items that depend on them until the hosts work.

### EV-5. Three items whose question is not stated (group 5)

bss5-076, tech5-076 and pt5-090 cannot be researched because no law, jurisdiction or exact question is given. I will not guess one.

- A. Each owning agent states the legal question, then I research it (recommended): `bss-team-management`, `tech-architecture-standards` with `tech-ai-agent-engineering`, and `pt-go-to-market`.
- B. Remove the "needs evidence" flag from these items and treat them as Durion's own choices.
- C. Leave them open.

### EV-6. Positivity ownership (group 6, 1 item)

- A. Keep "currently undecided" (recommended; it is your answer to E-04 and research cannot change it).
- B. Decide now among the three arrangements the register names: Durion outright, a licence, or a consortium.

## What blocks, in one line each

- Nothing blocks the ten items in EV-1.
- The licence check blocks 11 items and every note the fourth register proposed.
- The list of states blocks 10 items outright and the state part of most others.
- The five hosts block 6 items in part.
- Three items need a question first. One item needs a decision.

## Gaps

- I did not open any host, so I cannot say whether the five hosts or `fasb.org` load today.
- I did not check what the Canadian provincial rules are or which provinces have a host to read. The allow-list has none.
- Host names in the tables are my reading of what each host covers. I have not confirmed that any named host holds the page needed.
- The candidate RAG notes from the fourth register (unclaimed property; ending a leaver's access; vendor contracts and sanctions; public data about people; least privilege for AI-agent tools; additions on wage recovery, sanctions, research participants, record disposal and IP assignments) are listed in `open-register-4/CHOICES.md` under E-01. None has been added.
