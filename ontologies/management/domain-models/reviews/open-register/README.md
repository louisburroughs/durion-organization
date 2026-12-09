---
id: mgmt:domain-model/review/open-register
status: draft
owner: Management Team (Governance)
---

# Open register: everything still unsettled, merged

The register is the one list of every item the survey, the conflict rounds and the domain maps left unsettled, sorted by kind (S settled, W work, T team consensus, P policy content, R role question, E evidence, and D duplicate after this merge), built from the four team registers in this folder under [`BRIEF.md`](BRIEF.md). It lists and sorts; it settles nothing and invents nothing.

## Where it went (9 December 2026)

- **The 176 T items** went through the agent teams' consent rounds ([`ROUND-1.md`](ROUND-1.md), [`ROUND-2.md`](ROUND-2.md), [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md), [`ROUND-3.md`](ROUND-3.md)); The Board chose the 20 choice items ([`CHOICES.md`](CHOICES.md), [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md)) and confirmed all 176 ([`FINAL-SET.md`](FINAL-SET.md)), recorded in each team's `decisions-steward-survey.md`.
- **The 84 P, R and E items** were kept open by The Board's decision and are Management domain map open question 13.
- **One apply** ([`APPLY.md`](APPLY.md); the domain agents' and stage-2 notes are in [`apply/`](apply/)) carried the 176 and the W rows through: 13 candidate capabilities added and one removed (703 in all), and all seven checks pass.
- **What the apply newly leaves open** is in [`LEFT-OPEN.md`](LEFT-OPEN.md). No further round was started.

## How the merge was done

- 38 rows were found to repeat a row in another (or the same) register and were changed to kind **D** with the note "duplicate of <id>". The row kept is the one in the register of the team whose agent the source names first; where the two registers named different first agents, the Management register's row was kept, and the other way round only where the row's own source named the other team's agent first (for example `bss-012`, `tech-005`, `bss-014`, `pt-058`, `pt-007`). The D rows stay in their registers so ids do not move.
- Whole decisions (a numbered conflict, open point or leftover) that several teams carried through are one item; each team's own carry-through that is a different piece of work (for example `tech-002`, `tech-015`, `mgmt-017` against `pt-027`) was not merged.
- Checks run read-only on 9 December 2026: `validate_graphs.py`, `validate_catalog.py`, `validate_tools.py`, `generate_tools.py --check`, `generate_catalog_index.py --check`, `generate_capability_maps.py --check` and `generate_agents.py --check` all pass. S rows were checked against `conflicts/OUTCOME.md`, `open-points/OUTCOME.md`, `leftovers/OUTCOME.md` and the teams' `decisions-steward-survey.md` (the rows cited exist; exceptions are in "Rows whose kind is in doubt").

## Counts after de-duplication

Rows per kind per team (D rows are duplicates and are not items).

| Team register | S | W | T | P | R | E | Items (without D) | D | Rows |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Management Team | 21 | 32 | 45 | 11 | 13 | 3 | 125 | 2 | 127 |
| Business Support Team | 8 | 39 | 44 | 7 | 8 | 3 | 109 | 13 | 122 |
| Technical Team | 14 | 20 | 42 | 12 | 5 | 0 | 93 | 5 | 98 |
| Durion Product Team | 11 | 34 | 45 | 11 | 10 | 1 | 112 | 18 | 130 |
| **All teams** | **54** | **125** | **176** | **41** | **36** | **7** | **439** | 38 | 477 |

## T items for one round of consensus, by the team that decides

Each item is "<id>: <question>" (the Item column of the register). The agents named after "with" are the other agents that must take part, taken from the register row's owning agents and note; support agents (`context-map-cartographer`, `ontology-consistency-reviewer`, `research-librarian`, `knowledge-steward`) may be named in a note and are not listed here. Items that need more than one team are in the next section.

### Management Team (agents `mgmt-*`)

- mgmt-059: `mgmt:journey/credit-facility-lifecycle` lender-arrangement stage still names `bss:role/contract-counsel`.
- mgmt-064: Mode and `mode_reason` of `mgmt:capability/team-decision-recording` after it was narrowed.
- mgmt-065: Capability for fraud that implicates the Financial controller (investigated under Compliance by an outside investigator), and the branch of `mgmt:journey/suspected-financial-fraud`.
- mgmt-066: Capability that sets the risk appetite, and the edge from `delegated-limit-setting` to it.
- mgmt-067: Testing before a loaded pay rate takes effect.
- mgmt-068: Register of exceptions to standards.
- mgmt-069: Whether Responsibility allocation is used at stage 1 of `mgmt:journey/mgmt-member-hiring` ("consider").
- mgmt-070: Provider of `well-being-programmes` (graph says in-house).
- mgmt-071: "Risk appetite to Procurement": the row names no message.
- mgmt-072: Supplier-exit journey: edge from consensus to the exit.
- mgmt-074: Link from the requesting subdomain to Payables (confirmation of receipt).
- mgmt-075: Link from Shared services management to the providing team.
- mgmt-077: Placement of `mgmt:capability/calculated-allocation-confirmation` in Accounting & financial reporting.
- mgmt-081: Mode of `company-software-administration` (deterministic with AI-led secondary) and its approval blocks.
- mgmt-083: `corporate-records-keeping`: official mail routed by rule with no approval against an approval step in the tool design.
- mgmt-084: `pay-and-reward-decisions` keeps approve and decline operations although a role's published rate applies by rule.
- mgmt-085: Which matters fall under which subject in the Management Team's own-deadlock route.
- mgmt-087: Who decides when an emergency touches both the CEO's and the CTO's domains.
- mgmt-088: Which other decisions belong to the CEO or the CTO.
- mgmt-089: How Compliance's obligations register and the published conditions of employment relate when a condition is required by law.
- mgmt-091: Whether a screening provider is an external party on the context map, bought through Procurement and subject to vendor security requirements.
- mgmt-092: Whether the employment-eligibility and background checks sit in Employment & separation or beside intake in Talent acquisition.
- mgmt-093: Whether other journeys that use new-hire intake use the three check capabilities, and whether the conditions apply to a transfer or member exchange.
- mgmt-094: Whether the offer of employment comes before the checks and approval (a conditional offer) or after them.
- mgmt-095: What happens to a signed agreement when eligibility is not verified.
- mgmt-096: Hand-overs in the hiring journeys that have no context-map row.
- mgmt-097: Disagreements between the teams' context maps on the Talent acquisition rows.
- mgmt-099: Whether a mention in `competency-questions.md` or review notes blocks retiring an error code.

### Business Support Team (agents `bss-*`)

- bss-006: How the suitability-check result is worded where the matter was a conduct or wage complaint
- bss-016: Whether a context-map row carries the published limits to Contract support
- bss-030: Mode and provider of `bss:capability/people-practice-materials-feedback` (both unset)
- bss-033: Confirm the mode of `training-provider-review` copied from Recruiting partner performance review (ai-autonomous, secondary deterministic)
- bss-040: Which Business Support capability places the order and confirms the spend for outside help (reading of `bss:capability/operating-budget-management` is the agent's)
- bss-047: Mode of `kaizen-and-gemba-walk-organization`: it is AI-assisted, but AI may send walk invitations unattended (CA 9, Team Management 15)
- bss-048: Whether an edge from `legal-hold-requests` to `legal-hold-handling` is drawn for lifting a hold
- bss-049: Journey stage-level changes for `bss:journey/service-performance-review` and the kaizen sharing journey (a walk shows only the process)
- bss-054: Whether budget-and-limit guidance is reviewed by a person (Finance other 16), which would change a graph mode
- bss-055: Whether a team pricing limit is linked to the operating budget or profit share (pricing-limit half of FA 11)
- bss-058: Context-map link: single-holder flags from Identity & access management to the holding team (Technical, Product Team, Management subdomains not named)
- bss-060: Context-map link: Data governance & stewardship to the Management owner of corporate data and to Product Teams (owning subdomains not named)
- bss-062: Context-map link: which of Security policy & risk or Privacy & data protection sends the rule on what may be shown to Team & individual coaching
- bss-064: Context-map link: Regulatory & compliance advisory to the team subdomain that asked (Marketing 15)
- bss-065: Context-map row for TMLU facilitation serving the Management Team and the Technical Team
- bss-066: Context-map row carrying walks to the Business Support Team's own Project management
- bss-067: Context-map rows for Business Support's own hand-overs of the applicant record
- bss-069: Context-map rows for where an explained change lands in the Technical, Business Support and Management Teams (FA 11)
- bss-073: Whether to define codes for the outcomes of Team Management 14, 6 and 9 (no exact code named, no contract cites a placeholder)
- bss-076: New wording for `bss.not-ready.obligation-view-change-not-approved` (Legal 14, rename not applied for want of wording)
- bss-078: Reading of DMS 17: does 'the Data steward approves catalog changes' cover every change (mode of `data-catalog-maintenance` would move to AI-led and human-approved) or only changes settling a disagreement (kept ai-autonomous)
- bss-080: How a tool design shows review before issue (the Financial Advisory notes say it cannot yet) for `expense-advice` and `product-results-explanation`
- bss-081: Profit participation tool design issues and returns in one approve operation, against FA 9 (AI-led, human-approved)
- bss-083: Confirm 'Capacity planning' as the basis of an edge in the Business Support Team's own hiring (chosen where no subdomain was named)
- bss-116: Business Support's what is kept of who took part in a walk (CA 11)
- bss-118: Whether a renegotiation after a held TMLU review needs consensus (Team Management 7)
- bss-120: Whether `bss:capability/legal-constraint-explanation` is widened to advice on financing documents, or a new capability is proposed

### Technical Team (agents `tech-*`)

- tech-039: Where sits the correction of tooling faults for agents: `tech:capability/agent-tooling-fault-correction` (AAE 2) has no id, label or `part_of`
- tech-040: Which capability writes the ambiguity-detection criteria (Knowledge Engineering) (AAE 10)
- tech-041: Does the trial and missed-ambiguity test of AAE 10 also apply to the other domain agent method capabilities (agent-led domain research, rule proposal for stewards, agent-conducted practitioner interviews)?
- tech-043: Which Technical standards capability submits product ontology guideline proposals, and is a context-map row drawn from Ontology engineering methods to Technical standards? (A&S 4; read as Standards proposal drafting)
- tech-046: E&I 3: which Packaging & dissemination capability corrects or withdraws a packaged innovation outside the maintained reusable set
- tech-048: A&S 10: is the one approval of the standard billing integration the change approval (Standard billing integration) or the release approval (Component maintenance and release)? Is the design system released in Component maintenance and release?
- tech-049: A&S 12: what makes an architecture retired, and who decides between revising and withdrawing a pattern
- tech-050: A&S 12: no edge type says that a retirement reads the register after publication
- tech-053: E&I 9: how the measure applies to a trial or pattern on a sample application, which has no product catalog
- tech-057: KE 10: what the ADR-DDR link carries
- tech-058: KE 12 and KE 10: wording of stage 5 of the product technology transfer journey; relabel `adr-and-ddr-practice` to 'DDR practice'
- tech-064: TD 3: what counts as a ready member left unselected for long
- tech-065: TM 1: whether a replanning within the cycle needs whole-team consensus
- tech-067: TM 4: which subdomain records a match and a cover arrangement ('Responsibilities & TMLUs (match) or Project management'); files say 'the team's own record'
- tech-069: Edge type between `commitment-matching` and `team-work-planning` ('precedes or triggers') (TM 5)
- tech-070: Technical `placed-person-admission` realization: 'build' (team register) chosen by the owning agent, not reviewed by Component sourcing
- tech-071: Technical decisions that name no exact change: innovation-path stages added to `off-boarding-automation-release`; stage 2 gap of `generator-fault-correction`; stage 1 use in `agent-evaluation-tooling-release`; trial and missed-ambiguity test in `domain-agent-method-release` (AAE 8, 11, 2, 5, 10)
- tech-072: Roles in stage 3 of `architecture-decision-recording`; a stage between 4 and 5 of `certification-and-external-audit`; the journeys in which `component-maintenance-and-release` is replaced (A&S 2, 6, 10)
- tech-075: DPT 3: lessons of `release-and-roll-back-practice` left unchanged because the decision covers reliability incidents only
- tech-077: A&S 11 consultation: link from Reliability & observability practices to Reference architectures & patterns (the output runs against a one-way row 'observability patterns')
- tech-078: A&S 14: being told of a late method is not extended to late tooling (`mandatory-change-tooling` open question 8)

### Durion Product Team (agents `pt-*`)

- pt-002: Which subdomain is the source of the tool input 'the team's recorded consensus to switch' on release-deployment (the tool design uses `pt:domain/management` because no subdomain was named; Consensus decisions & escalation is the likely one)
- pt-006: What happens to handed-over evidence whose source is later withdrawn
- pt-010: Whether the product research repository needs a catalog entry of its own (the store named in `research-privacy-safeguards` has none)
- pt-021: The row for an above-limit signature request is not in the context map, and whether it needs the team's consensus is not recorded
- pt-028: Whether the team's financial-risk input to the team risk report stands on the Team finance steward's approval alone or needs the team's consensus (the report itself is consensus-approved)
- pt-030: Edge `pt:capability/key-dependency-tracking` precedes `pt:capability/team-risk-reporting`, and a Product succession & continuity to Project management row for the residual key-person dependency
- pt-031: A Team budget & P&L to Project management row for the financial risk report
- pt-032: Whether `financial-risk-reporting` keeps its `relates_to` edge to `mgmt:subdomain/enterprise-risk` ('destination of the team's financial risk')
- pt-043: Mode and provider of `pt:capability/go-live-readiness-check`, so that a tool design can be written
- pt-046: Mode and provider of `pt:capability/vendor-data-recovery`
- pt-052: Which SRE capability confirms a plan's service levels, and the edge from it to `pt:capability/plan-and-subscription-design`
- pt-053: Which Product engineering capability assesses an imposed change, and stage 2 of `pt:journey/external-change-into-roadmap` (still uses Change impact tracing)
- pt-054: Which Product engineering capability passes the model change notice (the notice is carried provisionally in `live-product-maintenance`)
- pt-055: Which Product Team capability sends the funding request to Product portfolio management (operating-budget-planning and budget-tracking-and-variance carry it for now)
- pt-059: Which capability confirms that the receivers are ready in a product hand-over (Continuity steward or Portfolio steward)
- pt-071: New label for `pt:capability/billing-service-configuration` (decision gives only an example, 'Agreed price and plan handover'), with its description and mode reason
- pt-093: Source subdomain of trial funding to Local innovation (Profit participation allocation or Team budget & P&L)
- pt-096: Agreement of pt-product-evolution for the context-map rows for account health (aggregated to Product roadmap & improvement) and feedback outcomes (to customers through Customer success & accounts and Customer support)
- pt-108: When training's accessibility check is made (before approval or at launch readiness) (CE 11)
- pt-109: Whether the billing setup is a condition of launch readiness (GTM 10); and which capability confirms sales readiness and support readiness (no capability is named)
- pt-111: What the Product Team does with a vendor failure notice in Product continuity planning (PE 11, Product Development 11: no guarantee or scenario stated); `pt.undecided.team-side-without-members` stays
- pt-123: Domain map open question 7b: what follows when a planned hire does not fit the budget (the result of the team's own check binds; nothing is recorded about what the team does next)

## T items that need more than one team (cross-team)

Grouped by the register that holds the row (the owning team). Agents from other teams who must take part are given after "with".

### Owned by the Management Team (17)

- mgmt-055: What follows when a vendor every product depends on passes the checks but will not sign on acceptable terms. (with `tech-architecture-standards`, `bss-procurement-advisory`)
- mgmt-056: Whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, or a Finance & Investor Relations capability is added. (with `bss-legal`)
- mgmt-057: Overlap between the instructing subdomain's link and Governance's "advice and drafting for transactions" row. (with `bss-legal`)
- mgmt-058: Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`. (with `bss-legal`)
- mgmt-060: Tool operation, verb or event for returning a failed vendor to the Technical Team. (with `tech-architecture-standards`)
- mgmt-061: Stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` uses both Team risk reporting and `pt:capability/financial-risk-reporting`. (with `pt-management`, `pt-finance`)
- mgmt-062: How the graph shows a declined placement returning from the admission stage to the placement decision in `mgmt:journey/technical-team-placement`. (with `tech-talent-development`, `tech-team-management`)
- mgmt-063: Edge type between `mgmt:capability/technical-team-placement` and `tech:capability/placed-person-admission`. (with `tech-team-management`)
- mgmt-073: Link from the Business Support security subdomain that holds the vendor checks to Procurement. (with `bss-data-management-security`, `bss-people-enablement`)
- mgmt-076: Technical Team's "Service agreements" row and its cross-domain contract. (with `tech-experimentation-innovation`, `bss-service-management`)
- mgmt-078: Talent acquisition as the receiving Human Resources subdomain for the applicant record. (with `pt-management`)
- mgmt-079: Sender of the non-return notice: leave administration or Employment & separation. (with `pt-management`)
- mgmt-080: Which Management subdomain owns `people-risk-reported-in-aggregate-only`, the policy anonymised patterns follow. (with `bss-coaching-advice`)
- mgmt-082: Secondary mode of `workplace-user-support`, and the rule that AI-autonomous capabilities allow only review after effect. (with `bss-coaching-advice`)
- mgmt-086: Which Management subdomain uses Business Support's analytics methods. (with `bss-marketing-analytics-enablement`)
- mgmt-090: Whether the eligibility and background-check records are part of the employee record. (with `bss-data-management-security`)
- mgmt-098: Technical Team's proposals for the contract template, the error scheme and the graph types. (with `tech-architecture-standards`, `tech-knowledge-engineering`)

### Owned by the Business Support Team (17)

- bss-010: Whether Management keeps a team-triggered service from Financial Advisory to the team (a link is not drawn today) (with `mgmt-finance-investor-relations`)
- bss-013: Whether a human signing step within the delegated limit is its own capability, or sits in an existing one (Signature routing is deterministic and only routes) (with `mgmt-strategy-governance`)
- bss-017: Whether the Product Team's Governance row for contracts above the limit stays (with `pt-go-to-market`)
- bss-022: Whether the context-map row 'vendor management advice to the Product Team' (it names Sourcing & purchasing advice only) is widened to carry supplier-risk guidance and the checklist (with `pt-finance`)
- bss-027: Mode and provider of `mgmt:capability/calculated-allocation-confirmation` (node holds only a label and `part_of`; contracts name it in text) (with `mgmt-finance-investor-relations`)
- bss-035: Id, label, mode and provider of the Management TMLU record-keeping node (the README proposes `mgmt:capability/member-tmlu-record-keeping`, `part_of` responsibilities-tmlus) (with `mgmt-team-management`)
- bss-037: Which subdomain recovers a vendor's data on contract ending (Business Support or Contract support); also the receiving end of the context-map row 'Legal 11' (with `pt-product-development`)
- bss-038: Whether the Technical Team gets its own member-feedback capability, and whether 'team feedback' moves out of stage 1 of `mgmt:journey/hiring-procedure-maintenance` (with `tech-talent-development`)
- bss-039: Which Product Team capability disposes of product records (with `pt-product-development`, `mgmt-shared-operations`)
- bss-041: Which security subdomain or capability holds the vendor security check for engaging a recruiting partner; also the unnamed sender in the context-map row 'People Enablement 10' (with `mgmt-shared-operations`)
- bss-053: Whether the precondition on funding and phasing options changes (FA 5 names only budget and expense advice) (with `pt-finance`)
- bss-057: Context-map link: single vulnerability notice from Security operations & incident response to the Technical Team (receiving subdomain not named) (with `tech-delivery-practices-tooling`, `tech-architecture-standards`)
- bss-059: Context-map link: Records management & retention to every holder to suspend disposal (subdomains not named) (with `pt-product-development`, `mgmt-shared-operations`)
- bss-061: Context-map link: privacy referral from the Technical Team and Management Team; where each team's restricted store sits (with `pt-product-ontology`, `tech-knowledge-engineering`, `tech-talent-development`, `mgmt-human-resources`)
- bss-068: Context-map row from Procurement Advisory to the Technical record pointing to the licence clearance record (with `tech-architecture-standards`)
- bss-086: Reading that the vendor exit and renewal advice also covers a vendor already failing, not only a vendor to be bought (with `pt-finance`)
- bss-119: Whether Contract support drafts financing documents (`bss.undecided.transaction-contract-support-scope`) (with `mgmt-strategy-governance`)

### Owned by the Technical Team (21)

- tech-042: Which specialist subdomain drafts backup and recovery requirements (A&S 4), and the context-map link from it to Technical standards (with `bss-data-management-security`)
- tech-044: A&S 8: which capability holds the review after a build-or-buy outcome is withdrawn (with `bss-procurement-advisory`)
- tech-045: A&S 8: does a packaged innovation need a licence record? (with `bss-procurement-advisory`, `bss-legal`)
- tech-047: E&I 1: which Technical Team subdomain keeps the record store for a retired sandbox's records (with `bss-data-management-security`)
- tech-051: A&S 2: how a Product Team shares its records with the Technical Team (needs a context-map row) (with `pt-product-development`)
- tech-052: Hand-overs the AAE 1, 6, 9 and 11 decisions imply have no context-map row, so the related operations stay open (with `bss-data-management-security`)
- tech-054: E&I 10: which record shows that a pattern has been used in a product (the input is `from: open`) (with `pt-product-development`)
- tech-055: KE 7: how a willing Product Team is asked and agrees to host a pilot (with `pt-product-ontology`)
- tech-056: KE 5: no cross-domain contract for the 'data catalog, stewardship' row; the route for the governing-team notice and the retirement notice is not written (with `pt-product-ontology`)
- tech-059: TD 2: what follows when criteria do not match the published role and pay framework (with `mgmt-human-resources`)
- tech-060: TD 10: what a match for a member a Product Team hired directly is made from (no Technical Team assessment) (with `pt-management`)
- tech-061: TD 8: purchase route for paid training, and whether the member's own agreement to join an experiment is needed (with `bss-procurement-advisory`)
- tech-062: TD 11: what may be shared about a named graduate (with `bss-legal`)
- tech-063: TD 1: which report informs the Management Team of agreed criteria; whether `readiness-review` stays in stage 1 of `pay-change-after-advancement` (with `mgmt-human-resources`)
- tech-066: TM 3: what happens if the team still cannot agree after an escalation returns a matter (with `bss-coaching-advice`, `mgmt-strategy-governance`)
- tech-068: Risk & Compliance 5: whether the team agrees its risk report by consensus first (the rule says 'the team's own rules') (with `mgmt-risk-compliance`)
- tech-073: Stage before stage 5 of `shared-vendor-reselection` (E&I 8) (with `mgmt-shared-operations`)
- tech-074: DPT 1: which ends the 'SRE and DevOps' row has in both context maps (with `pt-product-development`)
- tech-076: DPT 7: context-map link from Reliability & observability practices to Business Support's Security operations & incident response (no coupling pattern agreed) (with `bss-data-management-security`)
- tech-079: PE 5: the reply to the origin team when `innovation-generalization` reports the outcome and credit back to Local innovation (with `pt-product-evolution`)
- tech-081: Two-sided hand-offs: the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, and the Technical service-agreements row (SO 10) with no cross-domain contract (with `mgmt-shared-operations`)

### Owned by the Durion Product Team (23)

- pt-007: Stage and node ids for the rule correction method in `pt:journey/catalog-error-correction` (stage 2 or stage 5; the node is optional coaching, `props.optional: true`) (with `tech-knowledge-engineering`)
- pt-014: Whether the personal-data flags on test and sandbox data can be set false after Data Management & Security reviews them (with `bss-data-management-security`)
- pt-022: What Governance's answer to a price request does (approves a price, or raises the limit) (with `mgmt-strategy-governance`)
- pt-023: What the prospect is told when screening blocks them (with `bss-legal`)
- pt-029: Whether delivery risk and AI-agent risk join the team's periodic risk report (L3 settles only financial and vendor risk) (with `mgmt-risk-compliance`)
- pt-038: Proposed realization of `pt:capability/team-risk-reporting` ('buy') was set by the owning agent and not reviewed by Component sourcing (with `tech-delivery-practices-tooling`)
- pt-039: How `approve-commitment-match` reconciles the member's agreement (conflict 9) with an AI-led, human-approved mode: the graph has no role id for a team member as such (with `tech-team-management`)
- pt-048: Mode and provider of `pt:capability/marketing-material-compliance-check`, so its tool design can be written (entry, specification and contract exist) (with `bss-marketing-analytics-enablement`)
- pt-050: Which Governance capability sets the corporate bonus rules (none exists in any graph) so `pt:journey/bonus-structure-and-payout` stage 1 can use it (with `mgmt-strategy-governance`)
- pt-056: Which Customer success & accounts capability tells customers of a breach, and which capability decides service credits after a breach (with `mgmt-risk-compliance`, `bss-data-management-security`)
- pt-057: Whether supply of contract evidence for a chargeback is its own capability or an operation of Customer contract register (written as an operation `hand-over-chargeback-evidence`) (with `mgmt-finance-investor-relations`)
- pt-073: Whether `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review` for an unfulfilled commitment (not `requires`) (with `bss-coaching-advice`)
- pt-074: Whether `bss:journey/person-access-lifecycle` stage 5 still uses member-departure-handling (the team sends no leaver signal) (with `bss-data-management-security`)
- pt-075: Last stage of `pt:journey/local-innovation-sharing`, which should end at the hand-over to `tech:journey/innovation-generalization-and-validation` (which stages to remove or reword), and the capability on the Technical journey's report-back stage (with `tech-experimentation-innovation`)
- pt-076: Whether the harvested ontology goes to `tech:capability/semantic-model-registration` by a `uses` stage in the retirement journey or by a typed edge (with `tech-knowledge-engineering`)
- pt-080: `pt:journey/existing-product-ontology-build`: where IP recording sits after the inventory (PO 15 names no stage) (with `bss-legal`)
- pt-082: Procurement Advisory 10: the summary of an incident's outcome as a conditional input to team-vendor-management (needs agreement from bss-data-management-security; no context-map row yet) (with `bss-data-management-security`)
- pt-083: Shared Operations 8: Procurement's spend overview adds no reporting duty to the team (guarantee 10 of product-purchasing); needs agreement from mgmt-shared-operations (with `mgmt-shared-operations`)
- pt-084: Architecture & Standards 7: licence advice as an input to purchasing, never a precondition; needs agreement from bss-legal (with `bss-legal`)
- pt-085: Whether a team may hold a separate contract with, or order under, a shared vendor's contract (with `mgmt-shared-operations`, `bss-procurement-advisory`, `tech-architecture-standards`)
- pt-099: Whether the member whose own TMLU or removal is decided counts as having a personal stake, and whether a candidate takes part in the decision (`pt.undecided.personal-stake-in-decision`) (with `mgmt-strategy-governance`)
- pt-110: Whether `pt.undecided.corporate-brand-rules-for-product-marketing` is settled by the product-brand decision (GTM 12) in Product positioning, Marketing materials production and Campaign management (with `bss-marketing-analytics-enablement`)
- pt-124: Domain map open question 7c: whether the need or the selection may be delegated to one member (with `bss-coaching-advice`)

## Rows whose kind is in doubt

Kinds were not changed except to D. These rows may need another kind; the reason is given.

- `mgmt-079` (T): the decision it cites (Management DSS "Human Resources 16": Payroll & benefits tells the team; Employment & separation records non-return) seems to answer the question, so it may be S. `pt-098` (now D of it) is marked S on the same ground.
- `pt-123` (T, domain-map open question 7b): the Product Team DSS "Management 2" says "does not fit" ends the hiring journey and the team may start again from the need, which may already be the answer. The known-gaps note in CLAUDE.md still lists it as open, so it needs a reader's judgement.
- `mgmt-019` (S, kept for `pt-122`): the Product Team domain map's open question 7a is stale on this point; the work of updating the domain map's text is not listed as a W row anywhere.
- `pt-007` (T, kept for `mgmt-012`): `mgmt-012` was marked S, but the decision it cites (DSS "Conflict 18") says "Still open: the stage and node ids", and `conflicts/OUTCOME.md` row 18 sends them to the knowledge steward; T is the right kind.
- `pt-116` (S): the cited decision settles the route for hiring decisions only; the row itself says no row is cited for other deadlocks, so part of open question 2 may still be open.
- `bss-115` (W): the work is already done; the seven checks pass on 9 December 2026, so the generated files are up to date (S).
- `tech-038` (W, 72 tool-check warnings about events no tool design consumes): the Management register treats the 321 tool-check warnings as not items; if so this row is not a work item either.
- `mgmt-082` (T) mixes two questions (the secondary mode of `workplace-user-support`; the rule that AI-autonomous capabilities allow only review after effect); the second is also `bss-082` (now D). Should be split.
- `tech-081` (T) mixes a T question (which Technical subdomain is party to the service-agreements row, SO 10) with the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing`, which is the work in `pt-016` (W).
- `pt-017` (D of `bss-014`), `bss-015` (D of `mgmt-101`), `pt-025` (D of `mgmt-101` and `mgmt-100`) and `pt-090` (D of `bss-095`) each carried a part their kept row does not state: the stage roles of `pt:journey/lead-to-signed-contract` stage 5 (W), what "value and type" of a contract mean for the limit (P), and the Product Team context-map row 'team P&L explained' (W). Check that the kept rows cover them.
- `bss-017` (T) and `pt-021` (T) both concern the context-map row for an above-limit signature request to Governance, one asking whether the row stays and the other saying it is not in the map; not merged, because `pt-021` also asks about the team's consensus. They should be answered together.
- `mgmt-073` (T) and `bss-041` (T) concern the same Business Support security subdomain that holds vendor checks (SO 6 and People Enablement 10); `mgmt-078`, `mgmt-096` and `bss-067` concern the applicant-record hand-overs. Not merged because the links differ, but they should be taken in the same round.
- `bss-072` (W) and `pt-125` (W) both concern the retirement of `pt.undecided.tmlu-acceptance-procedure` and `pt.undecided.resolution-before-removal`, one as updating the citing contracts, the other as retiring the codes; they are one piece of work in two files.
- `pt-114`, `pt-115` (S) each bundle several decisions in one row; not checked row by row.

## P, R and E items (not put to teams)

### P: policy content (not put to teams)

- Management Team: mgmt-100, mgmt-101, mgmt-102, mgmt-103, mgmt-104, mgmt-105, mgmt-106, mgmt-107, mgmt-108, mgmt-109, mgmt-110
- Business Support Team: bss-002, bss-020, bss-052, bss-104, bss-105, bss-106, bss-107
- Technical Team: tech-082, tech-083, tech-084, tech-085, tech-086, tech-087, tech-088, tech-089, tech-090, tech-091, tech-092, tech-093
- Durion Product Team: pt-011, pt-012, pt-051, pt-100, pt-103, pt-112, pt-117, pt-118, pt-119, pt-120, pt-121

### R: role questions (parked until roles are agreed)

- Management Team: mgmt-111, mgmt-112, mgmt-113, mgmt-114, mgmt-115, mgmt-116, mgmt-117, mgmt-118, mgmt-119, mgmt-120, mgmt-122, mgmt-123, mgmt-124
- Business Support Team: bss-014, bss-028, bss-036, bss-042, bss-043, bss-044, bss-045, bss-112
- Technical Team: tech-094, tech-095, tech-096, tech-097, tech-098
- Durion Product Team: pt-036, pt-044, pt-047, pt-049, pt-058, pt-060, pt-086, pt-087, pt-104, pt-105

### E: needs evidence

- Management Team: mgmt-125, mgmt-126, mgmt-127
- Business Support Team: bss-108, bss-109, bss-111
- Technical Team: none
- Durion Product Team: pt-013
