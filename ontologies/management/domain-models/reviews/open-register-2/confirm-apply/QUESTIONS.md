---
id: mgmt:review/open-register-2-confirm-questions
status: draft
owner: Durion Product Team
---

# Questions left for The Board by the carry-through of the 25 confirmations (10 December 2026)

A register, not an answer file: nothing here is answered or decided. Compiled by listing, sorting and collating from the sources named in each item (all under `ontologies/management/domain-models/reviews/open-register-2/confirm-apply/` unless a path says otherwise): the five step 3 notes (`stage3-management.md`, `stage3-business-support.md`, `stage3-technical.md`, `stage3-product-team.md`, `stage3-context-maps.md`), the agents' notes (for the point 8 and point 21 Proposals and the point 15 codes) and `../CONFIRMATIONS.md`. Options are given as the sources give them; recommendations are those named in the sources, with the recommender. Kinds follow the settle-open-items skill: S settled, W work already fixed by a decision, T design choice a team can settle, P policy content, R role question, E evidence, B a confirmation only The Board can give (a steward's interpretation, a Proposal awaiting confirmation, a change to a checker), D duplicate of another item.

Where an item says 'the steward', the steward is the team's `knowledge-steward` of the step 3 notes. Team means the team of the first-named owning agent: Mgmt (Management), BS (Business Support), Tech (Technical), PT (Product Team). Source abbreviations in the lists below are the file names as written. Items the sources do not enumerate individually (for example the doubtful codes kept open by each team's agents) are listed as one item and not expanded.

Not covered, because the sources do not carry a question: the 29 agent notes were read only for the Proposals on points 8 and 21 and for point 15; their other open points are in the stewards' lists above only where the steward gathered them.


## Items

### Q-001 [T, Mgmt]

- **Question:** Point 15(b): `mgmt.undecided.management-tmlu-not-ratified` is still cited (contract tables and errors lists of commitment-matching, member-departure-handover, member-tmlu-agreement, member-tmlu-record-keeping, new-member-onboarding, responsibility-allocation, responsibility-coverage-review; prose in member-tmlu-agreement). No decision names a replacement, so nothing was removed. Management open question 2 is resolved (Management Team members have TMLUs, Coaching & Advice 13), yet precondition 1 of member-tmlu-agreement and member-tmlu-record-keeping still reads 'Not true today'. What replaces it?
- **Options:** (a) remove its rows with no replacement and restate those preconditions as met; (b) replace with a code still to be named; (c) keep
- **Recommendation:** (a), by mgmt-team-management
- **Owning agent(s):** mgmt-team-management; bss-coaching-advice (follows the answer: Related note of `tmlu-commitment-coaching-for-team-without-link`)
- **Source:** stage3-management.md Q5; stage3-business-support.md (Applied 1, note); mgmt-team-management.md line 110; bss-coaching-advice.md line 42

### Q-002 [S, Mgmt]

- **Question:** Point 15(a): `mgmt.undecided.emergency-closure` retired with no replacement; the closure is `record-emergency-closure` (contract guarantee 9). Settled by Risk & Compliance 1 and the register decisions mgmt2-046 and pt2-011 (FINAL-SET).
- **Options:** none stated
- **Recommendation:** n/a (settled)
- **Owning agent(s):** mgmt-risk-compliance
- **Source:** mgmt-risk-compliance.md line 80; stage3-management.md (Applied 1)

### Q-003 [T, BS]

- **Question:** A Business Support competency question (competency-questions.md near line 2746, a security incident escalation question) still mentions the retired `mgmt.undecided.emergency-closure`: replace the mention with the decided closure (guarantee 9, `record-emergency-closure`) or leave as history?
- **Options:** replace with the decided closure; leave as history
- **Recommendation:** none given
- **Owning agent(s):** bss-data-management-security
- **Source:** stage3-business-support.md Q20; stage3-management.md Q20; bss-data-management-security.md line 120

### Q-004 [T, Tech]

- **Question:** Point 15(c): `tech.undecided.standards-consultation-before-submission` is cited by ai-agent-standards-proposal, backup-and-recovery-requirements-proposal and standards-publication-and-guidance (contract tables, tool designs). Only tech2-034 names a replacement (`tech.not-ready.binding-teams-not-heard`), and only for standards-proposal-drafting, where it is already used. What happens in the other three? (tech-knowledge-engineering already removed it from product-ontology-guideline-drafting; if a code is wanted there too, that row returns with `tech.not-ready.binding-teams-not-heard`.)
- **Options:** (a) remove with no replacement in the first two (Technical standards hears the teams and raises binding-teams-not-heard before submitting); (b) the same in standards-publication-and-guidance (a proposal shown is already marked advice); (c) replace with `tech.not-ready.binding-teams-not-heard` in all three
- **Recommendation:** (a) and (b), by tech-architecture-standards
- **Owning agent(s):** tech-architecture-standards; tech-knowledge-engineering
- **Source:** stage3-technical.md Q1; tech-architecture-standards.md line 119; tech-knowledge-engineering.md lines 17, 91

### Q-005 [T, Tech]

- **Question:** Point 15(f): `tech.undecided.tmlu-negotiation-not-concluded` (cited by contract tmlu-negotiation and operation `record-negotiation-concluded`): no decision names a replacement (tech2-017 keeps the id). What covers a negotiation that ends without agreement?
- **Options:** (a) reuse existing `tech.not-ready.tmlu-not-agreed-by-team` (same outcome, adds no code); (b) a new code, for example `tech.not-ready.tmlu-negotiation-not-agreed`
- **Recommendation:** (a), a Proposal by tech-team-management
- **Owning agent(s):** tech-team-management
- **Source:** stage3-technical.md Q2; tech-team-management.md line 97

### Q-006 [T, PT]

- **Question:** Point 15(e): `pt.undecided.ci-rejection-of-stale-documentation` is retired with no replacement in the Product Team; it is still cited in open question 2 of Technical `documentation-and-permissions-checks.md` (and the tool design's open questions). Confirm that no replacement is wanted, or name one; and retire `tech.undecided.documentation-check-rejection-effect-not-defined` with it?
- **Options:** retire with no replacement (stale documentation is a finding in the pre-release report; where an approved standard or an adopted check makes it blocking, `pt.declined.blocking-check-failed` applies); or name a replacement
- **Recommendation:** retire with no replacement, by pt-product-ontology, supported by tech-delivery-practices-tooling (Technical then rewords open question 2)
- **Owning agent(s):** pt-product-ontology; tech-delivery-practices-tooling
- **Source:** stage3-product-team.md Q2; stage3-technical.md Q3; pt-product-ontology.md lines 116, 127; tech-delivery-practices-tooling.md lines 55, 89

### Q-007 [T, PT]

- **Question:** Point 15(d): `pt.not-ready.proposed-ontology-not-approved` is cited by proposed-ontology-drafting (contract, tool design) and the Scope-change cross-domain contract; no replacement named (pt2-009 asked only that citations stop). The code is `pt.not-ready...`, not `undecided`, and guards a live condition (guarantee 2).
- **Options:** A keep the code and take it off the point 15 list; B replace with existing `pt.declined.ontology-outline-not-approved` (leaves 'not yet approved' with no code); C remove the rows and leave guarantee 2 without a code
- **Recommendation:** A, by pt-product-evolution
- **Owning agent(s):** pt-product-evolution
- **Source:** stage3-product-team.md Q1; pt-product-evolution.md line 77

### Q-008 [B, Mgmt]

- **Question:** Which wording goes into the 'Branches' bullet of `ontologies/_schemas/README.md` (points 24 and 25)? Not applied: tech2-064 and tech2-066 name 'the Technical Team's wording', but no agent notes file carries it.
- **Options:** A the Technical steward supplies the wording from tech2-064 / tech2-066; B write 'any journey may use `props.branches` where a recorded decision names the branch; the method stays a Technical Team proposal until Standards approves it' (Confirmation 25's words)
- **Recommendation:** B, by the Management steward (own proposal, not an agent's)
- **Owning agent(s):** Management steward; Technical steward (supplies the text under A)
- **Source:** stage3-management.md Q1 and Applied/Domain map; stage3-technical.md (Applied, point 24: the bullet 'is the Management steward's')

### Q-009 [D, Tech] duplicate of Q-008

Technical steward's note that the 'Branches' bullet is the Management steward's.

### Q-010 [B, Mgmt]

- **Question:** `validate_tools.py` fails: `mgmt:operation/capital-allocation/give-funding-request-part` (written by mgmt-finance-investor-relations) and `mgmt:operation/investment-case-management/decide-funding-request` (mgmt-strategy-governance) use verbs outside the allowed command verbs (approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw). Both are draft names (Confirmation 17). The names are cited in two contracts, two tool designs, the permission ids and the Product Team contract `team-budget-pl-to-product-portfolio-management-funding-requests.md`. Rename them, or widen the verb list in the checker?
- **Options:** A rename (for example to a `record-` verb) in all citing files by the two owning agents; B add the verbs to `validate_tools.py` (a Technical Team proposal)
- **Recommendation:** none given (the Management steward notes A keeps the standard)
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-strategy-governance (rename); Technical Team (checker)
- **Source:** stage3-management.md Q2 and 'Checks still to do'

### Q-011 [B, Mgmt]

- **Question:** Management open question 14, second part: does `validate_graphs.py` count a branch shown through stage `variants` alone? Not put to The Board; left unanswered (Confirmation 25 closed only the first part).
- **Options:** none stated
- **Recommendation:** none given
- **Owning agent(s):** Management steward; Technical Team (checker)
- **Source:** stage3-management.md Applied (Domain map and shared files)

### Q-012 [B, Mgmt]

- **Question:** Retire three codes that `mgmt-strategy-governance` moved from doubtful to retire, read from Team Management 9 and 10 and Strategy & Governance 1: `conflict-of-interest-in-escalated-resolution`, `venture-decision-authority`, `disclosure-policy-decision-authority`. Not retired.
- **Options:** retire; keep open
- **Recommendation:** retire, by mgmt-strategy-governance ('for The Board to confirm')
- **Owning agent(s):** mgmt-strategy-governance
- **Source:** stage3-management.md Q3 and Not applied

### Q-013 [B, Mgmt]

- **Question:** The same reading would also settle `strategy-board-approval`, `vision-and-mission-decision-authority`, `business-model-change-authority`, `partnership-decision-authority`. Left for The Board.
- **Options:** retire; keep open
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance
- **Source:** stage3-management.md Q3

### Q-014 [T, Mgmt]

- **Question:** `mgmt.undecided.personal-stake-in-decision` is kept (still raised by decision-conflict-handling and profit-share-allocation). Retire it when Confirmation 19's parked side question is answered: does every member have a stake in a profit-share split?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** not named in the sources (raised by decision-conflict-handling and profit-share-allocation; Technical `profit-share-allocation` also keeps it)
- **Source:** stage3-management.md Q4 and Not applied; stage3-technical.md Q5

### Q-015 [D, Tech] duplicate of Q-014

Technical steward's note on the parked profit-share side question.

### Q-016 [T, Tech]

- **Question:** Parked side question of Confirmation 19: is disagreeing with a review's result a dispute? (`tmlu-review`, `tmlu-review-conduct-not-defined`).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** tech-team-management
- **Source:** stage3-technical.md Q5

### Q-017 [B, Tech]

- **Question:** Confirm that the two parked side questions of Confirmation 19 stay parked (the Technical steward asks; The Board's answer was 'parked as open').
- **Options:** stay open
- **Recommendation:** none given
- **Owning agent(s):** Technical steward
- **Source:** stage3-technical.md Q5

### Q-018 [T, Mgmt]

- **Question:** Confirmation 1: which capability passes the board's appointee (a successor CEO or CTO) to new-hire intake: `team-hiring-within-procedures` or a Governance capability?
- **Options:** none given in the notes
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; mgmt-strategy-governance (named capability candidates only)
- **Source:** stage3-management.md Q6

### Q-019 [T, Mgmt]

- **Question:** Confirmation 1: do the team's budget check and a vacancy apply to a successor CEO or CTO?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-team-management; mgmt-human-resources
- **Source:** stage3-management.md Q6

### Q-020 [E, Mgmt]

- **Question:** Confirmation 1 is 'to be checked against the founding documents once they are in the RAG' (the governance drafts are not yet cited as sources for this).
- **Options:** none stated
- **Recommendation:** n/a
- **Owning agent(s):** Management steward (research-librarian for RAG)
- **Source:** stage3-management.md Q6; ../CONFIRMATIONS.md point 1

### Q-021 [T, Mgmt]

- **Question:** Management profit share (open question 5): `mgmt-finance-investor-relations` says who agrees it is decided and only method and size stay open; `mgmt-team-management` says it is still tabled in full. The steward kept the original wording.
- **Options:** keep as is (applied); narrow
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-team-management
- **Source:** stage3-management.md Q7

### Q-022 [T, Mgmt]

- **Question:** Edge `investment-case-management` / `capital-allocation`: `mgmt-finance-investor-relations` proposes `investment-case-management` `requires` `capital-allocation`, but the graph has `capital-allocation` `requires` `investment-case-management`; the new edge would make a cycle. Not drawn.
- **Options:** A do not draw it; B replace the existing edge with the proposed one; C use `precedes` or `triggers` for the funding-request part
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-strategy-governance
- **Source:** stage3-management.md Q8 and Not applied

### Q-023 [B, Mgmt]

- **Question:** `mgmt.undecided.exception-risk-link-not-agreed` looks settled by the Standards to Enterprise risk row (Shared Operations 3); it is in no list. Retire or keep?
- **Options:** retire; keep
- **Recommendation:** retire, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations
- **Source:** stage3-management.md Q11

### Q-024 [T, Mgmt]

- **Question:** `mgmt.undecided.team-purchase-above-limit`: may be answered by Product Team Finance 11; in no list. Retire or keep?
- **Options:** retire; keep
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations (to review)
- **Source:** stage3-management.md Q12

### Q-025 [T, Mgmt]

- **Question:** Fraud findings (mgmt2-033): does the Employment & separation reader row also carry the main-branch investigation's findings, or only the outside investigator's?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-human-resources (Employment & separation)
- **Source:** stage3-management.md Q13

### Q-026 [T, Mgmt]

- **Question:** Fraud findings: the row Accounting & financial reporting to Enterprise risk for the main branch's findings was not drawn and not asked for (Enterprise risk is a reader in stage 5 of the journey; no decision or notes row names this row). Draw it?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-risk-compliance; context-map-cartographer
- **Source:** stage3-context-maps.md Q7

### Q-027 [P, Mgmt]

- **Question:** What is the person told when a transaction is held by a fraud control (content not settled; the code was retired).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations
- **Source:** stage3-management.md Q17

### Q-028 [T, Mgmt]

- **Question:** Which Accounting & financial reporting capability receives 'what to preserve' in the outside fraud investigation (Compliance holds the notice and tells Accounting & financial reporting what to preserve; Confirmation 5). Business Support also asks whether Records management & retention or Compliance tells them, and by which row; the Compliance row is drawn, the agent's open point gets no row.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-risk-compliance; bss-data-management-security
- **Source:** stage3-management.md Q17; stage3-business-support.md Q17; stage3-context-maps.md (notes rows, bss-data-management-security 5)

### Q-029 [D, BS] duplicate of Q-028

Business Support question: who tells Accounting & financial reporting what to preserve.

### Q-030 [T, Mgmt]

- **Question:** Treatment disagreement: does Governance's direction (Strategy & Governance other 18) bind a Product Team or only return the matter to it, and on which row?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance; mgmt-risk-compliance; pt-management
- **Source:** stage3-management.md Q14

### Q-031 [T, Mgmt]

- **Question:** `mgmt.undecided.condition-required-by-insurer-or-risk-position`: no capability is named as emitter (probably `insurance-programme-management` in Enterprise risk). Which one?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-risk-compliance
- **Source:** stage3-management.md Q15

### Q-032 [T, Mgmt]

- **Question:** Sanctions-screening events: which Product Team subdomain receives them? The contract names Product engineering; both graphs place the referral in Sales & customer contracts.
- **Options:** Product engineering; Sales & customer contracts
- **Recommendation:** none given
- **Owning agent(s):** pt-go-to-market; pt-product-development (Product engineering); mgmt-risk-compliance
- **Source:** stage3-management.md Q16

### Q-033 [T, Mgmt]

- **Question:** TMLU original handed to Governance (Confirmation 2): does the team keep a copy? (The Management Team's design says yes; not stated for Business Support or the Product Team.)
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; mgmt-strategy-governance; bss-team-management; pt-management
- **Source:** stage3-management.md Q21; stage3-business-support.md Q14; stage3-product-team.md Q12

### Q-034 [D, BS] duplicate of Q-033

Business Support question: does the team keep a copy of the original?

### Q-035 [D, PT] duplicate of Q-033

Product Team question: does the team keep a copy?

### Q-036 [T, Mgmt]

- **Question:** Who tells a team that a termination case has started and asks for the original TMLU, and on which context-map row? (Row Management to Business Support not drawn: no decision names the sender; Product Team 'and the request for it' not drawn: no decision names who asks; possible tension with Management 15.)
- **Options:** Employment & separation; Governance
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; mgmt-strategy-governance; context-map-cartographer
- **Source:** stage3-business-support.md Q14; stage3-context-maps.md Q6 and notes rows (bss-team-management 2, pt-management 2); stage3-product-team.md Q12

### Q-037 [R, Mgmt]

- **Question:** Who covers the governance role when its holder is the member concerned (the person who stores a TMLU original)? Parked in Management open question 13 (roles).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance
- **Source:** stage3-management.md Q21; stage3-technical.md Q12; stage3-product-team.md Q12

### Q-038 [T, PT]

- **Question:** Typed edge from `pt:capability/tmlu-record-keeping` to Governance's termination-case capability: `mgmt-strategy-governance` has not named the capability. (The Management steward already added `mgmt:capability/termination-decision` `governed_by` the TMLU policy; see the confirmation item.)
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance; pt-management
- **Source:** stage3-product-team.md Not applied

### Q-039 [B, Mgmt]

- **Question:** The Management steward added edge `mgmt:capability/termination-decision` `governed_by` `mgmt:policy/tmlu-procedures-and-originals-sit-in-governance` by interpretation (the contract enforces that policy and `validate_catalog.py` failed without it; no agent listed it). Confirm.
- **Options:** confirm; remove
- **Recommendation:** none given
- **Owning agent(s):** Management steward
- **Source:** stage3-management.md Applied (Graph)

### Q-040 [B, Mgmt]

- **Question:** Steward interpretations in the Management apply to be confirmed: (1) the 'retry' of `mgmt.not-permitted.spend-report-to-other-than-the-team` written as 'after change' (draft; no note states it); (2) `workplace-accommodation-request` sentence joined from two parts the notes gave with an ellipsis; (3) 'Raised by' widened to every Management contract whose table cites the code for ten Finance & Investor Relations codes; (4) 25 `consumes` entries added, some by input or chosen from two or three inputs (propose-emergency-messages, propose-board-pack, record-transaction-check, record-follow-up, record-findings, record-market-intelligence, propose-measure, propose-brand-change, propose-contract-review).
- **Options:** confirm; correct
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations; mgmt-risk-compliance; mgmt-human-resources; mgmt-strategy-governance (by file)
- **Source:** stage3-management.md Applied (errors.md; Other domains' files)

### Q-041 [T, Mgmt]

- **Question:** Edge `certification-and-external-audits` `precedes` `control-remediation-follow-up`: its `note` ('no agreed link carries a certification audit's findings') is out of date; no note names the new wording.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-risk-compliance
- **Source:** stage3-management.md Applied (Graph)

### Q-042 [T, Mgmt]

- **Question:** `mgmt.undecided.fraud-findings-handover-not-agreed` not retired: the contract row and tool-design errors list of financial-fraud-investigation still cite it, and mgmt-finance-investor-relations narrowed it instead of confirming (while saying it is 'no longer cited').
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations
- **Source:** stage3-management.md Not applied

### Q-043 [T, Mgmt]

- **Question:** `mgmt.undecided.competencies-and-technical-skills-framework` and `individual-or-aggregate-outcome`: `mgmt-human-resources` confirmed retirement but needs `tech-talent-development`, whose notes do not mention them; left open.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; tech-talent-development
- **Source:** stage3-management.md Not applied

### Q-044 [T, Mgmt]

- **Question:** `mgmt.undecided.people-risk-aggregation-level`: `mgmt-risk-compliance` wants it retired; `mgmt-human-resources` did not confirm.
- **Options:** retire; keep
- **Recommendation:** none given
- **Owning agent(s):** mgmt-risk-compliance; mgmt-human-resources
- **Source:** stage3-management.md Not applied

### Q-045 [T, Mgmt]

- **Question:** `mgmt.undecided.persistent-deadlock-criteria` (and `pt.undecided.persistent-deadlock-criteria`): settled by Strategy & Governance 7 per `pt-management`, but still cited in Technical `escalation-to-management` (table, errors list), the slot contract `common-consensus-decision-making.md`, and by `bss-coaching-advice` in two Business Support contract tables and two tool-design errors lists (`consensus-facilitation`, `escalation-readiness-guidance`). `bss-coaching-advice` keeps it as the criteria still to define; `pt-management` retires it (criteria parked as policy content, pt2-067). The two agents disagree.
- **Options:** retire once the citations go; keep as the criteria still to define
- **Recommendation:** none given
- **Owning agent(s):** bss-coaching-advice; pt-management; tech-team-management (Technical citations)
- **Source:** stage3-product-team.md Not applied; stage3-management.md Not applied; stage3-technical.md (not applied, escalation)

### Q-046 [T, PT]

- **Question:** `pt.undecided.escalation-without-failed-consensus`: not in any list; `pt-management` thinks Strategy & Governance 7 ('a reserved matter is referred, not escalated') answers it; no agent matched it.
- **Options:** retire; keep
- **Recommendation:** none given
- **Owning agent(s):** pt-management
- **Source:** stage3-product-team.md Not applied

### Q-047 [T, Mgmt]

- **Question:** Matches the owning agents rejected, codes kept open: `management-profit-share-not-set`, `deadlock-decider-not-set`, `deadlock-decider-party-to-matter`, `announcement-personal-or-restricted-content`, `ip-assignment-signatory`, `team-budget-not-available-for-spend-report`; plus the doubtful lists.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** owning Management agents (not individually named in the steward's note)
- **Source:** stage3-management.md Not applied

### Q-048 [T, Mgmt]

- **Question:** `leave-administration` `precedes` `responsibility-deputy-cover` as `triggers` (and `pt:long-absence-cover` as `requires`): no decision names it.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; pt-management
- **Source:** stage3-management.md Not applied; stage3-product-team.md Not applied (typed edges)

### Q-049 [T, PT]

- **Question:** Typed `requires` edges for `facilitation-and-mediation-requests` and `bss:capability/consensus-facilitation` to `deadlock-escalation`, for `product-handover` to `on-call-and-operating-procedures`: the decisions do not name the edge type or that the edge changes.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** owning Product Team agents (not individually named)
- **Source:** stage3-product-team.md Not applied

### Q-050 [T, Mgmt]

- **Question:** Management `consumes` entries not added because the note names the file but no single operation: defence-direction; capital-allocation or treasury-controls-administration for `signing-authority-changed` and `investment-case-sent`; an investor relations design for `disclosure-policy-in-force`, `strategic-priorities-published`, `team-capacity-needs-stated` (workforce planning or vacancy design); `purchase-passed-for-payment` (supplier-invoice-processing or team-purchase-payment); `tmlu-procedures-in-force`; plus Management-emitted events with Product Team, Business Support or Technical consumers (the other stewards') and `condition-required...` emitters.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations (purchase-passed-for-payment); other Management agents by event
- **Source:** stage3-management.md Not applied

### Q-051 [T, BS]

- **Question:** Business Support `consumes` rows needing a choice of operation or file: Governance's code-of-conduct and conflict-of-interest events (`code-in-force-for-business-support`, `rule-in-force-for-business-support`), `tmlu-procedures-in-force` (TMLU procedure guidance or TMLU facilitation), `limits-set` (delegated-limits-publication or service-catalog-publication), `service-agreement-changed`, `frameworks-published-for-training` (which People Enablement capability), and the Product Team rows for the `pt:` side of People Enablement's request events.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance; mgmt-shared-operations; bss-people-enablement; bss-team-management; bss-coaching-advice
- **Source:** stage3-business-support.md Not applied

### Q-052 [T, PT]

- **Question:** Product Team rows with no exact receiving operation: member-selection-and-hiring consuming five Management events; emergency-referral-and-response consuming `emergency-declared-for-product-team`; tmlu-negotiation consuming `facilitation-ended`; People Enablement requests (rows 68 to 71, 79); contract-draft-for-deal and `compliant-alternatives-given` (bss-legal); eight Procurement Advisory events (pt-finance to choose); `venture-decision-returned`, `strategic-themes-published`, `cover-arranged`, `product-returned-to-team`, code-of-conduct and conflict-of-interest events; `mandatory-change-published`; the three Technical method events and `off-boarding-tools-approved`.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-human-resources; mgmt-risk-compliance; bss-coaching-advice; bss-people-enablement; bss-legal; bss-procurement-advisory; pt-finance; mgmt-strategy-governance; mgmt-shared-operations; tech-ai-agent-engineering
- **Source:** stage3-product-team.md Not applied

### Q-053 [T, PT]

- **Question:** The 17 Business Support and Management events that `pt-finance` lists as undesigned need one more pass by the owning agent (Product Team Finance).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-finance
- **Source:** stage3-product-team.md (after Questions)

### Q-054 [T, Tech]

- **Question:** Technical events with no consumer: the three method events (see the item on their Product Team consumers), `bss:event/profit-participation-calculation/profit-participation-issued` (tech `profit-share-allocation` has no cross-domain contract or context-map row; its contract open question 6; the Business Support counterpart is `pt:subdomain/team-budget-pl`), and `tech:event/escalation-to-management/hiring-decision-escalated` (covers hiring only; no event for other matters or for the outcome back: a cross-domain contract).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** tech-team-management; bss-financial-advisory; context-map-cartographer
- **Source:** stage3-technical.md Not applied

### Q-055 [T, Tech]

- **Question:** Three Technical events with no consumer in the Product Team: `agent-led-domain-research/domain-research-method-approved`, `ambiguity-detection/ambiguity-detection-method-approved`, `rule-proposal-for-stewards/rule-proposal-method-approved`. pt-product-ontology proposes consumers `rag-source-curation`, `evidence-handoff`, `rule-classification-and-state-modeling`; this needs `tech-ai-agent-engineering` to settle `tech.undecided.rule-proposal-method-receiver-not-agreed` and write two missing capability contracts.
- **Options:** adopt the proposal
- **Recommendation:** adopt, by pt-product-ontology
- **Owning agent(s):** tech-ai-agent-engineering; pt-product-ontology
- **Source:** stage3-technical.md Q9; stage3-product-team.md Q13(a)

### Q-056 [D, PT] duplicate of Q-055

Product Team question 13(a), same three events.

### Q-057 [T, PT]

- **Question:** `pt.undecided.technical-choice-destination`: a technical choice set apart in Rule classification and state modeling reaches Product engineering on the existing Domain modeling to Product engineering decision-record row, so the code could retire.
- **Options:** retire the code
- **Recommendation:** retire, by pt-product-ontology
- **Owning agent(s):** pt-product-ontology; pt-product-development; context-map-cartographer
- **Source:** stage3-product-team.md Q13(b)

### Q-058 [B, Mgmt]

- **Question:** Point 8, `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` (mgmt2-052): keep undrawn? (If a typed edge is wanted: `precedes` `supplier-risk-and-exit-planning`, based on Shared Operations 6, needing tech-architecture-standards' agreement.)
- **Options:** keep undrawn; or draw `precedes` `supplier-risk-and-exit-planning`
- **Recommendation:** keep undrawn, by mgmt-shared-operations (Proposal 8.1; the alternative not recommended without Technical agreement)
- **Owning agent(s):** mgmt-shared-operations; tech-architecture-standards (only for the alternative)
- **Source:** mgmt-shared-operations.md Proposal 8.1; stage3-management.md Q9

### Q-059 [B, Mgmt]

- **Question:** Point 8, remove `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` (pt2-005, pt2-051), with no redraw? Same edge as pt-product-development proposal 8a; pt-finance can live with removal.
- **Options:** remove, no redraw
- **Recommendation:** remove, by mgmt-shared-operations (8.2) and pt-product-development (8a); pt-finance can live with it
- **Owning agent(s):** mgmt-shared-operations; pt-product-development; pt-finance
- **Source:** mgmt-shared-operations.md Proposal 8.2; pt-product-development.md 8a; pt-finance.md; stage3-product-team.md Q8

### Q-060 [D, PT] duplicate of Q-059

Proposal 8a, same edge.

### Q-061 [T, PT]

- **Question:** Point 8, `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` (pt2-005). The two agents recommend opposite things: mgmt-shared-operations (8.3) recommends (a) remove; pt-finance (8-F2) recommends keep as it is (alternative: remove). They must agree before The Board confirms.
- **Options:** (a) remove; (b) keep with the role narrowed to a shared vendor's service (orders under the shared contract end through Procurement); keep as it is
- **Recommendation:** conflict: remove (mgmt-shared-operations) vs keep as it is (pt-finance)
- **Owning agent(s):** pt-finance; mgmt-shared-operations
- **Source:** mgmt-shared-operations.md 8.3; pt-finance.md 8-F2; stage3-management.md Q9; stage3-product-team.md Q8

### Q-062 [T, PT]

- **Question:** Point 8, `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/enterprise-risk`: pt-finance proposes remove (8-F1; since L3 a team's vendor risk reaches Enterprise risk only inside the team's one risk report). mgmt-shared-operations says the edge belongs to mgmt-risk-compliance and that Shared Operations 8 supports keeping it. No note from mgmt-risk-compliance on it.
- **Options:** remove; keep
- **Recommendation:** remove, by pt-finance (8-F1)
- **Owning agent(s):** pt-finance; mgmt-risk-compliance; mgmt-shared-operations
- **Source:** pt-finance.md 8-F1; mgmt-shared-operations.md 8.3 'Not mine'; stage3-product-team.md Q8

### Q-063 [T, PT]

- **Question:** Point 8, `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` (pt2-051). The two agents conflict: pt-finance 8-F3 removes it with no redraw (recommended; alternative: redraw to `vendor-data-recovery`); pt-product-development 8c redraws it as `outside-service-contracting` `precedes` `vendor-data-recovery` (mere order), or removes it. mgmt-shared-operations 8.4 has no view.
- **Options:** remove, no redraw; redraw to `vendor-data-recovery` (mere order)
- **Recommendation:** conflict: remove, no redraw (pt-finance) vs redraw, or remove (pt-product-development)
- **Owning agent(s):** pt-finance; pt-product-development
- **Source:** pt-finance.md 8-F3; pt-product-development.md 8c; mgmt-shared-operations.md 8.4; stage3-product-team.md Q8

### Q-064 [B, PT]

- **Question:** Point 8, redraw `customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support` as `pt:capability/vendor-data-recovery` `requires` it (not named in point 8; rests on the same old stage; travels the existing Legal 11 row).
- **Options:** redraw; remove
- **Recommendation:** redraw, by pt-product-development (8b)
- **Owning agent(s):** pt-product-development; bss-legal (agreement)
- **Source:** pt-product-development.md 8b; stage3-product-team.md Q8

### Q-065 [B, PT]

- **Question:** Point 8, add `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning` (new; makes precondition 2 of the contract visible).
- **Options:** add; leave undrawn
- **Recommendation:** add, by pt-product-development (8d)
- **Owning agent(s):** pt-product-development; pt-finance (agreement)
- **Source:** pt-product-development.md 8d; stage3-product-team.md Q8

### Q-066 [T, PT]

- **Question:** Point 8 names `pt:capability/price-setting` `precedes` `above-limit-price-decision` (mgmt2-010): no agent note carries a proposal. pt-finance says `stage2-product-team.md` records it as applied; pt-product-development says it belongs to pt-go-to-market and mgmt-strategy-governance. Is it kept, removed or redrawn?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-go-to-market; mgmt-strategy-governance
- **Source:** pt-finance.md line 120; pt-product-development.md line 168

### Q-067 [T, BS]

- **Question:** Business Support edges for the vendor-check move (not applied; wait on the vendor-check question).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** bss-procurement-advisory; bss-data-management-security
- **Source:** stage3-business-support.md Not applied (Graph)

### Q-068 [B, Mgmt]

- **Question:** Point 21(a): the Technical Team's notice that it cannot be ready for a mandatory change by the fixed date (the row Technical Team to Shared services management exists; guarantee 10 of mandatory-cross-team-change-coordination). Proposal: two commands in `mandatory-cross-team-change-coordination.yaml`: `record-readiness-notice` (ai_agent with_person; caller `mgmt:role/shared-services-agreement-owner`) and `record-what-gives-way` (ai_agent none; outcome to the Product Teams and the Technical Team), raising a new `mgmt.undecided.what-gives-way-not-defined` until decided. Which options for 'what gives way' are allowed, decided by Management Team consensus?
- **Options:** (A) move the fixed date, unless it comes from a legal obligation (Risk & Compliance other 19); (B) narrow the change's scope; (C) teams proceed with their own method or proof (Delivery Practices & Tooling 6)
- **Recommendation:** allow A, B or C by Management Team consensus, never A for a legal-obligation date, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(a); stage3-management.md Q10

### Q-069 [B, Mgmt]

- **Question:** Point 21(b): break-glass access (`break-glass-access-custody`, human-only): adopt a two-person rule? Who may ask: the team that depends on the account, through its membership or responsibilities role holder (for a corporate system, the owning function). Who authorises: a holder of a different role (team consensus or a named role; the owning function's role holder); the Workplace technology administrator carries out but never authorises their own request. Operations `request-emergency-access-use` and `approve-emergency-access-use` (ai_agent none, approval before effect); `record-emergency-access-use` then requires the approval, and `mgmt.undecided.emergency-access-request-and-authorisation` is retired.
- **Options:** adopt; do not adopt
- **Recommendation:** adopt, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations; bss-data-management-security (agreement: Identity & access management, privileged access)
- **Source:** mgmt-shared-operations.md Proposal 21(b); stage3-management.md Q10

### Q-070 [R, Mgmt]

- **Question:** Point 21(b), the role question: which roles may request and authorise a break-glass use (candidate roles only; none agreed). Parked in Management open question 13.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(b)

### Q-071 [B, Mgmt]

- **Question:** Point 21(c): exiting or escalating with a corporate vendor used by one Management subdomain (not covered by Shared Operations 5 or 7). Proposal in `corporate-vendor-management.yaml`: `record-vendor-escalation`, `propose-vendor-exit`, `record-vendor-exit` (ai_agent none); the data return keeps `mgmt.undecided.vendor-exit-data-return`. Who decides an exit?
- **Options:** (A) the subdomain that has the need, with the Corporate buyer, for a vendor only it uses; (B) Management Team consensus, as in Shared Operations 5, for any vendor the corporation or more than one team uses
- **Recommendation:** A for single-subdomain vendors and B otherwise, no new gate on Product Teams, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(c); stage3-management.md Q10

### Q-072 [B, Mgmt]

- **Question:** Point 21(d): hand contract facts to Disputes & claims when a vendor issue becomes a claim: command `hand-over-contract-facts` (with_person, Corporate buyer) in shared-vendor-contract-ownership and corporate-vendor-management; needs a new Management context-map row Procurement to Disputes & claims ('Contract facts for a vendor claim'); the code `mgmt.undecided.vendor-issue-to-claim-handover` then retires.
- **Options:** adopt (with the row); do not adopt
- **Recommendation:** adopt, by mgmt-shared-operations (proposed)
- **Owning agent(s):** mgmt-shared-operations; mgmt-risk-compliance (agreement); context-map-cartographer (the row)
- **Source:** mgmt-shared-operations.md Proposal 21(d); stage3-management.md Q10

### Q-073 [B, Mgmt]

- **Question:** Point 21(e): recovering a leaver's device and a device not returned (`device-provisioning-and-lifecycle.yaml`): `record-device-recovery` (wipes nothing until the hold check clears) and `record-device-not-returned` (tells Employment & separation; remote lock may follow at once, remote wipe only after the hold check clears). No number of reminders or days is proposed (policy content). Who decides what follows a device not returned, and is a remote wipe allowed after the hold clears?
- **Options:** Employment & separation decides; other
- **Recommendation:** Employment & separation decides, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations; mgmt-human-resources; bss-data-management-security (agreement)
- **Source:** mgmt-shared-operations.md Proposal 21(e); stage3-management.md Q10

### Q-074 [P, Mgmt]

- **Question:** Point 21(e): the number of reminders or days before a device counts as not returned (not proposed; policy content).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(e) 'What I do not propose'

### Q-075 [B, Mgmt]

- **Question:** Point 21(f): first service agreements, renewals and re-alignment when a service standard changes, in `service-agreement-management.yaml`: `propose-service-agreement`, `record-service-agreement`, `record-agreement-renewal`, `propose-agreement-realignment` (the providing team adopts or declines by consensus; no approval gate on a Product Team). Decide: renewal on a fixed term or on review only; and does a changed service standard bind an agreement at once or at renewal?
- **Options:** renewal fixed term / on review only; binds at once / at renewal
- **Recommendation:** none given (no figure proposed)
- **Owning agent(s):** mgmt-shared-operations; bss-service-management; tech-experimentation-innovation (agreement)
- **Source:** mgmt-shared-operations.md Proposal 21(f); stage3-management.md Q10

### Q-076 [P, Mgmt]

- **Question:** Point 21(f): the renewal term if a fixed term is chosen (no figure proposed).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(f)

### Q-077 [B, Mgmt]

- **Question:** Point 21(g): add an `approval` block on `record-leaver-account-closure` (approver `mgmt:role/workplace-technology-administrator`, before effect), on the view that account closure is irreversible under Shared Operations 15. Does account closure count as irreversible?
- **Options:** yes (add the block); no
- **Recommendation:** add, by mgmt-shared-operations
- **Owning agent(s):** mgmt-shared-operations
- **Source:** mgmt-shared-operations.md Proposal 21(g); stage3-management.md Q10

### Q-078 [T, PT]

- **Question:** Context-map row 'DevOps | delivery risk; risk insight back | Two-way' in the Product Team map and its Management mirror ('Product Teams / Enterprise risk / Delivery risk; risk insight back') (Confirmation 10): not changed. Removing a row is a choice.
- **Options:** (a) remove both rows; (b) keep 'risk insight back' only
- **Recommendation:** (a), unless mgmt-risk-compliance names a 'risk insight back' message, by pt-product-development
- **Owning agent(s):** pt-product-development; mgmt-risk-compliance; context-map-cartographer
- **Source:** stage3-context-maps.md Q1 and notes rows; stage3-product-team.md Q5

### Q-079 [B, Mgmt]

- **Question:** Confirm the Outside investigator context-map row reworded to 'anyone in Accounting & financial reporting' (Confirmation 4's wording applied to a row).
- **Options:** confirm; correct
- **Recommendation:** none given
- **Owning agent(s):** context-map-cartographer; mgmt-risk-compliance
- **Source:** stage3-context-maps.md Q2

### Q-080 [B, Mgmt]

- **Question:** Confirm the Enterprise risk to Governance row widened for an unagreed risk treatment (mgmt-risk-compliance lists it for confirmation).
- **Options:** confirm; correct
- **Recommendation:** none given
- **Owning agent(s):** mgmt-risk-compliance; context-map-cartographer
- **Source:** stage3-context-maps.md Q3 and notes rows (mgmt-risk-compliance 16 #81)

### Q-081 [B, BS]

- **Question:** Confirm the receiving subdomain of the service-usage reports (Team budget & profit-share allocation) in the Business Support, Technical and Management maps. The decision (Team Management other 17) names teams, not subdomains; the rows say 'receiving subdomain to be confirmed'.
- **Options:** confirm; name another subdomain
- **Recommendation:** none given
- **Owning agent(s):** bss-service-management; context-map-cartographer
- **Source:** stage3-context-maps.md Q4 and notes rows; stage3-business-support.md (for the main session) 

### Q-082 [T, BS]

- **Question:** Two rows to be agreed by `bss-data-management-security`: Records management & retention to Intellectual property support (hold notice and hold check at disposal for the licence clearance record and the IP record; Data Management & Security 14), and Automation & agent tooling to Security operations & incident response (Experimentation & Innovation 5).
- **Options:** agree; reject
- **Recommendation:** none given
- **Owning agent(s):** bss-data-management-security; bss-legal; tech-ai-agent-engineering
- **Source:** stage3-context-maps.md Q5 and notes rows

### Q-083 [T, Mgmt]

- **Question:** The Management Team's own risk report to Enterprise risk: not drawn; the leaving subdomain is to be confirmed with mgmt-risk-compliance, and the Management graph has no team-risk-reporting capability.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-team-management; mgmt-risk-compliance
- **Source:** stage3-context-maps.md Q6 and notes rows

### Q-084 [T, Tech]

- **Question:** Research partnership: which Management subdomain agrees (Talent Development 11 says an agreement is needed but names no subdomain), and the rows Technology research & experiments to the Management Team (research partnership) and to Contract support (research agreement), both not drawn. The graph gap states this question.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** tech-experimentation-innovation; mgmt-strategy-governance; context-map-cartographer
- **Source:** stage3-technical.md Q11; stage3-context-maps.md Q6 and notes rows

### Q-085 [T, Tech]

- **Question:** Row Reliability & observability practices to Security operations & incident response: not drawn, not decided (Business Support's decision).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** tech-delivery-practices-tooling; bss-data-management-security
- **Source:** stage3-context-maps.md notes rows

### Q-086 [T, Mgmt]

- **Question:** Point 6: the rows carry the matter to the board through Governance only. What comes back from the board, and does its answer bind the team? No return flow drawn.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-strategy-governance; pt-management; bss-team-management; tech-team-management
- **Source:** stage3-context-maps.md Q8

### Q-087 [T, PT]

- **Question:** Who holds the step 'refer an unresolved matter to The Board' (tech-066, Confirmation 6): a Product Team operation or Governance's? Technical records still describe a direct referral to The Board (guarantee 10 and open question 9 of `escalation-to-management.md`, output of `record-board-referral`).
- **Options:** Product Team operation; Governance's
- **Recommendation:** none given
- **Owning agent(s):** pt-management; tech-team-management; mgmt-strategy-governance
- **Source:** stage3-product-team.md Q12; stage3-technical.md Not applied (Point 6 follow-up)

### Q-088 [T, Mgmt]

- **Question:** What support for diligence on a counterparty contains (row Strategy to New investor relations, drawn in the agent's direction).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** mgmt-finance-investor-relations
- **Source:** stage3-context-maps.md notes rows (S&G 9)

### Q-089 [T, BS]

- **Question:** Pricing advice: (a) where does the request come from and the advice arrive when no Product Team exists (Venture proposer); (b) where does pricing advice land in a Product Team (Team budget & P&L, as the explained P&L, or its own row to Pricing & subscriptions); the row to Pricing & subscriptions was not drawn (not recorded).
- **Options:** (b) Team budget & P&L; own row to Pricing & subscriptions
- **Recommendation:** none given
- **Owning agent(s):** bss-financial-advisory; pt-finance; pt-go-to-market
- **Source:** stage3-business-support.md Q4, Q5; stage3-context-maps.md notes rows

### Q-090 [T, BS]

- **Question:** Credit and refund advice without product results (`no-product-results-baseline`): does the partial-advice rule (Financial Advisory 5) also apply? Yes retires the code.
- **Options:** yes; no
- **Recommendation:** none given
- **Owning agent(s):** bss-financial-advisory
- **Source:** stage3-business-support.md Q1

### Q-091 [T, BS]

- **Question:** Profit participation on an interim cost allocation method (`cost-allocation-method-not-defined`): may a calculation that feeds pay use the interim method labelled provisional?
- **Options:** yes; no
- **Recommendation:** none given
- **Owning agent(s):** bss-financial-advisory; mgmt-finance-investor-relations
- **Source:** stage3-business-support.md Q2; stage3-management.md Q22

### Q-092 [D, Mgmt] duplicate of Q-091

Management steward's Q22 (first part).

### Q-093 [T, BS]

- **Question:** Credit or refund above the team pricing limit: does it take the Go-to-Market 7 route (a request to Governance)?
- **Options:** yes; no
- **Recommendation:** none given
- **Owning agent(s):** bss-financial-advisory; mgmt-strategy-governance; pt-customer-experience
- **Source:** stage3-business-support.md Q3; stage3-management.md Q22

### Q-094 [D, Mgmt] duplicate of Q-093

Management steward's Q22 (second part).

### Q-095 [T, BS]

- **Question:** `bss.undecided.disputed-figure-route`: read Financial Advisory 9 as covering every figure of an explained P&L (retire; pt-finance drops its citation in `product-p-l-review`: contract line 78, tool design line 99, capability entry line 76), or only figures that feed pay (keep)? The two agents disagree.
- **Options:** wide reading (retire); narrow reading (keep)
- **Recommendation:** wide reading, by bss-financial-advisory (pt-finance kept it open)
- **Owning agent(s):** bss-financial-advisory; pt-finance
- **Source:** stage3-business-support.md Q6 and Not applied; stage3-product-team.md Not applied

### Q-096 [D, PT] duplicate of Q-095

Product Team's note on the same citation conflict.

### Q-097 [T, BS]

- **Question:** Obligations register for Marketing methods & training (`bss.undecided.obligation-view-handover-message`, still cited by marketing-compliance-guidance; Marketing & Analytics Enablement rejected retirement): how does the register reach them? Also asked by the Management steward as a Compliance row.
- **Options:** (a) a row Compliance to Marketing methods & training, register read directly (as for People Enablement 3); (b) Regulatory & compliance advisory passes the explanation on a new row; (c) leave open
- **Recommendation:** (a), by bss-marketing-analytics-enablement
- **Owning agent(s):** bss-marketing-analytics-enablement; bss-legal; mgmt-risk-compliance
- **Source:** stage3-business-support.md Q7; stage3-management.md Q19

### Q-098 [D, Mgmt] duplicate of Q-097

Management steward's Q19, same question.

### Q-099 [B, BS]

- **Question:** Reading of `template-update-notice-to-teams`, retired by the steward on the agent's reading: 'teams are told' means the flag on the published method, not a separate notice. Confirm; if a separate notice is wanted the question reopens.
- **Options:** confirm; reopen
- **Recommendation:** none given
- **Owning agent(s):** bss-marketing-analytics-enablement
- **Source:** stage3-business-support.md Q8

### Q-100 [T, BS]

- **Question:** Vendor check after the settlement of `vendor-check-holder`: what happens to the check operations in Vendor security requirements guidance? It changes a capability's owner at several journey stages and a specification outcome.
- **Options:** (a) remove the check operations, leaving the explanation and checklist; (b) keep them as the team-facing side with the approval replaced by the Security policy & risk sign-off
- **Recommendation:** none given
- **Owning agent(s):** bss-procurement-advisory; bss-data-management-security
- **Source:** stage3-business-support.md Q9

### Q-101 [T, BS]

- **Question:** Does Data Management & Security 12 put the provider check before the trainer's fit judgment? It changes the stage order of external training programme sourcing.
- **Options:** yes; no
- **Recommendation:** none given (agent makes no reading)
- **Owning agent(s):** bss-people-enablement; bss-data-management-security
- **Source:** stage3-business-support.md Q10

### Q-102 [T, BS]

- **Question:** `bss.undecided.privacy-check-required`: is a privacy check required before an anonymised pattern is shared inside Business Support? If yes, split the code. (Data Management & Security and Coaching & Advice both reject retirement.)
- **Options:** yes (split the code); no
- **Recommendation:** none given
- **Owning agent(s):** bss-coaching-advice; bss-data-management-security
- **Source:** stage3-business-support.md Q11 and Not applied

### Q-103 [T, BS]

- **Question:** May `bss.undecided.consensus-facilitation-for-team-without-link` and `pt.undecided.facilitation-request-route-not-agreed` be retired now that the rows are drawn (stale 'rows not yet recorded' wording reworded with them)?
- **Options:** yes; no
- **Recommendation:** leans yes, by bss-coaching-advice
- **Owning agent(s):** bss-coaching-advice; pt-management
- **Source:** stage3-business-support.md Q12

### Q-104 [T, BS]

- **Question:** Own hire approval, decline or withdrawal coming back (`own-hire-handover-message`): draw a row Talent acquisition to Membership & hiring, or read the first-day hand-back row as covering it?
- **Options:** draw a row; read the existing row as covering it
- **Recommendation:** none given
- **Owning agent(s):** bss-team-management
- **Source:** stage3-business-support.md Q13

### Q-105 [T, BS]

- **Question:** Outside counsel outside a capacity shortfall (`outside-counsel-buying-and-budget`): who buys, from which budget, against which limit?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** bss-legal; bss-procurement-advisory
- **Source:** stage3-business-support.md Q15

### Q-106 [T, BS]

- **Question:** `training-participant-record`: does Marketing & Analytics Enablement 6 (counts per team and session) also apply to legal awareness training? 'One line to confirm.'
- **Options:** yes; no
- **Recommendation:** none given
- **Owning agent(s):** bss-legal; bss-marketing-analytics-enablement
- **Source:** stage3-business-support.md Q15

### Q-107 [T, BS]

- **Question:** Confirm that the drawn 'and the decision back' and 'one IP record' rows answer `ip-assignment-decision-return-message` and `ip-record-report-to-owner` so they can be retired; and whether the IP assignment cross-domain contract is widened to registrations.
- **Options:** confirm and retire; keep
- **Recommendation:** none given
- **Owning agent(s):** bss-legal; mgmt-strategy-governance
- **Source:** stage3-business-support.md Q16

### Q-108 [T, BS]

- **Question:** `mgmt.undecided.risk-appetite-not-set` in six Business Support contracts: agreement needed from mgmt-risk-compliance (who was asked and did not comment); also fill the 'used by' column.
- **Options:** agree; reject
- **Recommendation:** none given
- **Owning agent(s):** mgmt-risk-compliance
- **Source:** stage3-business-support.md Q18; stage3-management.md Applied (errors)

### Q-109 [T, BS]

- **Question:** `notify-breach-decision-to-team` has no error now: is a 'no product customers named' error needed?
- **Options:** add a code; none
- **Recommendation:** none given
- **Owning agent(s):** bss-data-management-security
- **Source:** stage3-business-support.md Q18

### Q-110 [T, BS]

- **Question:** Usage reports: Data Management & Security's confirmation that reports hold no personal data is awaited.
- **Options:** confirm; not confirmed
- **Recommendation:** none given
- **Owning agent(s):** bss-data-management-security; bss-service-management
- **Source:** stage3-business-support.md Q19

### Q-111 [T, BS]

- **Question:** `service-level-without-service-agreement` (levels for services other than the method offer) needs a decision.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** bss-service-management
- **Source:** stage3-business-support.md Q19 and Not applied

### Q-112 [T, BS]

- **Question:** Is a team's request for training or screening an event the Product Team emits or an input with no event?
- **Options:** event; input with no event
- **Recommendation:** none given
- **Owning agent(s):** bss-people-enablement; pt-management
- **Source:** stage3-business-support.md Q21

### Q-113 [T, BS]

- **Question:** Which Product Team operation tells Candidate screening support that a hiring has ended?
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-management; bss-people-enablement
- **Source:** stage3-business-support.md Q21

### Q-114 [B, BS]

- **Question:** The Business Support steward applied by interpretation three narrowings the agents' notes marked optional ('the steward may'), using the agents' own wording: `escalation-readiness-guidance-for-team-without-link`, `process-history-outside-team-escalation`, `screening-criteria`. Confirm.
- **Options:** confirm; revert
- **Recommendation:** none given
- **Owning agent(s):** bss-coaching-advice; bss-people-enablement
- **Source:** stage3-business-support.md Applied 1 (10 meanings narrowed)

### Q-115 [T, BS]

- **Question:** Graph: `bss:capability/legal-hold-handling` `relates_to` `mgmt:subdomain/compliance` (agent said to consider; the cartographer's row first); `bss:journey/escalation-support` outcome wording: not applied.
- **Options:** draw; leave
- **Recommendation:** none given
- **Owning agent(s):** bss-legal; context-map-cartographer; bss-coaching-advice
- **Source:** stage3-business-support.md Not applied (Graph)

### Q-116 [W, BS]

- **Question:** The `bss.undecided.tmlu-commitment-coaching-for-team-without-link` source still names the deleted capability `tmlu-commitment-mediation` (earlier apply, bss2-006).
- **Options:** none stated
- **Recommendation:** n/a
- **Owning agent(s):** bss-coaching-advice
- **Source:** stage3-business-support.md Not applied (Not mine)

### Q-117 [B, Tech]

- **Question:** `tech.undecided.tmlu-record-access-within-the-team` was retired on a reading: an AI agent doing gap and dependency analysis is none of the three readers Talent Development other 12 names, so `tech.not-permitted.tmlu-content-stays-in-the-team` applies. If the decision is read as silent on AI agents, the code returns in `tmlu-record-keeping` and `tmlu-review` and a scenario goes.
- **Options:** keep the reading; read as silent on AI agents
- **Recommendation:** keep the reading, by tech-team-management
- **Owning agent(s):** tech-team-management; tech-talent-development
- **Source:** stage3-technical.md Q4

### Q-118 [T, Tech]

- **Question:** `tech.undecided.trial-licence-terms-not-defined`: does the trial rule of AI & Agent Engineering 9 (a sandbox trial waits for licence clearance unless the licence allows evaluation use without a signature) apply to every technology trial in Practical experimentation, not only agent frameworks? If yes the code is replaced by `tech.not-ready.trial-awaits-licence-clearance`.
- **Options:** yes; no
- **Recommendation:** none given
- **Owning agent(s):** tech-experimentation-innovation
- **Source:** stage3-technical.md Q6

### Q-119 [T, Tech]

- **Question:** Generator permission-mapping check: AI & Agent Engineering 3 puts it in MCP tool generation. Keep, make `requires`, or remove the edge `mcp-tool-catalog-generation` `precedes` `security-policy-incorporation`; and does stage 3 of `tech:journey/mcp-generator-release` use an MCP tool generation capability instead of `security-policy-incorporation`?
- **Options:** keep; make `requires`; remove
- **Recommendation:** none given (tech-ai-agent-engineering suggests `requires` may fit, to be proposed by tech-architecture-standards)
- **Owning agent(s):** tech-architecture-standards; tech-ai-agent-engineering
- **Source:** stage3-technical.md Q7 and Not applied

### Q-120 [T, Tech]

- **Question:** Add a code for a method version not approved before its trial (rule proposal, agent-led domain research, agent-conducted interviews)? `tech.not-ready.method-version-not-trialled-and-tested` fits ambiguity detection only.
- **Options:** add; not
- **Recommendation:** none given
- **Owning agent(s):** tech-ai-agent-engineering
- **Source:** stage3-technical.md Q7

### Q-121 [T, Tech]

- **Question:** Edge `tech:capability/work-coordination` `triggers` `team-work-planning`: not drawn because the graph has `work-coordination` `requires` `team-work-planning` (a back edge would make a reciprocal pair); the contract (guarantee 8) carries the rule.
- **Options:** draw it anyway; leave the rule in the contract only
- **Recommendation:** leave undrawn, by the Technical steward
- **Owning agent(s):** tech-team-management
- **Source:** stage3-technical.md Q8 and Not applied

### Q-122 [T, Tech]

- **Question:** `standard-billing-integration` still emits `billing-integration-released` while Architecture & Standards 10 releases the integration through Component maintenance and release (`component-release-published`): fold the publish operation and its event into Component maintenance and release, so a Product Team does not get two events for one release?
- **Options:** fold; keep
- **Recommendation:** none given
- **Owning agent(s):** tech-architecture-standards
- **Source:** stage3-technical.md Q10(a)

### Q-123 [T, Tech]

- **Question:** Experimentation & Innovation 7 puts teams' requests for a standard into one intake in Technical standards but names no capability: add one, or let `standards-proposal-drafting` take requests?
- **Options:** add a capability; let standards-proposal-drafting take requests
- **Recommendation:** none given
- **Owning agent(s):** tech-architecture-standards; tech-experimentation-innovation
- **Source:** stage3-technical.md Q10(b)

### Q-124 [T, Tech]

- **Question:** `tech.undecided.agent-tooling-notice-without-corrected-version`: narrow it to 'withdrawing the recommendation is proposed instead of a corrected version'? (Suggested by tech-ai-agent-engineering; not applied; the owning agents rejected the retirement match.)
- **Options:** narrow; keep
- **Recommendation:** none given
- **Owning agent(s):** tech-ai-agent-engineering
- **Source:** stage3-technical.md Q10(c) and Not applied

### Q-125 [B, Tech]

- **Question:** Proposal `tech:operation/tmlu-record-keeping/hand-over-tmlu-original` (mirrors Management's operation; draft name under Confirmation 17; stays `open: true`; no cross-domain contract and no event): confirm it or leave original custody to the contract work. The permission description is still to be written once `generate_tools.py` adds it.
- **Options:** confirm as a draft Proposal; leave to the contract work
- **Recommendation:** keep as a draft Proposal, by tech-team-management
- **Owning agent(s):** tech-team-management; bss-team-management (same operation in Business Support)
- **Source:** stage3-technical.md Q12; stage3-business-support.md (For the main session)

### Q-126 [T, Tech]

- **Question:** Matches the owning agents rejected, codes kept open: `tracked-status-found-wrong-at-review` (meaning narrowed), `trial-licence-terms-not-defined` (see its item), `agent-tooling-notice-without-corrected-version` (see its item), `agent-activity-route-to-security-monitoring`; the doubtful codes the agents kept open (about 40).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** owning Technical agents (not individually named)
- **Source:** stage3-technical.md Not applied

### Q-127 [E, PT]

- **Question:** Four codes `pt-product-ontology` rejected as settled stay open: `practitioner-consent-recording` and `practitioner-recruitment` (law and incentive policy, no source in the RAG), `bundle-licence-advice` (no Business Support row), `rule-review-selection-not-defined` (criteria unwritten).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-product-ontology
- **Source:** stage3-product-team.md Q14

### Q-128 [P, PT]

- **Question:** `rule-review-selection-not-defined` and the incentive side of `practitioner-recruitment`: criteria and incentive policy content unwritten.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-product-ontology
- **Source:** stage3-product-team.md Q14

### Q-129 [T, PT]

- **Question:** `bundle-licence-advice`: no Business Support row for it.
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** pt-product-ontology; bss-legal; context-map-cartographer
- **Source:** stage3-product-team.md Q14

### Q-130 [T, PT]

- **Question:** Doubtful codes of all seven Product Team agents, all kept open by their owners (not enumerated in the steward's note).
- **Options:** none given
- **Recommendation:** none given
- **Owning agent(s):** the seven Product Team agents
- **Source:** stage3-product-team.md Not applied

### Q-131 [E, PT]

- **Question:** Advertising and marketing-consent rules (US federal, then states, then Canada).
- **Options:** none given
- **Recommendation:** n/a
- **Owning agent(s):** pt-go-to-market
- **Source:** stage3-product-team.md Q15

### Q-132 [E, PT]

- **Question:** Accessibility law for help content (pt2-045).
- **Options:** none given
- **Recommendation:** n/a
- **Owning agent(s):** not named in the source (Product Team Customer Experience domain)
- **Source:** stage3-product-team.md Q15

### Q-133 [E, PT]

- **Question:** The notifying party under contract law (`bss.undecided.notifying-party-under-contract`).
- **Options:** none given
- **Recommendation:** n/a
- **Owning agent(s):** not named in the source (Business Support Legal domain)
- **Source:** stage3-product-team.md Q15

### Q-134 [T, PT]

- **Question:** What makes a new customer 'won' (`pt.undecided.opportunity-won-not-defined`).
- **Options:** A won at signature: contract signed and recorded in the customer contract register, replacing the code by `pt.not-found.customer-contract-not-in-register`; B won when terms are agreed; C leave open
- **Recommendation:** A, by pt-go-to-market
- **Owning agent(s):** pt-go-to-market
- **Source:** stage3-product-team.md Q3

### Q-135 [T, PT]

- **Question:** Stage 7 of `pt:journey/production-release`: it still rests on the removed Enterprise-risk link (Confirmation 10).
- **Options:** (a) the stage `uses` `release-planning-and-rollback` with the Delivery engineer and the Work coordinator, and the gap is reworded to what the periodic delivery-risk input holds being Enterprise risk's policy content; (b) the stage is removed and the journey's `hands_to` names Team risk reporting
- **Recommendation:** (a), by pt-product-development
- **Owning agent(s):** pt-product-development
- **Source:** stage3-product-team.md Q4; stage3-management.md Q18

### Q-136 [D, Mgmt] duplicate of Q-135

Management steward's Q18.

### Q-137 [T, PT]

- **Question:** Stage 6 of `pt:journey/security-incident-product-side` still uses `incident-intake-and-reporting` for a breach notice although pt-056 sends breach notices through Customer breach notice delivery. Does the stage's capability change?
- **Options:** change; keep
- **Recommendation:** none given
- **Owning agent(s):** pt-customer-experience
- **Source:** stage3-product-team.md Q6

### Q-138 [T, PT]

- **Question:** Stage 6 of `pt:journey/price-and-plan-change`: does it stop using `billing-integration-operation` now that Revenue collection & billing operations configures prices and plans (Go-to-Market 5)?
- **Options:** stop using; keep
- **Recommendation:** none given
- **Owning agent(s):** pt-product-development; pt-go-to-market (owns the journey)
- **Source:** stage3-product-team.md Q7

### Q-139 [T, PT]

- **Question:** Business Support Legal 12 also says data under a legal hold or the retention schedule counts as complete and Product portfolio management confirms completion of a retirement; it is not yet in `product-retirement-execution`'s precondition 4 or `record-retirement-complete` (the Retirement coordinator confirms). Apply in a later pass, or confirm it should have been applied now?
- **Options:** apply later; apply now
- **Recommendation:** none given
- **Owning agent(s):** pt-product-evolution; bss-legal
- **Source:** stage3-product-team.md Q9

### Q-140 [T, PT]

- **Question:** Does consolidated feedback (`pt:event/feedback-collection-and-consolidation/feedback-consolidated`) cross on its own or only through stated needs? If only through needs, the emitter drops or redirects the event; if on its own, `roadmap-prioritization` or `improvement-outcome-review` consumes it. The emitter flags it as personal data and the receiving input as not.
- **Options:** crosses on its own; only through stated needs
- **Recommendation:** none given
- **Owning agent(s):** pt-product-evolution
- **Source:** stage3-product-team.md Q10

### Q-141 [T, PT]

- **Question:** Which Customer Experience capability delivers the approved emergency message: `support-request-handling` or `incident-intake-and-reporting` (two Management emitters of `emergency-message-approved`)? Consuming either chooses on both sides. (The code `mgmt.undecided.emergency-message-adaptation` needs no Board question: mgmt-strategy-governance agrees to retire it.)
- **Options:** support-request-handling; incident-intake-and-reporting
- **Recommendation:** none given
- **Owning agent(s):** pt-customer-experience; mgmt-strategy-governance; mgmt-risk-compliance
- **Source:** stage3-product-team.md Q11

### Q-142 [W, Mgmt]

- **Question:** Generators and checks to run by the main session after the three stewards' edits: `generate_tools.py` (new permissions `hand-over-funding-request-part`, `record-funding-request-decision`, `record-method-and-tooling`, `tmlu-record-keeping/hand-over-tmlu-original`; descriptions then written and marked `described: true`; lexicon for new consumed events), `generate_agents.py` (`bss-team-management` stale), `generate_catalog_index.py`, `generate_capability_maps.py`, `generate_diagrams.py`; competency questions citing retired codes to be flagged for retest (Management, Business Support, Product Team, Technical; mgmt-099 / pt2-013 / point 17); and consumes entries for events whose emitter's note named the file but not the operation, once chosen.
- **Options:** none stated
- **Recommendation:** n/a
- **Owning agent(s):** main session; stewards
- **Source:** stage3-management.md Checks still to do; stage3-business-support.md For the main session; stage3-technical.md Not applied; stage3-product-team.md Not applied

## Counts

### Per kind

| Kind | Meaning | Items |
| --- | --- | --- |
| S | settled | 1 |
| T | design choice a team can settle | 89 |
| W | work already fixed by a decision | 2 |
| P | policy content | 4 |
| R | role question | 2 |
| E | evidence | 5 |
| B | confirmation only The Board can give | 27 |
| D | duplicate | 12 |
| | total | 142 |

Distinct items (without D): 130.

### Per team (team of the first-named owning agent) and kind

| Team | S | T | W | P | R | E | B | D | total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Mgmt | 1 | 26 | 1 | 3 | 2 | 1 | 19 | 4 | 57 |
| BS | 0 | 25 | 1 | 0 | 0 | 0 | 3 | 2 | 31 |
| Tech | 0 | 15 | 0 | 0 | 0 | 0 | 3 | 2 | 20 |
| PT | 0 | 23 | 0 | 1 | 0 | 4 | 2 | 4 | 34 |

## T items grouped by owning agent team

The team of the first-named owning agent; other agents named on the item are in the item.

### Management agents (26)

- Q-001: Point 15(b) (owners: mgmt-team-management; bss-coaching-advice (follows the answer: Related note of `tmlu-commitment-coaching-for-team-without-link`))
- Q-014: `mgmt.undecided.personal-stake-in-decision` is kept (still raised by decision-conflict-handling and profit-sha (owners: not named in the sources (raised by decision-conflict-handling and profit-share-allocation; Technical `profit-share-allocation` also keeps it))
- Q-018: Confirmation 1 (owners: mgmt-human-resources; mgmt-strategy-governance (named capability candidates only))
- Q-019: Confirmation 1 (owners: mgmt-team-management; mgmt-human-resources)
- Q-021: Management profit share (open question 5) (owners: mgmt-finance-investor-relations; mgmt-team-management)
- Q-022: Edge `investment-case-management` / `capital-allocation` (owners: mgmt-finance-investor-relations; mgmt-strategy-governance)
- Q-024: `mgmt.undecided.team-purchase-above-limit` (owners: mgmt-finance-investor-relations (to review))
- Q-025: Fraud findings (mgmt2-033) (owners: mgmt-finance-investor-relations; mgmt-human-resources (Employment & separation))
- Q-026: Fraud findings (owners: mgmt-finance-investor-relations; mgmt-risk-compliance; context-map-cartographer)
- Q-028: Which Accounting & financial reporting capability receives 'what to preserve' in the outside fraud investigati (owners: mgmt-finance-investor-relations; mgmt-risk-compliance; bss-data-management-security)
- Q-030: Treatment disagreement (owners: mgmt-strategy-governance; mgmt-risk-compliance; pt-management)
- Q-031: `mgmt.undecided.condition-required-by-insurer-or-risk-position` (owners: mgmt-risk-compliance)
- Q-032: Sanctions-screening events (owners: pt-go-to-market; pt-product-development (Product engineering); mgmt-risk-compliance)
- Q-033: TMLU original handed to Governance (Confirmation 2) (owners: mgmt-human-resources; mgmt-strategy-governance; bss-team-management; pt-management)
- Q-036: Who tells a team that a termination case has started and asks for the original TMLU, and on which context-map  (owners: mgmt-human-resources; mgmt-strategy-governance; context-map-cartographer)
- Q-041: Edge `certification-and-external-audits` `precedes` `control-remediation-follow-up` (owners: mgmt-risk-compliance)
- Q-042: `mgmt.undecided.fraud-findings-handover-not-agreed` not retired (owners: mgmt-finance-investor-relations)
- Q-043: `mgmt.undecided.competencies-and-technical-skills-framework` and `individual-or-aggregate-outcome` (owners: mgmt-human-resources; tech-talent-development)
- Q-044: `mgmt.undecided.people-risk-aggregation-level` (owners: mgmt-risk-compliance; mgmt-human-resources)
- Q-045: `mgmt.undecided.persistent-deadlock-criteria` (and `pt.undecided.persistent-deadlock-criteria`) (owners: bss-coaching-advice; pt-management; tech-team-management (Technical citations))
- Q-047: Matches the owning agents rejected, codes kept open (owners: owning Management agents (not individually named in the steward's note))
- Q-048: `leave-administration` `precedes` `responsibility-deputy-cover` as `triggers` (and `pt (owners: mgmt-human-resources; pt-management)
- Q-050: Management `consumes` entries not added because the note names the file but no single operation (owners: mgmt-finance-investor-relations (purchase-passed-for-payment); other Management agents by event)
- Q-083: The Management Team's own risk report to Enterprise risk (owners: mgmt-team-management; mgmt-risk-compliance)
- Q-086: Point 6 (owners: mgmt-strategy-governance; pt-management; bss-team-management; tech-team-management)
- Q-088: What support for diligence on a counterparty contains (row Strategy to New investor relations, drawn in the ag (owners: mgmt-finance-investor-relations)

### Business Support agents (25)

- Q-003: A Business Support competency question (competency-questions.md near line 2746, a security incident escalation (owners: bss-data-management-security)
- Q-051: Business Support `consumes` rows needing a choice of operation or file (owners: mgmt-strategy-governance; mgmt-shared-operations; bss-people-enablement; bss-team-management; bss-coaching-advice)
- Q-067: Business Support edges for the vendor-check move (not applied; wait on the vendor-check question). (owners: bss-procurement-advisory; bss-data-management-security)
- Q-082: Two rows to be agreed by `bss-data-management-security` (owners: bss-data-management-security; bss-legal; tech-ai-agent-engineering)
- Q-089: Pricing advice (owners: bss-financial-advisory; pt-finance; pt-go-to-market)
- Q-090: Credit and refund advice without product results (`no-product-results-baseline`) (owners: bss-financial-advisory)
- Q-091: Profit participation on an interim cost allocation method (`cost-allocation-method-not-defined`) (owners: bss-financial-advisory; mgmt-finance-investor-relations)
- Q-093: Credit or refund above the team pricing limit (owners: bss-financial-advisory; mgmt-strategy-governance; pt-customer-experience)
- Q-095: `bss.undecided.disputed-figure-route` (owners: bss-financial-advisory; pt-finance)
- Q-097: Obligations register for Marketing methods & training (`bss.undecided.obligation-view-handover-message`, still (owners: bss-marketing-analytics-enablement; bss-legal; mgmt-risk-compliance)
- Q-100: Vendor check after the settlement of `vendor-check-holder` (owners: bss-procurement-advisory; bss-data-management-security)
- Q-101: Does Data Management & Security 12 put the provider check before the trainer's fit judgment? It changes the st (owners: bss-people-enablement; bss-data-management-security)
- Q-102: `bss.undecided.privacy-check-required` (owners: bss-coaching-advice; bss-data-management-security)
- Q-103: May `bss.undecided.consensus-facilitation-for-team-without-link` and `pt.undecided.facilitation-request-route- (owners: bss-coaching-advice; pt-management)
- Q-104: Own hire approval, decline or withdrawal coming back (`own-hire-handover-message`) (owners: bss-team-management)
- Q-105: Outside counsel outside a capacity shortfall (`outside-counsel-buying-and-budget`) (owners: bss-legal; bss-procurement-advisory)
- Q-106: `training-participant-record` (owners: bss-legal; bss-marketing-analytics-enablement)
- Q-107: Confirm that the drawn 'and the decision back' and 'one IP record' rows answer `ip-assignment-decision-return- (owners: bss-legal; mgmt-strategy-governance)
- Q-108: `mgmt.undecided.risk-appetite-not-set` in six Business Support contracts (owners: mgmt-risk-compliance)
- Q-109: `notify-breach-decision-to-team` has no error now (owners: bss-data-management-security)
- Q-110: Usage reports (owners: bss-data-management-security; bss-service-management)
- Q-111: `service-level-without-service-agreement` (levels for services other than the method offer) needs a decision. (owners: bss-service-management)
- Q-112: Is a team's request for training or screening an event the Product Team emits or an input with no event? (owners: bss-people-enablement; pt-management)
- Q-113: Which Product Team operation tells Candidate screening support that a hiring has ended? (owners: pt-management; bss-people-enablement)
- Q-115: Graph (owners: bss-legal; context-map-cartographer; bss-coaching-advice)

### Technical agents (15)

- Q-004: Point 15(c) (owners: tech-architecture-standards; tech-knowledge-engineering)
- Q-005: Point 15(f) (owners: tech-team-management)
- Q-016: Parked side question of Confirmation 19 (owners: tech-team-management)
- Q-054: Technical events with no consumer (owners: tech-team-management; bss-financial-advisory; context-map-cartographer)
- Q-055: Three Technical events with no consumer in the Product Team (owners: tech-ai-agent-engineering; pt-product-ontology)
- Q-084: Research partnership (owners: tech-experimentation-innovation; mgmt-strategy-governance; context-map-cartographer)
- Q-085: Row Reliability & observability practices to Security operations & incident response (owners: tech-delivery-practices-tooling; bss-data-management-security)
- Q-118: `tech.undecided.trial-licence-terms-not-defined` (owners: tech-experimentation-innovation)
- Q-119: Generator permission-mapping check (owners: tech-architecture-standards; tech-ai-agent-engineering)
- Q-120: Add a code for a method version not approved before its trial (rule proposal, agent-led domain research, agent (owners: tech-ai-agent-engineering)
- Q-121: Edge `tech (owners: tech-team-management)
- Q-122: `standard-billing-integration` still emits `billing-integration-released` while Architecture & Standards 10 re (owners: tech-architecture-standards)
- Q-123: Experimentation & Innovation 7 puts teams' requests for a standard into one intake in Technical standards but  (owners: tech-architecture-standards; tech-experimentation-innovation)
- Q-124: `tech.undecided.agent-tooling-notice-without-corrected-version` (owners: tech-ai-agent-engineering)
- Q-126: Matches the owning agents rejected, codes kept open (owners: owning Technical agents (not individually named))

### Durion Product Team (Product Team domain agents) (23)

- Q-006: Point 15(e) (owners: pt-product-ontology; tech-delivery-practices-tooling)
- Q-007: Point 15(d) (owners: pt-product-evolution)
- Q-038: Typed edge from `pt (owners: mgmt-strategy-governance; pt-management)
- Q-046: `pt.undecided.escalation-without-failed-consensus` (owners: pt-management)
- Q-049: Typed `requires` edges for `facilitation-and-mediation-requests` and `bss (owners: owning Product Team agents (not individually named))
- Q-052: Product Team rows with no exact receiving operation (owners: mgmt-human-resources; mgmt-risk-compliance; bss-coaching-advice; bss-people-enablement; bss-legal; bss-procurement-advisory; pt-finance; mgmt-strategy-governance; mgmt-shared-operations; tech-ai-agent-engineering)
- Q-053: The 17 Business Support and Management events that `pt-finance` lists as undesigned need one more pass by the  (owners: pt-finance)
- Q-057: `pt.undecided.technical-choice-destination` (owners: pt-product-ontology; pt-product-development; context-map-cartographer)
- Q-061: Point 8, `pt (owners: pt-finance; mgmt-shared-operations)
- Q-062: Point 8, `pt (owners: pt-finance; mgmt-risk-compliance; mgmt-shared-operations)
- Q-063: Point 8, `pt (owners: pt-finance; pt-product-development)
- Q-066: Point 8 names `pt (owners: pt-go-to-market; mgmt-strategy-governance)
- Q-078: Context-map row 'DevOps | delivery risk; risk insight back | Two-way' in the Product Team map and its Manageme (owners: pt-product-development; mgmt-risk-compliance; context-map-cartographer)
- Q-087: Who holds the step 'refer an unresolved matter to The Board' (tech-066, Confirmation 6) (owners: pt-management; tech-team-management; mgmt-strategy-governance)
- Q-129: `bundle-licence-advice` (owners: pt-product-ontology; bss-legal; context-map-cartographer)
- Q-130: Doubtful codes of all seven Product Team agents, all kept open by their owners (not enumerated in the steward' (owners: the seven Product Team agents)
- Q-134: What makes a new customer 'won' (`pt.undecided.opportunity-won-not-defined`). (owners: pt-go-to-market)
- Q-135: Stage 7 of `pt (owners: pt-product-development)
- Q-137: Stage 6 of `pt (owners: pt-customer-experience)
- Q-138: Stage 6 of `pt (owners: pt-product-development; pt-go-to-market (owns the journey))
- Q-139: Business Support Legal 12 also says data under a legal hold or the retention schedule counts as complete and P (owners: pt-product-evolution; bss-legal)
- Q-140: Does consolidated feedback (`pt (owners: pt-product-evolution)
- Q-141: Which Customer Experience capability delivers the approved emergency message (owners: pt-customer-experience; mgmt-strategy-governance; mgmt-risk-compliance)

## Board answers

- Verb check (B item, Q-010): The Board chose A, rename, 10 December 2026; new ids: `mgmt:operation/capital-allocation/hand-over-funding-request-part` (was `give-funding-request-part`; permission `mgmt:permission/capital-allocation/hand-over-funding-request-part`; chosen by mgmt-finance-investor-relations) and `mgmt:operation/investment-case-management/record-funding-request-decision` (was `decide-funding-request`; permission `mgmt:permission/investment-case-management/record-funding-request-decision`; a single operation, not split, keeping the event `mgmt:event/investment-case-management/funding-request-decided`; proposed by mgmt-finance-investor-relations, matching mgmt-strategy-governance's own round-1 answer). The verb list in `validate_tools.py` is unchanged. The question texts above (Q-010) and in `stage3-management.md` (Q2 and the check note) keep the old names as the record of what was asked.
