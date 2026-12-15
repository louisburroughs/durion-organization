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

## Round 2

I have read the other three members' files and `ROUND-2.md`. I object to no other member's position. I can live with every one of them. I have one condition, and no member has opposed it: the approval must say, in one place or the other, that exceptions stay within the risk appetite and are reported to Enterprise risk (point 3 and point 5 below).

### 1. EP-AI-08

- **Shared Operations and Strategy & Governance** want EP-AI-08 approved later. This protects consensus with `pt-product-ontology`, within the open point the principle itself records. **Finance** stands aside.
- **I can live with "later."** Nothing in EP-AI-08 touches risk or compliance, and I stand aside on its content.
- **Position change:**
  - `previous`: approve now.
  - `updated`: approve later, once `pt-product-ontology` agrees, as the other two members propose.
  - `new_evidence`: their point that approving now would bind a domain that has not been asked (`principles-ai.md`, Points left open 1).
  - `constraint_check`: none of my hard constraints is involved.

### 2. EP-OPS-10

- **Strategy & Governance** wants EP-OPS-10 approved later. This protects teams from a binding rule that nobody can carry out, within the parked role question (Management domain map, open question 16).
- **Shared Operations and Finance** want it approved now. This protects incident response, within the parked role.
- **I can live with either.** A legal hold binds whether or not EP-OPS-10 is approved, because legal holds reach everything Durion holds (Management domain map). Leaving the principle as guidance for a while creates no legal risk.
- **My wording change.** I keep my legal-hold wording for whenever EP-OPS-10 is approved. I drop it if the general clause in point 5 is adopted.
- **Proposal, not insisted on.** Approve EP-OPS-10 now without its "standing change … needs a recorded sign-off" sentence, and add that sentence once the role is agreed.

### 3. EP-ARC-04

- **Shared Operations and Strategy & Governance** want:
  - an exception to the approved standard decided by Standards after the Technical Team's advice;
  - a team's exceptions to its own boundary rules left with the team.

  This protects one clear line of authority without a routine gate, within the Management domain map's decision on exceptions to approved standards.
- **I can live with Shared Operations' wording,** and I take it as the base text.
- **Position change:**
  - `previous`: my own replacement sentence.
  - `updated`: Shared Operations' wording, with this sentence added after "…granted only by Business Support's Security policy & risk (EP-SEC-15).":
    > "An exception to an approved standard or to a security or privacy policy stays within the risk appetite the board of directors has approved, and each one that leaves a risk is reported to Enterprise risk as a risk entry."
  - `new_evidence`: Shared Operations separates exceptions to the standard from a team's own departures, which the standard allows. My sentence therefore covers only exceptions to the standard or to a policy. It does not cover the team's own boundary exceptions.
  - `constraint_check`: the sentence keeps hard constraints 1 to 3 (Business Support steward survey, Data Management & Security 11; Management domain map, risk appetite; mgmt-068). It is a report, not an approval, so it adds no gate (`CLAUDE.md`, context-map design rules).

### 4. Wording changes proposed by one member only

- **My own changes:**
  - **EP-SEC-15.** I take Shared Operations' wording and add one sentence: "An exception stays within the risk appetite the board of directors has approved; nobody accepts a risk above it." The source is the same as in point 3.
  - **EP-UX-01.** I take Shared Operations' wording (both lines). It already says which laws apply remains a legal question.
    - `previous`: my own Technical Team line.
    - `updated`: Shared Operations' text.
    - `new_evidence`: it covers my point.
    - `constraint_check`: The Board's answer 1 is kept.
  - **EP-OPS-14.** I keep the risk-appetite phrase. Point 5 can carry it instead.
  - **EP-ARC-16 and EP-OPS-11.** I keep these but do not block on them. EP-OPS-11's legal-hold part becomes redundant if point 5 is adopted. Its report to Enterprise risk of data lost without a breach is already a recorded decision (Management domain map), so the wording only makes that visible.
- **Strategy & Governance, EP-UX-05.** It wants right-to-left layouts deferred until a product ships a right-to-left language. This protects each product's cost, within the US-then-Canada market order. I can live with it. It falls outside my domain, so I stand aside.
- **Finance, EP-ARC-10.**
  - **Their aim:** money a customer collects as merchant of record never passes through Durion's accounts, and Durion's own billing configuration sits in Revenue collection & billing operations. This protects the books, within the billing decision.
  - **My answer:** I can live with it and support it. Keeping customers' money out of Durion's accounts lowers the money-transmission exposure I listed as open.
- **Finance, EP-DOM-08.**
  - **Their aim:** the rule is limited to a product's operational measures, and restating Durion's own books is left to accounting policy. This protects accounting policy from being set indirectly, within the open points in `accounting-policy-maintenance.md`.
  - **My answer:** I can live with it. It is the point I left to Finance in round 1.
- **Finance, EP-DOM-06 (suggested).** I can live with it. Its pointer to EP-DOM-05 carries EP-DOM-05's rule that nothing is deleted while a legal hold or a longer legal period stands, so the hold is kept.

### 5. Conditions on the approval

- **Shared Operations P1** wants the outcome to bind at once, and the use of a Technical deliverable to bind from its publication. This protects standards that teams can meet. **P2** wants the set published as version 1. I can live with both.
- **Strategy & Governance** wants a start date and a transition rule. This protects existing products from being in breach on the day of approval. I can live with it, on one condition: the transition rule covers only the principles themselves. A gap in a legal obligation, a legal hold or a Business Support security or privacy policy is never excused by a transition plan, because those bind as they are (`CLAUDE.md`, context-map design rules).
- **My own clause, widened.** This is a Proposal; the general clause was first proposed in round 1, and adding the risk appetite is new.
  - "Legal obligations, legal holds, Business Support's security and privacy policies and the risk appetite the board of directors has approved prevail over these rules. Each exception that leaves a risk is reported to Enterprise risk."
  - If the approval carries this clause, I drop my changes to EP-OPS-10, EP-OPS-11 (legal-hold part) and EP-OPS-14, and the added sentences in points 3 and 4 become optional.
  - Needs agreement from `mgmt-shared-operations` (Standards).

### Open after round 2

- **Condition, not an objection.** The approval must state the risk-appetite limit and the report to Enterprise risk, either in EP-ARC-04 and EP-SEC-15 (points 3 and 4) or in the general clause (point 5).
- **No other open objection.**

## Round 3

I consent to all five sections of Shared Operations' merged set and to Finance's proposal, and I object to nothing. My round-2 condition is met: the merged set puts the risk-appetite limit and the report to Enterprise risk in EP-ARC-04, EP-SEC-15 and EP-OPS-14.

### 1. EP-AI-08

I consent and can live with either formulation:
- (a) approve now, with the Product Teams line binding only once `pt-product-ontology` agrees and guidance until then;
- (b) approve the whole principle later.

My round-2 move to "later" was made only to join the others. Nothing in EP-AI-08 involves risk or compliance, so I stand aside on which formulation is chosen.

### 2. EP-OPS-10

I consent and can live with either formulation:
- (a) Shared Operations' interim sentence: the product's team signs off by recorded decision until the role is agreed;
- (b) Strategy & Governance's wording: the sign-off binds once its role is agreed.

Neither decides a role, so open question 16 stays parked.

Position change:
- `previous`: keep my legal-hold change ("unless a legal hold applies").
- `updated`: I drop it. The general clause in section 5 covers legal holds.
- `new_evidence`: Shared Operations' merged set adopts the general clause.
- `constraint_check`: legal holds still prevail, through the clause and through the Management domain map (holds reach everything Durion holds).

### 3. EP-ARC-04

I consent to Shared Operations' merged wording, together with its round-1 change to the Principle's last clause. The wording keeps hard constraints 1 to 3:
- an exception that leaves a risk stays within the board-approved appetite;
- it is reported to Enterprise risk as a risk entry (mgmt-068);
- security and privacy exceptions stay with Security policy & risk.

Shared Operations stood aside on whether a team's exceptions to its own boundary rules are also reported as risk entries. The merged wording reports every exception that leaves a risk. I accept that: it is a report, not an approval, so it adds no gate.

### 4. Changes proposed by one member

I consent to every row of Shared Operations' table.
- **EP-SEC-15:** I consent to the merge, which is Shared Operations' two sentences with my risk-appetite sentence added.
- **EP-OPS-14:** I keep the risk-appetite phrase.
- **EP-ARC-16:** I keep my wording. It is not blocking.
- **EP-OPS-11:**
  - `previous`: legal-hold part and data-loss report.
  - `updated`: data-loss report only. The general clause carries the legal hold.
  - `new_evidence`: the general clause is adopted.
  - `constraint_check`: unchanged.
- **EP-DOM-06:** I consent, subject to the records owner's agreement, as Finance notes.

### 5. Conditions on the approval

I consent to all three conditions: the general clause, the start date and transition rule with P1, and P2.

**My reading, to note in the approval.** The general clause makes legal obligations, legal holds and Business Support's security and privacy policies prevail over "these rules", the transition rule included. A dated transition plan therefore excuses a gap only in a principle, never in a legal obligation, a hold or a Business Support policy (`CLAUDE.md`, context-map design rules). I ask that this be added as one drafting sentence to the transition rule. If it is not added, I do not block, because the clause already carries the meaning.

### Finance's proposal

I consent to adding "and Durion's own accounting policies govern its books and financial statements" to the general clause. The clause is my own, and how accounting policy is set is Finance's matter. Finance would then drop its EP-DOM-08 change. I can live with that too, since the clause protects the same interest.

### Open after round 3

None. Nothing from this domain needs to go to the Founder agents.
