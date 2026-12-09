---
id: mgmt:domain-model/review/open-register/apply/pt-management
status: draft
owner: Management Team (Governance)
---

# Open register apply: Management (Product Team)

Domain agent `pt-management`. Items carried through, from `FINAL-SET.md`: pt-028, pt-029, pt-030, pt-031, pt-038, pt-039, pt-073, pt-074, pt-099, pt-123, pt-124, and (their effect on my files) mgmt-061, mgmt-078, mgmt-079, bss-118, tech-055, tech-066; from `register-product-team.md` the W rows pt-034 (graph text only), pt-063, pt-064, pt-065, pt-097, pt-101, pt-125 and pt-128 to pt-130 (see Open points). pt-002, pt-021, pt-032 and the Finance side of pt-028/pt-031 are other agents' files (see Other domains' files). The P, R and E items (pt-036, pt-100, pt-117, pt-118, pt-121 and the role questions) are not answered. Every catalog file edited stays `status: draft`; the source line `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` was added to each entry, contract and policy changed (W rows cite `register-product-team.md (<item id>)`; a tool design has no `sources` key, so the line is a header comment). No graph, `errors.md`, glossary, log, index, domain map, context map, diagram or generated file was edited. No shell was available: `validate_catalog.py` and `validate_tools.py` were not run. No new capability is added in this domain by these answers.

## Changed

Paths are relative to `ontologies/product-team/`.

| Item | File | What changed |
| --- | --- | --- |
| pt-028, pt-029, pt-030, pt-031, pt-032, pt-038, mgmt-061 | knowledge-catalog/capabilities/team-risk-reporting.md | Financial-risk input stands on the Team finance steward's approval alone, the team's consensus approves the whole report; delivery risk (DevOps) and AI-agent risk (production AI agent oversight, SRE) join as periodic inputs, events keep their own route, content stays Enterprise risk's policy content (mgmt-103); key-dependency tracking `precedes` the capability as an aggregate input; open questions 5 and 6 closed, realization question added |
| pt-028, pt-029, pt-030, pt-031, pt-038 | knowledge-catalog/contracts/team-risk-reporting.md | Inputs table (financial, delivery, AI-agent, key-person rows); guarantee 5 names an AI-agent incident; Related capabilities table gains the key-dependency edge and the pt-032 edge note; open questions 4 and 6 closed, question 7 (realization) added |
| pt-029, pt-030, pt-038 | tools/operations/team-risk-reporting.yaml | Two new inputs (delivery risk from `pt:subdomain/devops`, AI-agent risk from `pt:subdomain/sre`) on `list-team-risk-inputs` and `propose-team-risk-report`; realization note rewritten to the decided proposal and its conditions; open question on the personal-data flag review |
| pt-028, pt-029, pt-030 | knowledge-catalog/specifications/team-risk-reporting.feature | Three new scenarios (financial input stands on the steward's approval; delivery and AI-agent risk are periodic inputs; key-person dependency is an aggregate input); the event scenario names an AI-agent incident |
| pt-073 | knowledge-catalog/contracts/tmlu-review.md | Related capabilities row `tmlu-review` precedes `deadlock-escalation` (unfulfilled commitment only, not `requires`, not the other way round) |
| pt-073, bss-118 | knowledge-catalog/capabilities/tmlu-review.md | Source lines only |
| bss-118 | knowledge-catalog/contracts/tmlu-review.md | Guarantee 10: a renegotiation after a held review needs the consensus of the member and the team, is recorded in Responsibilities & TMLUs, and on failure follows mediation by a Coaching & Advice member who steps outside the debate, then Governance, then back to the team |
| bss-118 | knowledge-catalog/specifications/tmlu-review.feature | New scenario "A renegotiation after a held review needs the consensus of the member and the team" |
| pt-073, tech-066 | knowledge-catalog/contracts/deadlock-escalation.md | Related capabilities row `tmlu-review` precedes `deadlock-escalation`; open question 7 settled for a matter still not agreed after it is returned (no second escalation, status quo stands, The Board with each member's position, facilitation may be offered again, every matter) |
| pt-039 | tools/operations/commitment-and-capacity-matching.yaml | `approve-commitment-match` approval: approver stated as "the member concerned" (and the covering member's) with no role id, mode stays ai-led-human-approved; notes reworded |
| pt-039 | knowledge-catalog/contracts/commitment-and-capacity-matching.md | Open question 4 states the approver as "the member concerned" with no role id; source line |
| pt-099 | knowledge-catalog/capabilities/conflict-of-interest-handling.md | Settled points added (candidate stands aside from the decision on their own selection; member whose removal is decided declares, stands aside and is heard first; member's own TMLU not a stake, stays a Proposal; Governance's rule is recorded); open question 3 closed; the code's new wording stated |
| pt-099 | knowledge-catalog/contracts/conflict-of-interest-handling.md | Guarantee 8 added; open question 3 closed |
| pt-099 | knowledge-catalog/specifications/conflict-of-interest-handling.feature | Three new scenarios (candidate, removal, own TMLU); header "Not covered" corrected |
| pt-099 | knowledge-catalog/contracts/member-removal-from-team.md | Error row for `pt.undecided.personal-stake-in-decision` now states the decided rule instead of "Open"; open question 3 closed |
| pt-099 | knowledge-catalog/capabilities/member-removal-from-team.md | Open question 3 closed; source line |
| pt-099, pt-123, pt-124, tech-066 | knowledge-catalog/capabilities/consensus-decision-making.md | Open questions 5 (stake), 6 (delegation), 8 (after "does not fit") and 10 (still no consensus after an escalation) closed by stating the decisions |
| pt-123, pt-124, tech-066 | knowledge-catalog/contracts/consensus-decision-making.md | Open questions 4, 8 and 9 closed by stating the decisions; source lines |
| pt-124 | knowledge-catalog/policies/team-selects-its-own-members.md | Point 3 confirmed: selection always collective, never delegated; only preparing may be delegated; source line |
| pt-124, mgmt-078 | knowledge-catalog/contracts/member-selection-and-hiring.md | Guarantee 9: the applicant record is received by Talent acquisition (`mgmt:subdomain/talent-acquisition`, through `mgmt:capability/new-hire-intake`); source lines |
| pt-124 | knowledge-catalog/capabilities/member-selection-and-hiring.md | Source line only (the entry already said selection is never delegated) |
| mgmt-079, pt-097 | knowledge-catalog/contracts/long-absence-cover.md | Non-return notice comes from Payroll & benefits (fact only), Employment & separation only records it; `pt.undecided.absence-notice-route` row removed (its personal-detail half merged into the existing `pt.not-permitted.leave-administered-outside-the-team` row); open questions 1 and 8 settled |
| mgmt-079, pt-097 | tools/operations/long-absence-cover.yaml | `pt.undecided.absence-notice-route` removed from `propose-cover-plan` and `record-hand-back`; non-return input now from `mgmt:subdomain/payroll-benefits`; open notes reworded |
| mgmt-079, pt-097 | knowledge-catalog/capabilities/long-absence-cover.md | Open question 1 settled; source line |
| pt-074 | knowledge-catalog/capabilities/member-departure-handling.md | Open question 2: stage 5 of `bss:journey/person-access-lifecycle` no longer uses the capability; source line |
| pt-074 | knowledge-catalog/contracts/member-departure-handling.md | Open question 2 likewise; source line |
| pt-063 | knowledge-catalog/capabilities/vacancy-definition.md | Opening sentence states the decided wording (role description agreed inside the consensus to open the vacancy, opened within the published procedures once the hire fits, nothing asked of Talent acquisition); open question 2 points to the mode-reason change in Graph changes needed; source line |
| pt-064 | knowledge-catalog/capabilities/work-planning.md | Opening sentence and open question 1 state the widened scope (work from other journeys, mandatory change planning); source line |
| pt-064 | knowledge-catalog/contracts/work-planning.md | Open question 1 closed; source line |
| pt-065 | knowledge-catalog/capabilities/facilitation-and-mediation-requests.md | Team governance liaison line and open question 1 state that any member may ask alone; source line |
| pt-065 | knowledge-catalog/contracts/facilitation-and-mediation-requests.md | Open question 1 points to the notes file for the reworded graph text; source line |
| tech-055 | knowledge-catalog/capabilities/team-decision-record.md | New exception: the team's accepting or declining a Technical Team pilot invitation is recorded in Team decision record and reached in Consensus decision-making (no gate, no obligation) |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-030 | Product Team | Add edge `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting` |
| pt-073 | Product Team | Add edge `pt:capability/tmlu-review` `precedes` `pt:capability/deadlock-escalation` (unfulfilled commitment only; not `requires`; do not draw the edge the other way round) |
| pt-032 | Product Team | (Finance's capability; `pt-finance` carries it, listed here because `team-risk-reporting` now states it) Remove `relates_to` from `pt:capability/financial-risk-reporting` to `mgmt:subdomain/enterprise-risk` and its `precedes` to `mgmt:capability/enterprise-risk-register`; keep the `precedes` edge to `pt:capability/team-risk-reporting` |
| pt-063 | Product Team | `pt:capability/vacancy-definition` `props.mode_reason`: replace "the team approves it before asking for the vacancy to be opened" with "the team agrees it inside its consensus to open the vacancy, which it opens within the published hiring procedures" (wording from Management 1 and 3; the node's description was already reworded). Rest of the text unchanged |
| pt-065 | Product Team | `pt:capability/facilitation-and-mediation-requests` `description`: "Asking Business Support for consensus facilitation, coaching or advice in a disagreement. Every request for help in a disagreement goes through this capability, which checks which steps remain; any member may ask alone, and the Consensus facilitator may also offer it after a failed facilitation. The team and its members stay the ones who settle it." (Proposal wording from Management 11) |
| pt-065 | Product Team | `pt:role/team-governance-liaison` `description`: remove "agreed" so it reads "Responsibility for acting as the team's point of contact for requests and notices that cross into the Management Team's and Business Support's governance channels, carrying out what the team has decided; a member may ask for help in a disagreement alone." (Proposal wording from Management 11) |
| pt-034 | Product Team | `pt:journey/financial-risk-reporting` stage 4 "Recording in the enterprise risk register" becomes "Input to the team's risk report", uses `pt:capability/team-risk-reporting`, roles `pt:role/work-coordinator`, `pt:role/team-finance-steward`; remove the stage's gap; `description` and `outcome` say the risk and the response are an input to the team's one risk report to Enterprise risk (L3; Open point 2). Needs agreement from `pt-finance` (Proposal wording) |
| pt-034 | Product Team | `pt:journey/team-vendor-exit` stage 5 "Report of supplier risk" becomes "Input to the team's risk report": the team's own vendor risk result goes into `pt:capability/team-risk-reporting`, approved by nobody outside the team; roles `pt:role/team-purchasing-coordinator`, `pt:role/work-coordinator`; `mgmt:role/corporate-buyer` and `mgmt:role/enterprise-risk-officer` leave the stage. Needs agreement from `pt-finance` (Proposal wording) |
| mgmt-061 | Management | (`mgmt-risk-compliance` carries it) Stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle`: the Product Team's use is `pt:capability/team-risk-reporting` only; `pt:capability/financial-risk-reporting` leaves the stage |
| pt-074 | Business Support | (`bss-data-management-security` carries it) Stage 5 of `bss:journey/person-access-lifecycle`: remove the use of `pt:capability/member-departure-handling`; use `mgmt:capability/joiner-and-leaver-setup` and `bss:capability/access-revocation`; add edge `pt:capability/member-departure-handling` `precedes` `bss:capability/access-revocation` |

## Error codes needed

| Item | Team | Code | Meaning / action |
| --- | --- | --- | --- |
| pt-097, mgmt-079 | Product Team | `pt.undecided.absence-notice-route` | Retire by the rule of mgmt-099: no Product Team contract or tool design uses it any more (removed from `long-absence-cover` contract and tool design; replaced by `pt.not-permitted.leave-administered-outside-the-team` for personal leave detail; the route is Payroll & benefits to Responsibilities & TMLUs). Keep the row, marked retired with the replacement. No Product Team competency question cites it (grep, 9 December 2026). `tech.undecided.absence-notice-route` is the Technical Team's own code and is not touched |
| pt-099 | Product Team | `pt.undecided.personal-stake-in-decision` | Meaning reworded, not retired: "A member declares a stake particular to them and stands aside; a stake every decider shares is declared and does not stop the decision." Still used by `member-removal-from-team` tool design; the competency questions that cite it (lines 618, 628, 765, 766 of `domain-models/competency-questions.md`) are flagged for retest |
| pt-125 | Product Team | `pt.undecided.tmlu-acceptance-procedure`, `pt.undecided.resolution-before-removal` | Not yet retirable: no Product Team contract or tool design uses them, but Business Support `contracts/tmlu-procedure-guidance.md`, `contracts/disagreement-mediation.md` and `tools/operations/disagreement-mediation.yaml` still cite them (BSS stewards' files). Retire once those stop citing them; competency question lines 401, 556, 587, 956 flagged for retest |

## Context-map links implied

| Item | Team map | Link |
| --- | --- | --- |
| pt-030 | Product Team | Product succession & continuity to Project management: residual key-person dependency, aggregate, no personal data (an input to the team's risk report) |
| pt-031 | Product Team | Team budget & P&L to Project management: "financial risk report, an input to the team's risk report" |
| pt-029 | Product Team | Periodic delivery risk from DevOps to Project management (the decision says "through the existing row": confirm the row exists and carries it) and periodic AI-agent risk from SRE (`pt:capability/production-ai-agent-oversight`) to Project management (no row named; draw it if none exists) |
| pt-097, mgmt-079 | Product Team and Management | Payroll & benefits (Management Team, leave administration) to Responsibilities & TMLUs: fact-only notice of a long absence, of the return, and of a non-return. The row Employment & separation to Responsibilities & TMLUs is not drawn (mgmt-079) |
| mgmt-078, mgmt-096 | Product Team and Management | Candidate screening support (Business Support) to Talent acquisition: the selected person's applicant record (new row, the Management description holds, mgmt-097); Talent acquisition to Membership & hiring: the hire handed over on the first day (mirror rows) |
| pt-021 | Product Team | None: the above-limit contract row is already in the Product Team map (lines 215 and 277) |

## Domain map

Product Team `ontologies/product-team/domain-models/domain-map.md`.

| Item | Change |
| --- | --- |
| pt-123, pt-124 | Open question 7: close 7b (after "does not fit": Budget tracking records a deferral or refusal, a revised draft budget goes to the team's consensus, extra funding is a separate request to Product portfolio management, the vacancy is not opened while the hire does not fit) and 7c (the need's approval sits with the membership role, the role description is agreed inside the consensus to open the vacancy, selection is never delegated, only preparing may be delegated), citing `open-register/FINAL-SET.md` |
| tech-066, pt-116 | Open question 2: add that when a matter returned from an escalation still cannot be agreed there is no second escalation to Governance, nothing is decided for the team, and the matter goes to The Board with each member's position (every matter; Board choice). The criteria for persistent deadlock stay P (pt-117) |
| pt-099 | Where the domain map, or the Product Team and Management hiring notes, say the conflict-of-interest rule is "not recorded anywhere", correct it: the rule is recorded (Product Team "Management other 18" and "Finance 2"; Management "Team Management 10"). Open question 7 text on the member's own TMLU or removal: close it (pt-099) |
| pt-129 | The last Decisions-from-review rows saying knock-on effects are "not yet carried through": left to the main session; no Decisions row edited here |

## Other domains' files

| Item | File and owner | Change |
| --- | --- | --- |
| pt-002 | tools/operations/release-deployment.yaml (`pt-product-development`) | Source of the input "the team's recorded consensus to switch" is `pt:subdomain/consensus-decisions-escalation`, replacing `pt:domain/management` (my answer names me first; the file is Product Development's) |
| pt-032, pt-028, pt-031 | financial-risk-reporting entry, contract, tool design (`pt-finance`) | Remove the edges to Enterprise risk; the financial-risk input stands on the Team finance steward's approval alone; the row Team budget & P&L to Project management |
| pt-034 | pt:journey/team-vendor-exit and pt:journey/financial-risk-reporting (`pt-finance`) | The stage texts in Graph changes needed above |
| pt-123 | operating-budget-planning entry and contract (`pt-finance`); `mgmt:catalog/capability/common-operating-budget-planning` (Management steward) | Close the open questions on what follows "does not fit" (Product Team entry questions 11 to 13, common entry questions 9 to 11) by citing pt-123 |
| tech-055 | Technical `research-method-piloting` contract (`tech-knowledge-engineering`) | Name `pt:capability/team-decision-record` as the Product Team capability that records the team's decision on a pilot invitation (decision reached in `pt:capability/consensus-decision-making`) |
| pt-074 | `bss:journey/person-access-lifecycle` (`bss-data-management-security`) | As in Graph changes needed |
| bss-118 | Business Support `tmlu-negotiation` support entries (`bss-team-management`) | State the same renegotiation route |
| mgmt-061 | `mgmt:journey/enterprise-risk-reporting-cycle` (`mgmt-risk-compliance`) | As in Graph changes needed |
| pt-099 | Management and Product Team hiring review notes; `CLAUDE.md` known gaps (main session) | The statement that the conflict-of-interest rule is "not recorded anywhere" is out of date |

## Open points

| Item | Point |
| --- | --- |
| pt-029 | The decision names the periodic delivery-risk and AI-agent-risk inputs but no typed edge; none is proposed (no edge from `pt:capability/production-ai-agent-oversight` or a DevOps capability to `team-risk-reporting`). What the report holds stays P (mgmt-103) |
| pt-038 | Realization stays a proposal; Data Management & Security still has to review the key-person personal-data flag before any product is chosen; the one enterprise risk register application is Enterprise risk's proposal, which this realization depends on |
| pt-039 | `commitment-and-capacity-matching.yaml` now has `approver: "the member concerned"` and no `approver_role`. The decision says no role id; whether `validate_tools.py` and the template accept an approval block without `approver_role` is for the Technical Team (template) and the steward, who ran no check here |
| pt-099 | Part (c), a member's own TMLU not being a stake, stays a Proposal; the other parts are decided. The legal side of members' interests stays without a source |
| pt-123 | Conflict to check: the decisions of 5 December 2026 say "changing the budget first so that the hire fits" was not chosen, while pt-123 sends a revised draft budget to the team's consensus. I read pt-123 as a later decision about what follows after the result stands (the result still binds and the vacancy is not opened while the hire does not fit); `pt-finance` and the Management steward should confirm |
| tech-066 | The decision settles a matter that still cannot be agreed after a return. It does not say whether the Management Team's outcome on a matter other than a hiring decision binds the team, so `pt.undecided.escalation-outcome-for-other-matters` and `pt.undecided.escalation-procedure-not-defined` stay open |
| pt-101 | Not applied: the two operations named do not need adding. `record-departure-notice` (`member-departure-handling.yaml`) and `record-cover-ended-after-non-return` (`long-absence-cover.yaml`) exist with permissions in `permissions.yaml` under those ids; the register row's names (`receive-departure-notice`, `end-cover-after-non-return`) are stale |
| pt-128, pt-130 | Not applied in full: retesting each Product Team competency question and rewriting the older review notes needs a question-by-question pass. Flags for retest are listed under Error codes needed (lines 401, 556, 587, 618, 628, 765, 766, 956 of `domain-models/competency-questions.md`) |
| pt-129 | Left to the main session, as the register says |
| pt-125 | The retirement of the three codes waits on the Business Support and Technical stewards' files (see Error codes needed); `pt.undecided.ci-rejection-of-stale-documentation` is `pt-product-ontology`'s and is cited by a Technical entry |
| pt-016, pt-036 and other R rows | Not mine or parked: which role records the team's consensus and sends the team risk report, who holds the membership role for the need's approval, and a role id for "a team member as such" stay role questions in Management open question 7 |
