---
id: mgmt:domain-model/review/open-register/round-2-outcome
status: draft
owner: Management Team (Governance)
---

# Open register: round 2 outcome (consent)

Collated by the knowledge steward on 9 December 2026 from `ROUND-2.md`, `ROUND-2-BRIEF.md` and the 29 files in `round-2/`. **This file settles nothing and invents nothing.** It records, for each of the 176 T items, what each responding agent said in round 2 and whether the responses reach consent. Every wording below is a proposal until The Board's answer is recorded. Where an agent made a condition of consent, the condition is folded into the wording or listed beside the option; the wordings are the candidates and options of `ROUND-2.md` and the agents' own words.

## Results

- **Consent:** every responding agent can live with one wording (Agreed or Settled items: the candidate, with any wording an agent made a condition folded in; Divergent items: the one option no agent objects to and every agent named can live with).
- **Consent, choice of options:** more than one option is acceptable to every agent; the options, preferences and conditions are listed and no choice is made here.
- **Unresolved:** some agent objects to every option, or conditions conflict.
- **No answer:** nobody answered.
- Agents who stood aside are not counted against consent. In round 2 the 29 agents gave 354 responses (340 "Can live with", 14 "Stand aside"); none was a formal "Objection", and the conditions and objections to particular options are inside the "Can live with" responses and quoted below.

## Counts by result

| Result | Items |
| --- | --- |
| Consent | 152 |
| Consent, choice of options | 20 |
| Unresolved | 2 |
| No answer | 2 |
| **All** | **176** |

Of the 152 Consent items, 11 were Divergent in round 1 and are resolved to one option (mgmt-079, pt-014, pt-021, pt-029, pt-056, pt-124, tech-041, tech-052, tech-054, tech-060, tech-062).

## The items

#### mgmt-059

**Question:** `mgmt:journey/credit-facility-lifecycle` lender-arrangement stage still names `bss:role/contract-counsel`.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with. My round 1 answer, the same as for the capital raise.

**Result: Consent.** Final wording: Yes, do the same as the capital raise. In `mgmt:journey/credit-facility-lifecycle`, stage "Arrangement with the lender" uses `mgmt:role/treasurer`, `mgmt:role/corporate-buyer` and `bss:role/regulatory-advisor`; `bss:role/contract-counsel` is removed. (`mgmt-finance-investor-relations`)

#### mgmt-064

**Question:** Mode and `mode_reason` of `mgmt:capability/team-decision-recording` after it was narrowed.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-team-management`: Can live with. It is my own answer.

**Result: Consent.** Final wording: Set `mgmt:capability/team-decision-recording` to mode `ai-assisted`, with `mode_secondary: [deterministic]` (stable ids, store and reopening rules), provider `in-house`. New `mode_reason`: "AI can help a person enter a binding decision received from outside the team and prepare a correction; a person enters or approves each; the team's own outcome is already the entry (Team Management 1) and is not drafted here." Then close open question 13 of the entry. (`mgmt-team-management`)

#### mgmt-065

**Question:** Capability for fraud that implicates the Financial controller (investigated under Compliance by an outside investigator), and the branch of `mgmt:journey/suspected-financial-fraud`.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with. Removing the Financial controller from stages 4 to 6 of the branch matches my input: Accounting & financial reporting cannot investigate a fraud implicating the person who leads its fraud controls.
- `mgmt-risk-compliance`: Can live with. It is my own proposal. It follows the domain map: fraud implicating the Financial controller is investigated under Compliance with an outside investigator (steward survey Risk & Compliance 15).
- `mgmt-shared-operations`: Can live with [candidate, with one added clause]. Add: "the outside investigator is engaged through Corporate purchasing, instructed by Compliance." Any outside party Durion pays goes through Procurement's Suppliers row. I would object if the investigator were engaged by Compliance directly.

**Result: Consent.** Final wording: Add `mgmt:capability/controller-fraud-outside-investigation` ("Outside investigation of fraud implicating the Financial controller"), `part_of` `mgmt:subdomain/compliance`, mode `human-only`, provider `third-party` (outside investigator engaged through Corporate purchasing, instructed by Compliance), accountable role `mgmt:role/compliance-officer`. In `mgmt:journey/suspected-financial-fraud`, stage 4 ("Investigation of the facts and loss") branches: when the suspected person is the Financial controller, this capability replaces `financial-fraud-investigation` at stage 4, and the Financial controller is removed from the roles of stages 4 to 6 in that branch, where `mgmt:role/compliance-officer` takes them. (`mgmt-risk-compliance`)

**Knock-on:** Corporate purchasing is the engagement route for the outside investigator (Procurement's Suppliers row, `mgmt-shared-operations`).

#### mgmt-066

**Question:** Capability that sets the risk appetite, and the edge from `delegated-limit-setting` to it.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with. Governance drafts the appetite from Enterprise risk's input and the board approves it (context map row 42, decided 7 December 2026). Enterprise risk's reporting then `requires` the set appetite.
- `mgmt-strategy-governance`: Can live with. It is my own wording, and it follows the 7 December 2026 decision that Governance drafts the appetite and the board approves it (context-map row 42).

**Result: Consent.** Final wording: Add one candidate capability `mgmt:capability/risk-appetite-setting` ("Risk appetite setting") in `mgmt:subdomain/governance`: drafts the risk appetite from Enterprise risk's input, and again when a risk cannot be brought within appetite, and submits it for the board's approval. Mode `ai-assisted`, provider `in-house`, `mode_reason`: "The board approves the appetite; people decide, AI models the effect of candidate values." Edges: `mgmt:capability/delegated-limit-setting` `requires` `risk-appetite-setting`; `mgmt:capability/risk-appetite-reporting` `requires` it; `risk-appetite-setting` `relates_to` `mgmt:capability/board-reporting`. `risk-appetite-reporting` stays a report only. (`mgmt-strategy-governance`)

#### mgmt-067

**Question:** Testing before a loaded pay rate takes effect.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with. Testing in `hr-payroll-system-configuration` before the rate takes effect is consistent with my input; Payables and the books take no part.
- `mgmt-human-resources`: Can live with. Mine. Payroll & benefits owns the configuration, so the test is a precondition there; the pay rate load stays with `role-and-pay-frameworks`.

**Result: Consent.** Final wording: The testing sits in `mgmt:capability/hr-payroll-system-configuration` (Payroll & benefits) as a precondition: a loaded pay rate takes effect only after the configuration change that carries it has been tested; no new capability, and the load stays with `mgmt:capability/role-and-pay-frameworks` (`mgmt-human-resources`; `mgmt-finance-investor-relations` stands aside).

#### mgmt-068

**Question:** Register of exceptions to standards.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with. Enterprise risk keeps only the risk entry each exception creates, which is the position I gave in round 1.
- `mgmt-shared-operations`: Can live with. It is my own answer; `standards-exception-and-non-conformance-handling` is the register.

**Result: Consent.** Final wording: No new capability: the exceptions register is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling`, and Enterprise risk's register holds only the risk entry each exception creates (`mgmt-shared-operations`; `mgmt-risk-compliance` stands aside with the same position).

#### mgmt-069

**Question:** Whether Responsibility allocation is used at stage 1 of `mgmt:journey/mgmt-member-hiring` ("consider").

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Stand aside. Responsibility allocation in the Management Team's own hiring is for `mgmt-team-management`; I have no stake.
- `mgmt-team-management`: Can live with. It is my own answer. The founder-role deviation is a recorded exception, not a change to who holds the role.

**Result: Consent.** Final wording: Yes, use it. Add `mgmt:capability/responsibility-allocation` to stage 1 of `mgmt:journey/mgmt-member-hiring` as a "consider" use only (it informs the need, and no hand-over edge is drawn): the team considers how a new member's responsibilities would be allocated when it states the need. Record the founder-role case (CEO and CTO, where the board states the need) as the journey's recorded deviation. (`mgmt-team-management`)

#### mgmt-070

**Question:** Provider of `well-being-programmes` (graph says in-house).

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine; Organizational well-being chooses providers and Procurement sources and holds the contract (steward survey Human Resources 18).

**Result: Consent.** Final wording: Set `provider: third-party` on `mgmt:capability/well-being-programmes`, keep `mode: ai-assisted`, and reword `mode_reason` to: "Outside providers deliver well-being support; Organizational well-being chooses them and Procurement holds the contract; AI helps with scheduling, content and follow-up." (`mgmt-human-resources`)

#### mgmt-071

**Question:** "Risk appetite to Procurement": the row names no message.

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [B, and A with one change]. Row 102 does name the message ("Risk appetite; continuity-plan check; accepted supplier risk assessment"), so B holds. The one change is that the appetite crossing to Procurement is the appetite Governance has set and the board has approved, applied in Enterprise risk's assessment. Enterprise risk does not originate it, which is what A says. I can live with the row if its wording says so.
- `mgmt-shared-operations`: Can live with [B preferred; A only if row 102 keeps the content]. Management context-map row 102 (Enterprise risk, Procurement both ways) already names risk appetite, the continuity-plan check and the accepted supplier risk assessment, so B is settled. I can live with A only if the approved appetite still reaches Procurement on that row, with Governance as sender, and the other two messages stay. I would object if the row were removed.
- `mgmt-strategy-governance`: Can live with [B; A also]. Row 102 names its message (risk appetite; continuity-plan check; accepted supplier risk assessment), so B stands. I can also live with A if it says the approved appetite reaches Procurement through Governance, because the board approves the appetite after Governance drafts it. I only object to wording that makes Enterprise risk the author of the appetite.

**Result: Consent, choice of options.** Acceptable to every agent: A or B (as collated).

Stated preferences:

- `mgmt-risk-compliance`: B; A with one change
- `mgmt-shared-operations`: B preferred; A only if row 102 keeps its content
- `mgmt-strategy-governance`: B; A also

Conditions:

- B: no condition; `mgmt-strategy-governance` objects only to wording that makes Enterprise risk the author of the appetite.
- A: the appetite crossing to Procurement is the appetite Governance has set and the board has approved, applied in Enterprise risk's assessment; Enterprise risk does not originate it (`mgmt-risk-compliance`, `mgmt-strategy-governance`: it reaches Procurement through Governance). Row 102 keeps its content, with Governance as sender, and the other two messages stay; `mgmt-shared-operations` objects if the row were removed.

Options as collated in round 1 (not chosen here):

> A (`mgmt-risk-compliance`): nothing crosses from Enterprise risk to Procurement under "Risk appetite to Procurement"; strike that wording from Enterprise risk's side; the message is "approved risk appetite", Governance to Procurement. B (`mgmt-shared-operations`, Already settled): the row names its message (Management context-map.md row 102): risk appetite goes from Enterprise risk to Procurement and the accepted assessment goes back.

**Knock-on:** Management context-map row 102 (Enterprise risk, Procurement both ways) names the message; neither option removes it.

#### mgmt-072

**Question:** Supplier-exit journey: edge from consensus to the exit.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. It is my answer: no new edge, because the graph already has `mandatory-cross-team-change-coordination` `requires` `consensus-decision-making`, plus a `uses` at stage 4 of `supplier-exit`.

**Result: Consent.** Final wording: Draw no edge between the two capabilities, because `mgmt:capability/mandatory-cross-team-change-coordination` `requires` `mgmt:capability/consensus-decision-making` already (graph, basis "Shared Operations 4, 5"). In `mgmt:journey/supplier-exit`, add a `uses` of `mgmt:capability/consensus-decision-making` to stage 4, "Decision to exit". (`mgmt-shared-operations`)

#### mgmt-074

**Question:** Link from the requesting subdomain to Payables (confirmation of receipt).

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. It is my answer. The named subdomains come from the existing purchase rows.

**Result: Consent.** Final wording: One row to Payables, "Confirmation of receipt before an invoice is payable", from each Management subdomain that raises a corporate purchase. Named from the existing purchase rows: Workplace technology & support, Organizational well-being, Disputes & claims and Governance. A subdomain that later raises purchases is added to the row. (`mgmt-shared-operations`)

#### mgmt-075

**Question:** Link from Shared services management to the providing team.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-service-management`: Can live with. `bss:subdomain/service-catalog-service-levels` is the Business Support side of the two-way "Service review reports and proposed improvements" rows (Management map lines 336 and 370). Proposals go out, and adoption or decline comes back. Knock-on: the Business Support context map does not yet name that row, so the same row with the subdomains named must be added to both maps (rule: a link appears in both teams' maps).
- `mgmt-shared-operations`: Can live with. It names the providing subdomains on the existing two-way rows 336 and 370 and adds no new link.

**Result: Consent.** Final wording: Link from `mgmt:subdomain/shared-services-management` to the providing team's side: Business Support `bss:subdomain/service-catalog-service-levels`, and for the Technical Team the subdomain that provides the reviewed service (see mgmt-076). The improvements go out as proposals. The providing team's adoption or decline comes back and is recorded for follow-up. This is the existing two-way "Service review reports and proposed improvements" rows (336 and 370) with those subdomains named. (`mgmt-shared-operations`)

**Knock-on:** Context-map row missing: the Business Support context map does not yet name the two-way "Service review reports and proposed improvements" rows (Management map lines 336 and 370); add the same row with the subdomains named to both maps (`bss-service-management`).

#### mgmt-077

**Question:** Placement of `mgmt:capability/calculated-allocation-confirmation` in Accounting & financial reporting.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with. My round 1 answer.

**Result: Consent.** Final wording: Confirm: `mgmt:capability/calculated-allocation-confirmation` is `part_of` `mgmt:subdomain/accounting-financial-reporting`. (`mgmt-finance-investor-relations`)

#### mgmt-081

**Question:** Mode of `company-software-administration` (deterministic with AI-led secondary) and its approval blocks.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. It is my own answer (`deterministic` with secondary `ai-led-human-approved`).

**Result: Consent.** Final wording: Confirm the mode pair `deterministic` with secondary `ai-led-human-approved` for `mgmt:capability/company-software-administration`. The approval blocks stay only on changes to payroll, finance or billing access, which Business Support's Identity & access management approves. The standard software bundle has no per-joiner approval. (`mgmt-shared-operations`)

#### mgmt-083

**Question:** `corporate-records-keeping`: official mail routed by rule with no approval against an approval step in the tool design.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with. It is my own wording. Routing official mail is deterministic; officer approval stays on changes to the register, minutes and registered-agent record.

**Result: Consent.** Final wording: Keep `mgmt:capability/corporate-records-keeping` as it is (primary `ai-led-human-approved`, secondary `deterministic`). Change only its tool design: the operation that receives and routes official mail has no approval block and is the deterministic part; officer approval stays on the operations that change the register of directors and officers, board minutes and resolutions, and the registered-agent record. (`mgmt-strategy-governance`)

#### mgmt-084

**Question:** `pay-and-reward-decisions` keeps approve and decline operations although a role's published rate applies by rule.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine; the published rate applies by rule, so review after effect fits.

**Result: Consent.** Final wording: Remove the approve and decline operations from the tool design of `mgmt:capability/pay-and-reward-decisions` (`approve-pay-and-reward-decision`, `decline-pay-and-reward-decision`) together with their approval blocks and the codes `mgmt.not-ready.pay-and-reward-decision-not-approved` and `mgmt.declined.pay-and-reward-decision-not-approved` once nothing cites them. Replace `propose-pay-and-reward-decision` with a deterministic operation applying the role's published rate, with review after effect only. Keep `check-pay-within-published-rates`. (`mgmt-human-resources`)

#### mgmt-085

**Question:** Which matters fall under which subject in the Management Team's own-deadlock route.

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [A (mine); B also]. I prefer A, but B gives the same result on strategy, people, hiring and the reserved debt, equity and sale. I can live with B if Governance keeps the classification on the executive decision list and the board approves any change, as in A.
- `mgmt-team-management`: Can live with [A or B (both)]. Both classify by the owning domain of the matter. A is more precise (technical only where the matter is technical), and I can live with it. I can also live with B. Either is a proposal until the Board agrees, and the reserved list may be policy content (P). My one condition for A is that a matter fitting no subject or two stays direction only, never a tie-break inside the team (principle 10).

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `mgmt-strategy-governance`: A (its own); B also
- `mgmt-team-management`: A or B (both); A is more precise

Conditions:

- B: Governance keeps the classification on the executive decision list and the board approves any change, as in A (`mgmt-strategy-governance`).
- A: a matter that fits no subject or two stays direction only, never a tie-break inside the team (principle 10) (`mgmt-team-management`).

Note: Both agents note the reserved list may be policy content (P).

Options as collated in round 1 (not chosen here):

> Both answers are labelled Proposal and agree on the subjects for strategy and product direction (CEO settles), people and hiring (direction only) and the reserved debt, equity and sale of the company (both, no tie-breaker). They differ on the rest. A (`mgmt-strategy-governance`): Technical matters (CTO settles) are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals; finance and sales (direction only) include a team's pricing or contract above the limit; a matter that fits no subject or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement) is direction only; Governance keeps the classification on the executive decision list and the board approves a change. B (`mgmt-team-management`): Technical matters (CTO settles) are all matters in Shared Operations (standards, workplace technology and procurement of technology) and the product's technical direction; Risk & Compliance matters and anything fitting no class are direction only until the Board says otherwise; a matter spanning two classes is direction only.

#### mgmt-087

**Question:** Who decides when an emergency touches both the CEO's and the CTO's domains.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with. It is my own wording; the board is the tie-breaker for the founder-level pair only (teams have none, the C-suite may).

**Result: Consent.** Final wording: When an emergency touches both domains, the CEO and the CTO each decide the part in their own domain and decide the shared part together by consensus, for the emergency's duration only, reviewed afterwards as for any emergency decision. If they cannot agree in the time the emergency allows, the shared part goes to the board, which is the tie-breaker for the founder-level pair (the C-suite may have tie-breakers, teams may not). Governance tells the board at once through `mgmt:capability/board-reporting`. If one executive is unavailable the other acts, as recorded. (`mgmt-strategy-governance`)

#### mgmt-088

**Question:** Which other decisions belong to the CEO or the CTO.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with. It is my own wording: no additions beyond the recorded list; a later addition needs a recorded decision and board approval.

**Result: Consent.** Final wording: No additions. The list Governance keeps is the ones recorded: the outcome of a complaint about a member below C-level (CEO and CTO jointly); the CTO's agreement to a shared vendor's risk assessment and exit plan; the CTO's agreement to a standard; the subjects on which the CEO's or the CTO's answer settles a Management Team deadlock; a termination (both); binding emergency decisions by domain. Everything else outside the board's reserved set is decided by Management Team consensus. Open question 6 of the domain map is closed apart from the both-domains emergency (mgmt-087); a later addition needs a recorded decision and the board's approval. (`mgmt-strategy-governance`)

#### mgmt-089

**Question:** How Compliance's obligations register and the published conditions of employment relate when a condition is required by law.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine, with `mgmt-risk-compliance`.
- `mgmt-risk-compliance`: Can live with. It matches my round 1 answer: the obligations register is the single source of a legal requirement.

**Result: Consent.** Final wording: Compliance's obligations register is the single source for any condition required by law; `mgmt:capability/conditions-of-employment-publication` in Talent acquisition publishes the condition citing its register entry without restating the legal text, with the graph edge `relates_to` `mgmt:capability/obligations-register-publication`, role "source of a legally required condition"; a condition Durion sets itself is published in Talent acquisition alone (`mgmt-human-resources`, `mgmt-risk-compliance`).

#### mgmt-091

**Question:** Whether a screening provider is an external party on the context map, bought through Procurement and subject to vendor security requirements.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine, with `mgmt-shared-operations`; Procurement buying the provider is consistent with the Human Resources 18 route.
- `mgmt-shared-operations`: Can live with. A screening provider is an external party reached through an anti-corruption layer, bought by Procurement, with the security and privacy checks and the sanctions check as conditions of signature.

**Result: Consent.** Final wording: A screening provider is an external party on the Management context map, connected through an anti-corruption layer from Employment & separation (the background check capability), bought by Procurement as a corporate purchase, and subject to the vendor security and privacy checks and the sanctions check as conditions of signature (`mgmt-human-resources`, `mgmt-shared-operations`).

#### mgmt-092

**Question:** Whether the employment-eligibility and background checks sit in Employment & separation or beside intake in Talent acquisition.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine.

**Result: Consent.** Final wording: Keep both checks (`mgmt:capability/employment-eligibility-verification`, `mgmt:capability/pre-employment-background-check`) in Employment & separation as the graph has them. New-hire intake in Talent acquisition receives the result (met or not met) and does not run the checks. (`mgmt-human-resources`)

#### mgmt-093

**Question:** Whether other journeys that use new-hire intake use the three check capabilities, and whether the conditions apply to a transfer or member exchange.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine.

**Result: Consent.** Final wording: Every journey that reaches new-hire intake for a person new to Durion as an employee (any team's hire, a new venture's first members, a team rebuild, a placed new hire) uses the published conditions and eligibility verification; the background check runs only where a published condition calls for it. A transfer between teams or a member exchange involves no new employment, so it uses none of the three: it goes through Advancement outcome intake in Talent retention. (`mgmt-human-resources`)

#### mgmt-094

**Question:** Whether the offer of employment comes before the checks and approval (a conditional offer) or after them.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine; the order is the one the offer entry proposes.

**Result: Consent.** Final wording: Conditional offer first. Order: new-hire intake receives the selected person; offer of employment, conditional on the published conditions, and its acceptance; eligibility verification and background check; hire approval on the published conditions only; employment agreement; hand-over to the team on the first day. This is the order the offer entry proposes. (`mgmt-human-resources`)

#### mgmt-095

**Question:** What happens to a signed agreement when eligibility is not verified.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine.

**Result: Consent.** Final wording: If eligibility is not verified, intake declines the hire on that published condition and on no other ground; the conditional offer lapses by its own condition; no employment agreement is prepared and nothing is handed to the team. The team is told the hire does not proceed and its hiring journey returns to selection, then sourcing (Product Team route). The legal effect on an offer already accepted is evidence, not decided here. (`mgmt-human-resources`)

#### mgmt-096

**Question:** Hand-overs in the hiring journeys that have no context-map row.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine; the mirror rows are for the other teams' agents and the cartographer.

**Result: Consent.** Final wording: Draw rows only for crossings between domains or teams; hand-overs between Human Resources subdomains need none (one domain shares a model). Rows: (1) Candidate screening support (Business Support) to Talent acquisition: the applicant record (with `mgmt-078`); (2) Talent acquisition to each team's Membership & hiring: the hire handed over on the first day; (3) Employment & separation to the screening provider as an external party through the anti-corruption layer (`mgmt-091`). The joiner signal is already settled (`mgmt-001`). `context-map-cartographer` and the other teams' agents add the mirror rows. (`mgmt-human-resources`)

#### mgmt-097

**Question:** Disagreements between the teams' context maps on the Talent acquisition rows.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Mine. The mirror changes fall to the agents of the other team on each disagreement, named once the cartographer lists them.

**Result: Consent.** Final wording: For a Talent acquisition row, the Management map's description of what crosses holds, because Talent acquisition is Human Resources' subdomain, unless a recorded decision says otherwise (HR 8 and Product Team "Management 3" are such decisions); the other team's map is then changed to mirror it. `context-map-cartographer` lists the actual disagreements first. (`mgmt-human-resources`)

#### mgmt-099

**Question:** Whether a mention in `competency-questions.md` or review notes blocks retiring an error code.

**Round 1 status:** No answer

**Round 2 responses:**

- `mgmt-human-resources`: Stand aside. Retiring error codes and the status of review notes is a vocabulary matter for Standards and the consistency reviewer; I have no stake in Human Resources.

**Result: No answer.** Nobody gave an answer on this item in round 1 or round 2; every responder stood aside. It stays open.

**Knock-on:** `mgmt-human-resources` pointed to Standards and the consistency reviewer; neither is an agent asked in round 2.

#### bss-006

**Question:** How the suitability-check result is worded where the matter was a conduct or wage complaint

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own round 1 wording. It keeps coaching and complaint content out of the suitability-check result.

**Result: Consent.** Final wording: Where the matter was a conduct or wage complaint, the suitability-check result reads only "not the applicable step: referred to the complaint route" (team, date, result), with no mention of the complaint's kind, person, content or reasons. (`bss-coaching-advice`)

#### bss-016

**Question:** Whether a context-map row carries the published limits to Contract support

**Round 1 status:** Settled already

**Round 2 responses:**

- `bss-service-management`: Can live with. The row "Service catalog & service levels -> Contract support, the published delegated signature limit" exists at line 59 of the Business Support context map, so no new row is needed. Limit values stay policy content (mgmt-101).

**Result: Consent.** Final wording: The row exists in the Business Support context map ("Service catalog & service levels -> Contract support, the published delegated signature limit", line 59); no new row is needed (`bss-service-management`).

#### bss-030

**Question:** Mode and provider of `bss:capability/people-practice-materials-feedback` (both unset)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-people-enablement`: Can live with. It is my own round 1 answer; no one else has a stake.

**Result: Consent.** Final wording: Set `bss:capability/people-practice-materials-feedback` to mode `ai-assisted`, no secondary mode, provider `in-house`. (`bss-people-enablement`)

#### bss-033

**Question:** Confirm the mode of `training-provider-review` copied from Recruiting partner performance review (ai-autonomous, secondary deterministic)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-people-enablement`: Can live with. My own answer, and `bss-procurement-advisory` gives the same one.
- `bss-procurement-advisory`: Can live with. It is my own round 1 answer; the copied mode stays.

**Result: Consent.** Final wording: Keep the copied mode of `bss:capability/training-provider-review`: ai-autonomous, secondary deterministic, provider in-house (`bss-people-enablement`, `bss-procurement-advisory`).

#### bss-040

**Question:** Which Business Support capability places the order and confirms the spend for outside help (reading of `bss:capability/operating-budget-management` is the agent's)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with. Confirming the spend sits in `bss:capability/operating-budget-management` and sourcing advice stays advice in the purchase stage; the team or owning capability places the order, which matches "advice and guidance; the Product Team buys".
- `bss-service-management`: Can live with. Confirming the spend sits in `bss:capability/operating-budget-management` and the order is placed by the capability owning the affected service, per Service Management 1 and 2; that is my reading. Naming it in the purchase stage is fine.
- `bss-team-management`: Can live with. Confirming spend against the team's own budget sits in `operating-budget-management` (Team budget & profit-share allocation), and it places no order; the order stays with the owning service capability. I would object only if the wording made the budget capability place orders.

**Result: Consent.** Final wording: Yes. Confirming the spend for outside help against the Business Support Team's own budget sits in `bss:capability/operating-budget-management` (its description already covers confirming the team's own orders, claims and card spend against the operating budget). It does not place the order. The order is placed in the purchase stage of the shortfall journey (sourcing advice, contract, signature routing) by the capability that owns the affected service, per Service Management 1 and 2. Name this wording in the shortfall journey's purchase stage: "spend confirmed in `bss:capability/operating-budget-management`". (`bss-service-management`) Condition: the wording must not make the budget capability place orders (`bss-team-management`).

#### bss-047

**Question:** Mode of `kaizen-and-gemba-walk-organization`: it is AI-assisted, but AI may send walk invitations unattended (CA 9, Team Management 15)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own wording. Unattended invitations are limited to a walk a person set up and host.

**Result: Consent.** Final wording: Keep primary mode AI-assisted and keep `mode_secondary: ai-autonomous`, limited to sending invitations and settling logistics for a walk a person set up. Do not change the primary mode. The tool design drops "person present" for invitations and keeps review after effect. A person still hosts and sets up the walk. (`bss-coaching-advice`)

#### bss-048

**Question:** Whether an edge from `legal-hold-requests` to `legal-hold-handling` is drawn for lifting a hold

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with [candidate (no second edge)]. My answer was "if none exists"; `bss-legal` shows it exists, so no edge is added.
- `bss-legal`: Can live with. The single `triggers` edge exists and covers placing and lifting a hold.

**Result: Consent.** Final wording: No second edge: `bss:capability/legal-hold-requests` triggers `bss:capability/legal-hold-handling` covers placing and lifting a hold; a lift asked by Disputes & claims or Compliance goes from their own Management capabilities to `legal-hold-handling` with no Business Support edge (`bss-data-management-security`, `bss-legal`). No second edge is added (`bss-data-management-security`, after `bss-legal` showed the single `triggers` edge exists).

#### bss-049

**Question:** Journey stage-level changes for `bss:journey/service-performance-review` and the kaizen sharing journey (a walk shows only the process)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-team-management`: Can live with. It is my own answer: no stage changes, and the "process only" sentence goes in the stage description or `gap` text.

**Result: Consent.** Final wording: Change no stage's capability, order or number. In `bss:journey/service-performance-review`, reword the stage "Sharing through kaizen and gemba walks", and in `bss:journey/kaizen-gemba-walk` the stage that shows a team's process, so each states: "A walk shows only the process: no coaching content and nothing that identifies a member, unless that member agrees." Put it in the stage description or `gap` text, not in a new stage. (`bss-team-management`)

#### bss-054

**Question:** Whether budget-and-limit guidance is reviewed by a person (Finance other 16), which would change a graph mode

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. The decision "A person reviews Business Support's budget, expense and spend advice before it reaches a team" (Finance other 16) covers this capability. Procurement's agent reached the same result.
- `bss-procurement-advisory`: Can live with. It is my own round 1 answer; a person reviews the advice before it reaches a team (Finance other 16).

**Result: Consent.** Final wording: Change `bss:capability/budget-and-limit-guidance` from ai-autonomous to ai-led-human-approved, keep mode_secondary deterministic, with mode_reason citing Product Team decision Finance other 16 (`bss-financial-advisory`, `bss-procurement-advisory`).

#### bss-055

**Question:** Whether a team pricing limit is linked to the operating budget or profit share (pricing-limit half of FA 11)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. A team pricing limit is set by Governance and published through the service catalog. It has no dependency on the operating budget or profit share, and the notice-of-change row is kept.
- `bss-team-management`: Can live with. It is my own answer; no link is recorded, and only the FA 11 change notice is drawn.

**Result: Consent.** Final wording: No link exists and none is drawn between a team pricing limit and the operating budget or profit share; only the notice of a change to the limit is drawn, as the row FA 11 to Team budget & profit-share allocation (`bss-financial-advisory`, `bss-team-management`).

#### bss-058

**Question:** Context-map link: single-holder flags from Identity & access management to the holding team (Technical, Product Team, Management subdomains not named)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer.

**Result: Consent.** Final wording: The single-holder flag from `bss:capability/privileged-access-register` goes to **Membership & hiring** in the Product Team, the Technical Team and the Management Team (the team's side of a departure and its handover). The Management Team's break-glass reader is **Workplace technology & support**. (`bss-data-management-security`)

#### bss-060

**Question:** Context-map link: Data governance & stewardship to the Management owner of corporate data and to Product Teams (owning subdomains not named)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer.
- `mgmt-finance-investor-relations`: Can live with. Accounting & financial reporting owns the finance system's configuration and data, so it is the right target for financial records.
- `mgmt-human-resources`: Can live with. Payroll & benefits owns the configuration and data of the HR/payroll system, so it is the right Management target for HR/payroll data. Employee-record facts held by Employment & separation stay inside that same store.
- `pt-product-development`: Can live with. DevOps for customer data inside the product fits my side. Product ontologies are not a target.

**Result: Consent.** Final wording: The Data governance & stewardship link goes, in the Management Team, to **Payroll & benefits** (HR/payroll data) and **Accounting & financial reporting** (financial records), each for the data it owns; in each Product Team, to **DevOps** for customer data inside the product (the Product Team owns it). Product ontologies stay with their teams and are not a target. (`bss-data-management-security`)

#### bss-062

**Question:** Context-map link: which of Security policy & risk or Privacy & data protection sends the rule on what may be shown to Team & individual coaching

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own wording. Privacy & data protection sends the rule, and Security policy & risk co-authors for confidential material only.

**Result: Consent.** Final wording: The rule on what may be shown at a walk or shared as a pattern is sent from Privacy & data protection to Team & individual coaching (published language, constraint). Security policy & risk is named as a co-author for confidential material only. (`bss-coaching-advice`)

#### bss-064

**Question:** Context-map link: Regulatory & compliance advisory to the team subdomain that asked (Marketing 15)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. One team-level row from Regulatory & compliance advisory is enough; the advice is delivered to the asking subdomain, which fits "enables rather than gates".
- `bss-marketing-analytics-enablement`: Can live with. It is my own round 1 answer: one team-level row keeps the map small, and Business Support advises Product Teams rather than gating them. Needs agreement from `bss-legal`; I would object only if the row named each asking subdomain, which would multiply rows.

**Result: Consent.** Final wording: Add one context-map row at team level, not one per subdomain: Regulatory & compliance advisory -> Product Teams and Management Team, message "compliant alternatives to a legal question raised in method help", delivered to the team subdomain that asked. Name the asking subdomain in the message, not in the row. The row appears in both Business Support's and the Product Team's maps, and in Management's map. (`bss-marketing-analytics-enablement`) Condition: one team-level row only; not one row per asking subdomain (`bss-marketing-analytics-enablement`).

#### bss-065

**Question:** Context-map row for TMLU facilitation serving the Management Team and the Technical Team

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own wording. It widens the existing TMLU facilitation links to the Management and Technical Teams in both teams' maps.
- `mgmt-team-management`: Can live with. The row serves the Management Team's Responsibilities & TMLUs (CA 13). Facilitation advises and does not decide, so the row must not carry approval. Draw it in both maps and diagrams.
- `tech-team-management`: Can live with [candidate, with one wording change]. The Technical side of the row should name the Team Management domain's Responsibilities & TMLUs subdomain, not "own Team management subdomain" (Team Management is the domain; the five subdomains are in the domain map).

**Result: Consent.** Final wording: Draw the row: Business Support, TMLU facilitation to the Management Team's Responsibilities & TMLUs and to the Technical Team's Responsibilities & TMLUs subdomain (in its Team Management domain); customer-supplier, between domains; widened as CA 6 and CA 13 widened `bss.undecided.tmlu-facilitation-for-team-without-link`. Draw it in both teams' maps and diagrams. (`bss-coaching-advice`) The row carries advice only and no approval (`mgmt-team-management`).

**Knock-on:** Draw the row in both teams' maps and diagrams; the Technical side names Responsibilities & TMLUs (`mgmt-team-management`, `tech-team-management`).

#### bss-066

**Question:** Context-map row carrying walks to the Business Support Team's own Project management

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own wording. It is the same open host service as the walk rows for the other teams.
- `bss-team-management`: Can live with. Project management is where the team's own work is planned, so it is the right sender of a request for a walk to Team & individual coaching, and the row follows the Two-way walk rows.

**Result: Consent.** Final wording: Draw it: Business Support, Project management to Team & individual coaching, request for a walk, open host service, the same as the Two-way walk rows for the other teams. (`bss-coaching-advice`)

#### bss-067

**Question:** Context-map rows for Business Support's own hand-overs of the applicant record

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-people-enablement`: Can live with. My own answer. Part (a) only confirms the existing row for the team's own hires. Part (b) makes the team the sender to Talent acquisition. This needs agreement from `bss-team-management` and `mgmt-human-resources`, as noted.
- `bss-team-management`: Can live with. Both rows only carry the applicant record from Candidate screening support, with the team as sender, and Membership & hiring is the receiving subdomain for the team's own hires. No wording change needed.
- `mgmt-human-resources`: Can live with. Row (b) matches mgmt-078: the applicant record goes straight to Talent acquisition (new-hire intake), with the team as sender; I will treat it as the mirror of the Management row.

**Result: Consent.** Final wording: Draw two rows in the Business Support context map. (a) Candidate screening support to Membership & hiring in the Business Support Team: applicants and the applicant record from the first application, the screened shortlist only on request. This row already exists (context-map line 76), so it only needs confirming for the team's own hires. (b) Candidate screening support to Talent acquisition (Management Team): the selected person's applicant record, sent by the team after it has selected. Replace the row "(to be confirmed)" at line 308 with this, with the team as the sender. (`bss-people-enablement`)

#### bss-069

**Question:** Context-map rows for where an explained change lands in the Technical, Business Support and Management Teams (FA 11)

**Round 1 status:** Settled already

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. The rows exist in the three maps. The only remaining work is the wording fix to line 295 of the Business Support map.

**Result: Consent.** Final wording: The rows exist: the receiving subdomain is Team budget & profit-share allocation in the Technical, Business Support and Management maps; only a wording fix to line 295 of the Business Support map remains (`bss-financial-advisory`).

**Knock-on:** Wording fix to line 295 of the Business Support context map (`bss-financial-advisory`).

#### bss-073

**Question:** Whether to define codes for the outcomes of Team Management 14, 6 and 9 (no exact code named, no contract cites a placeholder)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-team-management`: Can live with. It is my own answer: TM 6 is a state, TM 9 a consensus choice and TM 14 a limit on content, so no code is added until a contract raises a refusal.

**Result: Consent.** Final wording: Define no new error codes for the outcomes of Team Management 14, 6 and 9 now. TM 6 is a state (the transfer stands, TMLU marked pending), TM 9 is a consensus choice between a staffing need and outside help, and TM 14 is a limit on content. A code is added only when a contract raises a refusal. If the walk contract later refuses a walk showing a member's work, name that code then. (`bss-team-management`)

#### bss-076

**Question:** New wording for `bss.not-ready.obligation-view-change-not-approved` (Legal 14, rename not applied for want of wording)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. It is my own wording.

**Result: Consent.** Final wording: Split the meaning. Rename `bss.not-ready.obligation-view-change-not-approved` to `bss.not-ready.obligation-change-not-approved`: "A change to the law is relied on that the Regulatory advisor has not approved; nothing has been passed to Compliance." Used by `legal-obligation-tracking` and `regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements`. Add `bss.not-ready.obligation-change-not-in-register`: "A change to the law is to be taught and Compliance's obligations register does not yet hold it; wait for Compliance to record it." Used by `legal-awareness-training` (both tool operations). (`bss-legal`)

#### bss-078

**Question:** Reading of DMS 17: does 'the Data steward approves catalog changes' cover every change (mode of `data-catalog-maintenance` would move to AI-led and human-approved) or only changes settling a disagreement (kept ai-autonomous)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer.

**Result: Consent.** Final wording: Read DMS 17 narrowly. The Data steward role approves a catalog change that **settles a disagreement between two records, or changes an asset's owner, classification or meaning**. Routine additions and refreshes stay AI-autonomous with a role sampling afterwards. So `bss:capability/data-catalog-maintenance` keeps `mode: ai-autonomous` (secondary deterministic), and its specification gains one approval step for the approved kinds of change. (`bss-data-management-security`)

#### bss-080

**Question:** How a tool design shows review before issue (the Financial Advisory notes say it cannot yet) for `expense-advice` and `product-results-explanation`

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. It matches my round 1 answer: propose and approve operations, with the approve operations carrying `approval: before_effect` and the declined errors.

**Result: Consent.** Final wording: Show review before issue the way `profit-participation-calculation.yaml` does, with two operations each: `bss:operation/expense-advice/propose-expense-advice` (AI prepares, nothing reaches the team) and `bss:operation/expense-advice/approve-expense-advice` (a Business Support role accepts and issues, `approval: before_effect`); likewise `bss:operation/product-results-explanation/propose-results-explanation` and `.../approve-results-explanation`. Add their permissions, then run `generate_tools.py`. The errors `bss.declined.expense-advice-not-accepted` and `bss.declined.results-explanation-not-accepted` belong to the approve operations. (`bss-financial-advisory`)

#### bss-081

**Question:** Profit participation tool design issues and returns in one approve operation, against FA 9 (AI-led, human-approved)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. It matches my round 1 answer. Order is propose, review, confirmation, issue, as contract guarantee 2 fixes. I note that `mgmt-finance-investor-relations` is asked to agree to the confirmation event.
- `mgmt-finance-investor-relations`: Can live with. Issue only after Accounting's confirmation is consumed; this keeps Accounting's confirmation (calculated-allocation-confirmation) ahead of issue, as contract guarantee 2 already fixes.

**Result: Consent.** Final wording: Split the approve operation of `profit-participation-calculation` into `approve-profit-participation` (Business Support role review; emits `bss:event/profit-participation-calculation/calculated-allocation-returned` to Accounting & financial reporting) and `issue-profit-participation` (runs only after the confirmation event from Accounting is consumed; issues to the team). Order is propose, review, confirmation, issue, as contract guarantee 2 already fixes. (`bss-financial-advisory`)

#### bss-083

**Question:** Confirm 'Capacity planning' as the basis of an edge in the Business Support Team's own hiring (chosen where no subdomain was named)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-team-management`: Can live with. It is my own answer; `team-capacity-planning` is `part_of` Project management, which is the team's own planning subdomain.

**Result: Consent.** Final wording: Confirm. The basis of the edge in the Business Support Team's own hiring is `bss:capability/team-capacity-planning`, which is `part_of` `bss:subdomain/project-management`. It stays an `add-capability` in the stage "need" of `bss:journey/member-hiring`, and the edge runs from it to `bss:capability/staffing-needs-identification` in Membership & hiring. (`bss-team-management`)

#### bss-116

**Question:** Business Support's what is kept of who took part in a walk (CA 11)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. It is my own wording. Attendee numbers and the host by role are kept. No names and no member work are kept.

**Result: Consent.** Final wording: Business Support keeps, for each walk: the offering team, the date, the process change shown, the host (by role) and the number of attendees. It keeps no list of attendee names and no member work. Then retire `bss.undecided.walk-shows-member-work` in favour of `bss.not-permitted.walk-material-withheld`. (`bss-coaching-advice`)

#### bss-118

**Question:** Whether a renegotiation after a held TMLU review needs consensus (Team Management 7)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. The consensus requirement follows Team Management 5 and 7. The deadlock route (mediation by a Coaching & Advice member who steps outside the debate, then Governance, then back to the team) is the recorded Team Management 6 route. Information only: a Coaching & Advice member coaches and advises members and facilitates consensus, and does not decide or act as a go-between inside the team.
- `bss-team-management`: Can live with. It is my own answer. Consensus of member and team, recorded in Responsibilities & TMLUs, with the TM 6 route if they cannot agree; this agrees with `bss-coaching-advice`'s mediation role.

**Result: Consent.** Final wording: Yes. A renegotiation after a held TMLU review needs the consensus of the member and the team, as the first TMLU does, and is recorded in Responsibilities & TMLUs. If they cannot agree, the route is the TM 6 route: mediation by a Coaching & Advice member who steps outside the debate, then Governance, then back to the team. (`bss-team-management`)

#### bss-120

**Question:** Whether `bss:capability/legal-constraint-explanation` is widened to advice on financing documents, or a new capability is proposed

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. It is my own answer; the row wording change to "legal constraint explanation for a financing, on request" is accurate for what Legal gives.

**Result: Consent.** Final wording: Neither widen nor add. `bss:capability/legal-constraint-explanation` stays framed for a team's own work. Legal's contribution to a financing is limited to explaining Durion-side constraints (what a contract obliges, a compliant path), given on request through the existing row to Finance & Investor Relations, whose wording becomes "legal constraint explanation for a financing, on request" instead of "legal advice on financing documents". (`bss-legal`)

#### tech-039

**Question:** Where sits the correction of tooling faults for agents: `tech:capability/agent-tooling-fault-correction` (AAE 2) has no id, label or `part_of`

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with. It is my own round 1 answer: the existing journey `tech:journey/agent-tooling-fault-correction` and the widened `agent-tooling-fault-notification` already cover the correction. No new capability.
- `tech-delivery-practices-tooling`: Can live with. No new capability; agent tooling faults route through Automation & agent tooling. My only condition (a delivery tooling fault has its own route and agent faults are not routed to me) is not contradicted.

**Result: Consent.** Final wording: No new capability. The correction of agent tooling is the existing journey `tech:journey/agent-tooling-fault-correction`, which already runs stages from report to corrected version using `tech:capability/agent-tooling-fault-notification` (`part_of` `tech:subdomain/automation-agent-tooling`, widened by AAE 1 and 2 to warn at once, supply the corrected version and take confirmed faults handed over from incident learning). (`tech-ai-agent-engineering`)

#### tech-040

**Question:** Which capability writes the ambiguity-detection criteria (Knowledge Engineering) (AAE 10)

**Round 1 status:** Divergent

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [A and B]. A is my proposal. B (no new capability; `ambiguity-detection` requires `knowledge-graph-and-catalog-method`) is simpler and keeps writing the criteria with Knowledge Engineering, which holds the method. I need only that the criteria have a named capability and an edge that `ambiguity-detection` reads.
- `tech-knowledge-engineering`: Can live with [B (my own); I can also live with A]. Writing the criteria is part of the method already in Ontology engineering methods. A new capability in the same subdomain does no harm, if the role and mode are marked as Proposals.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `tech-ai-agent-engineering`: A (its proposal) and B
- `tech-knowledge-engineering`: B (its own); A also

Conditions:

- Either: the criteria have a named capability and an edge that `ambiguity-detection` reads (`tech-ai-agent-engineering`).
- A: the role and mode of the new capability are marked as Proposals (`tech-knowledge-engineering`).

Options as collated in round 1 (not chosen here):

> A (`tech-ai-agent-engineering`): add the candidate capability `tech:capability/ambiguity-criteria-writing` ("Ambiguity criteria writing") in `tech:subdomain/ontology-engineering-methods`, mode ai-led-human-approved, provider in-house, owned by `tech:role/ontology-methodologist`, with the edge `ambiguity-detection` requires it and a use at stage 2 of `tech:journey/domain-agent-method-release`. B (`tech-knowledge-engineering`): `tech:capability/knowledge-graph-and-catalog-method` writes the criteria through its output "The ambiguity criteria"; add the edge `tech:capability/ambiguity-detection` requires `tech:capability/knowledge-graph-and-catalog-method`; no new capability.

**Knock-on:** Under A: a new candidate capability `tech:capability/ambiguity-criteria-writing` and a use at stage 2 of `tech:journey/domain-agent-method-release`; under B: the edge `ambiguity-detection` requires `knowledge-graph-and-catalog-method`.

#### tech-041

**Question:** Does the trial and missed-ambiguity test of AAE 10 also apply to the other domain agent method capabilities (agent-led domain research, rule proposal for stewards, agent-conducted practitioner interviews)?

**Round 1 status:** Divergent

**Round 2 responses:**

- `tech-ai-agent-engineering`: Can live with [A; B with one change]. A is my answer: a missed-ambiguity test only makes sense for detection, and no test should be invented for research or rule proposal. I can live with B if each capability's test is defined for that method (what a miss means for it) and not copied from the ambiguity criteria. If B means the same test unchanged for all four, I object, because it cannot be run on research or interviews.
- `tech-knowledge-engineering`: Can live with [A; B (my own) also]. I can live with A, which limits the missed-ambiguity test to ambiguity detection and uses the existing pilot and sandbox trial for the others. The test is defined by the ambiguity criteria, so applying it to research and rule proposal would be inventing a test.

**Result: Consent.** Final wording: Option A. The trial applies to all four domain agent method capabilities, but the missed-ambiguity test applies to `tech:capability/ambiguity-detection` only; the pilot of `agent-conducted-practitioner-interviews` and the stage 4 sandbox trial are the trials of the others, and no test is invented for research and rule proposal.

Consent on A: `tech-ai-agent-engineering` A (objects to B if it means the same test unchanged for all four, because it cannot be run on research or interviews); `tech-knowledge-engineering` A, B also. B as collated (the same missed-ambiguity test for all four) is therefore not acceptable to `tech-ai-agent-engineering`.

**Knock-on:** Stage 5 gap wording of `domain-agent-method-release` (tech-071, change 4) follows option A.

#### tech-043

**Question:** Which Technical standards capability submits product ontology guideline proposals, and is a context-map row drawn from Ontology engineering methods to Technical standards? (A&S 4; read as Standards proposal drafting)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. The row Ontology engineering methods to Technical standards is already drawn in the Technical map, so "one row" holds either way; `standards-proposal-drafting` submits.
- `tech-knowledge-engineering`: Can live with. One row, Technical map only; the existing row at line 59 of the Technical context map is enough if it is already drawn.

**Result: Consent.** Final wording: Confirm `tech:capability/standards-proposal-drafting` as the capability that submits product ontology guideline proposals, with `tech:capability/product-ontology-guideline-drafting` handing its draft to it, and the context-map row Ontology engineering methods to Technical standards (customer-supplier) in the Technical map only (`tech-architecture-standards`, `tech-knowledge-engineering`).

#### tech-046

**Question:** E&I 3: which Packaging & dissemination capability corrects or withdraws a packaged innovation outside the maintained reusable set

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. My condition is in the wording: the register is updated and adopters told via `adopter-fault-notification`, the edge added in the candidate.
- `tech-experimentation-innovation`: Can live with. It is my own answer. Widening `innovation-packaging` with correct and withdraw operations needs no new capability, and the condition from `tech-architecture-standards` (update the one adoption register and tell adopters from it) is fine.

**Result: Consent.** Final wording: Widen `tech:capability/innovation-packaging` (Packaging & dissemination) with two operations: correct a packaged innovation and withdraw it, each approved by a role holder, for a packaged innovation outside the maintained reusable set. Add the edge `tech:capability/adopter-fault-notification` `precedes` `tech:capability/innovation-packaging` for that case. No new capability. (`tech-experimentation-innovation`)

#### tech-048

**Question:** A&S 10: is the one approval of the standard billing integration the change approval (Standard billing integration) or the release approval (Component maintenance and release)? Is the design system released in Component maintenance and release?

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Is my answer: one approval, the release approval in `component-maintenance-and-release`.

**Result: Consent.** Final wording: The one approval of the standard billing integration is the release approval in `tech:capability/component-maintenance-and-release`. `standard-billing-integration` builds and changes the integration and has no approval of its own: its approve operation is removed. The design system is released in Component maintenance and release too; `design-system-maintenance` prepares it and checks design quality before the release approval. (`tech-architecture-standards`)

#### tech-049

**Question:** A&S 12: what makes an architecture retired, and who decides between revising and withdrawing a pattern

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Is my answer; the deciding role is the R row tech-095, not answered here.

**Result: Consent.** Final wording: An architecture is retired when it is no longer proven in use, or when a published replacement supersedes it, or when a component or vendor it depends on is withdrawn. `tech:capability/reference-architecture-publication` decides to withdraw an architecture. `tech:capability/pattern-catalog-curation` decides to revise or withdraw the matching pattern on notice from it. The deciding role is the R row (tech-095). (`tech-architecture-standards`)

#### tech-050

**Question:** A&S 12: no edge type says that a retirement reads the register after publication

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Is my answer: an existing `uses` edge, no new edge type.

**Result: Consent.** Final wording: Use an existing edge type: `tech:capability/reference-architecture-publication` `uses` `tech:capability/recommendation-and-adoption-register`. No new type is needed. (`tech-architecture-standards`)

#### tech-053

**Question:** E&I 9: how the measure applies to a trial or pattern on a sample application, which has no product catalog

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-experimentation-innovation`: Can live with. It is my own answer. "Ontology check missing" is more honest than silently implying the ontology was preserved.

**Result: Consent.** Final wording: The ontology measure applies only to a product's catalog and graph before the transfer. A trial or pattern on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology. (`tech-experimentation-innovation`)

#### tech-057

**Question:** KE 10: what the ADR-DDR link carries

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Identifiers and status only, no text, matches my answer.
- `tech-knowledge-engineering`: Can live with.

**Result: Consent.** Final wording: The ADR-DDR link carries identifiers only, in both directions (the id and status of the ADR or DDR, and for the DDR the ADR it should be read with) and no text; the ADR's link to its business decision stays in `business-decision-traceability`; neither practice changes or approves the other's records (`tech-architecture-standards`, `tech-knowledge-engineering`).

#### tech-058

**Question:** KE 12 and KE 10: wording of stage 5 of the product technology transfer journey; relabel `adr-and-ddr-practice` to 'DDR practice'

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-experimentation-innovation`: Can live with. The relabel to "DDR practice" and the stage 5 rename do not touch Experimentation & Innovation. No wording change.
- `tech-knowledge-engineering`: Can live with.

**Result: Consent.** Final wording: Relabel `tech:capability/adr-and-ddr-practice` to "DDR practice" (id unchanged) and change its description to "Maintains the practice for recording domain decisions (DDRs) alongside specifications; ADR practice sits in Architecture decision practice (ADRs)." Rename stage 5 of `tech:journey/product-technology-transfer-support` to "Check of the product ontology after the transfer is released" (the use of `tech:capability/ontology-coverage-measurement` and `ontology-consistency-checking` stays). (`tech-knowledge-engineering`)

#### tech-064

**Question:** TD 3: what counts as a ready member left unselected for long

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-talent-development`: Can live with. It is my round 1 answer. The period is the P row `tech-089`.

**Result: Consent.** Final wording: A "ready member left unselected for long" is a member whose readiness finding still stands (not lapsed), who is listed as available in `tech:capability/transfer-candidate-availability`, and whom no team has selected for the whole of the set period. Reaching it is reported to the Management Team through `tech:capability/advancement-and-transfer-reporting` as a count, not by name. The period is the P row `tech-089`, not set here. (`tech-talent-development`)

#### tech-065

**Question:** TM 1: whether a replanning within the cycle needs whole-team consensus

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-team-management`: Can live with. It is my own answer.

**Result: Consent.** Final wording: No. A replanning within the cycle needs the agreement of the members whose commitments change (through `tech:capability/responsibility-allocation`), not whole-team consensus. Whole-team consensus stays for the cycle's work plan itself (precondition 3 of `team-work-planning`) and for any dispute over a replanning. (`tech-team-management`)

#### tech-067

**Question:** TM 4: which subdomain records a match and a cover arrangement ('Responsibilities & TMLUs (match) or Project management'); files say 'the team's own record'

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-team-management`: Can live with. It is my own answer.

**Result: Consent.** Final wording: Confirm "the team's own record" for a match and a cover arrangement. The capabilities keep their homes: `commitment-matching` runs in Project management (Team Management 5); `responsibility-cover-planning` sits in Responsibilities & TMLUs (cover in a long absence). No subdomain holds a separate record. (`tech-team-management`)

#### tech-069

**Question:** Edge type between `commitment-matching` and `team-work-planning` ('precedes or triggers') (TM 5)

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-team-management`: Can live with. It is my own answer.

**Result: Consent.** Final wording: `tech:capability/team-work-planning` `triggers` `tech:capability/commitment-matching`. (`tech-team-management`)

#### tech-070

**Question:** Technical `placed-person-admission` realization: 'build' (team register) chosen by the owning agent, not reviewed by Component sourcing

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Is my answer: build, in the team register Durion builds.
- `tech-team-management`: Can live with. It is my own answer, with Component sourcing's.

**Result: Consent.** Final wording: `tech:capability/placed-person-admission` is realized as build, in the team register Durion builds, in the same application as the other Membership & hiring capabilities (`tech-architecture-standards`, `tech-team-management`).

#### tech-071

**Question:** Technical decisions that name no exact change: innovation-path stages added to `off-boarding-automation-release`; stage 2 gap of `generator-fault-correction`; stage 1 use in `agent-evaluation-tooling-release`; trial and missed-ambiguity test in `domain-agent-method-release` (AAE 8, 11, 2, 5, 10)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. Change (2) puts the decision on whether an over-granting mapping is a security incident in Security operations & incident response on triage, with the Technical Team only referring it; that matches my side. The classification rule is policy content (P) and stays open as the gap says.
- `tech-ai-agent-engineering`: Can live with. It is my own round 1 answer. Two notes. The role names in it are Proposal wording, not agreed roles. The stage 5 gap wording follows whichever option is chosen for tech-041.
- `tech-architecture-standards`: Can live with. The four journey changes put intake, licence and documentation stages into the innovation path, which fits Reusable frameworks & components; the roles stay Proposal wording. I note stage 5 of change 4 depends on tech-041, which is divergent.
- `tech-experimentation-innovation`: Can live with. The innovation-path stages in change (1) use `cross-context-validation`, `reuse-readiness-assessment`, `adoption-documentation` and `component-adoption-support`, which sit in Generalization & validation and Packaging & dissemination and fit their purpose. I ask only that those stages be written as the hand-off into the innovation path (generalize, validate, package), not as a second route.
- `tech-knowledge-engineering`: Can live with. Changes 1 to 3 are outside my domain. For change 4, ambiguity-detection's method is mine, and the stage 5 gap wording must follow whichever option wins for tech-041.

**Result: Consent.** Final wording: Write four journey changes: (1) in `tech:journey/off-boarding-automation-release`, after stage 4 (privacy check) insert "Validation beyond the originating team" (uses `tech:capability/cross-context-validation`) and "Reuse readiness, licence check and component intake" (uses `tech:capability/reuse-readiness-assessment`, `tech:capability/vendor-and-licence-assessment`, `tech:capability/component-intake`), keep the release stage, and append "Documentation and adoption support" (uses `tech:capability/adoption-documentation`, `tech:capability/component-adoption-support`) before the Product Team fitting stage; (2) the stage 2 gap of `tech:journey/generator-fault-correction` becomes "Whether an over-granting mapping is a security incident is decided by Business Support's Security operations & incident response on triage; the Technical Team only refers it (AAE 3). The classification rule is not recorded."; (3) stage 1 of `tech:journey/agent-evaluation-tooling-release` becomes "Intake of the criteria the Product Team supplies", with no use of `agent-requirements-drafting`; (4) in `tech:journey/domain-agent-method-release`, after stage 4 add "Missed-ambiguity test of the ambiguity-detection method" (uses `tech:capability/ambiguity-detection`), make the approval of a version wait on it, and reword the stage 5 gap as in tech-041 (`tech-ai-agent-engineering`). Conditions: the innovation-path stages in change (1) are written as the hand-off into the innovation path (generalize, validate, package), not as a second route (`tech-experimentation-innovation`); the stage 5 gap wording in change (4) follows tech-041, which now has consent on option A; the role names are Proposal wording, not agreed roles; the classification rule in change (2) is policy content (P) and stays open as the gap says (`bss-data-management-security`).

**Knock-on:** Stage 5 gap wording in change (4) depends on tech-041 (consent on A).

#### tech-072

**Question:** Roles in stage 3 of `architecture-decision-recording`; a stage between 4 and 5 of `certification-and-external-audit`; the journeys in which `component-maintenance-and-release` is replaced (A&S 2, 6, 10)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with [candidate (b)]. The stage "Advice on the technical effect of a standards exception" between stages 4 and 5 of `certification-and-external-audit` uses the Technical advice. It does not change Standards' decision, so it fits my side. Parts (a) and (c) are not mine, and the roles are an R question.
- `tech-architecture-standards`: Can live with. My own answer: (a) R row tech-094, (b) the added stage uses `standards-exception-advice`, which needs `mgmt-shared-operations`, and (c) no change to `shared-component-lifecycle`.

**Result: Consent.** Final wording: (a) Stage 3 roles: an R row (tech-094), not answered here. (b) `mgmt:journey/certification-and-external-audit`: add a stage between 4 and 5 named "Advice on the technical effect of a standards exception" that uses `tech:capability/standards-exception-advice` (roles are an R row). Needs agreement from `mgmt-shared-operations`. (c) No change to `tech:journey/shared-component-lifecycle`: it releases embedded components, which stay in `component-maintenance-and-release`. The journeys that release tooling products do not embed are changed by the owners of AAE 8, AAE 11 and DPT 4 (`tech-ai-agent-engineering`, `tech-delivery-practices-tooling`). (`tech-architecture-standards`)

#### tech-075

**Question:** DPT 3: lessons of `release-and-roll-back-practice` left unchanged because the decision covers reliability incidents only

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. A lesson from a release or roll-back incident returns on the existing DevOps row, marked two-way, with no innovation intake.
- `tech-delivery-practices-tooling`: Can live with. It is my own answer. Needs agreement from `pt-product-development` for the two-way DevOps row.

**Result: Consent.** Final wording: Yes. A lesson from a release or roll-back incident goes directly into `tech:capability/release-and-roll-back-practice` as an input, the same route DPT 3 gives for reliability incidents, with no Product Team innovation intake. It arrives on the existing DevOps row "pipeline tooling, CI checks", marked two-way ("lessons from release incidents back"). Needs agreement from `pt-product-development`. (`tech-delivery-practices-tooling`)

#### tech-077

**Question:** A&S 11 consultation: link from Reliability & observability practices to Reference architectures & patterns (the output runs against a one-way row 'observability patterns')

**Round 1 status:** Agreed

**Round 2 responses:**

- `tech-architecture-standards`: Can live with. Is my answer: the row is two-way, with consultation by the Observability tooling engineer role before a pattern is approved.
- `tech-delivery-practices-tooling`: Can live with. It is my own answer, jointly with `tech-architecture-standards`.

**Result: Consent.** Final wording: Make the row between Reliability & observability practices and Reference architectures & patterns two-way, adding the return flow "consultation on a pattern by the Observability tooling engineer role, before it is approved" to the existing direction (observability patterns and notice of withdrawal) (`tech-architecture-standards`, `tech-delivery-practices-tooling`).

#### tech-078

**Question:** A&S 14: being told of a late method is not extended to late tooling (`mandatory-change-tooling` open question 8)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. Shared services management is told on the same row as for a late method. This adds nothing that binds a team: the tooling binds only if approved as a standard.
- `tech-architecture-standards`: Can live with. Is my answer: Shared services management is told of late tooling on the same row as for a late method; the tooling binds only if approved as a standard.
- `tech-delivery-practices-tooling`: Can live with. It is my own answer. Needs agreement from `mgmt-shared-operations`. The tooling still binds only if approved as a standard.

**Result: Consent.** Final wording: Extend: when the tooling for a mandatory change (`tech:capability/mandatory-change-tooling`) cannot be ready by the date, Shared services management is told on the same row as for a late method, and open question 8 of that contract is closed; the tooling still binds only if approved as a standard (`tech-architecture-standards`, `tech-delivery-practices-tooling`).

#### pt-002

**Question:** Which subdomain is the source of the tool input 'the team's recorded consensus to switch' on release-deployment (the tool design uses `pt:domain/management` because no subdomain was named; Consensus decisions & escalation is the likely one)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with. It is my own answer, and Product Development gave the same one.
- `pt-product-development`: Can live with. It matches my round 1 answer.

**Result: Consent.** Final wording: The source of the tool input "the team's recorded consensus to switch" on release-deployment is `pt:subdomain/consensus-decisions-escalation`, replacing `pt:domain/management` in the tool design (`pt-management`, `pt-product-development`).

#### pt-006

**Question:** What happens to handed-over evidence whose source is later withdrawn

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-ontology`: Can live with. It is my own answer. The candidate keeps handed-over evidence unchanged and routes any citing entry through the normal review and approval path.

**Result: Consent.** Final wording: Withdrawing a source never changes evidence already handed over by `pt:capability/evidence-handoff`. The withdrawal is recorded in Catalog version history as a note on the evidence's provenance ("source withdrawn on <date>"), and the Catalog steward is told. Any accepted catalog entry that cites that evidence goes to `pt:capability/rule-correctness-review`; it changes only through the normal approval and version route, by team consensus where meaning changes. The code `pt.undecided.catalog-entries-on-withdrawn-source` then points to this route. Technical's Knowledge Engineering takes part only if the source sits in the shared model registry. (`pt-product-ontology`)

#### pt-010

**Question:** Whether the product research repository needs a catalog entry of its own (the store named in `research-privacy-safeguards` has none)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. It matches my round 1 answer. I add the glossary term held by Product design & UX.
- `pt-product-ontology`: Can live with. It matches my answer and `pt-product-development`'s. The product research repository is described once in `research-privacy-safeguards`, and the glossary term is added by `pt-product-development` alone.

**Result: Consent.** Final wording: The product research repository gets no catalog entry of its own; it is described once in `research-privacy-safeguards` (`pt-product-ontology`, `pt-product-development`); `pt-product-development` alone adds a glossary term "product research repository" held by Product design & UX.

#### pt-021

**Question:** The row for an above-limit signature request is not in the context map, and whether it needs the team's consensus is not recorded

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with [B; A also]. Management row 235 already covers the Management side of the above-limit request, so I add nothing. The Product Team map has no row for it, so drawing one (B) is right. Neither option needs consensus before the request is sent. I can live with A if it names the row that exists.
- `pt-go-to-market`: Can live with [A; also B if it confirms the existing row]. A is my answer. B's "draw the row" is acceptable only if it means confirming the row that exists (bss-017) and not adding a duplicate; both options agree that no consensus is needed to send the request as such.
- `pt-management`: Can live with [A]. Product Team context-map.md lines 215 and 277 already carry the above-limit contract row between Sales & customer contracts and the Management Team, so my proposed row is not needed. No consensus is needed to send the request, as both answers say.

**Result: Consent.** Final wording: Option A. The row exists (see bss-017: the above-limit contract row between Sales & customer contracts and the Management Team, Strategy & governance; Product Team context-map lines 215 and 277, Management row 235), so none is added. The team's consensus is needed only where the contract already needs it (a price or plan outside what the team agreed, GTM 6; a commitment of capacity, GTM 15); no consensus is needed to send the request as such.

Consent on A: `pt-go-to-market` A (B only as a confirmation of the existing row, not a duplicate); `pt-management` A (its proposed row is not needed); `mgmt-strategy-governance` B or A (A if it names the row that exists, which the wording now does).

**Knock-on:** No row to draw: the above-limit contract row is already in the Product Team map (lines 215 and 277).

#### pt-028

**Question:** Whether the team's financial-risk input to the team risk report stands on the Team finance steward's approval alone or needs the team's consensus (the report itself is consensus-approved)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-finance`: Can live with. Matches my round 1 answer.
- `pt-management`: Can live with. It is my own answer, and the team's consensus still approves the whole report.

**Result: Consent.** Final wording: The financial-risk input to the team risk report stands on the approval of `pt:role/team-finance-steward` alone, with no separate consensus on the input; the team's consensus approves the whole report (`pt-finance`, `pt-management`).

#### pt-030

**Question:** Edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting`, and a Product succession & continuity to Project management row for the residual key-person dependency

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with. It is my own answer, and Product Evolution agrees. The row carries aggregates only and no personal data.
- `pt-product-evolution`: Can live with. Matches my round 1 answer; the row carries aggregates only, no personal data.

**Result: Consent.** Final wording: Add the edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting` and draw the row Product succession & continuity to Project management for the residual key-person dependency (aggregate, no personal data) (`pt-management`, `pt-product-evolution`).

#### pt-031

**Question:** A Team budget & P&L to Project management row for the financial risk report

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-finance`: Can live with. Matches my round 1 answer.
- `pt-management`: Can live with. It is my own answer, and Finance agrees.

**Result: Consent.** Final wording: Draw the row Product Team Team budget & P&L to Project management, "financial risk report, an input to the team's risk report" (`pt-finance`, `pt-management`).

#### pt-032

**Question:** Whether `financial-risk-reporting` keeps its `relates_to` edge to `mgmt:subdomain/enterprise-risk` ('destination of the team's financial risk')

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-finance`: Can live with. Matches my round 1 answer, including the removal of the `precedes` edge to the enterprise risk register, since the team report carries that link.

**Result: Consent.** Final wording: Remove the `relates_to` edge from `pt:capability/financial-risk-reporting` to `mgmt:subdomain/enterprise-risk`. Also remove its `precedes` edge to `mgmt:capability/enterprise-risk-register`. Both are replaced by the `precedes` edge to `pt:capability/team-risk-reporting`. The Enterprise risk link belongs to the team report. (`pt-finance`)

#### pt-043

**Question:** Mode and provider of `pt:capability/go-live-readiness-check`, so that a tool design can be written

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. It matches my round 1 answer.

**Result: Consent.** Final wording: `pt:capability/go-live-readiness-check`: mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. The checks run automatically (the recovery rehearsal has passed, monitoring works); a role approves the go-live. Component sourcing gives the realization proposal. (`pt-product-development`)

#### pt-046

**Question:** Mode and provider of `pt:capability/vendor-data-recovery`

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. It matches my round 1 answer.

**Result: Consent.** Final wording: `pt:capability/vendor-data-recovery` (stays in DevOps): mode AI-led and human-approved, `mode_secondary` deterministic, provider in-house. The export and transfer are scripted and AI maps the data; a role approves the result before the team leaves the vendor. (`pt-product-development`)

#### pt-052

**Question:** Which SRE capability confirms a plan's service levels, and the edge from it to `pt:capability/plan-and-subscription-design`

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-go-to-market`: Can live with [A; also B]. A is my answer. B (reliability-monitoring confirms, with a row from SRE to Pricing & subscriptions) also gives Pricing & subscriptions a confirmed service level before the team's consensus on a plan. I can accept it if the `requires`/`precedes` edge to `plan-and-subscription-design` is drawn and the row is added. Product Development owns SRE, so it should choose between A and B.
- `pt-product-development`: Can live with [A or B]. Both put the service-level confirmation in SRE. A adds a capability and B reuses `reliability-monitoring`. Either works if the confirmation rests on the team's recorded targets where there are no measurements.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `pt-go-to-market`: A (its own); B also
- `pt-product-development`: A or B (it owns SRE; `pt-go-to-market` says it should choose)

Conditions:

- B: the edge `reliability-monitoring` precedes `plan-and-subscription-design` is drawn and the row from SRE to Pricing & subscriptions is added (`pt-go-to-market`).
- Either: the confirmation rests on the team's recorded targets where there are no measurements (`pt-product-development`).

Options as collated in round 1 (not chosen here):

> A (`pt-go-to-market`): add a candidate capability `pt:capability/plan-service-level-confirmation` in `pt:subdomain/sre` and the edge `plan-and-subscription-design` requires it; `reliability-monitoring` stays as is. B (`pt-product-development`): `pt:capability/reliability-monitoring` (SRE) confirms that a plan's service levels can be kept; add the edge `reliability-monitoring` precedes `plan-and-subscription-design` and a row SRE to Pricing & subscriptions, resting on `recovery-exercising` and the team's recorded targets where there are no measurements yet.

**Knock-on:** Under B: a row from SRE to Pricing & subscriptions and the edge `reliability-monitoring` precedes `plan-and-subscription-design`; under A: the edge `plan-and-subscription-design` requires the new capability.

#### pt-053

**Question:** Which Product engineering capability assesses an imposed change, and stage 2 of `pt:journey/external-change-into-roadmap` (still uses Change impact tracing)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. It matches my round 1 answer and adds the owner and edges from `pt-product-evolution`.
- `pt-product-evolution`: Can live with. Includes my owner, stage 2 use of production-ai-agent-oversight and the edge to roadmap-prioritization; the mode and the `requires` edge from Product Development do not contradict mine.
- `pt-product-ontology`: Stand aside. The Product engineering capability and the stage of `pt:journey/external-change-into-roadmap` are not mine. This matches my round 1 response.

**Result: Consent.** Final wording: Add the candidate capability `pt:capability/imposed-change-assessment` in `pt:subdomain/product-engineering`, which assesses an imposed change and reports to Roadmap prioritization; stage 2 of `pt:journey/external-change-into-roadmap` uses it instead of `pt:capability/change-impact-tracing` (`pt-product-development`, `pt-product-evolution`; `pt-product-ontology` stands aside). `pt-product-development` adds mode ai-assisted, provider in-house and the edge `requires` `change-impact-tracing`; `pt-product-evolution` adds owner `pt:role/product-engineer`, the use of `pt:capability/production-ai-agent-oversight` at stage 2 and the edge `precedes` `pt:capability/roadmap-prioritization`.

#### pt-054

**Question:** Which Product engineering capability passes the model change notice (the notice is carried provisionally in `live-product-maintenance`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-finance`: Can live with. Adding SRE as a recipient does not change what Purchasing & outside services receives.
- `pt-product-development`: Can live with. It matches my round 1 answer, with the notice also passed to SRE.

**Result: Consent.** Final wording: Confirm `pt:capability/live-product-maintenance` as the Product engineering capability that passes the model change notice (to Purchasing & outside services, and SRE per `pt-product-development`), dropping "provisional" (`pt-finance`, `pt-product-development`).

#### pt-055

**Question:** Which Product Team capability sends the funding request to Product portfolio management (operating-budget-planning and budget-tracking-and-variance carry it for now)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-team-management`: Can live with. A funding request goes to Product portfolio management, which sits outside Team Management. Dropping "for now" has no effect on my subdomains.
- `pt-finance`: Can live with. Matches my round 1 answer; both capabilities stop carrying the request "for now". Finance 9 puts the funding request to Product portfolio management.

**Result: Consent.** Final wording: No new capability. `pt:capability/budget-tracking-and-variance` sends the funding request for a running team's shortfall. `pt:capability/operating-budget-planning` sends it for a new product's first budget. Both send it to Product portfolio management, and both stop carrying it as "for now". (`pt-finance`)

#### pt-059

**Question:** Which capability confirms that the receivers are ready in a product hand-over (Continuity steward or Portfolio steward)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with. It is a Product continuity matter that I left to Product Evolution. Which role holds the confirmation stays a parked role question (R).
- `pt-product-evolution`: Can live with. Confirmation sits in `product-handover` (PE 14); which role holds it stays a parked role question (R), which I do not answer.

**Result: Consent.** Final wording: The capability that confirms that the receivers are ready is `pt:capability/product-handover` (Product succession & continuity): its operation records a person's confirmation on the four conditions of PE 14. The Management Team's Product portfolio management only records that the transfer is complete (Legal 12), through `pt:journey/product-transfer`, stage 7. Which role holds the confirmation (Continuity steward or Portfolio steward) stays a role question, parked. (`pt-product-evolution`) Which role holds the confirmation is a parked role question (R).

#### pt-071

**Question:** New label for `pt:capability/billing-service-configuration` (decision gives only an example, 'Agreed price and plan handover'), with its description and mode reason

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-go-to-market`: Can live with. It is my answer. The mode reason is marked Proposal.

**Result: Consent.** Final wording: Label: "Agreed price and plan handover" (id `pt:capability/billing-service-configuration` unchanged). Description: keep the current description. Mode reason (**Proposal**): "AI assembles the agreed prices and plans into the handover; a role approves each handover because a wrong handover misbills customers, and the receiving side does not re-check the price." Mode and provider unchanged. (`pt-go-to-market`)

#### pt-093

**Question:** Source subdomain of trial funding to Local innovation (Profit participation allocation or Team budget & P&L)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-finance`: Can live with. Matches Product Evolution 6: the R&D share once a profit share exists, the operating budget until then.
- `pt-product-evolution`: Can live with. Both rows with the timing condition match PE 6 and my round 1 answer.

**Result: Consent.** Final wording: Draw both source rows into Local innovation (trial funding), with the condition: from Profit participation allocation (`r-d-fund-allocation`), the R&D share committed to a trial once a profit share exists, and from Team budget & P&L, the operating budget committed to a trial until a profit share exists (`pt-finance`, `pt-product-evolution`).

#### pt-096

**Question:** Agreement of pt-product-evolution for the context-map rows for account health (aggregated to Product roadmap & improvement) and feedback outcomes (to customers through Customer success & accounts and Customer support)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-customer-experience`: Can live with. It is the wording I gave in round 1: account health aggregated and without personal data to Product roadmap & improvement, and feedback outcomes only through Customer success & accounts and Customer support.
- `pt-product-evolution`: Can live with. I agreed to both rows; account health stays aggregated and feedback outcomes reach customers only through Customer success & accounts and Customer support.

**Result: Consent.** Final wording: Draw both rows in the Product Team context map: account health from Customer success & accounts (`pt:capability/account-health-monitoring`) to Product roadmap & improvement, aggregated and without personal data; and feedback outcomes (`pt:capability/feedback-loop-closure`) to customers through Customer success & accounts and Customer support, never from Product roadmap & improvement directly (`pt-customer-experience`, `pt-product-evolution`).

#### pt-108

**Question:** When training's accessibility check is made (before approval or at launch readiness) (CE 11)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-customer-experience`: Can live with. It restates my round 1 answer: the accessibility check is made at approval of the training material, before launch readiness, with the same code widened to training.

**Result: Consent.** Final wording: The accessibility check of training is made at the approval of the training material, before launch readiness. Training is not released to customers (`pt:capability/customer-training-delivery`) until that check has passed with the Technical Team's accessibility practice guidance. It uses the same point as help content and the same guidance row (CE 11) and the same code `pt.not-ready.help-content-accessibility-not-checked`, widened in meaning to training material. (`pt-customer-experience`)

#### pt-109

**Question:** Whether the billing setup is a condition of launch readiness (GTM 10); and which capability confirms sales readiness and support readiness (no capability is named)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-customer-experience`: Can live with. Support readiness is confirmed by `pt:capability/support-launch-readiness-confirmation` in Customer support, as I proposed. I defer to `pt-go-to-market` on billing setup as a condition of sales readiness, which is their side.
- `pt-go-to-market`: Can live with. Sales readiness is mine and the candidate matches my answer. The support-readiness and education-readiness parts sit with Customer Experience, and I have no objection to them.

**Result: Consent.** Final wording: The billing setup is a condition of sales readiness for a launch that sells: the handover of agreed prices and plans must be accepted by Revenue collection & billing operations (`pt-go-to-market`); sales readiness is confirmed by the new candidate capability `pt:capability/sales-readiness-confirmation` in `pt:subdomain/sales-customer-contracts`, which `product-launch-coordination` requires (`pt-go-to-market`); support readiness is confirmed by the new candidate capability `pt:capability/support-launch-readiness-confirmation` in Customer support, reached through `pt:journey/release-education-readiness`, and education readiness is already confirmed by `pt:capability/user-guide-and-he...` (`pt-customer-experience`).

#### pt-111

**Question:** What the Product Team does with a vendor failure notice in Product continuity planning (PE 11, Product Development 11: no guarantee or scenario stated); `pt.undecided.team-side-without-members` stays

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-finance`: Can live with [A or B, either]. Both keep exit planning in `pt:capability/team-vendor-exit-planning` (Finance 15: the team drafts and approves its own exit plans). B's hand-over to that capability is the clearer link for my side; A's consensus on whether to start exit planning also fits. Neither changes the budget or the purchasing limits.
- `pt-product-development`: Can live with [A or B]. The difference sits with Product evolution's continuity plan. I can live with B if SRE's published vendor services are still used to find the sections that depend on the vendor, and the team's consensus still decides whether to start exit planning.
- `pt-product-evolution`: Can live with [A and B]. B is mine. A (consensus decides whether to start exit planning, with exit planning staying in Purchasing & outside services) is acceptable if the plan is still marked as needing review at once and the hand-over to `team-vendor-exit-planning` is kept; I would object only to A if it made the plan record wait for consensus. Needs `pt-finance`'s agreement for B.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `pt-finance`: A or B; B's hand-over to `team-vendor-exit-planning` is the clearer link
- `pt-product-development`: A or B
- `pt-product-evolution`: A and B (B its own)

Conditions:

- B: SRE's published vendor services are still used to find the sections that depend on the vendor, and the team's consensus still decides whether to start exit planning (`pt-product-development`).
- A: the plan is still marked as needing review at once and the hand-over to `team-vendor-exit-planning` is kept; the plan record does not wait for consensus (`pt-product-evolution`).
- Either: neither changes the budget or the purchasing limits (`pt-finance`).

Options as collated in round 1 (not chosen here):

> A (`pt-product-development`): on a vendor failure notice, Product continuity planning records it against the plan, reviews the sections that depend on the vendor, and puts to the team's consensus whether to start exit planning; exit planning and the vendor stay in Purchasing & outside services; one guarantee and one scenario state this. B (`pt-product-evolution`): `pt:capability/product-continuity-planning` records the notice against the matching vendor dependency and marks the plan as needing review; the Continuity steward updates the plan between reviews without waiting for consensus and the next periodic review takes the change to the team's consensus; where the team leaves the vendor the plan hands over to `pt:capability/team-vendor-exit-planning`; one guarantee and one scenario. Both keep `pt.undecided.team-side-without-members`.

#### pt-123

**Question:** Domain map open question 7b: what follows when a planned hire does not fit the budget (the result of the team's own check binds; nothing is recorded about what the team does next)

**Round 1 status:** Settled already

**Round 2 responses:**

- `pt-finance`: Can live with. Settled by Finance 9 (Product Team decisions-steward-survey) and the Management decisions of 5 December 2026.
- `pt-management`: Can live with. It follows Product Team "Finance 9" and "Management 2", which are recorded decisions.

**Result: Consent.** Final wording: After "does not fit": Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, and the vacancy is not opened while the hire does not fit (Product Team decisions-steward-survey Finance 9 and Management 2; Management decisions of 5 December 2026) (`pt-finance`, `pt-management`).  ### Owned by the Management Team (17)

#### mgmt-055

**Question:** What follows when a vendor every product depends on passes the checks but will not sign on acceptable terms.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with. Procurement holds the contract and the return goes to the Technical Team on the existing row; my advice only supports re-recommendation and signs nothing.
- `mgmt-shared-operations`: Can live with. It follows my answer (Procurement records the return, `shared-vendor-contract-ownership`) and the existing row to the Technical Team.
- `tech-architecture-standards`: Can live with. The return runs on the existing Procurement row and `shared-vendor-selection` re-recommends; the earlier recommendation stands as "returned" until `build-or-buy-evaluation` confirms or changes it.

**Result: Consent.** Final wording: For a vendor every product depends on that passes the checks but will not sign on acceptable terms, Procurement records "returned: terms not agreed" and the return goes to the Technical Team on the same existing row as a failed check; `tech:capability/shared-vendor-selection` re-recommends and the earlier recommendation stands as "returned" until `build-or-buy-evaluation` confirms or changes it (`mgmt-shared-operations`, `tech-architecture-standards`).

#### mgmt-056

**Question:** Whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, or a Finance & Investor Relations capability is added.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. The new capability sits in Finance & Investor Relations, and Legal only advises on request.
- `mgmt-finance-investor-relations`: Can live with. My round 1 answer. Financing counsel is instructed from Capital planning. Only Management agent `mgmt-shared-operations` is asked to agree.
- `mgmt-risk-compliance`: Can live with. Keeps `outside-counsel-instruction` for disputes and inquiries, as I said in round 1; the financing capability sits in Capital planning.
- `mgmt-shared-operations`: Can live with. Procurement stays the only route: the engagement is a corporate purchase on the Suppliers row, instructed by the one named Finance & Investor Relations subdomain (open point 5, 9 December 2026), so a financing capability that triggers `corporate-purchasing` fits.

**Result: Consent.** Final wording: Do not widen `mgmt:capability/outside-counsel-instruction`; add `mgmt:capability/financing-counsel-instruction` ("Financing counsel instruction") in `mgmt:subdomain/capital-planning`, mode ai-assisted, provider in-house, triggering `mgmt:capability/corporate-purchasing` (`mgmt-finance-investor-relations`; `bss-legal` and `mgmt-risk-compliance` stand aside, with `mgmt-risk-compliance` keeping the capability for disputes and inquiries only).

#### mgmt-057

**Question:** Overlap between the instructing subdomain's link and Governance's "advice and drafting for transactions" row.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. Governance never instructs financing counsel, which matches bss-119.
- `mgmt-finance-investor-relations`: Can live with. Rewording Governance row 187 so that financings are instructed by Finance & Investor Relations (rows 214 to 216) is consistent with mgmt-056; shareholder-vote-administration does sit in my domain.
- `mgmt-strategy-governance`: Can live with. It is my own wording; Governance never instructs financing counsel, and the board resolution stays with `corporate-records-keeping`.

**Result: Consent.** Final wording: Governance's context-map row 187 (External legal counsel to Governance) is reworded to "Legal advice; advice and drafting for company-level transactions and product sales (not financings, which are instructed by the one named Finance & Investor Relations subdomain, rows 214 to 216)". Governance never instructs financing counsel. The board's resolution and certified vote for a financing stay in Governance (`mgmt:capability/shareholder-vote-administration` is in Finance & Investor Relations; board resolution recording is `mgmt:capability/corporate-records-keeping`). (`mgmt-strategy-governance`)

#### mgmt-058

**Question:** Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`.

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-legal`: Can live with [A or C]. A is my wording. C is fine because who instructs and who advises is settled. I object to B only as stale: it calls drafting open, but bss-119 retires `bss.undecided.transaction-contract-support-scope`. If B dropped that sentence I could live with it.
- `mgmt-finance-investor-relations`: Can live with [B (prefer); also A and C]. B is mine. A and C are compatible with mgmt-056 and mgmt-057 (instruction sits in Capital planning, Legal only advises on request). I would object only to wording that makes Legal instruct financing counsel.
- `mgmt-shared-operations`: Can live with [C preferred; A and B also acceptable]. My wording C says only what is missing. A and B add a Legal capability or role and open points that are for `bss-legal` and `mgmt-finance-investor-relations`. Legal advises and does not instruct, so none of the three conflicts with Procurement's side.

**Result: Consent, choice of options.** Acceptable to every agent: A or C.

Stated preferences:

- `bss-legal`: A (its wording); C also fine
- `mgmt-finance-investor-relations`: B preferred; A and C also
- `mgmt-shared-operations`: C preferred; A and B also acceptable

Conditions:

- A and C: none stated. `mgmt-finance-investor-relations` objects only to wording that makes Legal instruct financing counsel.

Not acceptable: B as collated: `bss-legal` objects to it as stale (it calls drafting open, but bss-119 retires `bss.undecided.transaction-contract-support-scope`); `bss-legal` could live with B if that sentence were dropped. `mgmt-finance-investor-relations` and `mgmt-shared-operations` can live with B as written.

Options as collated in round 1 (not chosen here):

> A (`bss-legal`): "No capability covers Legal's advice on financing documents; the nearest, bss:capability/legal-constraint-explanation, is framed for a team's own work and is not widened. Drafts and filings come from outside counsel. Signature authority for financing documents and the state securities rules that apply are not recorded." B (`mgmt-finance-investor-relations`): "Legal advises on request through bss:role/regulatory-advisor. Whether Legal drafts financing documents is open (bss.undecided.transaction-contract-support-scope). Signature authority for financing documents is not recorded." C (`mgmt-shared-operations`): "No capability covers Legal's support of financing documents."

#### mgmt-060

**Question:** Tool operation, verb or event for returning a failed vendor to the Technical Team.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. `record-vendor-return` on `supplier-risk-and-exit-planning` is my answer and carries no new event.
- `tech-architecture-standards`: Can live with. No new Technical operation or event: the return is carried on the cross-domain contract and received by the existing re-recommendation path.

**Result: Consent.** Final wording: No new event and no new Technical operation: add the record operation `record-vendor-return` to `mgmt:capability/supplier-risk-and-exit-planning` (`mgmt-shared-operations`), and carry the return on the cross-domain contract for the existing Procurement row to the Technical Team, received by the existing re-recommendation path of `shared-vendor-selection` (`tech-architecture-standards`).

#### mgmt-061

**Question:** Stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` uses both Team risk reporting and `pt:capability/financial-risk-reporting`.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with. It is my own round 1 answer; `financial-risk-reporting` stays an input to the team report.
- `pt-finance`: Can live with. Matches my round 1 answer; the financial-risk report stays an input to the team report.
- `pt-management`: Can live with. It is my own round 1 answer, and the one report per cycle is `team-risk-reporting` (leftover decision L3).

**Result: Consent.** Final wording: At stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` the Product Team's use is `pt:capability/team-risk-reporting` only; `pt:capability/financial-risk-reporting` leaves the stage and stays an input to the team report (`mgmt-risk-compliance`, `pt-finance`, `pt-management`).

#### mgmt-062

**Question:** How the graph shows a declined placement returning from the admission stage to the placement decision in `mgmt:journey/technical-team-placement`.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. No new edge or property type; the stage 2 gap wording I gave and the Technical stage note do not conflict, and the repeat-ask rule L2 applies.
- `tech-talent-development`: Can live with. No new edge or property type; the decline is stated in stage text. I accept `mgmt-human-resources`'s stage 2 gap wording alongside my stage note.
- `tech-team-management`: Can live with. I stood aside on the schema; no new edge or property type is what I would want, and both stage-text wordings are acceptable to me.

**Result: Consent.** Final wording: No new edge or property type: the graph keeps `mgmt:journey/technical-team-placement` linear and the declined return is stated in stage text (`mgmt-human-resources`: reword the stage 2 gap so a decline returns the person to stage 1, further asks following the repeat-ask rule L2; `tech-talent-development`: a stage note in both journeys that a decline starts nothing and a further ask must state what has changed; `tech-team-management` stands aside, no new type needed).

#### mgmt-063

**Question:** Edge type between `mgmt:capability/technical-team-placement` and `tech:capability/placed-person-admission`.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Technical `triggers` edge stays; Management `precedes` replaces the generic `relates_to`.
- `tech-team-management`: Can live with. Keeps my `triggers` edge; the Management side `precedes` does not change anything in the Technical graph.

**Result: Consent.** Final wording: Keep the Technical edge `tech:capability/placed-person-admission` triggers `mgmt:capability/technical-team-placement`; on the Management side draw `mgmt:capability/technical-team-placement` precedes `tech:capability/placed-person-admission` in place of its `relates_to` (`mgmt-human-resources`); `tech-team-management` needs neither Management edge changed.

#### mgmt-073

**Question:** Link from the Business Support security subdomain that holds the vendor checks to Procurement.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. Adding the privacy link from Privacy & data protection is right: the privacy check sits there.
- `bss-people-enablement`: Can live with. The candidate includes my answer (`security-policy-risk` holds the vendor checks). The added `privacy-data-protection` link comes from `mgmt-shared-operations` and I have no objection to it. The links stay advice, never an approval gate.
- `mgmt-shared-operations`: Can live with. The two rows, each with advice and no approval gate, are what I proposed. They replace the row from "Business Support Team".

**Result: Consent.** Final wording: Two links into Procurement, from `bss:subdomain/security-policy-risk` (the security check) and from `bss:subdomain/privacy-data-protection` (the privacy check), carrying the vendor security requirements and the assessment result before the buying choice as advice and not an approval gate; they replace the existing row from "Business Support Team" (`bss-data-management-security`, `bss-people-enablement`, `mgmt-shared-operations`).

#### mgmt-076

**Question:** Technical Team's "Service agreements" row and its cross-domain contract.

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-service-management`: Stand aside. I keep my round 1 position: the Technical party (A or B) is for `tech-experimentation-innovation`. I can live with either, provided the Business Support side stays `bss:subdomain/service-catalog-service-levels`.
- `mgmt-shared-operations`: Can live with [A preferred; B acceptable as a single contact point]. The service agreement is with the team that provides the service, so A. I can live with B (`packaging-dissemination` via `technical-service-offering`) if the agreement still names the providing subdomain for each service. I would object if B meant the agreement could not name who actually provides the service.
- `tech-experimentation-innovation`: Can live with [A or B (prefer B)]. B keeps one capability (`technical-service-offering`) describing the whole offering, which is what the service catalog and agreements read. I can also live with A: the providing subdomain is the party and one cross-domain contract covers all, provided the contract still names `technical-service-offering` as the source of the service description.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `mgmt-shared-operations`: A preferred; B acceptable as a single contact point
- `tech-experimentation-innovation`: A or B (prefers B)
- `bss-service-management`: stands aside; either, provided the Business Support side stays `bss:subdomain/service-catalog-service-levels`

Conditions:

- B: the agreement still names the providing subdomain for each service; `mgmt-shared-operations` objects if B meant it could not name who provides the service.
- A: the one cross-domain contract still names `technical-service-offering` as the source of the service description (`tech-experimentation-innovation`).

Options as collated in round 1 (not chosen here):

> A (`mgmt-shared-operations`): the Technical party is the subdomain that provides the service: `tech:subdomain/technology-research-experiments` for research, `tech:subdomain/tools-development-sandboxes` for tools, the owning subdomain for a method (for example `tech:subdomain/technology-portability-migration-methods`), with one cross-domain contract. B (`tech-experimentation-innovation`): the party is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering`, and the cross-domain contract names that capability as the Technical side. (`bss-service-management` stands aside: the Technical subdomain is for `tech-experimentation-innovation`.)

**Knock-on:** The Technical service-agreements row needs one cross-domain contract under either option.

#### mgmt-078

**Question:** Talent acquisition as the receiving Human Resources subdomain for the applicant record.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-human-resources`: Can live with. Talent acquisition (new-hire intake) receives the applicant record directly, as the Product Team decided.
- `pt-management`: Can live with. It matches my answer and the Product Team's decision that the applicant record goes to Talent acquisition.

**Result: Consent.** Final wording: Talent acquisition (`mgmt:subdomain/talent-acquisition`, through `mgmt:capability/new-hire-intake`) is the Human Resources subdomain that receives the selected person's applicant record, directly from Candidate screening support on a new context-map row (`mgmt-human-resources`, `pt-management`).

#### mgmt-079

**Question:** Sender of the non-return notice: leave administration or Employment & separation.

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [A]. Management decision Human Resources 16: Payroll & benefits tells the team, fact only, at the start of a long absence and at return, and Employment & separation records the non-return. I object to B only where it moves the non-return notice to Employment & separation; that would change a recorded decision, so it needs The Board's answer.
- `pt-management`: Can live with [A]. My round 1 answer is withdrawn. Management "Human Resources 16" settles that Payroll & benefits tells the team at the start of a long absence and at return, and Employment & separation records non-return. The row Employment & separation to Responsibilities & TMLUs I proposed is not needed.

**Result: Consent.** Final wording: Option A. Payroll & benefits (leave administration) sends the non-return notice, fact only, at the start of a long absence and at return; Employment & separation only records the non-return. The row Employment & separation to Responsibilities & TMLUs that `pt-management` proposed is not drawn.

Consent on A: `mgmt-human-resources` A (objects to B because it would change Human Resources 16 and would need The Board's answer); `pt-management` withdrew its round 1 answer and takes A.

**Knock-on:** The row Employment & separation to Responsibilities & TMLUs proposed by `pt-management` is not needed. A change to Human Resources 16 would need The Board's answer (`mgmt-human-resources`).

#### mgmt-080

**Question:** Which Management subdomain owns `people-risk-reported-in-aggregate-only`, the policy anonymised patterns follow.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Stand aside. The policy's owner is a Management question for `mgmt-risk-compliance`. My round 1 note was information only.
- `mgmt-human-resources`: Can live with. Enterprise risk owning the policy is fine; Organizational well-being supplies only aggregate signals and is bound by it, never individual data.
- `mgmt-risk-compliance`: Can live with. It is my own answer, and the owner does not change who is bound by the policy. Human Resources is asked only to confirm it.

**Result: Consent.** Final wording: `mgmt:policy/people-risk-reported-in-aggregate-only` is owned by `mgmt:subdomain/enterprise-risk`. Organizational well-being, Compliance (`government-inquiry-response`) and Business Support's anonymised pattern sharing are bound by it, not owners. (`mgmt-risk-compliance`)

#### mgmt-082

**Question:** Secondary mode of `workplace-user-support`, and the rule that AI-autonomous capabilities allow only review after effect.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Stand aside. The modes of Management's workplace support are outside my domain.
- `mgmt-finance-investor-relations`: Can live with. Outside my domain; no objection. An irreversible payment effect shown as the human-approved secondary mode agrees with how Payables treats payment approval.
- `mgmt-shared-operations`: Can live with. It is my own split: secondary modes confirmed, and a person's confirmation before an irreversible or outward effect shown as the `ai-led-human-approved` secondary mode.

**Result: Consent.** Final wording: Split the item. (a) Confirm the secondary modes `ai-assisted` and `ai-led-human-approved` for `mgmt:capability/workplace-user-support`, with `ai-autonomous` primary. (b) Keep the rule that an AI-autonomous capability allows review only after effect for reversible, inward effects. A person's confirmation before an irreversible or outward effect (disposal, payment, account closure, device wipe) is shown as the `ai-led-human-approved` secondary mode, with an approve operation before the effect. (`mgmt-shared-operations`)

#### mgmt-086

**Question:** Which Management subdomain uses Business Support's analytics methods.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-marketing-analytics-enablement`: Can live with. It matches the context map (use in Strategy) and keeps approval of company-wide reporting standards in Standards, as CLAUDE.md says Standards approves the rules. Needs agreement from `mgmt-strategy-governance`.
- `mgmt-strategy-governance`: Can live with. Strategy is where Management uses Business Support's analytics methods, as the context map shows. Reporting standards go to Standards for approval, which is not use.

**Result: Consent.** Final wording: Management's use of Business Support's analytics methods and training sits in **Strategy**, as the context map already shows. Reporting standards needed company-wide go to **Standards** for approval, which is approval and not use. (`bss-marketing-analytics-enablement`)

#### mgmt-090

**Question:** Whether the eligibility and background-check records are part of the employee record.

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. A restricted store under the retention schedule, held by Employment & separation, is what I proposed. Any retention length or separate-keeping rule is evidence (E), not decided here.
- `mgmt-human-resources`: Can live with. Mine, with `bss-data-management-security`.

**Result: Consent.** Final wording: The employee record holds only employment facts (the outcome of the eligibility and background checks: verified, when, and whether each published condition was met); the verification documents and check reports are not copied into it and stay in a restricted store inside Human Resources, held by Employment & separation, under the retention schedule of Records management & retention (`mgmt-human-resources`, `bss-data-management-security`).

#### mgmt-098

**Question:** Technical Team's proposals for the contract template, the error scheme and the graph types.

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. It is my answer: three separate decisions, each by Management Team consensus with the CTO's agreement, with the checks first.
- `tech-architecture-standards`: Stand aside. Whether Standards approves the contract template, error scheme and graph types is Management's decision; the Technical Team only proposes (domain map: only approved standards bind).
- `tech-knowledge-engineering`: Can live with. I checked that the node types and edge types in `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` are the same lists (11 node types, 11 edge types), so the graph types can be approved after that check. I did not check the `props` conventions, which the schema leaves open.

**Result: Consent.** Final wording: Standards takes the three proposals as three separate decisions, each by Management Team consensus with the CTO's agreement, after the check against Business Support's security policies and Compliance's obligations. Recommended: approve the contract template and the error scheme as Technical Team proposals, with changes listed by the consensus. Approve the graph types after `tech-knowledge-engineering` confirms that `ontologies/_schemas/README.md` and the JSON Schema agree. Until then each stays a proposal, not an approved standard. (`mgmt-shared-operations`) `tech-knowledge-engineering` checked that the node types and edge types in `ontologies/_schemas/README.md` and `knowledge-graph.schema.json` are the same lists (11 node types, 11 edge types); it did not check the `props` conventions, which the schema leaves open.

#### bss-010

**Question:** Whether Management keeps a team-triggered service from Financial Advisory to the team (a link is not drawn today)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. It is my round 1 answer, and Management's agent gave the same. Requests for advice already travel on the two-way row "pricing, expense, budget and funding advice". Advice enables and is not triggered.
- `mgmt-finance-investor-relations`: Can live with. My own round 1 answer; no row is added and the existing two-way advice row carries the request.

**Result: Consent.** Final wording: No team-triggered service from Financial Advisory is drawn as a link in any map; a team's request for advice, with the spend report the team itself shares, is carried by the existing two-way row "pricing, expense, budget and funding advice" between Team budget & P&L and Pricing, budgeting & expense advisory, and no new row is added (`bss-financial-advisory`, `mgmt-finance-investor-relations`).

#### bss-013

**Question:** Whether a human signing step within the delegated limit is its own capability, or sits in an existing one (Signature routing is deterministic and only routes)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. It is my own answer; Governance keeps the list in `signing-authority-register`, and `signature-routing` stays deterministic.
- `bss-service-management`: Stand aside. Whether the within-limit signing step is its own capability is for `bss-legal` and `mgmt-strategy-governance`; Service catalog & service levels only publishes the limit (context-map.md line 59), which the candidate leaves unchanged.
- `mgmt-strategy-governance`: Can live with. It is my round 1 answer: the list in `signing-authority-register` is Governance's part; the signing step is Contract support's own capability.

**Result: Consent.** Final wording: The within-limit signing step is its own candidate capability, `bss:capability/delegated-contract-signing` in `bss:subdomain/contract-support` (mode human-only, provider in-house), which requires the result of `bss:capability/signature-routing` (that stays deterministic and only routes); Governance's part is the list in `mgmt:capability/signing-authority-register`, which names the Contract support role that signs, and Governance adds no capability (`bss-legal`, `mgmt-strategy-governance`).

#### bss-017

**Question:** Whether the Product Team's Governance row for contracts above the limit stays

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. The above-limit row to Governance stays, as I said; nobody in Business Support signs above the limit.
- `mgmt-strategy-governance`: Can live with. The row stays; it matches Management context-map row 235 (contracts above delegated limits to Governance, the signed contract or the reasons back).
- `pt-go-to-market`: Can live with. It is my own round 1 answer. Nobody in Business Support signs above the limit, so the Product Team row to Governance stays.

**Result: Consent.** Final wording: The Product Team's row from Sales & customer contracts to Governance for a contract above the delegated limit stays; nobody in Business Support signs above the limit, and the Business Support row to Contract support keeps only the check and the within-limit signature (`bss-legal`, `pt-go-to-market`).

#### bss-022

**Question:** Whether the context-map row 'vendor management advice to the Product Team' (it names Sourcing & purchasing advice only) is widened to carry supplier-risk guidance and the checklist

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with. It is my own round 1 answer: one added row, "Vendor management advice", on request, out to the team, advice only.
- `pt-finance`: Can live with. The receiving side stays `pt:capability/team-vendor-management`, advice only, consistent with Product Team decision Finance 15.

**Result: Consent.** Final wording: Widen the Business Support context map by one row, "Vendor management advice": supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team, carried through `bss:capability/vendor-dependency-advice` (with `bss:capability/vendor-security-requirements-guidance` for the security part); the existing row "Sourcing & purchasing advice" is left as it is, and the Product Team map's receiving row gets the same words (`bss-procurement-advisory`; `pt-finance` stands aside, the receiving side being `pt:capability/team-vendor-management`, advice only).

#### bss-027

**Question:** Mode and provider of `mgmt:capability/calculated-allocation-confirmation` (node holds only a label and `part_of`; contracts name it in text)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. It matches my round 1 answer (ai-led-human-approved, secondary deterministic, in-house). It follows FA 9, where a person confirms before the figures issue.
- `mgmt-finance-investor-relations`: Can live with. Matches my answer; `mode_secondary: deterministic` is only added detail, and a person in Accounting & financial reporting confirms before figures issue.

**Result: Consent.** Final wording: `mgmt:capability/calculated-allocation-confirmation` gets mode ai-led-human-approved (mode_secondary deterministic, stated by `bss-financial-advisory`) and provider in-house; a person in Accounting & financial reporting confirms before the figures issue (`bss-financial-advisory`, `mgmt-finance-investor-relations`).

#### bss-035

**Question:** Id, label, mode and provider of the Management TMLU record-keeping node (the README proposes `mgmt:capability/member-tmlu-record-keeping`, `part_of` responsibilities-tmlus)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. Id, label, subdomain, mode and provider are as I answered. The secondary mode and the owning role are for `mgmt-team-management`; I have no objection. Teams keep their own TMLU records, and this node is the Management Team's own.
- `mgmt-team-management`: Can live with. The slug `mgmt:subdomain/responsibilities-tmlus` exists in the Management graph, so my open point is closed. The record holds agreements only, never TMLU content, so the secondary mode and owning role are mine to state; the others need not adopt them.

**Result: Consent.** Final wording: Add `mgmt:capability/member-tmlu-record-keeping`, label "Member TMLU record keeping", `part_of` `mgmt:subdomain/responsibilities-tmlus`, mode deterministic, provider in-house (`bss-coaching-advice`, `mgmt-team-management`); `mgmt-team-management` alone adds `mode_secondary: [ai-led-human-approved]` and the owning role.

#### bss-037

**Question:** Which subdomain recovers a vendor's data on contract ending (Business Support or Contract support); also the receiving end of the context-map row 'Legal 11'

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. Vendor data recovery stays in DevOps; Legal's part is only what the vendor contract obliges on data return.
- `pt-product-development`: Can live with. It matches my round 1 answer: vendor data recovery stays in DevOps, and the Legal 11 row ends there.

**Result: Consent.** Final wording: `pt:capability/vendor-data-recovery` stays `part_of` `pt:subdomain/devops`, and the Legal 11 row runs from Contract ending and transfer support (Business Support, Legal) to Product Team DevOps, carrying what the vendor contract obliges on data return (`bss-legal`, `pt-product-development`).

#### bss-038

**Question:** Whether the Technical Team gets its own member-feedback capability, and whether 'team feedback' moves out of stage 1 of `mgmt:journey/hiring-procedure-maintenance`

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-people-enablement`: Can live with. Matches my round 1 answer (People Enablement 6: the Technical Team's own member feedback stays with that team). Moving the stage 1 edge to `people-practice-materials-feedback` fits the materials I publish, and the stage 1 part is open to `mgmt-human-resources`.
- `bss-service-management`: Stand aside. The Technical Team's member feedback and stage 1 of `mgmt:journey/hiring-procedure-maintenance` are for `tech-talent-development` and `bss-people-enablement`; no service-catalog stake.
- `tech-talent-development`: Can live with. It is my round 1 answer. The stage 1 edge change in `mgmt:journey/hiring-procedure-maintenance` is for `bss-people-enablement` and `mgmt-human-resources`; I have no stake in it.

**Result: Consent.** Final wording: Business Support adds no capability for the Technical Team's own member feedback; the Technical Team widens `tech:capability/learning-effectiveness-review` to collect it (used at stage 2 of `tech:journey/talent-practice-review`); in stage 1 of `mgmt:journey/hiring-procedure-maintenance` the uses edge to `bss:capability/recruiting-partner-performance-review` is replaced by one to `bss:capability/people-practice-materials-feedback` (`bss-people-enablement`, `tech-talent-development`).

#### bss-039

**Question:** Which Product Team capability disposes of product records

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. The Product Team names its holder; the requirement I stated stands (runs only the retention schedule, re-checks legal holds at each disposal, reports back to `bss:capability/records-disposal`), and the candidate already says a fresh hold check.
- `mgmt-shared-operations`: Stand aside. Which Product Team capability disposes of product records is for `pt-product-development`; I have no stake.
- `pt-product-development`: Can live with. It matches my round 1 answer. Disposal of a closed customer's data stays in `customer-environment-closure`.

**Result: Consent.** Final wording: `pt:capability/backup-and-restore-operation` (DevOps) disposes of product records held in production, including backups, to the retention schedule and after a fresh check for legal holds; disposal of a closed customer's data stays in `pt:capability/customer-environment-closure` (`pt-product-development`; `bss-data-management-security` and `mgmt-shared-operations` stand aside, with `bss-data-management-security`'s requirements for whatever is named).

#### bss-041

**Question:** Which security subdomain or capability holds the vendor security check for engaging a recruiting partner; also the unnamed sender in the context-map row 'People Enablement 10'

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. Same as my round 1 answer; adding Privacy & data protection for the privacy check matches the two-link shape of mgmt-073.
- `bss-people-enablement`: Can live with. Agrees with my round 1 answer. The extra privacy-check sender (`bss:subdomain/privacy-data-protection`) is a Procurement-side advice link, not a gate, so it does not touch my domain.
- `mgmt-shared-operations`: Can live with. It matches my round 1 answer: security check from `bss:subdomain/security-policy-risk`, privacy check from `bss:subdomain/privacy-data-protection`, both to Procurement before signature.

**Result: Consent.** Final wording: The vendor security check for engaging a recruiting partner is held in `bss:subdomain/security-policy-risk` by `bss:capability/vendor-security-requirements`; that subdomain is the unnamed sender in the row "People Enablement 10", with `bss:subdomain/privacy-data-protection` for the privacy check (`mgmt-shared-operations`), both to Procurement before signature (`bss-data-management-security`, `bss-people-enablement`, `mgmt-shared-operations`).

#### bss-053

**Question:** Whether the precondition on funding and phasing options changes (FA 5 names only budget and expense advice)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-financial-advisory`: Can live with. It matches my round 1 answer and pt-finance's. Partial advice that names the missing inputs enables the team and does not gate it.
- `pt-finance`: Can live with. Matches my round 1 answer (partial advice on the budget effect alone, naming missing inputs).

**Result: Consent.** Final wording: `bss:capability/funding-and-phasing-options` goes out without product results or a forecast, as partial advice on the budget effect alone that names the missing inputs; the forecast is used when the team has one and is not required (`bss-financial-advisory`, `pt-finance`).

#### bss-057

**Question:** Context-map link: single vulnerability notice from Security operations & incident response to the Technical Team (receiving subdomain not named)

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [A preferred; B also]. Where the one notice lands inside the Technical Team is the Technical Team's choice. Either route meets DSS 6 (one notice, adopters found from the shipped-component inventory) if the notice is sent once and passed on inside the team.
- `tech-architecture-standards`: Can live with [A or B (both)]. Reusable frameworks & components receives the notice through `component-advisory-and-withdrawal`, which is where recommended components are withdrawn; B's route (dependency watch first) can be an internal Technical pass-on. I do not object to A as the row on the context map.
- `tech-delivery-practices-tooling`: Can live with [A (preferred); B also livable]. A matches my round 1: the notice concerns components the Technical Team recommends and ships, so it lands in Reusable frameworks & components via `component-advisory-and-withdrawal`. B is livable if CI/CD practices & pipeline tooling only passes it on and does not own the response.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `bss-data-management-security`: A preferred; B also
- `tech-delivery-practices-tooling`: A preferred; B livable
- `tech-architecture-standards`: A or B (both); does not object to A as the row on the context map

Conditions:

- Either: the notice is sent once and passed on inside the team (DSS 6: one notice, adopters found from the shipped-component inventory) (`bss-data-management-security`).
- B: CI/CD practices & pipeline tooling only passes the notice on and does not own the response (`tech-delivery-practices-tooling`).

Options as collated in round 1 (not chosen here):

> A (`bss-data-management-security`, `tech-delivery-practices-tooling`): the single vulnerability notice goes to Reusable frameworks & components in the Technical Team, through `tech:capability/component-advisory-and-withdrawal`. B (`tech-architecture-standards`): it is received by CI/CD practices & pipeline tooling (`tech:capability/dependency-watch-tooling`) and passed on inside the Technical Team to `recommended-component-watch` and `component-advisory-and-withdrawal`.

#### bss-059

**Question:** Context-map link: Records management & retention to every holder to suspend disposal (subdomains not named)

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [Product Team part B; Management part C plus Corporate records keeping; Technical part A]. Each team confirms its own holders, so I accept B (DevOps, Product design & UX) for the Product Team and C (Workplace technology & support, Procurement) for Management. I add Corporate records keeping where Governance's agent confirms it, and I keep Tools-development sandboxes and Automation & agent tooling for the Technical Team. I drop Customer success & accounts if `pt-product-development` says DevOps covers disposal at off-boarding. A list of holders in the hold-notice routing, not one link per record, is enough for me.
- `mgmt-shared-operations`: Can live with [C (and the Management part of A if Procurement is added)]. The holders I know in Management are Workplace technology & support (accounts, devices, licences) and Procurement (contracts, vendor records). Corporate records keeping and Human Resources holders are for `mgmt-strategy-governance` and `mgmt-human-resources`. I could not live with a Management list that leaves out Procurement.
- `pt-product-development`: Can live with [B (Product Team part); also A if Product design & UX is added]. The holders in the Product Team are DevOps (production data, backups) and Product design & UX (usability session material). SRE sandboxes hold no personal data, so they need no row. I can live with A's Customer success & accounts row if DevOps and Product design & UX stay.

**Result: Consent, choice of options.** Acceptable to every agent: By part. Product Team: B (DevOps and Product design & UX), or A if Product design & UX is added. Management Team: C (Workplace technology & support and Procurement). Technical Team: A (Tools-development sandboxes and Automation & agent tooling)..

Stated preferences:

- `bss-data-management-security`: Product Team B; Management C plus Corporate records keeping where Governance's agent confirms it; Technical A
- `mgmt-shared-operations`: C, and the Management part of A if Procurement is added
- `pt-product-development`: B for the Product Team part; also A if Product design & UX is added

Conditions:

- Management list: Procurement must be on it; `mgmt-shared-operations` could not live with a Management list that leaves it out. Corporate records keeping and Human Resources holders are for `mgmt-strategy-governance` and `mgmt-human-resources`, who gave no round 2 answer on this item.
- Product Team list: DevOps and Product design & UX stay if Customer success & accounts is drawn (`pt-product-development`); `bss-data-management-security` drops Customer success & accounts if `pt-product-development` says DevOps covers disposal at off-boarding. SRE sandboxes hold no personal data and need no row.
- A list of holders in the hold-notice routing, not one link per record, is enough (`bss-data-management-security`).

Note: Only the Technical Team part has no answer from a Technical agent (it rests on `bss-data-management-security` alone).

Options as collated in round 1 (not chosen here):

> A (`bss-data-management-security`): Product Team DevOps and Customer success & accounts; Technical Team Tools-development sandboxes and Automation & agent tooling; Management Team Workplace technology & support and Corporate records keeping. B (`pt-product-development`, Product Team part): DevOps and Product design & UX only; SRE's sandboxes need no row. C (`mgmt-shared-operations`, Management part): `mgmt:subdomain/workplace-technology-and-support` and `mgmt:subdomain/procurement`, the Governance and Human Resources holders left to their agents.

**Knock-on:** Hold-notice routing: a list of holders per team, not one link per record; Corporate records keeping and Human Resources holders await `mgmt-strategy-governance` and `mgmt-human-resources`.

#### bss-061

**Question:** Context-map link: privacy referral from the Technical Team and Management Team; where each team's restricted store sits

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [Product Team: compatible; Technical: B or C; Management: B]. Which subdomain holds a team's store is that team's call. For the Technical Team I can live with C (assessments, plans and findings in the owners named by `tech-talent-development`) and with B (no store, so no referral row from Practitioner research methods). For Management I can live with B (the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts), which fits Human Resources 9 better than my Talent acquisition. I need only that every restricted store has a named holder under the retention schedule.
- `mgmt-human-resources`: Can live with [Management part: B (mine). Technical and Product Team parts: stand aside]. Personal data stays inside Human Resources: the restricted store is the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts. A (Talent acquisition only) would leave out the employee, check-evidence, complaint and leave records; I could live with it only if worded as "applicant assessments, until selection and hand-over to new-hire intake", in addition to B.
- `pt-product-ontology`: Can live with [Product Team part (Knowledge acquisition & practitioner research), as in my own and `bss-data-management-security`'s answers. For the Technical and Management parts: stand aside, and I can live with any of A, B or C.]. The Product Team side is compatible between the two responders and is mine. Where the Technical and Management teams keep their own restricted stores is for those teams' agents.
- `tech-knowledge-engineering`: Can live with [B (my own) or C for the Technical part; Product Team and Management parts are outside my domain]. Practitioner research methods holds no restricted store: a hosting Product Team keeps recordings and transcripts (tech-055). I cannot support A's naming of that subdomain unless someone shows it holds personal data, but B or C settles the item.
- `tech-talent-development`: Can live with [Technical part: C, and also A's Onboarding & capability assessment half, and B. Management part: stand aside.]. The restricted store is the team's own record (TD 5). Subdomains in one domain share a model, so one row from Onboarding & capability assessment can cover development plans and readiness findings too. I could not live with a row that names Practitioner research methods as the holder of assessment data. Practitioner research methods is `tech-knowledge-engineering`'s call.

**Result: Consent, choice of options.** Acceptable to every agent: By part. Technical Team: B or C. Management Team: B (the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts). Product Team: Knowledge acquisition & practitioner research (compatible between the two responders)..

Stated preferences:

- `bss-data-management-security`: Technical B or C; Management B
- `mgmt-human-resources`: Management B; stands aside on the others
- `tech-knowledge-engineering`: Technical B or C
- `tech-talent-development`: Technical C, and A's Onboarding & capability assessment half, and B; stands aside on Management
- `pt-product-ontology`: Product Team part; stands aside on the others

Conditions:

- Technical A as collated (Practitioner research methods holds research data) is not acceptable to `tech-knowledge-engineering` (cannot support naming that subdomain unless it holds personal data) or to `tech-talent-development` (cannot live with a row naming Practitioner research methods as holder of assessment data).
- Management A as collated (Talent acquisition only) is acceptable to `mgmt-human-resources` only if worded as "applicant assessments, until selection and hand-over to new-hire intake", in addition to B.
- Every restricted store has a named holder under the retention schedule (`bss-data-management-security`).

Options as collated in round 1 (not chosen here):

> Product Team part is compatible (`bss-data-management-security`, `pt-product-ontology`: Knowledge acquisition & practitioner research). Technical part: A (`bss-data-management-security`) Practitioner research methods (research data) and Onboarding & capability assessment (assessment data); B (`tech-knowledge-engineering`) Practitioner research methods holds no restricted store and no row is drawn from it; C (`tech-talent-development`) assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways, one row from Onboarding & capability assessment. Management part: A (`bss-data-management-security`) Talent acquisition (candidate assessments); B (`mgmt-human-resources`) Human Resources, the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts.

**Knock-on:** Context-map rows for the privacy referral depend on the holders chosen: Technical (B: no row from Practitioner research methods; C: one row from Onboarding & capability assessment) and Management (Payroll & benefits).

#### bss-068

**Question:** Context-map row from Procurement Advisory to the Technical record pointing to the licence clearance record

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with. The row already exists from Intellectual property support to Component sourcing; Procurement Advisory needs no new row.
- `tech-architecture-standards`: Can live with. Same result as my round 1 answer: the row from Intellectual property support to Component sourcing already exists and the record is `licence-clearance-record-keeping`.

**Result: Consent.** Final wording: No new row from Procurement Advisory: the row from Intellectual property support (Legal) to Component sourcing (build or buy), "licence advice, and a pointer to the licence clearance record", already exists on both sides (`bss-procurement-advisory`, `tech-architecture-standards`).

#### bss-086

**Question:** Reading that the vendor exit and renewal advice also covers a vendor already failing, not only a vendor to be bought

**Round 1 status:** Settled already

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with [candidate (Settled already)]. Product Team decision Finance 15 already covers a vendor that is failing.
- `pt-finance`: Can live with. Settled by Product Team decision Finance 15.

**Result: Consent.** Final wording: Product Team decision Finance 15 confirms that Renewal and exit advice covers a vendor already failing (`bss-procurement-advisory`, `pt-finance`).

#### bss-119

**Question:** Whether Contract support drafts financing documents (`bss.undecided.transaction-contract-support-scope`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. Contract support does not draft financing documents; retiring `bss.undecided.transaction-contract-support-scope` follows.
- `mgmt-strategy-governance`: Can live with. It is my round 1 answer, and agrees with the instructing-subdomain decision (L5, 9 December 2026).

**Result: Consent.** Final wording: Contract support does not draft financing documents; financing counsel, instructed by the named Finance & Investor Relations subdomain, drafts them, Legal advises on request and does not instruct, and `bss.undecided.transaction-contract-support-scope` is retired (`bss-legal`, `mgmt-strategy-governance`).

#### tech-042

**Question:** Which specialist subdomain drafts backup and recovery requirements (A&S 4), and the context-map link from it to Technical standards

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer. Records management & retention and Security policy & risk review the draft before it goes to Standards.
- `tech-architecture-standards`: Can live with. Matches my answer: `backup-and-recovery-practice` drafts, the requirements-proposal capability only submits, Business Support reviews before Standards.
- `tech-delivery-practices-tooling`: Can live with. `backup-and-recovery-practice` in Reliability & observability practices drafts the requirements, with a Technical-internal row to Technical standards. Standards still approves.

**Result: Consent.** Final wording: Reliability & observability practices drafts the backup and recovery requirements (`tech:capability/backup-and-recovery-practice`), with a Technical-internal context-map row from Reliability & observability practices to Technical standards, and `tech:capability/backup-and-recovery-requirements-proposal` only submits; Business Support's Records management & retention and Security policy & risk review the draft before it goes to Standards (`bss-data-management-security`, `tech-architecture-standards`).

#### tech-044

**Question:** A&S 8: which capability holds the review after a build-or-buy outcome is withdrawn

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Stand aside. Build-or-buy review is the Technical Team's.
- `tech-architecture-standards`: Can live with. Is my answer: `build-or-buy-evaluation` holds the review, nothing is removed automatically, no new capability.

**Result: Consent.** Final wording: `tech:capability/build-or-buy-evaluation` holds the review after its own outcome is withdrawn. It re-evaluates the components in the maintained set that rest on the withdrawn outcome. Nothing is removed automatically. No new capability. `tech:capability/component-advisory-and-withdrawal` stays limited to a fault in a shared component. (`tech-architecture-standards`)

#### tech-045

**Question:** A&S 8: does a packaged innovation need a licence record?

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-legal`: Can live with [A or B]. Both are acceptable. A is simpler, and a record of "released under Durion's licence" costs nothing. B needs only that Durion-made material be recorded as IP in `ip-recording`. I have no stake in which the Technical Team picks, as long as the licence obligation is not made depend on advice.
- `bss-procurement-advisory`: Stand aside. Licence records are for `tech-architecture-standards` and `bss-legal`. I can live with either option.
- `tech-architecture-standards`: Can live with [A; B only if the release licence is still recorded]. A is mine (a record for every component entering the maintained set). I can live with B if a Durion-only packaged innovation still has its release licence recorded in the register entry (pointing to `ip-recording`), so that the one register stays complete.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `bss-legal`: A or B (no stake in which the Technical Team picks)
- `tech-architecture-standards`: A; B only on its condition
- `bss-procurement-advisory`: stands aside; either

Conditions:

- B: a Durion-only packaged innovation still has its release licence recorded in the register entry, pointing to `ip-recording`, so the one register stays complete (`tech-architecture-standards`); Durion-made material is recorded as IP in `ip-recording` (`bss-legal`).
- Either: the licence obligation is not made to depend on advice (`bss-legal`).

Options as collated in round 1 (not chosen here):

> A (`tech-architecture-standards`): a packaged innovation entering the maintained set needs a record in `tech:capability/licence-clearance-record-keeping`, like any other component (the licences of the third-party material in it and the licence it is released under). B (`bss-legal`): it needs the component licence record only where it contains or depends on third-party or open-source material; one made wholly by Durion with no such material needs no licence record and is recorded as Durion IP in `bss:capability/ip-recording`.

#### tech-047

**Question:** E&I 1: which Technical Team subdomain keeps the record store for a retired sandbox's records

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer.
- `tech-experimentation-innovation`: Can live with. It matches my answer and that of `bss-data-management-security`. The store sits in Tools-development sandboxes under Records management & retention's schedule.

**Result: Consent.** Final wording: The record store for a retired sandbox's records sits in Tools-development sandboxes (`tech:subdomain/tools-development-sandboxes`), under the retention schedule of Records management & retention and, where personal data is in it, as a restricted store; the withdraw operation of `tech:capability/sandbox-upkeep` outputs the records to that subdomain (`bss-data-management-security`, `tech-experimentation-innovation`).

#### tech-051

**Question:** A&S 2: how a Product Team shares its records with the Technical Team (needs a context-map row)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-development`: Can live with. The row exists in the Product Team map (line 322). The Technical side is in line 168 of its map, as `tech-architecture-standards` says, so my round 1 "still to add" is withdrawn.
- `tech-architecture-standards`: Can live with. The row exists on both sides (voluntary, never a gate), so the candidate wording is accurate; the Technical side need not be added.

**Result: Consent.** Final wording: The row Product engineering to Architecture decision practice (ADRs), "architecture decision records the team chooses to share" (voluntary, never a gate), exists in the Technical and Product Team maps (`pt-product-development`, `tech-architecture-standards`).

**Knock-on:** The Technical side of the row is already in line 168 of the Technical map; `pt-product-development` withdrew "still to add".

#### tech-052

**Question:** Hand-overs the AAE 1, 6, 9 and 11 decisions imply have no context-map row, so the related operations stay open

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [A on AAE 1, 6, 9 and 11, and the Security operations referral row; B remains an additional row]. The two rows differ and do not conflict. I accept A's referral row to Security operations & incident response (a subdomain of mine). My row from MCP tool generation to Identity & access management (AAE 3) must not be read as excluded by A's "only one"; I would object only to that reading.
- `tech-ai-agent-engineering`: Can live with [A and B (two different rows)]. My "only one still lacks a row" covered AAE 1, 6, 9 and 11, not AAE 3 towards Identity & access management. Wording change: "only one of the AAE 1, 6, 9 and 11 hand-overs lacks a row". The row to Identity & access management (`permissions.yaml` and access capabilities) is a separate hand-over, and I can live with it.

**Result: Consent.** Final wording: Two different hand-overs lack a row and both are drawn. (1) From MCP tool generation (Technical) to Business Support's Security operations & incident response, message "Referral of a mapping that grants more than permissions.yaml allows", customer-supplier. (2) From MCP tool generation (Technical) to Identity & access management (Business Support), carrying permissions.yaml and the access capabilities (AAE 3). Of the AAE 1, 6, 9 and 11 hand-overs only one lacks a row (the first); the others are already in the Technical map.

Consent on A and B together: `tech-ai-agent-engineering` changed its wording to "only one of the AAE 1, 6, 9 and 11 hand-overs lacks a row" and can live with the AAE 3 row; `bss-data-management-security` accepts A's referral row and objects only to reading "only one" as excluding the AAE 3 row.

**Knock-on:** Two rows to draw in the Technical map and the Business Support map: MCP tool generation to Security operations & incident response, and MCP tool generation to Identity & access management.

#### tech-054

**Question:** E&I 10: which record shows that a pattern has been used in a product (the input is `from: open`)

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-product-development`: Can live with [A or B]. B's register of adopting teams' own shipped-component records is fine if sharing stays voluntary and never a gate. I can live with A as well.
- `tech-architecture-standards`: Can live with [B; A only as supporting evidence]. The register in Reusable frameworks & components is the one record of what was recommended and who adopted it, so B is the record of use. I object to A as the sole record, since sharing an ADR is voluntary and never a gate, so it cannot be the evidence of use. I could live with A added as a supplement the team chooses to share.
- `tech-experimentation-innovation`: Can live with [B; A only as a supplement]. The adopting team's own record of the shipped component is what the one register counts, and it does not depend on a team choosing to share an ADR (sharing is voluntary, never a gate, tech-051). I can live with A if the Product Team's shared ADR is read as an optional extra source feeding `portability-pattern-capture`, with the register as the base. A as the only source would miss uses nobody shared.

**Result: Consent.** Final wording: Option B. The record that shows a pattern has been used in a product is the adopting team's own record of the shipped component, read in the one register in Reusable frameworks & components through `tech:capability/innovation-adoption-register`; the `from: open` input of `portability-pattern-capture` becomes that register. A Product Team's architecture decision record kept in `pt:capability/architecture-and-framework-selection`, once the team has chosen to share it (tech-051), may be added as an optional supplementary source, never as the only record.

Consent on B with A as a supplement: `tech-architecture-standards` objects to A as the sole record (sharing is voluntary and never a gate) and accepts A as a supplement; `tech-experimentation-innovation` the same; `pt-product-development` A or B (B fine if sharing stays voluntary and never a gate).

#### tech-055

**Question:** KE 7: how a willing Product Team is asked and agrees to host a pilot

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-ontology`: Can live with. The Product Team accepts by its own consensus, recorded as its decision, and keeps the recordings under `research-privacy-safeguards`. The two decision capabilities named differ only in name. I can live with whichever the Product Team's `pt-management` confirms: `team-decision-record` or `consensus-decision-making`.
- `tech-knowledge-engineering`: Can live with. The pilot is an open invitation with no gate. Which Product Team capability records its decision is the Product Team's to name; I take either.

**Result: Consent.** Final wording: A pilot is an open invitation from `tech:capability/research-method-piloting` (Practitioner research methods), sent on the existing two-way row to Knowledge acquisition & practitioner research with the method description, the success criteria written beforehand (KE 8) and what is kept as de-identified findings (KE 7); the Product Team accepts or declines by its own consensus, recorded as its decision, with no gate and no obligation, and the hosting team keeps recordings and transcripts under `pt:capability/research-privacy-safeguards` (`pt-product-ontology`, `tech-knowledge-engineering`). Which Product Team capability records the decision (`pt:capability/team-decision-record` or `pt:capability/consensus-decision-making`) is for `pt-management` to name; both responders take either.

#### tech-056

**Question:** KE 5: no cross-domain contract for the 'data catalog, stewardship' row; the route for the governing-team notice and the retirement notice is not written

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. Business Support Data governance & stewardship sends "Data asset retired" to `tech:subdomain/shared-semantic-model-registry` through one cross-domain contract. A change that settles a disagreement or changes an asset's owner, classification or meaning stays with the Data steward (my reading of DMS 17, see bss-078).
- `pt-product-ontology`: Can live with. The notices land in Domain modeling & context mapping over the existing two-way row. Catalog changes still go through Catalog stewardship & change control. The contract for the Business Support to registry row is for the Technical and Business Support teams.
- `tech-knowledge-engineering`: Can live with.

**Result: Consent.** Final wording: The governing team's notice and the retirement notice land in Domain modeling & context mapping on the Product Team side over the existing two-way "shared model registry" row, as an output of `tech:capability/registry-and-data-catalog-alignment`, and a change to the catalog goes through Catalog stewardship & change control as usual; the Technical Team writes one cross-domain contract for the "data catalog, stewardship" row (Business Support Data governance & stewardship to `tech:subdomain/shared-semantic-model-registry`, message "Data asset retired") (`pt-product-ontology`, `tech-knowledge-engineering`).

#### tech-059

**Question:** TD 2: what follows when criteria do not match the published role and pay framework

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [A (mine); B also, with one change]. Role and pay change only to a published role at its one published rate (Human Resources 12). I can live with B if a request for a missing role goes to Talent acquisition and the Management Team decides, not only through the Technical report.
- `tech-talent-development`: Can live with [A, and B]. Management owns the role and pay framework, and the Technical Team demonstrates and does not police. A is acceptable if role and pay change only to a published role at its published rate, as A already says. B is my round 1 answer and stays acceptable.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `mgmt-human-resources`: A (its own); B also, with one change
- `tech-talent-development`: A, and B (its own)

Conditions:

- B: a request for a missing role goes to Talent acquisition and the Management Team decides, not only through the Technical report (`mgmt-human-resources`).
- A: role and pay change only to a published role at its one published rate, as A already says (`tech-talent-development`, HR 12).

Options as collated in round 1 (not chosen here):

> A (`mgmt-human-resources`): criteria and framework are drafted in parallel and neither waits; an agreed criterion pointing to a role the published framework does not have still stands for the Technical Team's own decisions, but role and pay change only to a published role at its one published rate; the Technical Team requests the missing role from Talent acquisition and the Management Team decides (HR 12). B (`tech-talent-development`): criteria that do not match the published framework are not published and no advancement is decided on them; the Technical Team revises the criteria, or sends a request to the Management Team in the next `tech:capability/advancement-and-transfer-reporting` report, and the framework stays as published until Management changes it.

#### tech-060

**Question:** TD 10: what a match for a member a Product Team hired directly is made from (no Technical Team assessment)

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-management`: Can live with [A and B]. The two nearly agree. I can live with either if no TMLU content crosses and a Capability assessment is run only with the member's agreement. The Technical Team's own description of the need is theirs to word.
- `tech-talent-development`: Can live with [A]. A's request carries the member's role, the need, availability and the member's agreement, with no TMLU content and no assessment. That is compatible with consent-based matching. I would add that the member's own stated goals may be given, if the member agrees.

**Result: Consent.** Final wording: Option A. The team's request for a match carries the member's role and the responsibilities held in the team, what the team asks mentoring for, the team's availability and the member's own agreement; it carries no TMLU content and no Technical Team assessment, and the match is made from that request only. The member's own stated goals may be given, if the member agrees. A Capability assessment is run only with the member's agreement.

Consent on A: `tech-talent-development` A with the added sentence on the member's own stated goals; `pt-management` A or B, on condition that no TMLU content crosses and a Capability assessment is run only with the member's agreement. `pt-management` did not comment on the added sentence on stated goals; B is `tech-talent-development`'s own round 1 answer and `pt-management` can live with it, but `tech-talent-development` named only A in round 2.

#### tech-061

**Question:** TD 8: purchase route for paid training, and whether the member's own agreement to join an experiment is needed

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with. Agreement asked: advice is available and is not a gate, which is how I read my role. The limit (tech-091) is a policy figure, so not a team question (P).
- `tech-talent-development`: Can live with. It is my round 1 answer. The limit is P (`tech-091`). `bss-procurement-advisory` is advice and not a gate, as the candidate says.

**Result: Consent.** Final wording: Two parts. (1) Member agreement: yes. Joining an experiment is a revision of the development plan, so the member and the mentor agree it in `tech:capability/development-planning`, and the researcher agrees to host. (2) Route: paid training is checked against the team's agreed budget line in Team budget & profit-share allocation; within the line, the purchase is made by the team without further approval, with `bss-procurement-advisory` available as advice and not a gate. A change to the budget goes to the team's consensus. Needs agreement from `bss-procurement-advisory`. The limit is the P row `tech-091`. (`tech-talent-development`)

#### tech-062

**Question:** TD 11: what may be shared about a named graduate

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-legal`: Can live with [A]. The recorded rule (TD 11) stands. B is a rule about consent and privacy law, so it is Not a team question (E): it depends on the states involved and on outside evidence. B's "no outside party without consent" is the cautious default and I would not oppose it as an interim, but I cannot endorse it as a legal rule.
- `tech-talent-development`: Can live with [A, and B if The Board adopts it]. A records that this turns on law and consent by state, which is E, and the recorded TD 11 rule stands. B is only my Proposal, a consent floor. I will not insist on it. If B is adopted, `bss-legal` must confirm that which law applies is E.

**Result: Consent.** Final wording: Option A. What may be shared about a named graduate turns on privacy and employment law and on the graduate's consent, which depend on the states involved; no rule is proposed, and the recorded rule stands (feedback to a research partner from Talent Development's facts, with Management agreement and a research agreement, TD 11). Which law applies is evidence (E).

Consent on A: `bss-legal` A (B is a rule on consent and privacy law, Not a team question E; it would not oppose B's "no outside party without consent" as an interim but cannot endorse it as a legal rule); `tech-talent-development` A, and B if The Board adopts it (B is only its Proposal; it will not insist). If The Board adopts B, `bss-legal` must confirm that which law applies is E.

#### tech-063

**Question:** TD 1: which report informs the Management Team of agreed criteria; whether `readiness-review` stays in stage 1 of `pay-change-after-advancement`

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-human-resources`: Can live with [A (mine); B also, with one change]. Talent acquisition owns the role and pay frameworks, so it must receive agreed criteria. I can live with B if the Technical report is also sent to Talent acquisition's role and pay frameworks. Both agree `readiness-review` leaves stage 1.
- `tech-talent-development`: Can live with [A, and B]. The agreed part is that `readiness-review` leaves stage 1. A's "Agreed advancement criteria" message to Talent acquisition's frameworks suits the framework owner. `advancement-and-transfer-reporting` then carries only counts, with no member names. I could not live with member names in either report.

**Result: Consent, choice of options.** Acceptable to every agent: A or B (the agreed part, that `readiness-review` leaves stage 1, stands for both).

Stated preferences:

- `mgmt-human-resources`: A (its own); B also, with one change
- `tech-talent-development`: A, and B (its own)

Conditions:

- B: the Technical report is also sent to Talent acquisition's role and pay frameworks (`mgmt-human-resources`).
- Either: no member names in either report (`tech-talent-development`).

Options as collated in round 1 (not chosen here):

> Agreed part (`mgmt-human-resources`, `tech-talent-development`): `tech:capability/readiness-review` leaves stage 1 of `mgmt:journey/pay-change-after-advancement`. On the report that informs the Management Team of agreed criteria: A (`mgmt-human-resources`): "Agreed advancement criteria", sent by Advancement criteria definition to Talent acquisition's role and pay frameworks, which informs the Management Team. B (`tech-talent-development`): `tech:capability/advancement-and-transfer-reporting`, which also tells the Management Team of agreed criteria (no member names), and stage 1 keeps `mgmt:capability/advancement-outcome-intake` and that report.

#### tech-066

**Question:** TM 3: what happens if the team still cannot agree after an escalation returns a matter

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-coaching-advice`: Can live with [A or B]. A and B are the same in effect: nothing is decided for the team, the status quo stands, facilitation may be offered again, and the matter goes to The Board with each member's position, with no second escalation to Governance. I can live with C only if the matter still goes to The Board with positions after a second escalation. As written, C ends in information to the board, but the team-consensus process ends with The Board deciding.
- `mgmt-strategy-governance`: Can live with [C (mine); A and B also]. I prefer C. A and B both leave the status quo in place and end at The Board, and I can live with either, because an escalation gives direction and does not decide for the team. I would object only to a route in which Governance or the board decides for the team.
- `tech-team-management`: Can live with [B; A also]. B is mine. A reaches the same place (the matter goes to The Board with each member's position, no second ask of Governance), and the difference is only the route's wording. I cannot live with C as it stands: a second escalation to Governance duplicates the one-step route recorded for hiring (survey-knock-on conflicts OUTCOME) and delays The Board; I would accept C if the second escalation were optional for the team and The Board remained the next step.

**Result: Consent, choice of options.** Acceptable to every agent: A or B (they are the same in effect: nothing is decided for the team, the status quo stands, facilitation may be offered again, and the matter goes to The Board with each member's position, with no second escalation to Governance).

Stated preferences:

- `bss-coaching-advice`: A or B
- `tech-team-management`: B (its own); A also
- `mgmt-strategy-governance`: C (its own); A and B also

Conditions:

- `mgmt-strategy-governance` objects only to a route in which Governance or the board decides for the team.

Not acceptable: C as collated is not acceptable as it stands to `bss-coaching-advice` (it could accept C only if the matter still goes to The Board with positions after a second escalation, because the team-consensus process ends with The Board deciding) or to `tech-team-management` (a second escalation duplicates the one-step hiring route and delays The Board; it would accept C if the second escalation were optional for the team and The Board remained the next step).

Options as collated in round 1 (not chosen here):

> All three agree that, if the team still cannot agree after an escalation returns the matter, nothing is decided for it and the status quo stands (for hiring, no vacancy is opened and nobody is handed over), and that facilitation may be offered again. They differ on what follows. A (`bss-coaching-advice`): Governance is not asked a second time on the same question; the unresolved matter and each member's position go to the Management Team's route for the steward (The Board). B (`tech-team-management`): no second escalation to Governance; the team sends the matter to The Board with each member's position; applies to every matter, as the hiring route does. C (`mgmt-strategy-governance`): the team may escalate a second time only if it states what has changed since the direction; Governance tells the escalating team when the matter stalls and reports a matter still stalled after a second escalation to the board through board reporting, as information.

**Knock-on:** The hiring route already ends at The Board with no second escalation (survey-knock-on conflicts OUTCOME); A and B extend that to every matter.

#### tech-068

**Question:** Risk & Compliance 5: whether the team agrees its risk report by consensus first (the rule says 'the team's own rules')

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with. It is my own answer. "The team's own rules" for the Technical Team is read as consensus.
- `tech-team-management`: Can live with. It is my own answer, with Risk & Compliance's.

**Result: Consent.** Final wording: The Technical Team agrees its risk report by consensus before it is sent to Enterprise risk, one approved report per cycle (the agreed report says so where there is no risk); "the team's own rules" is read as the Technical Team's consensus (`mgmt-risk-compliance`, `tech-team-management`).

#### tech-073

**Question:** Stage before stage 5 of `shared-vendor-reselection` (E&I 8)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. The new stage 3 in `tech:journey/shared-vendor-reselection` is my answer. It matches the supplier-exit journey (mgmt-072), and the numbering follows the new stage.
- `tech-experimentation-innovation`: Can live with [candidate, with one wording change]. Both additions are compatible. Wording change: name my stage as "Integration to the new vendor's service" and do not number it, because the new exit-decision stage moves it from stage 4 to stage 5.

**Result: Consent.** Final wording: Two compatible additions: `mgmt-shared-operations` adds a new stage "Decision to exit the vendor, by Management Team consensus after Enterprise risk checks the continuity plan" (roles `mgmt:role/corporate-buyer`, `mgmt:role/chief-technology-officer`, `mgmt:role/management-consensus-facilitator`) before "Contracting with the replacement vendor", as a new stage 3 of `tech:journey/shared-vendor-reselection`; `tech-experimentation-innovation` adds the use of `tech:capability/technology-transfer-experiments` at its stage "Integration to the new vendor's service" (not numbered here: the new exit-decision stage moves it from stage 4 to stage 5), so the method is tried before stage 5 supplies it.

#### tech-074

**Question:** DPT 1: which ends the 'SRE and DevOps' row has in both context maps

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-product-development`: Can live with [A or B]. B is acceptable if DevOps capacity planning can still reach the practices through the SRE row and the "pipeline tooling, CI checks" row. If that route is not stated, I prefer A.
- `tech-delivery-practices-tooling`: Can live with [B (preferred); A also livable]. Both agree on the Technical end. B keeps one SRE end, with DevOps on the existing "pipeline tooling, CI checks" row. A is livable if the DevOps capacity-planning row stays separate from the pipeline row.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `pt-product-development`: A or B; prefers A unless the route in the condition is stated
- `tech-delivery-practices-tooling`: B preferred; A also livable

Conditions:

- B: DevOps capacity planning can still reach the practices through the SRE row and the "pipeline tooling, CI checks" row, and that route is stated (`pt-product-development`).
- A: the DevOps capacity-planning row stays separate from the pipeline row (`tech-delivery-practices-tooling`).

Options as collated in round 1 (not chosen here):

> A (`pt-product-development`): the Technical end is `tech:subdomain/reliability-observability-practices`; the Product Team end is two rows, SRE (recovery exercising, incident practice, runbooks and on-call) and DevOps (capacity planning), each named "reliability and observability practices & tooling"; rename the existing SRE row and add a DevOps row. B (`tech-delivery-practices-tooling`): the Technical end is `tech:subdomain/reliability-observability-practices`; the Product Team end is `pt:subdomain/sre` only, renamed "reliability and observability practices & tooling" and made two-way; DevOps has no end of this row and uses the "pipeline tooling, CI checks" row.

#### tech-076

**Question:** DPT 7: context-map link from Reliability & observability practices to Business Support's Security operations & incident response (no coupling pattern agreed)

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [A; or B if the security-event format and forwarding practice are carried by that row or by another named row]. DSS 1 has each holder's observability forward security events, and B says its row carries no event forwarding. I can live with B only if the format and forwarding are carried somewhere in the context map (for example the published constraint from Business Support). If neither row carries them, I object.
- `tech-delivery-practices-tooling`: Can live with [B]. The Technical Team runs nothing in production, so the row carries a practice and a published constraint, not event forwarding. I could not live with A if its "forwarding practice" means Technical tooling forwards security events at run time. I could live with A if reworded to "the security-event format as a published constraint, and a practice naming where a security cause passes to Security operations".

**Result: Unresolved.** No option is acceptable to every agent as collated.

- `bss-data-management-security`: "I can live with B only if the format and forwarding are carried somewhere in the context map (for example the published constraint from Business Support). If neither row carries them, I object." (DSS 1 has each holder's observability forward security events.)
- `tech-delivery-practices-tooling`: "I could not live with A if its 'forwarding practice' means Technical tooling forwards security events at run time." B is its answer: the Technical Team runs nothing in production, so the row carries no event forwarding.

**What would change my mind (as stated):** `bss-data-management-security`: would change its mind if B's row, or another named row, carries the agreed security-event format and the forwarding practice. `tech-delivery-practices-tooling`: could live with A reworded to "the security-event format as a published constraint, and a practice naming where a security cause passes to Security operations". That rewording has not been put to `bss-data-management-security`, so whether it satisfies its condition is the open point.

#### tech-079

**Question:** PE 5: the reply to the origin team when `innovation-generalization` reports the outcome and credit back to Local innovation

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-product-evolution`: Can live with [A and B]. Same split as pt-075: A is mine, B is acceptable on the same condition (one sender of credit back to Local innovation, with a context-map row from Technical generalization & validation to Local innovation either way).
- `tech-experimentation-innovation`: Can live with [A or B (prefer B)]. I can live with a new `innovation-outcome-reporting` capability if it is the only sender of the reply and credit and the context-map row to Local innovation is drawn (the same condition as pt-075). I prefer B because the intake capability already holds the origin team's contact and contract open question 2 can close there without a new capability.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `pt-product-evolution`: A (its own) and B
- `tech-experimentation-innovation`: A or B; prefers B (the intake capability already holds the origin team's contact, and contract open question 2 closes there)

Conditions:

- Either: one sender of the reply and of the credit back to Local innovation, and a context-map row from Technical generalization & validation to Local innovation is drawn.

Note: Same split as pt-075.

Options as collated in round 1 (not chosen here):

> A (`pt-product-evolution`): the reply to the origin team and the credit back to Local innovation are sent by one new candidate capability `tech:capability/innovation-outcome-reporting` ("Innovation outcome reporting") in Experimentation & Innovation, used at stage 5 of `tech:journey/innovation-generalization-and-validation` and at the "Recording of findings and reply to the origin team" stage of `tech:journey/innovation-intake-and-experiment`, with a context-map row from Technical generalization & validation to Local innovation. B (`tech-experimentation-innovation`): they are sent by `tech:capability/product-team-innovation-intake`, used at stage 5 of the same journey, which answers contract open question 2 of `innovation-generalization`.

**Knock-on:** A context-map row from Technical generalization & validation to Local innovation is drawn under either option.

#### tech-081

**Question:** Two-sided hand-offs: the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, and the Technical service-agreements row (SO 10) with no cross-domain contract

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with [A preferred; B acceptable as a single contact point]. Same as mgmt-076. I stand aside from the `parallel_with` edge, which is pt-016.
- `tech-experimentation-innovation`: Can live with [A or B (prefer B)]. Same position as mgmt-076: B is my answer, and A is acceptable with the same condition. I stand aside from the `parallel_with` edge between the two signature-routing capabilities (pt-016).

**Result: Consent, choice of options.** Acceptable to every agent: A or B (for the Technical service-agreements row).

Stated preferences:

- `mgmt-shared-operations`: A preferred; B acceptable as a single contact point
- `tech-experimentation-innovation`: A or B; prefers B

Conditions:

- B: the agreement still names the providing subdomain for each service (`mgmt-shared-operations`).
- A: the contract still names `technical-service-offering` as the source of the service description (`tech-experimentation-innovation`).

Note: The `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing` is pt-016's work; both responders stand aside from it. Same split as mgmt-076.

Options as collated in round 1 (not chosen here):

> On the Technical service-agreements row (SO 10), the two answers repeat the split of mgmt-076. A (`mgmt-shared-operations`): the Technical party is the providing subdomain of each service. B (`tech-experimentation-innovation`): the party is Packaging & dissemination (`tech:subdomain/packaging-dissemination`). Both stand aside from the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, which is the work of pt-016 (the register notes the row mixes two questions).  ### Owned by the Durion Product Team (23)

**Knock-on:** The service-agreements row (SO 10) has no cross-domain contract yet; the `parallel_with` edge (pt-016) is not decided here.

#### pt-007

**Question:** Stage and node ids for the rule correction method in `pt:journey/catalog-error-correction` (stage 2 or stage 5; the node is optional coaching, `props.optional: true`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-product-ontology`: Can live with. It matches my answer and `tech-knowledge-engineering`'s: stage 5, optional, with no new node.
- `tech-knowledge-engineering`: Can live with. The rule correction method is coaching during the correction, so stage 5 fits.

**Result: Consent.** Final wording: In `pt:journey/catalog-error-correction`, move the optional uses edge to `tech:capability/ontology-rule-correction-method` from stage 2 to stage 5 ("Correction of the entry"), keeping `props.optional: true`, with no new node; stage 2 keeps the required review capability (`pt-product-ontology`, `tech-knowledge-engineering`).

#### pt-014

**Question:** Whether the personal-data flags on test and sandbox data can be set false after Data Management & Security reviews them

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [A and B, with one amendment]. I can live with either: B names Data Management & Security, whose Privacy & data protection subdomain does the review. I amend A so that masked or de-identified data stays flagged true until the legal test for de-identification is recorded (evidence, E), as B says. Only synthetic data may be set false before that.
- `pt-product-development`: Can live with [A, with one addition]. I can live with Privacy & data protection recording the review (A). Wording change: "the research repository's flag stays true", and masked data stays true unless the recorded review says it is de-identified. What de-identification legally requires is outside evidence, so it is not a team question.

**Result: Consent.** Final wording: Option A, with both amendments. A personal-data flag on test or sandbox data may be set false only after Privacy & data protection has reviewed that data set and recorded it as synthetic or fully de-identified, repeated when the source changes; without a recorded review the flag stays true. Masked data stays flagged true unless the recorded review says it is de-identified, and what de-identification legally requires is not recorded (E), so until the legal test for de-identification is recorded only synthetic data may be set false. The research repository's flag stays true.

Consent on A: `bss-data-management-security` A and B, with the amendment that masked or de-identified data stays true until the legal test is recorded; `pt-product-development` A with the addition that the research repository's flag stays true and masked data stays true unless the recorded review says it is de-identified. The two amendments are folded together here; the two agents' wording differs slightly ("until the legal test for de-identification is recorded" against "unless the recorded review says it is de-identified"), so both should confirm the combined sentence.

#### pt-022

**Question:** What Governance's answer to a price request does (approves a price, or raises the limit)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with. It is my own wording. The answer is a recorded exception, and a change of limit is a separate act under `delegated-limit-setting`. The new capability `above-limit-price-decision` is Governance's and needs agreement from `pt-go-to-market` and `bss-service-management` (as stated).
- `pt-go-to-market`: Can live with. It matches my answer: one price for that request only, and a limit change is a separate reserved act.

**Result: Consent.** Final wording: Governance's answer to a price request approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit; a change of the limit is a separate act under reserved authority (`mgmt:capability/delegated-limit-setting`), published through `bss:capability/delegated-limits-publication`, after which prices are re-checked; `mgmt-strategy-governance` adds the candidate capability `mgmt:capability/above-limit-price-decision` in `mgmt:subdomain/governance` (mode ai-led-human-approved, provider in-house) (`mgmt-strategy-governance`, `pt-go-to-market`). The new capability `above-limit-price-decision` needs agreement from `pt-go-to-market` (given) and `bss-service-management` (no round 2 response on this item).

#### pt-023

**Question:** What the prospect is told when screening blocks them

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. The fixed message and referral to Compliance suit me. Legal advises on the wording on request; I give no view on what may be disclosed, because that needs evidence (E).
- `mgmt-risk-compliance`: Can live with. Compliance approves the fixed wording once, with Legal advising, as the trade-compliance programme requires. I add only that what may be disclosed to a blocked party is a legal question that needs outside evidence (E), so the wording is not fixed here.
- `pt-go-to-market`: Can live with. It is my answer. Compliance approving the wording once, with Legal advising, is consistent with sanctions screening following Compliance's programme (Legal 2).

**Result: Consent.** Final wording: When screening blocks a prospect, Sales & customer contracts tells the prospect one fixed message: Durion cannot go ahead with the sale. It gives no reason, no screening detail and no result. Any question is referred to Compliance, not answered by Sales. The opportunity is closed (`pt.declined.prospect-blocked-by-screening`). Compliance approves the wording once and Business Support Legal advises on it; the wording is not set by the Product Team alone. Needs agreement from `mgmt-risk-compliance` and `bss-legal`. (`pt-go-to-market`) What may be disclosed to a blocked party is a legal question that needs outside evidence (E), so the wording is not fixed here (`mgmt-risk-compliance`, `bss-legal`).

**Knock-on:** What may be disclosed to a blocked party needs outside evidence (E).

#### pt-029

**Question:** Whether delivery risk and AI-agent risk join the team's periodic risk report (L3 settles only financial and vendor risk)

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-risk-compliance`: Can live with [A (not B)]. Enterprise risk draws delivery and AI-agent risk from every Product Team (domain map). B leaves no periodic route for non-incident risk. I could live with B only if Enterprise risk's policy adds those inputs by a set date.
- `pt-management`: Can live with [A]. My round 1 answer is relaxed. No recorded decision forbids periodic delivery and AI-agent inputs, and the one report per cycle is L3. Events keep their own routes. What the report holds is Enterprise risk's policy content (P, mgmt-103), so I would object only if the wording fixed a list of risks.
- `pt-product-development`: Can live with [A; also B]. Delivery risk and AI-agent risk joining the periodic report as inputs closes a gap, with events keeping their own routes. I can live with B if an input is added once Enterprise risk's policy defines them as periodic risks. What the report holds is policy content (P).

**Result: Consent.** Final wording: Option A. Delivery risk and AI-agent risk join `pt:capability/team-risk-reporting` as periodic inputs (from DevOps through the existing row, and from `pt:capability/production-ai-agent-oversight` in SRE, sent through Project management), while an event (an AI-agent incident, customer data loss, an emergency) keeps its own route. What the report holds is Enterprise risk's policy content (P, mgmt-103) and is not fixed as a list here.

Consent on A: `mgmt-risk-compliance` A (not B); `pt-management` A (round 1 answer relaxed; objects only if the wording fixed a list of risks); `pt-product-development` A, also B.

**Knock-on:** The list of what the periodic report holds is Enterprise risk's policy content (P, mgmt-103).

#### pt-038

**Question:** Proposed realization of `pt:capability/team-risk-reporting` ('buy') was set by the owning agent and not reviewed by Component sourcing

**Round 1 status:** No answer (all stood aside)

**Round 2 responses:**

- `pt-management`: Stand aside. The realization is for Component sourcing in the Technical Team. I have no stake in 'buy' or 'build'.
- `tech-delivery-practices-tooling`: Stand aside. Whether `pt:capability/team-risk-reporting` is bought is a Component sourcing question, which sits with `tech-architecture-standards`, not in my subdomains.

**Result: No answer.** Nobody gave an answer on this item in round 1 or round 2; every responder stood aside. It stays open.

**Knock-on:** `tech-architecture-standards` (Component sourcing) was not asked in round 2 for this item and did not answer it in round 1.

#### pt-039

**Question:** How `approve-commitment-match` reconciles the member's agreement (conflict 9) with an AI-led, human-approved mode: the graph has no role id for a team member as such

**Round 1 status:** Agreed

**Round 2 responses:**

- `pt-management`: Can live with. It is my own answer, and Technical Team management agrees. A role id for "a team member as such" is a role question (R), parked.
- `tech-team-management`: Can live with. The member concerned (and the covering member) approves, consistent with conflict 9 (the member's agreement is the approval); a role id for a member as such stays R, parked in Management open question 7.

**Result: Consent.** Final wording: The approval of `approve-commitment-match` is the agreement of the member whose commitment it is (and the covering member's), recorded as the operation's approval with the approver stated as "the member concerned" and no role id; the mode stays ai-led-human-approved (`pt-management`, `tech-team-management`). A role id for "a team member as such" is a role question (R), parked in Management open question 7.

#### pt-048

**Question:** Mode and provider of `pt:capability/marketing-material-compliance-check`, so its tool design can be written (entry, specification and contract exist)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-marketing-analytics-enablement`: Can live with [candidate (ai-led-human-approved, secondary deterministic, in-house; the Product marketer approves release)]. `pt-go-to-market`'s secondary deterministic mode is a fair addition for fixed disclosure and consent checks. The Product Team owns its own marketing, so the release approval stays with it. "Product marketer" is a role name and is not agreed (a role question, parked).
- `pt-go-to-market`: Can live with. It includes my secondary mode `deterministic`, and the Product marketer approving release is consistent with GTM 12.

**Result: Consent.** Final wording: `pt:capability/marketing-material-compliance-check` has mode ai-led-human-approved (secondary deterministic, stated by `pt-go-to-market`) and provider in-house; the Product marketer approves release (`bss-marketing-analytics-enablement`, `pt-go-to-market`). "Product marketer" is a role name and is not agreed (a role question, R, parked).

#### pt-050

**Question:** Which Governance capability sets the corporate bonus rules (none exists in any graph) so `pt:journey/bonus-structure-and-payout` stage 1 can use it

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with. The corporate bonus rules belong with Governance; payment of the bonuses stays in Payroll & benefits and Payables where recorded. The rule text is policy content (pt-051).
- `mgmt-strategy-governance`: Can live with. It is my own wording (id `corporate-bonus-rule-setting`, subdomain Governance). The rule text is policy content (pt-051). `mgmt-finance-investor-relations` still has to agree.
- `pt-finance`: Can live with. The id, subdomain and owner role are for `mgmt-strategy-governance`, as the wording already says; the rule text is policy content (pt-051).

**Result: Consent.** Final wording: Add one candidate capability in `mgmt:subdomain/governance` (id `mgmt:capability/corporate-bonus-rule-setting`, "Corporate bonus rule setting", per `mgmt-strategy-governance`; `pt-finance` proposed `mgmt:capability/corporate-bonus-rules` and defers the id, the subdomain and the owner role to `mgmt-strategy-governance`), mode ai-assisted, provider in-house, used at stage 1 of `pt:journey/bonus-structure-and-payout`; the rule text is policy content (pt-051).

#### pt-056

**Question:** Which Customer success & accounts capability tells customers of a breach, and which capability decides service credits after a breach

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-data-management-security`: Can live with [Service credits as agreed; B for the notice capability]. Naming is the Product Team's. B (`pt:capability/customer-breach-notice-delivery`, AI-led and human-approved, no wording of its own, `requires` the Privacy & data protection decision) meets my need: Privacy & data protection decides whether and what to notify. I drop my name `breach-customer-notification`.
- `mgmt-risk-compliance`: Can live with [candidate on service credits; either A or B on the notice capability]. Credits are decided in `service-credit-and-refund-decisions` within the team pricing limit. I take no side on the name. The capability only delivers the notice that Privacy & data protection decides, and any regulator or legal notice duty stays tracked in Compliance.
- `pt-customer-experience`: Can live with [Credit part: as agreed (no new capability; `pt:capability/service-credit-and-refund-decisions` within the team pricing limit, above it to the Management Team). Notice capability: B (my own), and I can also live with A.]. The two options differ in id and in how much behaviour is stated. I can live with A's id `pt:capability/breach-customer-notification` if B's content is kept: mode ai-led-human-approved, delivers the approved notice only through the Customer success partner and Customer support, adds no wording of its own, `requires` the Privacy & data protection row and `triggers` `pt:capability/support-request-handling`. I would object only to a version where Customer success & accounts writes or alters the notice text.

**Result: Consent.** Final wording: Service credits after a breach: no new capability; `pt:capability/service-credit-and-refund-decisions` decides them within the team pricing limit, and a credit above the limit goes to the Management Team. Telling customers of a breach: add `pt:capability/customer-breach-notice-delivery` in Customer success & accounts, mode ai-led-human-approved, which delivers the approved notice only through the Customer success partner and Customer support, adds no wording of its own, `requires` the new row from Privacy & data protection and `triggers` `pt:capability/support-request-handling`.

Consent on B for the notice capability: `bss-data-management-security` B (drops its own name); `pt-customer-experience` B (its own; A's id `breach-customer-notification` is also acceptable to it if B's content is kept; it objects to any version where Customer success & accounts writes or alters the notice text); `mgmt-risk-compliance` either A or B. Credits: as agreed by all three.

**Knock-on:** A row from Privacy & data protection to Customer success & accounts is required by the new capability (`requires` the new row).

#### pt-057

**Question:** Whether supply of contract evidence for a chargeback is its own capability or an operation of Customer contract register (written as an operation `hand-over-chargeback-evidence`)

**Round 1 status:** Divergent

**Round 2 responses:**

- `mgmt-finance-investor-relations`: Can live with [A (my own); also B]. I proposed A because a chargeback is handled in Revenue collection & billing and the evidence hand-over is a distinct service. B keeps it as an operation of `customer-contract-register`; I can live with it if `mgmt:journey/card-chargeback` stage 2 still names the hand-over to Revenue collection & billing. It is the Product Team's capability, so `pt-go-to-market` decides which.
- `pt-go-to-market`: Can live with [A or B]. B is my answer, but a separate capability in Sales & customer contracts does not conflict with anything in my domain. If A is adopted, mode, provider and owner are mine to propose later, and the contract register stays the source of the evidence.

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `mgmt-finance-investor-relations`: A (its own); B also
- `pt-go-to-market`: A or B (B its own)

Conditions:

- B: `mgmt:journey/card-chargeback` stage 2 still names the hand-over to Revenue collection & billing (`mgmt-finance-investor-relations`).
- A: mode, provider and owner are proposed later by `pt-go-to-market`, and the contract register stays the source of the evidence.

Options as collated in round 1 (not chosen here):

> A (`mgmt-finance-investor-relations`): chargeback evidence supply is its own capability, `pt:capability/chargeback-evidence-supply`, `part_of` `pt:subdomain/sales-customer-contracts`, drawing on `pt:capability/customer-contract-register` and used at stage 2 of the card chargeback journey, with `hand-over-chargeback-evidence` as its operation (mode, provider and owner left to `pt-go-to-market`). B (`pt-go-to-market`): it stays the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`, with no new capability, and `mgmt:journey/card-chargeback` stage 2 keeps its uses of that capability.

#### pt-073

**Question:** Whether `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review` for an unfulfilled commitment (not `requires`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-coaching-advice`: Can live with. `tmlu-review` precedes `deadlock-escalation` for an unfulfilled commitment only, not `requires`. This is compatible with my round 1 answer: I only opposed the edge the other way round. It also matches Team Management 7 (direct discussion in the review, then renegotiation).
- `pt-management`: Can live with. It is my own answer, and the edge runs from the review to the escalation, as `precedes` and not `requires`.

**Result: Consent.** Final wording: Draw `pt:capability/tmlu-review` precedes `pt:capability/deadlock-escalation`, for an unfulfilled commitment only and not `requires`; do not draw the edge the other way round (`bss-coaching-advice`, `pt-management`).

#### pt-074

**Question:** Whether `bss:journey/person-access-lifecycle` stage 5 still uses member-departure-handling (the team sends no leaver signal)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. My own answer.
- `pt-management`: Can live with. It is my own answer. The team sends no leaver signal, and Business Support alone adds its edge.

**Result: Consent.** Final wording: Stage 5 of `bss:journey/person-access-lifecycle` no longer uses `pt:capability/member-departure-handling`; it uses `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation`; `bss-data-management-security` alone adds the edge `pt:capability/member-departure-handling` precedes `bss:capability/access-revocation` (`pt-management`, `bss-data-management-security`).

#### pt-075

**Question:** Last stage of `pt:journey/local-innovation-sharing`, which should end at the hand-over to `tech:journey/innovation-generalization-and-validation` (which stages to remove or reword), and the capability on the Technical journey's report-back stage

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-product-evolution`: Can live with [A and B]. Agreed part is mine. Which Technical capability sends the report-back is Technical's own capability design; I prefer B (the origin team's credit is an outcome, not an intake), but A causes me no objection if Technical keeps one sender of credit back to Local innovation.
- `tech-experimentation-innovation`: Can live with [Agreed part; A or B (prefer A)]. The agreed part is my own answer. A reuses the existing intake capability, which already holds the origin team's contact, so no new capability is needed. I can live with B if `innovation-outcome-reporting` is the only sender and `product-team-innovation-intake` stays the receiver, so there is no second reply path.

**Result: Consent, choice of options.** Acceptable to every agent: A or B for stage 5 of `tech:journey/innovation-generalization-and-validation`. The agreed part stands: remove stages 6 and 7 of `pt:journey/local-innovation-sharing`, so the journey ends at the hand-over to the Technical Team with its outcome reworded..

Stated preferences:

- `pt-product-evolution`: A and B; prefers B
- `tech-experimentation-innovation`: A or B; prefers A

Conditions:

- B: `innovation-outcome-reporting` is the only sender and `product-team-innovation-intake` stays the receiver, so there is no second reply path (`tech-experimentation-innovation`).
- Either: one sender of credit back to Local innovation (`pt-product-evolution`).

Note: Same split as tech-079; the two should be decided together.

Options as collated in round 1 (not chosen here):

> Agreed part (`pt-product-evolution`, `tech-experimentation-innovation`): in `pt:journey/local-innovation-sharing` remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team", so the journey ends at the hand-over to the Technical Team with its outcome reworded. On stage 5 "Report to the origin team" of `tech:journey/innovation-generalization-and-validation`: A (`tech-experimentation-innovation`): it uses `tech:capability/product-team-innovation-intake`, widened to send the origin team the outcome and credit. B (`pt-product-evolution`): it uses the new capability `tech:capability/innovation-outcome-reporting` (see tech-079), and the adoption report stays with `tech:capability/innovation-adoption-register`.

**Knock-on:** Decided together with tech-079; the row from Technical generalization & validation to Local innovation is drawn under either option.

#### pt-076

**Question:** Whether the harvested ontology goes to `tech:capability/semantic-model-registration` by a `uses` stage in the retirement journey or by a typed edge

**Round 1 status:** Divergent

**Round 2 responses:**

- `pt-product-evolution`: Can live with [A and B]. Either records that the harvested ontology reaches registration; I proposed A (typed edge) to avoid a new stage, but a `uses` stage at the existing harvest stage (B) is acceptable since it adds no stage. Knowledge Engineering's preference may decide.
- `tech-knowledge-engineering`: Can live with [B (my own)]. A `uses` stage records that the journey draws on registration without making it automatic. Registration is offered to the team that built the model, which governs it. I could live with A only if it says the edge is an offer and not an obligation, since `triggers` reads as "starting this starts the target".

**Result: Consent, choice of options.** Acceptable to every agent: A or B.

Stated preferences:

- `pt-product-evolution`: A (its own) and B
- `tech-knowledge-engineering`: B (its own)

Conditions:

- A: the edge is read as an offer and not an obligation, since `triggers` reads as "starting this starts the target" (`tech-knowledge-engineering`).

Options as collated in round 1 (not chosen here):

> A (`pt-product-evolution`): a typed edge `pt:capability/innovation-sharing` triggers `tech:capability/semantic-model-registration`, in `pt:journey/product-retirement` at its harvest stage, with no new stage. B (`tech-knowledge-engineering`): a uses stage, `pt:journey/product-retirement` uses `tech:capability/semantic-model-registration` at stage 6 ("Harvest of reusable knowledge and innovations"), with no new typed edge between capabilities.

#### pt-080

**Question:** `pt:journey/existing-product-ontology-build`: where IP recording sits after the inventory (PO 15 names no stage)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. Stage 6, after the inventory at stage 5, is the stage I named.
- `pt-product-ontology`: Can live with. It matches my answer and `bss-legal`'s: stage 6, after the inventory at stage 5, with no added stage.

**Result: Consent.** Final wording: In `pt:journey/existing-product-ontology-build`, move the uses edge to `bss:capability/ip-recording` from stage 4 to stage 6 ("Marking of historical and superseded material"), after the inventory at stage 5, adding no stage (`bss-legal`, `pt-product-ontology`).

#### pt-082

**Question:** Procurement Advisory 10: the summary of an incident's outcome as a conditional input to team-vendor-management (needs agreement from bss-data-management-security; no context-map row yet)

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-data-management-security`: Can live with. Summary only, never the incident record, never a precondition.
- `pt-finance`: Can live with. Matches my round 1 answer: a conditional input, never a precondition, and never the incident record.

**Result: Consent.** Final wording: A summary of an incident's outcome and the notification decision, without the incident record, is a conditional input to `pt:capability/team-vendor-management`, never a precondition; draw a context-map row from Business Support (Security operations & incident response and Privacy & data protection, in Data Management & Security) to Purchasing & outside services (`bss-data-management-security`, `pt-finance`).

#### pt-083

**Question:** Shared Operations 8: Procurement's spend overview adds no reporting duty to the team (guarantee 10 of product-purchasing); needs agreement from mgmt-shared-operations

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-shared-operations`: Can live with. The spend overview is built from Payables' records and adds no reporting duty to the team.
- `pt-finance`: Can live with. Matches my round 1 answer; guarantee 10 of `product-purchasing` stands.

**Result: Consent.** Final wording: Procurement's spend overview is built from Payables' records of team purchases, adds no reporting duty to the team, and guarantee 10 of `product-purchasing` stands (`mgmt-shared-operations`, `pt-finance`).

#### pt-084

**Question:** Architecture & Standards 7: licence advice as an input to purchasing, never a precondition; needs agreement from bss-legal

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-legal`: Can live with. It is my own answer.
- `pt-finance`: Can live with. Matches my round 1 answer.
- `tech-architecture-standards`: Can live with. Licence advice is an optional input to purchasing, never a precondition, consistent with Product Teams being customers and with the licence record being a Technical record, not a gate.

**Result: Consent.** Final wording: Licence advice is an optional input to purchasing, recorded on receipt, never a precondition; the licence obligation binds whether or not advice was asked (`pt-finance`, `bss-legal`).

#### pt-085

**Question:** Whether a team may hold a separate contract with, or order under, a shared vendor's contract

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-procurement-advisory`: Can live with [A or B]. Advice works under either option: it lists the shared contract first, and under B also a separate team contract within the team's limits. Who may hold or order under a contract is a limit and authority question, not mine. Not a team question (P) beyond that.
- `mgmt-shared-operations`: Can live with [A (not B)]. A team may not hold a separate contract for what a shared contract already covers, because Procurement buys and holds the contract for what more than one team uses (decision Shared Operations 5 and 8). B would split the vendor's contract and its supplier-risk check. I could live with B only if a team's own contract were limited to what the shared contract does not cover. That is A.
- `pt-finance`: Can live with [A, with one change (I can also live with B)]. Finance 13 says a team considers shared vendors first but is not bound to them, so A as written must not stop a team choosing another vendor. Wording: "a team holds no separate contract with the shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits." I object to A without that change, because it could read as barring a different vendor.
- `tech-architecture-standards`: Can live with [A (mgmt-shared-operations, mine); also B if its own-contract purchases are recorded in the adoption register]. A keeps one shared contract per shared component, held by Procurement. I could also live with B if a team's own contract with a shared vendor is recorded in `recommendation-and-adoption-register` and the vendor stays on the shared list, as pt-finance already states.

**Result: Unresolved.** Option A is acceptable to every agent as written except `pt-finance`, which accepts it only with a change that `mgmt-shared-operations` has not seen; `mgmt-shared-operations` accepts only A.

- `pt-finance`: "Finance 13 says a team considers shared vendors first but is not bound to them, so A as written must not stop a team choosing another vendor. Wording: 'a team holds no separate contract with the shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits.' I object to A without that change, because it could read as barring a different vendor." It can also live with B.
- `mgmt-shared-operations`: "A team may not hold a separate contract for what a shared contract already covers, because Procurement buys and holds the contract for what more than one team uses (decision Shared Operations 5 and 8). B would split the vendor's contract and its supplier-risk check. I could live with B only if a team's own contract were limited to what the shared contract does not cover. That is A." (A, not B.)
- `tech-architecture-standards`: A; also B if a team's own contract with a shared vendor is recorded in `recommendation-and-adoption-register` and the vendor stays on the shared list. `bss-procurement-advisory`: A or B; the limit and authority question is not its own (P).

**What would change my mind (as stated):** `pt-finance`: would accept A with the quoted wording, or B. `mgmt-shared-operations`: would change its mind on B only if a team's own contract were limited to what the shared contract does not cover; whether it can live with A plus `pt-finance`'s clause on another vendor (its objection to B concerns splitting one vendor's contract and its supplier-risk check) is not stated.

#### pt-099

**Question:** Whether the member whose own TMLU or removal is decided counts as having a personal stake, and whether a candidate takes part in the decision (`pt.undecided.personal-stake-in-decision`)

**Round 1 status:** Agreed

**Round 2 responses:**

- `mgmt-strategy-governance`: Can live with. It matches the recorded rule (Product Team survey decisions Management other 18 and Finance 2; Management survey decision Team Management 10). I can live with `pt-management`'s (c) because a member takes part in their own TMLU as a party to it.
- `pt-management`: Can live with. Governance's conflict-of-interest rule is recorded (Product Team "Management other 18" and "Finance 2"; Management "Team Management 10"). My round 1 note that the rule text is not recorded was wrong. (a) to (c) apply that rule, and (c), a member's own TMLU not being a stake, stays a Proposal. The wording matches the recorded rule. I would object only if a member were barred from a TMLU they are party to.

**Result: Consent.** Final wording: A candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first; a member's own TMLU is not a stake to stand aside from, because the member takes part as a party to it; `pt.undecided.personal-stake-in-decision` is worded "A member declares a stake particular to them and stands aside; a stake every decider shares is declared and does not stop the decision" (`mgmt-strategy-governance`, `pt-management`). Governance's conflict-of-interest rule is recorded (Product Team "Management other 18" and "Finance 2"; Management "Team Management 10"); (c), a member's own TMLU not being a stake, stays a Proposal, and no member is barred from a TMLU they are party to (`pt-management`, `mgmt-strategy-governance`).

**Knock-on:** The register's note, and the Product Team and Management Team hiring notes that say the conflict-of-interest rule is "not recorded anywhere", are out of date (finding of `mgmt-strategy-governance`, confirmed by `pt-management`).

#### pt-110

**Question:** Whether `pt.undecided.corporate-brand-rules-for-product-marketing` is settled by the product-brand decision (GTM 12) in Product positioning, Marketing materials production and Campaign management

**Round 1 status:** Agreed

**Round 2 responses:**

- `bss-marketing-analytics-enablement`: Can live with [candidate (retire the undecided item)]. It follows Marketing & Analytics Enablement 9 and GTM 12: corporate brand rules are advice for product marketing unless Standards approves them as a standard. The added `pt-go-to-market` Proposal on material naming both brands touches the corporate brand, which `mgmt-strategy-governance` owns, so I take no position on it. Needs agreement from `mgmt-strategy-governance`.
- `mgmt-strategy-governance`: Can live with [candidate, with `pt-go-to-market`'s Proposal]. Corporate brand rules are advice for product marketing unless Standards approves them; the corporate brand is Governance's, product brands stay with the Product Teams. I can live with the Proposal that, for material naming both brands, the corporate brand's rules apply to Durion's own name and marks.
- `pt-go-to-market`: Can live with. It includes my own Proposal for material naming both brands, which no one objects to. It rests on GTM 12 and on Marketing & Analytics Enablement 9.

**Result: Consent.** Final wording: Retire `pt.undecided.corporate-brand-rules-for-product-marketing` in Product positioning, Marketing materials production and Campaign management, because corporate brand rules do not bind a product brand (GTM 12; Marketing & Analytics Enablement 9: advice unless Standards approves a standard) (`bss-marketing-analytics-enablement`, `pt-go-to-market`); `pt-go-to-market` alone adds, as a Proposal, that for material naming both brands the corporate brand's rules apply to the corporate brand's own name and marks. The `pt-go-to-market` Proposal for material naming both brands (the corporate brand's rules apply to Durion's own name and marks) stays a Proposal; `mgmt-strategy-governance` can live with it and `bss-marketing-analytics-enablement` takes no position.

#### pt-124

**Question:** Domain map open question 7c: whether the need or the selection may be delegated to one member

**Round 1 status:** Divergent

**Round 2 responses:**

- `bss-coaching-advice`: Can live with [A and B]. I can live with both. A and B agree that selection is never delegated. The need's approval "sits with the membership role" in B (a role is not one person, and who holds it is a role question), and the vacancy is opened by team consensus, as decided on 5 December 2026. I can live with B as the recorded decision, with A's rule that only preparation may be delegated.
- `pt-management`: Can live with [B]. Product Team "Management 1" is recorded: the membership role approves the need, the role description is agreed in the consensus to open the vacancy, and selection is never delegated. Option A's "neither the need nor the selection may be delegated" would contradict the recorded need approval. A's point that only preparation may be delegated is compatible with B. I could live with A if its need clause read "approved by the membership role".

**Result: Consent.** Final wording: Option B, with the delegation rule of A. The need's approval sits with the membership role (a role, not one person; who holds it is a role question), the role description is agreed inside the consensus to open the vacancy, and selection is always collective and never delegated. Only preparing (screening, interviewing, drafting) may be delegated, the consensus then covering the result.

Consent on B plus A's preparation-only rule: `pt-management` B (A only if its need clause read "approved by the membership role"; A's preparation point is compatible with B); `bss-coaching-advice` A and B (B as the recorded decision, with A's rule that only preparation may be delegated).

## Consent, choice of options (20)

| Item | Acceptable options | One-line summary |
| --- | --- | --- |
| mgmt-071 | A or B | A (nothing from Enterprise risk; approved appetite Governance to Procurement) or B (row 102 stands); all three prefer B. |
| mgmt-085 | A or B | A or B; subject classification of the own-deadlock route; each with a condition. |
| tech-040 | A or B | A (new capability `ambiguity-criteria-writing`) or B (edge to `knowledge-graph-and-catalog-method`). |
| pt-052 | A or B | A (new SRE capability) or B (`reliability-monitoring` confirms). |
| pt-111 | A or B | A (consensus decides whether to start exit planning) or B (plan marked for review, hand-over to `team-vendor-exit-planning`). |
| mgmt-058 | A or C | A or C; B objected to by bss-legal as stale unless one sentence is dropped. |
| mgmt-076 | A or B | A (providing subdomain) or B (Packaging & dissemination via `technical-service-offering`), each with a condition on naming. |
| bss-057 | A or B | A (Reusable frameworks & components) or B (CI/CD practices then pass-on); two prefer A. |
| bss-059 | by part | By part: Product B (or A with Product design & UX), Management C with Procurement, Technical A. |
| bss-061 | by part | By part: Technical B or C (A not acceptable), Management B, Product compatible. |
| tech-045 | A or B | A (every component has a licence record) or B (only where third-party material; B needs the release licence recorded). |
| tech-059 | A or B | A (criteria and framework in parallel) or B (criteria not published until they match); B with HR's condition. |
| tech-063 | A or B | A (report to Talent acquisition frameworks) or B (`advancement-and-transfer-reporting`); B with HR's condition. |
| tech-066 | A or B | A or B (to The Board with positions, no second escalation); C not acceptable as it stands. |
| tech-074 | A or B | A (two Product Team rows) or B (SRE only, DevOps on the pipeline row); each with a condition. |
| tech-079 | A or B | A (new capability `innovation-outcome-reporting`) or B (`product-team-innovation-intake`); one sender, row drawn. |
| tech-081 | A or B | A (providing subdomain) or B (Packaging & dissemination), as mgmt-076; `parallel_with` is pt-016. |
| pt-057 | A or B | A (own capability `chargeback-evidence-supply`) or B (operation of `customer-contract-register`). |
| pt-075 | A or B (stage 5) | Stage 5 report-back by A (`product-team-innovation-intake`) or B (`innovation-outcome-reporting`); agreed part stands. |
| pt-076 | A or B | A (typed edge `triggers`, read as an offer) or B (`uses` stage 6 of `product-retirement`). |

## Unresolved (2)

- **tech-076** (DPT 7: the link from Reliability & observability practices to Security operations & incident response): `bss-data-management-security` objects to B unless the security-event format and forwarding are carried by a named row; `tech-delivery-practices-tooling` objects to A if "forwarding practice" means run-time forwarding by Technical tooling. Open point: whether `tech-delivery-practices-tooling`'s reworded A satisfies `bss-data-management-security`.
- **pt-085** (whether a team may hold a separate contract with, or order under, a shared vendor's contract): `mgmt-shared-operations` accepts only A; `pt-finance` accepts A only with the added clause that a team's purchase from another vendor, or of what the shared contract does not cover, stays its own (it can also live with B); `tech-architecture-standards` A, or B with a register entry. Open point: whether `mgmt-shared-operations` can live with A plus `pt-finance`'s clause.

## No answer (2)

- **mgmt-099**: `mgmt-human-resources` stood aside; nobody else was asked.
- **pt-038**: `pt-management` and `tech-delivery-practices-tooling` stood aside; Component sourcing (`tech-architecture-standards`) was not asked in round 2 and did not answer in round 1.

## Knock-ons named by the agents

- **mgmt-065**: Corporate purchasing is the engagement route for the outside investigator (Procurement's Suppliers row, `mgmt-shared-operations`).
- **mgmt-075**: Context-map row missing: the Business Support context map does not yet name the two-way "Service review reports and proposed improvements" rows (Management map lines 336 and 370); add the same row with the subdomains named to both maps (`bss-service-management`).
- **mgmt-079**: The row Employment & separation to Responsibilities & TMLUs proposed by `pt-management` is not needed. A change to Human Resources 16 would need The Board's answer (`mgmt-human-resources`).
- **bss-065**: Draw the row in both teams' maps and diagrams; the Technical side names Responsibilities & TMLUs (`mgmt-team-management`, `tech-team-management`).
- **bss-069**: Wording fix to line 295 of the Business Support context map (`bss-financial-advisory`).
- **tech-041**: Stage 5 gap wording of `domain-agent-method-release` (tech-071, change 4) follows option A.
- **tech-071**: Stage 5 gap wording in change (4) depends on tech-041 (consent on A).
- **tech-052**: Two rows to draw in the Technical map and the Business Support map: MCP tool generation to Security operations & incident response, and MCP tool generation to Identity & access management.
- **pt-021**: No row to draw: the above-limit contract row is already in the Product Team map (lines 215 and 277).
- **pt-023**: What may be disclosed to a blocked party needs outside evidence (E).
- **pt-029**: The list of what the periodic report holds is Enterprise risk's policy content (P, mgmt-103).
- **pt-099**: The register's note, and the Product Team and Management Team hiring notes that say the conflict-of-interest rule is "not recorded anywhere", are out of date (finding of `mgmt-strategy-governance`, confirmed by `pt-management`).
- **pt-056**: A row from Privacy & data protection to Customer success & accounts is required by the new capability (`requires` the new row).
- **tech-051**: The Technical side of the row is already in line 168 of the Technical map; `pt-product-development` withdrew "still to add".
- **pt-038**: `tech-architecture-standards` (Component sourcing) was not asked in round 2 for this item and did not answer it in round 1.
- **mgmt-099**: `mgmt-human-resources` pointed to Standards and the consistency reviewer; neither is an agent asked in round 2.
- **mgmt-071**: Management context-map row 102 (Enterprise risk, Procurement both ways) names the message; neither option removes it.
- **tech-079**: A context-map row from Technical generalization & validation to Local innovation is drawn under either option.
- **pt-075**: Decided together with tech-079; the row from Technical generalization & validation to Local innovation is drawn under either option.
- **pt-052**: Under B: a row from SRE to Pricing & subscriptions and the edge `reliability-monitoring` precedes `plan-and-subscription-design`; under A: the edge `plan-and-subscription-design` requires the new capability.
- **bss-059**: Hold-notice routing: a list of holders per team, not one link per record; Corporate records keeping and Human Resources holders await `mgmt-strategy-governance` and `mgmt-human-resources`.
- **bss-061**: Context-map rows for the privacy referral depend on the holders chosen: Technical (B: no row from Practitioner research methods; C: one row from Onboarding & capability assessment) and Management (Payroll & benefits).
- **tech-066**: The hiring route already ends at The Board with no second escalation (survey-knock-on conflicts OUTCOME); A and B extend that to every matter.
- **tech-040**: Under A: a new candidate capability `tech:capability/ambiguity-criteria-writing` and a use at stage 2 of `tech:journey/domain-agent-method-release`; under B: the edge `ambiguity-detection` requires `knowledge-graph-and-catalog-method`.
- **tech-081**: The service-agreements row (SO 10) has no cross-domain contract yet; the `parallel_with` edge (pt-016) is not decided here.
- **mgmt-076**: The Technical service-agreements row needs one cross-domain contract under either option.

## Other points

- `pt-management` now takes A on mgmt-079, pt-021 and pt-029, and confirms that Governance's conflict-of-interest rule is recorded (pt-099); the register's and hiring notes' statement that it is "not recorded anywhere" is out of date.
- Items that name a P, R or E point inside a consent are left open for the owner of that kind: mgmt-101 (limit values), mgmt-103 (what the periodic risk report holds), tech-089 and tech-091 (periods and limits), tech-094 and tech-095 (roles), and the legal and evidence points under pt-014, pt-023, tech-062.
