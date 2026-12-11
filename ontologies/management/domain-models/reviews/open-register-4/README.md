---
id: mgmt:domain-model/review/open-register-4
status: draft
owner: Management Team (Governance)
---

# Fourth open register: everything still unsettled, merged

This is the merge at the end of step 2 of the `settle-open-items` skill, run on 11 December 2026 under [`BRIEF.md`](BRIEF.md). It is the one list of every item still open after the third open register ([`../open-register-3/`](../open-register-3/README.md)) and its apply and confirmation rounds, sorted by kind: S settled, W work, T team consensus, P policy content, R role question, E evidence, and D duplicate after this merge. The policy, role and evidence items are listed in full. It is built from the four team registers: [Management](register-management.md), [Business Support](register-business-support.md), [Technical](register-technical.md) and [Product Team](register-product-team.md). Nothing here settles anything.

## How the merge was done

- 18 rows were found to repeat a row in another register and were changed to kind **D** in the register file, with a note starting "duplicate of <kept id>" and the former kind. The sources name no agent first in these cases, so the row kept is the Management row where one exists, and otherwise the row in the earlier register (Business Support, Technical, Product Team). Dropped rows and the row each repeats: bss4-002 (kept mgmt4-021), tech4-002 (kept mgmt4-021), tech4-006 (kept mgmt4-034), tech4-084 (kept mgmt4-075), tech4-007 (kept mgmt4-026), tech4-020 (kept mgmt4-009), bss4-066 (kept mgmt4-063), pt4-073 (kept mgmt4-063), pt4-071 (kept bss4-050), tech4-066 (kept bss4-075), pt4-079 (kept bss4-072), tech4-083 (kept bss4-068), pt4-097 (kept bss4-089), pt4-098 (kept bss4-093), tech4-095 (kept bss4-090), tech4-096 (kept bss4-039), tech4-049 (kept mgmt4-055) and pt4-095 (kept mgmt4-077).
- Where a dropped row held more than the kept one, the kept row does not carry the extra part, so it is named here: pt4-073 also names the other limit values (spending, outside buying, pricing, delegated signature) and the Product Team domain map's open question 1, which the kept mgmt4-063 does not; pt4-071 also names the signature routing specification that still says "within the limit"; tech4-049 also covers the Product Team's shipped-component inventory row, which is pt4-061; pt4-095 also covers recovering a paid bonus (P-58), beside mgmt4-077 (which names only pro rata pay) and mgmt4-078; tech4-096 also covers E-08, which bss4-039 does not name; tech4-066 (a T row with options) and bss4-075 (a P row) ask the same question, so the question may need a T round and a policy answer.
- Rows that look alike but are each team's own carry-through in its own files were not merged: the retests of competency questions (mgmt4-001, bss4-012, tech4-018, pt4-017), the TODO descriptions in the generated permission files (mgmt4-002, bss4-011, tech4-017, pt4-033), the update of each team's hand-kept domain-coupling diagram (bss4-013, tech4-039 and tech4-074, pt4-068, mgmt4-058), the checks run after an apply (bss4-001, tech4-010, pt4-008), the wording sweeps for "Governance" and "direction" (mgmt4-014 and mgmt4-015, bss4-017 and bss4-019, tech4-029 and tech4-030, pt4-018 and pt4-019), the sweeps of retired codes (mgmt4-017, bss4-021 and bss4-022, pt4-020 to pt4-022), and each team's own `consumes` entries and contracts for an event another team emits.
- Rows that overlap only in part were not merged and are listed here so that the next steps can take them together:
  - mgmt4-011 and pt4-023 (the contract and event `price-exception-decided`; pt4-023 adds the above-limit credit or refund request).
  - mgmt4-043, bss4-014 and tech4-023 (the screening and training requests of bss3-028 and the operation that carries them); bss4-014 also holds the bss3-025 row, beside pt4-041.
  - mgmt4-009 (kept) with tech4-044 (how an allocation the Management Team set reaches Bonus payout).
  - mgmt4-040, mgmt4-041, mgmt4-042, bss4-060, bss4-061, bss4-076 and pt4-082 (team risk reporting: second report, risk insight back, inputs against P-32's list, a new risk between quarters, the definition of a team risk, the cycle).
  - mgmt4-036 and bss4-017 (service agreement guarantee 9 and the sweep).
  - mgmt4-020 and bss4-003 (Business Support's Consensus facilitator, K-02); pt4-016 with bss4-003 (K-20).
  - mgmt4-069, mgmt4-070, pt4-075 and pt4-076 (when a matter is weighty or stalled, what a persistent deadlock is, what an escalation holds).
  - mgmt4-072, pt4-078 and bss4-046 (the Management Team's share of profit, the reserve, funding for products not yet profitable).
  - mgmt4-008, bss4-030 and tech4-035 (Data Management & Security's review of personal-data flags on Technical operations).
  - mgmt4-078, mgmt4-079, bss4-039 and tech4-096 (RAG notes waiting for a licence check; each of the first two names its own topics).
  - bss4-084 and pt4-091 (retention of raw research material, P-12 and P-52).
  - tech4-041, pt4-085 and tech4-089 (which Management subdomain or role receives a team's escalation).
  - bss4-029 and pt4-051 (the request event ids for pricing advice).
  - tech4-045, bss4-041 and pt4-036 (the help-ended event).
  - mgmt4-057 and pt4-067 (a context-map row that names no subdomain; each on its own team's map).
  - mgmt4-059 with tech4-025 and tech4-027 (deciding and drafting the Technical Team's proposals to Standards).
- Kinds were not changed except to D. The "Counts:" line at the foot of each register file is the compiler's own and was not edited, so it no longer matches; the counts below replace it.
- Owning agents are copied from each row; support agents named in a note (`research-librarian`, `context-map-cartographer`, the stewards) are not owners.

## Counts after de-duplication

Rows per kind per team (D rows are duplicates and are not items).

| Team register | S | W | T | P | R | E | Items (without D) | D | Rows |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Management Team | 16 | 18 | 26 | 12 | 3 | 5 | 80 | 0 | 80 |
| Business Support Team | 9 | 29 | 26 | 10 | 3 | 15 | 92 | 2 | 94 |
| Technical Team | 13 | 23 | 32 | 8 | 5 | 5 | 86 | 10 | 96 |
| Durion Product Team | 16 | 20 | 35 | 10 | 5 | 6 | 92 | 6 | 98 |
| **All teams** | **54** | **90** | **119** | **40** | **16** | **31** | **350** | 18 | 368 |

## Rows whose kind is in doubt

Kinds were checked against the brief's definitions; none was changed except to D. These are the rows where a different kind may fit better, or where a cited decision may not settle the row. For each, the reason.

### T rows that may be P (a figure, period, list or rule text)

- mgmt4-037: whether the team limit for outside buying binds the corporation's own purchases is the scope of a limit, so possibly P.
- mgmt4-038: whether the Corporate buyer's approval stays beside the capital decision is a rule of the approval route; possibly P.
- mgmt4-042: P-32's list of what a team reports against the capability's inputs; the list is policy content, so the choice between the two is possibly P.
- mgmt4-047, mgmt4-048: how the P-15 threshold (fewer than 5) applies is rule text, so possibly P.
- bss4-040: whether a first warning goes at once when the notice date is under 30 days is a rule on a period; the source gives no options; possibly P.
- bss4-050 (and its repeat pt4-071): how a contract's value is measured against the signature limit is a rule on a limit; possibly P.
- bss4-060: whether a new risk between quarters is reported at once is a rule beside P-32's cycle; possibly P.
- tech4-068: whether P-73's finding rule reaches a person declined at placement may be a rewording of a policy (option b), so possibly P.
- tech4-071: what follows when a member does not agree to a hand-over is a rule with no options; possibly P.
- tech4-072: who may ask for a readiness review, and when, is a rule with no options; possibly P (and R for who).
- tech4-062: what a catalog refresh does with stale permission entries is a rule, but it has options; the T kind may stand.
- pt4-038: what follows when a team resolves an issue itself after escalating gives no options; a rule text, so possibly P.
- pt4-044: whether the receiving team must agree before a product hand-over is a rule; possibly P.
- pt4-054: whether a renegotiated vendor contract is checked against the limits again is a rule on a limit; possibly P.
- pt4-060: what customer access means at environment setup is a definition with no options; possibly P.

### T rows that may be R (who holds the responsibility)

- mgmt4-036: who decides a disagreement in an agreement the Management Team is a party to; no options in the source; possibly R.
- mgmt4-049: asks whether complaint handling names the CEO and the CTO only or all C-level roles; a role question, though both options are recorded.
- tech4-072: who may ask for a readiness review (see above).
- pt4-037: whether a team's selection of a Technical Team member is a hiring decision is a T question, but the matter also touches who decides.

### T rows that may be E (they turn on law or facts not in the RAG)

- None found as written. tech4-064 (whether Business Support's privacy policy carries P-69's rule on personal data) rests on tech4-090, an E row, and may not be answerable until that is.

### T rows that mix kinds or are not a team question as written

- mgmt4-059: whether Standards approves three Technical Team proposals is a Management consensus with the CTO's agreement and the security and compliance checks, not one team's design choice.
- mgmt4-060: names no deciding agent (the method is a Technical Team proposal); a question about the validator, which is a Technical Team tool.
- mgmt4-040: asks for a code with no wording and no options; the wording is for the owning agent to propose.
- mgmt4-056, mgmt4-057, pt4-067: the sources name no subdomains or give no options, so the question cannot be put until the owner names them.
- bss4-064: no source names the shared-meaning terms; this is a gap, not a choice.
- bss4-062 and pt4-056 depend on other rows (stage change confirmation; the dollar cap) and may not be answerable first.
- pt4-070: names no agent and no operation; the question cannot be put until its raiser is found.
- pt4-068, tech4-074, mgmt4-058: ask which coupling pattern applies to new pairs; no source names a pattern; the editing after the choice is W (bss4-013).
- tech4-066: the same question as bss4-075 (P), now D.

### S rows whose cited decision may not settle them

- bss4-001, tech4-010, pt4-008: record that checks and generators were run on 11 December 2026; that is a result of work, not a decision (pt4-008 also lists items the agents' notes raised).
- bss4-003 and mgmt4-025: each bundles many decisions (K-01, K-02, K-05, K-08 to K-13, K-20, K-21 and others) under one row; some of the items inside may not be settled by the K number cited.
- bss4-005: cites P-05 (the outside-buying limit applies) and the agent's own note that it is met; the note is not a decision.
- bss4-006: cites no decision, only that the policies are meant to live with Legal and Data Management & Security.
- bss4-008: settles by keeping history on purpose (Management open question 12); the rows that still read "direction" may need the W sweep (bss4-019).
- bss4-009: K-29 settles the Business Support subdomain; the Product Team row is open (pt4-072).
- bss4-010: settles only the Management side; the Business Support part is the T row bss4-059.
- mgmt4-019: K-07 settles the role; which capability holds the operation is mgmt4-035.
- mgmt4-023: the decisions (E-03, E-04) are recorded but the survey table text still says no website is selected; the text is stale.
- mgmt4-027: settled only because mgmt3-062 makes the edge optional; it is not a decision to leave it out.
- mgmt4-030: the cited ids are the third register's decisions, and the note shows the edges were added; "added" is work done.
- mgmt4-032: settled by drawn rows; the event id is a W row.
- tech4-004: K-21 settles the two lists; whether a copy of a product's own application counts is open (bss4-075).
- tech4-008: settled by inference ("R-48 does not mention it"), not by a decision naming the stage.
- tech4-009: P-73 and P-74 settle it; the domain map still words it as open (tech4-032).
- tech4-011: settled by the files (no such operation, code defined), not by a decision.
- tech4-014: cites six decisions for six items; the research-partnership gaps are settled "except the rows below".
- tech4-012: P-07 settles the limit's application; the limit's content is a P row elsewhere.
- pt4-009: P-33's text starts the 4 hours at payment confirmation; whether that answers a question about detection or declaration is for the agent to confirm.
- pt4-010: settles the constitution by P-50 as draft policy; no file states it, by design.
- pt4-011: P-49 and pt3-035 settle the definitions and the warnings; the reserve and funding are P (pt4-078).
- pt4-016: K-20 settles which period governs; where the files state them is a T row (pt4-065).
- pt4-001: R-31 settles the role; the branch role variant is a separate W row (pt4-026).

### P rows that look settled or like T

- pt4-082: asks for the cycle of the team risk report as a P row, but bss4-060's note and the decision survey record P-32 (quarterly, within 15 working days of quarter end) as the cycle; the open part may be only to retire the code (W).
- mgmt4-064: how Compliance chooses the investigator is a method (a process choice), so possibly T.
- mgmt4-066: what follows a missed service performance review may be a T question on the route.
- bss4-067: which required results apply before signature to other contract types may be a T question for Legal.
- tech4-079, tech4-080: whether a legal hold overrides deletion or disposal may turn on law (E) rather than on policy content.
- tech4-082: where the line between a minor and a patch version falls is a design choice in the registry (T), not a figure.
- pt4-083: the rule for approving a customer contract may be a T or R question (which approval route and who).

### R rows that look like T

- bss4-078: whether a role still contributes to a calculation is a role edge in the graph (T).
- tech4-087, tech4-088, tech4-089: each asks for a role at a journey stage; the stage and edge change is T, the role is R.
- pt4-086, pt4-087: the source reads an existing placeholder or role; confirming it is a T or W step, not a new proposal.
- pt4-085: which Management role receives a team's escalation overlaps tech4-041, a T row on the receiving subdomain.

### E rows that look like T, P or W

- mgmt4-078, mgmt4-079, tech4-096 (bss4-039 is already W): adding a note after the licence check is work (W) once the licence is known; only the licence is evidence.
- mgmt4-080: the owner of the Positivity IP depends on decisions outside Durion; no research answers it, so it is a decision for The Board, not E.
- bss4-082: what "promptly" means for ending a leaver's access may be a period (P) once the law is known.
- bss4-085: the sources do not state what evidence is needed, so the row may not be E.
- bss4-090: the list of states and provinces is a fact for The Board, not research.
- tech4-090, tech4-093: whether product artifacts are masked, and whether public data is allowed in a sandbox, are design or policy choices (T or P); K-21 already allows public data, so tech4-093 may be settled.
- pt4-097, pt4-098 are repeats of bss4-089 and bss4-093 (now D).


## The items, by kind

Each list gives the row id, the item and the owning agents. D rows are not listed. The full wording, source, note and options are in each team register.

### T: a team can settle by consensus (119)

**Management Team (26)**

- mgmt4-035: Which Management capability holds the operation that records a referral to The Board and the board's answer (the Management Team's own unresolved matter, and K-07's referral for another team's matter) (mgmt-strategy-governance, mgmt-team-management; tech-team-management takes part).
- mgmt4-036: How E-2 applies to service agreement guarantee 9 (a disagreement escalates to "Governance") when the Management Team is itself a party (mgmt-strategy-governance; bss-service-management takes part).
- mgmt4-037: Whether the team limit for outside buying (P-31) binds the corporation's own purchases (mgmt-shared-operations; mgmt-strategy-governance).
- mgmt4-038: Whether the Corporate buyer's approval of an order remains beside the capital decision (mgmt-shared-operations).
- mgmt4-039: Whether a realignment reaches `check-realigned-agreement` as an event or the check is started by hand (mgmt-shared-operations).
- mgmt4-040: Which code applies to a second team risk report in the same quarter (mgmt-risk-compliance; mgmt-team-management).
- mgmt4-041: The event that carries risk insight back to teams (mgmt-risk-compliance).
- mgmt4-042: Team risk reporting: P-32's list of what is reported does not match the capability's inputs (work and budget) one to one (mgmt-team-management; mgmt-risk-compliance).
- mgmt4-043: `member-selection` is a binding entry with no tool design, so the screening and training requests of bss3-028 have no operation to sit in (mgmt-team-management; bss-people-enablement takes part).
- mgmt4-044: Whether the board-approved annual budget in P-39 is the one `operating-budget-planning` sets (mgmt-team-management; mgmt-finance-investor-relations).
- mgmt4-045: Which Employment & separation operation closes a withdrawn hire record (the output is written; no receiving operation is named) (mgmt-human-resources).
- mgmt4-046: The revision of a bonus record (pt3-049) has no operation of its own; it sits in the guarantees of the existing record operation (mgmt-human-resources).
- mgmt4-047: Whether the P-15 threshold (fewer than 5) also applies to engagement and exit-feedback aggregates (mgmt-human-resources; bss-data-management-security).
- mgmt4-048: P-15 against a Management Team of fewer than 5 members (its own people-risk reporting) (mgmt-human-resources; mgmt-strategy-governance).
- mgmt4-049: R-21 wording: "the CEO and the CTO" against the earlier "C-level executives" in complaint handling (mgmt-human-resources).
- mgmt4-050: Edge type for mgmt3-061 B (commitment matching and responsibility coverage review read commitment facts from member TMLU record keeping): confirm `requires` (mgmt-human-resources; mgmt-team-management).
- mgmt4-051: Optional Proposal: add `outbound-disclosure-compliance-check` at stage 6 of `capital-raise` (R2-4.17, mgmt3-052) (mgmt-finance-investor-relations; mgmt-risk-compliance).
- mgmt4-052: Input to `strategic-partnership-planning` from Technology research & experiments (mgmt-strategy-governance; tech-experimentation-innovation).
- mgmt4-053: Direction of the edge between `service-standards-alignment` and `service-agreement-management` (mgmt-strategy-governance; bss-service-management).
- mgmt4-054: `new-hire-intake` events to `mgmt:subdomain/membership-hiring`: no cross-domain contract names the Management receiver (mgmt-human-resources; mgmt-team-management).
- mgmt4-055: Row Workplace technology & support to Reusable frameworks & components (corporate adoption, R-28) (mgmt-shared-operations; tech-delivery-practices-tooling takes part).
- mgmt4-056: Three continuity-input rows of mgmt3-046: no source names the subdomains (mgmt-risk-compliance; mgmt-shared-operations; pt-product-development).
- mgmt4-057: Management context-map row (line 429) whose cell reads "the subdomain that asked (named in the message)" and cannot be drawn (context-map-cartographer; mgmt-strategy-governance).
- mgmt4-058: Management domain-coupling diagram (mgmt3-022): which coupling pattern the new pairs take (context-map-cartographer; mgmt-strategy-governance).
- mgmt4-059: Standards decision on the three Technical Team proposals (contract template, error scheme, graph types without the `props` conventions) (mgmt-shared-operations (Standards); bss-data-management-security, mgmt-risk-compliance, tech-architecture-standards, tech-knowledge-engineering take part).
- mgmt4-060: Whether `validate_graphs.py` counts a branch shown through stage `variants` alone (none named (the method is a Technical Team proposal); tech-knowledge-engineering).

**Business Support Team (26)**

- bss4-040: When a team states a supplier-contract notice date already closer than 30 days, does the first warning go at once? (warnings are 30 and 7 days before) (bss-procurement-advisory).
- bss4-041: Does the conflict coaching cross-domain contract need a "help has ended" event, as the consensus facilitation contracts have (bss3-042)? (bss-coaching-advice).
- bss4-042: How does coaching through the Management Team's own deadlocks differ from the Product Team case (for example the process history passed when the deadlock goes to the CEO or the CTO)? (bss-coaching-advice).
- bss4-043: Should the guidance text "Governance expects direct discussion; Business Support does not verify it" now say "the Management Team"? (bss-coaching-advice).
- bss4-044: Does the event `profit-participation-issued` also need a Technical Team contract; may one event name more than one cross-domain contract? (bss-financial-advisory).
- bss4-045: Where does the 12-month credit and refund history come from (needed by the credit and refund advice)? (bss-financial-advisory).
- bss4-046: Does `funding-and-phasing-options` apply to a plan set against a funding envelope with no budget yet? (bss-financial-advisory).
- bss4-047: Is the Management Team's own share of profit calculated in Profit participation calculation? (bss-financial-advisory).
- bss4-048: Retire or keep `bss.undecided.pricing-advice-for-proposed-product` (still in two `errors` lists of `pricing-advice.yaml`) (bss-financial-advisory).
- bss4-049: Which Compliance capability receives a reserved matter that a team refers (stage 6 of `bss:journey/compliant-path-design`)? (bss-legal).
- bss4-050: How does the purchases-only signature limit (K-17) fit Legal 1's single signature check and P-62, and how is a vendor or partner contract's value measured against it? (bss-legal).
- bss4-051: Wording of the error code `mgmt.declined.ip-registration-not-approved` in the IP cross-domain contract's error table (bss-legal).
- bss4-052: Should the two `parallel_with` edges from `marketing-compliance-guidance` become `requires` now the rows carry the inputs? (bss-marketing-analytics-enablement).
- bss4-053: Is there an operation that answers a request for an archived method, template or training offer? (bss-marketing-analytics-enablement).
- bss4-054: Does the privacy impact check result need an event to Recruiting partner sourcing? (bss-people-enablement).
- bss4-055: Should the `consumes` entries for `vendor-assessment-result-approved` cite `vendor-security-requirements` (read-only) or a new People Enablement to Security policy & risk contract? (bss-people-enablement).
- bss4-056: Which subdomain supplies a team's size, so a usage report can apply the small-group rule (fewer than 5, P-15)? (bss-service-management).
- bss4-057: Where is the Business Support-wide total of confidential-service use published? (bss-service-management).
- bss4-058: Park or decide: should Contract support report each deal request to Service usage & demand reporting, as a count only (usage-recording Proposal, R2-4.17, bss3-047)? (bss-service-management).
- bss4-059: When The Board answers because the Management Team could not agree, does the answer reach the team, and on which row? (bss-team-management).
- bss4-060: Is a new risk between quarters reported at once? (bss-team-management).
- bss4-061: How does risk insight come back to the team (`mgmt:capability/risk-insight-sharing`, no context-map row)? (bss-team-management).
- bss4-062: Stage 7 of `bss:journey/tmlu-commitment-dispute` (escalation): does the sender become the team's own Consensus facilitator? (steward-bss).
- bss4-063: Stage 2 of `bss:journey/anonymised-pattern-sharing` (the check for re-identification risk): where does it stand after P-16? (bss-coaching-advice).
- bss4-064: Which shared-meaning terms (`relates_to`) belong on the ten new contract nodes? (steward-bss).
- bss4-065: Rename stage 3 of `bss:journey/credit-refund-financial-effect` ("Assessment of the effect on revenue, P&L and participation"), since K-23 books a credit or refund as a cost? (bss-financial-advisory).

**Technical Team (32)**

- tech4-041: Which Management subdomain receives a matter escalated by a team, and does `mgmt:capability/escalated-deadlock-resolution` now stand for the Management Team's decision? (tech-team-management, tech-experimentation-innovation).
- tech4-042: Does Experimentation & Innovation decision 12 (Governance gives a new perspective and returns the matter) still stand for the research agenda, or does E-0 supersede it? (tech-experimentation-innovation).
- tech4-043: Does R-41, asked for the Product Team, apply to every team's TMLU record keeping? (tech-team-management).
- tech4-044: How is an allocation that the Management Team set (because the team could not agree) passed to Bonus payout? (tech-team-management).
- tech4-045: Does a Technical operation open or close a facilitation request, so help-ended has a precise step (bss3-042)? (tech-team-management).
- tech4-046: R-52: where does an unclear licence term go (Contract counsel only, or also Open-source licence advice), and which Technical subdomain sends the context-map row to Contract support? (tech-ai-agent-engineering, tech-experimentation-innovation).
- tech4-047: R-52 against the record that evaluation makes no licence judgement (guarantee 5, the declined row) (tech-ai-agent-engineering).
- tech4-048: R-28: adoption 'read, not reported' (Architecture & Standards 9) or recorded by the adopting team's role (tech-architecture-standards).
- tech4-050: R-49: the mode of `business-decision-traceability` when a person always writes the 'no business decision' reason (tech-architecture-standards).
- tech4-051: R-46 scope: does the 'off-boarding automation engineer contributes' change apply to the other stages it names (`certification-and-external-audit` stage 5; `architecture-decision-recording` stage 3)? (tech-ai-agent-engineering).
- tech4-052: Does MCP tool generation get its own cross-domain contract and event for generator faults beyond over-granting mappings (as agent tooling has)? (tech-ai-agent-engineering).
- tech4-053: Where does contract tooling's rule 'read event emitters from the operations files, never from the id prefix' (mgmt3-050) get written? (tech-delivery-practices-tooling, tech-ai-agent-engineering).
- tech4-054: Reword the event-id comment in `ontologies/_templates/tool-operations.yaml` (line 116), or wait for Standards on a neutral id format (tech-knowledge-engineering).
- tech4-055: R-45: does the stage 3 role change in `delivery-tooling-fault-response` need confirmation, as tech3-025's did? (tech-delivery-practices-tooling).
- tech4-056: API contract tooling has no operation or stage 3 `uses` edge for warning adopters of faulty contract tooling (R-45) (tech-delivery-practices-tooling).
- tech4-057: Edge from Agent action observability to Security operations & incident response (tech3-035) (tech-delivery-practices-tooling).
- tech4-058: How do check definitions reach Reliability & observability practices from Technical standards now that the code is retired and no row exists? (tech-architecture-standards, tech-delivery-practices-tooling).
- tech4-059: Does the late-notice two-way row (mgmt3-040) need a cross-domain contract when it carries facts and not events? (tech-delivery-practices-tooling).
- tech4-060: Route for mandatory change tooling (`tech.undecided.mandatory-change-tooling-route`) and the sending subdomain on Technical line 290 (C-16) (tech-delivery-practices-tooling).
- tech4-061: Observability tooling split (`tech.undecided.observability-tooling-split`): what Observability pattern adoption recommends while it is open (tech-delivery-practices-tooling).
- tech4-062: Stale permission entries: what happens to a catalog refresh with stale permission entries (`catalog-refresh-stale-input-handling-not-defined`, narrowed) (tech-ai-agent-engineering, tech-delivery-practices-tooling).
- tech4-063: Which Technical capability tells adopters of a proposed registry version (pt3-043.9)? (tech-knowledge-engineering).
- tech4-064: Does Business Support's privacy policy also carry the P-69 rule on personal data in product artifacts? (tech-knowledge-engineering).
- tech4-065: Guide 8 steps 20 and 21 and the front-matter table still name a person as `human:<id>` (R2-4.3) (tech-knowledge-engineering).
- tech4-067: Where is the sandbox monthly spending cap set: the team budget or the team's consensus? (tech-experimentation-innovation).
- tech4-068: Does the new-readiness-finding part of P-73 ever apply to a person declined at placement (not yet a member)? (tech-talent-development).
- tech4-069: Which Management operation consumes the new member-transfer event for a move to the Management Team (tech-talent-development).
- tech4-070: Hand-over of a Technical member to a Product Team's Membership & hiring (`member-transfer-handover`): is there a context-map row? (tech-talent-development).
- tech4-071: What the Technical Team does when a member does not agree with a hand-over or declines the move (`member-does-not-agree-to-hand-over`, narrowed) (tech-talent-development).
- tech4-072: Who may ask for a readiness review and when (`readiness-review-conduct-not-defined`, narrowed) (tech-talent-development).
- tech4-073: Migration method route (`migration-method-route-not-agreed`, narrowed): how the method reaches the teams, where the replacement vendor comes from, how it is matched with tooling (tech-experimentation-innovation, tech-architecture-standards, tech-delivery-practices-tooling).
- tech4-074: Domain-coupling diagrams: pattern for the pairs the new Technical rows add (tech3-019) (context-map-cartographer).

**Durion Product Team (35)**

- pt4-037: Does a team's selection of a Technical Team member count as a hiring decision (so the Management decision is only input)? (pt-management).
- pt4-038: What follows when a team resolves an issue itself after escalating (`pt.withdrawn.escalated-issue-resolved-in-team`) (pt-management).
- pt4-039: Which capability or operation in Responsibilities & TMLUs makes the break-glass request (R-32, mgmt3-041) (pt-management).
- pt4-040: Where the break-glass row starts: Responsibilities & TMLUs or Product succession & continuity (R2-4.18) (pt-management; pt-product-evolution).
- pt4-041: Which Membership & hiring operation reads the recruiting-partner hand-back (bss3-025) (pt-management).
- pt4-042: Subscriptions at a retirement: do the off-boarding row and the widened subscription-change row already carry each subscription's end (R3-W5)? (pt-product-evolution).
- pt4-043: The end of billing to the Management Team at a retirement has no row (pt-product-evolution).
- pt4-044: Must the receiving team agree before a product hand-over? (pt-product-evolution).
- pt4-045: Typed edge `product-retirement-execution` triggers `mgmt:capability/product-succession-and-retirement` (pt-product-evolution; mgmt-strategy-governance).
- pt4-046: The `triggers` edge from Opportunity management to Service request intake (pt-go-to-market; bss-service-management).
- pt4-047: Does P-51's launch readiness list become a policy entry (it is now written into contract guarantees)? (pt-go-to-market).
- pt4-048: Do `record-subscription-end` and related files cite P-34, P-35 and P-36 (90-day end, 60 days' notice, refunds)? (pt-go-to-market; mgmt-finance-investor-relations; pt-customer-experience).
- pt4-049: Does a Product Team Finance file state P-37's 90-day window for late supplier invoices at a wind-down? (pt-finance; mgmt-finance-investor-relations).
- pt4-050: Where the effect of a pricing option is computed (pt3-027): its own query in `revenue-expectation-forecasting` or inside the advice request event (pt-go-to-market; bss-financial-advisory).
- pt4-051: Request operation and event id for pricing advice (`pt:event/price-setting/pricing-advice-requested`) and for new product proposals (pt-go-to-market; pt-product-evolution; bss-financial-advisory).
- pt4-052: Does Finance send the request to Business Support's budget-and-limit guidance (bss3-034)? (pt-finance; bss-financial-advisory).
- pt4-053: Code for a vendor renewal beyond the coordinator's authority (Proposal in `team-vendor-management.yaml`) (pt-finance).
- pt4-054: Is a renegotiated vendor contract checked against the limits again, as a new contract? (pt-finance; bss-legal).
- pt4-055: Does R-10 (who may read a product's P&L view) change `pt.undecided.p-l-reading-handover-not-agreed` in `product-p-l-review`? (pt-finance; bss-financial-advisory).
- pt4-056: Does `pt.undecided.credit-or-refund-against-pricing-limit` retire once the dollar cap is set at the first operating budget? (pt-customer-experience; pt-finance).
- pt4-057: Stage 4 gap of `service-credit-or-refund`: what happens above the limit (pt-customer-experience).
- pt4-058: Which Product Team capability holds P-33's 4-hour rule for a stopped service (pt-product-development).
- pt4-059: Which capability states P-53's disposal method, including deletion from backups (and the stage 5 gap of `customer-environment-closure`) (pt-product-development; pt-product-evolution).
- pt4-060: `pt.undecided.customer-access-on-environment-setup`: what customer access means at environment setup (pt-product-development).
- pt4-061: Is an adoption record (R-28) or a shipped-component record carried by a Product Team row, and to which Technical subdomain? (pt-product-development; tech-delivery-practices-tooling).
- pt4-062: Code 82 `support-patterns-to-catalog-handover-not-agreed`: narrow the code, or widen row 134 (pt-product-ontology; pt-customer-experience).
- pt4-063: Does `approved-knowledge-publishing` keep a separate case in `pt.undecided.publication-outside-the-team`? (pt-product-ontology).
- pt4-064: Row for recording a new prefix in the shared model registry (pt-product-ontology; tech-knowledge-engineering).
- pt4-065: Which Product Team files state the P-52 and P-12 retention periods (usability testing and product research repository; the restricted research store) (pt-product-ontology; pt-product-development; pt-customer-experience).
- pt4-066: Row for signed sale or spin-off contracts and IP assignment from Product portfolio management to Product succession & continuity (pt-product-evolution; mgmt-strategy-governance).
- pt4-067: Product Team context-map line 361 ('the subdomain that asked, named in the message') cannot be drawn by the generator (context-map-cartographer).
- pt4-068: Domain-coupling diagram for the Product Team: couplings new rows would add (Product Evolution to Customer Experience, Product Evolution and Go-to-Market, Product Ontology and Product Development) (context-map-cartographer).
- pt4-069: Which Product Roadmap & improvement operation consumes `compliant-alternatives-given` (pt-product-evolution; bss-legal).
- pt4-070: Which Product Team operation sends a request for a standard, a revision or a retirement (tech3-032) (none named (Product Team file); tech-architecture-standards).
- pt4-072: Product Team query row for profit participation (K-29) (pt-finance; bss-financial-advisory).

### P: policy content (The Board sets it) (40)

**Management Team (12)**

- mgmt4-061: P-24: the delegated limit for settling claims and penalties, and the figure for a "material" matter (mgmt-risk-compliance).
- mgmt4-062: P-22: which six risk-appetite categories (mgmt-risk-compliance).
- mgmt4-063: P-31: the upper dollar cap on delegated limits (K-18: the Management Team sets it) (mgmt-strategy-governance).
- mgmt4-064: How Compliance chooses the outside investigator (P-21 sets the tests, not the method) (mgmt-risk-compliance).
- mgmt4-065: How long a device may stay "still pending" (mgmt-shared-operations).
- mgmt4-066: What follows a missed service performance review (mgmt-shared-operations).
- mgmt4-067: `team-spending-decisions`: which items need no collective decision (P-39 does not answer it) (mgmt-team-management).
- mgmt4-068: How a leaver's pro rata bonus part is counted (K-15) (mgmt-human-resources).
- mgmt4-069: How long a matter may stall before the team is told (mgmt-strategy-governance).
- mgmt4-070: Which matters count as weighty enough (domain map open question 1) (mgmt-strategy-governance).
- mgmt4-071: Whether there are pay adjustment bands for employees in high-wage areas of the US (mgmt-human-resources).
- mgmt4-072: How the Management Team's share of corporate profits is set (mgmt-finance-investor-relations).

**Business Support Team (10)**

- bss4-067: Which required results apply to a customer, partner and other contract type before signature (Signature routing open question 9) (bss-legal).
- bss4-068: What a research agreement must settle (ownership of results, IP, data sharing) (bss-legal).
- bss4-069: How each element of the supplier-quote comparison (P-08) is shown (one-off and recurring costs apart; taxes and fees); the comparison template (bss-procurement-advisory).
- bss4-070: What counts as "used across teams" (bss3-054 value 3), for the limit when a Product Team buys its own AI model provider account (bss-procurement-advisory).
- bss4-071: What "one month's fees" means for a yearly plan (credit and refund limit, P-31) (bss-financial-advisory).
- bss4-072: How long an unaccepted customer environment is kept (pt3-047) (bss-data-management-security).
- bss4-073: Payment card data on the billing row (pt3-048 note): rule text in the privacy or security policy (bss-data-management-security).
- bss4-074: The Business Support TMLU record's own retention period (`bss.undecided.own-tmlu-record-retention-period`) (bss-data-management-security).
- bss4-075: Whether a copy of a product's own application counts as one of Durion's own non-personal artifacts in a Technical sandbox (K-21, P-78) (bss-data-management-security).
- bss4-076: What a team risk is (definition used in risk reporting) (bss-team-management).

**Technical Team (8)**

- tech4-075: P-76: the monthly spending cap for unattended sandbox upkeep (tech-experimentation-innovation).
- tech4-076: P-71: which record kinds beyond write-ups and agent logs the retired-sandbox rule covers (tech-experimentation-innovation).
- tech4-077: P-75: how '20% of planned research capacity' is measured (tech-experimentation-innovation).
- tech4-078: P-84: which three of the six ambiguity kinds must always be found in a seeded case (tech-ai-agent-engineering).
- tech4-079: P-72: do the 12 months run from collection or from the review, and does a legal hold stop deletion of raw feedback (tech-talent-development).
- tech4-080: P-74: does a legal hold override disposal of a decline record (tech-talent-development).
- tech4-081: P-81: when the 4 weeks start, and who counts as an experienced mentor or a person in development (tech-talent-development).
- tech4-082: Registry versioning convention: where the line between a minor and a patch version falls (tech-knowledge-engineering).

**Durion Product Team (10)**

- pt4-074: Definition of 'one month's fees' for the credit or refund limit (current monthly fee or an average) (pt-customer-experience).
- pt4-075: Criteria for a persistent deadlock (pt-management).
- pt4-076: What an escalation holds (`pt.undecided.escalation-content`) (pt-management).
- pt4-077: Figures and criteria for incubation and failure of a new product (envelope, time box, milestones, number of periods) (P-56) (pt-product-evolution; pt-finance).
- pt4-078: Reserve share and funding for products not yet profitable in the profit definitions (pt-finance).
- pt4-080: Contents of the hand-back from cover (Proposed list only) (pt-product-evolution).
- pt4-081: What support measures and how (code 87, P-68) (pt-customer-experience).
- pt4-082: Cycle of the team risk report (`pt.undecided.team-risk-reporting-cycle-not-defined`, still on `propose-team-risk-report`) (pt-management).
- pt4-083: Rule for approval of a customer contract within Sales & customer contracts (pt-go-to-market).
- pt4-084: Who may use research material beyond the agreed safeguards, and 'only where agreed' for non-customers (P-57) (pt-customer-experience).

### R: role questions (16)

**Management Team (3)**

- mgmt4-073: Who judges that "Accounting may be implicated" when a legal hold on finance records is placed (R-27, K-11) (mgmt-finance-investor-relations).
- mgmt4-074: Who decides an outcome or receives a complaint when every holder of the role is named in it (R-21 and R-25 name no fallback) (mgmt-human-resources).
- mgmt4-075: Which Management role receives a Technical Team member's transfer hand-over (K-26) (mgmt-team-management).

**Business Support Team (3)**

- bss4-077: Who sets the review date of a method, template or training offer (P-03 gives the rule, not who applies it) (bss-marketing-analytics-enablement).
- bss4-078: Whether the Service credit financial advisor still contributes to profit participation calculation after P-20 (bss-financial-advisory).
- bss4-079: Which role asks for break-glass access from a Business Support or Responsibilities & TMLUs capability (mgmt3-041) (bss-team-management).

**Technical Team (5)**

- tech4-085: Deciding role for selecting a method for tooling (`method-tooling-selection-not-defined`); P-77 sets only the number (tech-ai-agent-engineering).
- tech4-086: R-26: which role receives a model-provider notice at the Product Team contact (tech-ai-agent-engineering).
- tech4-087: `release-and-roll-back-practice`: the Pipeline tooling engineer accepts a practice while the role map lists the Reliability practice engineer as contributor (tech-delivery-practices-tooling).
- tech4-088: Whether `tech:role/technology-researcher` is added to stage 3 of `tech:journey/research-partnership`, and which Management role agrees to a research partnership (tech-experimentation-innovation).
- tech4-089: Role for stage 3 of `unresolved-issue-escalation` ('Decision by the Management Team'; gap narrowed to R-20) (tech-team-management).

**Durion Product Team (5)**

- pt4-085: Which Management role receives a team's escalation (pt-management; mgmt-strategy-governance).
- pt4-086: Who in the cover hands the product back (pt-product-evolution).
- pt4-087: Which Product Team role is 'each team's budget steward' (R-09) (pt-finance).
- pt4-088: Which Product Team role makes the break-glass request ('the team's responsibilities role', R-32) (pt-management).
- pt4-089: Who approves at the steward-approval stage of `existing-product-ontology-build` (pt-product-ontology).

### E: evidence needed (31)

**Management Team (5)**

- mgmt4-076: Which US state's unclaimed-property law applies to suspense money (P-34 to P-38) (mgmt-finance-investor-relations; research-librarian).
- mgmt4-077: State and provincial law behind P-43 retention, P-45 device recovery, P-59 overtime and P-58 pro rata pay (mgmt-human-resources; research-librarian).
- mgmt4-078: Add the research notes behind P-43 and P-47 (and the bonus recovery, disposal and hiring-record notes of E-05) to the RAG (mgmt-human-resources; research-librarian).
- mgmt4-079: Add the research notes on outside-investigator standards, blocked parties, trade compliance and the other E-07 topics (mgmt-risk-compliance; research-librarian).
- mgmt4-080: Who owns the Positivity IP: Durion outright, a licence or a consortium (none named in the sources).

**Business Support Team (15)**

- bss4-080: Whether a stripped coaching pattern is still personal information (P-16) (bss-coaching-advice).
- bss4-081: Facts about a member's commitments Team Management may record (P-09) (bss-team-management).
- bss4-082: What "promptly" means for ending a leaver's access (P-10) (bss-data-management-security).
- bss4-083: Checks on record before a team signs its own vendor contract, and legal obligations the register lists (P-11) (bss-legal).
- bss4-084: Keeping raw material from product research sessions (P-12): any legal limit (bss-data-management-security).
- bss4-085: How the Business Support TMLU record keeper and consensus steward are held (R-12), marked "needs evidence" (bss-team-management).
- bss4-086: Does any US federal or state rule require separate keeping, or set a retention length, for employment eligibility and background-check records (bss3-081) (bss-data-management-security).
- bss4-087: What de-identification legally requires (bss3-082) (bss-data-management-security).
- bss4-088: Which US state's securities rules apply to a financing offering (bss3-083) (bss-legal).
- bss4-089: US states and Canadian provinces whose law allows identifiable customer data in analytics data preparation (bss3-084) (bss-marketing-analytics-enablement).
- bss4-090: Other US states and Canadian provinces where people and customers are located (bss3-085, E-01) (bss-data-management-security).
- bss4-091: Who tells individuals when a business customer's contract covers their data (bss3-086) (bss-data-management-security).
- bss4-092: Which US states and Canadian provinces require a named record of who completed legally required training, and named attendance as evidence (bss3-087) (bss-legal).
- bss4-093: Advertising and marketing-consent rules that apply to Durion's marketing (bss3-088) (bss-marketing-analytics-enablement).
- bss4-094: Legal limits on how long records of candidates not hired may or must be kept (P-18, bss3-089) (bss-people-enablement).

**Technical Team (5)**

- tech4-090: P-69: personal data held in product artifacts handed to a Technical sandbox or reverse-engineering (mask before hand-over or not) (tech-knowledge-engineering).
- tech4-091: P-71 and the sandbox retention period: how long sandbox records may be kept (tech-experimentation-innovation).
- tech4-092: P-72 and P-74: retention of member feedback and declined-placement records (tech-talent-development).
- tech4-093: P-78: data allowed in a sandbox (customer or personal data barred; public data allowed) (tech-experimentation-innovation).
- tech4-094: P-79: evidence for the six rules of the permission-mapping standard (tech-ai-agent-engineering).

**Durion Product Team (6)**

- pt4-090: Law on selection criteria for a hiring and transfer procedure (P-48) (pt-management).
- pt4-091: Law on retention of research recordings and notes (P-52), and the accessibility and participant-protection law for usability sessions and training content (pt-customer-experience).
- pt4-092: Law on disposing of product and customer records, and proving it (P-53, pt3-088) (pt-product-evolution; bss-data-management-security).
- pt4-093: Law on safeguards for discovery research with customers and non-customers (P-57) (pt-customer-experience).
- pt4-094: Consent and incentive law for research with practitioners (P-60, pt3-092) (pt-product-ontology).
- pt4-096: Law on assigning inventions to Durion (P-65, pt3-069): when an assignment must be recorded before sharing (pt-product-evolution).

### W: work with no decision needed (90)

**Management Team (18)**

- mgmt4-001: Retest the Management competency questions that cite retired or narrowed codes (mgmt-risk-compliance, mgmt-shared-operations, mgmt-team-management, mgmt-finance-investor-relations, mgmt-strategy-governance).
- mgmt4-002: Write the TODO descriptions in `tools/permissions.yaml` and `tools/access-capabilities.yaml` and mark them `described: true`; run `generate_tools.py` first for the new permission `due-diligence-support/hand-over-counterparty-financial-findings` and the new operations (`record-device-asset-status`, `check-realigned-agreement`, team risk reporting) (every mgmt- domain agent (each its own rows)).
- mgmt4-003: Tool check warns on events that no tool design consumes (368 warnings across all teams after the third apply) (mgmt- domain agents for Management events; other teams' agents for theirs).
- mgmt4-004: No operation yet sends the 30- and 60-day reminders (P-34) or the 60-day wind-down notice (P-35) (mgmt-finance-investor-relations).
- mgmt4-005: No operation yet returns or escheats suspense money after 12 months (P-38) (mgmt-finance-investor-relations).
- mgmt4-006: The Disputes & claims row's contract is still unwritten (mgmt-finance-investor-relations).
- mgmt4-007: Row 167 has no contract and no events (mgmt-finance-investor-relations).
- mgmt4-008: Personal-data flags on the changed finance operations are unreviewed (mgmt-finance-investor-relations; bss-data-management-security reviews).
- mgmt4-009: The Technical Team's contract for A10 / tech3-040 is not written, so `bonus-payout.yaml` has no event for those rows (mgmt-human-resources; tech-team-management writes the contract).
- mgmt4-010: The event id of `record-device-not-returned-decision` (output in `offboarding.yaml`) is proposed in a note only (mgmt-human-resources).
- mgmt4-011: Contract and event for the Product Team's price-exception answer (`price-exception-decided`, emitted by `above-limit-price-decision.yaml`) (mgmt-strategy-governance; pt-customer-experience).
- mgmt4-012: Add the third open register to the front-matter `sources` of the files changed for P-22 (mgmt-risk-compliance).
- mgmt4-013: Check the steward's wording of distributable profit in the profit participation policy (point 4: revenue after sales taxes, minus credits and refunds as costs, minus direct costs) (mgmt-finance-investor-relations).
- mgmt4-014: C-32 still reads "direction" for a hiring decision where K-03 says "input" (mgmt-strategy-governance).
- mgmt4-015: Sweep the wording that names the board or Governance as where a dispute ends: Management context-map row 271 (Board of directors & advisors to Governance), specifications that say "Governance" where the Management Team decides, and the research agenda (mgmt-strategy-governance; context-map-cartographer for the row).
- mgmt4-016: Management domain map open questions 7 and 11 still list as open the role questions The Board answered (resignation, complaint intake, exception and AI-agent contacts, legal hold, adoption records, who instructs financing counsel) (mgmt-strategy-governance (domain map); knowledge-steward).
- mgmt4-017: Retire the error codes held back because another file still cites them, and reword the citations of `emergency-binding-decision-scope` (mgmt-strategy-governance; the steward of each citing team).
- mgmt4-018: Contracts for the mgmt3-041 break-glass rows in the Business Support, Technical and Product Team maps (mgmt-shared-operations; bss-team-management, tech-team-management, pt-management).

**Business Support Team (29)**

- bss4-011: Write the generated descriptions still TODO in the Business Support tool files (about 50 lines in permissions.yaml and 54 in access-capabilities.yaml carry TODO) and mark them `described: true` (bss3-008) (bss-coaching-advice; bss-data-management-security; bss-financial-advisory; bss-marketing-analytics-enablement; bss-people-enablement; bss-service-management).
- bss4-012: Retest the Business Support competency questions flagged for retest (they cite retired codes or removed operations, "mediation" or "direction"; lines 290 and 299; the capacity-shortfall questions `bss-capacity-shortfall-01` to `-05`, lines 1184 to 1236, which cite "stage 4"; the questions citing `bss.undecided.privacy-check-before-pattern-sharing`) (bss3-009) (bss-coaching-advice; bss-data-management-security; bss-financial-advisory; bss-marketing-analytics-enablement; bss-people-enablement; bss-service-management).
- bss4-013: Update the Business Support domain-coupling diagram (bss3-010) (context-map-cartographer).
- bss4-014: Write the cross-domain contracts and event ids for the bss3-028 rows (Membership & hiring in the Technical, Management and Business Support teams to Candidate screening support and to People-practice training & materials) and the bss3-025 row (Recruiting partner sourcing to Membership & hiring); name the events for the two request operations `request-screening` and `request-training` (bss-people-enablement; bss-team-management).
- bss4-015: Add the `consumes` entries for the three usage-report contracts (Product Team, Technical Team, Management Team) on the receiving sides (bss-service-management).
- bss4-016: Bring the own-hiring escalation contracts to the rows now drawn two-way and to K-03 wording (the outcome is "input to the team", the matter goes back to the team); write the contract for escalating non-hiring matters and the decision back (bss-team-management).
- bss4-017: Sweep wording that still names Governance or the board as where a dispute ends: the service-agreement contract guarantee 9, the service catalog rule (Service Management 6), the research agenda and specifications that still say "Governance" where the Management Team decides (bss-service-management).
- bss4-018: Reword the graph edge `bss:capability/tmlu-negotiation` to Consensus facilitation & escalation support, whose `role` still reads "for mediation" (bss-team-management).
- bss4-019: C-32 still reads "direction" for a hiring decision where K-03 says "input" (steward-bss).
- bss4-020: `budget-and-limit-guidance` and `bss:journey/over-limit-purchase-advice` still say no route above a limit is recorded (code `bss.undecided.purchase-above-outside-buying-limit`; stage 3 gap "route needs confirmation") (bss-procurement-advisory).
- bss4-021: Retire `bss.undecided.p-l-view-readers` once the Product Team's `contracts/product-p-l-review.md` (lines 41 and 99) no longer cites it (steward-bss).
- bss4-022: Retire `bss.undecided.vendor-check-required` once its citers drop it (`renewal-and-exit-advice.yaml` line 94, `external-training-programme-sourcing.yaml` line 159 and the two matching contracts) (bss-procurement-advisory; bss-people-enablement).
- bss4-023: Add Document nodes for the contracts `people-practice-materials-feedback` and `training-provider-review` (steward-bss).
- bss4-024: Add `documented_by` edges from the receiving subdomains to the ten new contracts (Product, Technical and Management subdomains, and `pt:subdomain/purchasing-outside-services`) (steward-bss).
- bss4-025: Check the ten new Business Support contracts against the context-map rows (context-map-cartographer).
- bss4-026: Add the `consumes` entries other agents' tool designs wait for, in the vendor check: `vendor-assessment-result-approved` in `vendor-security-requirements-guidance.yaml`, the recruiting-partner designs and `outside-service-contracting.yaml` (bss-data-management-security; bss-people-enablement; bss-procurement-advisory).
- bss4-027: Add the `consumes` entries other agents' tool designs wait for, in hiring and escalation: the hire-outcome and case-notice events in `hiring-under-corporate-procedures.yaml`; `facilitation-requested` in `tmlu-commitment-negotiation-support.yaml`; the "hiring given up" reason in `candidate-screening-support-to-membership-hiring-screened-candidates.md`; the `request-screening` and `request-training` consumers; the board's-answer entry; the TMLU procedures entry in `record-negotiation-opened`; delete the sentence in `member-selection.yaml` line 149 (bss-team-management; bss-people-enablement).
- bss4-028: Add the `consumes` entries in the security and pricing designs: `security-relevant-finding-referred` in `vulnerability-tracking.yaml`; `proposed-product-pricing-advice-requested` in `pricing-advice.yaml`; the Related capabilities rows of `vendor-security-requirements.md` and `data-protection-impact-checks.md`; the P&L and budget-and-limit rows (bss-data-management-security; bss-financial-advisory).
- bss4-029: Name the inbound request and evidence event ids on the vendor-check contract, and the Product Team's request event ids for pricing advice and profit participation (pt-finance; pt-product-evolution).
- bss4-030: Complete the Data Management & Security review of every Technical operation's AI-agent and personal-data flag (tech3-020 was a first pass by text only) (bss-data-management-security).
- bss4-031: Add the `consumes` for tech3-039 once the cross-domain contract from `tech-ai-agent-engineering` exists (bss-data-management-security).
- bss4-032: Write pt3-039's decided rule (a privacy check before customer personal data goes to a buyer outside Durion; records under a hold do not leave until the hold is dealt with) into Product handover (pt-product-evolution).
- bss4-033: Write scenarios for guarantees 13 and 14 of `vendor-security-requirements`, 11 of `vulnerability-tracking` and 11 of `security-incident-response` (marked Proposed shape) (bss-data-management-security).
- bss4-034: Write the `consumes` for the Technical contract on research agreements, and the event for the research agreement, once the Technical contract exists (bss-legal).
- bss4-035: Add an operation that moves a retired method, template or training offer to the archive 90 days after retirement (bss-marketing-analytics-enablement).
- bss4-036: Add an operation that deletes feedback on people-practice materials after 2 years (bss-people-enablement).
- bss4-037: Reword the Business Support domain map's scope decision on screening, which names only Product Teams, to match bss3-028 (every team asks for screening and training) (bss-people-enablement).
- bss4-038: Split the Business Support context-map row at line 276 "Security operations & incident response (with Privacy & data protection)" into one row per subdomain so the generator can draw it (context-map-cartographer).
- bss4-039: Licence check of the sources for the research notes E-05 to E-07 (pay, records, privacy, marketing consent, sanctions, IP, securities), then add each note with the `add-rag-source` skill (research-librarian).

**Technical Team (23)**

- tech4-017: Write descriptions for the Technical permission and access-capability entries still marked TODO (20 warnings from validate_tools.py) (tech-delivery-practices-tooling, tech-ai-agent-engineering, tech-architecture-standards, tech-talent-development, tech-team-management, tech-knowledge-engineering, tech-experimentation-innovation).
- tech4-018: Retest the Technical competency questions flagged for retest (120 'Retest flag' lines in `competency-questions.md`: retired sandbox, board and other retired codes) (all seven tech- agents).
- tech4-019: Contracts and event ids for the two Q-084 rows (Technology research & experiments with Strategy, and with Contract support) (tech-experimentation-innovation).
- tech4-021: Cross-domain contract for any escalated matter and the Management Team's decision back (replaces the removed 'matter sent to the board' and 'the board's answer' contracts) (tech-team-management).
- tech4-022: Contracts for the termination-case notice and the original's hand-over (TMLU) (tech-team-management).
- tech4-023: Technical operation or contract carrying `request-screening` and `request-training` to People Enablement (bss3-028) (tech-team-management).
- tech4-024: A Technical operation to request break-glass emergency access (R-32), in `responsibility-allocation` or `responsibility-cover-planning` (tech-team-management).
- tech4-025: Draft the three proposals of mgmt3-063 (contract template, error scheme, the 11 node and 11 edge types) as separate Standards proposals (tech-architecture-standards, tech-knowledge-engineering).
- tech4-026: Draft and submit the permission-mapping standard (P-79: six rules) (tech-ai-agent-engineering, tech-architecture-standards).
- tech4-027: Submit to Standards the Technical Team proposals: guide 8 step 2 wording (name a steward as a role id), registry statuses, versioning convention (R2-4.4, R2-4.9, pt3-043.10 and .11) (tech-knowledge-engineering, tech-architecture-standards).
- tech4-028: Add an operation for revising or withdrawing a pattern on notice in Pattern catalog curation (its contract guarantee 9) (tech-architecture-standards).
- tech4-029: Sweep Technical wording that still names Governance or the board as where a dispute ends (research agenda setting entry and contract, escalation specifications, contract open question 7, the journey note) (tech-experimentation-innovation, tech-team-management).
- tech4-030: Align C-32 wording ('direction') with K-03 ('input') on hiring decisions in Technical files (tech-team-management).
- tech4-031: Late-notice wording in `team-work-planning` and `team-risk-reporting` after mgmt3-040 B (tech-team-management).
- tech4-032: Fix stale wording in the Technical domain map: decline-limit and decline-record bullets (settled by P-73, P-74) and the 'who organizes the walks' sentence (Business Support's kaizen capability) (tech-talent-development, tech-team-management).
- tech4-033: Scenario for sandbox data after K-21 (public data and non-personal artifacts allowed; customer or personal data declined) (tech-experimentation-innovation).
- tech4-034: Scenario for P-83: a loss is listed as a gap and nothing is blocked (tech-experimentation-innovation, tech-knowledge-engineering).
- tech4-035: Review of the personal-data flags on Technical operations (including the new event and the new Membership & hiring output) (tech-talent-development, bss-data-management-security).
- tech4-036: Design the operations that write the unnamed feedback summary, delete raw feedback (P-72) and dispose of a decline record (P-74) (tech-talent-development).
- tech4-037: Remove duplicate edges (`member-exchange`, R-28, R-54 role edges) if another team's steward also added them (tech-team-management, tech-talent-development).
- tech4-038: Journey `hands_to` wording in `delivery-tooling-fault-response` (Security incident response versus Security operations & incident response for vulnerability tracking) (tech-delivery-practices-tooling).
- tech4-039: Update the hand-kept domain-coupling diagrams for the Technical rows added in the second and third registers (tech3-019), once a pattern is chosen (context-map-cartographer).
- tech4-040: Contract for the Q-085 security-relevant finding row and the late-notice two-way row (mgmt3-040) (tech-delivery-practices-tooling).

**Durion Product Team (20)**

- pt4-017: Retest the Product Team competency questions that cite retired codes (for example `pt-envsetup-03`, the emergency referral journey map) (pt-customer-experience; pt-go-to-market; pt-management; pt-product-evolution; pt-product-ontology).
- pt4-018: Reword 'mediation' and 'direction' in the Product Team's older review notes and competency questions, and the retired board contract text (pt-management; knowledge-steward).
- pt4-019: Reword Product Team graph descriptions that still say 'mediation' or 'direction' (knowledge-steward).
- pt4-020: Retire `pt.undecided.roadmap-outcome-handover-not-agreed` (code 56) and `pt.undecided.launch-handover-not-agreed` (pt-customer-experience; pt-go-to-market; pt-product-evolution).
- pt4-021: Retire the Product Team codes cited only by Technical files: `capacity-cost-tracking-source-undefined`, `shipped-component-inventory-handover-not-agreed`, `rule-review-outcome-record-not-defined`, `rule-review-selection-not-defined` (tech-delivery-practices-tooling; tech-knowledge-engineering; pt-product-development; pt-product-ontology).
- pt4-022: Retire `pt.undecided.off-boarding-after-non-payment` (the stopped-service contract and tool design still cite it) (pt-customer-experience).
- pt4-023: Write the event entries and the contract for `price-exception-decided` and the above-limit credit or refund request (pt-customer-experience; mgmt-strategy-governance).
- pt4-024: Write the Q-140 fallback event carrying aggregated, anonymised feedback evidence for an improvement review (pt-customer-experience; pt-product-evolution).
- pt4-025: Replace 'New code needed' in the `operating-budget-planning` contract with `pt.not-ready.above-limit-item-not-decided` (pt-finance).
- pt4-026: Give the branch `above-limit-purchase` of `product-purchase-to-payment` its role variant (pt-finance).
- pt4-027: Write the event and cross-domain contract for the approved vendor exit plan (to DevOps) (pt-finance; pt-product-development).
- pt4-028: Write the contract and event for the billing-data row (Revenue collection & billing operations to Business analytics); review the `personal_data` flag (pt-go-to-market; mgmt-finance-investor-relations; bss-data-management-security).
- pt4-029: Write the event and contract for the case-start notice and the TMLU original's row (C-01, D-05 `notify-team-of-case-start`) (pt-management; mgmt-human-resources).
- pt4-030: Name the id of Management's confirmation event for a retirement (pt-product-evolution; mgmt-strategy-governance).
- pt4-031: Write scenarios for the new guarantees in Product Development contracts (production infrastructure 10, customer environment and data migration 8, customer environment closure 6, customer integration building 8, customer data loss handling 7, production AI agent oversight 12, sandbox environment provisioning 7) (pt-product-development).
- pt4-032: Write scenarios for the new guarantees in succession case preparation, product retirement execution, innovation sharing, product results reporting and product business model outline (pt-product-evolution).
- pt4-033: Write the TODO descriptions in the Product Team `permissions.yaml` (73 TODO lines) and `access-capabilities.yaml` (82 TODO lines); mark each `described: true` (pt-customer-experience; pt-finance; pt-go-to-market; pt-management; pt-product-development; pt-product-evolution; pt-product-ontology).
- pt4-034: Write the optional input on `architecture-and-framework-selection` (links to the domain decision records the choice rests on) (pt-product-ontology; pt-product-development).
- pt4-035: Write cross-domain contracts for the four new Product Ontology rows (the DevOps, Product engineering and Responsibilities & TMLUs rows have none) (pt-product-ontology).
- pt4-036: Check that `facilitation-and-mediation-requests` consumes `help-ended` (the closing operation) (bss-coaching-advice; pt-management).

### S: settled already (54)

**Management Team (16)**

- mgmt4-019: Which role records a referral to The Board on the Management side (E-3 named none) (mgmt-strategy-governance, mgmt-team-management).
- mgmt4-020: Which role is Business Support's Consensus facilitator for its own matters (mgmt-strategy-governance).
- mgmt4-021: A hiring decision still without consensus after the Management Team's direction (mgmt-strategy-governance, mgmt-team-management).
- mgmt4-022: Whether the CEO and CTO step of the Management Team's own route comes before The Board for a team's matter (mgmt-strategy-governance).
- mgmt4-023: Research-list websites for law questions (delcode.delaware.gov, laws-lois.justice.gc.ca, ethics.gc.ca, www.e-verify.gov, fightspam.gc.ca, crtc.gc.ca, www.ecfr.gov) (research-librarian).
- mgmt4-024: Branch names `single-subdomain-vendor` and `wider-vendor` need The Board's confirmation (mgmt3-032) (mgmt-risk-compliance, mgmt-shared-operations).
- mgmt4-025: The collisions the agents noted: R-16 against mgmt-081, R-17 and personal data, R-13 and R-27 against segregation of duties, R-03 against the signing list, E-2 against reserved matters, P-58 against bonus guarantee 6, P-27 against P-40 (mgmt-strategy-governance, mgmt-finance-investor-relations, mgmt-human-resources).
- mgmt4-026: Edge from `mcp-tool-catalog-generation` (mgmt3-035): neither option chosen (tech-knowledge-engineering (graph side)).
- mgmt4-027: Optional edge `above-limit-purchase-decision` precedes `delegated-limit-setting` not drawn (mgmt-strategy-governance).
- mgmt4-028: Accountable role of `team-risk-reporting` and `above-limit-purchase-decision`; the Governance role that decides an above-limit purchase or price (mgmt-team-management, mgmt-strategy-governance).
- mgmt4-029: Whether `aggregate-people-risk-reporting` stays at stage 5 of `mgmt:journey/mgmt-key-person-dependency` (D-04) (mgmt-human-resources).
- mgmt4-030: Typed edges and journey-stage links with no decision in the second register (board-reporting to escalated-deadlock-resolution, conditions-of-employment-publication, Q-026, team-purchase-payment to above-limit-purchase-decision, C-18, C-19 and C-20 links) (mgmt-strategy-governance, mgmt-finance-investor-relations, mgmt-risk-compliance).
- mgmt4-031: `record-tmlu-agreed` records which version of the TMLU procedures was in force (Q-050 Proposal) (mgmt-team-management).
- mgmt4-032: Context-map rows for the device-not-returned decision and the served-papers row (not drawn after the second apply) (context-map-cartographer).
- mgmt4-033: Who agrees the Management Team's share of corporate profits (domain map open question 5) (mgmt-finance-investor-relations).
- mgmt4-034: A Technical Team member moving into the Management Team (A9) and its context-map row (mgmt-team-management).

**Business Support Team (9)**

- bss4-001: Generated files and checks that agents' notes said the main session must rerun (capability maps, tools files, agents, catalog index, diagrams; validate scripts) (bss-coaching-advice; bss-data-management-security; bss-legal; bss-people-enablement; bss-team-management; steward-bss).
- bss4-003: Whether a binding decision can set a member's TMLU commitments; who is the Business Support Team's Consensus facilitator; R-16, R-27, R-32, P-12 and P-78 against earlier decisions; mediation against the "never a neutral go-between" rule (steward-bss).
- bss4-004: No `consumes` entry for `privacy-requirements-published` in `marketing-compliance-guidance.yaml` (bss-marketing-analytics-enablement).
- bss4-005: R2-4.19, a recruiting partner's engagement limit (bss-people-enablement).
- bss4-006: P-11 and P-13 wording in Procurement Advisory files only points to Legal's and Data Management & Security's policy content (bss-procurement-advisory).
- bss4-007: Typed edges proposed by Team Management (`tmlu-record-keeping` precedes `tmlu-procedure-stewardship`; `team-risk-reporting` precedes `enterprise-risk-register`) (steward-bss).
- bss4-008: Error code descriptions in `errors.md` still carry "lowers revenue" and "direction" in retired rows; E-2 row of the decisions file still reads "direction" (steward-bss).
- bss4-009: Profit participation query row (K-29, R2-4.5, bss3-035): which Business Support subdomain receives it (bss-financial-advisory).
- bss4-010: How a team's board answer or board referral is recorded (record-board-referral) (bss-team-management).

**Technical Team (13)**

- tech4-001: Journey stage and role changes tech3-021, tech3-025 and the branch names; tech3-027 (board-referral stage) stays out (tech-experimentation-innovation, tech-ai-agent-engineering, tech-team-management).
- tech4-003: E-2 against reserved matters (tech-team-management).
- tech4-004: P-78 against A6: which data a Technical sandbox may hold (tech-experimentation-innovation, tech-ai-agent-engineering).
- tech4-005: P-80 against tech-064: the two 12-month periods (tech-talent-development).
- tech4-008: R-48: does the Reward and retention specialist stay on stage 2 of `talent-practice-review` (tech-talent-development).
- tech4-009: Technical domain map: wait before a further ask to place a declined person, and how long decline records are kept (open bullets of 9 December) (tech-talent-development, tech-team-management).
- tech4-010: Checks not run in the apply notes (validators, generators) (tech-ai-agent-engineering, tech-architecture-standards, tech-experimentation-innovation, tech-knowledge-engineering, tech-talent-development, tech-team-management).
- tech4-011: `refer-security-relevant-finding` verb breaks the command-verb rule; `tech.declined.resubmission-without-response-to-reasons` undefined (tech-delivery-practices-tooling, tech-architecture-standards).
- tech4-012: P-07: a Product Team's own AI model provider account under its outside-buying limit (tech-ai-agent-engineering).
- tech4-013: R2-4.7: record correction about `mgmt-shared-operations`' own position on the edge (tech-architecture-standards).
- tech4-014: Journey-stage gaps from the second register: innovation generalization stage 3, ontology method development stage 8, standards intake at stage 1, `monitoring-tooling-provision` edge, `member-exchange` and `product-team-rebuilding` edges (tech-experimentation-innovation, tech-knowledge-engineering, tech-architecture-standards, tech-delivery-practices-tooling, tech-talent-development).
- tech4-015: Technical codes `approved-backup-requirements-route-to-practice` and the other six retired codes: still cited? (tech-architecture-standards, tech-delivery-practices-tooling).
- tech4-016: Contract-section record: the Technical domain map's escalation row and open questions (tech-team-management).

**Durion Product Team (16)**

- pt4-001: Governance role that decides an above-limit purchase or price (stage 4 of the purchase and price journeys) (pt-finance; pt-go-to-market).
- pt4-002: Event id of the vendor check result (pt-finance).
- pt4-003: Product Team code for 'above the limit, awaiting Governance' (Q-024) (pt-finance).
- pt4-004: Id of the improvement review journey (pt3-022) (pt-customer-experience).
- pt4-005: Optional role wording on `operating-budget-planning` (Q-089) and the roadmap-steward stage wording (Q-140) (pt-finance; pt-customer-experience).
- pt4-006: Role-and-rename Proposal for stage 6 of `pt:journey/price-and-plan-change` (C-30) (pt-go-to-market).
- pt4-007: Context-map rows 'decision back' on the above-limit purchase row (C-15), the vendor-exit row (C-26), the break-glass request (C-17) and the request for a standard (Q-123) (pt-finance; pt-product-development; pt-management).
- pt4-008: Checks and generators not run in the Product Team agents' passes; stale `index.md`, `permissions.yaml` and agents; the `record-escalation-outcome` sentence-count failure (pt-customer-experience; pt-finance; pt-go-to-market; pt-management; pt-product-development; pt-product-evolution; pt-product-ontology).
- pt4-009: When P-33's 4 hours are counted from (detection or declaration) (pt-customer-experience).
- pt4-010: Team constitution (domain map open question 6) (pt-management).
- pt4-011: Profit definitions and the Management events with no consumer in Membership & hiring (pt-finance; pt-management).
- pt4-012: Typed edge `service-credit-and-refund-decisions` triggers `above-limit-price-decision` (pt-customer-experience Proposal) (pt-customer-experience).
- pt4-013: Stage 6 of `customer-onboarding` and stage 2 of `product-transfer` gap clearing (pt-customer-experience).
- pt4-014: Failed or declined migration: row from SRE to Customer onboarding & education (pt-product-development).
- pt4-015: Enterprise risk to Customer support row, 'declared emergency closed' (pt-customer-experience).
- pt4-016: P-12 against P-52 (retention of research material) (pt-customer-experience).
