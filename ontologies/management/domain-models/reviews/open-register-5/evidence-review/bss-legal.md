---
id: mgmt:review/open-register-5-evidence-review-bss-legal
status: draft
owner: bss:subdomain/regulatory-compliance-advisory
---

# Evidence review: bss-legal (11 December 2026)

Five flags, all narrowed. The notes support the reason behind each rule, but not every part of it. No conflict with a Board figure, period or limit.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` (guarantee 14) | P-11 | Narrow | Screening: `mgmt:rag/research-note-sanctions-reporting-dealing-and-compliance-programmes` finding 4, `bss:rag/research-note-vendor-contracts-sanctions-screening-and-processor-terms` finding 1. Flag kept on the security check, privacy check and obligations-register result. |
| `ontologies/business-support/knowledge-catalog/capabilities/signature-routing.md` | P-11 | Narrow | Same as above. |
| `ontologies/business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md` (open question 1) | P-11 | Narrow | Same notes. The old line said the screening basis was "not in the RAG"; that is no longer true for the US, so it now says what is there and what is not. |
| `ontologies/business-support/knowledge-catalog/specifications/signature-routing.feature` (comment above the four-results scenario) | P-11 | Narrow | Same as above. |
| `ontologies/business-support/knowledge-catalog/capabilities/ip-recording.md` | P-65 | Narrow | `mgmt:rag/research-note-valid-ip-assignments-us-federal` finding 5 supports the outside-disclosure trigger in US federal law. Flag kept for outside the US. |

**Counts:** clear 0, narrow 5, keep 0, conflict 0.

## Why P-11 is narrowed, not cleared

The rule asks for four results: sanctions screening always, a vendor security check, a privacy check, and any obligation the obligations register lists.

- **Screening is supported (US federal).** US persons are generally barred from dealing with people on OFAC's blocked-persons list (the SDN list), wherever those people are. OFAC, the Treasury office that runs US sanctions, "strongly encourages" due diligence. Both were [C] (carried) in the note. I read them again today in OFAC's FAQs 10, 91 and 15 (https://ofac.treasury.gov/faqs/topic/1501). That turns the finding into a fresh reading, so it can carry the point.
- **Not supported:**
  - No source makes screening *every* vendor a legal duty. OFAC encourages it but does not require it.
  - "Strict liability" means a penalty without proof the company knew. That finding is still [S] (search summary only); FAQ 12 does not say it.
  - Canada's sanctions law is not read.
  - The security check has no source.
  - The privacy check rests on California (the CCPA's service-provider contract, [S]) and Canada (PIPEDA, the federal private-sector privacy law: the company stays accountable for data it sends to a processor, [C]). Neither was read again.
  - Which obligations the register must list is not researched. The note says so ("Not found").

## Why P-65 is narrowed, not cleared

- **Supported (US federal):** under 35 U.S.C. 102, a public disclosure before filing can bar a US patent, except the inventor's own disclosure within one year. I read the section again today at https://www.law.cornell.edu/uscode/text/35/102, so the note's [C] finding is confirmed.
- **Why the line falls at outside disclosure:** sharing inside Durion is not public disclosure. No source requires recording before internal sharing (note, finding 5).
- **Still unsupported:** recording an idea as Durion IP is a business step, not a patent filing. The law supports filing before outside disclosure, which a prompt record makes possible. The note says many countries have no grace period, but this was not researched. Canada's Patent Act was not read. So the flag stays for anything outside the US.

## Open point from EVIDENCE-PASS.md section 1: may a commercial company store Canadian federal statute text as a RAG copy?

Evidence only, no decision. Canada federal law.

**Short answer:** the Order's text appears to allow it, with two conditions. It gives the right to "anyone" and does not exclude commercial users. It also does not say in words that commercial use is allowed. A second set of terms (canada.ca) may restrict commercial use, but I have not read it.

What the sources say (read 11 December 2026):

1. **Reproduction of Federal Law Order (SI/97-5),** https://laws-lois.justice.gc.ca/eng/regulations/si-97-5/page-1.html (current to 29 November 2026).
   - **Who:** "anyone" may reproduce federal enactments and their consolidations without charge or asking permission. Decisions and reasons of federal courts and tribunals are covered too. Enactments include regulations.
   - **Conditions:** (a) take due care that the copy is accurate; (b) do not present it as an official version.
   - **Silent:** commercial use, selling, and the purpose of the copy are not mentioned.
   - **Purpose:** the recitals tie the Order to public access to the law.
   - **Limits:** it covers the law's text only. The website's own pages, notes and other Government of Canada content are not covered.
2. **Justice Laws FAQ,** https://laws-lois.justice.gc.ca/eng/FAQ/.
   - It cites the same Order and states the same two conditions.
   - It says consolidated Acts and regulations on the site have been official since 1 June 2009, under section 31 of the Legislation Revision and Consolidation Act.
   - It links the Government of Canada terms and conditions (https://www.canada.ca/en/transparency/terms.html), which I did not read.
3. **Official status page,** https://laws-lois.justice.gc.ca/eng/ImportantNote/.
   - The Department of Justice "assumes no responsibility" for a reproduction's accuracy.
   - For interpreting the law, it points users to the Acts as passed and the regulations in the Canada Gazette, Part II.

What this means in practice, if the knowledge steward stores a copy:

- **Label it.** The site's own version is official, so a RAG copy must say it is an unofficial copy and is not to be used as evidence.
- **Keep it accurate.** Record the source URL and the "current to" date, and re-check against the site when the law changes. That is the due-care condition.
- **Store only the law's text.** Do not store the site's headnotes, layout or other pages.

Not settled:

- **Do the canada.ca terms restrict commercial reproduction of statute text, or does the Order govern?** The earlier check put canada.ca at "link only". I could not read it: `www.canada.ca` is not on bss-legal's allow-list, so it is a candidate for that list.
- **Crown copyright.** The Copyright Act, section 12, is the base rule that the Order relaxes. It was not read.
- **Does "without charge" bar Durion from charging for a product that contains the text?** On its plain reading, the phrase means the Crown does not charge the person who copies. This was not confirmed.

If the answer matters, put the first point to Management's Risk and Compliance owner (`mgmt-risk-compliance`) or to outside Canadian counsel. Until then, linking stays the safe default.

## Seen, not changed

- The two P-11 notes and the IP note still mark the findings [C] that I read again today. The notes belong to the knowledge steward, so I did not edit them.
- Validator: `python3 scripts/validate_catalog.py`, 0 errors.

## Unknown payer check (11 December 2026)

**Answer.** Finding 1 of `mgmt:rag/research-note-unclaimed-property-which-state-may-claim` is correct as worded, including the head-office point. Two things it leaves out matter to the Proposal. First, Delaware's claim is not final: a state that later proves the payer's address takes priority. Second, no source I may read says whether a billing provider's records count as Durion's. I don't object to the Proposal if one sentence is added (point 3).

### 1. Finding 1 against the cases (US federal case law)

I read both opinions on `www.law.cornell.edu` on 11 December 2026, through a fetch summary that quoted the text.

- **First claim: the address state.** *Texas v. New Jersey*, 379 U.S. 674 (1965), https://www.law.cornell.edu/supremecourt/text/379/674. Only the state of "the last known address of the creditor, as shown by the debtor's books and records" may take the money. "Creditor" means the person owed the money (the payer, here). "Debtor" means the business that owes it (Durion, here). Footnote 11 says the address in the debtor's records is the one that counts, not where the creditor legally lives. *Delaware v. New York*, 507 U.S. 490 (1993), https://www.law.cornell.edu/supremecourt/text/507/490, restates the rule in the same words. **Matches finding 1.**
- **Fallback: the state of incorporation.** Both cases say that when the records show no address, or the address state has no law letting it take the property, the debtor's state of incorporation may take it. *Delaware v. New York* says "the secondary rule awards the right to escheat to the State in which the debtor is incorporated." ("Escheat" means a state taking property that has no owner who can be found.) **Matches finding 1.** For Durion, incorporated in Delaware from 1 January 2027, that state is Delaware.
- **The head-office state.** The Special Master proposed giving the money to the state where "the principal executive offices of the securities issuer are located." (The Special Master is the official the Court appoints to hear the evidence.) The Court rejected this: "Precedent, efficiency, and equity all dictate the rejection of the Master's 'principal executive offices' proposal." It also held that the issuer was not the debtor at all, because the intermediaries holding the money in their own names were. **Finding 1 is correct.** Its short wording ("the issuer's head-office state") is accurate.
- **One gap in the wording.** Finding 1 calls Durion the "holder". The cases say "debtor". The meaning is the same here. Delaware's own code says "holder" (12 Del. C. § 1130(11)).

### 2. Evidence on the two open readings

**(a) Can a state that later proves the payer's address still claim the money? Yes, under US federal case law.**

- *Texas v. New Jersey*, Part 7: the state of incorporation may "cut off the claims of private persons only." It keeps the money "only until some other State comes forward with proof" of a better right. It also keeps it subject to the address state's right to recover it once that state's law provides for escheat.
- *Delaware v. New York*: if New York proves the creditors' addresses, "New York's right to escheat under the primary rule will supersede Delaware's right under the secondary rule." Proof must come from the debtor's records. The Court refused to let New York estimate the addresses from samples.
- **Delaware law (12 Del. C., Ch. 11, Subch. II)**, https://delcode.delaware.gov/title12/c011/sc02/index.html. Section 1153(c) covers a holder that pays Delaware in good faith and then faces another state's claim. Delaware's State Escheator must then defend the holder and indemnify it, up to the value of the property. No section says Delaware gives the money up to that state. The fetch summary read about 100,000 of the page's 139,000 characters, so the rest of the page was not checked.
- **Not found:** any time limit on a later state's claim.

**(b) Do a billing provider's records count as the holder's records? Not found.**

No source I may read answers this directly. Three pointers, none of them an answer:

- The cases speak only of "the debtor's books and records" (*Texas v. New Jersey*; *Delaware v. New York*).
- Delaware defines the last-known address as an indication "on the holder's books and records" (§ 1139(a)). A holder may keep its records "through an agent" (§ 1145(c)). An examination may cover "the records in the possession of an agent" (§ 1171(1)). These sections are about keeping records and examining them. None says that an agent's records decide the address.
- *Delaware v. New York* held that an intermediary holding money in its own name is the debtor. If the billing provider ever held unmatched money in its own name rather than passing it to Durion, the provider, not Durion, could be the debtor. This is my reading, not a finding. It does not touch the Proposal, which deals with money already in Durion's suspense account.

**Reading for the Proposal.** The Proposal treats the money as having no address only when neither Durion's records nor the provider's show one. That is the cautious choice, and it does not depend on how question (b) is answered. If the provider's records do count, using them is required. If they don't, using them only sends more money into the stop than needed. No money goes to Delaware by mistake either way. Before a rule relies on this, it still needs confirmation from counsel or from `mgmt-risk-compliance`.

**Not checked.** State law other than Delaware's (E-03). Canada: these cases bind only US states. Whether Delaware treats a payment made in good faith as discharging the holder against another state, beyond § 1153(c).

### 3. Consent

Needed rewording, otherwise no objection. Wherever the Proposal says the money is "held for Delaware" (the operation's `when_not_to_use` and `open_note`, contract guarantee 5, the capability entry, the scenario's `Then` step and the error meaning), add: "Delaware's claim yields to any state that later proves the payer's last known address from Durion's or the billing service provider's records (*Texas v. New Jersey*; *Delaware v. New York*)." Also remove "whether a state that later proves the address may still claim" from the open questions, since the cases answer it. Question (b) stays open.
