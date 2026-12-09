---
id: mgmt:domain-model/review/open-register/apply/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Open register apply: notes of `pt-product-development`

Items carried through: pt-002, pt-010 (glossary only), pt-014, pt-029 (my part), pt-042 (W), pt-043, pt-046, pt-052, pt-053, pt-054, bss-037, bss-039, tech-074, tech-075 (agreement given; no file of mine named). W rows pt-094 and pt-095 name context-map work for the cartographer. The P, R and E items were not answered. I have no shell; the checks were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt-002 | `ontologies/product-team/tools/operations/release-deployment.yaml` | Source of "the team's recorded consensus to switch" is `pt:subdomain/consensus-decisions-escalation`, replacing `pt:domain/management`. |
| pt-002 | `ontologies/product-team/knowledge-catalog/contracts/release-deployment.md` | The same source named in the inputs table; source line added. |
| pt-014 | `ontologies/product-team/tools/operations/sandbox-environment-provisioning.yaml` | Flag on sandbox data: set false only after Privacy & data protection records the data set as synthetic or fully de-identified, repeated when the source changes; masked data stays true unless that review says de-identified; until the legal test is recorded only synthetic data may be set false. Open note updated. |
| pt-014 | `ontologies/product-team/tools/operations/automated-testing.yaml` | The same rule for the test-data input and the open question. |
| pt-014 | `ontologies/product-team/knowledge-catalog/contracts/sandbox-environment-provisioning.md` | The same rule in the "Data for the sandbox" input; source line added. The research repository's flag stays true (`usability-testing.yaml` already has it true; unchanged). |
| pt-042, pt-043 | `ontologies/product-team/knowledge-catalog/capabilities/go-live-readiness-check.md` | New entry written from Product Development 6; mode AI-led and human-approved, secondary deterministic, provider in-house. |
| pt-042, pt-043 | `ontologies/product-team/knowledge-catalog/specifications/go-live-readiness-check.feature` | New specification (7 scenarios). |
| pt-042, pt-043 | `ontologies/product-team/knowledge-catalog/contracts/go-live-readiness-check.md` | New contract (4 preconditions, 5 guarantees). |
| pt-043 | `ontologies/product-team/tools/operations/go-live-readiness-check.yaml` | New tool design: `propose-go-live`, `approve-go-live`, `decline-go-live`, `read-go-live-check`; approver `pt:role/site-reliability-engineer` marked as a Proposal; realization not decided. |
| pt-043 | `ontologies/product-team/knowledge-catalog/capabilities/recovery-exercising.md` | Open question 1: the go-live check is now the capability `go-live-readiness-check`; source line added. |
| pt-043 | `ontologies/product-team/knowledge-catalog/contracts/recovery-exercising.md` | Open question 1 names the capability and its contract; source line added. |
| pt-046, bss-037 | `ontologies/product-team/knowledge-catalog/capabilities/vendor-data-recovery.md` | New entry; stays in DevOps; mode AI-led and human-approved, secondary deterministic, provider in-house; receiving end of the Legal 11 row from Contract ending and transfer support. |
| pt-046, bss-037 | `ontologies/product-team/knowledge-catalog/specifications/vendor-data-recovery.feature` | New specification (6 scenarios). |
| pt-046, bss-037 | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md` | New contract (3 preconditions, 4 guarantees). |
| pt-046 | `ontologies/product-team/tools/operations/vendor-data-recovery.yaml` | New tool design: propose, approve, decline, read; approver `pt:role/delivery-engineer` a Proposal. |
| bss-037, pt-046 | `ontologies/product-team/knowledge-catalog/capabilities/customer-environment-and-data-migration.md` | Open question 1 partly settled: recovery of a leaving vendor's data is Vendor data recovery, not this capability widened; whether this one moves the data into the replacement stays open. |
| bss-037, pt-046 | `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` | The same, in open question 1; source line added. |
| pt-052 | `ontologies/product-team/knowledge-catalog/capabilities/plan-service-level-confirmation.md` | New entry in SRE. Mode (AI-led and human-approved, secondary deterministic), provider in-house and roles are Proposals; the register fixes the capability, its place and its edge. |
| pt-052 | `ontologies/product-team/knowledge-catalog/specifications/plan-service-level-confirmation.feature` | New specification (6 scenarios): confirmation on measurements, or on the team's recorded targets where there are none. |
| pt-052 | `ontologies/product-team/knowledge-catalog/contracts/plan-service-level-confirmation.md` | New contract (2 preconditions, 4 guarantees). |
| pt-052 | `ontologies/product-team/tools/operations/plan-service-level-confirmation.yaml` | New tool design: propose, approve, decline, read. |
| pt-053 | `ontologies/product-team/knowledge-catalog/capabilities/imposed-change-assessment.md` | New entry in Product engineering; mode AI-assisted, provider in-house (my part of the answer). |
| pt-053 | `ontologies/product-team/knowledge-catalog/specifications/imposed-change-assessment.feature` | New specification (5 scenarios). |
| pt-053 | `ontologies/product-team/knowledge-catalog/contracts/imposed-change-assessment.md` | New contract (2 preconditions, 3 guarantees); edge `requires` `change-impact-tracing` reported. |
| pt-053 | `ontologies/product-team/tools/operations/imposed-change-assessment.yaml` | New tool design: propose (AI with a person), record, read; no approval blocks (AI-assisted). |
| bss-039, pt-054 | `ontologies/product-team/knowledge-catalog/capabilities/live-product-maintenance.md` | Disposal of product records removed (now in Backup and restore operation); model change notice confirmed here, "provisional" dropped; open question 1 closed; sources added. |
| bss-039, pt-054 | `ontologies/product-team/knowledge-catalog/specifications/live-product-maintenance.feature` | Three disposal scenarios replaced by one pointing to Backup and restore operation; header comments and sources updated. |
| bss-039, pt-054 | `ontologies/product-team/knowledge-catalog/contracts/live-product-maintenance.md` | Disposal inputs, outputs, preconditions 2 to 4, guarantees 3 to 5 and their error rows marked moved or removed (numbers kept); open questions 1 to 4 and 7 settled or moved; open question 8 added (pt-054). |
| bss-039, pt-054 | `ontologies/product-team/tools/operations/live-product-maintenance.yaml` | Operation `dispose-product-held-records` removed; approve, decline and read no longer name disposals; preconditions and guarantees renumbered to what remains. |
| bss-039 | `ontologies/product-team/knowledge-catalog/capabilities/backup-and-restore-operation.md` | Widened: disposes of product records held in production, including backups, to the retention schedule after a fresh check for legal holds; closed customer's data stays in Customer environment closure; open question 6 added; sources added (bss-039, bss-059). |
| bss-039 | `ontologies/product-team/knowledge-catalog/specifications/backup-and-restore-operation.feature` | Four scenarios added (disposal after a fresh hold check; hold found keeps the records; no assumed period; closed customer's data not disposed of here). |
| bss-039 | `ontologies/product-team/knowledge-catalog/contracts/backup-and-restore-operation.md` | Output, precondition 5, guarantee 6, three error rows (existing codes) and open question 7 added. |
| bss-039 | `ontologies/product-team/tools/operations/backup-and-restore-operation.yaml` | New operation `dispose-product-held-records` (verb dispose; approval before effect by `pt:role/delivery-engineer`, a Proposal); `dispose-backup` unchanged. |
| pt-029 | `ontologies/product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md` | Periodic AI-agent risk input goes to the team's risk report through Project management; an event keeps its own route to Enterprise risk. |
| pt-029 | `ontologies/product-team/knowledge-catalog/specifications/production-ai-agent-oversight.feature` | Scenario "The agent's risk joins the team's periodic risk report" added. |
| pt-029 | `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md` | Output row and guarantee 11 added; guarantee 6 narrowed to the event report. |
| pt-029 | `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml` | Operation `issue-periodic-agent-risk-input` added (approval before effect by the Site reliability engineer); `issue-agent-risk-report` unchanged (event route). |
| tech-074 | `ontologies/product-team/knowledge-catalog/capabilities/reliability-monitoring.md` | The SRE row's ends stated: Technical Reliability & observability practices; Product Team SRE only, two-way; DevOps uses the "pipeline tooling, CI checks" row. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-043 | product-team | Node `pt:capability/go-live-readiness-check` (exists): add `props.mode: ai-led-human-approved`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason: "The checks run automatically (the recovery rehearsal has passed, monitoring works); a role approves the go-live."` (Proposal wording). Owner role not added (R, pt-044, parked). |
| pt-046 | product-team | Node `pt:capability/vendor-data-recovery` (exists, stays `part_of` `pt:subdomain/devops`): add `props.mode: ai-led-human-approved`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason: "The export and transfer are scripted and AI maps the data; a role approves the result before the team leaves the vendor."` (Proposal wording). Owner role not added (R, pt-047, parked). |
| pt-052 | product-team | Add node `pt:capability/plan-service-level-confirmation`, type Capability, label "Plan service level confirmation", description "Confirms, before the team agrees a plan, that the service levels the plan offers can be kept, on measured reliability or, where there are none, on the team's recorded targets.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-led-human-approved` (Proposal), `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason: "AI compares each service level a drafted plan offers with measured reliability and the team's recorded targets; a role confirms, because a plan that promises what cannot be kept breaks promises to customers."` |
| pt-052 | product-team | Add edge `pt:capability/plan-service-level-confirmation` `part_of` `pt:subdomain/sre`. |
| pt-052 | product-team | Add edge `pt:capability/plan-service-level-confirmation` `owned_by` `pt:role/site-reliability-engineer` (Proposal; the role exists). |
| pt-052 | product-team | Add edge `pt:capability/plan-and-subscription-design` `requires` `pt:capability/plan-service-level-confirmation` (props.basis: FINAL-SET.md pt-052). No SRE to Pricing & subscriptions row. |
| pt-053 | product-team | Add node `pt:capability/imposed-change-assessment`, type Capability, label "Imposed change assessment", description "Assesses what an imposed change (a mandatory cross-team change, a retired standard, or an AI model changing or ending) does to the product, with any binding date, and reports it to Roadmap prioritization.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-assisted`, `props.provider: in-house`, `props.mode_reason: "AI helps read the imposed change against the product's code and dependencies; a person writes and records the assessment."` |
| pt-053 | product-team | Add edge `pt:capability/imposed-change-assessment` `part_of` `pt:subdomain/product-engineering`. |
| pt-053 | product-team | Add edge `pt:capability/imposed-change-assessment` `requires` `pt:capability/change-impact-tracing`. |
| pt-053 | product-team | `pt-product-evolution` adds `owned_by` `pt:role/product-engineer`, `precedes` `pt:capability/roadmap-prioritization` and the use of `pt:capability/production-ai-agent-oversight` at stage 2 (their notes); listed here so the steward applies them once. |
| pt-053 | product-team | In `pt:journey/external-change-into-roadmap`: replace the `uses` edge to `pt:capability/change-impact-tracing` at `props.stage: 2` by a `uses` edge to `pt:capability/imposed-change-assessment` at `props.stage: 2`. |
| pt-043, pt-046, pt-052, pt-053 | product-team | Add `Document` nodes `pt:specification/<slug>` and `pt:contract/<slug>` for the slugs `go-live-readiness-check`, `vendor-data-recovery`, `plan-service-level-confirmation` and `imposed-change-assessment`, each capability `documented_by` its two; and the capability entries' graph nodes in the catalog front matter already name the capability ids. |
| bss-039 | product-team | Remove edges `pt:capability/live-product-maintenance` `requires` `bss:capability/retention-schedule-management`; `requires` `bss:capability/legal-hold-handling`; `parallel_with` `pt:capability/production-ai-agent-oversight` (they were drawn for the disposal now moved). Add edges `pt:capability/backup-and-restore-operation` `requires` `bss:capability/retention-schedule-management` and `requires` `bss:capability/legal-hold-handling`. Whether `production-ai-agent-oversight` keeps its own two `requires` edges is open (see Open points). |
| bss-039 | business-support | In `bss:journey/retention-and-disposal-cycle`, stage 5: replace the `uses` edge to `pt:capability/live-product-maintenance` by one to `pt:capability/backup-and-restore-operation` (Business Support's steward; the edge is in their graph). |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| pt-043 | pt | `pt.not-ready.go-live-targets-not-recorded` | The product is to serve its first customers, no backup and recovery requirements are approved and the team has recorded no targets; nothing to check against. Raised by `go-live-readiness-check`. |
| pt-043 | pt | `pt.not-ready.go-live-not-approved` | A go-live is to take effect and the approving role has not approved it. The product does not serve its first customers. |
| pt-043 | pt | `pt.declined.go-live-not-accepted` | The approving role declined the drafted go-live; it does not stand. |
| pt-043 | pt | `pt.not-found.go-live-check-not-found` | A go-live check result was looked for and none exists. |
| pt-046 | pt | `pt.not-ready.vendor-data-return-terms-not-received` | A recovery is to be drafted and what the vendor's contract obliges on data return has not been passed to DevOps. No recovery is drafted. |
| pt-046 | pt | `pt.not-ready.vendor-data-recovery-not-approved` | The data is to be taken as recovered and the role has not approved the result. |
| pt-046 | pt | `pt.declined.vendor-data-recovery-not-accepted` | The role declined the drafted recovery result; it does not stand. |
| pt-046 | pt | `pt.not-found.vendor-data-recovery-not-found` | A recovery or its result was looked for and none exists. |
| pt-052 | pt | `pt.not-ready.plan-service-level-confirmation-not-approved` | A plan's service level confirmation is to count and the Site reliability engineer has not approved it. |
| pt-052 | pt | `pt.declined.plan-service-level-confirmation-not-accepted` | The role declined the drafted confirmation; the plan is not the product's plan. |
| pt-052 | pt | `pt.not-found.plan-service-level-confirmation-not-found` | A confirmation was looked for and none exists. |
| pt-053 | pt | `pt.not-found.imposed-change-not-found` | An assessment was asked for and no imposed change is recorded. |
| pt-053 | pt | `pt.not-found.imposed-change-assessment-not-found` | An assessment was looked for and none was recorded. |
| bss-039 | pt | `pt.undecided.product-records-disposal-capability` | Retire by the mgmt-099 rule: no contract or tool design uses it any longer (replacement: the decision names `pt:capability/backup-and-restore-operation`); keep the row, marked retired, citing `FINAL-SET.md` (bss-039). Flag for retest the competency question that cites it (`domain-models/competency-questions.md`). |
| pt-043 | pt | `pt.undecided.go-live-without-met-recovery-rehearsal` | Retire by the mgmt-099 rule: no contract or tool design uses it (replacement: `pt.not-ready.go-live-recovery-rehearsal-not-passed`, `pt.not-ready.go-live-monitoring-not-working` and the new go-live codes); keep the row, marked retired; flag the competency question citing it for retest. |
| bss-039 | pt | `pt.not-ready.product-records-retention-period-not-passed`, `pt.declined.product-records-under-legal-hold`, `pt.undecided.product-records-retention-period` | Not new: in `errors.md` change "raised by" from `live-product-maintenance` to `backup-and-restore-operation` (the code `pt.undecided.product-records-retention-period` is also used by `production-ai-agent-oversight`). |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-037 | Business Support, Contract support (capability Contract ending and transfer support, Legal 11) | Product Team, DevOps | What the vendor contract obliges on the return of data | Customer-supplier (check the existing Legal 11 row; the receiving end is DevOps) |
| tech-074 | Technical, Reliability & observability practices | Product Team, SRE (only) | "reliability and observability practices & tooling", renamed and made two-way; DevOps has no end of this row and the route by which DevOps capacity planning reaches the practices (through this row and "pipeline tooling, CI checks") is stated | Customer-supplier, two-way. Rename and make two-way the existing row in both maps. I agree to the Product Team's end. |
| tech-075 | Product Team, DevOps | Technical, Reliability & observability practices (release and roll-back practice) | Lessons from release incidents back, on the existing "pipeline tooling, CI checks" row marked two-way | Two-way. `pt-product-development` gives the agreement the decision asks for. |
| bss-059 | Business Support, Records management & retention | Product Team, DevOps and Product design & UX | Hold notice and retention schedule (list of holders per team, not one link per record). SRE's sandboxes need no row | Customer-supplier / published constraint |
| bss-060 | Business Support, Data governance & stewardship | Product Team, DevOps | Data governance for customer data inside the product (the Product Team owns it); product ontologies are not a target | Customer-supplier |
| pt-029 | Product Team, SRE (`production-ai-agent-oversight`) | Product Team, Project management | Periodic AI-agent risk input to the team's risk report; DevOps already reaches Project management through the existing row | Inside one domain boundary: between Product Development and Product Management, so an agreed message |
| pt-053 | Product Team, Product engineering | Product Team, Product roadmap & improvement | The assessment of an imposed change (Roadmap prioritization, open question 9) | Between domains, an agreed message; check for an existing row first |
| pt-094 (W) | Product Team, Product engineering (customer contact through onboarding) | Customers' systems / Customer onboarding & education | The customer-contact row Product Development 9 and 10 fix | Not applied by me: the cartographer draws it; I do not know the exact decision text beyond the register row. |
| pt-095 (W) | Product Team (rows implied by Data Management & Security 6, Architecture & Standards 2, Product Ontology 10, 11 and 14) | Technical and Business Support subdomains | Check and draw the rows the decisions fix | A&S 2: the row Product engineering to Architecture decision practice exists (tech-051). The other four were not checked by me; any with no named Technical or Business Support subdomain moves to T. |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| pt-043, pt-042 | product-team | Product Development open points 6 and 11 on the go-live readiness check: the capability `go-live-readiness-check` now has an entry, specification, contract and tool design; mode AI-led and human-approved, secondary deterministic, provider in-house. Accountable role stays a role question (pt-044). |
| pt-046, bss-037 | product-team | Where `vendor-data-recovery` sits: it stays in DevOps; the Legal 11 row ends in DevOps. Close the "which subdomain recovers a vendor's data" open point; the accountable role stays a role question (pt-047). |
| pt-014 | product-team | Product Development 15 open point on the personal-data flags of test and sandbox data: a flag is set false only after Privacy & data protection records a review; masked data stays true unless the review says it is de-identified; until the legal test is recorded only synthetic data may be set false; the research repository's flag stays true. The legal test is evidence (E) and stays open. |
| bss-039 | product-team | Product Development open point on which Product Team capability disposes of product records: `backup-and-restore-operation` (DevOps). Text that says Live product maintenance may dispose of records states an old position. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-010 | `pt-product-development` (glossary, a shared file) | `ontologies/product-team/knowledge-catalog/glossary.md` | Add the term "product research repository", held by Product design & UX, described once in `research-privacy-safeguards` (no entry of its own). I did not edit the glossary. |
| pt-010 | `pt-product-ontology` | `research-privacy-safeguards` entry, specification, contract | Describe the store once and close entry open question 7 and contract open question 8 (decision pt-010 and conflict 24); no catalog entry of its own. |
| pt-052 | `pt-go-to-market` | `plan-and-subscription-design` entry, contract (precondition 3, open question 2), tool design (input "SRE's confirmation", open note) | The confirmation is given by `plan-service-level-confirmation` in SRE; the graph edge `requires` is added; close open question 2; no SRE to Pricing & subscriptions row. |
| pt-053 | `pt-product-evolution` | `roadmap-prioritization` contract (input "The assessment of an imposed change", open question 9) and `pt:journey/external-change-into-roadmap` | Name `pt:capability/imposed-change-assessment` as the capability that makes the assessment; owner, edge to Roadmap prioritization and the `production-ai-agent-oversight` use are theirs. |
| pt-053 | `pt-product-ontology` | `change-impact-tracing` entry, open question 1 and "Used by" row for `pt:journey/external-change-into-roadmap` | The Product engineering capability that replaces it at stage 2 is now named: `imposed-change-assessment`. |
| bss-037 | `pt-finance` | `team-vendor-management` contract guarantee 8; `team-vendor-exit-planning` | "The capability that recovers the data" is `pt:capability/vendor-data-recovery`. |
| bss-037 | `bss-legal` | Contract of Legal 11 / `contract-ending-and-transfer-support` | The receiving end is Product Team DevOps (`vendor-data-recovery`). |
| bss-039 | `bss-data-management-security` | `records-disposal` and `legal-hold-handling` contracts; `bss:journey/retention-and-disposal-cycle` stage 5 | The named Product Team capability is `pt:capability/backup-and-restore-operation`; stage 5 should use it in place of `live-product-maintenance`. |
| pt-029 | `pt-management` | `team-risk-reporting` entry and contract | A periodic input from `production-ai-agent-oversight` (through Project management) joins the team's risk report; an event keeps its own route. |
| tech-074, tech-075 | `tech-delivery-practices-tooling` | `reliability-observability` row in the Technical map | The SRE end is Product Team SRE only, two-way; release-incident lessons on the "pipeline tooling, CI checks" row; `pt-product-development` agrees. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt-044, pt-047, pt-105 | Role questions (R): accountable and approving roles of `go-live-readiness-check` and `vendor-data-recovery`, and who besides the Site reliability engineer approves an agent's return to service, stay parked in the Management domain map's open questions. The approver roles in the new tool designs are marked as Proposals. |
| pt-011, pt-013, pt-014 (legal test) | Policy content (retention periods, safeguards, what counts as masked) and evidence (accessibility and participant-protection law, which states, de-identification test) stay open for their owners. |
| pt-043 | Realization proposals for the four new tool designs come from Component sourcing; all are marked `not_decided`. |
| pt-052 | The decision fixes the capability, its place and the edge. Mode, provider and roles are my Proposals, not decided. How the confirmation reaches Pricing & subscriptions is open (no row, option B not chosen). |
| bss-039 | `production-ai-agent-oversight` also disposes of AI agent log entries and keeps its own `requires` edges and a stage 5 `uses` at `bss:journey/retention-and-disposal-cycle`; the decision names `backup-and-restore-operation` for product records held in production but does not say whether agent logs are covered. Left as it was. Evidence of disposal, the approved disposal method, the retention periods and the outside law on deleting customer data (US federal and the states involved, Canada) remain open. |
| pt-029 | The decision says the input is sent "through Project management" and names no edge type between `production-ai-agent-oversight` and `team-risk-reporting`; no edge was proposed. What the periodic report holds is Enterprise risk's policy content (P, mgmt-103). |
| pt-053 | The row that carries the assessment to Product roadmap & improvement is not recorded; `production-ai-agent-oversight` use at stage 2 is `pt-product-evolution`'s. |
| bss-037 | The `uses` edge from `pt:journey/team-vendor-exit` stage 4 to `vendor-data-recovery` is not decided by the register (the stage uses `customer-environment-and-data-migration`); `pt-finance` owns the journey. |
| pt-094, pt-095 | Context-map rows for the cartographer; I did not draw them, and four of the five decisions in pt-095 were not checked. |
| pt-128, pt-130 | Name `pt-management` first; not mine. Competency questions that cite the two retired codes (`pt.undecided.product-records-disposal-capability`, `pt.undecided.go-live-without-met-recovery-rehearsal`) need a retest. |
