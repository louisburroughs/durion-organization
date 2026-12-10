---
id: mgmt:domain-model/review/open-register-2/apply/tech-ai-agent-engineering
status: draft
owner: Management Team (Governance)
---

# Second open register, apply: `tech-ai-agent-engineering`

Items: `FINAL-SET.md` tech2-001, tech2-002, tech2-004 and tech2-025 (this agent named first) and tech2-034 (this agent's line only: `cross-context-validation`); W rows tech2-027 and tech2-037 of `register-technical.md` (this agent named first). The P and R rows tech2-071, tech2-072, tech2-073, tech2-078 and tech2-082 stay open and were not touched. tech2-024 and tech2-036 name another agent first and are left to it (tech2-024 concerns this domain's `ambiguity-detection` files; see Open points). This domain's capabilities are the 20 `part_of` Domain agent methods, MCP tool generation or Automation & agent tooling; `ambiguity-criteria-writing` (Ontology engineering methods) and `cross-context-validation` (Generalization & validation) are not, so their files are listed under Other domains' files. No file changed here says "Governance team" or touches the founder-hiring, TMLU or superseded-decision points this register adds.

## Changed

| Item | File | Change |
| --- | --- | --- |
| tech2-002 | `ontologies/technical/knowledge-catalog/contracts/ambiguity-detection.md` | Error behaviour: states that `tech.not-ready.ambiguity-criteria-not-written` stays narrow (criteria not written) and that criteria written but not approved are refused by Ambiguity criteria writing with `tech.not-ready.ambiguity-criteria-not-approved` (two codes). Source line added. Tool design already raises only the narrow code; no change there. |
| tech2-025 | `ontologies/technical/knowledge-catalog/contracts/ambiguity-detection.md` | Related capabilities: added that no edge shows the approval waiting on the missed-ambiguity test (draw no edge), with the decision's reason (test and approval both in this capability; wait carried by stage order and guarantee 7 with `tech.not-ready.method-version-not-trialled-and-tested`). Source line added. |
| tech2-004 | `ontologies/technical/knowledge-catalog/contracts/agent-tooling-fault-notification.md` | Open question 1: states the decision (stage 2 gap kept with the agreed wording; stage 2 keeps `incident-practice-guidance`, no use of `pt:capability/innovation-sharing`); the row is not drawn, so `tech.undecided.agent-incident-findings-route` stays. Source line added. |
| tech2-004 | `ontologies/technical/knowledge-catalog/capabilities/agent-tooling-fault-notification.md` | Open question 1: same decision stated; drawing the row is not decided. Source line added. |

## Graph changes needed

| Item | Graph | Change |
| --- | --- | --- |
| tech2-004 | `ontologies/technical/knowledge-graph/graph.yaml` | In `tech:journey/agent-incident-learning`, stage 2 ("Sharing of the findings with the Technical Team"), replace the `gap` text with exactly: "Findings about an AI agent, its tools or its model go into Incident practice guidance (Delivery Practices & Tooling 3). No context-map row carries them from Reliability & observability practices to Automation & agent tooling for the analysis at stage 3." Keep the edge `tech:journey/agent-incident-learning` `uses` `tech:capability/incident-practice-guidance` (stage 2); add no `uses` of `pt:capability/innovation-sharing` (none exists now). Then regenerate the journey map. |
| tech2-001 | `ontologies/technical/knowledge-graph/graph.yaml` | None needed: the edge `tech:capability/ambiguity-criteria-writing` `requires` `tech:capability/domain-modeling-and-context-mapping-method` is not in the graph (checked 10 December 2026), and no other edge is added. Recorded so the steward does not draw it. |
| tech2-025 | `ontologies/technical/knowledge-graph/graph.yaml` | None: draw no edge. |

## Error codes needed

| Item | File | Code | Meaning | Raised by | Retry | Source |
| --- | --- | --- | --- | --- | --- | --- |
| tech2-034 | `ontologies/technical/knowledge-catalog/contracts/errors.md` | `tech.not-ready.agent-tooling-not-used-beyond-origin` | A result is to show agent tooling working beyond its origin and the tooling is not in use beyond its origin team in at least one product; the tooling is not shown to work beyond its origin. (**Proposal** wording, agreed with `tech-experimentation-innovation`; mirrors `tech.not-ready.method-not-used-beyond-origin`.) | `tech:catalog/contract/cross-context-validation` | after change | open-register-2/FINAL-SET.md (tech2-034); Technical decisions-steward-survey (AI & Agent Engineering 11) |
| tech2-002 | `ontologies/technical/knowledge-catalog/contracts/errors.md` | none new | Both codes stay as defined: `tech.not-ready.ambiguity-criteria-not-written` (narrow, raised by `ambiguity-detection`) and `tech.not-ready.ambiguity-criteria-not-approved` (raised by `ambiguity-criteria-writing`). The steward may add `open-register-2/FINAL-SET.md (tech2-002)` to both rows' sources; no meaning changes. | — | — | tech2-002 |

## Context-map links implied

None. (tech2-004 keeps the gap because no row from Reliability & observability practices to Automation & agent tooling exists; the decision does not draw one.)

## Domain map

None.

## Other domains' files

| Item | Owner | File | What |
| --- | --- | --- | --- |
| tech2-034 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/contracts/cross-context-validation.md` (Error behaviour, row "A result is to show agent tooling working beyond its origin ...", line 88) | Replace "Code to be defined (proposed in the survey knock-on notes)" with `tech.not-ready.agent-tooling-not-used-beyond-origin`; add the source line `- ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)`. Add the code to the errors of the operation in `tools/operations/cross-context-validation.yaml` that approves or records a validation result (W row tech2-035). |
| tech2-027 | `tech-architecture-standards` (Component sourcing), then `tech-knowledge-engineering` | `ontologies/technical/tools/operations/ambiguity-criteria-writing.yaml` (`realization`, `realization_note`) | Component sourcing proposes the realization (now "build, unconfirmed", CONFIRMATIONS point 28) and the owner of the file updates `realization_note`. This agent proposes no realization: the capability is Knowledge Engineering's and the sourcing proposal is Component sourcing's. For reference only, the sibling `ambiguity-detection.yaml` carries Component sourcing's proposal "buy, a publishing application". |
| tech2-037 | `pt-product-ontology` | A tool design on `pt:subdomain/knowledge-acquisition-practitioner-research` (none found that reads the methods) | Add a `consumes` mirror for each of `tech:event/agent-led-domain-research/domain-research-method-approved`, `tech:event/ambiguity-detection/ambiguity-detection-method-approved`, `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved` and `tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published` (same id and fact; `cross_domain_contract: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`; counterpart `tech:subdomain/domain-agent-methods`), on the operation that takes in the method. No operation of that subdomain reads the methods now; `pt:operation/domain-agent-scoping/propose-agent-contract` reads "The domain agent methods" but sits in Domain modeling & context mapping, which the row does not reach (its own open question). See Open points. |
| tech2-037 | `pt-customer-experience` or the owner of `pt:capability/customer-environment-closure` (`part_of` `pt:subdomain/devops`) | `ontologies/product-team/tools/operations/customer-environment-closure.yaml` | The operation that reads "The tools that automate off-boarding" from `tech:subdomain/automation-agent-tooling` (`pt:operation/customer-environment-closure/approve-environment-closure`) is the nearest consumer of `tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved`; the event's contract and counterpart name `pt:subdomain/customer-success-accounts`, not DevOps, so the consuming side is for the Product Team owner to settle (see Open points). |
| tech2-037 | owner of `pt:capability/mcp-catalog-generation` (`part_of` `pt:subdomain/contracts-mcp-tool-catalog`) | `ontologies/product-team/tools/operations/mcp-catalog-generation.yaml` | Add a `consumes` mirror of `tech:event/mcp-tool-catalog-generation/generator-version-released` (contract `tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators`; counterpart `tech:subdomain/mcp-tool-generation`) on `pt:operation/mcp-catalog-generation/publish-mcp-tool-catalog`, which reads "The MCP generators" from this subdomain. |
| tech2-037 | `pt-product-development` (`pt:capability/live-product-maintenance`, `part_of` `pt:subdomain/product-engineering`) | `ontologies/product-team/tools/operations/live-product-maintenance.yaml` | Add a `consumes` mirror of `tech:event/model-provider-watch/model-change-notice` (contract `tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`; counterpart `tech:subdomain/automation-agent-tooling`) on `pt:operation/live-product-maintenance/propose-live-product-change`, which reads "A model change notice" from this subdomain. |
| tech2-037 | `tech-delivery-practices-tooling` (`tech:capability/ontology-check-integration`, `part_of` `tech:subdomain/ci-cd-practices-pipeline-tooling`) | `ontologies/technical/tools/operations/ontology-check-integration.yaml` | Add a `consumes` mirror of `tech:event/pipeline-automation/pipeline-automation-released` (contract `tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation`; counterpart `tech:subdomain/automation-agent-tooling`) on `tech:operation/ontology-check-integration/propose-pipeline-steps`, which reads "Agent automation to run in pipelines" from this subdomain. |
| tech2-037 | `tech-delivery-practices-tooling` (`tech:capability/mcp-catalog-refresh`, `part_of` `tech:subdomain/ci-cd-practices-pipeline-tooling`) | `ontologies/technical/tools/operations/mcp-catalog-refresh.yaml` | Add a `consumes` mirror of `tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released` (contract `tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh`; counterpart `tech:subdomain/mcp-tool-generation`) on `tech:operation/mcp-catalog-refresh/publish-refresh-step`, which reads "A catalog refresh step" from this subdomain. |
| tech2-004 | Technical steward | `ontologies/technical/domain-models/competency-questions.md` | Questions citing the old stage 2 gap ("the innovation intake is the nearest route") are flagged for retest once the graph wording changes. |

## Open points

| Item | Point |
| --- | --- |
| tech2-037 | This domain's share of the unconsumed Technical events is nine, all `emits` (checked by search, not by running `validate_tools.py`): the four method events, `off-boarding-tools-approved`, `generator-version-released`, `model-change-notice`, `pipeline-automation-released` and `catalog-refresh-step-released`. None can be closed in this domain's files: each needs a `consumes` entry in the counterpart's tool design (rows above). |
| tech2-037 | For the four method events and `off-boarding-tools-approved`, the event's counterpart subdomain (as the context-map row names it) has no operation that reads the item, while an operation in another subdomain of the same team does. Whether the counterpart or the reading operation is corrected is for the Product Team owners; not chosen here. |
| tech2-024 | Named first to `tech-knowledge-engineering`, but the files are this domain's (`ambiguity-detection` specification and tool design). The tool design's approve operation already states the test and raises `tech.not-ready.method-version-not-trialled-and-tested`; whether the specification lacks a scenario is not checked here. If that agent's notes name an exact change, the Technical steward applies it, or it comes back to this agent. |
| tech2-078 | How the missed-ambiguity test is run stays open (P); `tech.undecided.ambiguity-detection-check-not-defined` stays in `ambiguity-detection`. |
