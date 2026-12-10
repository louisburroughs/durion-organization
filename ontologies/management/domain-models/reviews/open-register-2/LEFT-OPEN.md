---
id: mgmt:domain-model/review/open-register-2/left-open
status: draft
owner: Management Team (Governance)
---

# Second open register apply: what it newly leaves open

10 December 2026. This lists what the apply of the second open register ([`FINAL-SET.md`](FINAL-SET.md), The Board's answers in [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md), the 29 domain-agent notes and the five stage-2 result files in [`apply/`](apply/)) left open, was not able to carry through, or did by interpretation. **Nothing here is answered**; each line is a question or a thing to confirm, with its sources. Items that open question 13 of the Management domain map already holds (the policy, role and evidence items the apply did not answer) are not repeated unless the apply made a choice about them. Ids are register items (`mgmt2-…`, `bss2-…`, `pt2-…`, `tech2-…`; the first register's `mgmt-…`, `bss-…`, `pt-…`, `tech-…`) or graph and tool ids. "Notes" means files in `apply/`; "stage 2" means the `apply/stage2-*.md` files. Governance is treated throughout as a Management subdomain, not a team (Board answer 10).

## To confirm

Ordered by importance. Where several files raise the same point it is listed once with all its sources.

1. **Which steps of the Management Team's hiring journey assist the board's appointment of a successor CEO or CTO, and where the hand-over to the board sits** (`mgmt2-011`, Board answer 1 and its follow-up). The record does not settle which steps assist (stating the need, the budget check, defining the vacancy, screening and proposing candidates are only the examples in `BOARD-ANSWERS.md`), where the hand-over sits, whether the team gives its view by consensus, or how an appointee reaches `mgmt:capability/new-hire-intake` (no row runs from Governance to Talent acquisition). `member-resignation-intake` still says Governance takes a CEO or CTO founder's resignation to the board and does not say the board then appoints a successor. To be checked against the founding documents once they are in the RAG. Sources: `apply/mgmt-strategy-governance.md`, `apply/mgmt-human-resources.md`, `apply/mgmt-team-management.md`, `apply/stage2-management.md`, `apply/stage2-context-maps.md`. Meanwhile: the stage 1 gap of `mgmt:journey/c-level-role-change` states that a founder is not hired and the board appoints the successor (Governance); `mgmt:journey/mgmt-member-hiring` has no founder-role branch, variant or deviation (none existed); the Management context-map row "Founder-role need, vacancy and selection" was reworded and says the steps and the hand-over are to be confirmed; the row "resignation of the CEO or CTO founder role" was kept.
2. **Original TMLU custody after Board answer 10** (`mgmt2-065`, `bss-035`). (a) Whether the answer also settles Business Support's own original TMLU custody (`bss.undecided.own-original-tmlu-custody`, open question 7 of `tmlu-record-keeping`): no Business Support decision records the route, so both stay. (b) The route for originals from a Product Team or Business Support is not recorded, so `mgmt.undecided.original-tmlu-custody-transfer` stays, narrowed. (c) Who covers the governance role while its holder is the member concerned is a role question (open question 13); the new code `mgmt.not-permitted.original-tmlu-kept-by-person-concerned` and the contract wording follow the answer. Sources: `apply/bss-team-management.md`, `apply/mgmt-strategy-governance.md`, `apply/mgmt-team-management.md`, `apply/stage2-business-support.md`, `apply/stage2-management.md`. Meanwhile: Management files say the Management Team keeps the original in Governance and the person newly covering the role collects and stores it; the graph's `termination-tmlu-custody` stage 2 uses `member-tmlu-record-keeping`.
3. **New invariant `mgmt:catalog/invariant/budget-check-result-binds-the-vacancy`, steward TBD** (`pt2-024`, Board answer 5). The row named no id or steward; the slug is taken from the rule's wording and the steward is TBD like every entry. Its graph node `mgmt:invariant/budget-check-result-binds-the-vacancy` (type `Rule`) and the edge `common-operating-budget-planning` `governed_by` it were added. Contract questions 9, 10 and 12 were narrowed or settled; question 10 (how long a "fits" result stands, and recording each result with its date and agreed-budget version) stays a Proposal; question 11 was closed in part with its Proposal kept as one. Sources: `apply/stage2-management.md`, `apply/pt-finance.md`, `apply/pt-management.md`.
4. **Wording "anyone in Accounting & financial reporting"** for the widened controller-fraud label, branch condition and error text (`mgmt2-032`). The item names no exact text; the label, branch `when`, decision text, capability description and edge role are the agents' carrying of "widening", and the Management domain map line for Compliance was changed with them. The role variants on the branch stay (the Compliance officer takes the Financial controller's stages whoever is implicated). `mgmt.not-permitted.controller-fraud-investigated-in-finance` was reworded. Sources: `apply/mgmt-risk-compliance.md`, `apply/mgmt-finance-investor-relations.md`, `apply/mgmt-strategy-governance.md` (its board-reporting files use "someone in Accounting & financial reporting" ahead of it), `apply/stage2-management.md`.
5. **Whether Accounting & financial reporting holds the hold notice** (`mgmt2-034`; FINAL-SET "Still open"). Not decided. Meanwhile: `controller-fraud-outside-investigation` `requires` `bss:capability/legal-hold-handling`; the new code `mgmt.not-ready.fraud-legal-hold-not-requested` was added; open question 11 of `legal-hold-handling` records it; the stage 3 gap of `suspected-financial-fraud` was left; the restricted-repository addition (investigator works from copies, access through Identity & access management) stays a Proposal in no contract or tool design. Sources: `apply/mgmt-finance-investor-relations.md`, `apply/mgmt-risk-compliance.md`, `apply/bss-data-management-security.md`, `apply/stage2-management.md`.
6. **The route to The Board for a team that still cannot agree** (`pt2-039`, `tech2-019`). No context-map row was drawn because the decision names none and The Board is not a subdomain; whether one is drawn, or The Board is reached through the Governance row, is not stated. Also open: (a) Strategy & Governance 7 ("any member may escalate once facilitation has failed") was not carried into the Product Team's `deadlock-escalation` (the knock-on names only Strategy & Governance 6), so `pt.undecided.escalation-procedure-not-defined` stays; (b) the Technical contract requires the members' judgement that consensus failed (Technical Team Management 3), which may differ from Strategy & Governance 7 on who may escalate; (c) no operation records a referral to The Board in Business Support and the Product Team (the Technical Team added `record-board-referral` under `tech2-019`; its permission description is still to be written after `generate_tools.py`); (d) the outcome text of `mgmt:journey/escalated-deadlock-resolution` has no exact wording. Sources: `apply/stage2-context-maps.md`, `apply/stage2-product-team.md`, `apply/stage2-technical.md`, `apply/stage2-business-support.md`, `apply/pt-management.md`, `apply/bss-team-management.md`, `apply/tech-team-management.md`. Meanwhile: the row is "listed, not drawn"; the escalation contracts carry Strategy & Governance 6.
7. **Row starting subdomain for the pilot decision** (`tech2-048`). The decision names only the capabilities. The existing row to Practitioner research methods starts from Knowledge acquisition & practitioner research, not from Consensus decisions & escalation, so no row was drawn from the latter and no typed edge between `team-decision-record` and `research-method-piloting` was proposed (open question 11 of the `team-decision-record` contract). For `pt-management` and `tech-knowledge-engineering`. Sources: `apply/stage2-context-maps.md`, `apply/pt-management.md`.
8. **Edges the decisions do not name** (`pt2-005`, `pt2-051`, `mgmt2-052`, `mgmt2-010`). Not changed: `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` and `enterprise-risk`; `customer-environment-and-data-migration` `precedes` `supplier-risk-and-exit-planning` (rests on the old stage order); `outside-service-contracting` `precedes` `customer-environment-and-data-migration` (no basis once stage 4 changes; remove, or redraw to `vendor-data-recovery`). Not drawn: `tech:capability/shared-vendor-selection` `precedes` `vendor-sourcing-and-selection` (`mgmt2-052`: none exists). Sources: `apply/pt-finance.md`, `apply/pt-product-development.md`, `apply/mgmt-shared-operations.md`, `apply/stage2-product-team.md`, `apply/stage2-management.md`.
9. **The funding-request decision back** (`pt2-027`). The Proposal that `mgmt:capability/investment-case-management` gives the decision back "with Capital planning" was not confirmed by `mgmt-finance-investor-relations` and no decision says Capital planning takes part. No event id exists and no Product Team operation receives it, so the Management side is not named as the contract's side and no event is consumed. Sources: `apply/mgmt-finance-investor-relations.md`, `apply/mgmt-strategy-governance.md`, `apply/pt-finance.md`, `apply/stage2-management.md`, `apply/stage2-product-team.md`.
10. **Delivery-risk Proposal** (`pt2-036`, `mgmt2-048`). The Proposal to remove `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` and retire or rewrite `devops-to-enterprise-risk-delivery-risk` needs `mgmt-risk-compliance` and `pt-product-development` to agree; neither decided it. The new periodic input from Release planning and rollback runs beside `release-deployment`'s "Delivery risk" output. Sources: `apply/mgmt-risk-compliance.md`, `apply/pt-product-development.md`, `apply/pt-management.md`.
11. **Edge `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction` placed in the Technical graph** (`pt2-006`, `tech2-049`). It was in neither graph when checked, and the Knowledge Engineering and Product Ontology notes name different graphs for it; the two stale edges in the Technical graph were removed. The Product Team steward did not add a second copy. Sources: `apply/stage2-technical.md`, `apply/stage2-product-team.md`, `apply/pt-product-ontology.md`, `apply/tech-knowledge-engineering.md`.
12. **Removal of the stage 4 gap of `tech:journey/migration-method-development`** (`tech2-010`). Removed on the strength of Experimentation & Innovation 9 (7 December 2026); the notes made it conditional on the steward reading that decision as settling it. Roles unchanged. Sources: `apply/stage2-technical.md`, `apply/tech-experimentation-innovation.md`.
13. **Business Support People enablement: additions beyond the decision text** (`bss2-047`, `bss2-040`, `bss2-042`). Three specification scenarios were added (one each in the hiring, onboarding and feedback specifications: "A release under revision is read with a notice, not refused" in the first two and the Technical Team's aggregated feedback in the third; the gap scenario was also reworded), and an error row `bss.not-ready.materials-release-under-revision` was written into three contracts as a notice, not a refusal (the read succeeds and returns the release with its mark; retry "no"). The decision text gives the rule, not the scenarios or the row wording. `bss.undecided.training-gap-not-defined` was retired. Source: `apply/bss-people-enablement.md`, `apply/stage2-business-support.md`.
14. **Business Support codes decided on a reading** (`bss2-023`, `tech2-052`, `bss2-030`, `bss2-006`, `bss2-010`). (a) `bss.undecided.data-catalog-format` is kept, cited only by the data-catalog contract, although `tech2-052` says the Technical side no longer cites it; the owners differ and no exact change is named. (b) `bss.undecided.funding-beyond-budget-route` was retired on the clause of `bss2-023` that the advice names the separate funding request, read as covering an alternative needing more funding as well as the no-fit case; if the clause covers only the no-fit case, it comes back. (c) Rename of `bss.declined.financing-documents-not-drafted-in-contract-support` to a name covering both drafting and support: asked, not done (the meaning already says both). (d) `bss.undecided.tmlu-commitment-coaching-for-team-without-link` and `bss.undecided.consensus-facilitation-for-team-without-link` stay: still cited by `tmlu-review`, `consensus-facilitation` and the Product Team's `facilitation-and-mediation-requests`, and no item names them. Sources: `apply/stage2-business-support.md`, `apply/bss-financial-advisory.md`, `apply/bss-legal.md`, `apply/bss-coaching-advice.md`, `apply/tech-knowledge-engineering.md`.
15. **Codes kept because still cited** (checked by search, 10 December 2026). (a) `mgmt.undecided.emergency-closure`: the earlier citations by the Technical and Product Team `emergency-referral-and-response` tool designs are gone, and the contracts there now name the decided closure (guarantee 9, operation `record-emergency-closure`); the `errors.md` row is not marked retired, the Technical capability entry and the competency questions of four teams still mention it (`mgmt2-046`, `pt2-011`). (b) `mgmt.undecided.management-tmlu-not-ratified`: still cited by Management's `member-tmlu-agreement`, `member-departure-handover`, `new-member-onboarding`, `responsibility-allocation`, `commitment-matching`, `responsibility-coverage-review`, `member-tmlu-record-keeping` and `tmlu-procedure-stewardship` (contracts, most tool designs) and Business Support's `errors.md`. (c) `tech.undecided.standards-consultation-before-submission`: still raised by four capabilities (`ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal`, `standards-publication-and-guidance`, `product-ontology-guideline-drafting`); whether Product Ontology 18 or Shared Operations 2 replaces it for them is for `tech-knowledge-engineering` and Technical Team steward. (d) `pt.not-ready.proposed-ontology-not-approved`: still used by `proposed-ontology-drafting` (contract and tool design) and the Scope-change cross-domain contract (`pt2-009`). (e) `pt.undecided.ci-rejection-of-stale-documentation`: still cited by the Technical entry `documentation-and-permissions-checks` (open question 2); `pt-product-ontology` did not agree to retire it (`pt2-008`). (f) `tech.undecided.tmlu-negotiation-not-concluded` keeps its id and `undecided` prefix with reworded meaning; the decision names no replacement (`tech2-017`). (g) `tech.declined.too-few-members-to-select` is defined, used by no contract and not retired by any decision; it means the same as the new `tech.not-ready.too-few-members-to-decide`; retire it or keep it is for the Technical Team, not the steward alone (`tech2-034`). Also still defined and cited, not retired: `tech.undecided.ontology-preservation-measure-not-defined`, `pt.undecided.escalation-procedure-not-defined`, `bss.undecided.promised-service-levels-to-customer-support-not-agreed`. Sources: `apply/stage2-management.md`, `apply/stage2-product-team.md`, `apply/stage2-technical.md`, `apply/stage2-business-support.md`, `apply/tech-team-management.md`, `apply/tech-architecture-standards.md`, `apply/pt-product-ontology.md`.
16. **Settled codes not enumerated** (`mgmt2-019`, `tech2-008`). The register gives no list of the 36 Management or the 39 Technical codes the decisions settle; only the codes that notes rows name were retired (ten in the Technical Team). A full retirement needs a statement of which codes are "settled". Sources: `apply/stage2-management.md`, `apply/stage2-technical.md`, `apply/tech-architecture-standards.md`.
17. **Operations, events, codes and names chosen where the row named none.** Management: the consuming event added to `propose-framework-revision` (`tech2-056`); the new operation `hand-over-member-tmlu-original` and the four new `record-…` operations (`mgmt2-051`, `mgmt2-054`, `mgmt2-065`). Business Support: three operations (the start-up offer, the team's request to hold review dates, the facilitator's help), checked against Coaching & Advice 1 to 13 (`bss2-002`); the question whether a named act outside Business Support's tools (Coaching & Advice 2) needs one. Technical: the proposed code `tech.not-ready.alignment-fields-not-exposed` and the retirement of `tech.undecided.registry-knowledge-format-not-defined` (`tech2-052`); four new codes written as Proposals in the Experimentation notes (`tech2-034`); the code class `not-permitted` for a third Management code that could read `declined` (`mgmt2-066`, for `ontology-consistency-reviewer`); the pilot-participation code keeps its `undecided` id (`tech2-049`). Sources: `apply/stage2-management.md`, `apply/bss-coaching-advice.md`, `apply/tech-knowledge-engineering.md`, `apply/tech-experimentation-innovation.md`, `apply/mgmt-team-management.md`.
18. **Texts and stage names the answer left to the apply.** `risk-appetite-setting` `relates_to` Enterprise risk carries both the `role` text and the `note` (`mgmt2-009`; the answer left the note to the apply); stage 5 of `mgmt-own-deadlock` renamed (`mgmt2-012`, optional work row, the name is the agent's, basis Conflict 8); `termination` stage 6 renamed "Offboarding: removal of access, then recovery of devices" (`mgmt2-014`); `hands_to` of `mgmt-code-of-conduct-in-team` worded as in the answer without the leading label (`mgmt2-013`; what a "mixed complaint" is, and whether it reaches the board directly, stay unrecorded). Sources: `apply/stage2-management.md`, `apply/mgmt-risk-compliance.md`, `apply/mgmt-strategy-governance.md`, `apply/mgmt-team-management.md`, `apply/mgmt-human-resources.md`.
19. **Follow-through of Board answers 8 and 9** (`tech2-017`, `tech2-012`). Technical Team Management 8 is marked superseded in the Technical catalog files, but its Decisions row (line 138) is unchanged. `profit-share-allocation` still raises `mgmt.undecided.personal-stake-in-decision` when every member has a stake, because the one shape (declare and stand aside) does not say what happens then. Whether a member's disagreement with a review's result counts as a dispute is open (`tmlu-review` open question 6). Sources: `apply/tech-team-management.md`.
20. **Fraud findings: readers and routes** (`mgmt2-031`, `mgmt2-033`). Whether Governance is also told when someone other than the Financial controller is investigated is not stated (files keep the decision's words). No context-map row was drawn for the loss amount and control failures from Compliance to Accounting & financial reporting, for Disputes & claims and Enterprise risk as readers of the outside investigator's findings, or for findings of the main-branch investigation reaching Employment & separation; the existing Compliance to Accounting row carries the fraud-prevention strategy. Sources: `apply/mgmt-risk-compliance.md`, `apply/mgmt-finance-investor-relations.md`, `apply/mgmt-human-resources.md`, `apply/stage2-context-maps.md`.
21. **Operations the Management shared-operations agent did not add** (`mgmt2-051`). Each needs a choice: (a) the Technical Team's report that it cannot be ready for a mandatory change has no row; (b) who may ask for and who authorises break-glass access; (c) exiting or escalating with a corporate vendor; (d) handing contract facts to Disputes & claims; (e) recovering a leaver's device, and a device not returned; (f) first service agreements and renewals. Also: whether the secondary-mode confirmation in `record-leaver-account-closure` is an approval before effect is not recorded, so none is designed; `workplace-asset-register` still cites the old stage 5 of `voluntary-separation`. Source: `apply/mgmt-shared-operations.md`.
22. **Standards exceptions** (`mgmt2-054`, `mgmt2-053`). `enterprise-risk-register.yaml` has no operation for the risk of a standards exception because no decision names one; renewal of an exception needing the Technical Team's advice again is unrecorded; no row from Standards to Enterprise risk exists for the outcome at lapse. The three Standards proposals were added to Management open question 9 as proposals; none decided. If Standards approves them, the wording "a Technical Team proposal, not an approved standard" in `CLAUDE.md`, `ontologies/_schemas/README.md` and the tool-design headers changes (main session). Sources: `apply/mgmt-risk-compliance.md`, `apply/mgmt-shared-operations.md`, `apply/stage2-management.md`, `apply/tech-architecture-standards.md`.
23. **Events with no other side.** `bss:event/data-catalog-maintenance/data-asset-retired` has no emitter (which operation carries it is Business Support's to name, `tech2-051`); the new Business Support and Management cross-domain contracts for feedback (`bss2-042`), advancement criteria (`tech2-056`) and service agreements (`tech2-006`, `bss2-056`) have rows still proposed or receiving sides naming no consumed event; `bss2-056` writes no contract for the Technical "service catalog" row (`propose-catalog-change` stays open); `tech2-037` counts nine Technical `emits` events that need a `consumes` on Product Team tool designs, two of them with a counterpart left open. Sources: `apply/stage2-business-support.md`, `apply/stage2-product-team.md`, `apply/stage2-technical.md`, `apply/tech-ai-agent-engineering.md`, `apply/tech-talent-development.md`, `apply/bss-service-management.md`.
24. **Shared files outside every steward's scope.** The "Branches" first bullet of `ontologies/_schemas/README.md` (two wording changes, `tech2-064`, `tech2-066`) was not applied; exact wording is in the Technical notes. Decisions rows that say "knock-on effects not yet carried through" (`bss2-003`, `tech2-013`, `pt2-010`; and `bss-113`, `tech-037`, `pt-129`, `mgmt-054` before them) were not edited; the bullet at line 18 of Management's `decisions-steward-survey.md` was reworded (`mgmt2-021`). Sources: `apply/stage2-technical.md`, `apply/stage2-product-team.md`, `apply/stage2-business-support.md`, `apply/stage2-management.md`.
25. **Management open question 14: whether `props.branches` may be used beyond `mgmt:journey/suspected-financial-fraud`**, and whether `validate_graphs.py` counts a branch shown through stage `variants` alone. Left open by Board answer 1 (which settled only that there is no founder-role branch); the method stays a Technical Team proposal (`mgmt2-098`). Sources: Management `domain-map.md` open question 14, `BOARD-ANSWERS.md`, `apply/stage2-management.md`.

## Not applied: no exact change named

One row each: item, what, why, file. Rows another team's steward owns are listed under that steward.

Management steward (`apply/stage2-management.md`; 16 not applied):

- `mgmt2-010`: `pt:capability/price-setting` `precedes` `above-limit-price-decision`; a Product Team graph edge.
- `pt2-005`: remove `team-vendor-exit` `uses` `supplier-risk-and-exit-planning`; a Product Team graph row.
- `tech2-047`: remove `product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards`; a Technical graph edge.
- `bss2-051` (W): node for a Business Support cross-domain contract; Business Support graph.
- `mgmt2-058`: stage 1 of `delegated-limit-setting` reads the exceptions from `above-limit-price-decision`; no edge named; the reading stays a Proposal.
- `mgmt2-046`: retire `mgmt.undecided.emergency-closure`; see To confirm 15.
- `pt2-039`: widen `pt.declined.escalation-outcome-not-the-teams-decision`; a Product Team code.
- Domain maps of Business Support and the Product Team (`pt2-039`, `pt2-036`) and the Technical Decisions row wording (`tech2-013`): other teams' files.
- `pt2-026`: operation that receives a team's order under the shared contract in `shared-vendor-contract-ownership.yaml`; no operation id, verb, caller or output named.
- `pt2-027`: `investment-case-management.yaml` consumes the extra-funding events; depends on an unconfirmed Proposal and the events have no id.
- `mgmt2-019`, `mgmt2-020`, `mgmt2-068`, `mgmt2-069`, `mgmt2-096`: the 36 settled codes, annotating older notes and competency questions, the TODO permission descriptions and labels (several hundred), the unconsumed events (a consumer or "none meant" is a choice), and the Positivity IP evidence item.

Business Support steward (`apply/stage2-business-support.md`; 33 not applied):

- `bss2-001`: older review notes citing old stage numbers; generated `journey-map.md`.
- `bss2-006`, `bss2-010`: the two coaching codes in To confirm 14(d).
- `bss2-003`: last Decisions row. `pt2-001`, `pt2-019`, `bss2-021`, `bss2-042`, `pt2-039`: Product Team graph and context-map rows (cartographer; the Board row is "listed, not drawn").
- `tech2-052`, `tech2-051`: stop citing `data-catalog-format`; emit and consume the two data-catalog events.
- `bss2-027`: retention period for a within-limit signing record; no period stated anywhere (policy content).
- `bss2-030`: rename (see To confirm 14).
- `bss2-035`: bring `compliant-path-design` into line once the team-level row is drawn; retiring `bss.undecided.compliant-path-handover-message` is for `bss-legal`.
- `bss2-044`, `bss2-065`: Component sourcing proposals for two People enablement tool designs and for `delegated-contract-signing`.
- `bss2-051`: cite the new contract in `pt-finance`'s `team-vendor-management`.
- `bss2-064`: retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed`; a Product Team code.
- `bss2-005`: the other nine retest lines; `disagreement-mediation` still cites `pt.undecided.resolution-before-removal` (retirement is the Product Team steward's, `pt2-008`).
- `bss2-058`: Team Management 18 to 20 to other domains' files; no exact change named.
- `bss2-061`: 40 permission descriptions and 44 access-capability labels still TODO.
- `mgmt2-065`: Management graph, and the Business Support custody question (To confirm 2).

Product Team steward (`apply/stage2-product-team.md`; 34 not applied):

- `pt2-001`, `pt2-025`, `tech2-049`, `tech2-044`, `tech2-037` (four consumes rows; two name a counterpart the notes leave open), `pt2-026`, `pt2-024`: other teams' graph edges and files.
- `pt2-019`, `pt2-027`, `bss2-021`, `pt2-018`, `pt2-026`: context-map rows (cartographer).
- `pt2-061`: realization proposals for the new tool designs (Component sourcing); `realization` stays `not_decided`.
- `pt2-005`: the two `team-vendor-exit-planning` edges (To confirm 8).
- `pt2-008`: retire `pt.undecided.ci-rejection-of-stale-documentation` (To confirm 15).
- `pt2-009`: retire `pt.not-ready.proposed-ontology-not-approved`; asks `pt-product-evolution` to stop citing it with no exact wording.
- `pt2-010`: Decisions rows. `pt2-013`: competency question retest (question-by-question; flags only). `pt2-035`: regenerate maps and indexes.
- `pt2-039`: Strategy & Governance 7 into `deadlock-escalation`; `pt.undecided.escalation-procedure-not-defined` (To confirm 6).
- `pt2-011`: closure row and retirement of `mgmt.undecided.emergency-closure`.
- `pt2-051`: the `outside-service-contracting` edge (To confirm 8).
- `mgmt2-048`: nothing to change in Product Team files.
- Permissions for `request-order-under-shared-contract` and the three other missing ones (cleared since by `generate_tools.py`).

Technical steward (`apply/stage2-technical.md`; 25 not applied):

- `tech2-002`: add the FINAL-SET source to two codes (optional).
- `tech2-027`: Component sourcing proposal for `ambiguity-criteria-writing.yaml` (still "build, unconfirmed").
- `tech2-037`: four `consumes` rows on Product Team tool designs.
- `tech2-013`, `tech2-012`: Decisions-row wording; Technical Team Management 8 pointer.
- `tech2-028`, `tech2-030`, `tech2-034`, `tech2-047`, `mgmt2-052`: nothing to close in the Technical domain map (no open-question text).
- `pt2-018`, `tech2-044` (Product Team `innovation-sharing`), `tech2-006`, `tech2-056`, `bss2-042`, `bss2-040`, `tech2-063`, `tech2-051`, `tech2-052`, `pt2-039`: other teams' graph, file or code rows.
- `tech2-034`: whether Product Ontology 18 replaces `standards-consultation-before-submission` in `product-ontology-guideline-drafting`.
- `tech2-034` (second row): check `tech.declined.too-few-members-to-select`.
- `tech2-064`, `tech2-066`: `_schemas/README.md` Branches wording.
- `tech2-018`, `tech2-019`: Management slot files; description of `record-board-referral` after the generator run.
- `tech2-008`: the 39 settled codes.

Cartographer (`apply/stage2-context-maps.md`):

- `bss2-004`: park the event-forwarding remainder (`tech-076`) in the Business Support map's open questions; not done.
- `mgmt2-018`: domain-coupling tables and diagrams for the 9 December 2026 pairs; not done.
- `tech2-028`: which Technical subdomain the "design methods & systems" release leaves from; nothing decided.
- `pt2-039`, `tech2-019`: the Board referral; no row (To confirm 6). `tech2-048`: To confirm 7.
- `mgmt2-031`: rows for Disputes & claims and Enterprise risk as readers of the investigator's findings; no notes row asks for them.

## Open points from the domain agents

Items that several agents raise are merged and name all of them. Policy, role and evidence items already held as Management open question 13 are named only by id.

### Management Team

`mgmt-finance-investor-relations`
- `mgmt2-004`, `mgmt2-005`: what bounds repeated declines of a calculated allocation, and who confirms (role).
- `pt2-030`: no cross-domain contract and no event for the widened row (Product Team exposes the prices; Management sends the acceptance); `pt2-021` stays parked (P).
- `mgmt2-070`: only Management's own competency questions were retested.

`mgmt-human-resources`
- `mgmt2-033`: how findings of the main-branch investigation reach Employment & separation has no row.

`mgmt-risk-compliance`
- `mgmt2-042`: who reviews the binding decisions (role); `mgmt:role/continuity-and-emergency-coordinator` stands in as caller only; what a closure must record stays open.

`mgmt-shared-operations`
- `mgmt2-054`: maximum length of an exception and review interval (P).
- `mgmt2-051`: the four new operations needed `generate_tools.py`, since run.
- `pt2-005`: roles on stage 5 of `team-vendor-exit` (R).

`mgmt-strategy-governance`
- `mgmt2-043`: form of the shared-emergency notice, and which role sends it (role).
- `mgmt2-059`: part (c) of the conflict-of-interest rule stays a Proposal in `conflict-of-interest-rule-setting` (P).

`mgmt-team-management`
- `mgmt2-064`: conditional on ratification of Management members' TMLUs (open question 2); which facts serve a disposal list and which a commitment match is not split.
- `mgmt2-065`: no event or cross-domain contract for the hand-over of the original inside one team.

### Business Support Team

`bss-coaching-advice`
- `bss2-010`: the 49 first-register `bss-071` rows are not listed in one file; belong to their owners.
- `bss2-008`: `tmlu-commitment-negotiation-support` open question 1 still says no row names TMLU facilitation for requests, though the map now has one; not in the register.
- `bss2-061`: 40 TODO permissions and 22 access capabilities belong to the other Business Support agents.

`bss-data-management-security`
- `pt2-019`, `pt2-020`: who tells individuals under a business customer's contract waits on the law (E).

`bss-financial-advisory`
- `bss2-019`: approver of `issue-profit-participation` (R); `bss2-022`: funding for products not yet profitable (P); `bss2-021`: the Product Team row (line 272) keeps its wording until the cartographer rewords it.

`bss-legal`
- `bss2-028`: the new cross-domain contract covers customer contracts only; no contract carries a team's own vendor contract signature to Purchasing & outside services; `customer-contract-register` was not checked for a matching input row.
- `bss2-025`, `bss2-032`, `bss2-073` (R), `bss2-031` (E), `bss2-067` (P).

`bss-marketing-analytics-enablement`
- None.

`bss-people-enablement`
- `bss2-042`: the cross-domain contract belongs in the Technical catalog and is not written; the message name is not fixed; no event added meanwhile.
- `bss2-044`: both new tool designs stay `realization: not_decided`.
- `bss2-041`, `bss2-046` (P).

`bss-procurement-advisory`
- `bss2-051`: whether vendor selection guidance, vendor performance review guidance and renewal and exit advice move to "Vendor management advice" is not decided; "supplier-risk guidance" is not a glossary term; needs `pt-finance`.
- `bss2-053`: gap (1) of `bss-vendor-exit-02` closes only once `pt2-005` and `pt2-051` are applied; gap (4) stands.
- `bss2-052`: how long before a notice date the warning goes (P).

`bss-service-management`
- `bss2-056`: which Technical subdomain drafts a Technical service's levels (`service-level-definition` open questions) is not settled by the decision; `mgmt-076` may answer it.
- `bss2-046`, `bss2-071`, `bss2-072` (P and R).

`bss-team-management`
- `pt2-039`: no operation records the referral to The Board; the Business Support map now has a row for the referral of a possible emergency that the escalation contract's open question 2 still says is missing.
- `bss2-005`: the 18 questions said to cite Team Management 7 or 14 cannot be found by search.
- `bss2-001`: the new stage and renumbering are `bss-coaching-advice`'s to list.

### Durion Product Team

`pt-customer-experience`
- `pt2-019`, `pt2-020`: law on telling customers of a breach (E); no event for "notice delivered".
- `pt2-021`, `pt2-045`: readiness criteria (P), accessibility law (E).

`pt-finance`
- `pt2-024`: Q10 Proposal; `pt2-027`, `pt2-005`, `pt2-026`: see To confirm 3, 8, 9.
- `pt2-062`, `pt2-063`: TODO descriptions and unconsumed events named to "pt-* domain agents", not taken by any.
- `pt2-064`, `pt2-069`, `pt2-071` (P and R).

`pt-go-to-market`
- `pt2-030`: part 2 (P) and part 3 (Proposal); `pt2-028`: no contract or event for the price-request row; `pt2-034`: role supplying chargeback evidence (R); `bss2-026`, `bss2-027` (R, P).

`pt-management`
- `pt2-013`: competency question flags only (lines 401, 556, 587, 618, 628, 765, 766, 956, 1116 of `competency-questions.md`).
- `mgmt2-059`: part (c) stays a Proposal.

`pt-product-development`
- `pt2-017`, `pt2-036`: contents and frequency of the periodic delivery-risk input (`mgmt-103`, P); `pt2-032`: where reliability targets are recorded; `pt2-047`, `pt2-048`, `pt2-049`: log retention (P) and disposal law (E); `pt2-050`: what an imposed-change assessment holds; `pt2-041`, `pt2-043`: approving roles (R); `tech2-032`: who runs the compatibility check (R).

`pt-product-evolution`
- `tech2-044`: which Local innovation operation gives the origin team's answer; `pt2-053`, `pt2-056` (R, P).

`pt-product-ontology`
- `tech2-049`: records on a practitioner's withdrawal and incentives (P); a shortfall outside a pilot; `bss2-014` (R, P); `pt2-060`: personal-data flag review by Data Management & Security not done.

### Technical Team

`tech-ai-agent-engineering`
- `tech2-024`: the files are this domain's though named first to `tech-knowledge-engineering`; whether the specification lacks a scenario is unchecked; `tech2-078`: missed-ambiguity test (P).

`tech-architecture-standards`
- `tech2-028`: the released design system leaves from Component maintenance and release while the "design methods & systems" row runs from Design systems & UX practices; no decision says whether the row's Technical end changes.
- `tech2-020`, `tech2-030`: no event for either withdrawal; `tech.declined.continuity-plan-not-set-here` stays defined and no operation of this domain raises it now.
- `tech2-038`: retested only the questions citing this domain's codes; `tech2-039` not done.

`tech-delivery-practices-tooling`
- `tech2-021`: the warning from `mandatory-change-tooling/issue-fault-warning` crosses on a row whose label names the tooling; needs `mgmt-shared-operations`; neither new command has a scenario.
- `tech2-030`: how the corporate continuity plan reaches the drafting (`tech.undecided.backup-requirements-input-route` stays); `tech2-032`: the cross-domain contract's Exposed table lists only the dependency watch tooling; `tech2-003` (R).

`tech-experimentation-innovation`
- `tech2-041`: no row carries the ontology check result into Technology portability & migration methods; `tech2-044`: three new operations, no event; `tech2-045` (R).

`tech-knowledge-engineering`
- `tech2-049`: withdrawal records and incentives (P); `tech2-022`: permission needs the generator (since run).

`tech-talent-development`
- `bss2-042`: how small a group before aggregated feedback could identify one member is not stated; `tech2-055`: edge in contracts only; `tech2-034`: `practical-experimentation.md` still carries the placeholder.
- `tech2-053`, `tech2-057`, `tech2-058`, `tech2-067`, `tech2-068`, `tech2-074`, `tech2-075`, `tech2-076` (E, P, R).

`tech-team-management`
- `tech2-019`, `tech2-017`, `tech2-012`, `pt2-039`: see To confirm 6, 15 and 19; `tech2-067`, `tech2-068`, `tech2-083` (P and R).

## Housekeeping

- Competency questions flagged for retest, not retested: Management `mgmt-hiring-07`, `mgmt-employment-06`, `mgmt-rolepay-01`, `mgmt-benefits-01`, `mgmt-controltest-cert-01`, `mgmt-obligation-01`, `mgmt-insclaim-02`, `mgmt-newmembertmlu-02`, `mgmt-emergency-01`; Product Team lines 401, 556, 587, 618, 628, 765, 766, 956 and 1116 (`pt2-013`); Business Support and Technical questions are their owners' (`bss2-005`, `tech2-038`).
- Stale older review notes and text citing old stage numbers or retired codes, left as history: `mgmt2-020`, `bss2-001`, `pt2-013`, `tech2-039`; the Technical `decisions-steward-survey.md` line 138.
- TODO permission descriptions and access-capability labels: 296 generated descriptions still TODO (`mgmt2-068`, `bss2-061`, `pt2-062`, `pt2-063`); 231 events no tool design consumes (`mgmt2-069`, `tech2-037`, `tech-038`). The generators named in the stage-2 files as "left for the main session" have been run since; the 16 Management, 14 Business Support, 8 Product Team and 24 Technical lines of "run `generate_tools.py`" and the stale indexes and maps are cleared, and all seven checks pass.
- Component sourcing proposals not made for the new or changed tool designs (`pt2-061`, `bss2-044`, `bss2-065`, `tech2-027`); the realization of new designs stays `not_decided` or the writing agent's.
- Personal-data flags of new operations not reviewed by Data Management & Security (`pt2-060`).
- Open register apply notes' and stage-2 files' own check results (before the generators ran) are not repeated here.

## Counts

Stage 2 results, per steward (rows of each notes table; a change two notes name is one row):

| Steward | Applied | Already done | Not applied | Rows |
| --- | --- | --- | --- | --- |
| Management | 49 | 16 | 16 | 81 |
| Business Support | 67 | 6 | 33 | 106 |
| Product Team | 54 | 9 | 34 | 97 (plus one extra fix: a `governed_by` edge for `customer-breach-notice-delivery`) |
| Technical | 60 | 27 | 25 | 112 (`n/a` rows not counted) |
| Cartographer (context maps) | links: Management 110 to 113, other teams 154 to 156; Business Support other teams 151 to 152; Technical Business Support table 25 to 26 rows; Product Team 87 to 88 links, other teams 137 to 138 | | 7 rows listed above | no row total stated |

Repository totals after the apply (measured 10 December 2026): 703 candidate capabilities; 691 tool designs; 4,911 error codes; 2,066 typed capability edges; 2,880 operations (2,105 marked open) with 2,880 permissions (1,093 touch personal data) in 1,680 access capabilities; `validate_tools.py` gives 537 warnings (231 events no tool design consumes; 296 generated descriptions still TODO). All seven checks pass.

| Section | Rows |
| --- | --- |
| To confirm | 25 |
| Not applied: no exact change named | 5 groups (Management 16, Business Support 33, Product Team 34, Technical 25 rows; Cartographer 7) |
| Open points from the domain agents | by team: Management, Business Support, Durion Product Team, Technical (29 notes files; one with none) |
| Housekeeping | 6 |
