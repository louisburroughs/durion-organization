---
id: mgmt:domain-model/review/open-register/round-2
status: draft
owner: Management Team (Governance)
---

# Open register: the one consensus round, round 2 (collation of round 1)

Collated by the knowledge steward on 9 December 2026 from `ROUND-1.md`, `README.md`, the four `register-*.md` files and the 29 files in `round-1/`. **This file settles nothing and invents nothing.** It gathers what each agent wrote alone in round 1, marks where the answers can all be true together and where they cannot, and words a candidate for each item from the agents' own ids and words. Every candidate is a proposal until the agents take it in round 2 and The Board's answer is recorded.

## How to read it

- **Items:** the 176 rows of kind T in the four registers (the same 176 as `README.md`). 175 were answered by at least one agent; mgmt-099 was answered by nobody.
- **Responses** are the type each agent gave (Answer, Already settled, Not a team question, Stand aside) with a one-line summary taken from its own first sentence(s); the full text is in `round-1/<agent>.md`.
- **Status** (one per item):
  - **Agreed:** all Answers are compatible, or one Answer stands and the rest stand aside or say it is already settled in the same direction. The candidate wording is one sentence (or two) combining them, in the agents' ids and words.
  - **Settled already:** the responders say a recorded decision settles it and none disagrees.
  - **Not a team question:** a responder says P, R or E and no Answer contradicts it. No item has this status: the one responder who said so (`bss-legal` on tech-062) is met by an Answer.
  - **Divergent:** Answers that cannot all be true, or Already settled against an Answer that differs. Options A, B (C) are quoted from the positions, with no recommendation of mine.
  - **No answer:** nobody answered, or every responder stood aside.
- **Agreement asked of an agent that did not answer this item:** an agent that a responder said it needs agreement from (the sentence "Needs agreement from ..."), but that has no row for this item in `round-1/`. It is listed under the item and again in the table near the end.
- Items are grouped as in `README.md`: the four teams' own items first (items one team decides, with the agents of the first-named team), then the cross-team items grouped by the register that holds the row.
- Status is my reading of the texts. Where a reading was close, the item carries a **Note** and the same point is listed under "Close readings" below, so round 2 can reverse it.

## Finding from `mgmt-strategy-governance` on Governance's conflict-of-interest rule

`mgmt-strategy-governance` found (answer to pt-099) that Governance's conflict-of-interest rule **is recorded**: Product Team `decisions-steward-survey.md` "Management other 18" and "Finance 2" (only a stake particular to one member counts; a shared stake is declared and the decision goes ahead) and Management Team `decisions-steward-survey.md` "Team Management 10" (anyone may raise a stake; the member declares it and stands aside; judged and recorded only if disputed). The register's note, and the Product Team and Management Team hiring notes that say the rule is "not recorded anywhere", are out of date on this point. `pt-management` still writes that the rule text is not recorded, and takes its own (b) and (c) as proposals (pt-099). Where the finding bears on an item it is repeated under that item (pt-099 is the only T item that asks the question).

## Counts at a glance

| Status | Items |
| --- | --- |
| Agreed | 137 |
| Settled already | 4 |
| Not a team question | 0 |
| Divergent | 33 |
| No answer | 1 |
| No answer (all stood aside) | 1 |
| **All** | **176** |

## The items

### Management Team (agents `mgmt-*`) (28)

#### mgmt-059

**Question:** `mgmt:journey/credit-facility-lifecycle` lender-arrangement stage still names `bss:role/contract-counsel`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | Yes, do the same as the capital raise. In `mgmt:journey/credit-facility-lifecycle`, stage "Arrangement with the lender" uses `mgmt:role/treasurer`, `mgmt:role/corporate-buyer` and `bss:role/regulatory-advisor`; `bss:role/contract-counsel` is removed. |

**Status: Agreed**

**Candidate wording:** Yes, do the same as the capital raise. In `mgmt:journey/credit-facility-lifecycle`, stage "Arrangement with the lender" uses `mgmt:role/treasurer`, `mgmt:role/corporate-buyer` and `bss:role/regulatory-advisor`; `bss:role/contract-counsel` is removed. (`mgmt-finance-investor-relations`)

#### mgmt-064

**Question:** Mode and `mode_reason` of `mgmt:capability/team-decision-recording` after it was narrowed.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-team-management` | Answer | Set `mgmt:capability/team-decision-recording` to mode `ai-assisted`, with `mode_secondary: [deterministic]` (stable ids, store and reopening rules), provider `in-house`. |

**Status: Agreed**

**Candidate wording:** Set `mgmt:capability/team-decision-recording` to mode `ai-assisted`, with `mode_secondary: [deterministic]` (stable ids, store and reopening rules), provider `in-house`. New `mode_reason`: "AI can help a person enter a binding decision received from outside the team and prepare a correction; a person enters or approves each; the team's own outcome is already the entry (Team Management 1) and is not drafted here." Then close open question 13 of the entry. (`mgmt-team-management`)

#### mgmt-065

**Question:** Capability for fraud that implicates the Financial controller (investigated under Compliance by an outside investigator), and the branch of `mgmt:journey/suspected-financial-fraud`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Stand aside | Left to `mgmt-risk-compliance`. Input: a fraud that implicates the Financial controller cannot be investigated by Accounting & financial reporting, whose fraud controls this person leads. |
| `mgmt-risk-compliance` | Answer | Add `mgmt:capability/controller-fraud-outside-investigation` ("Outside investigation of fraud implicating the Financial controller"), `part_of` `mgmt:subdomain/compliance`, mode `human-only`, provider `third-party` (outside investigator engaged by ... |

**Status: Agreed**

**Candidate wording:** Add `mgmt:capability/controller-fraud-outside-investigation` ("Outside investigation of fraud implicating the Financial controller"), `part_of` `mgmt:subdomain/compliance`, mode `human-only`, provider `third-party` (outside investigator engaged by Compliance), accountable role `mgmt:role/compliance-officer`. In `mgmt:journey/suspected-financial-fraud`, stage 4 ("Investigation of the facts and loss") branches: when the suspected person is the Financial controller, this capability replaces `financial-fraud-investigation` at stage 4, and the Financial controller is removed from the roles of stages 4 to 6 in that branch, where `mgmt:role/compliance-officer` takes them. (`mgmt-risk-compliance`)

**Agreement asked of an agent that did not answer this item:** `mgmt-shared-operations`

#### mgmt-066

**Question:** Capability that sets the risk appetite, and the edge from `delegated-limit-setting` to it.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Stand aside | Left to `mgmt-strategy-governance` (which capability drafts the appetite and the `delegated-limit-setting` edge). |
| `mgmt-strategy-governance` | Answer | Add one candidate capability `mgmt:capability/risk-appetite-setting` ("Risk appetite setting") in `mgmt:subdomain/governance`: drafts the risk appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite, and submits it for ... |

**Status: Agreed**

**Candidate wording:** Add one candidate capability `mgmt:capability/risk-appetite-setting` ("Risk appetite setting") in `mgmt:subdomain/governance`: drafts the risk appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite, and submits it for the board's approval. Mode `ai-assisted`, provider `in-house`, `mode_reason`: "The board approves the appetite; people decide, AI models the effect of candidate values." Edges: `mgmt:capability/delegated-limit-setting` `requires` `risk-appetite-setting`; `mgmt:capability/risk-appetite-reporting` `requires` it; `risk-appetite-setting` `relates_to` `mgmt:capability/board-reporting`. `risk-appetite-reporting` stays a report only. (`mgmt-strategy-governance`)

#### mgmt-067

**Question:** Testing before a loaded pay rate takes effect.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Stand aside | Left to `mgmt-human-resources`. Input: payroll runs after the test; Payables and the books take no part until the rate is loaded. |
| `mgmt-human-resources` | Answer | The testing sits in `mgmt:capability/hr-payroll-system-configuration` (Payroll & benefits), as a precondition: a loaded pay rate takes effect only after the configuration change that carries it has been tested. |

**Status: Agreed**

**Candidate wording:** The testing sits in `mgmt:capability/hr-payroll-system-configuration` (Payroll & benefits) as a precondition: a loaded pay rate takes effect only after the configuration change that carries it has been tested; no new capability, and the load stays with `mgmt:capability/role-and-pay-frameworks` (`mgmt-human-resources`; `mgmt-finance-investor-relations` stands aside).

#### mgmt-068

**Question:** Register of exceptions to standards.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Stand aside | Left to `mgmt-shared-operations` (owner). Risk & Compliance's side: Enterprise risk keeps no register of exceptions of its own. |
| `mgmt-shared-operations` | Answer | No new capability. The exception register is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling` (Standards): each decision (granted, declined, expiry date, reasons) is recorded there. |

**Status: Agreed**

**Candidate wording:** No new capability: the exceptions register is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling`, and Enterprise risk's register holds only the risk entry each exception creates (`mgmt-shared-operations`; `mgmt-risk-compliance` stands aside with the same position).

#### mgmt-069

**Question:** Whether Responsibility allocation is used at stage 1 of `mgmt:journey/mgmt-member-hiring` ("consider").

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Stand aside | Left to `mgmt-team-management`. Human Resources has no use of Responsibility allocation in `mgmt:journey/mgmt-member-hiring` and does not need it. |
| `mgmt-team-management` | Answer | Yes, use it. |

**Status: Agreed**

**Candidate wording:** Yes, use it. Add `mgmt:capability/responsibility-allocation` to stage 1 of `mgmt:journey/mgmt-member-hiring` as a "consider" use only (it informs the need, and no hand-over edge is drawn): the team considers how a new member's responsibilities would be allocated when it states the need. Record the founder-role case (CEO and CTO, where the board states the need) as the journey's recorded deviation. (`mgmt-team-management`)

#### mgmt-070

**Question:** Provider of `well-being-programmes` (graph says in-house).

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Set `provider: third-party` on `mgmt:capability/well-being-programmes`, keep `mode: ai-assisted`, and reword `mode_reason` to: "Outside providers deliver well-being support; Organizational well-being chooses them and Procurement holds the contract; AI helps ... |

**Status: Agreed**

**Candidate wording:** Set `provider: third-party` on `mgmt:capability/well-being-programmes`, keep `mode: ai-assisted`, and reword `mode_reason` to: "Outside providers deliver well-being support; Organizational well-being chooses them and Procurement holds the contract; AI helps with scheduling, content and follow-up." (`mgmt-human-resources`)

#### mgmt-071

**Question:** "Risk appetite to Procurement": the row names no message.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Nothing crosses from Enterprise risk to Procurement under the name "Risk appetite to Procurement". |
| `mgmt-shared-operations` | Already settled | The row names its message: Management `context-map.md` row 102 ("Enterprise risk, Procurement (both ways): Risk appetite; continuity-plan check before an exit; accepted supplier risk assessment..."). |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-risk-compliance`): nothing crosses from Enterprise risk to Procurement under "Risk appetite to Procurement"; strike that wording from Enterprise risk's side; the message is "approved risk appetite", Governance to Procurement. B (`mgmt-shared-operations`, Already settled): the row names its message (Management context-map.md row 102): risk appetite goes from Enterprise risk to Procurement and the accepted assessment goes back.

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

#### mgmt-072

**Question:** Supplier-exit journey: edge from consensus to the exit.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Draw no edge between the two capabilities, because `mgmt:capability/mandatory-cross-team-change-coordination` `requires` `mgmt:capability/consensus-decision-making` already (graph, basis "Shared Operations 4, 5"). |

**Status: Agreed**

**Candidate wording:** Draw no edge between the two capabilities, because `mgmt:capability/mandatory-cross-team-change-coordination` `requires` `mgmt:capability/consensus-decision-making` already (graph, basis "Shared Operations 4, 5"). In `mgmt:journey/supplier-exit`, add a `uses` of `mgmt:capability/consensus-decision-making` to stage 4, "Decision to exit". (`mgmt-shared-operations`)

#### mgmt-074

**Question:** Link from the requesting subdomain to Payables (confirmation of receipt).

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | One row to Payables, "Confirmation of receipt before an invoice is payable", from each Management subdomain that raises a corporate purchase. |

**Status: Agreed**

**Candidate wording:** One row to Payables, "Confirmation of receipt before an invoice is payable", from each Management subdomain that raises a corporate purchase. Named from the existing purchase rows: Workplace technology & support, Organizational well-being, Disputes & claims and Governance. A subdomain that later raises purchases is added to the row. (`mgmt-shared-operations`)

#### mgmt-075

**Question:** Link from Shared services management to the providing team.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Link from `mgmt:subdomain/shared-services-management` to the providing team's side: Business Support `bss:subdomain/service-catalog-service-levels`, and for the Technical Team the subdomain that provides the reviewed service (see mgmt-076). |

**Status: Agreed**

**Candidate wording:** Link from `mgmt:subdomain/shared-services-management` to the providing team's side: Business Support `bss:subdomain/service-catalog-service-levels`, and for the Technical Team the subdomain that provides the reviewed service (see mgmt-076). The improvements go out as proposals. The providing team's adoption or decline comes back and is recorded for follow-up. This is the existing two-way "Service review reports and proposed improvements" rows (336 and 370) with those subdomains named. (`mgmt-shared-operations`)

**Agreement asked of an agent that did not answer this item:** `bss-service-management`

#### mgmt-077

**Question:** Placement of `mgmt:capability/calculated-allocation-confirmation` in Accounting & financial reporting.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | Confirm: `mgmt:capability/calculated-allocation-confirmation` is `part_of` `mgmt:subdomain/accounting-financial-reporting`. |

**Status: Agreed**

**Candidate wording:** Confirm: `mgmt:capability/calculated-allocation-confirmation` is `part_of` `mgmt:subdomain/accounting-financial-reporting`. (`mgmt-finance-investor-relations`)

#### mgmt-081

**Question:** Mode of `company-software-administration` (deterministic with AI-led secondary) and its approval blocks.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Confirm the mode pair `deterministic` with secondary `ai-led-human-approved` for `mgmt:capability/company-software-administration`. |

**Status: Agreed**

**Candidate wording:** Confirm the mode pair `deterministic` with secondary `ai-led-human-approved` for `mgmt:capability/company-software-administration`. The approval blocks stay only on changes to payroll, finance or billing access, which Business Support's Identity & access management approves. The standard software bundle has no per-joiner approval. (`mgmt-shared-operations`)

#### mgmt-083

**Question:** `corporate-records-keeping`: official mail routed by rule with no approval against an approval step in the tool design.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Keep `mgmt:capability/corporate-records-keeping` as it is (primary `ai-led-human-approved`, secondary `deterministic`). |

**Status: Agreed**

**Candidate wording:** Keep `mgmt:capability/corporate-records-keeping` as it is (primary `ai-led-human-approved`, secondary `deterministic`). Change only its tool design: the operation that receives and routes official mail has no approval block and is the deterministic part; officer approval stays on the operations that change the register of directors and officers, board minutes and resolutions, and the registered-agent record. (`mgmt-strategy-governance`)

#### mgmt-084

**Question:** `pay-and-reward-decisions` keeps approve and decline operations although a role's published rate applies by rule.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Remove the approve and decline operations from the tool design of `mgmt:capability/pay-and-reward-decisions` (`approve-pay-and-reward-decision`, `decline-pay-and-reward-decision`) together with their approval blocks and the codes ... |

**Status: Agreed**

**Candidate wording:** Remove the approve and decline operations from the tool design of `mgmt:capability/pay-and-reward-decisions` (`approve-pay-and-reward-decision`, `decline-pay-and-reward-decision`) together with their approval blocks and the codes `mgmt.not-ready.pay-and-reward-decision-not-approved` and `mgmt.declined.pay-and-reward-decision-not-approved` once nothing cites them. Replace `propose-pay-and-reward-decision` with a deterministic operation applying the role's published rate, with review after effect only. Keep `check-pay-within-published-rates`. (`mgmt-human-resources`)

#### mgmt-085

**Question:** Which matters fall under which subject in the Management Team's own-deadlock route.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | The subject of a Management Team deadlock is the one of the owning domain of the deciding capability. |
| `mgmt-team-management` | Answer | Classify by the domain the matter belongs to, as the domain map's own-deadlock row does by subject. |

**Status: Divergent**

**Options (no recommendation):** Both answers are labelled Proposal and agree on the subjects for strategy and product direction (CEO settles), people and hiring (direction only) and the reserved debt, equity and sale of the company (both, no tie-breaker). They differ on the rest. A (`mgmt-strategy-governance`): Technical matters (CTO settles) are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals; finance and sales (direction only) include a team's pricing or contract above the limit; a matter that fits no subject or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement) is direction only; Governance keeps the classification on the executive decision list and the board approves a change. B (`mgmt-team-management`): Technical matters (CTO settles) are all matters in Shared Operations (standards, workplace technology and procurement of technology) and the product's technical direction; Risk & Compliance matters and anything fitting no class are direction only until the Board says otherwise; a matter spanning two classes is direction only.

**Note:** Both call the reserved list possibly policy content (P).

#### mgmt-087

**Question:** Who decides when an emergency touches both the CEO's and the CTO's domains.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | When an emergency touches both domains, the CEO and the CTO each decide the part in their own domain and decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision. |

**Status: Agreed**

**Candidate wording:** When an emergency touches both domains, the CEO and the CTO each decide the part in their own domain and decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision. If they cannot agree in the time the emergency allows, the shared part goes to the board, which is the tie-breaker for the founder-level pair (the C-suite may have tie-breakers, teams may not). Governance tells the board at once through `mgmt:capability/board-reporting`. If one executive is unavailable the other acts, as recorded. (`mgmt-strategy-governance`)

#### mgmt-088

**Question:** Which other decisions belong to the CEO or the CTO.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | No additions. |

**Status: Agreed**

**Candidate wording:** No additions. The list Governance keeps is the ones recorded: the outcome of a complaint about a member below C-level (CEO and CTO jointly); the CTO's agreement to a shared vendor's risk assessment and exit plan; the CTO's agreement to a standard; the subjects on which the CEO's or the CTO's answer settles a Management Team deadlock; a termination (both); binding emergency decisions by domain. Everything else outside the board's reserved set is decided by Management Team consensus. Open question 6 of the domain map is closed apart from the both-domains emergency (mgmt-087); a later addition needs a recorded decision and the board's approval. (`mgmt-strategy-governance`)

#### mgmt-089

**Question:** How Compliance's obligations register and the published conditions of employment relate when a condition is required by law.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Compliance's obligations register is the single source of a legal requirement. |
| `mgmt-risk-compliance` | Answer | The obligations register is the single source for any condition required by law. |

**Status: Agreed**

**Candidate wording:** Compliance's obligations register is the single source for any condition required by law; `mgmt:capability/conditions-of-employment-publication` in Talent acquisition publishes the condition citing its register entry without restating the legal text, with the graph edge `relates_to` `mgmt:capability/obligations-register-publication`, role "source of a legally required condition"; a condition Durion sets itself is published in Talent acquisition alone (`mgmt-human-resources`, `mgmt-risk-compliance`).

#### mgmt-091

**Question:** Whether a screening provider is an external party on the context map, bought through Procurement and subject to vendor security requirements.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Yes. The screening provider is an external party on the Management context map, reached through an anti-corruption layer from Employment & separation (the background check capability). |
| `mgmt-shared-operations` | Answer | Yes. A screening provider is an external party on the Management context map, connected through an anti-corruption layer. |

**Status: Agreed**

**Candidate wording:** A screening provider is an external party on the Management context map, connected through an anti-corruption layer from Employment & separation (the background check capability), bought by Procurement as a corporate purchase, and subject to the vendor security and privacy checks and the sanctions check as conditions of signature (`mgmt-human-resources`, `mgmt-shared-operations`).

#### mgmt-092

**Question:** Whether the employment-eligibility and background checks sit in Employment & separation or beside intake in Talent acquisition.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Keep both checks (`mgmt:capability/employment-eligibility-verification`, `mgmt:capability/pre-employment-background-check`) in Employment & separation as the graph has them. |

**Status: Agreed**

**Candidate wording:** Keep both checks (`mgmt:capability/employment-eligibility-verification`, `mgmt:capability/pre-employment-background-check`) in Employment & separation as the graph has them. New-hire intake in Talent acquisition receives the result (met or not met) and does not run the checks. (`mgmt-human-resources`)

#### mgmt-093

**Question:** Whether other journeys that use new-hire intake use the three check capabilities, and whether the conditions apply to a transfer or member exchange.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Every journey that reaches new-hire intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the published conditions and eligibility verification; the background check runs only ... |

**Status: Agreed**

**Candidate wording:** Every journey that reaches new-hire intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the published conditions and eligibility verification; the background check runs only where a published condition calls for it. A transfer between teams or a member exchange involves no new employment, so it uses none of the three: it goes through Advancement outcome intake in Talent retention. (`mgmt-human-resources`)

#### mgmt-094

**Question:** Whether the offer of employment comes before the checks and approval (a conditional offer) or after them.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Conditional offer first. |

**Status: Agreed**

**Candidate wording:** Conditional offer first. Order: new-hire intake receives the selected person; offer of employment, conditional on the published conditions, and its acceptance; eligibility verification and background check; hire approval on the published conditions only; employment agreement; hand-over to the team on the first day. This is the order the offer entry proposes. (`mgmt-human-resources`)

#### mgmt-095

**Question:** What happens to a signed agreement when eligibility is not verified.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | If eligibility is not verified, intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no employment agreement is prepared and nothing is handed to the team. |

**Status: Agreed**

**Candidate wording:** If eligibility is not verified, intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no employment agreement is prepared and nothing is handed to the team. The team is told the hire does not proceed and its hiring journey returns to selection, then sourcing (Product Team route). The legal effect on an offer already accepted is evidence, not decided here. (`mgmt-human-resources`)

#### mgmt-096

**Question:** Hand-overs in the hiring journeys that have no context-map row.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Draw rows only for crossings between domains or teams; hand-overs between Human Resources subdomains need none (one domain shares a model). |

**Status: Agreed**

**Candidate wording:** Draw rows only for crossings between domains or teams; hand-overs between Human Resources subdomains need none (one domain shares a model). Rows: (1) Candidate screening support (Business Support) to Talent acquisition: the applicant record (with `mgmt-078`); (2) Talent acquisition to each team's Membership & hiring: the hire handed over on the first day; (3) Employment & separation to the screening provider as an external party through the anti-corruption layer (`mgmt-091`). The joiner signal is already settled (`mgmt-001`). `context-map-cartographer` and the other teams' agents add the mirror rows. (`mgmt-human-resources`)

#### mgmt-097

**Question:** Disagreements between the teams' context maps on the Talent acquisition rows.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | For a Talent acquisition row, the Management map's description of what crosses holds, because Talent acquisition is Human Resources' subdomain, unless a recorded decision says otherwise (HR 8 and Product Team "Management 3" are such decisions); the other ... |

**Status: Agreed**

**Candidate wording:** For a Talent acquisition row, the Management map's description of what crosses holds, because Talent acquisition is Human Resources' subdomain, unless a recorded decision says otherwise (HR 8 and Product Team "Management 3" are such decisions); the other team's map is then changed to mirror it. `context-map-cartographer` lists the actual disagreements first. (`mgmt-human-resources`)

**Note:** The answer names no agent for the "other teams' agents" it needs.

#### mgmt-099

**Question:** Whether a mention in `competency-questions.md` or review notes blocks retiring an error code.

No agent answered this item.

**Status: No answer**

**Position:** 

**Note:** No agent answered this item.

### Business Support Team (agents `bss-*`) (27)

#### bss-006

**Question:** How the suitability-check result is worded where the matter was a conduct or wage complaint

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Where the matter was a conduct or wage complaint, the suitability-check result reads only "not the applicable step: referred to the complaint route" (team, date, result), with no mention of the complaint's kind, person, content or reasons. |

**Status: Agreed**

**Candidate wording:** Where the matter was a conduct or wage complaint, the suitability-check result reads only "not the applicable step: referred to the complaint route" (team, date, result), with no mention of the complaint's kind, person, content or reasons. (`bss-coaching-advice`)

#### bss-016

**Question:** Whether a context-map row carries the published limits to Contract support

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-service-management` | Already settled | A row carrying the published limits to Contract support exists in the Business Support context map: "Service catalog & service levels -> Contract support, the published delegated signature limit" (context-map.md line 59). |

**Status: Settled already**

**Settled by:** The row exists in the Business Support context map ("Service catalog & service levels -> Contract support, the published delegated signature limit", line 59); no new row is needed (`bss-service-management`).

**Note:** The missing limit values are policy content (mgmt-101, kind P), not a link.

#### bss-030

**Question:** Mode and provider of `bss:capability/people-practice-materials-feedback` (both unset)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-people-enablement` | Answer | Set `bss:capability/people-practice-materials-feedback` to mode `ai-assisted`, no secondary mode, provider `in-house`. |

**Status: Agreed**

**Candidate wording:** Set `bss:capability/people-practice-materials-feedback` to mode `ai-assisted`, no secondary mode, provider `in-house`. (`bss-people-enablement`)

#### bss-033

**Question:** Confirm the mode of `training-provider-review` copied from Recruiting partner performance review (ai-autonomous, secondary deterministic)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-people-enablement` | Answer | Keep the copied mode of `bss:capability/training-provider-review`: `ai-autonomous`, secondary `deterministic`, provider `in-house`. |
| `bss-procurement-advisory` | Answer | Confirm: `bss:capability/training-provider-review` keeps mode AI-autonomous with secondary deterministic and provider in-house, as copied. |

**Status: Agreed**

**Candidate wording:** Keep the copied mode of `bss:capability/training-provider-review`: ai-autonomous, secondary deterministic, provider in-house (`bss-people-enablement`, `bss-procurement-advisory`).

#### bss-040

**Question:** Which Business Support capability places the order and confirms the spend for outside help (reading of `bss:capability/operating-budget-management` is the agent's)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-service-management` | Answer | Yes. |

**Status: Agreed**

**Candidate wording:** Yes. Confirming the spend for outside help against the Business Support Team's own budget sits in `bss:capability/operating-budget-management` (its description already covers confirming the team's own orders, claims and card spend against the operating budget). It does not place the order. The order is placed in the purchase stage of the shortfall journey (sourcing advice, contract, signature routing) by the capability that owns the affected service, per Service Management 1 and 2. Name this wording in the shortfall journey's purchase stage: "spend confirmed in `bss:capability/operating-budget-management`". (`bss-service-management`)

**Agreement asked of an agent that did not answer this item:** `bss-procurement-advisory`, `bss-team-management`

#### bss-047

**Question:** Mode of `kaizen-and-gemba-walk-organization`: it is AI-assisted, but AI may send walk invitations unattended (CA 9, Team Management 15)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Keep primary mode AI-assisted and keep `mode_secondary: ai-autonomous`, limited to sending invitations and settling logistics for a walk a person set up. |

**Status: Agreed**

**Candidate wording:** Keep primary mode AI-assisted and keep `mode_secondary: ai-autonomous`, limited to sending invitations and settling logistics for a walk a person set up. Do not change the primary mode. The tool design drops "person present" for invitations and keeps review after effect. A person still hosts and sets up the walk. (`bss-coaching-advice`)

#### bss-048

**Question:** Whether an edge from `legal-hold-requests` to `legal-hold-handling` is drawn for lifting a hold

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | One edge, `bss:capability/legal-hold-requests` `triggers` `bss:capability/legal-hold-handling`, if none exists. |
| `bss-legal` | Already settled | No second edge. `bss:capability/legal-hold-requests` `triggers` `bss:capability/legal-hold-handling` already exists and its note says the request to lift starts the release. |

**Status: Agreed**

**Candidate wording:** No second edge: `bss:capability/legal-hold-requests` triggers `bss:capability/legal-hold-handling` covers placing and lifting a hold; a lift asked by Disputes & claims or Compliance goes from their own Management capabilities to `legal-hold-handling` with no Business Support edge (`bss-data-management-security`, `bss-legal`).

**Note:** `bss-legal` answers Already settled (the edge exists); `bss-data-management-security` answers "if none exists".

#### bss-049

**Question:** Journey stage-level changes for `bss:journey/service-performance-review` and the kaizen sharing journey (a walk shows only the process)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-team-management` | Answer | Change no stage's capability, order or number. |

**Status: Agreed**

**Candidate wording:** Change no stage's capability, order or number. In `bss:journey/service-performance-review`, reword the stage "Sharing through kaizen and gemba walks", and in `bss:journey/kaizen-gemba-walk` the stage that shows a team's process, so each states: "A walk shows only the process: no coaching content and nothing that identifies a member, unless that member agrees." Put it in the stage description or `gap` text, not in a new stage. (`bss-team-management`)

#### bss-054

**Question:** Whether budget-and-limit guidance is reviewed by a person (Finance other 16), which would change a graph mode

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Yes: the decision "A person reviews Business Support's budget, expense and spend advice before it reaches a team" covers `bss:capability/budget-and-limit-guidance`. |
| `bss-procurement-advisory` | Answer | Change `bss:capability/budget-and-limit-guidance` to mode `ai-led-human-approved`, keep `deterministic` as `mode_secondary`, and set `mode_reason` to "A person reviews budget, expense and spend advice before it reaches a team (Product Team decision Finance ... |

**Status: Agreed**

**Candidate wording:** Change `bss:capability/budget-and-limit-guidance` from ai-autonomous to ai-led-human-approved, keep mode_secondary deterministic, with mode_reason citing Product Team decision Finance other 16 (`bss-financial-advisory`, `bss-procurement-advisory`).

#### bss-055

**Question:** Whether a team pricing limit is linked to the operating budget or profit share (pricing-limit half of FA 11)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | No link exists and none is added. A team pricing limit (set by Governance, published through the service catalog) has no dependency on a team's operating budget or profit share. |
| `bss-team-management` | Answer | No link exists and none is drawn: the team pricing limit is not tied to the operating budget (`bss:subdomain/team-budget-profit-share-allocation`) or to the profit share. |

**Status: Agreed**

**Candidate wording:** No link exists and none is drawn between a team pricing limit and the operating budget or profit share; only the notice of a change to the limit is drawn, as the row FA 11 to Team budget & profit-share allocation (`bss-financial-advisory`, `bss-team-management`).

#### bss-058

**Question:** Context-map link: single-holder flags from Identity & access management to the holding team (Technical, Product Team, Management subdomains not named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The single-holder flag from `bss:capability/privileged-access-register` goes to **Membership & hiring** in the Product Team, the Technical Team and the Management Team (the team's side of a departure and its handover). |

**Status: Agreed**

**Candidate wording:** The single-holder flag from `bss:capability/privileged-access-register` goes to **Membership & hiring** in the Product Team, the Technical Team and the Management Team (the team's side of a departure and its handover). The Management Team's break-glass reader is **Workplace technology & support**. (`bss-data-management-security`)

#### bss-060

**Question:** Context-map link: Data governance & stewardship to the Management owner of corporate data and to Product Teams (owning subdomains not named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The Data governance & stewardship link goes, in the Management Team, to **Payroll & benefits** (HR/payroll data) and **Accounting & financial reporting** (financial records), each for the data it owns; in each Product Team, to **DevOps** for customer data ... |

**Status: Agreed**

**Candidate wording:** The Data governance & stewardship link goes, in the Management Team, to **Payroll & benefits** (HR/payroll data) and **Accounting & financial reporting** (financial records), each for the data it owns; in each Product Team, to **DevOps** for customer data inside the product (the Product Team owns it). Product ontologies stay with their teams and are not a target. (`bss-data-management-security`)

**Agreement asked of an agent that did not answer this item:** `mgmt-finance-investor-relations`, `mgmt-human-resources`, `pt-product-development`

#### bss-062

**Question:** Context-map link: which of Security policy & risk or Privacy & data protection sends the rule on what may be shown to Team & individual coaching

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | The rule on what may be shown at a walk or shared as a pattern is sent from Privacy & data protection to Team & individual coaching (published language, constraint). |

**Status: Agreed**

**Candidate wording:** The rule on what may be shown at a walk or shared as a pattern is sent from Privacy & data protection to Team & individual coaching (published language, constraint). Security policy & risk is named as a co-author for confidential material only. (`bss-coaching-advice`)

#### bss-064

**Question:** Context-map link: Regulatory & compliance advisory to the team subdomain that asked (Marketing 15)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-marketing-analytics-enablement` | Answer | Add one context-map row at team level, not one per subdomain: Regulatory & compliance advisory -> Product Teams and Management Team, message "compliant alternatives to a legal question raised in method help", delivered to the team subdomain that asked. |

**Status: Agreed**

**Candidate wording:** Add one context-map row at team level, not one per subdomain: Regulatory & compliance advisory -> Product Teams and Management Team, message "compliant alternatives to a legal question raised in method help", delivered to the team subdomain that asked. Name the asking subdomain in the message, not in the row. The row appears in both Business Support's and the Product Team's maps, and in Management's map. (`bss-marketing-analytics-enablement`)

**Agreement asked of an agent that did not answer this item:** `bss-legal`

#### bss-065

**Question:** Context-map row for TMLU facilitation serving the Management Team and the Technical Team

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Draw the row: Business Support, TMLU facilitation to the Management Team's Responsibilities & TMLUs and to the Technical Team's own Team management subdomain; customer-supplier, between domains; widened as CA 6 and CA 13 widened ... |

**Status: Agreed**

**Candidate wording:** Draw the row: Business Support, TMLU facilitation to the Management Team's Responsibilities & TMLUs and to the Technical Team's own Team management subdomain; customer-supplier, between domains; widened as CA 6 and CA 13 widened `bss.undecided.tmlu-facilitation-for-team-without-link`. Draw it in both teams' maps and diagrams. (`bss-coaching-advice`)

**Agreement asked of an agent that did not answer this item:** `mgmt-team-management`, `tech-team-management`

#### bss-066

**Question:** Context-map row carrying walks to the Business Support Team's own Project management

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Draw it: Business Support, Project management to Team & individual coaching, request for a walk, open host service, the same as the Two-way walk rows for the other teams. |

**Status: Agreed**

**Candidate wording:** Draw it: Business Support, Project management to Team & individual coaching, request for a walk, open host service, the same as the Two-way walk rows for the other teams. (`bss-coaching-advice`)

**Agreement asked of an agent that did not answer this item:** `bss-team-management`

#### bss-067

**Question:** Context-map rows for Business Support's own hand-overs of the applicant record

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-people-enablement` | Answer | Draw two rows in the Business Support context map. (a) Candidate screening support to Membership & hiring in the Business Support Team: applicants and the applicant record from the first application, the screened shortlist only on request. |

**Status: Agreed**

**Candidate wording:** Draw two rows in the Business Support context map. (a) Candidate screening support to Membership & hiring in the Business Support Team: applicants and the applicant record from the first application, the screened shortlist only on request. This row already exists (context-map line 76), so it only needs confirming for the team's own hires. (b) Candidate screening support to Talent acquisition (Management Team): the selected person's applicant record, sent by the team after it has selected. Replace the row "(to be confirmed)" at line 308 with this, with the team as the sender. (`bss-people-enablement`)

**Agreement asked of an agent that did not answer this item:** `bss-team-management`, `mgmt-human-resources`

#### bss-069

**Question:** Context-map rows for where an explained change lands in the Technical, Business Support and Management Teams (FA 11)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Already settled | The rows exist: the receiving subdomain is **Team budget & profit-share allocation** in the Technical Team (`ontologies/technical/domain-models/context-map.md` line 192), the Business Support Team (`ontologies/business-support/domain-models/context-map.md` ... |

**Status: Settled already**

**Settled by:** The rows exist: the receiving subdomain is Team budget & profit-share allocation in the Technical, Business Support and Management maps; only a wording fix to line 295 of the Business Support map remains (`bss-financial-advisory`).

#### bss-073

**Question:** Whether to define codes for the outcomes of Team Management 14, 6 and 9 (no exact code named, no contract cites a placeholder)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-team-management` | Answer | Define no new error codes for the outcomes of Team Management 14, 6 and 9 now. |

**Status: Agreed**

**Candidate wording:** Define no new error codes for the outcomes of Team Management 14, 6 and 9 now. TM 6 is a state (the transfer stands, TMLU marked pending), TM 9 is a consensus choice between a staffing need and outside help, and TM 14 is a limit on content. A code is added only when a contract raises a refusal. If the walk contract later refuses a walk showing a member's work, name that code then. (`bss-team-management`)

#### bss-076

**Question:** New wording for `bss.not-ready.obligation-view-change-not-approved` (Legal 14, rename not applied for want of wording)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | Split the meaning. |

**Status: Agreed**

**Candidate wording:** Split the meaning. Rename `bss.not-ready.obligation-view-change-not-approved` to `bss.not-ready.obligation-change-not-approved`: "A change to the law is relied on that the Regulatory advisor has not approved; nothing has been passed to Compliance." Used by `legal-obligation-tracking` and `regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements`. Add `bss.not-ready.obligation-change-not-in-register`: "A change to the law is to be taught and Compliance's obligations register does not yet hold it; wait for Compliance to record it." Used by `legal-awareness-training` (both tool operations). (`bss-legal`)

#### bss-078

**Question:** Reading of DMS 17: does 'the Data steward approves catalog changes' cover every change (mode of `data-catalog-maintenance` would move to AI-led and human-approved) or only changes settling a disagreement (kept ai-autonomous)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Read DMS 17 narrowly. The Data steward role approves a catalog change that **settles a disagreement between two records, or changes an asset's owner, classification or meaning**. |

**Status: Agreed**

**Candidate wording:** Read DMS 17 narrowly. The Data steward role approves a catalog change that **settles a disagreement between two records, or changes an asset's owner, classification or meaning**. Routine additions and refreshes stay AI-autonomous with a role sampling afterwards. So `bss:capability/data-catalog-maintenance` keeps `mode: ai-autonomous` (secondary deterministic), and its specification gains one approval step for the approved kinds of change. (`bss-data-management-security`)

#### bss-080

**Question:** How a tool design shows review before issue (the Financial Advisory notes say it cannot yet) for `expense-advice` and `product-results-explanation`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Show review before issue the way `profit-participation-calculation.yaml` does, with two operations each: `bss:operation/expense-advice/propose-expense-advice` (AI prepares, nothing reaches the team) and `bss:operation/expense-advice/approve-expense-advice` (a ... |

**Status: Agreed**

**Candidate wording:** Show review before issue the way `profit-participation-calculation.yaml` does, with two operations each: `bss:operation/expense-advice/propose-expense-advice` (AI prepares, nothing reaches the team) and `bss:operation/expense-advice/approve-expense-advice` (a Business Support role accepts and issues, `approval: before_effect`); likewise `bss:operation/product-results-explanation/propose-results-explanation` and `.../approve-results-explanation`. Add their permissions, then run `generate_tools.py`. The errors `bss.declined.expense-advice-not-accepted` and `bss.declined.results-explanation-not-accepted` belong to the approve operations. (`bss-financial-advisory`)

#### bss-081

**Question:** Profit participation tool design issues and returns in one approve operation, against FA 9 (AI-led, human-approved)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Split the approve operation of `profit-participation-calculation` into `approve-profit-participation` (Business Support role review; emits `bss:event/profit-participation-calculation/calculated-allocation-returned` to Accounting & financial reporting) and ... |

**Status: Agreed**

**Candidate wording:** Split the approve operation of `profit-participation-calculation` into `approve-profit-participation` (Business Support role review; emits `bss:event/profit-participation-calculation/calculated-allocation-returned` to Accounting & financial reporting) and `issue-profit-participation` (runs only after the confirmation event from Accounting is consumed; issues to the team). Order is propose, review, confirmation, issue, as contract guarantee 2 already fixes. (`bss-financial-advisory`)

**Agreement asked of an agent that did not answer this item:** `mgmt-finance-investor-relations`

#### bss-083

**Question:** Confirm 'Capacity planning' as the basis of an edge in the Business Support Team's own hiring (chosen where no subdomain was named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-team-management` | Answer | Confirm. The basis of the edge in the Business Support Team's own hiring is `bss:capability/team-capacity-planning`, which is `part_of` `bss:subdomain/project-management`. |

**Status: Agreed**

**Candidate wording:** Confirm. The basis of the edge in the Business Support Team's own hiring is `bss:capability/team-capacity-planning`, which is `part_of` `bss:subdomain/project-management`. It stays an `add-capability` in the stage "need" of `bss:journey/member-hiring`, and the edge runs from it to `bss:capability/staffing-needs-identification` in Membership & hiring. (`bss-team-management`)

#### bss-116

**Question:** Business Support's what is kept of who took part in a walk (CA 11)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Business Support keeps, for each walk: the offering team, the date, the process change shown, the host (by role) and the number of attendees. |

**Status: Agreed**

**Candidate wording:** Business Support keeps, for each walk: the offering team, the date, the process change shown, the host (by role) and the number of attendees. It keeps no list of attendee names and no member work. Then retire `bss.undecided.walk-shows-member-work` in favour of `bss.not-permitted.walk-material-withheld`. (`bss-coaching-advice`)

#### bss-118

**Question:** Whether a renegotiation after a held TMLU review needs consensus (Team Management 7)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-team-management` | Answer | Yes. A renegotiation after a held TMLU review needs the consensus of the member and the team, as the first TMLU does, and is recorded in Responsibilities & TMLUs. |

**Status: Agreed**

**Candidate wording:** Yes. A renegotiation after a held TMLU review needs the consensus of the member and the team, as the first TMLU does, and is recorded in Responsibilities & TMLUs. If they cannot agree, the route is the TM 6 route: mediation by a Coaching & Advice member who steps outside the debate, then Governance, then back to the team. (`bss-team-management`)

**Agreement asked of an agent that did not answer this item:** `bss-coaching-advice`

#### bss-120

**Question:** Whether `bss:capability/legal-constraint-explanation` is widened to advice on financing documents, or a new capability is proposed

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | Neither widen nor add. `bss:capability/legal-constraint-explanation` stays framed for a team's own work. |

**Status: Agreed**

**Candidate wording:** Neither widen nor add. `bss:capability/legal-constraint-explanation` stays framed for a team's own work. Legal's contribution to a financing is limited to explaining Durion-side constraints (what a contract obliges, a compliant path), given on request through the existing row to Finance & Investor Relations, whose wording becomes "legal constraint explanation for a financing, on request" instead of "legal advice on financing documents". (`bss-legal`)

### Technical Team (agents `tech-*`) (21)

#### tech-039

**Question:** Where sits the correction of tooling faults for agents: `tech:capability/agent-tooling-fault-correction` (AAE 2) has no id, label or `part_of`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | No new capability. |
| `tech-delivery-practices-tooling` | Stand aside | The capability that corrects a fault in agent tooling belongs to Automation & agent tooling; I leave the choice (new capability or widened) to `tech-ai-agent-engineering`. |

**Status: Agreed**

**Candidate wording:** No new capability. The correction of agent tooling is the existing journey `tech:journey/agent-tooling-fault-correction`, which already runs stages from report to corrected version using `tech:capability/agent-tooling-fault-notification` (`part_of` `tech:subdomain/automation-agent-tooling`, widened by AAE 1 and 2 to warn at once, supply the corrected version and take confirmed faults handed over from incident learning). (`tech-ai-agent-engineering`)

**Note:** `tech-delivery-practices-tooling` stands aside and states only that a fault in delivery tooling has its own route and a fault in agent tooling must not be routed to it.

#### tech-040

**Question:** Which capability writes the ambiguity-detection criteria (Knowledge Engineering) (AAE 10)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Add one candidate capability, **Ambiguity criteria writing** (`tech:capability/ambiguity-criteria-writing`), `part_of` `tech:subdomain/ontology-engineering-methods`, mode ai-led-human-approved, provider in-house, `owned_by` `tech:role/ontology-methodologist`. |
| `tech-knowledge-engineering` | Answer | `tech:capability/knowledge-graph-and-catalog-method` (subdomain `tech:subdomain/ontology-engineering-methods`) writes the ambiguity-detection criteria, through its output "The ambiguity criteria"; add the typed edge `tech:capability/ambiguity-detection` ... |

**Status: Divergent**

**Options (no recommendation):** A (`tech-ai-agent-engineering`): add the candidate capability `tech:capability/ambiguity-criteria-writing` ("Ambiguity criteria writing") in `tech:subdomain/ontology-engineering-methods`, mode ai-led-human-approved, provider in-house, owned by `tech:role/ontology-methodologist`, with the edge `ambiguity-detection` requires it and a use at stage 2 of `tech:journey/domain-agent-method-release`. B (`tech-knowledge-engineering`): `tech:capability/knowledge-graph-and-catalog-method` writes the criteria through its output "The ambiguity criteria"; add the edge `tech:capability/ambiguity-detection` requires `tech:capability/knowledge-graph-and-catalog-method`; no new capability.

#### tech-041

**Question:** Does the trial and missed-ambiguity test of AAE 10 also apply to the other domain agent method capabilities (agent-led domain research, rule proposal for stewards, agent-conducted practitioner interviews)?

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | The trial applies to all four domain agent method capabilities; the missed-ambiguity test applies to `tech:capability/ambiguity-detection` only. |
| `tech-knowledge-engineering` | Answer | The same trial and missed-ambiguity test apply to all four domain agent method capabilities: `tech:capability/ambiguity-detection`, `tech:capability/agent-led-domain-research`, `tech:capability/rule-proposal-for-stewards` and ... |

**Status: Divergent**

**Options (no recommendation):** A (`tech-ai-agent-engineering`): the trial applies to all four domain agent method capabilities, but the missed-ambiguity test applies to `tech:capability/ambiguity-detection` only; the pilot of `agent-conducted-practitioner-interviews` and the stage 4 sandbox trial are the trials of the others, and no test is invented for research and rule proposal. B (`tech-knowledge-engineering`): the same trial and the same missed-ambiguity test apply to all four capabilities (`ambiguity-detection`, `agent-led-domain-research`, `rule-proposal-for-stewards`, `agent-conducted-practitioner-interviews`), using the criteria written under tech-040.

#### tech-043

**Question:** Which Technical standards capability submits product ontology guideline proposals, and is a context-map row drawn from Ontology engineering methods to Technical standards? (A&S 4; read as Standards proposal drafting)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Confirm `tech:capability/standards-proposal-drafting` as the capability that submits product ontology guideline proposals. |
| `tech-knowledge-engineering` | Answer | Confirm `tech:capability/standards-proposal-drafting` as the capability that submits product-ontology guideline proposals to Standards; `tech:capability/product-ontology-guideline-drafting` hands its draft to it. |

**Status: Agreed**

**Candidate wording:** Confirm `tech:capability/standards-proposal-drafting` as the capability that submits product ontology guideline proposals, with `tech:capability/product-ontology-guideline-drafting` handing its draft to it, and the context-map row Ontology engineering methods to Technical standards (customer-supplier) in the Technical map only (`tech-architecture-standards`, `tech-knowledge-engineering`).

**Note:** `tech-architecture-standards` says the row is already drawn (Technical context-map.md line 59); `tech-knowledge-engineering` says to draw one new row. The outcome, one row, is the same.

#### tech-046

**Question:** E&I 3: which Packaging & dissemination capability corrects or withdraws a packaged innovation outside the maintained reusable set

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Stand aside | Which Packaging & dissemination capability corrects or withdraws a packaged innovation outside the maintained set is for `tech-experimentation-innovation`. |
| `tech-experimentation-innovation` | Answer | Widen `tech:capability/innovation-packaging` (Packaging & dissemination) with two operations: correct a packaged innovation and withdraw it, each approved by a role holder, for a packaged innovation outside the maintained reusable set. |

**Status: Agreed**

**Candidate wording:** Widen `tech:capability/innovation-packaging` (Packaging & dissemination) with two operations: correct a packaged innovation and withdraw it, each approved by a role holder, for a packaged innovation outside the maintained reusable set. Add the edge `tech:capability/adopter-fault-notification` `precedes` `tech:capability/innovation-packaging` for that case. No new capability. (`tech-experimentation-innovation`)

**Note:** `tech-architecture-standards` stands aside, with one condition: whichever capability does it updates `tech:capability/recommendation-and-adoption-register` and tells adopters from it.

#### tech-048

**Question:** A&S 10: is the one approval of the standard billing integration the change approval (Standard billing integration) or the release approval (Component maintenance and release)? Is the design system released in Component maintenance and release?

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | The one approval of the standard billing integration is the release approval in `tech:capability/component-maintenance-and-release`. |

**Status: Agreed**

**Candidate wording:** The one approval of the standard billing integration is the release approval in `tech:capability/component-maintenance-and-release`. `standard-billing-integration` builds and changes the integration and has no approval of its own: its approve operation is removed. The design system is released in Component maintenance and release too; `design-system-maintenance` prepares it and checks design quality before the release approval. (`tech-architecture-standards`)

#### tech-049

**Question:** A&S 12: what makes an architecture retired, and who decides between revising and withdrawing a pattern

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | An architecture is retired when it is no longer proven in use, or when a published replacement supersedes it, or when a component or vendor it depends on is withdrawn. |

**Status: Agreed**

**Candidate wording:** An architecture is retired when it is no longer proven in use, or when a published replacement supersedes it, or when a component or vendor it depends on is withdrawn. `tech:capability/reference-architecture-publication` decides to withdraw an architecture. `tech:capability/pattern-catalog-curation` decides to revise or withdraw the matching pattern on notice from it. The deciding role is the R row (tech-095). (`tech-architecture-standards`)

**Note:** The deciding role is the R row tech-095.

#### tech-050

**Question:** A&S 12: no edge type says that a retirement reads the register after publication

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Use an existing edge type: `tech:capability/reference-architecture-publication` `uses` `tech:capability/recommendation-and-adoption-register`. |

**Status: Agreed**

**Candidate wording:** Use an existing edge type: `tech:capability/reference-architecture-publication` `uses` `tech:capability/recommendation-and-adoption-register`. No new type is needed. (`tech-architecture-standards`)

#### tech-053

**Question:** E&I 9: how the measure applies to a trial or pattern on a sample application, which has no product catalog

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-experimentation-innovation` | Answer | The ontology measure applies only to a product's catalog and graph before the transfer. |

**Status: Agreed**

**Candidate wording:** The ontology measure applies only to a product's catalog and graph before the transfer. A trial or pattern on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology. (`tech-experimentation-innovation`)

#### tech-057

**Question:** KE 10: what the ADR-DDR link carries

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | The link between a decision-record (DDR) and an ADR carries a reference by id in both directions, plus the DDR's or ADR's status. |
| `tech-knowledge-engineering` | Answer | The ADR-DDR link (Specification & contract methods to `tech:subdomain/architecture-decision-practice-adrs`, Partnership) carries identifiers only, in two directions. |

**Status: Agreed**

**Candidate wording:** The ADR-DDR link carries identifiers only, in both directions (the id and status of the ADR or DDR, and for the DDR the ADR it should be read with) and no text; the ADR's link to its business decision stays in `business-decision-traceability`; neither practice changes or approves the other's records (`tech-architecture-standards`, `tech-knowledge-engineering`).

#### tech-058

**Question:** KE 12 and KE 10: wording of stage 5 of the product technology transfer journey; relabel `adr-and-ddr-practice` to 'DDR practice'

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-knowledge-engineering` | Answer | Relabel `tech:capability/adr-and-ddr-practice` to "DDR practice" (id unchanged) and change its description to "Maintains the practice for recording domain decisions (DDRs) alongside specifications; ADR practice sits in Architecture decision practice (ADRs)." ... |

**Status: Agreed**

**Candidate wording:** Relabel `tech:capability/adr-and-ddr-practice` to "DDR practice" (id unchanged) and change its description to "Maintains the practice for recording domain decisions (DDRs) alongside specifications; ADR practice sits in Architecture decision practice (ADRs)." Rename stage 5 of `tech:journey/product-technology-transfer-support` to "Check of the product ontology after the transfer is released" (the use of `tech:capability/ontology-coverage-measurement` and `ontology-consistency-checking` stays). (`tech-knowledge-engineering`)

**Agreement asked of an agent that did not answer this item:** `tech-experimentation-innovation`

#### tech-064

**Question:** TD 3: what counts as a ready member left unselected for long

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-talent-development` | Answer | A "ready member left unselected for long" is a member whose readiness finding still stands (not lapsed), who is listed as available in `tech:capability/transfer-candidate-availability`, and whom no team has selected for the whole of the set period. |

**Status: Agreed**

**Candidate wording:** A "ready member left unselected for long" is a member whose readiness finding still stands (not lapsed), who is listed as available in `tech:capability/transfer-candidate-availability`, and whom no team has selected for the whole of the set period. Reaching it is reported to the Management Team through `tech:capability/advancement-and-transfer-reporting` as a count, not by name. The period is the P row `tech-089`, not set here. (`tech-talent-development`)

**Note:** The period is the P row tech-089.

#### tech-065

**Question:** TM 1: whether a replanning within the cycle needs whole-team consensus

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-team-management` | Answer | No. A replanning within the cycle needs the agreement of the members whose commitments change (through `tech:capability/responsibility-allocation`), not whole-team consensus. |

**Status: Agreed**

**Candidate wording:** No. A replanning within the cycle needs the agreement of the members whose commitments change (through `tech:capability/responsibility-allocation`), not whole-team consensus. Whole-team consensus stays for the cycle's work plan itself (precondition 3 of `team-work-planning`) and for any dispute over a replanning. (`tech-team-management`)

#### tech-067

**Question:** TM 4: which subdomain records a match and a cover arrangement ('Responsibilities & TMLUs (match) or Project management'); files say 'the team's own record'

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-team-management` | Answer | Confirm "the team's own record" for a match and a cover arrangement. |

**Status: Agreed**

**Candidate wording:** Confirm "the team's own record" for a match and a cover arrangement. The capabilities keep their homes: `commitment-matching` runs in Project management (Team Management 5); `responsibility-cover-planning` sits in Responsibilities & TMLUs (cover in a long absence). No subdomain holds a separate record. (`tech-team-management`)

#### tech-069

**Question:** Edge type between `commitment-matching` and `team-work-planning` ('precedes or triggers') (TM 5)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-team-management` | Answer | `tech:capability/team-work-planning` `triggers` `tech:capability/commitment-matching`. |

**Status: Agreed**

**Candidate wording:** `tech:capability/team-work-planning` `triggers` `tech:capability/commitment-matching`. (`tech-team-management`)

#### tech-070

**Question:** Technical `placed-person-admission` realization: 'build' (team register) chosen by the owning agent, not reviewed by Component sourcing

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Build: `tech:capability/placed-person-admission` is realized in the team register Durion builds. |
| `tech-team-management` | Answer | Realization of `tech:capability/placed-person-admission`: build, as part of the team register Durion builds, in the same application as the other Membership & hiring capabilities. |

**Status: Agreed**

**Candidate wording:** `tech:capability/placed-person-admission` is realized as build, in the team register Durion builds, in the same application as the other Membership & hiring capabilities (`tech-architecture-standards`, `tech-team-management`).

#### tech-071

**Question:** Technical decisions that name no exact change: innovation-path stages added to `off-boarding-automation-release`; stage 2 gap of `generator-fault-correction`; stage 1 use in `agent-evaluation-tooling-release`; trial and missed-ambiguity test in `domain-agent-method-release` (AAE 8, 11, 2, 5, 10)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-ai-agent-engineering` | Answer | Write these changes. |

**Status: Agreed**

**Candidate wording:** Write four journey changes: (1) in `tech:journey/off-boarding-automation-release`, after stage 4 (privacy check) insert "Validation beyond the originating team" (uses `tech:capability/cross-context-validation`) and "Reuse readiness, licence check and component intake" (uses `tech:capability/reuse-readiness-assessment`, `tech:capability/vendor-and-licence-assessment`, `tech:capability/component-intake`), keep the release stage, and append "Documentation and adoption support" (uses `tech:capability/adoption-documentation`, `tech:capability/component-adoption-support`) before the Product Team fitting stage; (2) the stage 2 gap of `tech:journey/generator-fault-correction` becomes "Whether an over-granting mapping is a security incident is decided by Business Support's Security operations & incident response on triage; the Technical Team only refers it (AAE 3). The classification rule is not recorded."; (3) stage 1 of `tech:journey/agent-evaluation-tooling-release` becomes "Intake of the criteria the Product Team supplies", with no use of `agent-requirements-drafting`; (4) in `tech:journey/domain-agent-method-release`, after stage 4 add "Missed-ambiguity test of the ambiguity-detection method" (uses `tech:capability/ambiguity-detection`), make the approval of a version wait on it, and reword the stage 5 gap as in tech-041 (`tech-ai-agent-engineering`).

**Note:** The roles named in the answer are Proposal wording, not agreed roles; the stage 5 gap wording depends on tech-041, which is Divergent.Four further changes are in the answer; its needs-agreement list names four other Technical agents.

**Agreement asked of an agent that did not answer this item:** `bss-data-management-security`, `tech-architecture-standards`, `tech-experimentation-innovation`, `tech-knowledge-engineering`

#### tech-072

**Question:** Roles in stage 3 of `architecture-decision-recording`; a stage between 4 and 5 of `certification-and-external-audit`; the journeys in which `component-maintenance-and-release` is replaced (A&S 2, 6, 10)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | (a) Stage 3 roles: an R row (tech-094), not answered here. |

**Status: Agreed**

**Candidate wording:** (a) Stage 3 roles: an R row (tech-094), not answered here. (b) `mgmt:journey/certification-and-external-audit`: add a stage between 4 and 5 named "Advice on the technical effect of a standards exception" that uses `tech:capability/standards-exception-advice` (roles are an R row). Needs agreement from `mgmt-shared-operations`. (c) No change to `tech:journey/shared-component-lifecycle`: it releases embedded components, which stay in `component-maintenance-and-release`. The journeys that release tooling products do not embed are changed by the owners of AAE 8, AAE 11 and DPT 4 (`tech-ai-agent-engineering`, `tech-delivery-practices-tooling`). (`tech-architecture-standards`)

**Note:** Part (a) (stage 3 roles) is the R row tech-094; part (b) needs `mgmt-shared-operations`.

**Agreement asked of an agent that did not answer this item:** `mgmt-shared-operations`

#### tech-075

**Question:** DPT 3: lessons of `release-and-roll-back-practice` left unchanged because the decision covers reliability incidents only

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-delivery-practices-tooling` | Answer | Yes. A lesson from a release or roll-back incident goes directly into `tech:capability/release-and-roll-back-practice` as an input, the same route DPT 3 gives for reliability incidents, with no Product Team innovation intake. |

**Status: Agreed**

**Candidate wording:** Yes. A lesson from a release or roll-back incident goes directly into `tech:capability/release-and-roll-back-practice` as an input, the same route DPT 3 gives for reliability incidents, with no Product Team innovation intake. It arrives on the existing DevOps row "pipeline tooling, CI checks", marked two-way ("lessons from release incidents back"). Needs agreement from `pt-product-development`. (`tech-delivery-practices-tooling`)

**Agreement asked of an agent that did not answer this item:** `pt-product-development`

#### tech-077

**Question:** A&S 11 consultation: link from Reliability & observability practices to Reference architectures & patterns (the output runs against a one-way row 'observability patterns')

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Make the row two-way: Reliability & observability practices -> Reference architectures & patterns (consultation by the Observability tooling engineer on patterns) as well as the existing direction (observability patterns and notice of withdrawal out of ... |
| `tech-delivery-practices-tooling` | Answer | Yes, make the row two-way. |

**Status: Agreed**

**Candidate wording:** Make the row between Reliability & observability practices and Reference architectures & patterns two-way, adding the return flow "consultation on a pattern by the Observability tooling engineer role, before it is approved" to the existing direction (observability patterns and notice of withdrawal) (`tech-architecture-standards`, `tech-delivery-practices-tooling`).

#### tech-078

**Question:** A&S 14: being told of a late method is not extended to late tooling (`mandatory-change-tooling` open question 8)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `tech-architecture-standards` | Answer | Extend: when mandatory change tooling is late, Shared services management is told on the same row as for a late method. |
| `tech-delivery-practices-tooling` | Answer | Extend: when the tooling for a mandatory change (`tech:capability/mandatory-change-tooling`) cannot be ready by the date, Shared services management is told, as it is for a late method. |

**Status: Agreed**

**Candidate wording:** Extend: when the tooling for a mandatory change (`tech:capability/mandatory-change-tooling`) cannot be ready by the date, Shared services management is told on the same row as for a late method, and open question 8 of that contract is closed; the tooling still binds only if approved as a standard (`tech-architecture-standards`, `tech-delivery-practices-tooling`).

**Agreement asked of an agent that did not answer this item:** `mgmt-shared-operations`

### Durion Product Team (agents `pt-*`) (22)

#### pt-002

**Question:** Which subdomain is the source of the tool input 'the team's recorded consensus to switch' on release-deployment (the tool design uses `pt:domain/management` because no subdomain was named; Consensus decisions & escalation is the likely one)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Answer | The source of "the team's recorded consensus to switch" is Consensus decisions & escalation (`pt:subdomain/consensus-decisions-escalation`); change the tool input's source from `pt:domain/management` to that subdomain. |
| `pt-product-development` | Answer | The source of the tool input "the team's recorded consensus to switch" on `release-deployment` is `pt:subdomain/consensus-decisions-escalation`; replace `pt:domain/management` with it in the tool design. |

**Status: Agreed**

**Candidate wording:** The source of the tool input "the team's recorded consensus to switch" on release-deployment is `pt:subdomain/consensus-decisions-escalation`, replacing `pt:domain/management` in the tool design (`pt-management`, `pt-product-development`).

#### pt-006

**Question:** What happens to handed-over evidence whose source is later withdrawn

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-ontology` | Answer | Withdrawing a source never changes evidence already handed over by `pt:capability/evidence-handoff`. |

**Status: Agreed**

**Candidate wording:** Withdrawing a source never changes evidence already handed over by `pt:capability/evidence-handoff`. The withdrawal is recorded in Catalog version history as a note on the evidence's provenance ("source withdrawn on <date>"), and the Catalog steward is told. Any accepted catalog entry that cites that evidence goes to `pt:capability/rule-correctness-review`; it changes only through the normal approval and version route, by team consensus where meaning changes. The code `pt.undecided.catalog-entries-on-withdrawn-source` then points to this route. Technical's Knowledge Engineering takes part only if the source sits in the shared model registry. (`pt-product-ontology`)

#### pt-010

**Question:** Whether the product research repository needs a catalog entry of its own (the store named in `research-privacy-safeguards` has none)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | The product research repository gets no catalog entry of its own. `research-privacy-safeguards` names it once, as Conflict 24 says, and a glossary term "product research repository" (held by Product design & UX) is added to the Product Team glossary. |
| `pt-product-ontology` | Answer | No catalog entry of its own. The product research repository is described once, inside `pt:catalog/capability/research-privacy-safeguards` (closing open question 7 and the "where" half of open question 8). |

**Status: Agreed**

**Candidate wording:** The product research repository gets no catalog entry of its own; it is described once in `research-privacy-safeguards` (`pt-product-ontology`, `pt-product-development`); `pt-product-development` alone adds a glossary term "product research repository" held by Product design & UX.

#### pt-021

**Question:** The row for an above-limit signature request is not in the context map, and whether it needs the team's consensus is not recorded

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-go-to-market` | Answer | The row exists (see bss-017), so none is added. The team's consensus is not needed to send an above-limit contract as such. |
| `pt-management` | Answer | Draw the row PT Sales & customer contracts to MGMT Strategy & governance (Governance): a request to sign a contract above the published signature limit, sent from Signature routing. |

**Status: Divergent**

**Options (no recommendation):** A (`pt-go-to-market`): the row exists (see bss-017), so none is added; the team's consensus is needed only where the contract already needs it (a price or plan outside what the team agreed, GTM 6; a commitment of capacity, GTM 15). B (`pt-management`): draw the row Product Team Sales & customer contracts to Management Strategy & governance (Governance), a request to sign a contract above the published signature limit, sent from Signature routing; no consensus is needed before sending, only where the request would change a team rule.

**Note:** Both answers agree that no consensus is needed to send the request as such.

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

#### pt-028

**Question:** Whether the team's financial-risk input to the team risk report stands on the Team finance steward's approval alone or needs the team's consensus (the report itself is consensus-approved)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Answer | The financial-risk input stands on the approval of `pt:role/team-finance-steward` alone. |
| `pt-management` | Answer | The financial-risk input stands on the Team finance steward's approval alone; no separate consensus on the input. |

**Status: Agreed**

**Candidate wording:** The financial-risk input to the team risk report stands on the approval of `pt:role/team-finance-steward` alone, with no separate consensus on the input; the team's consensus approves the whole report (`pt-finance`, `pt-management`).

#### pt-030

**Question:** Edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting`, and a Product succession & continuity to Project management row for the residual key-person dependency

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Answer | Yes. Add the edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting`, and draw the row PT Product succession & continuity to PT Project management: the residual key-person dependency and continuity input, as aggregates. |
| `pt-product-evolution` | Answer | Yes. |

**Status: Agreed**

**Candidate wording:** Add the edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting` and draw the row Product succession & continuity to Project management for the residual key-person dependency (aggregate, no personal data) (`pt-management`, `pt-product-evolution`).

#### pt-031

**Question:** A Team budget & P&L to Project management row for the financial risk report

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Answer | Draw the row: Team budget & P&L to Project management, "financial risk report, an input to the team's risk report". |
| `pt-management` | Answer | Yes, draw the row PT Team budget & P&L to PT Project management: the team's financial risk report, an internal input to the team risk report. |

**Status: Agreed**

**Candidate wording:** Draw the row Product Team Team budget & P&L to Project management, "financial risk report, an input to the team's risk report" (`pt-finance`, `pt-management`).

#### pt-032

**Question:** Whether `financial-risk-reporting` keeps its `relates_to` edge to `mgmt:subdomain/enterprise-risk` ('destination of the team's financial risk')

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Answer | Remove the `relates_to` edge from `pt:capability/financial-risk-reporting` to `mgmt:subdomain/enterprise-risk`. |

**Status: Agreed**

**Candidate wording:** Remove the `relates_to` edge from `pt:capability/financial-risk-reporting` to `mgmt:subdomain/enterprise-risk`. Also remove its `precedes` edge to `mgmt:capability/enterprise-risk-register`. Both are replaced by the `precedes` edge to `pt:capability/team-risk-reporting`. The Enterprise risk link belongs to the team report. (`pt-finance`)

#### pt-043

**Question:** Mode and provider of `pt:capability/go-live-readiness-check`, so that a tool design can be written

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | `pt:capability/go-live-readiness-check`: mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. |

**Status: Agreed**

**Candidate wording:** `pt:capability/go-live-readiness-check`: mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. The checks run automatically (the recovery rehearsal has passed, monitoring works); a role approves the go-live. Component sourcing gives the realization proposal. (`pt-product-development`)

#### pt-046

**Question:** Mode and provider of `pt:capability/vendor-data-recovery`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | `pt:capability/vendor-data-recovery` (stays in DevOps): mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. |

**Status: Agreed**

**Candidate wording:** `pt:capability/vendor-data-recovery` (stays in DevOps): mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. The export and transfer are scripted and AI maps the data; a role approves the result before the team leaves the vendor. (`pt-product-development`)

#### pt-052

**Question:** Which SRE capability confirms a plan's service levels, and the edge from it to `pt:capability/plan-and-subscription-design`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-go-to-market` | Answer | Add one candidate capability in SRE, `pt:capability/plan-service-level-confirmation` (label "Plan service level confirmation", `part_of` `pt:subdomain/sre`), and the typed edge `pt:capability/plan-and-subscription-design` `requires` ... |
| `pt-product-development` | Answer | `pt:capability/reliability-monitoring` (SRE) confirms that a plan's service levels can be kept, as an input to the team's consensus on a plan: add the edge `pt:capability/reliability-monitoring` `precedes` `pt:capability/plan-and-subscription-design`, and a ... |

**Status: Divergent**

**Options (no recommendation):** A (`pt-go-to-market`): add a candidate capability `pt:capability/plan-service-level-confirmation` in `pt:subdomain/sre` and the edge `plan-and-subscription-design` requires it; `reliability-monitoring` stays as is. B (`pt-product-development`): `pt:capability/reliability-monitoring` (SRE) confirms that a plan's service levels can be kept; add the edge `reliability-monitoring` precedes `plan-and-subscription-design` and a row SRE to Pricing & subscriptions, resting on `recovery-exercising` and the team's recorded targets where there are no measurements yet.

#### pt-053

**Question:** Which Product engineering capability assesses an imposed change, and stage 2 of `pt:journey/external-change-into-roadmap` (still uses Change impact tracing)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | A new candidate capability `pt:capability/imposed-change-assessment`, `part_of` `pt:subdomain/product-engineering`, mode AI-assisted, provider in-house, which assesses an imposed change (a mandatory cross-team change, a retired standard, an ending AI model) ... |
| `pt-product-evolution` | Answer | Add one new candidate capability in Product engineering, `pt:capability/imposed-change-assessment` ("Imposed change assessment": assessing what a mandatory change, a retired standard or an ending AI model affects in the product, and reporting it to Roadmap ... |
| `pt-product-ontology` | Stand aside | Which Product engineering capability assesses an imposed change, and stage 2 of `pt:journey/external-change-into-roadmap`, are Product engineering and Product roadmap & improvement matters. |

**Status: Agreed**

**Candidate wording:** Add the candidate capability `pt:capability/imposed-change-assessment` in `pt:subdomain/product-engineering`, which assesses an imposed change and reports to Roadmap prioritization; stage 2 of `pt:journey/external-change-into-roadmap` uses it instead of `pt:capability/change-impact-tracing` (`pt-product-development`, `pt-product-evolution`; `pt-product-ontology` stands aside). `pt-product-development` adds mode ai-assisted, provider in-house and the edge `requires` `change-impact-tracing`; `pt-product-evolution` adds owner `pt:role/product-engineer`, the use of `pt:capability/production-ai-agent-oversight` at stage 2 and the edge `precedes` `pt:capability/roadmap-prioritization`.

**Note:** The two answers differ in which edges they add; none contradicts the other.

#### pt-054

**Question:** Which Product engineering capability passes the model change notice (the notice is carried provisionally in `live-product-maintenance`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Answer | Confirm `pt:capability/live-product-maintenance` as the Product engineering capability that passes the model change notice to Purchasing & outside services. |
| `pt-product-development` | Answer | Confirm `pt:capability/live-product-maintenance` as the capability that passes the model change notice on (to Purchasing & outside services and SRE). |

**Status: Agreed**

**Candidate wording:** Confirm `pt:capability/live-product-maintenance` as the Product engineering capability that passes the model change notice (to Purchasing & outside services, and SRE per `pt-product-development`), dropping "provisional" (`pt-finance`, `pt-product-development`).

#### pt-055

**Question:** Which Product Team capability sends the funding request to Product portfolio management (operating-budget-planning and budget-tracking-and-variance carry it for now)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Answer | No new capability. `pt:capability/budget-tracking-and-variance` sends the funding request for a running team's shortfall. |

**Status: Agreed**

**Candidate wording:** No new capability. `pt:capability/budget-tracking-and-variance` sends the funding request for a running team's shortfall. `pt:capability/operating-budget-planning` sends it for a new product's first budget. Both send it to Product portfolio management, and both stop carrying it as "for now". (`pt-finance`)

**Agreement asked of an agent that did not answer this item:** `mgmt-team-management`

#### pt-059

**Question:** Which capability confirms that the receivers are ready in a product hand-over (Continuity steward or Portfolio steward)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Stand aside | Which capability confirms the receivers are ready in a product hand-over is Product continuity planning's matter; I leave it to `pt-product-evolution` (Continuity steward or Portfolio steward). |
| `pt-product-evolution` | Answer | The capability that confirms that the receivers are ready is `pt:capability/product-handover` (Product succession & continuity): its operation records a person's confirmation on the four conditions of PE 14. |

**Status: Agreed**

**Candidate wording:** The capability that confirms that the receivers are ready is `pt:capability/product-handover` (Product succession & continuity): its operation records a person's confirmation on the four conditions of PE 14. The Management Team's Product portfolio management only records that the transfer is complete (Legal 12), through `pt:journey/product-transfer`, stage 7. Which role holds the confirmation (Continuity steward or Portfolio steward) stays a role question, parked. (`pt-product-evolution`)

**Note:** `pt-management` stands aside; which role holds the confirmation stays a parked role question (kind R).

#### pt-071

**Question:** New label for `pt:capability/billing-service-configuration` (decision gives only an example, 'Agreed price and plan handover'), with its description and mode reason

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-go-to-market` | Answer | Label: "Agreed price and plan handover" (id `pt:capability/billing-service-configuration` unchanged). |

**Status: Agreed**

**Candidate wording:** Label: "Agreed price and plan handover" (id `pt:capability/billing-service-configuration` unchanged). Description: keep the current description. Mode reason (**Proposal**): "AI assembles the agreed prices and plans into the handover; a role approves each handover because a wrong handover misbills customers, and the receiving side does not re-check the price." Mode and provider unchanged. (`pt-go-to-market`)

#### pt-093

**Question:** Source subdomain of trial funding to Local innovation (Profit participation allocation or Team budget & P&L)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Already settled | The source depends on timing. Once a profit share exists, trial funding comes from the R&D share (Profit participation allocation, `r-d-fund-allocation`). |
| `pt-product-evolution` | Answer | Two source rows into Local innovation (trial funding), following PE 6: from Profit participation allocation, "R&D share committed to a trial (once a profit share exists)", and from Team budget & P&L, "operating budget committed to a trial (until a profit ... |

**Status: Agreed**

**Candidate wording:** Draw both source rows into Local innovation (trial funding), with the condition: from Profit participation allocation (`r-d-fund-allocation`), the R&D share committed to a trial once a profit share exists, and from Team budget & P&L, the operating budget committed to a trial until a profit share exists (`pt-finance`, `pt-product-evolution`).

**Note:** `pt-finance` answers Already settled (Product Evolution 6).

#### pt-096

**Question:** Agreement of pt-product-evolution for the context-map rows for account health (aggregated to Product roadmap & improvement) and feedback outcomes (to customers through Customer success & accounts and Customer support)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-customer-experience` | Answer | Customer Experience agrees to both rows. (1) Account health goes from Customer success & accounts (`pt:capability/account-health-monitoring`) to Product roadmap & improvement, aggregated and without personal data. |
| `pt-product-evolution` | Answer | `pt-product-evolution` agrees to both rows. (1) Customer success & accounts to Product roadmap & improvement: account health, aggregated, without personal data. |

**Status: Agreed**

**Candidate wording:** Draw both rows in the Product Team context map: account health from Customer success & accounts (`pt:capability/account-health-monitoring`) to Product roadmap & improvement, aggregated and without personal data; and feedback outcomes (`pt:capability/feedback-loop-closure`) to customers through Customer success & accounts and Customer support, never from Product roadmap & improvement directly (`pt-customer-experience`, `pt-product-evolution`).

#### pt-108

**Question:** When training's accessibility check is made (before approval or at launch readiness) (CE 11)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-customer-experience` | Answer | The accessibility check of training is made at the approval of the training material, before launch readiness. |

**Status: Agreed**

**Candidate wording:** The accessibility check of training is made at the approval of the training material, before launch readiness. Training is not released to customers (`pt:capability/customer-training-delivery`) until that check has passed with the Technical Team's accessibility practice guidance. It uses the same point as help content and the same guidance row (CE 11) and the same code `pt.not-ready.help-content-accessibility-not-checked`, widened in meaning to training material. (`pt-customer-experience`)

#### pt-109

**Question:** Whether the billing setup is a condition of launch readiness (GTM 10); and which capability confirms sales readiness and support readiness (no capability is named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-customer-experience` | Answer (in part) and Stand aside (in part) | **Support readiness (my side).** Proposal: add a candidate capability `pt:capability/support-launch-readiness-confirmation` in Customer support, which confirms explicitly that the support service design is agreed ... |
| `pt-go-to-market` | Answer | Yes: the handover of agreed prices and plans being accepted by Revenue collection & billing operations is a condition of **sales readiness** for a launch that sells, not a fourth area. |

**Status: Agreed**

**Candidate wording:** The billing setup is a condition of sales readiness for a launch that sells: the handover of agreed prices and plans must be accepted by Revenue collection & billing operations (`pt-go-to-market`); sales readiness is confirmed by the new candidate capability `pt:capability/sales-readiness-confirmation` in `pt:subdomain/sales-customer-contracts`, which `product-launch-coordination` requires (`pt-go-to-market`); support readiness is confirmed by the new candidate capability `pt:capability/support-launch-readiness-confirmation` in Customer support, reached through `pt:journey/release-education-readiness`, and education readiness is already confirmed by `pt:capability/user-guide-and-he...` (`pt-customer-experience`).

#### pt-111

**Question:** What the Product Team does with a vendor failure notice in Product continuity planning (PE 11, Product Development 11: no guarantee or scenario stated); `pt.undecided.team-side-without-members` stays

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | When Product continuity planning receives a vendor failure notice, it records the notice against the plan, reviews the sections of the plan that depend on the vendor (using the vendor services SRE publishes), and puts to the team's consensus whether to start ... |
| `pt-product-evolution` | Answer | Product continuity planning (`pt:capability/product-continuity-planning`) records a vendor failure notice from Reliability monitoring (SRE) against the matching vendor dependency in the continuity plan and marks the plan as needing review; the Continuity ... |

**Status: Divergent**

**Options (no recommendation):** A (`pt-product-development`): on a vendor failure notice, Product continuity planning records it against the plan, reviews the sections that depend on the vendor, and puts to the team's consensus whether to start exit planning; exit planning and the vendor stay in Purchasing & outside services; one guarantee and one scenario state this. B (`pt-product-evolution`): `pt:capability/product-continuity-planning` records the notice against the matching vendor dependency and marks the plan as needing review; the Continuity steward updates the plan between reviews without waiting for consensus and the next periodic review takes the change to the team's consensus; where the team leaves the vendor the plan hands over to `pt:capability/team-vendor-exit-planning`; one guarantee and one scenario. Both keep `pt.undecided.team-side-without-members`.

**Agreement asked of an agent that did not answer this item:** `pt-finance`

#### pt-123

**Question:** Domain map open question 7b: what follows when a planned hire does not fit the budget (the result of the team's own check binds; nothing is recorded about what the team does next)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-finance` | Already settled | The outcome follows Finance 9. Budget tracking records a deferral or refusal. |
| `pt-management` | Already settled | After "does not fit": the hiring journey ends and the team may start again from the need; a shortfall is made known by Budget tracking and a deferral or refusal recorded; a revised draft budget goes to the team's consensus; extra funding is a separate funding ... |

**Status: Settled already**

**Settled by:** After "does not fit": Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit (Product Team decisions-steward-survey Finance 9 and Management 2; Management decisions of 5 December 2026) (`pt-finance`, `pt-management`).

### Owned by the Management Team (17)

#### mgmt-055

**Question:** What follows when a vendor every product depends on passes the checks but will not sign on acceptable terms.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Stand aside | Left to `mgmt-shared-operations` (holds the contract and signs, decision P4) and `tech-architecture-standards`. |
| `mgmt-shared-operations` | Answer | A vendor every product depends on that passes the checks but will not sign on acceptable terms is handled in `mgmt:capability/shared-vendor-contract-ownership` (Procurement). |
| `tech-architecture-standards` | Answer | For a vendor every product depends on that passes the checks but will not sign on acceptable terms, the return goes to the Technical Team on the same existing row, as "returned: terms not agreed", and `tech:capability/shared-vendor-selection` re-recommends. |

**Status: Agreed**

**Candidate wording:** For a vendor every product depends on that passes the checks but will not sign on acceptable terms, Procurement records "returned: terms not agreed" and the return goes to the Technical Team on the same existing row as a failed check; `tech:capability/shared-vendor-selection` re-recommends and the earlier recommendation stands as "returned" until `build-or-buy-evaluation` confirms or changes it (`mgmt-shared-operations`, `tech-architecture-standards`).

#### mgmt-056

**Question:** Whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, or a Finance & Investor Relations capability is added.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Stand aside | Whether `mgmt:capability/outside-counsel-instruction` is widened or a Finance & Investor Relations capability is added is for `mgmt-finance-investor-relations` (with `mgmt-risk-compliance`). |
| `mgmt-finance-investor-relations` | Answer | Do not widen `mgmt:capability/outside-counsel-instruction`. |
| `mgmt-risk-compliance` | Stand aside | Left to `mgmt-finance-investor-relations` (owner) with `bss-legal`. For the record, Risk & Compliance's side: keep `mgmt:capability/outside-counsel-instruction` for disputes and inquiries only, and add no Disputes & claims duty for financings. |

**Status: Agreed**

**Candidate wording:** Do not widen `mgmt:capability/outside-counsel-instruction`; add `mgmt:capability/financing-counsel-instruction` ("Financing counsel instruction") in `mgmt:subdomain/capital-planning`, mode ai-assisted, provider in-house, triggering `mgmt:capability/corporate-purchasing` (`mgmt-finance-investor-relations`; `bss-legal` and `mgmt-risk-compliance` stand aside, with `mgmt-risk-compliance` keeping the capability for disputes and inquiries only).

**Agreement asked of an agent that did not answer this item:** `mgmt-shared-operations`

#### mgmt-057

**Question:** Overlap between the instructing subdomain's link and Governance's "advice and drafting for transactions" row.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Stand aside | Which Governance row governs a financing is Governance's. |
| `mgmt-finance-investor-relations` | Stand aside | Left to `mgmt-strategy-governance`. |
| `mgmt-strategy-governance` | Answer | Governance's context-map row 187 (External legal counsel to Governance) is reworded to "Legal advice; advice and drafting for company-level transactions and product sales (not financings, which are instructed by the one named Finance & Investor Relations ... |

**Status: Agreed**

**Candidate wording:** Governance's context-map row 187 (External legal counsel to Governance) is reworded to "Legal advice; advice and drafting for company-level transactions and product sales (not financings, which are instructed by the one named Finance & Investor Relations subdomain, rows 214 to 216)". Governance never instructs financing counsel. The board's resolution and certified vote for a financing stay in Governance (`mgmt:capability/shareholder-vote-administration` is in Finance & Investor Relations; board resolution recording is `mgmt:capability/corporate-records-keeping`). (`mgmt-strategy-governance`)

#### mgmt-058

**Question:** Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`: "No capability covers Legal's advice on financing documents; the nearest, bss:capability/legal-constraint-explanation, is framed for a team's own work and is not widened. |
| `mgmt-finance-investor-relations` | Answer | Reword the stage 5 `gap` of `mgmt:journey/capital-raise` to: "Legal advises on request through bss:role/regulatory-advisor. |
| `mgmt-shared-operations` | Answer | Reword the stage 5 `gap` of `mgmt:journey/capital-raise` to: "No capability covers Legal's support of financing documents." Who instructs and who advises is settled, so the gap states only the missing support. |

**Status: Divergent**

**Options (no recommendation):** A (`bss-legal`): "No capability covers Legal's advice on financing documents; the nearest, bss:capability/legal-constraint-explanation, is framed for a team's own work and is not widened. Drafts and filings come from outside counsel. Signature authority for financing documents and the state securities rules that apply are not recorded." B (`mgmt-finance-investor-relations`): "Legal advises on request through bss:role/regulatory-advisor. Whether Legal drafts financing documents is open (bss.undecided.transaction-contract-support-scope). Signature authority for financing documents is not recorded." C (`mgmt-shared-operations`): "No capability covers Legal's support of financing documents."

#### mgmt-060

**Question:** Tool operation, verb or event for returning a failed vendor to the Technical Team.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | No new event. Add one `record` operation to `mgmt:capability/supplier-risk-and-exit-planning`, `record-vendor-return` (Procurement records the return, the failed check or the terms not agreed, and why). |
| `tech-architecture-standards` | Answer | No new Technical operation. The return is carried on the cross-domain contract between Procurement and Shared vendor selection and received by the existing re-recommendation path of `shared-vendor-selection`. |

**Status: Agreed**

**Candidate wording:** No new event and no new Technical operation: add the record operation `record-vendor-return` to `mgmt:capability/supplier-risk-and-exit-planning` (`mgmt-shared-operations`), and carry the return on the cross-domain contract for the existing Procurement row to the Technical Team, received by the existing re-recommendation path of `shared-vendor-selection` (`tech-architecture-standards`).

#### mgmt-061

**Question:** Stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` uses both Team risk reporting and `pt:capability/financial-risk-reporting`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` uses `pt:capability/team-risk-reporting` only. |
| `pt-finance` | Answer | Yes. At stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle`, the Product Team's reporter becomes `pt:capability/team-risk-reporting`. |
| `pt-management` | Answer | Yes, it replaces it. At stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` the Product Team's use is `pt:capability/team-risk-reporting` only; remove that stage's `uses` of `pt:capability/financial-risk-reporting`. |

**Status: Agreed**

**Candidate wording:** At stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` the Product Team's use is `pt:capability/team-risk-reporting` only; `pt:capability/financial-risk-reporting` leaves the stage and stays an input to the team report (`mgmt-risk-compliance`, `pt-finance`, `pt-management`).

#### mgmt-062

**Question:** How the graph shows a declined placement returning from the admission stage to the placement decision in `mgmt:journey/technical-team-placement`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | No new edge or property type. |
| `tech-talent-development` | Answer | No change to the schema and no new edge type. The graph does not draw a return. |
| `tech-team-management` | Stand aside | The graph has no field for a return path; whether a new edge or property type is added is for `mgmt-human-resources` and Standards. |

**Status: Agreed**

**Candidate wording:** No new edge or property type: the graph keeps `mgmt:journey/technical-team-placement` linear and the declined return is stated in stage text (`mgmt-human-resources`: reword the stage 2 gap so a decline returns the person to stage 1, further asks following the repeat-ask rule L2; `tech-talent-development`: a stage note in both journeys that a decline starts nothing and a further ask must state what has changed; `tech-team-management` stands aside, no new type needed).

**Note:** The two stage-text wordings differ; the answers do not contradict.

#### mgmt-063

**Question:** Edge type between `mgmt:capability/technical-team-placement` and `tech:capability/placed-person-admission`.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Keep one typed pair and drop the generic edge. |
| `tech-team-management` | Answer | Keep the Technical edge `triggers` (admission to placement, a decline returns the uncompleted placement). |

**Status: Agreed**

**Candidate wording:** Keep the Technical edge `tech:capability/placed-person-admission` triggers `mgmt:capability/technical-team-placement`; on the Management side draw `mgmt:capability/technical-team-placement` precedes `tech:capability/placed-person-admission` in place of its `relates_to` (`mgmt-human-resources`); `tech-team-management` needs neither Management edge changed.

#### mgmt-073

**Question:** Link from the Business Support security subdomain that holds the vendor checks to Procurement.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The subdomain holding the vendor checks is **Security policy & risk**. |
| `bss-people-enablement` | Answer | The Business Support subdomain that holds the vendor checks is `bss:subdomain/security-policy-risk`. |
| `mgmt-shared-operations` | Answer | Two links into Procurement, "Vendor security and privacy check results": from `bss:subdomain/security-policy-risk` (the security check) and from `bss:subdomain/privacy-data-protection` (the privacy check). |

**Status: Agreed**

**Candidate wording:** Two links into Procurement, from `bss:subdomain/security-policy-risk` (the security check) and from `bss:subdomain/privacy-data-protection` (the privacy check), carrying the vendor security requirements and the assessment result before the buying choice as advice and not an approval gate; they replace the existing row from "Business Support Team" (`bss-data-management-security`, `bss-people-enablement`, `mgmt-shared-operations`).

**Note:** `mgmt-shared-operations` alone adds the privacy-data-protection link.

#### mgmt-076

**Question:** Technical Team's "Service agreements" row and its cross-domain contract.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-service-management` | Stand aside (my side given) | The Technical subdomain that is the party to the "Service agreements" row is for `tech-experimentation-innovation`. |
| `mgmt-shared-operations` | Answer | The Technical party to a service agreement is the subdomain that provides the service. |
| `tech-experimentation-innovation` | Answer | The Technical Team's party to the "Service agreements" row and its cross-domain contract is the subdomain Packaging & dissemination (`tech:subdomain/packaging-dissemination`), through `tech:capability/technical-service-offering`; the cross-domain contract ... |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-shared-operations`): the Technical party is the subdomain that provides the service: `tech:subdomain/technology-research-experiments` for research, `tech:subdomain/tools-development-sandboxes` for tools, the owning subdomain for a method (for example `tech:subdomain/technology-portability-migration-methods`), with one cross-domain contract. B (`tech-experimentation-innovation`): the party is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering`, and the cross-domain contract names that capability as the Technical side. (`bss-service-management` stands aside: the Technical subdomain is for `tech-experimentation-innovation`.)

#### mgmt-078

**Question:** Talent acquisition as the receiving Human Resources subdomain for the applicant record.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Confirm. Talent acquisition (capability `mgmt:capability/new-hire-intake`) is the receiving subdomain: the applicant record moves straight from Business Support's Candidate screening support to it on a new context-map row, as the Product Team decided. |
| `pt-management` | Answer | Confirm: Talent acquisition (`mgmt:subdomain/talent-acquisition`) is the Human Resources subdomain that receives the selected person's applicant record. |

**Status: Agreed**

**Candidate wording:** Talent acquisition (`mgmt:subdomain/talent-acquisition`, through `mgmt:capability/new-hire-intake`) is the Human Resources subdomain that receives the selected person's applicant record, directly from Candidate screening support on a new context-map row (`mgmt-human-resources`, `pt-management`).

#### mgmt-079

**Question:** Sender of the non-return notice: leave administration or Employment & separation.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Already settled | Payroll & benefits (leave administration) is the sender of the non-return notice to the team: it tells the team, fact only, at the start of a long absence and at return. |
| `pt-management` | Answer | Employment & separation (`mgmt:subdomain/employment-separation`) sends the non-return notice to the team, fact only, never the reason. |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-human-resources`, Already settled by Management DSS "Human Resources 16"): Payroll & benefits (leave administration) sends the non-return notice, fact only, at the start of a long absence and at return; Employment & separation only records the non-return. B (`pt-management`, Answer): Employment & separation (`mgmt:subdomain/employment-separation`) sends the non-return notice, never the reason, and Payroll & benefits sends the start-of-absence and return notices; draw the row Employment & separation to Product Team Responsibilities & TMLUs.

**Note:** The register already doubts the T kind (open-register README, "Rows whose kind is in doubt").

#### mgmt-080

**Question:** Which Management subdomain owns `people-risk-reported-in-aggregate-only`, the policy anonymised patterns follow.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Stand aside | Left to `mgmt-risk-compliance`. Information only: the policy's graph nodes name Organizational well-being and Enterprise risk, and CA 11 only needs the owner to be a Management subdomain. |
| `mgmt-risk-compliance` | Answer | `mgmt:policy/people-risk-reported-in-aggregate-only` is owned by `mgmt:subdomain/enterprise-risk`. |

**Status: Agreed**

**Candidate wording:** `mgmt:policy/people-risk-reported-in-aggregate-only` is owned by `mgmt:subdomain/enterprise-risk`. Organizational well-being, Compliance (`government-inquiry-response`) and Business Support's anonymised pattern sharing are bound by it, not owners. (`mgmt-risk-compliance`)

**Note:** `bss-coaching-advice` stands aside and gives the graph nodes as information only.

**Agreement asked of an agent that did not answer this item:** `mgmt-human-resources`

#### mgmt-082

**Question:** Secondary mode of `workplace-user-support`, and the rule that AI-autonomous capabilities allow only review after effect.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Stand aside | Left to `mgmt-shared-operations`, with `mgmt-finance-investor-relations`. |
| `mgmt-finance-investor-relations` | Stand aside | Left to `mgmt-shared-operations`. |
| `mgmt-shared-operations` | Answer | Split the item. (a) Confirm the secondary modes `ai-assisted` and `ai-led-human-approved` for `mgmt:capability/workplace-user-support`, with `ai-autonomous` primary. |

**Status: Agreed**

**Candidate wording:** Split the item. (a) Confirm the secondary modes `ai-assisted` and `ai-led-human-approved` for `mgmt:capability/workplace-user-support`, with `ai-autonomous` primary. (b) Keep the rule that an AI-autonomous capability allows review only after effect for reversible, inward effects. A person's confirmation before an irreversible or outward effect (disposal, payment, account closure, device wipe) is shown as the `ai-led-human-approved` secondary mode, with an approve operation before the effect. (`mgmt-shared-operations`)

#### mgmt-086

**Question:** Which Management subdomain uses Business Support's analytics methods.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-marketing-analytics-enablement` | Answer | Management's use of Business Support's analytics methods and training sits in **Strategy**, as the context map already shows. |

**Status: Agreed**

**Candidate wording:** Management's use of Business Support's analytics methods and training sits in **Strategy**, as the context map already shows. Reporting standards needed company-wide go to **Standards** for approval, which is approval and not use. (`bss-marketing-analytics-enablement`)

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

#### mgmt-090

**Question:** Whether the eligibility and background-check records are part of the employee record.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The employee record holds only the **outcome** of the eligibility and background checks (verified, cleared or not). |
| `mgmt-human-resources` | Answer | No for the evidence. The employee record holds employment facts only: that eligibility was verified, when, and whether each published condition was met. |

**Status: Agreed**

**Candidate wording:** The employee record holds only employment facts (the outcome of the eligibility and background checks: verified, when, and whether each published condition was met); the verification documents and check reports are not copied into it and stay in a restricted store inside Human Resources, held by Employment & separation, under the retention schedule of Records management & retention (`mgmt-human-resources`, `bss-data-management-security`).

#### mgmt-098

**Question:** Technical Team's proposals for the contract template, the error scheme and the graph types.

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Standards takes the three proposals as three separate decisions, each by Management Team consensus with the CTO's agreement, after the check against Business Support's security policies and Compliance's obligations. |
| `tech-architecture-standards` | Stand aside | Whether Standards approves, changes or declines the contract template, error scheme and graph types is Management's decision. |
| `tech-knowledge-engineering` | Stand aside | Left to `mgmt-shared-operations` (Standards) to approve, change or decline. |

**Status: Agreed**

**Candidate wording:** Standards takes the three proposals as three separate decisions, each by Management Team consensus with the CTO's agreement, after the check against Business Support's security policies and Compliance's obligations. Recommended: approve the contract template and the error scheme as Technical Team proposals, with changes listed by the consensus. Approve the graph types after `tech-knowledge-engineering` confirms that `ontologies/_schemas/README.md` and the JSON Schema agree. Until then each stays a proposal, not an approved standard. (`mgmt-shared-operations`)

**Note:** `tech-architecture-standards` and `tech-knowledge-engineering` stand aside and state their side only.

### Owned by the Business Support Team (17)

#### bss-010

**Question:** Whether Management keeps a team-triggered service from Financial Advisory to the team (a link is not drawn today)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | No team-triggered service from Financial Advisory is drawn as a link from Payables or from Management. |
| `mgmt-finance-investor-relations` | Answer | Management's context map draws no team-triggered service from Financial Advisory to a Product Team. |

**Status: Agreed**

**Candidate wording:** No team-triggered service from Financial Advisory is drawn as a link in any map; a team's request for advice, with the spend report the team itself shares, is carried by the existing two-way row "pricing, expense, budget and funding advice" between Team budget & P&L and Pricing, budgeting & expense advisory, and no new row is added (`bss-financial-advisory`, `mgmt-finance-investor-relations`).

#### bss-013

**Question:** Whether a human signing step within the delegated limit is its own capability, or sits in an existing one (Signature routing is deterministic and only routes)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | The within-limit signing step is its own candidate capability, `bss:capability/delegated-contract-signing` in `bss:subdomain/contract-support`, mode human-only, provider in-house. |
| `bss-service-management` | Stand aside | Whether the human within-limit signing step is its own capability or sits in an existing one is Governance's call. |
| `mgmt-strategy-governance` | Answer | Governance needs no new capability for the within-limit signing step. Governance's part is the list: `mgmt:capability/signing-authority-register` names the Contract support role that signs within a delegated limit. |

**Status: Agreed**

**Candidate wording:** The within-limit signing step is its own candidate capability, `bss:capability/delegated-contract-signing` in `bss:subdomain/contract-support` (mode human-only, provider in-house), which requires the result of `bss:capability/signature-routing` (that stays deterministic and only routes); Governance's part is the list in `mgmt:capability/signing-authority-register`, which names the Contract support role that signs, and Governance adds no capability (`bss-legal`, `mgmt-strategy-governance`).

#### bss-017

**Question:** Whether the Product Team's Governance row for contracts above the limit stays

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | The Product Team's row to Governance for contracts above the delegated limit stays. |
| `pt-go-to-market` | Answer | The row stays: Sales & customer contracts (Product Team) to Governance (Management Team), "an above-limit customer contract for signature; the signed contract or the reasons back", customer-supplier (reserved authority). |

**Status: Agreed**

**Candidate wording:** The Product Team's row from Sales & customer contracts to Governance for a contract above the delegated limit stays; nobody in Business Support signs above the limit, and the Business Support row to Contract support keeps only the check and the within-limit signature (`bss-legal`, `pt-go-to-market`).

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

#### bss-022

**Question:** Whether the context-map row 'vendor management advice to the Product Team' (it names Sourcing & purchasing advice only) is widened to carry supplier-risk guidance and the checklist

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Answer | Widen the Business Support context map by one row, "Vendor management advice", carrying supplier-risk guidance and the checklist, on request, out to the team. |
| `pt-finance` | Stand aside | Which Procurement Advisory subdomain carries supplier-risk guidance and the checklist on that row is for `bss-procurement-advisory`. |

**Status: Agreed**

**Candidate wording:** Widen the Business Support context map by one row, "Vendor management advice": supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team, carried through `bss:capability/vendor-dependency-advice` (with `bss:capability/vendor-security-requirements-guidance` for the security part); the existing row "Sourcing & purchasing advice" is left as it is, and the Product Team map's receiving row gets the same words (`bss-procurement-advisory`; `pt-finance` stands aside, the receiving side being `pt:capability/team-vendor-management`, advice only).

#### bss-027

**Question:** Mode and provider of `mgmt:capability/calculated-allocation-confirmation` (node holds only a label and `part_of`; contracts name it in text)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | `mgmt:capability/calculated-allocation-confirmation` gets `mode: ai-led-human-approved`, `mode_secondary: [deterministic]`, `provider: in-house`. |
| `mgmt-finance-investor-relations` | Answer | `mgmt:capability/calculated-allocation-confirmation` has `props.mode: ai-led-human-approved` and `props.provider: in-house`. |

**Status: Agreed**

**Candidate wording:** `mgmt:capability/calculated-allocation-confirmation` gets mode ai-led-human-approved (mode_secondary deterministic, stated by `bss-financial-advisory`) and provider in-house; a person in Accounting & financial reporting confirms before the figures issue (`bss-financial-advisory`, `mgmt-finance-investor-relations`).

#### bss-035

**Question:** Id, label, mode and provider of the Management TMLU record-keeping node (the README proposes `mgmt:capability/member-tmlu-record-keeping`, `part_of` responsibilities-tmlus)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Add `mgmt:capability/member-tmlu-record-keeping`, label "Member TMLU record keeping", `part_of` `mgmt:subdomain/responsibilities-tmlus`; mode deterministic; provider in-house. |
| `mgmt-team-management` | Answer | Add `mgmt:capability/member-tmlu-record-keeping`, label "Member TMLU record keeping", `part_of` the Responsibilities & TMLUs subdomain (confirm the exact subdomain slug in the Management graph), mode `deterministic` with `mode_secondary: ... |

**Status: Agreed**

**Candidate wording:** Add `mgmt:capability/member-tmlu-record-keeping`, label "Member TMLU record keeping", `part_of` `mgmt:subdomain/responsibilities-tmlus`, mode deterministic, provider in-house (`bss-coaching-advice`, `mgmt-team-management`); `mgmt-team-management` alone adds `mode_secondary: [ai-led-human-approved]` and the owning role.

**Note:** `bss-coaching-advice` is silent on the secondary mode and the owning role.

#### bss-037

**Question:** Which subdomain recovers a vendor's data on contract ending (Business Support or Contract support); also the receiving end of the context-map row 'Legal 11'

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | Contract support does not recover a vendor's data and no Business Support subdomain does. |
| `pt-product-development` | Answer | The subdomain that recovers a vendor's data is DevOps: `pt:capability/vendor-data-recovery` stays `part_of` `pt:subdomain/devops`. |

**Status: Agreed**

**Candidate wording:** `pt:capability/vendor-data-recovery` stays `part_of` `pt:subdomain/devops`, and the Legal 11 row runs from Contract ending and transfer support (Business Support, Legal) to Product Team DevOps, carrying what the vendor contract obliges on data return (`bss-legal`, `pt-product-development`).

#### bss-038

**Question:** Whether the Technical Team gets its own member-feedback capability, and whether 'team feedback' moves out of stage 1 of `mgmt:journey/hiring-procedure-maintenance`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-people-enablement` | Answer | (1) No Business Support capability for the Technical Team's own member feedback: it stays with the Technical Team (People Enablement 6); `tech-talent-development` holds that side. |
| `bss-service-management` | Stand aside | Whether the Technical Team gets its own member-feedback capability, and whether "team feedback" leaves stage 1 of `mgmt:journey/hiring-procedure-maintenance`, belongs to `tech-talent-development` and `bss-people-enablement`. |
| `tech-talent-development` | Answer | Technical Team side: no new capability. Widen `tech:capability/learning-effectiveness-review` to collect the Technical Team's own member feedback, and stage 2 of `tech:journey/talent-practice-review` uses it. |

**Status: Agreed**

**Candidate wording:** Business Support adds no capability for the Technical Team's own member feedback; the Technical Team widens `tech:capability/learning-effectiveness-review` to collect it (used at stage 2 of `tech:journey/talent-practice-review`); in stage 1 of `mgmt:journey/hiring-procedure-maintenance` the uses edge to `bss:capability/recruiting-partner-performance-review` is replaced by one to `bss:capability/people-practice-materials-feedback` (`bss-people-enablement`, `tech-talent-development`).

**Note:** `tech-talent-development` stands aside on the stage 1 part, to `bss-people-enablement` and `mgmt-human-resources`.

#### bss-039

**Question:** Which Product Team capability disposes of product records

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Stand aside | Naming the Product Team capability that disposes of product records is left to `pt-product-development` (with `mgmt-shared-operations`). |
| `mgmt-shared-operations` | Stand aside | Which Product Team capability disposes of product records is for `pt-product-development`. |
| `pt-product-development` | Answer | `pt:capability/backup-and-restore-operation` (DevOps) is the named Product Team capability that disposes of product records held in production, including backups, to the retention schedule and after a fresh check for legal holds. |

**Status: Agreed**

**Candidate wording:** `pt:capability/backup-and-restore-operation` (DevOps) disposes of product records held in production, including backups, to the retention schedule and after a fresh check for legal holds; disposal of a closed customer's data stays in `pt:capability/customer-environment-closure` (`pt-product-development`; `bss-data-management-security` and `mgmt-shared-operations` stand aside, with `bss-data-management-security`'s requirements for whatever is named).

#### bss-041

**Question:** Which security subdomain or capability holds the vendor security check for engaging a recruiting partner; also the unnamed sender in the context-map row 'People Enablement 10'

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The vendor security check for engaging a recruiting partner is `bss:capability/vendor-security-requirements` in Security policy & risk (journey `bss:journey/vendor-security-check`, role `bss:role/vendor-security-liaison`). |
| `bss-people-enablement` | Answer | The vendor security check for engaging a recruiting partner is held in `bss:subdomain/security-policy-risk`, by `bss:capability/vendor-security-requirements`. |
| `mgmt-shared-operations` | Answer | The unnamed sender in "People Enablement 10" is `bss:subdomain/security-policy-risk` for the vendor security check, with `bss:subdomain/privacy-data-protection` for the privacy check, to Procurement. |

**Status: Agreed**

**Candidate wording:** The vendor security check for engaging a recruiting partner is held in `bss:subdomain/security-policy-risk` by `bss:capability/vendor-security-requirements`; that subdomain is the unnamed sender in the row "People Enablement 10", with `bss:subdomain/privacy-data-protection` for the privacy check (`mgmt-shared-operations`), both to Procurement before signature (`bss-data-management-security`, `bss-people-enablement`, `mgmt-shared-operations`).

#### bss-053

**Question:** Whether the precondition on funding and phasing options changes (FA 5 names only budget and expense advice)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-financial-advisory` | Answer | Yes. |
| `pt-finance` | Answer | Yes. Funding and phasing advice without a forecast goes out as partial advice on the budget effect alone, naming the missing inputs. |

**Status: Agreed**

**Candidate wording:** `bss:capability/funding-and-phasing-options` goes out without product results or a forecast, as partial advice on the budget effect alone that names the missing inputs; the forecast is used when the team has one and is not required (`bss-financial-advisory`, `pt-finance`).

#### bss-057

**Question:** Context-map link: single vulnerability notice from Security operations & incident response to the Technical Team (receiving subdomain not named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The single vulnerability notice from Security operations & incident response goes to **Reusable frameworks & components** in the Technical Team, for the components the Technical Team recommends and ships. |
| `tech-architecture-standards` | Answer | The single vulnerability notice from Security operations & incident response is received by CI/CD practices & pipeline tooling (`tech:capability/dependency-watch-tooling`), where the `triggers` edge to `bss:capability/vulnerability-tracking` already sits ... |
| `tech-delivery-practices-tooling` | Answer | The receiving Technical subdomain is Reusable frameworks & components, through `tech:capability/component-advisory-and-withdrawal`. |

**Status: Divergent**

**Options (no recommendation):** A (`bss-data-management-security`, `tech-delivery-practices-tooling`): the single vulnerability notice goes to Reusable frameworks & components in the Technical Team, through `tech:capability/component-advisory-and-withdrawal`. B (`tech-architecture-standards`): it is received by CI/CD practices & pipeline tooling (`tech:capability/dependency-watch-tooling`) and passed on inside the Technical Team to `recommended-component-watch` and `component-advisory-and-withdrawal`.

#### bss-059

**Question:** Context-map link: Records management & retention to every holder to suspend disposal (subdomains not named)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Records management & retention notifies each holder's own subdomain. **Product Team:** DevOps (product data in production) and Customer success & accounts (data disposed of at customer off-boarding). **Technical Team:** Tools-development sandboxes (sandbox ... |
| `mgmt-shared-operations` | Answer | For the Management Team, the holders that Records management & retention tells to suspend disposal are `mgmt:subdomain/workplace-technology-and-support` (accounts, devices, licences) and `mgmt:subdomain/procurement` (contracts and vendor records). |
| `pt-product-development` | Answer | Records management & retention suspends disposal in the Product Team to two holders: DevOps (production data and backups; the row "Legal holds to preserve before a product's switch-off" already exists) and Product design & UX (usability session material in ... |

**Status: Divergent**

**Options (no recommendation):** A (`bss-data-management-security`): Product Team DevOps and Customer success & accounts; Technical Team Tools-development sandboxes and Automation & agent tooling; Management Team Workplace technology & support and Corporate records keeping. B (`pt-product-development`, Product Team part): DevOps and Product design & UX only; SRE's sandboxes need no row. C (`mgmt-shared-operations`, Management part): `mgmt:subdomain/workplace-technology-and-support` and `mgmt:subdomain/procurement`, the Governance and Human Resources holders left to their agents.

#### bss-061

**Question:** Context-map link: privacy referral from the Technical Team and Management Team; where each team's restricted store sits

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | A privacy referral and the team's restricted store sit as follows. **Product Team:** Knowledge acquisition & practitioner research (Product Ontology). **Technical Team:** Practitioner research methods (research data) and Onboarding & capability assessment ... |
| `mgmt-human-resources` | Answer | For the Management side: the restricted store for personal data (employee record, verification and check evidence, complaint and leave records) sits in Human Resources, in the HR/payroll system under Payroll & benefits, with Employment & separation recording ... |
| `pt-product-ontology` | Answer | For the Product Team side: the restricted store for research personal data is held in Knowledge acquisition & practitioner research (practitioner research). |
| `tech-knowledge-engineering` | Answer | For this agent's part: Practitioner research methods (`tech:subdomain/practitioner-research-methods`) holds no restricted store of personal data, so no privacy-referral row is drawn from it. |
| `tech-talent-development` | Answer | Where the Technical Team's restricted store sits: it is the Technical Team's own record (TD 5), kept in the subdomain where the work is done: assessments with consent in Onboarding & capability assessment; development plans and course records in Mentoring & ... |

**Status: Divergent**

**Options (no recommendation):** Product Team part is compatible (`bss-data-management-security`, `pt-product-ontology`: Knowledge acquisition & practitioner research). Technical part: A (`bss-data-management-security`) Practitioner research methods (research data) and Onboarding & capability assessment (assessment data); B (`tech-knowledge-engineering`) Practitioner research methods holds no restricted store and no row is drawn from it; C (`tech-talent-development`) assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways, one row from Onboarding & capability assessment. Management part: A (`bss-data-management-security`) Talent acquisition (candidate assessments); B (`mgmt-human-resources`) Human Resources, the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts.

#### bss-068

**Question:** Context-map row from Procurement Advisory to the Technical record pointing to the licence clearance record

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Already settled | No row from Procurement Advisory. The row exists: Intellectual property support (Legal) to the Technical Team's Component sourcing (build or buy), "licence advice, and a pointer to the licence clearance record", out to the team. |
| `tech-architecture-standards` | Answer | No new row from Procurement Advisory. The row for licence advice and a pointer to the licence clearance record already runs from Intellectual property support to Component sourcing, and the record is `licence-clearance-record-keeping`. |

**Status: Agreed**

**Candidate wording:** No new row from Procurement Advisory: the row from Intellectual property support (Legal) to Component sourcing (build or buy), "licence advice, and a pointer to the licence clearance record", already exists on both sides (`bss-procurement-advisory`, `tech-architecture-standards`).

**Note:** `bss-procurement-advisory` answers Already settled; `tech-architecture-standards` answers Answer (same result).

#### bss-086

**Question:** Reading that the vendor exit and renewal advice also covers a vendor already failing, not only a vendor to be bought

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Already settled | Confirmed by Product Team decision Finance 15: Renewal and exit advice covers a vendor already failing, not only a vendor to be bought. |
| `pt-finance` | Already settled | Renewal and exit advice also covers a vendor already failing. |

**Status: Settled already**

**Settled by:** Product Team decision Finance 15 confirms that Renewal and exit advice covers a vendor already failing (`bss-procurement-advisory`, `pt-finance`).

#### bss-119

**Question:** Whether Contract support drafts financing documents (`bss.undecided.transaction-contract-support-scope`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | No. Contract support does not draft financing documents. Drafts and filings for a financing come from outside counsel instructed by the named instructing subdomain (L5). |
| `mgmt-strategy-governance` | Answer | No. Contract support does not draft financing documents: financing counsel, engaged through Corporate purchasing and instructed by the named Finance & Investor Relations subdomain, drafts them; Legal advises on request and does not instruct. |

**Status: Agreed**

**Candidate wording:** Contract support does not draft financing documents; financing counsel, instructed by the named Finance & Investor Relations subdomain, drafts them, Legal advises on request and does not instruct, and `bss.undecided.transaction-contract-support-scope` is retired (`bss-legal`, `mgmt-strategy-governance`).

### Owned by the Technical Team (21)

#### tech-042

**Question:** Which specialist subdomain drafts backup and recovery requirements (A&S 4), and the context-map link from it to Technical standards

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Reliability & observability practices drafts the backup and recovery requirements, with a context-map link from it to Technical standards (the Technical Team proposes; Standards approves). |
| `tech-architecture-standards` | Answer | `tech:capability/backup-and-recovery-practice` in Reliability & observability practices drafts the backup and recovery requirements. |

**Status: Agreed**

**Candidate wording:** Reliability & observability practices drafts the backup and recovery requirements (`tech:capability/backup-and-recovery-practice`), with a Technical-internal context-map row from Reliability & observability practices to Technical standards, and `tech:capability/backup-and-recovery-requirements-proposal` only submits; Business Support's Records management & retention and Security policy & risk review the draft before it goes to Standards (`bss-data-management-security`, `tech-architecture-standards`).

**Agreement asked of an agent that did not answer this item:** `tech-delivery-practices-tooling`

#### tech-044

**Question:** A&S 8: which capability holds the review after a build-or-buy outcome is withdrawn

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Stand aside | Left to `tech-architecture-standards`. |
| `tech-architecture-standards` | Answer | `tech:capability/build-or-buy-evaluation` holds the review after its own outcome is withdrawn. |

**Status: Agreed**

**Candidate wording:** `tech:capability/build-or-buy-evaluation` holds the review after its own outcome is withdrawn. It re-evaluates the components in the maintained set that rest on the withdrawn outcome. Nothing is removed automatically. No new capability. `tech:capability/component-advisory-and-withdrawal` stays limited to a fault in a shared component. (`tech-architecture-standards`)

**Note:** `bss-procurement-advisory` stands aside.

#### tech-045

**Question:** A&S 8: does a packaged innovation need a licence record?

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | Yes where the packaged innovation contains or depends on third-party or open-source material: it needs the Technical Team's component licence record at intake, as any component does (A&S 8), with Legal's clearance advice on request and linked by component. |
| `bss-procurement-advisory` | Stand aside | Left to `tech-architecture-standards` and `bss-legal`. |
| `tech-architecture-standards` | Answer | Yes. A packaged innovation entering the maintained set needs a record in `tech:capability/licence-clearance-record-keeping`, like any other component: the licences of the third-party material in it and the licence it is released under. |

**Status: Divergent**

**Options (no recommendation):** A (`tech-architecture-standards`): a packaged innovation entering the maintained set needs a record in `tech:capability/licence-clearance-record-keeping`, like any other component (the licences of the third-party material in it and the licence it is released under). B (`bss-legal`): it needs the component licence record only where it contains or depends on third-party or open-source material; one made wholly by Durion with no such material needs no licence record and is recorded as Durion IP in `bss:capability/ip-recording`.

**Note:** `bss-procurement-advisory` stands aside.

#### tech-047

**Question:** E&I 1: which Technical Team subdomain keeps the record store for a retired sandbox's records

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | The record store for a retired sandbox's records sits in **Tools-development sandboxes**, under the retention schedule and, where personal data is in it, as a restricted store. |
| `tech-experimentation-innovation` | Answer | The record store for a retired sandbox's records sits in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), held under Records management & retention's rules. |

**Status: Agreed**

**Candidate wording:** The record store for a retired sandbox's records sits in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule of Records management & retention and, where personal data is in it, as a restricted store; the withdraw operation of `tech:capability/sandbox-upkeep` outputs the records to that subdomain (`bss-data-management-security`, `tech-experimentation-innovation`).

#### tech-051

**Question:** A&S 2: how a Product Team shares its records with the Technical Team (needs a context-map row)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | Draw the row Product Team, Product engineering to Technical Team, Architecture decision practice & ADRs (`tech:subdomain/architecture-decision-practice-adrs`): "architecture decision records the team chooses to share"; they feed Decision input to standards. |
| `tech-architecture-standards` | Already settled | The row exists on both sides: Product engineering -> Architecture decision practice (ADRs), "architecture decision records the team chooses to share" (voluntary, never a gate). |

**Status: Agreed**

**Candidate wording:** The row Product engineering to Architecture decision practice (ADRs), "architecture decision records the team chooses to share" (voluntary, never a gate), exists in the Technical and Product Team maps (`pt-product-development`, `tech-architecture-standards`).

**Note:** `tech-architecture-standards` answers Already settled (the row is on both sides, Technical context-map.md line 168 and Product Team context-map.md line 322); `pt-product-development` says the Technical side is still to add.

#### tech-052

**Question:** Hand-overs the AAE 1, 6, 9 and 11 decisions imply have no context-map row, so the related operations stay open

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | For AAE 3: draw a row from **MCP tool generation** (Technical) to **Identity & access management** (Business Support), carrying `permissions.yaml` and the access capabilities that identity scoping reads. |
| `tech-ai-agent-engineering` | Answer | Only one hand-over still lacks a row: MCP tool generation to Business Support's **Security operations & incident response** (subdomain of Data Management & Security), message "Referral of a mapping that grants more than `permissions.yaml` allows", pattern ... |

**Status: Divergent**

**Options (no recommendation):** A (`tech-ai-agent-engineering`): only one hand-over still lacks a row, from MCP tool generation to Business Support's Security operations & incident response, message "Referral of a mapping that grants more than permissions.yaml allows", customer-supplier; the AAE 1, 6, 9 and 11 rows are already in the Technical map. B (`bss-data-management-security`): draw a row from MCP tool generation (Technical) to Identity & access management (Business Support), carrying permissions.yaml and the access capabilities (AAE 3); it stands aside on AAE 1, 6, 9 and 11.

**Note:** The two rows are different; they conflict only if `tech-ai-agent-engineering`'s "only one" is read to cover the AAE 3 row.

#### tech-054

**Question:** E&I 10: which record shows that a pattern has been used in a product (the input is `from: open`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | The record that shows a pattern has been used in a product is the Product Team's architecture decision record kept in `pt:capability/architecture-and-framework-selection`, once the team has chosen to share it (the row in tech-051). |
| `tech-experimentation-innovation` | Answer | The record is the adopting team's own record of the shipped component, which A&S 9 and KE4 already make the basis of adoption counts. |

**Status: Divergent**

**Options (no recommendation):** A (`pt-product-development`): the record is the Product Team's architecture decision record kept in `pt:capability/architecture-and-framework-selection`, once the team has chosen to share it (the row in tech-051); the `from: open` input of `portability-pattern-capture` becomes that record. B (`tech-experimentation-innovation`): the record is the adopting team's own record of the shipped component, read in the one register in Reusable frameworks & components through `tech:capability/innovation-adoption-register`; the `from: open` becomes that register.

**Agreement asked of an agent that did not answer this item:** `tech-architecture-standards`

#### tech-055

**Question:** KE 7: how a willing Product Team is asked and agrees to host a pilot

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-ontology` | Answer | The route: Practitioner research methods publishes an invitation to host a method pilot, and a Product Team accepts by its own consensus, recorded in `pt:capability/team-decision-record`. |
| `tech-knowledge-engineering` | Answer | A pilot is an open invitation from `tech:capability/research-method-piloting`, sent on the existing Practitioner research methods to Knowledge acquisition & practitioner research row, with the method description, the success criteria written beforehand (KE8) ... |

**Status: Agreed**

**Candidate wording:** A pilot is an open invitation from `tech:capability/research-method-piloting` (Practitioner research methods), sent on the existing two-way row to Knowledge acquisition & practitioner research with the method description, the success criteria written beforehand (KE 8) and what is kept as de-identified findings (KE 7); the Product Team accepts or declines by its own consensus, recorded as its decision, with no gate and no obligation, and the hosting team keeps recordings and transcripts under `pt:capability/research-privacy-safeguards` (`pt-product-ontology`, `tech-knowledge-engineering`).

**Note:** The two answers name different decision capabilities (`pt:capability/team-decision-record` and `pt:capability/consensus-decision-making`).

#### tech-056

**Question:** KE 5: no cross-domain contract for the 'data catalog, stewardship' row; the route for the governing-team notice and the retirement notice is not written

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-ontology` | Answer | The governing team's notice (registry and data catalog differ) and the retirement notice both land in Domain modeling & context mapping on the Product Team side. |
| `tech-knowledge-engineering` | Answer | Write one cross-domain contract for the "data catalog, stewardship" row (published language, Business Support Data governance & stewardship to `tech:subdomain/shared-semantic-model-registry`) carrying the message "Data asset retired". |

**Status: Agreed**

**Candidate wording:** The governing team's notice and the retirement notice land in Domain modeling & context mapping on the Product Team side over the existing two-way "shared model registry" row, as an output of `tech:capability/registry-and-data-catalog-alignment`, and a change to the catalog goes through Catalog stewardship & change control as usual; the Technical Team writes one cross-domain contract for the "data catalog, stewardship" row (Business Support Data governance & stewardship to `tech:subdomain/shared-semantic-model-registry`, message "Data asset retired") (`pt-product-ontology`, `tech-knowledge-engineering`).

**Agreement asked of an agent that did not answer this item:** `bss-data-management-security`

#### tech-059

**Question:** TD 2: what follows when criteria do not match the published role and pay framework

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | Criteria and framework are drafted in parallel and neither waits. |
| `tech-talent-development` | Answer | Advancement criteria that do not match the published role and pay framework are not published and no advancement is decided on them. |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-human-resources`): criteria and framework are drafted in parallel and neither waits; an agreed criterion pointing to a role the published framework does not have still stands for the Technical Team's own decisions, but role and pay change only to a published role at its one published rate; the Technical Team requests the missing role from Talent acquisition and the Management Team decides (HR 12). B (`tech-talent-development`): criteria that do not match the published framework are not published and no advancement is decided on them; the Technical Team revises the criteria, or sends a request to the Management Team in the next `tech:capability/advancement-and-transfer-reporting` report, and the framework stays as published until Management changes it.

#### tech-060

**Question:** TD 10: what a match for a member a Product Team hired directly is made from (no Technical Team assessment)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Answer | (Product Team side): the team's request for a match carries the member's role and the responsibilities the member holds in the team, what the team asks mentoring for, the team's availability, and the member's own agreement to be matched. |
| `tech-talent-development` | Answer | For a member a Product Team hired directly, mentor matching on that team's request is made from the member's own stated goals and the requesting team's description of the need, with the member's consent. |

**Status: Divergent**

**Options (no recommendation):** A (`pt-management`): the team's request for a match carries the member's role and the responsibilities held in the team, what the team asks mentoring for, the team's availability and the member's own agreement; it carries no TMLU content and no Technical Team assessment, and the match is made from that request only. B (`tech-talent-development`): the match is made from the member's own stated goals and the requesting team's description of the need, with the member's consent; a Capability assessment is run only if the member agrees and is not required.

#### tech-061

**Question:** TD 8: purchase route for paid training, and whether the member's own agreement to join an experiment is needed

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Stand aside | Left to `tech-talent-development`, `tech-team-management` and `mgmt-shared-operations`. |
| `tech-talent-development` | Answer | Two parts. (1) Member agreement: yes. Joining an experiment is a revision of the development plan, so the member and the mentor agree it in `tech:capability/development-planning`, and the researcher agrees to host. |

**Status: Agreed**

**Candidate wording:** Two parts. (1) Member agreement: yes. Joining an experiment is a revision of the development plan, so the member and the mentor agree it in `tech:capability/development-planning`, and the researcher agrees to host. (2) Route: paid training is checked against the team's agreed budget line in Team budget & profit-share allocation; within the line, the purchase is made by the team without further approval, with `bss-procurement-advisory` available as advice and not a gate. A change to the budget goes to the team's consensus. Needs agreement from `bss-procurement-advisory`. The limit is the P row `tech-091`. (`tech-talent-development`)

**Note:** `bss-procurement-advisory` stands aside, noting that `bss:capability/vendor-selection-guidance` is already used at stage 3 of `tech:journey/external-training-and-certification`.

#### tech-062

**Question:** TD 11: what may be shared about a named graduate

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Not a team question | E (needs evidence). What may be shared about a named graduate turns on privacy and employment law and on the graduate's consent, which depend on the states involved. |
| `tech-talent-development` | Answer | Nothing about a named graduate goes to a university or other outside party except with that graduate's recorded consent. |

**Status: Divergent**

**Options (no recommendation):** A (`bss-legal`, Not a team question, kind E): what may be shared about a named graduate turns on privacy and employment law and on the graduate's consent, which depend on the states involved; no rule is proposed, and the recorded rule stands (feedback to a research partner from Talent Development's facts, with Management agreement and a research agreement, TD 11). B (`tech-talent-development`, Answer, Proposal): nothing about a named graduate goes to a university or other outside party except with that graduate's recorded consent; without consent only aggregated facts that identify no one may be shared; which law applies is evidence (E).

#### tech-063

**Question:** TD 1: which report informs the Management Team of agreed criteria; whether `readiness-review` stays in stage 1 of `pay-change-after-advancement`

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-human-resources` | Answer | The report is "Agreed advancement criteria", sent by Advancement criteria definition to Talent acquisition's role and pay frameworks (the owner of the frameworks), which informs the Management Team. |
| `tech-talent-development` | Answer | The report is `tech:capability/advancement-and-transfer-reporting`, which also tells the Management Team of agreed criteria (no member names). |

**Status: Divergent**

**Options (no recommendation):** Agreed part (`mgmt-human-resources`, `tech-talent-development`): `tech:capability/readiness-review` leaves stage 1 of `mgmt:journey/pay-change-after-advancement`. On the report that informs the Management Team of agreed criteria: A (`mgmt-human-resources`): "Agreed advancement criteria", sent by Advancement criteria definition to Talent acquisition's role and pay frameworks, which informs the Management Team. B (`tech-talent-development`): `tech:capability/advancement-and-transfer-reporting`, which also tells the Management Team of agreed criteria (no member names), and stage 1 keeps `mgmt:capability/advancement-outcome-intake` and that report.

#### tech-066

**Question:** TM 3: what happens if the team still cannot agree after an escalation returns a matter

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | If the team still cannot agree after an escalation returns the matter, nothing is decided for it and the status quo stands. |
| `mgmt-strategy-governance` | Answer | If the team still cannot agree after an escalation returns the matter, the status quo holds: nothing proceeds that needs the team's consensus (for hiring, no vacancy is opened and nobody is handed over). |
| `tech-team-management` | Answer | When the outcome of an escalation has returned a matter and the team still cannot agree, the team agrees nothing and the matter stays as it was (no action on it is taken); the team sends it to The Board with each member's position. |

**Status: Divergent**

**Options (no recommendation):** All three agree that, if the team still cannot agree after an escalation returns the matter, nothing is decided for it and the status quo stands (for hiring, no vacancy is opened and nobody is handed over), and that facilitation may be offered again. They differ on what follows. A (`bss-coaching-advice`): Governance is not asked a second time on the same question; the unresolved matter and each member's position go to the Management Team's route for the steward (The Board). B (`tech-team-management`): no second escalation to Governance; the team sends the matter to The Board with each member's position; applies to every matter, as the hiring route does. C (`mgmt-strategy-governance`): the team may escalate a second time only if it states what has changed since the direction; Governance tells the escalating team when the matter stalls and reports a matter still stalled after a second escalation to the board through board reporting, as information.

#### tech-068

**Question:** Risk & Compliance 5: whether the team agrees its risk report by consensus first (the rule says 'the team's own rules')

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Yes. The Technical Team's one risk report per cycle is agreed by the team's consensus before it is sent to Enterprise risk; "the team's own rules" for a Technical Team are consensus. |
| `tech-team-management` | Answer | Yes. The team agrees its risk report by consensus before it is given, one approved report per cycle; where there is no risk the agreed report says so. |

**Status: Agreed**

**Candidate wording:** The Technical Team agrees its risk report by consensus before it is sent to Enterprise risk, one approved report per cycle (the agreed report says so where there is no risk); "the team's own rules" is read as the Technical Team's consensus (`mgmt-risk-compliance`, `tech-team-management`).

#### tech-073

**Question:** Stage before stage 5 of `shared-vendor-reselection` (E&I 8)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Add a stage "Decision to exit the vendor, by Management Team consensus after Enterprise risk checks the continuity plan", with roles `mgmt:role/corporate-buyer`, `mgmt:role/chief-technology-officer` and `mgmt:role/management-consensus-facilitator`. |
| `tech-experimentation-innovation` | Answer | In `tech:journey/shared-vendor-reselection`, add `uses` `tech:capability/technology-transfer-experiments` at stage 4 "Integration to the new vendor's service", so the method is tried before stage 5 supplies it. |

**Status: Agreed**

**Candidate wording:** Two compatible additions: `mgmt-shared-operations` adds a new stage "Decision to exit the vendor, by Management Team consensus after Enterprise risk checks the continuity plan" (roles `mgmt:role/corporate-buyer`, `mgmt:role/chief-technology-officer`, `mgmt:role/management-consensus-facilitator`) before "Contracting with the replacement vendor", as a new stage 3 of `tech:journey/shared-vendor-reselection`; `tech-experimentation-innovation` adds the use of `tech:capability/technology-transfer-experiments` at stage 4 "Integration to the new vendor's service", so the method is tried before stage 5 supplies it.

**Note:** The two answers number the stages differently (a new stage 3 shifts the stage 4 of the other answer).

#### tech-074

**Question:** DPT 1: which ends the 'SRE and DevOps' row has in both context maps

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-development` | Answer | The Technical end of the row is `tech:subdomain/reliability-observability-practices` (Reliability & observability practices). |
| `tech-delivery-practices-tooling` | Answer | Technical end: `tech:subdomain/reliability-observability-practices`. Product end: `pt:subdomain/sre` only. |

**Status: Divergent**

**Options (no recommendation):** A (`pt-product-development`): the Technical end is `tech:subdomain/reliability-observability-practices`; the Product Team end is two rows, SRE (recovery exercising, incident practice, runbooks and on-call) and DevOps (capacity planning), each named "reliability and observability practices & tooling"; rename the existing SRE row and add a DevOps row. B (`tech-delivery-practices-tooling`): the Technical end is `tech:subdomain/reliability-observability-practices`; the Product Team end is `pt:subdomain/sre` only, renamed "reliability and observability practices & tooling" and made two-way; DevOps has no end of this row and uses the "pipeline tooling, CI checks" row.

#### tech-076

**Question:** DPT 7: context-map link from Reliability & observability practices to Business Support's Security operations & incident response (no coupling pattern agreed)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Draw the link from **Reliability & observability practices** to **Security operations & incident response**. |
| `tech-delivery-practices-tooling` | Answer | Draw one row in both maps between Reliability & observability practices and Security operations & incident response: "incident practice that names the point where a security cause passes to Security operations; the policy that coordinates security incidents ... |

**Status: Divergent**

**Options (no recommendation):** A (`bss-data-management-security`): draw the link from Reliability & observability practices to Security operations & incident response, carrying the agreed security-event format and the forwarding practice, with Security operations as receiver; pattern (Proposal): a published language set by Security operations and followed by the Technical Team's observability tooling. B (`tech-delivery-practices-tooling`): draw one two-way row in both maps carrying "incident practice that names the point where a security cause passes to Security operations; the policy that coordinates security incidents below a declared emergency, into the Technical Team"; pattern: a published constraint from Business Support and a practice offered back, with no shared model; the row carries no event forwarding.

#### tech-079

**Question:** PE 5: the reply to the origin team when `innovation-generalization` reports the outcome and credit back to Local innovation

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-evolution` | Answer | The reply to the origin team and credit back to Local innovation are sent by one new candidate capability in the Technical Team's Experimentation & Innovation, `tech:capability/innovation-outcome-reporting` ("Innovation outcome reporting"), used at stage 5 of ... |
| `tech-experimentation-innovation` | Answer | The reply to the origin team is sent by `tech:capability/product-team-innovation-intake`, used at stage 5 of `tech:journey/innovation-generalization-and-validation` (see pt-075). |

**Status: Divergent**

**Options (no recommendation):** A (`pt-product-evolution`): the reply to the origin team and the credit back to Local innovation are sent by one new candidate capability `tech:capability/innovation-outcome-reporting` ("Innovation outcome reporting") in Experimentation & Innovation, used at stage 5 of `tech:journey/innovation-generalization-and-validation` and at the "Recording of findings and reply to the origin team" stage of `tech:journey/innovation-intake-and-experiment`, with a context-map row from Technical generalization & validation to Local innovation. B (`tech-experimentation-innovation`): they are sent by `tech:capability/product-team-innovation-intake`, used at stage 5 of the same journey, which answers contract open question 2 of `innovation-generalization`.

**Note:** Same split as pt-075.

#### tech-081

**Question:** Two-sided hand-offs: the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, and the Technical service-agreements row (SO 10) with no cross-domain contract

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | The Shared Operations part (SO 10) is answered under mgmt-076: the Technical party is the providing subdomain of each service. |
| `tech-experimentation-innovation` | Answer | For the service-agreements row (SO 10): the party is Packaging & dissemination (see mgmt-076). |

**Status: Divergent**

**Options (no recommendation):** On the Technical service-agreements row (SO 10), the two answers repeat the split of mgmt-076. A (`mgmt-shared-operations`): the Technical party is the providing subdomain of each service. B (`tech-experimentation-innovation`): the party is Packaging & dissemination (`tech:subdomain/packaging-dissemination`). Both stand aside from the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, which is the work of pt-016 (the register notes the row mixes two questions).

### Owned by the Durion Product Team (23)

#### pt-007

**Question:** Stage and node ids for the rule correction method in `pt:journey/catalog-error-correction` (stage 2 or stage 5; the node is optional coaching, `props.optional: true`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-ontology` | Answer | Move the optional `uses` edge from `pt:journey/catalog-error-correction` to `tech:capability/ontology-rule-correction-method` from stage 2 to **stage 5 ("Correction of the entry")**, keeping `props.optional: true`. |
| `tech-knowledge-engineering` | Answer | Stage 5 ("Correction of the entry"). |

**Status: Agreed**

**Candidate wording:** In `pt:journey/catalog-error-correction`, move the optional uses edge to `tech:capability/ontology-rule-correction-method` from stage 2 to stage 5 ("Correction of the entry"), keeping `props.optional: true`, with no new node; stage 2 keeps the required review capability (`pt-product-ontology`, `tech-knowledge-engineering`).

#### pt-014

**Question:** Whether the personal-data flags on test and sandbox data can be set false after Data Management & Security reviews them

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | A personal-data flag on test or sandbox data may be set false only after Privacy & data protection has reviewed that data set and recorded it as synthetic or fully de-identified. |
| `pt-product-development` | Answer | The personal-data flag of a test or sandbox operation may be set to false only after Data Management & Security has reviewed it and confirmed that the data it handles is synthetic. |

**Status: Divergent**

**Options (no recommendation):** A (`bss-data-management-security`): a personal-data flag on test or sandbox data may be set false only after Privacy & data protection has reviewed that data set and recorded it as synthetic or fully de-identified, repeated when the source changes; without a recorded review the flag stays true. B (`pt-product-development`): the flag may be set false only after Data Management & Security has reviewed it and confirmed the data is synthetic; masked data stays flagged true until Data Management & Security rules whether masked data is still personal data; the research repository's flag stays true.

**Note:** `bss-data-management-security` notes that what de-identification legally requires is not recorded (evidence).

#### pt-022

**Question:** What Governance's answer to a price request does (approves a price, or raises the limit)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Governance's answer to a price request approves that one price (or credit or refund) as a recorded exception and does not change the limit. |
| `pt-go-to-market` | Answer | Governance's answer to a price request approves one price for that request only. |

**Status: Agreed**

**Candidate wording:** Governance's answer to a price request approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit; a change of the limit is a separate act under reserved authority (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`, after which prices are re-checked; `mgmt-strategy-governance` adds the candidate capability `mgmt:capability/above-limit-price-decision` in `mgmt:subdomain/governance` (mode ai-led-human-approved, provider in-house) (`mgmt-strategy-governance`, `pt-go-to-market`).

#### pt-023

**Question:** What the prospect is told when screening blocks them

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Stand aside | The wording and route of the blocked-screening message belong to `pt-go-to-market` with `mgmt-risk-compliance` (sanctions screening follows Compliance's programme, Legal 2). |
| `pt-go-to-market` | Answer | When screening blocks a prospect, Sales & customer contracts tells the prospect one fixed message: Durion cannot go ahead with the sale. |

**Status: Agreed**

**Candidate wording:** When screening blocks a prospect, Sales & customer contracts tells the prospect one fixed message: Durion cannot go ahead with the sale. It gives no reason, no screening detail and no result. Any question is referred to Compliance, not answered by Sales. The opportunity is closed (`pt.declined.prospect-blocked-by-screening`). Compliance approves the wording once and Business Support Legal advises on it; the wording is not set by the Product Team alone. Needs agreement from `mgmt-risk-compliance` and `bss-legal`. (`pt-go-to-market`)

**Note:** `bss-legal` stands aside: what may be disclosed to a blocked party is a legal question not researched (evidence needed).

**Agreement asked of an agent that did not answer this item:** `mgmt-risk-compliance`

#### pt-029

**Question:** Whether delivery risk and AI-agent risk join the team's periodic risk report (L3 settles only financial and vendor risk)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-risk-compliance` | Answer | Both join. Delivery risk and AI-agent risk are inputs to `pt:capability/team-risk-reporting`, the Product Team's one report per cycle. |
| `pt-management` | Answer | They keep their own routes. |
| `pt-product-development` | Answer | Delivery risk (from DevOps, through the existing row "DevOps: delivery risk; risk insight back") and AI-agent risk (from `pt:capability/production-ai-agent-oversight` in SRE) join the periodic `pt:capability/team-risk-reporting` as inputs, sent through ... |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-risk-compliance`, `pt-product-development`): delivery risk and AI-agent risk join `pt:capability/team-risk-reporting` as periodic inputs (from DevOps through the existing row, and from `pt:capability/production-ai-agent-oversight` in SRE, sent through Project management), while an event (an AI-agent incident, customer data loss, an emergency) keeps its own route. B (`pt-management`): delivery risk and AI-agent risk do not join the periodic report now and keep their event-driven routes to Enterprise risk (`pt.declined.event-risk-not-carried-in-team-risk-report`); an input is added later if Enterprise risk's policy defines them as periodic risks.

**Note:** `pt-management` names what the report holds as Enterprise risk's policy content (kind P, mgmt-103).

#### pt-038

**Question:** Proposed realization of `pt:capability/team-risk-reporting` ('buy') was set by the owning agent and not reviewed by Component sourcing

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Stand aside | The realization of `pt:capability/team-risk-reporting` is for the Technical Team's Component sourcing (`tech-delivery-practices-tooling`); I leave 'buy' as marked proposed, not reviewed. |
| `tech-delivery-practices-tooling` | Stand aside | Whether `pt:capability/team-risk-reporting` is bought is a Component sourcing question. |

**Status: No answer (all stood aside)**

**Position:** Neither responder answered; both point to Component sourcing (`tech-architecture-standards`) and leave the Product Team to decide its use after that review.

**Note:** `tech-architecture-standards` did not answer this item.

#### pt-039

**Question:** How `approve-commitment-match` reconciles the member's agreement (conflict 9) with an AI-led, human-approved mode: the graph has no role id for a team member as such

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-management` | Answer | State the approval of `approve-commitment-match` as the agreement of the member whose commitment it is, recorded as the operation's approval with the approver stated as "the member concerned" (no role id), which satisfies the `ai-led-human-approved` mode; the ... |
| `tech-team-management` | Answer | For the Technical Team: the operation's approval is the member's own agreement (and the covering member's), recorded by the recording role; the mode stays AI-led, human-approved because the AI proposes and a human (the member) approves. |

**Status: Agreed**

**Candidate wording:** The approval of `approve-commitment-match` is the agreement of the member whose commitment it is (and the covering member's), recorded as the operation's approval with the approver stated as "the member concerned" and no role id; the mode stays ai-led-human-approved (`pt-management`, `tech-team-management`).

**Note:** A role id for "a team member as such" is a role question (kind R), parked in Management open question 7.

#### pt-048

**Question:** Mode and provider of `pt:capability/marketing-material-compliance-check`, so its tool design can be written (entry, specification and contract exist)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-marketing-analytics-enablement` | Answer | `pt:capability/marketing-material-compliance-check`: mode `ai-led-human-approved`, provider `in-house`. |
| `pt-go-to-market` | Answer | `pt:capability/marketing-material-compliance-check`: mode `ai-led-human-approved`, secondary `deterministic` (fixed disclosure and consent checks), provider `in-house`. |

**Status: Agreed**

**Candidate wording:** `pt:capability/marketing-material-compliance-check` has mode ai-led-human-approved (secondary deterministic, stated by `pt-go-to-market`) and provider in-house; the Product marketer approves release (`bss-marketing-analytics-enablement`, `pt-go-to-market`).

#### pt-050

**Question:** Which Governance capability sets the corporate bonus rules (none exists in any graph) so `pt:journey/bonus-structure-and-payout` stage 1 can use it

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | Add one candidate capability `mgmt:capability/corporate-bonus-rule-setting` ("Corporate bonus rule setting") in `mgmt:subdomain/governance`: sets and maintains the corporate bonus rules (eligibility as a current employee and team member, the bonus portion of ... |
| `pt-finance` | Answer | Add a candidate capability `mgmt:capability/corporate-bonus-rules` ("Corporate bonus rules setting") in Governance (`mgmt:subdomain/strategy-governance`, or whichever subdomain `mgmt-strategy-governance` names). |

**Status: Agreed**

**Candidate wording:** Add one candidate capability in `mgmt:subdomain/governance` (id `mgmt:capability/corporate-bonus-rule-setting`, "Corporate bonus rule setting", per `mgmt-strategy-governance`; `pt-finance` proposed `mgmt:capability/corporate-bonus-rules` and defers the id, the subdomain and the owner role to `mgmt-strategy-governance`), mode ai-assisted, provider in-house, used at stage 1 of `pt:journey/bonus-structure-and-payout`; the rule text is policy content (pt-051).

**Agreement asked of an agent that did not answer this item:** `mgmt-finance-investor-relations`

#### pt-056

**Question:** Which Customer success & accounts capability tells customers of a breach, and which capability decides service credits after a breach

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | For breach notices, **Proposal:** a new capability `pt:capability/breach-customer-notification` in Customer success & accounts, which tells the team's customers once Privacy & data protection's decision reaches it. |
| `mgmt-risk-compliance` | Answer | Service credit after a breach is decided in `pt:capability/service-credit-and-refund-decisions` within the team pricing limit; a credit inside a settlement is decided there too. |
| `pt-customer-experience` | Answer | (a) Telling customers of a breach: add a candidate capability `pt:capability/customer-breach-notice-delivery` in Customer success & accounts (mode: AI-led and human-approved). |

**Status: Divergent**

**Options (no recommendation):** Service credits after a breach are agreed: no new capability, `pt:capability/service-credit-and-refund-decisions` decides them within the team pricing limit (`bss-data-management-security`, `mgmt-risk-compliance`, `pt-customer-experience`; above the limit goes to the Management Team, per `pt-customer-experience`). On the capability that tells customers of a breach (a new candidate in Customer success & accounts): A (`bss-data-management-security`, and `mgmt-risk-compliance` as a proposal it leaves to `pt-customer-experience` to name): `pt:capability/breach-customer-notification`, which tells the team's customers once Privacy & data protection's decision reaches it. B (`pt-customer-experience`): `pt:capability/customer-breach-notice-delivery`, mode ai-led-human-approved, which delivers the approved notice through the Customer success partner and Customer support, adds no wording of its own, `requires` the new row from Privacy & data protection and `triggers` `pt:capability/support-request-handling`.

#### pt-057

**Question:** Whether supply of contract evidence for a chargeback is its own capability or an operation of Customer contract register (written as an operation `hand-over-chargeback-evidence`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-finance-investor-relations` | Answer | Chargeback evidence supply is its own capability, **Proposal:** `pt:capability/chargeback-evidence-supply` ("Chargeback evidence supply"), `part_of` `pt:subdomain/sales-customer-contracts`, drawing on `pt:capability/customer-contract-register`; it is the ... |
| `pt-go-to-market` | Answer | It stays an operation (`hand-over-chargeback-evidence`) of `pt:capability/customer-contract-register`; no new capability. |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-finance-investor-relations`): chargeback evidence supply is its own capability, `pt:capability/chargeback-evidence-supply`, `part_of` `pt:subdomain/sales-customer-contracts`, drawing on `pt:capability/customer-contract-register` and used at stage 2 of the card chargeback journey, with `hand-over-chargeback-evidence` as its operation (mode, provider and owner left to `pt-go-to-market`). B (`pt-go-to-market`): it stays the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`, with no new capability, and `mgmt:journey/card-chargeback` stage 2 keeps its uses of that capability.

#### pt-073

**Question:** Whether `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review` for an unfulfilled commitment (not `requires`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | Do not draw `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review`. |
| `pt-management` | Answer | Draw `pt:capability/tmlu-review` precedes `pt:capability/deadlock-escalation`, for an unfulfilled commitment only (not `requires`: other matters need no review). |

**Status: Agreed**

**Candidate wording:** Draw `pt:capability/tmlu-review` precedes `pt:capability/deadlock-escalation`, for an unfulfilled commitment only and not `requires`; do not draw the edge the other way round (`bss-coaching-advice`, `pt-management`).

#### pt-074

**Question:** Whether `bss:journey/person-access-lifecycle` stage 5 still uses member-departure-handling (the team sends no leaver signal)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Stage 5 of `bss:journey/person-access-lifecycle` ('Leaver signal and revocation') uses `mgmt:capability/joiner-and-leaver-setup` (the one signal, sent by Human Resources) and `bss:capability/access-revocation`, not `pt:capability/member-departure-handling`. |
| `pt-management` | Answer | Stage 5 of `bss:journey/person-access-lifecycle` no longer uses `pt:capability/member-departure-handling`: the team sends no leaver signal, and access is triggered by Employment & separation's notice. |

**Status: Agreed**

**Candidate wording:** Stage 5 of `bss:journey/person-access-lifecycle` no longer uses `pt:capability/member-departure-handling`; it uses `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation`; `bss-data-management-security` alone adds the edge `pt:capability/member-departure-handling` precedes `bss:capability/access-revocation` (`pt-management`, `bss-data-management-security`).

#### pt-075

**Question:** Last stage of `pt:journey/local-innovation-sharing`, which should end at the hand-over to `tech:journey/innovation-generalization-and-validation` (which stages to remove or reword), and the capability on the Technical journey's report-back stage

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-evolution` | Answer | In `pt:journey/local-innovation-sharing`: remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team"; reword stage 5 to "Hand-over to the Technical Team's generalization and validation" (uses ... |
| `tech-experimentation-innovation` | Answer | In `pt:journey/local-innovation-sharing` remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team", so the journey ends at stage 5 "Handoff to the Technical Team" and its outcome is reworded to end at the ... |

**Status: Divergent**

**Options (no recommendation):** Agreed part (`pt-product-evolution`, `tech-experimentation-innovation`): in `pt:journey/local-innovation-sharing` remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team", so the journey ends at the hand-over to the Technical Team with its outcome reworded. On stage 5 "Report to the origin team" of `tech:journey/innovation-generalization-and-validation`: A (`tech-experimentation-innovation`): it uses `tech:capability/product-team-innovation-intake`, widened to send the origin team the outcome and credit. B (`pt-product-evolution`): it uses the new capability `tech:capability/innovation-outcome-reporting` (see tech-079), and the adoption report stays with `tech:capability/innovation-adoption-register`.

#### pt-076

**Question:** Whether the harvested ontology goes to `tech:capability/semantic-model-registration` by a `uses` stage in the retirement journey or by a typed edge

| Agent | Response | One-line summary |
| --- | --- | --- |
| `pt-product-evolution` | Answer | Use a typed edge, not a `uses` stage: `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration`, in `pt:journey/product-retirement` at its harvest stage (which already uses `innovation-capture` and `innovation-sharing`), with ... |
| `tech-knowledge-engineering` | Answer | A `uses` stage. Add `pt:journey/product-retirement` `uses` `tech:capability/semantic-model-registration` at stage 6 ("Harvest of reusable knowledge and innovations"). |

**Status: Divergent**

**Options (no recommendation):** A (`pt-product-evolution`): a typed edge `pt:capability/innovation-sharing` triggers `tech:capability/semantic-model-registration`, in `pt:journey/product-retirement` at its harvest stage, with no new stage. B (`tech-knowledge-engineering`): a uses stage, `pt:journey/product-retirement` uses `tech:capability/semantic-model-registration` at stage 6 ("Harvest of reusable knowledge and innovations"), with no new typed edge between capabilities.

#### pt-080

**Question:** `pt:journey/existing-product-ontology-build`: where IP recording sits after the inventory (PO 15 names no stage)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Answer | In `pt:journey/existing-product-ontology-build`, move the `uses` edge to `bss:capability/ip-recording` from stage 4 ("Setup of the bundle...") to the stage that follows "Inventory of existing artifacts", which is "Marking of historical and superseded ... |
| `pt-product-ontology` | Answer | In `pt:journey/existing-product-ontology-build`, move the `uses` edge to `bss:capability/ip-recording` from stage 4 to **stage 6 ("Marking of historical and superseded material")**, after the inventory at stage 5. |

**Status: Agreed**

**Candidate wording:** In `pt:journey/existing-product-ontology-build`, move the uses edge to `bss:capability/ip-recording` from stage 4 to stage 6 ("Marking of historical and superseded material"), after the inventory at stage 5, adding no stage (`bss-legal`, `pt-product-ontology`).

#### pt-082

**Question:** Procurement Advisory 10: the summary of an incident's outcome as a conditional input to team-vendor-management (needs agreement from bss-data-management-security; no context-map row yet)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-data-management-security` | Answer | Accept the conditional input. |
| `pt-finance` | Answer | Accept. A summary of an incident's outcome and the notification decision is a conditional input to `pt:capability/team-vendor-management`, never a precondition and never the incident record. |

**Status: Agreed**

**Candidate wording:** A summary of an incident's outcome and the notification decision, without the incident record, is a conditional input to `pt:capability/team-vendor-management`, never a precondition; draw a context-map row from Business Support (Security operations & incident response and Privacy & data protection, in Data Management & Security) to Purchasing & outside services (`bss-data-management-security`, `pt-finance`).

#### pt-083

**Question:** Shared Operations 8: Procurement's spend overview adds no reporting duty to the team (guarantee 10 of product-purchasing); needs agreement from mgmt-shared-operations

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-shared-operations` | Answer | Agreed. Procurement's spend overview is built from Payables' records of team purchases, adds no reporting duty to the team, and guarantee 10 of product-purchasing stands. |
| `pt-finance` | Answer | Accept. Procurement's spend overview adds no reporting duty to the team. |

**Status: Agreed**

**Candidate wording:** Procurement's spend overview is built from Payables' records of team purchases, adds no reporting duty to the team, and guarantee 10 of `product-purchasing` stands (`mgmt-shared-operations`, `pt-finance`).

#### pt-084

**Question:** Architecture & Standards 7: licence advice as an input to purchasing, never a precondition; needs agreement from bss-legal

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-legal` | Already settled | Licence advice is an optional input to purchasing, never a precondition; the licence obligation binds whether or not advice was asked. |
| `pt-finance` | Answer | Accept. Licence advice is an input to purchasing, recorded on receipt, never a precondition. |

**Status: Agreed**

**Candidate wording:** Licence advice is an optional input to purchasing, recorded on receipt, never a precondition; the licence obligation binds whether or not advice was asked (`pt-finance`, `bss-legal`).

**Note:** `bss-legal` answers Already settled (Legal 6; Finance other 17).

**Agreement asked of an agent that did not answer this item:** `tech-architecture-standards`

#### pt-085

**Question:** Whether a team may hold a separate contract with, or order under, a shared vendor's contract

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-procurement-advisory` | Answer | Within this domain: advice treats a shared vendor's contract as one route among the routes open to a team. |
| `mgmt-shared-operations` | Answer | A team may not hold a separate contract with a vendor for the service that the shared contract already covers, because Procurement buys and holds the contract for anything more than one team uses. |
| `pt-finance` | Answer | A team may hold its own contract with a shared vendor, or order under Procurement's shared contract. |
| `tech-architecture-standards` | Answer | For a shared vendor (one every product depends on, recommended by the Technical Team, contract held by Procurement) a team holds no separate contract for that component and orders only under the shared contract, through Procurement. |

**Status: Divergent**

**Options (no recommendation):** A (`mgmt-shared-operations`, `tech-architecture-standards`): a team holds no separate contract for a service or component a shared contract already covers and orders under the shared contract through Procurement; a team's own purchase of what the shared contract does not cover stays its own within its limits. B (`pt-finance`): a team may hold its own contract with a shared vendor or order under Procurement's shared contract, staying within its outside-buying limit and signing by the same single limit check, and its own contract does not remove the vendor from the shared list. (`bss-procurement-advisory`: advice lists a shared vendor first and also sets out a separate team contract within the team's limits; it stands aside on whether a team may order under the shared contract.)

#### pt-099

**Question:** Whether the member whose own TMLU or removal is decided counts as having a personal stake, and whether a candidate takes part in the decision (`pt.undecided.personal-stake-in-decision`)

| Agent | Response | One-line summary |
| --- | --- | --- |
| `mgmt-strategy-governance` | Answer | A decision about a member's own removal is a stake particular to that member: the member declares it and stands aside from the consensus, and is heard first. |
| `pt-management` | Answer | (a) a candidate for a role stands aside from the decision on their own selection; (b) the member whose removal is decided has a personal stake: declares it, stands aside from the decision, and is heard in the TMLU review first; (c) a member's own TMLU is not ... |

**Status: Agreed**

**Candidate wording:** A candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first; a member's own TMLU is not a stake to stand aside from, because the member takes part as a party to it; `pt.undecided.personal-stake-in-decision` is worded "A member declares a stake particular to them and stands aside; a stake every decider shares is declared and does not stop the decision" (`mgmt-strategy-governance`, `pt-management`).

**Note:** Finding from `mgmt-strategy-governance`: Governance's conflict-of-interest rule is recorded (Product Team decisions-steward-survey Management other 18 and Finance 2; Management decisions-steward-survey Team Management 10: only a stake particular to one member counts, the member declares it and stands aside, and a shared stake is declared and the decision goes ahead); the register's note that it is "not recorded anywhere" is out of date. `pt-management` says the rule text is not recorded and its own (b) and (c) are proposals.

#### pt-110

**Question:** Whether `pt.undecided.corporate-brand-rules-for-product-marketing` is settled by the product-brand decision (GTM 12) in Product positioning, Marketing materials production and Campaign management

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-marketing-analytics-enablement` | Already settled | Yes. Marketing & Analytics Enablement 9 settles it: corporate brand rules are advice for product marketing, not binding, unless Standards approves them as a standard. |
| `pt-go-to-market` | Answer | GTM 12 settles it for material that carries only the product brand: retire `pt.undecided.corporate-brand-rules-for-product-marketing` in Product positioning, Marketing materials production and Campaign management. |

**Status: Agreed**

**Candidate wording:** Retire `pt.undecided.corporate-brand-rules-for-product-marketing` in Product positioning, Marketing materials production and Campaign management, because corporate brand rules do not bind a product brand (GTM 12; Marketing & Analytics Enablement 9: advice unless Standards approves a standard) (`bss-marketing-analytics-enablement`, `pt-go-to-market`); `pt-go-to-market` alone adds, as a Proposal, that for material naming both brands the corporate brand's rules apply to the corporate brand's own name and marks.

**Note:** `bss-marketing-analytics-enablement` answers Already settled.

**Agreement asked of an agent that did not answer this item:** `mgmt-strategy-governance`

#### pt-124

**Question:** Domain map open question 7c: whether the need or the selection may be delegated to one member

| Agent | Response | One-line summary |
| --- | --- | --- |
| `bss-coaching-advice` | Answer | No. The need and the selection may not be delegated to one member: the team decides both by consensus. |
| `pt-management` | Already settled | The need's approval sits with the membership role; the role description is agreed inside the consensus to open the vacancy; selection is always collective and never delegated. |

**Status: Divergent**

**Options (no recommendation):** A (`bss-coaching-advice`, Answer): neither the need nor the selection may be delegated to one member; the team decides both by consensus, and may delegate only preparing (screening, interviewing, drafting), the consensus then covering the result. B (`pt-management`, Already settled by Product Team decisions-steward-survey Management 1): the need's approval sits with the membership role, the role description is agreed inside the consensus to open the vacancy, and selection is always collective and never delegated.


## Agreement asked of an agent that did not answer the item

A responder wrote "Needs agreement from X", and X has no row for the item in `round-1/`. These agents must answer these items in round 2 if the candidate is to stand.

| Item | Status | Missing agent(s) |
| --- | --- | --- |
| mgmt-065 | Agreed | `mgmt-shared-operations` |
| mgmt-071 | Divergent | `mgmt-strategy-governance` |
| mgmt-075 | Agreed | `bss-service-management` |
| bss-040 | Agreed | `bss-procurement-advisory`, `bss-team-management` |
| bss-060 | Agreed | `mgmt-finance-investor-relations`, `mgmt-human-resources`, `pt-product-development` |
| bss-064 | Agreed | `bss-legal` |
| bss-065 | Agreed | `mgmt-team-management`, `tech-team-management` |
| bss-066 | Agreed | `bss-team-management` |
| bss-067 | Agreed | `bss-team-management`, `mgmt-human-resources` |
| bss-081 | Agreed | `mgmt-finance-investor-relations` |
| bss-118 | Agreed | `bss-coaching-advice` |
| tech-058 | Agreed | `tech-experimentation-innovation` |
| tech-071 | Agreed | `bss-data-management-security`, `tech-architecture-standards`, `tech-experimentation-innovation`, `tech-knowledge-engineering` |
| tech-072 | Agreed | `mgmt-shared-operations` |
| tech-075 | Agreed | `pt-product-development` |
| tech-078 | Agreed | `mgmt-shared-operations` |
| pt-021 | Divergent | `mgmt-strategy-governance` |
| pt-055 | Agreed | `mgmt-team-management` |
| pt-111 | Divergent | `pt-finance` |
| mgmt-056 | Agreed | `mgmt-shared-operations` |
| mgmt-080 | Agreed | `mgmt-human-resources` |
| mgmt-086 | Agreed | `mgmt-strategy-governance` |
| bss-017 | Agreed | `mgmt-strategy-governance` |
| tech-042 | Agreed | `tech-delivery-practices-tooling` |
| tech-054 | Divergent | `tech-architecture-standards` |
| tech-056 | Agreed | `bss-data-management-security` |
| pt-023 | Agreed | `mgmt-risk-compliance` |
| pt-050 | Agreed | `mgmt-finance-investor-relations` |
| pt-084 | Agreed | `tech-architecture-standards` |
| pt-110 | Agreed | `mgmt-strategy-governance` |

## Close readings (status could be reversed in round 2)

- **Agreed, but the answers differ in a detail only one agent states:** bss-035 (secondary mode and owning role only from `mgmt-team-management`), mgmt-062 (two different stage-text wordings), mgmt-073 (privacy link only from `mgmt-shared-operations`), pt-010 (glossary term only from `pt-product-development`), pt-053 (different edges added), tech-055 (the two answers name different decision capabilities), tech-073 (two additions, and a stage 3 that shifts the other answer's stage 4).
- **Agreed although one responder said Already settled and the other gave an Answer in the same direction:** bss-048, bss-068, pt-084 and pt-093, and tech-043 and tech-051 (the answers differ on whether the row already exists; the outcome, one row, is the same).
- **Divergent although the answers may be partly compatible:** tech-052 (two different rows; they conflict only if `tech-ai-agent-engineering`'s "only one hand-over still lacks a row" is read to cover the other), tech-060 (whether an assessment may feed the match), tech-062 (`bss-legal` says E, `tech-talent-development` gives a rule), mgmt-085 (both are labelled Proposal and agree on several subjects), pt-021 (agree no consensus is needed to send the request, differ on whether the row exists).
- **Single-answer items** are marked Agreed because no Answer contradicts the one given; round 2 is where the agents named in the register row confirm it. The list of agents asked for agreement but silent is in the table above.

## Counts by status (end)

| Status | Items | Ids |
| --- | --- | --- |
| Agreed | 137 | see the items |
| Settled already | 4 | bss-016, bss-069, bss-086, pt-123 |
| Not a team question | 0 | none |
| Divergent | 33 | bss-057, bss-059, bss-061, mgmt-058, mgmt-071, mgmt-076, mgmt-079, mgmt-085, pt-014, pt-021, pt-029, pt-052, pt-056, pt-057, pt-075, pt-076, pt-085, pt-111, pt-124, tech-040, tech-041, tech-045, tech-052, tech-054, tech-059, tech-060, tech-062, tech-063, tech-066, tech-074, tech-076, tech-079, tech-081 |
| No answer | 1 | mgmt-099 |
| No answer (all stood aside) | 1 | pt-038 |
| **All** | **176** | |

### By group

| Group | Agreed | Settled already | Divergent | No answer | Items |
| --- | --- | --- | --- | --- | --- |
| Management Team (agents `mgmt-*`) (28) | 25 | 0 | 2 | 1 | 28 |
| Business Support Team (agents `bss-*`) (27) | 25 | 2 | 0 | 0 | 27 |
| Technical Team (agents `tech-*`) (21) | 19 | 0 | 2 | 0 | 21 |
| Durion Product Team (agents `pt-*`) (22) | 18 | 1 | 3 | 0 | 22 |
| Owned by the Management Team (17) | 14 | 0 | 3 | 0 | 17 |
| Owned by the Business Support Team (17) | 13 | 1 | 3 | 0 | 17 |
| Owned by the Technical Team (21) | 9 | 0 | 12 | 0 | 21 |
| Owned by the Durion Product Team (23) | 14 | 0 | 8 | 1 | 23 |

## Agent to item ids it must respond to in round 2

Every agent named in a row's owning agents or note (in the registers) or named by a responder in "Needs agreement from". Support agents are not listed. The count is the number of items.

| Agent | Items | Item ids |
| --- | --- | --- |
| `bss-coaching-advice` | 13 | bss-006, bss-035, bss-047, bss-062, bss-065, bss-066, bss-116, bss-118, mgmt-080, mgmt-082, pt-073, pt-124, tech-066 |
| `bss-data-management-security` | 21 | bss-039, bss-041, bss-048, bss-057, bss-058, bss-059, bss-060, bss-061, bss-078, mgmt-073, mgmt-090, pt-014, pt-056, pt-074, pt-082, tech-042, tech-047, tech-052, tech-056, tech-071, tech-076 |
| `bss-financial-advisory` | 8 | bss-010, bss-027, bss-053, bss-054, bss-055, bss-069, bss-080, bss-081 |
| `bss-legal` | 16 | bss-013, bss-017, bss-037, bss-048, bss-064, bss-076, bss-119, bss-120, mgmt-056, mgmt-057, mgmt-058, pt-023, pt-080, pt-084, tech-045, tech-062 |
| `bss-marketing-analytics-enablement` | 4 | bss-064, mgmt-086, pt-048, pt-110 |
| `bss-people-enablement` | 6 | bss-030, bss-033, bss-038, bss-041, bss-067, mgmt-073 |
| `bss-procurement-advisory` | 11 | bss-022, bss-033, bss-040, bss-054, bss-068, bss-086, mgmt-055, pt-085, tech-044, tech-045, tech-061 |
| `bss-service-management` | 6 | bss-013, bss-016, bss-038, bss-040, mgmt-075, mgmt-076 |
| `bss-team-management` | 8 | bss-040, bss-049, bss-055, bss-066, bss-067, bss-073, bss-083, bss-118 |
| `mgmt-finance-investor-relations` | 14 | bss-010, bss-027, bss-060, bss-081, mgmt-056, mgmt-057, mgmt-058, mgmt-059, mgmt-065, mgmt-067, mgmt-077, mgmt-082, pt-050, pt-057 |
| `mgmt-human-resources` | 23 | bss-060, bss-061, bss-067, mgmt-062, mgmt-063, mgmt-067, mgmt-069, mgmt-070, mgmt-078, mgmt-079, mgmt-080, mgmt-084, mgmt-089, mgmt-090, mgmt-091, mgmt-092, mgmt-093, mgmt-094, mgmt-095, mgmt-096, mgmt-097, tech-059, tech-063 |
| `mgmt-risk-compliance` | 12 | mgmt-056, mgmt-061, mgmt-065, mgmt-066, mgmt-068, mgmt-071, mgmt-080, mgmt-089, pt-023, pt-029, pt-056, tech-068 |
| `mgmt-shared-operations` | 25 | bss-039, bss-041, bss-059, mgmt-055, mgmt-056, mgmt-058, mgmt-060, mgmt-065, mgmt-068, mgmt-071, mgmt-072, mgmt-073, mgmt-074, mgmt-075, mgmt-076, mgmt-081, mgmt-082, mgmt-091, mgmt-098, pt-083, pt-085, tech-072, tech-073, tech-078, tech-081 |
| `mgmt-strategy-governance` | 17 | bss-013, bss-017, bss-119, mgmt-057, mgmt-066, mgmt-071, mgmt-083, mgmt-085, mgmt-086, mgmt-087, mgmt-088, pt-021, pt-022, pt-050, pt-099, pt-110, tech-066 |
| `mgmt-team-management` | 6 | bss-035, bss-065, mgmt-064, mgmt-069, mgmt-085, pt-055 |
| `pt-customer-experience` | 4 | pt-056, pt-096, pt-108, pt-109 |
| `pt-finance` | 17 | bss-022, bss-053, bss-086, mgmt-061, pt-028, pt-031, pt-032, pt-050, pt-054, pt-055, pt-082, pt-083, pt-084, pt-085, pt-093, pt-111, pt-123 |
| `pt-go-to-market` | 10 | bss-017, pt-021, pt-022, pt-023, pt-048, pt-052, pt-057, pt-071, pt-109, pt-110 |
| `pt-management` | 18 | mgmt-061, mgmt-078, mgmt-079, pt-002, pt-021, pt-028, pt-029, pt-030, pt-031, pt-038, pt-039, pt-059, pt-073, pt-074, pt-099, pt-123, pt-124, tech-060 |
| `pt-product-development` | 18 | bss-037, bss-039, bss-059, bss-060, pt-002, pt-010, pt-014, pt-029, pt-043, pt-046, pt-052, pt-053, pt-054, pt-111, tech-051, tech-054, tech-074, tech-075 |
| `pt-product-evolution` | 9 | pt-030, pt-053, pt-059, pt-075, pt-076, pt-093, pt-096, pt-111, tech-079 |
| `pt-product-ontology` | 8 | bss-061, pt-006, pt-007, pt-010, pt-053, pt-080, tech-055, tech-056 |
| `tech-ai-agent-engineering` | 5 | tech-039, tech-040, tech-041, tech-052, tech-071 |
| `tech-architecture-standards` | 23 | bss-057, bss-068, mgmt-055, mgmt-060, mgmt-098, pt-084, pt-085, tech-042, tech-043, tech-044, tech-045, tech-046, tech-048, tech-049, tech-050, tech-051, tech-054, tech-057, tech-070, tech-071, tech-072, tech-077, tech-078 |
| `tech-delivery-practices-tooling` | 9 | bss-057, pt-038, tech-039, tech-042, tech-074, tech-075, tech-076, tech-077, tech-078 |
| `tech-experimentation-innovation` | 11 | mgmt-076, pt-075, tech-046, tech-047, tech-053, tech-054, tech-058, tech-071, tech-073, tech-079, tech-081 |
| `tech-knowledge-engineering` | 12 | bss-061, mgmt-098, pt-007, pt-076, tech-040, tech-041, tech-043, tech-055, tech-056, tech-057, tech-058, tech-071 |
| `tech-talent-development` | 9 | bss-038, bss-061, mgmt-062, tech-059, tech-060, tech-061, tech-062, tech-063, tech-064 |
| `tech-team-management` | 10 | bss-065, mgmt-062, mgmt-063, pt-039, tech-065, tech-066, tech-067, tech-068, tech-069, tech-070 |
