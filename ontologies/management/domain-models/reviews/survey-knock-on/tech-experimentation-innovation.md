---
id: mgmt:domain-model/review/survey-knock-on/tech-experimentation-innovation
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Experimentation & Innovation (Technical Team)

Decisions carried through: Experimentation & Innovation 1 to 15 in `ontologies/technical/domain-models/decisions-steward-survey.md`. Rows "other 16" to "other 18" say "Same as" and are carried by the other question; "other 19" and "other 20" belong to other domains. All catalog files keep `status: draft`; mode and provider are as the graph has them. New error codes are written in the contracts as plain text, "Code to be defined (proposed in the survey knock-on notes)", so that `validate_catalog.py` does not fail before `errors.md` has them. The validators could not be run in this pass (no shell was available); the edits were checked by hand against the rules the brief names.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| E&I 1 | `ontologies/technical/knowledge-catalog/{capabilities,contracts}/sandbox-upkeep.md`, `specifications/sandbox-upkeep.feature`, `ontologies/technical/tools/operations/sandbox-upkeep.yaml` | Upkeep limits are agreed by the Technical Team's consensus on a proposal from Tools-development sandboxes, inside Business Support's security policies and the risk appetite, with a person reviewing afterwards; records still to be kept move to a Technical Team record store under Records management & retention's rules before a sandbox is retired. Contract: new output, precondition 5 rewritten, guarantees 7 and 8, error rows reworded. Spec: 2 scenarios. Ops: limits input from `tech:subdomain/consensus-decisions-escalation`; withdraw operation outputs the records (`to: open`); guarantee 8 on the unattended operations |
| E&I 2 | `innovation-adoption-register` (entry, contract, specification, tool design) | The team where an innovation started is sent an adoption report on the existing "innovations discovered locally" link. Contract: input "The origin team", output "An adoption report to the origin team", precondition 5, guarantee 9, open question 6. Spec: 1 scenario. Ops: hand-over operation outputs to `pt:subdomain/local-innovation` |
| E&I 3, 4, 5 | `adopter-fault-notification` (entry, contract, specification, tool design) | One owner per item: packaged innovations outside the maintained reusable set here; other Technical Team tooling to the subdomain that supplied it; a security-relevant finding once to Vulnerability tracking. Contract: output "A security-relevant finding" to Security operations & incident response, precondition 1 and guarantee 6 rewritten, guarantees 8 and 9, two undecided error rows removed. Spec: 3 scenarios. Ops: two undecided codes removed; approve operation outputs to `bss:subdomain/security-operations-incident-response` |
| E&I 6 | `adoption-support` (entry, contract, specification, tool design) | Demonstrates tools and methods only; every demonstration needs Packaging & dissemination's confirmation that it honestly shows the value. Contract: input "The honesty confirmation", precondition 5, guarantee 5, two "Code to be defined" rows. Spec: first scenario amended, 2 new. Ops: record-demonstration takes the confirmation from `tech:subdomain/packaging-dissemination` |
| E&I 7 | `innovation-packaging` (entry, contract, specification, tool design) | A packaged innovation goes towards a standard only through the pattern catalog, once proven in use. Entry exception; contract guarantee 6 and a "Code to be defined" row; 1 scenario; approve operation's `when_not_to_use` and guarantees |
| E&I 8 | `cross-team-migration-method` (entry, contract, specification, tool design) | The method is offered; only the change by the date binds. It is supplied only after a judged trial; a declined trial means it is revised, not supplied. Contract: input "The judged trial of the method", precondition 4, guarantees 5 and 6, binding-undecided row removed, related edge now `requires` Technology transfer experiments. Spec: scenario 1 amended, 3 new. Ops: issue operation takes the judged trial; `tech.undecided.migration-method-binding-on-teams` replaced by `tech.not-ready.migration-method-not-tried` |
| E&I 8, 9 | `technology-transfer-experiments` (entry, contract, specification, tool design) | A method for a mandatory change is tried before it is supplied; the ontology measure is a product's catalog and graph before the transfer, so a trial on a sample is not shown as preserving it. Contract guarantee 5, measure error row reworded, related edge to `requires`. Spec: 1 scenario. Ops: approve-trial-result guarantees and note |
| E&I 4, 8, 9 | `technology-transfer-support` (entry, contract, specification, tool design) | The method is offered and a team may make the change its own way (entry open question 4 closed); the Product Team runs its own ontology check, with tooling and help on request; a change that failed because of tooling is helped here and the fault goes to the supplier. Contract: 2 inputs, guarantees 6 and 7, binding-undecided row replaced by a declined row (`tech.declined.outside-technology-transfer-support`). Spec: 3 scenarios. Ops: 2 inputs, guarantees, `tech.undecided.migration-method-binding-on-teams` removed |
| E&I 9, 10 | `portability-pattern-capture` (entry, contract, specification, tool design) | A pattern is offered for the pattern catalog only once generalized beyond one team and used in a product; marked "ontology check missing" until the measure is in use. Contract: inputs "The generalized pattern" and "Use in a product", precondition 4, guarantees 4 and 5, `tech.undecided.pattern-generalization-before-approval` row replaced by a "Code to be defined" row, related edge `requires` Innovation generalization. Spec: 2 scenarios. Ops: approve operation takes the two inputs; retired code removed |
| E&I 11 | `research-partnership-coordination` (entry, contract, specification, tool design) | A university graduates are hired from is a separate kind of party, handled in Talent Development (entry open question 1 closed). Contract: graduate input and output removed, guarantee 6, graduate error row now `tech.declined.not-a-research-partner`. Spec: 1 scenario. Ops: graduate input and output and `tech.undecided.graduate-source-exchange-not-defined` removed from record-partner-exchange |
| E&I 12, 13 | `research-agenda-setting` (entry, contract, specification, tool design) | A reserved share of capacity for scouted work the researcher may use alone; a failed consensus on a new agenda leaves the previous agenda standing, then facilitation, then Governance, which returns the matter to the team; an MCP specification change is not a scouting signal. Contract: 2 inputs, precondition 4 rewritten, guarantees 5 to 7, 3 error rows, open question 7. Entry: 3 exceptions, open questions 1 and 6 updated, new open question 9. Spec: 3 scenarios. Ops: hand-over operation widened to the reserved share; record-agreed operation takes facilitation and escalation; list operation declines MCP changes |
| E&I 14 | `product-team-innovation-intake` (entry, contract, specification, tool design) | A local trial is optional, runs in the Product Team's own sandbox, and the write-up carries its result (entry open question 4 closed). Contract: trial-result input now "when a trial was run", guarantee 6, declined row widened. Spec: 1 scenario. Ops: input `required: conditional`, guarantee 6 |
| E&I 15 | `cross-context-validation` (entry, contract, specification, tool design) | Agent tooling is checked for still leaving meaning to human stewards in other teams' contexts (guideline rule 5). Contract guarantee 6, a "Code to be defined" row, rule listed. Spec: 1 scenario. Ops: guarantees and note |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| E&I 3 | Technical | Remove `tech:journey/delivery-tooling-fault-response` `uses` `tech:capability/adopter-fault-notification` (stage 3): a fault in delivery tooling goes to the subdomain that supplied it (applied) |
| E&I 3 | Technical | Remove `tech:journey/ontology-quality-tool-fault` `uses` `tech:capability/adopter-fault-notification` (stage 3), for the same reason (applied) |
| E&I 8 | Technical | Remove `tech:capability/technology-transfer-experiments` `parallel_with` `tech:capability/cross-team-migration-method`; add `tech:capability/cross-team-migration-method` `requires` `tech:capability/technology-transfer-experiments` (applied) |
| E&I 8 | Technical | `tech:capability/cross-team-migration-method`: the mode reason states that teams must follow the method; reword to "the method is offered; only the change by the fixed date binds" (mode unchanged) (applied) |
| E&I 8 | Technical | `tech:journey/shared-vendor-reselection`: add `uses` `tech:capability/technology-transfer-experiments` at a stage before stage 5 (where `tech:capability/cross-team-migration-method` is used) (not applied: the row says only "a stage before stage 5" and names no stage) (not applied: the row says only "a stage before stage 5" and names no stage) |
| E&I 8 | Management | `mgmt:journey/mandatory-cross-team-change`: add `uses` `tech:capability/technology-transfer-experiments` at a stage before the stage that uses `tech:capability/cross-team-migration-method` (applied: Management graph) |
| E&I 7 | Technical | `tech:journey/innovation-packaging-and-release` (stage 7): add `tech:capability/pattern-catalog-curation` `precedes` `tech:capability/standards-proposal-drafting`; replace `tech:capability/adoption-support` `precedes` `tech:capability/standards-proposal-drafting` with `tech:capability/adoption-support` `precedes` `tech:capability/pattern-catalog-curation` (applied: `pattern-catalog-curation` `precedes` `standards-proposal-drafting` was already in the graph) |
| E&I 10 | Technical | Add `tech:capability/portability-pattern-capture` `requires` `tech:capability/innovation-generalization` (applied) |
| E&I 11 | Technical | Remove `tech:journey/graduate-intake` `uses` `tech:capability/research-partnership-coordination` (stage 4); the stage's feedback is Talent Development's (not applied: conflicts with the Talent Development row (E&I11, TD11) on the same use: this row removes it, that row keeps it where a recorded research partnership exists; the graph is unchanged until the two teams agree) (not applied: conflicts with the Talent Development row (E&I11, TD11) on the same use: this row removes it, that row keeps it where a recorded research partnership exists; the graph is unchanged until the two teams agree) |
| E&I 13 | Technical | Remove `tech:journey/technology-scouting-to-experiment` `uses` `tech:capability/mcp-specification-tracking` (stage 1); `tech:journey/mcp-specification-change-uptake` keeps it (applied) |
| E&I 12 | Technical | `tech:journey/research-agenda-cycle` stage 4: add `uses` `bss:capability/consensus-facilitation` and `uses` `mgmt:capability/escalated-deadlock-resolution` (after `tech:capability/consensus-decision-making`, when consensus fails) (applied: both uses marked optional: they apply only when consensus fails) |
| E&I 5 | Technical | `tech:capability/adopter-fault-notification`: add `relates_to` `bss:subdomain/security-operations-incident-response` ("destination of security-relevant findings, once, to Vulnerability tracking") (applied) |
| E&I 2 | Technical | `tech:capability/innovation-adoption-register`: add `relates_to` `pt:subdomain/local-innovation` ("destination of the adoption report to the origin team"), if not already present (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| E&I 1 | Technical | `tech.undecided.sandbox-upkeep-limits-not-set` (reword) | The limits are decided to be agreed by the team's consensus; what is undecided is only their content until agreed (applied) |
| E&I 1 | Technical | `tech.undecided.sandbox-records-on-retirement` (reword) | Records move to a Technical Team record store; undecided is only which subdomain keeps the store (applied) |
| E&I 3, 4 | Technical | `tech.undecided.adopter-fault-security-referral` (retire) | Settled by E&I 5: a security-relevant finding goes once to Vulnerability tracking (not applied: tech.undecided.adopter-fault-security-referral is still used in competency-questions.md) |
| E&I 3 | Technical | `tech.undecided.adopter-fault-warning-and-component-advisory-overlap` (retire) | Settled by E&I 3: one owner per item (not applied: tech.undecided.adopter-fault-warning-and-component-advisory-overlap is still used in competency-questions.md) |
| E&I 6 | Technical | `tech.not-ready.demonstration-not-confirmed-honest` (new, proposed) | A demonstration is to be given or recorded and Packaging & dissemination has not confirmed it honestly shows the value (applied) |
| E&I 6 | Technical | `tech.declined.architecture-demonstrated-elsewhere` (new, proposed) | Adoption support is asked to demonstrate a reference architecture; that is demonstrated in Architecture & Standards (applied) |
| E&I 7 | Technical | `tech.declined.packaging-drafts-no-standard-proposal` (new, proposed) | Packaging is asked to propose a packaged innovation as a standard directly; it goes only through the pattern catalog once proven in use (applied) |
| E&I 8 | Technical | `tech.undecided.migration-method-binding-on-teams` (retire) | Settled: the method is offered; only the change by the date binds (not applied: tech.undecided.migration-method-binding-on-teams is still used in competency-questions.md, technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md, technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md) |
| E&I 8 | Technical | `tech.declined.migration-method-trial-declined` (new, proposed) | The method's trial was declined; the method is revised, not supplied (applied) |
| E&I 8 | Technical | `tech.declined.migration-method-offered-not-required` (new, proposed) | The method is asked to be made binding on a team; it is offered only (applied) |
| E&I 9 | Technical | `tech.undecided.ontology-preservation-measure-not-defined` (reword) | The measure is decided (a product's catalog and graph before the transfer); undecided is how it applies to a trial or pattern on a sample application with no product catalog (applied) |
| E&I 10 | Technical | `tech.undecided.pattern-generalization-before-approval` (retire) | Settled by E&I 10 (not applied: tech.undecided.pattern-generalization-before-approval is still used in competency-questions.md) |
| E&I 10 | Technical | `tech.not-ready.portability-pattern-not-generalized` (new, proposed) | A pattern is to be offered for the pattern catalog and has not been generalized beyond one team or used in a product (applied) |
| E&I 11 | Technical | `tech.undecided.graduate-source-exchange-not-defined` (narrow "Raised by") | No longer raised by Research partnership coordination; whether it stays for Graduate intake is Talent Development's (applied) |
| E&I 12 | Technical | `tech.undecided.topic-selection-outside-agreed-agenda` (reword) | A scouted topic may go on alone within the reserved share; undecided is only the size of the share (policy content) (applied) |
| E&I 12 | Technical | `tech.not-ready.scouted-work-share-used-up` (new, proposed) | A scouted topic is to go on alone and the reserved share is used up, or the topic is not scouted work (applied) |
| E&I 15 | Technical | `tech.not-ready.steward-meaning-check-missing` (new, proposed) | A validation result for agent tooling does not state whether the tooling leaves meaning to human stewards in other teams' contexts (applied) |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| E&I 5 | Technical, Packaging & dissemination | Business Support, Security operations & incident response | Security-relevant findings from adopters' fault reports, once, for Vulnerability tracking | Customer–supplier (Business Support's security policies are a constraint the Technical Team accepts as it is) (applied: technical) (applied: business-support) |
| E&I 2 | Technical, Packaging & dissemination | Product Teams, Local innovation | Adoption report to the team where an innovation started (return message on the row "innovations discovered locally"; the row becomes two-way in both teams' maps) | Open host service (applied: technical) (applied: product-team) |
| E&I 12 | Technical, Consensus decisions & escalation | Business Support, Coaching & Advice | Consensus facilitation when the team's consensus on a research agenda fails (widen the existing hiring-only row) | As the existing row (applied: technical) (applied: business-support) |
| E&I 12 | Technical, Consensus decisions & escalation | Management, Governance | Research-agenda decisions escalated when consensus is still not reached after facilitation; returned to the team (widen the existing hiring-only row) | As the existing row (applied: technical) (applied: management, already present) |
| E&I 9 | Technical, Technology portability & migration methods | Product Teams, Product engineering | Ontology-check tooling and help on request after a transfer (fits within the existing two-way row "technology transfer support"; confirm the wording only) | Open host service (applied: technical, already present) (applied: product-team, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| E&I 8 | Technical | Any text saying every team must follow the method for a mandatory change: the method is offered; only the change by the fixed date binds (applied: the subdomain description now says the method is offered and only the change by the fixed date binds) |
| E&I 11 | Technical | Universities as an external party: a university graduates are hired from is a separate kind of party from a research partner, handled in Talent Development (the "graduate hires" external row stays; it is not a research partnership) (not applied: no domain-map text states the old position (the external party row is in the context map); nothing to change) |
| E&I 12 | Technical | Consensus decisions & escalation: facilitation and escalation apply to a failed research-agenda consensus, not only to hiring (applied: the Consensus decisions & escalation row and the hiring-route decision row now cover a failed research-agenda consensus) |
| E&I 13 | Technical | None in the domain map; the change is in the graph and catalog only (applied: nothing to change in the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| E&I 3 | `tech-delivery-practices-tooling` | Delivery tooling fault capability and `tech:journey/delivery-tooling-fault-response` files | Faults in delivery tooling are warned about by the subdomain that supplied it, not through Adopter fault notification |
| E&I 5 | `tech-delivery-practices-tooling` | Dependency watch tooling files | A security-relevant finding goes once to Vulnerability tracking; no second route |
| E&I 3 | `tech-knowledge-engineering` | Ontology quality tool fault files (`tech:journey/ontology-quality-tool-fault`) | As E&I 3: the supplying subdomain warns adopters (applied) |
| E&I 9 | `tech-knowledge-engineering` | `ontology-coverage-measurement` | The ontology measure is a product's catalog and graph before the transfer; coverage states domain coverage and guide 6 completeness (applied) |
| E&I 3, 7 | `tech-architecture-standards` | `component-advisory-and-withdrawal`, `pattern-catalog-curation`, `standards-proposal-drafting`, the architecture demonstration capability | One owner per item for warnings; a packaged innovation enters standards only through the pattern catalog once proven in use; reference architectures are demonstrated there, not in Adoption support |
| E&I 10 | `tech-architecture-standards` | `pattern-catalog-curation` and the cross-domain contract for the row "portability patterns" | A portability pattern enters only once generalized beyond one team and used in a product, marked "ontology check missing" until the measure is in use (needs agreement) |
| E&I 5 | `bss-data-management-security` | `vulnerability-tracking` | Receives security-relevant findings from Packaging & dissemination, once |
| E&I 2, 14 | `pt-product-evolution` | `local-innovation-trials`, `innovation-sharing` and the receipt of the adoption report | A local trial is optional and runs in the team's own sandbox; the write-up carries its result; the origin team receives an adoption report (applied) |
| E&I 11 | `tech-talent-development` | `graduate-intake` | Feedback to a university graduates are hired from is handled here, not by Research partnership coordination |
| E&I 13 | `tech-ai-agent-engineering` | `mcp-specification-tracking` | Leaves stage 1 of the scouting journey; MCP specification change uptake keeps its own journey |
| E&I 15 | `tech-ai-agent-engineering` | `agent-tooling-from-methods` | Validation will check that the tooling leaves meaning to human stewards in other teams' contexts |
| E&I 12 | `tech-team-management` | `team-work-planning`, `consensus-decision-making` and the escalation capability | The reserved share for scouted work; the previous agenda stands on failed consensus; facilitation and escalation widened beyond hiring |
| E&I 1 | `bss-data-management-security` (Records management & retention) | Retention rules for the Technical Team record store | Records still to be kept from a retired sandbox move to a Technical Team record store under its rules |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| E&I 1 | Which Technical Team subdomain keeps the record store for a retired sandbox's records is not named; the output goes `to: open` |
| E&I 1 | The upkeep limits themselves are not yet agreed by the team |
| E&I 3 | Which capability of Packaging & dissemination corrects or withdraws a packaged innovation outside the maintained reusable set is not named |
| E&I 6 | The role that confirms a demonstration honestly shows the value is not named (parked as a role question) |
| E&I 9 | How the measure applies to a trial or a pattern on a sample application, which has no product catalog, is not said |
| E&I 10 | Which record shows that a pattern has been used in a product is not said; the input is `from: open` |
| E&I 12 | The size of the reserved share is policy content not yet written |
| All | New error codes are proposed above and written in the contracts as "Code to be defined"; no tool design lists them until `errors.md` defines them. No new operations were added, because their permissions would first need to be generated |
| Talent Development other 14 | Concerns Sandbox provisioning (Tools-development sandboxes): a newly placed person joins an existing tools-development sandbox and the request is part of Sandbox provisioning. Not carried through here because it sits in the Talent Development section; the Sandbox provisioning files need it in pass 2 |
| All | `validate_catalog.py` and `validate_tools.py` were not run in this pass (no shell available); run them in pass 2 |

## Pass 2: rows from other domains

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| mgmt-shared-operations | SO4 | `cross-team-migration-method` contract | Already carried (earlier run): the declaration triggers the method; input, precondition 1 and source cite Shared Operations 4. (applied) |
| mgmt-shared-operations | SO10 | Technical Team service offering | Not applied: the row names no Technical subdomain as the party and no file of this domain to change; the cross-domain contract is not written (Shared Operations open point). |
| pt-product-evolution | PE 5 | `innovation-generalization` | Not applied: the decision has the journey report the outcome and credit back to Local innovation, but names no capability that does it; the reply to the origin team stays open (contract open question 2). Adoption reports to the origin team are carried by E&I 2. |
| pt-product-evolution | PE 10 | `product-team-innovation-intake` (entry, contract, source) | Harvest comes before disposal and covers innovations and reusable knowledge, received through intake or the Shared semantic model registry: entry exceptions and open question 3, contract input and open question 3 changed; which route takes which kind stays open. (applied) |
| tech-ai-agent-engineering | AAE12 | `tools-development-sandboxes-are-non-production`, `non-production-isolation`, `sandbox-provisioning` | Already carried (earlier run): no customer or personal data unless Business Support's policy allows it; sources cite AI & Agent Engineering 12. (applied) |
| tech-ai-agent-engineering | AAE9, AAE11 | `adoption-support`, `cross-context-validation`, `innovation-packaging` | Already carried (earlier run): sources cite AI & Agent Engineering 9 and 11. (applied) |
| tech-architecture-standards | A&S 9 | `innovation-adoption-register` | Already carried (earlier run): adoption counts from the shipped-component record (precondition 4, guarantee 10). (applied) |
| tech-architecture-standards | A&S 14 | `cross-team-migration-method` | Already carried (earlier run): method offered, binds only as an approved standard; late-method notice and team's own record (guarantees 5, 7, 8). `migration-method-development` is another subdomain's file and was not edited. (applied) |
| tech-delivery-practices-tooling | DPT 3 | `product-team-innovation-intake` (entry, contract, specification, tool design) | Post-incident findings no longer pass through intake: precondition 2, guarantee 7, declined row, 1 scenario, operation guarantees and note, entry exception and open question 8 changed. Journey stages are the graph steward's. (applied) |
| tech-delivery-practices-tooling | DPT 4 | `cross-context-validation`, `innovation-packaging` | Already carried (earlier run): sources cite Delivery Practices & Tooling 4. (applied) |
| tech-knowledge-engineering | KE4 | `innovation-adoption-register` | Already carried (earlier run): ontology quality tooling is a component in the one register; adoption from the team's own record. (applied) |
| tech-knowledge-engineering | KE8 | `portability-pattern-capture`, `adoption-documentation` | Not applied: KE8 is about piloting interview and observation methods; the row names no change in these files. |
| tech-knowledge-engineering | KE12 | `technology-transfer-support` | Already carried (earlier run): the transfer check waits for release. `portability-pattern-capture` and `adoption-documentation` not changed: the row names no exact change. (applied) |
| tech-talent-development | other 14 | `sandbox-provisioning` (entry, contract, specification, tool design) | Already carried (earlier run): lab-access request, existing sandbox, grant in Identity & access management; the two codes await `errors.md`. (applied) |
| tech-talent-development | TD8 | `practical-experimentation` (entry, contract, specification, tool design) | A learning member joins an experiment only when its researcher agrees to host: input, guarantee 5, "Code to be defined" row, 1 scenario, operation input and guarantee 5 added. (applied) |
| tech-talent-development | TD11, E&I 11 | `research-partnership-coordination` | Already carried in pass 1 (E&I 11): a recorded partnership only; graduate feedback left to Talent Development. (applied) |

Not run: `validate_catalog.py` and `validate_tools.py` (no shell in this run).
