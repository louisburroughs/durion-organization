---
id: mgmt:domain-model/review/open-register-2/apply/pt-management
status: draft
owner: Management Team (Governance)
---

# Second open register apply: Management (Product Team)

Domain agent `pt-management`. Items carried through. From `FINAL-SET.md`: pt2-005 and tech2-048 (my name first), and pt2-017, pt2-024, pt2-036 and pt2-039, which change files my domain owns (`team-risk-reporting`, `consensus-decision-making`, `deadlock-escalation`, `team-decision-record` and the cross-domain contract `consensus-decisions-escalation-to-governance-escalations`). From `register-product-team.md`: the W rows that name me first, pt2-008, pt2-010, pt2-013 and pt2-015. mgmt2-056 (I stand aside) and mgmt2-059 (P, kept open under Management open question 13) change nothing here: `conflict-of-interest-handling` keeps "stays a Proposal" for part (c). The P, R and E items are not answered.

Every catalog file I edited stays `status: draft`. I added `- ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)` to the `sources` of each entry, contract and specification header I changed. A tool design has no `sources` key, so it gets a `# Source:` header comment. I edited no graph, `errors.md`, glossary, log, index, domain map, context map, competency-questions file, diagram or generated file. I had no shell, so I did not run `validate_catalog.py`, `validate_tools.py` or `generate_tools.py`.

Points this register adds: none of my files said "Governance team" (grep of the files changed). None of my files touches the founder roles, a Management TMLU original or Technical Team Management 8. Board answer 8 changes no Product Team file.

No new capability is added in this domain.

## Changed

Paths are relative to `ontologies/product-team/`.

| Item | File | What changed |
| --- | --- | --- |
| pt2-017, pt2-036 | knowledge-catalog/contracts/team-risk-reporting.md | Delivery-risk input comes from `pt:capability/release-planning-and-rollback` by the new row DevOps to Project management, replacing "DevOps, through the existing row". AI-agent risk comes by the row SRE to Project management. Related capabilities gains `release-planning-and-rollback` `precedes` and `production-ai-agent-oversight` `precedes` this capability. Open question 4 records the closure. Sources added. |
| pt2-005 | knowledge-catalog/contracts/team-risk-reporting.md | Vendor-risk input row: in `pt:journey/team-vendor-exit` this is stage 5, "Input to the team's risk report", which no longer uses `mgmt:capability/supplier-risk-and-exit-planning`. |
| pt2-005, pt2-017, pt2-036 | knowledge-catalog/capabilities/team-risk-reporting.md | Delivery and AI-agent inputs now name their capabilities, the row and the `precedes` edges. "Used by" lists the Product Team stages that use the capability: financial-risk-reporting stage 4, and team-vendor-exit stage 5 "Input to the team's risk report", which no longer uses supplier-risk-and-exit-planning. Open question 5 updated. Sources added. |
| pt2-017, pt2-036 | tools/operations/team-risk-reporting.yaml | Delivery-risk input notes on `list-team-risk-inputs` and `propose-team-risk-report` name `release-planning-and-rollback` and the DevOps to Project management row. New open question: both inputs arrive as input facts, not events. Source header added. |
| pt2-039 | knowledge-catalog/contracts/deadlock-escalation.md | Output "The outcome as returned to the team" and guarantee 4: on any matter the outcome is direction that returns the matter to the team, binding only on a reserved matter (Strategy & Governance 6). The `pt.undecided.escalation-outcome-for-other-matters` row is removed. The `pt.declined.escalation-outcome-not-the-teams-decision` row is widened to any escalated matter that is not reserved. Rules enforced and open question 6 are closed by stating the decision. Sources added. |
| pt2-039 | knowledge-catalog/specifications/deadlock-escalation.feature | New scenario "The outcome on a matter other than a hiring decision returns the matter to the team". Header: sources added, and the outcome for other matters and the "still cannot agree after a return" case (tech-066) are taken off the undecided list. |
| pt2-039 | knowledge-catalog/capabilities/deadlock-escalation.md | New exception stating Strategy & Governance 6 and tech-066. The undecided list drops the outcome for other matters. Open questions 5 (settled) and 6 (settled in part, tech-066) updated. Sources added. |
| pt2-039 | tools/operations/deadlock-escalation.yaml | `record-escalation-outcome`: wording, output fact and open note state the decision. `pt.undecided.escalation-outcome-for-other-matters` is removed from its errors. Source header added. |
| pt2-039 | knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md | Required row and Governance's permitted interactions state Strategy & Governance 6. The `escalation-outcome-for-other-matters` error row is removed and the `escalation-outcome-not-the-teams-decision` row is widened. Open question 4 is closed. Sources added. |
| pt2-039, tech2-048 | knowledge-catalog/capabilities/team-decision-record.md | Escalation-outcome exception: the same holds for every matter, binding only on a reserved matter. Pilot exception: `research-method-piloting` reads the accept or decline from this record. Sources added. |
| tech2-048, pt2-039 | knowledge-catalog/contracts/team-decision-record.md | Decision entry readers include `tech:capability/research-method-piloting` for a pilot accept or decline. New guarantee 10 (pilot decision held here, reached in consensus-decision-making, no gate). Open question 10 records what a returned matter is. New open question 11: which context-map row carries the pilot decision. Sources added. |
| tech2-048 | tools/operations/team-decision-record.yaml | `read-team-decision`: when_to_use names the pilot decision, guarantee 10 added, and the open note says no Technical output is listed until a row carries it. Source header added. |
| pt2-024 | knowledge-catalog/contracts/consensus-decision-making.md | The "does not fit" error row's next step now states that a revised draft budget never opens the vacancy in that journey, and that "fits" comes only in a new hiring journey restarted from the need, against the agreed budget then in force. Open question 8 settled. The Q10 citation of the dated "fits" result is kept as a **Proposal**. Sources added. |
| pt2-024 | knowledge-catalog/capabilities/consensus-decision-making.md | "Does not fit" exception: replaced "what the team does next is not recorded" with the decision. Open question 8 extended, with Q10 kept as a Proposal. Sources added. |
| pt2-024 | knowledge-catalog/specifications/consensus-decision-making.feature | New scenario "A revised budget does not open the vacancy in the journey that gave 'does not fit'". Header updated. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt2-036 | Product Team | Add edge `pt:capability/release-planning-and-rollback` `precedes` `pt:capability/team-risk-reporting`, props `basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)"`, `note: "An input to the team's risk report."` (also in `pt-product-development`'s notes: apply once) |
| pt2-036 | Product Team | Add edge `pt:capability/production-ai-agent-oversight` `precedes` `pt:capability/team-risk-reporting`, same `basis` and `note` (apply once) |
| pt2-005 | Product Team | Remove the `uses` edge `pt:journey/team-vendor-exit` to `mgmt:capability/supplier-risk-and-exit-planning` (`props.stage: 5`). Stage 5 keeps `uses` `pt:capability/team-risk-reporting` (already in the graph). Stage 5's name ("Input to the team's risk report") and roles (`pt:role/team-purchasing-coordinator`, `pt:role/work-coordinator`) are already as decided (checked 10 December 2026) |
| pt2-005 | Product Team | `pt:journey/team-vendor-exit` `props.hands_to`: replace "Management: supplier risk and exit planning" with "Management: Enterprise risk, through pt:capability/team-risk-reporting" (wording of `mgmt-shared-operations`) |

## Error codes needed

| Item | Team | Code | Meaning / action |
| --- | --- | --- | --- |
| pt2-039 | Product Team | `pt.undecided.escalation-outcome-for-other-matters` | Retire by the rule of first-register mgmt-099. After this apply no contract or tool design uses it: it was removed from `deadlock-escalation` (contract and tool design) and from `consensus-decisions-escalation-to-governance-escalations` (grep, 10 December 2026). Keep the row, marked retired, with replacement `pt.declined.escalation-outcome-not-the-teams-decision` (Management Strategy & Governance 6). Flag `domain-models/competency-questions.md` line 1116 for retest. |
| pt2-039 | Product Team | `pt.declined.escalation-outcome-not-the-teams-decision` | Widen the meaning: "The outcome of an escalated matter that is not a reserved matter (a hiring decision or any other) is to be recorded or used as the team's decision; the outcome is direction that returns the matter to the team (Management Strategy & Governance 6)." This matches `mgmt.declined.escalation-outcome-not-the-teams-decision`. |
| pt2-008 | Product Team | `pt.undecided.tmlu-acceptance-procedure` | Retire under mgmt-099. No contract or tool design of any team uses it (grep, 10 December 2026; the Business Support side stopped citing it under bss-072). Settled by Product Team Management 8, with Conflict 20 for a renegotiation. Keep the row, marked retired, replacement "none: decided". Competency questions citing it are flagged for retest: Product Team lines 401, 556, 587 and 956; Business Support line 978 is already flagged. |
| pt2-008 | Product Team | `pt.undecided.resolution-before-removal` | Retire under mgmt-099. No contract or tool design cites it as a code it raises; the Business Support `disagreement-mediation` contract, line 68, only says it was retired. Settled by Product Team Management 10. Keep the row, marked retired, replacement "none: decided". Business Support competency line 1431 is already flagged. |
| pt2-008 | Product Team | `pt.undecided.ci-rejection-of-stale-documentation` | `pt-product-ontology`'s code (the register names us both). No contract or tool design uses it; only a Technical capability entry mentions it (`documentation-and-permissions-checks.md`, open question 2). Retirable under mgmt-099 (settled by Product Ontology 8 and 10) if `pt-product-ontology` agrees. Keep the row, marked retired. |

## Context-map links implied

| Item | Team map | Link |
| --- | --- | --- |
| pt2-017 | Product Team | New row (table and `.dot`): DevOps to Project management, "Periodic delivery risk (from release planning and rollback), an input to the team's risk report", source "Open register decision pt-029; open register 2 pt2-017". It sits beside the existing SRE to Project management row (line 113). |
| tech2-048 | Product Team and Technical | No row is named by the decision. Check whether the existing row Knowledge acquisition & practitioner research to Practitioner research methods ("method pilots run in the team's research", Product Team map line 316) carries the team's accept or decline from Consensus decisions & escalation, or whether a row is needed. Listed for `context-map-cartographer`; not applied by me. |

## Domain map

| Item | Change |
| --- | --- |
| pt2-010 | Not applied here: the register says the main session updates the Product Team domain-map rows that still say "knock-on effects not yet carried through", and the apply edits no Decisions rows. |
| pt2-039 | Product Team domain map: wherever it says the Management Team's outcome on a matter other than a hiring decision is open, state Management Strategy & Governance 6 (direction that returns the matter to the team, binding only on a reserved matter). Open question 2, on the criteria for persistent deadlock, stays P (pt2-067). |

## Other domains' files

| Item | File and owner | Change |
| --- | --- | --- |
| pt2-005 | `pt:journey/team-vendor-exit` (home `pt:domain/finance`; `pt-finance`) | As in Graph changes needed. The journey is Finance's; the stage text was mine. |
| pt2-017 | Product Team context map (`context-map-cartographer`) | As in Context-map links implied. |
| pt2-039 | Technical `errors.md` and escalation contracts (`tech-team-management`); Business Support escalation contracts (`bss-team-management`) | The same carry-through of Strategy & Governance 6 on their side. The Business Support `escalation-to-management-team` contract already states it (line 84). |
| pt2-039 | `mgmt:journey/escalated-deadlock-resolution` (`mgmt-strategy-governance`) | Its outcome text, "The matter is resolved, by the team or by the Management Team", reads as if the Management Team resolves a team's matter. Strategy & Governance 6 says the outcome is direction that returns the matter. The decision names no new wording, so this is for the owner to check (see Open points). |
| tech2-048 | Technical `research-method-piloting` contract (`tech-knowledge-engineering`) | It names `pt:capability/team-decision-record` as the record it reads the accept or decline from (FINAL-SET tech2-048). Check that the contract already says so (tech-055). |

## Open points

| Item | Point |
| --- | --- |
| pt2-039 | The final answer also cites Strategy & Governance 7: direct discussion and consensus facilitation come before escalation; any member may escalate once facilitation has failed; a reserved matter is referred, not escalated. Its knock-on names only Strategy & Governance 6, so I did not carry Strategy & Governance 7 into `deadlock-escalation`. Its precondition 2, open questions 3, 4 and 8, and the code `pt.undecided.escalation-procedure-not-defined` (still used in both escalation contracts and `hand-over-escalation`) stay as they are. Whether Strategy & Governance 7 closes them, and lets that code retire, is a carry-through gap to confirm. It changes no stage, owner or outcome. Park it in the Product Team domain map's open questions if not taken up. |
| pt2-039 | No operation in `tools/operations/deadlock-escalation.yaml` records a matter sent to The Board with each member's position (tech-066). The Technical side adds one under tech2-019. No item or W row asks for it on the Product Team side, so none was added. |
| pt2-039 | The outcome text of `mgmt:journey/escalated-deadlock-resolution` (see Other domains' files) needs exact wording from `mgmt-strategy-governance`. |
| pt2-024 | Q10 (the consensus to open the vacancy cites the dated "fits" result) stays a **Proposal**. How long a "fits" result stands is `pt-finance`'s to say. Contract questions 9 to 11 are in `pt-finance`'s `operating-budget-planning` and the Management common entry, not my files. |
| pt2-036 | Not mine: the Proposal to remove `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` and to retire or rewrite `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` needs `mgmt-risk-compliance` (FINAL-SET "Still open", W). |
| pt2-005 | The roles named on stage 5 stay candidate roles; this is a role question (R) under Management open question 13. |
| tech2-048 | No typed edge between `pt:capability/team-decision-record` and `tech:capability/research-method-piloting` is named by the decision, so none is proposed. No context-map row carries the pilot decision from Consensus decisions & escalation (team-decision-record contract, open question 11). |
| pt2-013 | Not applied. `domain-models/competency-questions.md` is a shared team file, and retesting needs a question-by-question pass. Flags to carry: lines 401, 556, 587 and 956 (codes retired under pt2-008); 618, 628, 765 and 766 (`pt.undecided.personal-stake-in-decision`, reworded under pt-099); 1116 (`escalation-outcome-for-other-matters`, retired here). The older review notes that cite old stage numbers or the removed stage 4 of `budget-revision` are not rewritten. |
| pt2-015 | Already done: `access-capabilities.yaml` and `permissions.yaml` already name `record-departure-notice` and `record-cover-ended-after-non-return`. The stale ids `receive-departure-notice` and `end-cover-after-non-return` no longer appear anywhere in `ontologies/product-team/` (grep, 10 December 2026). Nothing to regenerate for this row. |
| pt2-010 | Left to the main session (see Domain map). |
| mgmt2-059 | Kept open (P). `pt:capability/conflict-of-interest-handling` keeps "stays a Proposal" for part (c) until Governance's conflict-of-interest rule says otherwise. |
