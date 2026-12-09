---
id: mgmt:domain-model/review/open-register/apply/tech-ai-agent-engineering
status: draft
owner: Management Team (Governance)
---

# Open register apply: tech-ai-agent-engineering

Items: tech-039, tech-040, tech-041, tech-052, tech-071 (decisions) and the W rows tech-026, tech-030, tech-031, tech-032, tech-034, tech-038 (those naming this agent). Paths relative to `ontologies/technical/`. All files keep `status: draft`. No shell was available: `validate_catalog.py` and `validate_tools.py` were not run, and `generate_tools.py` must be run for the new operations file. P, R and E items (tech-086 to tech-088, tech-093, tech-097) were left open.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| tech-039 | knowledge-catalog/capabilities/agent-tooling-fault-notification.md; contracts/agent-tooling-fault-notification.md | No new capability: open question 2 closed (the correction is the existing journey `tech:journey/agent-tooling-fault-correction`); source line added |
| tech-040 | knowledge-catalog/capabilities/ambiguity-criteria-writing.md (new) | Entry for the candidate capability Ambiguity criteria writing; role and mode marked as Proposals |
| tech-040 | knowledge-catalog/specifications/ambiguity-criteria-writing.feature (new) | 4 scenarios |
| tech-040 | knowledge-catalog/contracts/ambiguity-criteria-writing.md (new) | Capability contract: inputs, outputs, 3 preconditions, 4 guarantees, error behaviour, related edges |
| tech-040 | tools/operations/ambiguity-criteria-writing.yaml (new) | Tool design: propose (ai-led, approval before effect), decline, read; realization proposed `build`, not reviewed by Component sourcing |
| tech-040, tech-041, tech-071 | knowledge-catalog/capabilities/ambiguity-detection.md | Open question 1 closed as to where the criteria are written; open question 2 states that the missed-ambiguity test applies to this capability only and the journey stage added after stage 4; "Used by" and sources updated |
| tech-040, tech-041, tech-071 | knowledge-catalog/contracts/ambiguity-detection.md | Related-capabilities row `requires` Ambiguity criteria writing; open questions 1 and 2 updated; sources |
| tech-041 | knowledge-catalog/specifications/ambiguity-detection.feature | Scenario added: the missed-ambiguity test applies to this method only; header source |
| tech-040, tech-041 | tools/operations/ambiguity-detection.yaml | Criteria input note points to the new capability; approve op states the test applies to this method only |
| tech-041 | knowledge-catalog/capabilities/agent-led-domain-research.md; rule-proposal-for-stewards.md; agent-conducted-practitioner-interviews.md | Section "Trial and test": trial (sandbox, or pilot) applies; no missed-ambiguity test is invented; source line |
| tech-052 | knowledge-catalog/capabilities/mcp-tool-catalog-generation.md; contracts/mcp-tool-catalog-generation.md; tools/operations/mcp-tool-catalog-generation.yaml | Referral row decided (to Security operations & incident response) and a second hand-over (to Identity & access management); both marked "to be drawn"; the earlier "Data Management & Security" subdomain wording corrected in the contract; source line |
| tech-026 | domain-models/competency-questions.md (the question at the "consent recording" gap); domain-models/reviews/practitioner-research-method-release.md | Citation of the retired code replaced by `tech.not-ready.agent-interview-method-not-piloted`; question flagged for retest |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| tech-040 | Technical | Add node `tech:capability/ambiguity-criteria-writing`, type `Capability`, label "Ambiguity criteria writing", description "Writes the criteria by which a domain agent recognizes a term or rule as ambiguous or as conflicting with another, before a version of the ambiguity-detection method is designed.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-led-human-approved`, `props.provider: in-house`, `props.mode_reason: "AI drafts the criteria; a role holder approves them before Domain agent methods uses them."`, `sources: ["tech:catalog/capability/ambiguity-criteria-writing", "tech:catalog/contract/ambiguity-criteria-writing"]` |
| tech-040 | Technical | Add edge `tech:capability/ambiguity-criteria-writing` `part_of` `tech:subdomain/ontology-engineering-methods` |
| tech-040 | Technical | Add edge `tech:capability/ambiguity-criteria-writing` `owned_by` `tech:role/ontology-methodologist` (Proposal) |
| tech-040 | Technical | Add edge `tech:role/agent-methods-engineer` `relates_to` `tech:capability/ambiguity-criteria-writing` (contributing, Proposal) |
| tech-040 | Technical | Add edge `tech:capability/ambiguity-detection` `requires` `tech:capability/ambiguity-criteria-writing` (the "Ontology methodologist relates_to ambiguity-detection for criteria" edge stays) |
| tech-040 | Technical | Add edge `tech:capability/ambiguity-criteria-writing` `requires` `tech:capability/domain-modeling-and-context-mapping-method` (proposed in the contract; drop if the steward prefers) |
| tech-040 | Technical | Add specification node `tech:specification/ambiguity-criteria-writing` (source `tech:catalog/specification/ambiguity-criteria-writing`) and contract node `tech:contract/ambiguity-criteria-writing` (source `tech:catalog/contract/ambiguity-criteria-writing`), with `documented_by` edges, modelled on `tech:specification/ambiguity-detection` and `tech:contract/ambiguity-detection` |
| tech-040 | Technical | `tech:journey/domain-agent-method-release` stage 2 ("Alignment with the knowledge-engineering lifecycle"): add `uses` `tech:capability/ambiguity-criteria-writing` |
| tech-071 (4), tech-041 | Technical | `tech:journey/domain-agent-method-release`: after stage 4 insert a stage "Missed-ambiguity test of the ambiguity-detection method" (roles `tech:role/agent-methods-engineer`, `tech:role/ontology-methodologist`; Proposal wording), `uses` `tech:capability/ambiguity-detection`; the approval of a version waits on it; reword the gap of the former stage 5 ("Check that stewards, not agents, decide meaning") to: "The trial in the sandbox (stage 4) tries each of the four domain agent method capabilities; the missed-ambiguity test applies to ambiguity detection only; no test is invented for research or rule proposal." Stage numbers after 4 shift by one |
| tech-071 (1) | Technical | `tech:journey/off-boarding-automation-release`: after stage 4 "Check against privacy requirements for data return and deletion" insert "Validation beyond the originating team" (`uses` `tech:capability/cross-context-validation`) and "Reuse readiness, licence check and component intake" (`uses` `tech:capability/reuse-readiness-assessment`, `tech:capability/vendor-and-licence-assessment`, `tech:capability/component-intake`); keep "Release and documentation for Product Teams"; append "Documentation and adoption support" (`uses` `tech:capability/adoption-documentation`, `tech:capability/component-adoption-support`) before "Fitting into the product's off-boarding steps". Written as the hand-off into the innovation path (generalize, validate, package), not a second route (condition of `tech-experimentation-innovation`). Roles: Proposal wording |
| tech-071 (2) | Technical | `tech:journey/generator-fault-correction` stage 2 ("Referral of a security effect to security operations"): gap becomes "Whether an over-granting mapping is a security incident is decided by Business Support's Security operations & incident response on triage; the Technical Team only refers it (AAE 3). The classification rule is not recorded." (classification rule stays policy content, P) |
| tech-071 (3) | Technical | `tech:journey/agent-evaluation-tooling-release` stage 1: name becomes "Intake of the criteria the Product Team supplies"; remove the `uses` `tech:capability/agent-requirements-drafting` at that stage |
| tech-039 | Technical | `tech:journey/agent-incident-learning` stage 4 ("Correction of tooling and notice to adopters"): rename to "Hand-over of a confirmed fault to the correction of agent tooling" and keep `hands_to` `agent-tooling-fault-correction` (the journey `tech:journey/agent-tooling-fault-correction` already exists); no new capability node |
| tech-034 (W) | Technical | `tech:journey/agent-incident-learning` stage 2 ("Sharing of the findings with the Technical Team"): replace the gap "No capability carries ... the innovation intake is the nearest route." with a stage that uses `tech:capability/incident-practice-guidance` (Delivery Practices & Tooling 3 and 7: the lesson goes directly into Incident practice guidance; Product Team innovation intake leaves the route); the move of the findings to Automation & agent tooling stays a gap (no row). Needs agreement from `tech-delivery-practices-tooling`, who owns the decision. The id `tech:capability/incident-practice-guidance` is as named in the contract text; the steward checks it exists |
| tech-034 (W) | Technical | `tech:journey/delivery-tooling-fault-response` stage 3 (E&I 4): not applied by this agent; the decision belongs to `tech-experimentation-innovation` and `tech-delivery-practices-tooling` and names no exact change for this domain |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| tech-040 | Technical | `tech.not-found.ambiguity-criteria-not-found` | Criteria are to be approved, declined or read and none exist |
| tech-040 | Technical | `tech.declined.ambiguity-criteria-not-accepted` | The Ontology methodologist finds drafted criteria decide meaning or cannot be used; the draft does not stand |
| tech-040 | Technical | `tech.declined.outside-ambiguity-criteria-writing` | The capability is asked to detect or resolve an ambiguity, run a domain agent or bind a team to the criteria |
| tech-040 | Technical | `tech.not-ready.ambiguity-criteria-not-written` | Exists (from AAE 10); now also raised on reading criteria that are not yet approved |
| tech-040 | Technical | `tech.undecided.ambiguity-criteria-not-defined` | Retire by the mgmt-099 rule: replaced by `tech.not-ready.ambiguity-criteria-not-written`; the contract `ambiguity-detection.md` names it only as the replaced code; the Technical competency question at line 1740 of `competency-questions.md` cites it and is to be flagged for retest |
| tech-026 | Technical | `tech.undecided.agent-interview-method-pilot-before-offer-not-decided` | Retire: replaced by `tech.not-ready.agent-interview-method-not-piloted` (to be confirmed defined in `errors.md`); keep the row marked retired once Management's `steward-survey-sources.md` (line 2196) and `survey-knock-on/tech-ai-agent-engineering.md` no longer cite it, or keep it with a retest flag as the rule allows; the Technical citations are updated above |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| tech-052 (1) | Technical, MCP tool generation | Business Support, Security operations & incident response | Referral of a mapping that grants more than permissions.yaml allows | Customer-supplier. Draw in both maps; replaces the earlier "Data Management & Security (subdomain to be confirmed)" wording of AAE 3 |
| tech-052 (2) | Technical, MCP tool generation | Business Support, Identity & access management | `permissions.yaml` and the access capabilities | Customer-supplier. Draw in both maps; needs agreement from `bss-data-management-security` |
| tech-040 | Technical, Ontology engineering methods | Technical, Domain agent methods | Ambiguity criteria (existing row "knowledge-engineering method") | No new row; the criteria travel on the existing row |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| tech-039, tech-040, tech-041, tech-052, tech-071 | Technical | Nothing in the domain map's open questions is named by these items; no row to change. Decisions-from-review rows are not changed |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-040 | tech-knowledge-engineering | Ontology engineering methods catalog and `domain-models/competency-questions.md` | Agree the new capability in its subdomain; its entry, specification, contract and tool design are written under the Technical catalog by this agent |
| tech-040 | knowledge-steward (Technical) | `knowledge-catalog/contracts/errors.md` | Add the three new codes above and retire the two codes by the mgmt-099 rule |
| tech-026 | knowledge-steward (Management) | `ontologies/management/domain-models/reviews/steward-survey-sources.md` line 2196 | Update the citation of the retired code so the code can be retired |
| tech-032 (W) | knowledge-steward (Technical) | `tools/permissions.yaml`, `tools/access-capabilities.yaml` | Write descriptions and mark `described: true` for the TODO rows of this domain: permissions of `agent-action-trail-tooling` (hand-over-trail-tooling-for-monitoring, withdraw-agent-action-trail-tooling-approval), `agent-evaluation-tooling` (withdraw-agent-evaluation-tooling-approval), `agent-framework-evaluation` (record-framework-recommendation), `agent-tooling-from-methods` (withdraw-method-tooling-approval), `customer-off-boarding-automation-tooling` (withdraw-off-boarding-tools-approval), `mcp-tool-catalog-generation` (check-generator-permission-mapping, withdraw-generator-approval) and `model-integration` (withdraw-model-integration-approval), and the TODO access capabilities for them; not written here because the two files are shared and assembled |
| tech-052 | context-map-cartographer | Technical and Business Support context maps and diagrams | The two rows above |
| tech-071 | tech-experimentation-innovation | `tech:journey/off-boarding-automation-release` | Confirms change (1) is the hand-off into the innovation path |
| tech-071 | bss-data-management-security | `tech:journey/generator-fault-correction` stage 2 | Confirms the gap wording (the classification rule stays policy content) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-030 (W) | None of the contracts named in the row with a placeholder code belongs to this domain's capabilities (they are Experimentation & Innovation, Delivery, Team Management and Talent Development files); nothing to change here |
| tech-031 (W) | `check-generator-permission-mapping` is already in `permissions.yaml` and its operation exists in `mcp-tool-catalog-generation.yaml`; the row names no operation of this domain still missing |
| tech-038 (W) | The 72 unconsumed events can only be listed from a `validate_tools.py` run; no shell was available, so no consuming operation or mirrored event id was added. Where the other side needs a row, tech-052 now settles the two missing rows |
| tech-034 (W) | The stage change for `tech:journey/delivery-tooling-fault-response` is not this domain's; the stage 2 change needs the agreement of `tech-delivery-practices-tooling` and the existence of the capability id named |
| tech-093, tech-088, tech-087, tech-086, tech-097 | P and R items, left open: the content of the ambiguity criteria and the missed-ambiguity test, the permission-mapping standard, the sandbox data policy, the use-beyond-origin number, who judges a licence |
| tech-040 | The new capability's realization (`build`) is a proposal of this agent, not reviewed by Component sourcing |
