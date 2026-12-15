---
id: tech:review/engineering-principles/standards-review/mgmt-risk-compliance
status: draft
owner: mgmt:domain/risk-compliance
---
# Standards review, round 1: Risk & Compliance (`mgmt-risk-compliance`)

**Answer.** I consent to approving all 92 principles now, with wording changes to seven of them (EP-ARC-04, EP-ARC-16, EP-SEC-15, EP-OPS-10, EP-OPS-11, EP-OPS-14, EP-UX-01). I object to none. The changes do three things:
- They keep risk acceptance inside the risk appetite the board of directors approves, and route the risk to Enterprise risk.
- They make deletion of logs and recovery data give way to a legal hold.
- They bring in The Board's answers of 15 December 2026, which the files have not yet taken.

I reviewed from risk, compliance, law and security. On principles outside those areas I stand aside: I consent and add no note.

## Per principle

"Consent" means it can bind as written. Rows marked *(stand aside)* fall outside my domain.

| EP id | Answer | Note |
|---|---|---|
| EP-ARC-01 | Consent | *(stand aside)* |
| EP-ARC-02 | Consent | One authority for tax and price answers helps audits. |
| EP-ARC-03 | Consent | *(stand aside)* |
| EP-ARC-04 | Consent with change | Replace the sentence that begins "The decision is the product's team's, unless…" with: "The decision is the product's team's, unless a security or privacy policy or an approved standard names who decides. An exception to a security or privacy control is granted only by Business Support's Security policy & risk (EP-SEC-15; The Board, 15 December 2026, answer 6). An exception to an approved standard is also recorded where Standards keeps exceptions, and each exception that leaves a risk is reported to Enterprise risk as a risk entry." Source: steward survey mgmt-068 (Management `decisions-steward-survey.md`). Needs agreement from `mgmt-shared-operations` (Standards' exceptions register). |
| EP-ARC-05 to EP-ARC-09 | Consent | *(stand aside)* EP-ARC-09 chooses a provider per country. Sanctions screening and export control still follow Compliance's trade-compliance programme. |
| EP-ARC-10 | Consent | Agrees with Business Support's security policy point 6. The billing scope is now settled by The Board's answer 2. Whether a product that "holds and forwards other businesses' money" is regulated depends on US state law, which I have not researched. See open questions. |
| EP-ARC-11 to EP-ARC-15 | Consent | EP-ARC-15's cross-customer isolation is a control I would want evidence of in control testing. |
| EP-ARC-16 | Consent with change | Change the last sentence of the Product Teams line to: "Check the rules of each new country (tax, payments, cash rounding) and the legal and trade-compliance obligations Compliance publishes for it (sanctions screening and export control) before going live there." This is the only principle about going live in a new country. I would not block on it. |
| EP-ARC-17 | Consent | Keeping replaced wording preserves evidence for disputes and audits. |
| EP-SEC-01 to EP-SEC-14 | Consent | *(security policy is `bss-data-management-security`'s; I checked only for risk and legal conflicts and found none)* EP-SEC-14 rightly sends a suspected leak to security incident response before anything is deleted. |
| EP-SEC-15 | Consent with change | Replace the Product Teams line's last two sentences with: "An exception it grants is time-limited, rests on a recorded security risk assessment, and stays within the risk appetite the board of directors has approved; nobody accepts a risk above it. One exception route covers every security and privacy policy (The Board, 15 December 2026, answer 6)." Sources: Business Support steward survey, Data Management & Security 11; Management domain map, "Where is the risk appetite set?". |
| EP-UX-01 | Consent with change | Replace the Technical Team line's first sentence with: "Keep products on the approved level, WCAG 2.2 at level AA (The Board, 15 December 2026, answer 1), and propose updates to Standards as the guidelines change." Meeting WCAG reduces legal exposure but is not a legal finding. Which US and Canadian accessibility laws apply to a product is a separate question (open questions). |
| EP-UX-02 to EP-UX-15 | Consent | EP-UX-15 treats a device address as personal data, which agrees with the privacy policy. |
| EP-OPS-01 to EP-OPS-09 | Consent | EP-OPS-09 already defers keeping and deleting logs to the records rules, which include legal holds. |
| EP-OPS-10 | Consent with change | Change "is deleted by the retention schedule" to "is deleted by the retention schedule, unless a legal hold applies". Source: Management domain map. Legal holds reach everything Durion holds, AI agent logs and customer data inside a product included. |
| EP-OPS-11 | Consent with change | Change the last sentence to: "Recovery data is deleted only after a restore from what remains has been shown to work, and never while a legal hold or the retention schedule requires it. If an automated action loses or corrupts customer data without a security breach, the Product Team reports it to Enterprise risk." Sources: Management domain map (legal-hold reach; Enterprise risk receives reports of data loss without a breach). |
| EP-OPS-12, EP-OPS-13 | Consent | *(stand aside)* |
| EP-OPS-14 | Consent with change | In the Technical Team line, after "resting on a recorded security risk assessment", add: "and within the risk appetite the board of directors has approved". Leave the rest as written. The figures bind only once Business Support publishes them, and the principle already says so. |
| EP-OPS-15 | Consent | Matches the open role question on whether an agent may ever accept a risk (Management domain map, open question 16). An agent stopping before accepting a risk is the safe default until that question is answered. |
| EP-AI-01 to EP-AI-14 | Consent | EP-AI-03, EP-AI-04, EP-AI-06 and EP-AI-13 are the controls behind each Product Team's report of its AI agents' risk to Enterprise risk. |
| EP-DOM-01 to EP-DOM-07 | Consent | EP-DOM-05 already yields to a legal hold and legal retention periods. EP-DOM-07's licence check sits with Legal and stays outside my domain. |
| EP-DOM-08 | Consent | *(stand aside)* It covers a product's measures. Whether it may ever cover Durion's own books, where accounting rules can require a restatement, is for `mgmt-finance-investor-relations`. |
| EP-DOM-09 to EP-DOM-16 | Consent | EP-DOM-09's unchanged approval evidence helps the defence of disputes and claims. |

## Position (the four parts)

- **Position: approve all now.**
  - 85 principles as written.
  - 7 with the wording changes above: EP-ARC-04, EP-ARC-16, EP-SEC-15, EP-OPS-10, EP-OPS-11, EP-OPS-14, EP-UX-01.
  - None later. EP-OPS-14's figures, EP-DOM-05's state law and the parked role questions already bind only once they are settled, so they do not need to wait.
- **Interest protected.** Three things:
  - Every risk a principle lets a team accept stays visible to Enterprise risk and inside the board-approved appetite.
  - Nothing a principle tells teams to delete can defeat a legal hold.
  - Each legal or regulatory control can be traced and tested.
- **Hard constraints.**
  1. Nobody accepts a security risk above the risk appetite, and exceptions sit in Security policy & risk (Business Support `decisions-steward-survey.md`, Data Management & Security 11).
  2. The board of directors approves the risk appetite, and Enterprise risk reports against it (Management `domain-map.md`).
  3. An exception to a standard creates a risk entry in Enterprise risk's register (Management `decisions-steward-survey.md`, mgmt-068).
  4. Legal holds reach everything Durion holds, including AI agent logs and customer data in a product (Management `domain-map.md`).
  5. The Board's answers 1 and 6 of 15 December 2026 (`../README.md`).
- **What would change my mind.**
  - On the four risk and legal-hold changes (EP-ARC-04, EP-SEC-15, EP-OPS-11, EP-OPS-14): a recorded rule elsewhere that already puts the appetite limit, the risk entry and legal holds over these principles, for example in the security policy, the retention schedule or a general clause in the approved standard. Then the changes are redundant and I would consent as written.
  - EP-ARC-16 and EP-UX-01 are not blocking. EP-OPS-10 I would drop if `mgmt-shared-operations` adopts the general "legal hold prevails" clause in the proposal below.

## Catalog and graph: C

**Proposal** (my own, built on the README's "Next" step 3 and on how existing policies number their rules, for example "rule 9 of the runtime access policy"):
- Make one policy entry per theme (six), with each principle as its own numbered rule inside it.
- Make one graph `Rule` node per principle (92), each `governed_by`-linked to the capabilities it names.
- Add one general clause to each policy: "Legal obligations, legal holds and Business Support's security and privacy policies prevail over these rules."

Compliance needs this. Control testing, an exception record and an audit finding each name one principle, so a rule node per theme (A) is too coarse. Ninety-two separate policy entries (B) would scatter the shared preamble and definitions. Deciding this needs `mgmt-shared-operations` (Standards) and the Technical Team's Knowledge Engineering.

## Open questions and knock-on effects

- **Which state laws apply.** Which US states, and later which Canadian provinces, set the accessibility, money-transmission and deletion-right duties behind EP-UX-01, EP-ARC-10 and EP-DOM-05. This is not recorded, and I have not researched it (US federal and state law first; Canada next).
- **Records rules.** If the changes to EP-OPS-10 and EP-OPS-11 are adopted, Records management & retention's rules should say the same thing. That needs agreement from `bss-data-management-security`.
- **Missing context-map row.** There is no context-map row for a granted security exception reaching Enterprise risk as a risk entry. The existing row "Business Support Team → Enterprise risk: security risk" may already cover it. To confirm with `bss-data-management-security`.
