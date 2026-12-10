---
id: mgmt:domain-model/review/open-register-2/apply/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Second open register apply: notes of `pt-product-development`

Items carried through: bss2-014 (my side), pt2-011 (for the owner of the file), pt2-017 (my side), pt2-032, pt2-036, pt2-047, pt2-050, pt2-051 and tech2-032 (my side), plus the W rows pt2-043 and pt2-052, which name me first. pt2-041 (R), pt2-044 (P), pt2-045 (E), pt2-046 (D), pt2-048 (P) and pt2-049 (E) are not answered. pt2-022 and pt2-042 were already settled; I corrected two stale "parked" lines they settle. I edited only files of capabilities that are `part_of` DevOps, SRE, Product engineering or Product design & UX. None of my files said "Governance team", and none of the other points this register adds touches my domain. I have no shell, so the checks were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt2-032 | `ontologies/product-team/knowledge-catalog/contracts/plan-service-level-confirmation.md` | The output row's "Kind of fact" now gives what a confirmation holds: the drafted plan; for each service level, the level, whether SRE confirms it can be met and its basis (measured reliability with the period measured, or "the team's recorded target"); approved or declined by the Site reliability engineer; the date. The input and output rows name the route as the `requires` edge, with no context-map row (FINAL-SET pt-052). New guarantee 5. Open questions 1 and 2 closed. Source line added. |
| pt2-032 | `ontologies/product-team/knowledge-catalog/capabilities/plan-service-level-confirmation.md` | The route and the content of a confirmation have moved from "Not settled" to settled under Exceptions. Open questions 1 and 2 closed. Source line added. |
| pt2-032 | `ontologies/product-team/knowledge-catalog/specifications/plan-service-level-confirmation.feature` | New scenario: "A confirmation records each service level with its basis". Header updated: roles and mode are confirmed, and the route and content are decided. |
| pt2-032 | `ontologies/product-team/tools/operations/plan-service-level-confirmation.yaml` | The propose input note names the `requires` edge and no row. The draft output names the fields. The approve output adds the approval and its date. `propose-` and `approve-plan-service-level-confirmation` are now `open: false`, with their notes updated. The events open question is reworded. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md` | Agent-log entries are disposed of here at the end of their retention period. Backup and restore operation covers them only as part of a backup it disposes of, and evidence of disposal goes to `bss:capability/records-disposal`. This is stated in the disposal and evidence output rows, in guarantee 3 and in open question 5. Source line added. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md` | New Exceptions bullet "Agent logs are disposed of here" (Board answer 7). It keeps the `requires` edges and the stage 5 use. Open question 5 updated. Source lines added. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/specifications/production-ai-agent-oversight.feature` | New scenario: "Agent-log entries are disposed of in AI agent oversight, not in backup operation". Header source added. |
| pt2-047 | `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml` | `dispose-agent-action-trail`: `when_not_to_use` and `open_note` state the decision. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/capabilities/backup-and-restore-operation.md` | The disposal exception excludes AI agent action-trail entries, which are disposed of in Production AI agent oversight. This capability covers them only inside a backup it disposes of. Open question 6 closed on that point. Source line added. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/contracts/backup-and-restore-operation.md` | New guarantee 7 (agent-log entries are not disposed of here). Source line added. |
| pt2-047 | `ontologies/product-team/knowledge-catalog/specifications/backup-and-restore-operation.feature` | New scenario: "Agent-log entries are disposed of in AI agent oversight, not here". Header source added. |
| pt2-047 | `ontologies/product-team/tools/operations/backup-and-restore-operation.yaml` | `dispose-product-held-records` `when_not_to_use` points agent-log entries to `dispose-agent-action-trail`. |
| pt2-036 | `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md` | The periodic agent-risk output names the existing row SRE -> Project management (pt-029) and the edge `precedes` `team-risk-reporting`. That edge is added to Related capabilities as not yet in the graph. |
| pt2-036 | `ontologies/product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md` | The Enterprise risk paragraph names the row and the `precedes` edge with its note. An event has no edge. |
| pt2-036 | `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml` | `issue-periodic-agent-risk-input` `open_note`: the stale "No context-map row from SRE to Project management yet" is replaced by the row (pt-029) and the edge (pt2-036). |
| pt2-017, pt2-036 | `ontologies/product-team/knowledge-catalog/contracts/release-planning-and-rollback.md` | New output row "The periodic delivery-risk input" to Project management, on the new row DevOps -> Project management (pt2-017) and the edge `precedes` `team-risk-reporting` (pt2-036). New guarantee 10. Two error rows: one new code and the existing `pt.undecided.delivery-risk-content`. The edge is in Related capabilities as not yet in the graph. New open question 7 (the content is Enterprise risk's policy content). Source lines added. |
| pt2-017, pt2-036 | `ontologies/product-team/knowledge-catalog/capabilities/release-planning-and-rollback.md` | New Exceptions bullet: periodic delivery risk is an input to the team's risk report, from here, on the Delivery engineer's approval. Source lines added. |
| pt2-017, pt2-036 | `ontologies/product-team/knowledge-catalog/specifications/release-planning-and-rollback.feature` | New scenario: "Periodic delivery risk is an input to the team's risk report". Header source added. |
| pt2-017, pt2-036 | `ontologies/product-team/tools/operations/release-planning-and-rollback.yaml` | New command `pt:operation/release-planning-and-rollback/issue-periodic-delivery-risk-input`, modelled on `production-ai-agent-oversight/issue-periodic-agent-risk-input`. Output to `pt:subdomain/project-management`, guarantee 10, `ai_agent: with_person`, approval required `before_effect` by `pt:role/delivery-engineer`. Errors: `pt.not-ready.delivery-risk-input-not-approved` (new) and `pt.undecided.delivery-risk-content`. `open: true` (content and frequency are policy content). |
| pt2-050 | `ontologies/product-team/knowledge-catalog/contracts/imposed-change-assessment.md` | The output row names the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Evolution 3). Open question 1 closed: no new row; Product Development holds the entry set. Source line added. |
| pt2-050 | `ontologies/product-team/knowledge-catalog/capabilities/imposed-change-assessment.md` | The row moved from "Not settled" to Exceptions. Open question 1 closed. Source line added. |
| pt2-050 | `ontologies/product-team/tools/operations/imposed-change-assessment.yaml` | The `record-imposed-change-assessment` `open_note` now cites only open question 2, with the row decided. The events open question is reworded. |
| pt2-051 | `ontologies/product-team/knowledge-catalog/capabilities/vendor-data-recovery.md` | Used by: stage 4 of `pt:journey/team-vendor-exit`, alongside `bss:capability/contract-ending-and-transfer-support` and in place of `customer-environment-and-data-migration`. Open question 1 closed. Source line added. |
| pt2-051 | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md` | Related capabilities and open question 1 state the stage 4 use. Source line added. |
| pt2-043 (W), pt2-042 | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md` | Open question 2 said "parked". It now says the accountable role was answered on 9 December 2026 (Delivery engineer, a candidate). Source line (register pt2-043) added. |
| pt2-043 (W), pt2-042, pt2-041 | `ontologies/product-team/knowledge-catalog/contracts/go-live-readiness-check.md` | Open question 1 said "parked". The accountable role is answered (Site reliability engineer, a candidate); the approver stays a role question (pt2-041, R). Source line added. The rest of the W row was already done in the first register's apply (entries, specifications, contracts and tool designs for `go-live-readiness-check` and `vendor-data-recovery` exist). `marketing-material-compliance-check` is `pt-go-to-market`'s. |
| bss2-014 | `ontologies/product-team/knowledge-catalog/capabilities/usability-testing.md` | The research-repository exception adds that the product research repository is not the restricted research store. They are two stores, each with one named holder. Source line added. |
| bss2-014 | `ontologies/product-team/knowledge-catalog/contracts/usability-testing.md` | The same sentence in the session-material input row. Source line added. |
| tech2-032 | `ontologies/product-team/knowledge-catalog/capabilities/delivery-pipeline-operation.md` | New Exceptions bullet: the contract compatibility check reaches the team only on the row "pipeline tooling, CI checks", DevOps takes it into the pipeline, and its results stay inside the team. Who runs it is a role question. Source line added. |
| pt2-052 (W) | `ontologies/product-team/knowledge-catalog/contracts/release-planning-and-rollback.md` | Open question 5 said the Product Ontology 10, 11 and 14 rows were not checked. It now cites both rows, found in the Product Team context map. Source line (register pt2-052) added. |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml`.

| Item | Change |
| --- | --- |
| pt2-036 | Add edge `from: pt:capability/production-ai-agent-oversight`, `to: pt:capability/team-risk-reporting`, `type: precedes`, `props: {basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)", note: "An input to the team's risk report."}`. |
| pt2-036 | Add edge `from: pt:capability/release-planning-and-rollback`, `to: pt:capability/team-risk-reporting`, `type: precedes`, `props: {basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)", note: "An input to the team's risk report."}`. |
| pt2-051 | Add edge `from: pt:journey/team-vendor-exit`, `to: pt:capability/vendor-data-recovery`, `type: uses`, `props: {stage: 4}`. |
| pt2-051 | Remove edge `from: pt:journey/team-vendor-exit`, `to: pt:capability/customer-environment-and-data-migration`, `type: uses`, `props: {stage: 4}` (graph line about 18163). Checked: `customer-environment-and-data-migration` is still used by `pt:journey/customer-onboarding` and `pt:journey/customer-environment-setup`. |

## Error codes needed

| Item | Code | Meaning | Used by |
| --- | --- | --- | --- |
| pt2-017, pt2-036 | `pt.not-ready.delivery-risk-input-not-approved` | The periodic delivery-risk input is to go to Project management and the Delivery engineer has not approved it. Nothing goes to Project management. Retry: yes, after approval. Caller next: take the drafted input to the Delivery engineer. | `pt:catalog/contract/release-planning-and-rollback`; `release-planning-and-rollback.yaml` (`issue-periodic-delivery-risk-input`) |
| pt2-017, pt2-036 | `pt.undecided.delivery-risk-content` (existing; widen the "Used by" column) | Add `pt:catalog/contract/release-planning-and-rollback` to its users. What delivery risk holds is Enterprise risk's policy content (mgmt-103). | as before, plus release-planning-and-rollback |

## Context-map links implied

| Item | Map | Row |
| --- | --- | --- |
| pt2-017 | Product Team `context-map.md`, section 1, and `diagrams/subdomain-connections.dot` | Add "DevOps -> Project management: Periodic delivery risk (from release planning and rollback), an input to the team's risk report", source "Open register decision pt-029; open register 2, pt2-017". It mirrors the SRE row at line 113. |
| pt2-032 | Product Team `context-map.md` | Remove the row "SRE -> Pricing & subscriptions: Confirmation that a plan's service levels can be delivered" (Go-to-Market 6). FINAL-SET pt-052 and pt2-032 say no such row: the link is the `requires` edge. Update counts and `alt` text. |
| pt2-050 | Product Team `context-map.md`, line 95 | Add "open register pt-053" to the source column of "Product engineering -> Product roadmap & improvement: Assessment of an imposed change". |
| pt2-052 (W) | Product Team `context-map.md` | Checked; nothing to draw. Product Ontology 11 (line 106, pre-release report) and Product Ontology 14 (line 109, rollback notice) are present. Architecture & Standards 2 is line 337 ("Architecture decision records the team chooses to share", Product engineering to the Technical Team). Data Management & Security 6 was applied in the first register (stage2-context-maps, bss-057). Optional: add "Product Ontology 10" to line 106's source, as the decision covers both. |
| tech2-032 | Product Team and Technical maps | None. The row "pipeline tooling, CI checks" already carries the check; no row is drawn from API documentation & contract tooling. |

## Domain map

| Item | Change |
| --- | --- |
| pt2-036 | Add to the Product Team domain map's open questions, as the final set parks it: "`pt:capability/release-deployment` still `relates_to` `mgmt:subdomain/enterprise-risk` ('destination of delivery risk'), and `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` still exists, although delivery risk now reaches Enterprise risk only inside the team's risk report (pt-029; open register 2, pt2-017 and pt2-036). Proposal (`pt-product-development`): remove the edge and retire or rewrite the contract, as pt-032 did for `financial-risk-reporting`. Needs `mgmt-risk-compliance`. It changes no journey stage, owner or outcome." |

## Other domains' files

| Item | Owner | File | Change |
| --- | --- | --- | --- |
| pt2-011 | `pt-management` (capability `part_of` `pt:subdomain/consensus-decisions-escalation`); Product Team steward | `ontologies/product-team/knowledge-catalog/contracts/emergency-referral-and-response.md` | Not yet done (checked 10 December 2026). (1) Input row "The closure" (line 40): From becomes "Enterprise risk (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`)", needed "when Enterprise risk closes the emergency". (2) Guarantee 8 (line 67) adds "until the emergency is closed; at closure the binding decisions stop prevailing and the incident is the Incident coordinator's again". (3) Delete the error row citing `mgmt.undecided.emergency-closure` (line 83), with no replacement code. (4) Close open question 5 (line 125) by stating this. Add the FINAL-SET (pt2-011) source line. |
| pt2-011 | same | `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml` | In `record-management-answer`: remove `mgmt.undecided.emergency-closure` from `errors` (line 152), and remove "and how closure is learned" and open question 5 from its `open_note`. |
| pt2-011 | `mgmt-risk-compliance` | `mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination` | The closure row is still marked "Open". Word it "Enterprise risk closes the emergency ... and tells the team over the row Product Teams – Enterprise risk (emergency declaration and coordination out)". The final set records this as not resolved. Retire `mgmt.undecided.emergency-closure` under first-register mgmt-099 once no contract or tool design uses it. |
| bss2-014 | Product Team steward | `ontologies/product-team/knowledge-catalog/glossary.md`, term "Product research repository" (line 475) | Drop the sentence "Whether the team's restricted store for research personal data is this repository stays open." Contract open question 7 of `research-privacy-safeguards` was closed by `pt-product-ontology` (its notes). |
| pt2-017 | `pt-management` | `team-risk-reporting` entry, contract and tool design | Already done: the contract input row and open question 4 name `release-planning-and-rollback` and the new row. Nothing left. |
| pt2-036 | Product Team steward | `ontologies/product-team/knowledge-catalog/glossary.md`, term "Delivery risk" (line 288) | It still says delivery risk is "reported from DevOps to Enterprise risk". Add that its periodic part reaches Enterprise risk inside the team's risk report, from Release planning and rollback (pt-029, pt2-036). Leave the rest until the parked Proposal is taken up. |
| pt2-051 | `pt-finance` (journey owner) | `pt:journey/team-vendor-exit` in the graph | Only the `uses` edge above. The stage's roles already include `pt:role/delivery-engineer`. |

## Open points

| Item | Point |
| --- | --- |
| pt2-036 | The Proposal on `release-deployment`'s `relates_to` `mgmt:subdomain/enterprise-risk` and `devops-to-enterprise-risk-delivery-risk` is parked (see Domain map). Until it is taken up, `release-deployment`'s "Delivery risk" output row, its open question 2 and `report-delivery-risk` in `release-deployment.yaml` stand unchanged. The new periodic input from Release planning and rollback runs beside them. |
| pt2-017, pt2-036 | What the periodic delivery-risk input holds and how often it is sent is Enterprise risk's policy content (mgmt-103), not answered. Who approves it (the Delivery engineer, as the accountable role) is a candidate role. |
| pt2-032 | Where the team's own reliability targets are recorded stays open (Reliability monitoring, open question 2). The approver is a candidate role. |
| pt2-047 | No retention period is published for AI agent logs, and what evidence of disposal holds is not described. Both are policy content (pt2-048, P). The outside law on disposal (pt2-049, E) is not in the RAG. |
| pt2-051 | The typed edge `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` (graph line about 27191) rests only on stage order in this journey ("Stage 3 before stage 4 ... weak"). Once stage 4 no longer uses that capability, the edge has no basis. Whether it is removed, or redrawn to `vendor-data-recovery`, is not named by the decision, so it is not applied here. Product Team steward with `pt-finance`. |
| pt2-050 | What an imposed-change assessment holds stays open (contract open question 2). Whether the assessment needs an event is not decided. |
| pt2-043 (W), pt2-041 | The approving roles of `go-live-readiness-check` and `vendor-data-recovery`, and who besides the Site reliability engineer approves an agent's return to full service, are role questions, parked. Realization of the new tool designs is for Component sourcing (pt2-061, W, owned by `pt-customer-experience` first). |
| tech2-032 | Who runs the contract compatibility check in the team is a role question, parked. The Technical files (`contract-compatibility-checking` entry, contract and tool design) are `tech-delivery-practices-tooling`'s. |
| pt2-044, pt2-045, pt2-046, pt2-048, pt2-049 | P, E and D items, not answered. |
