---
id: mgmt:domain-model/review/open-register-2/confirm-apply/tech-ai-agent-engineering
status: draft
owner: Management Team (Governance)
---

# Confirm-apply, Step 2: `tech-ai-agent-engineering`

Scope: The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) where they touch AI & Agent Engineering (Domain agent methods, MCP tool generation, Automation & agent tooling: the 20 capabilities `part_of` those subdomains). Read with [`BRIEF.md`](BRIEF.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md) and the four `lists-*.md` files; only [`lists-technical.md`](lists-technical.md) names this agent.

- **Points 1, 2, 3, 5, 9, 10, 13, 14, 19, 20:** none touches this domain's files (hiring a successor CEO or CTO, TMLU custody, the budget-check policy, the fraud investigation, extra funding, delivery risk, Business Support people enablement and codes, Technical Team Management 8). No change.
- **Point 15:** no file of this domain cites any code that point 15 names (`lists-technical.md`, list 2). No change.
- **Point 16:** 14 codes listed as settled and 10 as doubtful with this agent as owner. Confirmed 13 settled and 2 doubtful (15 to retire); rejected 1 settled; kept 8 doubtful open. Also agreed with the match for `ontology-method-to-agent-methods-handoff-not-defined` (owner `tech-knowledge-engineering`), whose only citing file outside the record files is this domain's and already says it is no longer raised.
- **Point 23:** 5 events this domain emits that no one consumes (the other side is in the Product Team), and 4 events emitted to this domain that it did not consume. Fixed the 4 in this domain's tool designs.
- **Points 8 and 21:** not addressed to this agent. No proposals.

## Changed

| Point | File | Change |
| --- | --- | --- |
| 16 | `ontologies/technical/knowledge-catalog/contracts/agent-tooling-fault-notification.md` | New output "A security-relevant finding about the tooling", sent once to Business Support's Security operations & incident response (Vulnerability tracking). New guarantee 10 (Experimentation & Innovation 5). Removed the error row `tech.undecided.agent-tooling-fault-security-referral`. The "promises nothing about" sentence no longer names the security effect. Open question 8 now records the decision; what stays open is the context-map row and when a fault counts as security-relevant. Sources: Experimentation & Innovation 5; CONFIRMATIONS point 16. The row `tech.undecided.agent-tooling-notice-without-corrected-version` stays (rejected match, see Open points). |
| 16 | `ontologies/technical/tools/operations/agent-tooling-fault-notification.yaml` | `approve-agent-tooling-fault-notice`: removed `tech.undecided.agent-tooling-fault-security-referral` from errors; added output "A security-relevant finding about the tooling" to `bss:subdomain/security-operations-incident-response`; added guarantee 10; `open_note` reworded (open questions 3, 4, 5, 6; the referral is settled, its row not yet drawn). |
| 16 | `ontologies/technical/knowledge-catalog/capabilities/agent-tooling-fault-notification.md` | Exceptions: added "A security-relevant finding is referred once" (Experimentation & Innovation 5). The "not settled" bullet now names only the context-map row. Open question 8 records the decision and the retired code. Source added. |
| 16 | `ontologies/technical/knowledge-catalog/contracts/model-integration.md` | Guarantee 7 adds that an integration goes through Component maintenance and release only once the team agrees it is a shared component products embed, and until then is released as tooling on this capability's approval (AI & Agent Engineering 8, as amended). Removed the error row `tech.undecided.model-integration-release-approval-split`. Open question 5 records the decision and the retired code. Source line for CONFIRMATIONS point 16. |
| 16 | `ontologies/technical/tools/operations/model-integration.yaml` | `approve-model-integration`: removed `tech.undecided.model-integration-release-approval-split`; `open_note` now names only open question 6 and states what is settled. |
| 16 | `ontologies/technical/knowledge-catalog/contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md` | Exposed: the release route is stated (MCP tool generation approves build and release; every released version goes in the one register), and what happens to an operation that lacks documentation or a `permissions.yaml` entry: it is left out and reported, and delivery is not stopped (AI & Agent Engineering 1, 4 and 8; Architecture & Standards 10). Removed the error row `tech.undecided.missing-permission-entry-handling-not-defined`. Open question 2 (release route) is now decided, with both codes noted as no longer raised. The stage 5 gap of `tech:journey/mcp-generator-release` is gone from the graph (checked). Sources added. |
| 16 | `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md` | Guarantee 5 states that a missing documentation or permission entry is left out and reported without stopping delivery (AI & Agent Engineering 4). Removed the error row `tech.undecided.missing-permission-entry-handling-not-defined`. The stale-input row now covers stale entries only. Open question 3 split into decided (missing) and open (stale; `pt.undecided.ci-rejection-of-stale-documentation`). Sources added. |
| 16 | `ontologies/technical/tools/operations/tool-catalog-refresh-in-pipelines.yaml` | `record-refresh-step`: removed `tech.undecided.missing-permission-entry-handling-not-defined`; `open_note` reworded. |
| 16 | `ontologies/technical/knowledge-catalog/capabilities/tool-catalog-refresh-in-pipelines.md` | Open question 3: missing inputs decided (AI & Agent Engineering 4); stale inputs still open. |
| 16 (doubtful, confirmed) | `ontologies/technical/knowledge-catalog/contracts/rule-proposal-for-stewards.md` | New guarantee 7: the sandbox trial and the Agent methods engineer's approval are the check, and no separate labelling test is defined (open-register tech-041). Removed the error row `tech.undecided.proposal-labelling-check-not-defined`. Open question 1 records the decision and notes that no error code states "not approved before its trial". Sources added (tech-041; CONFIRMATIONS point 16). |
| 16 (doubtful, confirmed) | `ontologies/technical/tools/operations/rule-proposal-for-stewards.yaml` | `approve-rule-proposal-method`: removed `tech.undecided.proposal-labelling-check-not-defined`; added guarantee 7; `when_not_to_use` and `open_note` reworded. |
| 16 (doubtful, confirmed) | `ontologies/technical/knowledge-catalog/capabilities/rule-proposal-for-stewards.md` | Open question 1 records the tech-041 decision and the retired code. The graph no longer carries the earlier stage 5 gap (checked). |
| 16 (doubtful, confirmed) | `ontologies/technical/knowledge-catalog/contracts/agent-requirements-drafting.md` | The output now names the drawn row (Technical context map, section 1: "Automation & agent tooling → Technical standards: finished AI agent requirements draft, for submission"). The "not promised" line became guarantee 7. Removed the error row `tech.undecided.agent-requirements-route-to-technical-standards`. Links and open question 1 updated: the row exists, but its cross-domain contract does not. Source line for CONFIRMATIONS point 16. |
| 16 (doubtful, confirmed) | `ontologies/technical/tools/operations/agent-requirements-drafting.yaml` | `propose-agent-requirements`: removed `tech.undecided.agent-requirements-route-to-technical-standards`; added guarantee 7; `when_not_to_use` names the row; `open: false`, with an `open_note` that records the missing cross-domain contract. |
| 16 (doubtful, confirmed) | `ontologies/technical/knowledge-catalog/capabilities/agent-requirements-drafting.md` | Open question 1: the row is drawn, the code is no longer raised; the only thing still open is the missing cross-domain contract. |
| 23 | `ontologies/technical/tools/operations/mcp-tool-catalog-generation.yaml` | Added `consumes` mirrors of `tech:event/openapi-specification-generation/openapi-generation-tooling-released` and `tech:event/permissions-file-tooling/permissions-file-tooling-released`. Same id and fact; cross-domain contract `tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`; counterpart `tech:subdomain/api-documentation-contract-tooling`; operation `propose-generator-version` (which reads "The input formats" from that subdomain). |
| 23 | `ontologies/technical/tools/operations/agent-conducted-practitioner-interviews.yaml` | Added `consumes` mirrors of `tech:event/ai-assisted-interview-method/interview-method-set-for-agents` and `tech:event/practitioner-observation-method/observation-method-approved-for-agents`. Cross-domain contract `tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`; counterpart `tech:subdomain/practitioner-research-methods`; operation `propose-agent-interview-method`. That contract names this capability as the receiving side. Input note updated: the contract now exists. |
| 23 | `ontologies/technical/knowledge-catalog/contracts/agent-conducted-practitioner-interviews.md` | Input "The interview and observation methods" and Links now name the inbound cross-domain contract, which the earlier text said was "not found". |
| 23 | `ontologies/technical/knowledge-catalog/capabilities/agent-conducted-practitioner-interviews.md` | Open question 7 (inbound contract) closed: the contract exists and the tool design consumes its two events. |

No specification was changed. The new guarantees (agent tooling fault notification 10, rule proposal for stewards 7, agent requirements drafting 7) and guarantee 5 of tool-catalog refresh are each marked "No scenario states it yet" where that applies. Writing scenarios for them is left to a later pass.

## Graph changes needed

| Point | Graph | Change |
| --- | --- | --- |
| 16 | `ontologies/technical/knowledge-graph/graph.yaml` | An edge's `basis` (line about 24150) cites `tech.undecided.generator-security-check-not-defined`: `"ontologies/technical/domain-models/journey-map.md (Releasing an MCP tool catalog generator); tech.undecided.generator-security-check-not-defined"`. When the code is retired, replace that citation with `decisions-steward-survey.md (AI & Agent Engineering 3)`. Whether the edge itself (in `security-policy-incorporation`'s contract it is `precedes`, "not `requires`: what stage 3 checks, and whether release waits on it, is open") should become `requires` now that AI & Agent Engineering 3 says release waits on the test is for `tech-architecture-standards` to propose. This agent does not choose. |

No other graph change.

## Error codes needed

All in `ontologies/technical/knowledge-catalog/contracts/errors.md`. Mark each one retired, with its source as `open-register-2/CONFIRMATIONS.md (point 16)` plus the decision named.

| Action | Code | Decision | Citations left after this pass |
| --- | --- | --- | --- |
| retire | `tech.undecided.model-integration-release-approval-split` | AI & Agent Engineering 8 (as amended) | record files only |
| retire | `tech.undecided.model-provider-account-holder-not-decided` | AI & Agent Engineering 7 | record files only |
| retire | `tech.undecided.trial-before-stage-two-checks` | AI & Agent Engineering 9 (as amended) | record files only |
| retire | `tech.undecided.model-dependency-record` | Architecture & Standards 9 | record files only |
| retire | `tech.undecided.missing-permission-entry-handling-not-defined` | AI & Agent Engineering 4 | record files only |
| retire | `tech.undecided.generator-release-route-not-decided` | AI & Agent Engineering 1 and 8; Architecture & Standards 10 | record files only |
| retire | `tech.undecided.generator-security-check-not-defined` | AI & Agent Engineering 3 | still cited by `tech-architecture-standards`'s `security-policy-incorporation` (entry, contract, tool design) and a graph `basis`; see Other domains' files and Graph changes needed |
| retire | `tech.undecided.equivalence-after-specification-change-not-defined` | AI & Agent Engineering 4 | record files only |
| retire | `tech.undecided.trail-and-observability-split` | AI & Agent Engineering 6; Delivery Practices & Tooling 7 | record files only |
| retire | `tech.undecided.agent-requirements-drafting-and-proposal-split` | AI & Agent Engineering 5; Architecture & Standards 4 | record files only |
| retire | `tech.undecided.agent-tooling-fault-security-referral` | Experimentation & Innovation 5 | record files only |
| retire | `tech.undecided.generator-warning-and-release-order` | AI & Agent Engineering 2 | record files only |
| retire | `tech.undecided.proposed-requirements-as-evaluation-criteria` | AI & Agent Engineering 5 | record files only |
| retire (from the doubtful list) | `tech.undecided.proposal-labelling-check-not-defined` | open-register tech-041 ("no test is invented for research and rule proposal") | record files only |
| retire (from the doubtful list) | `tech.undecided.agent-requirements-route-to-technical-standards` | Architecture & Standards 4 and AI & Agent Engineering 5, carried by the drawn Technical context map row "Automation & agent tooling → Technical standards: finished AI agent requirements draft, for submission" | record files only |
| agree (owner `tech-knowledge-engineering`) | `tech.undecided.ontology-method-to-agent-methods-handoff-not-defined` | Knowledge Engineering 11 | this domain's `agent-led-domain-research` contract already says it is no longer raised; no change needed here |

The competency questions that cite these codes in `ontologies/technical/domain-models/competency-questions.md` should be flagged for retest under the mgmt-099 rule. They include the lines about 2009, 2243, 2301 and 2310, which concern `trail-and-observability-split`, `agent-requirements-drafting-and-proposal-split`, `agent-requirements-route-to-technical-standards` and `proposed-requirements-as-evaluation-criteria`.

No new code. One possible code is noted under Open points: a rule-proposal or other method version approved before its trial.

## Context-map links implied

| Decision | From | To | What crosses | Maps |
| --- | --- | --- | --- | --- |
| Experimentation & Innovation 5 (security-relevant finding goes once from the Technical side to Vulnerability tracking) | Automation & agent tooling (Technical Team) | Security operations & incident response (Business Support Team; Vulnerability tracking) | A security-relevant finding about recommended agent tooling, once | Technical `context-map.md` section 4, Business Support Team table (cf. the existing MCP tool generation row "Referral of a mapping that grants more than `permissions.yaml` allows, to Security operations & incident response"); Business Support `context-map.md`, Technical Team table. Needs agreement from `bss-data-management-security`. The decision row records it as needing agreement from `bss-data-management-security` and `tech-delivery-practices-tooling`. |

## Domain map

None.

## Other domains' files

| Point | Owner | File | What |
| --- | --- | --- | --- |
| 16 | `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/capabilities/security-policy-incorporation.md` (line about 95), `contracts/security-policy-incorporation.md` (error row at line about 74, Related capabilities at line about 91), `tools/operations/security-policy-incorporation.yaml` (errors, line about 58) | `tech.undecided.generator-security-check-not-defined` is confirmed settled by AI & Agent Engineering 3. An approved standard sets the permission-mapping rules. MCP tool generation tests each generator version against it before release. A mapping that grants more than `permissions.yaml` allows is referred to Business Support. Replace the citations. Where no approved permission-mapping standard exists yet, the wait is a "standard not approved" condition (this domain's `mcp-tool-catalog-generation.yaml` open question says "The permission-mapping test waits for an approved standard"). Which existing code to use is the owner's choice. |
| 23 | `pt-product-ontology` | A tool design on `pt:subdomain/knowledge-acquisition-practitioner-research` | Missing consumer for `tech:event/agent-led-domain-research/domain-research-method-approved`, `tech:event/ambiguity-detection/ambiguity-detection-method-approved`, `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved` and `tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published`. Add a `consumes` mirror with the same id and fact; `cross_domain_contract: tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`; counterpart `tech:subdomain/domain-agent-methods`. Put it on the operation of that subdomain that takes in a method for a research round. As in open-register-2 tech2-037, no operation of that subdomain reads the methods now. `pt:operation/domain-agent-scoping/propose-agent-contract` reads them but sits in Domain modeling & context mapping, which the row does not reach. Whether the counterpart or the reading operation is corrected is the Product Team owner's choice. |
| 23 | `pt-customer-experience` (Customer success & accounts) | A tool design on `pt:subdomain/customer-success-accounts` | Missing consumer for `tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved` (contract `tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding`; counterpart `tech:subdomain/automation-agent-tooling`). The nearest reader today is `pt:operation/customer-environment-closure/approve-environment-closure` in DevOps (`pt-product-development`), which the row does not name. The Product Team owners choose which side is corrected. |

The other four events tech2-037 had listed for this domain (`generator-version-released`, `model-change-notice`, `pipeline-automation-released`, `catalog-refresh-step-released`) no longer appear among the warnings in `lists-technical.md`, list 3, so their consumers were added in the earlier apply.

## Open points

| Point | Item |
| --- | --- |
| 16, rejected | `tech.undecided.agent-tooling-notice-without-corrected-version` was listed as settled by AI & Agent Engineering 2. That decision settles only the case where no corrected version exists yet: the warning goes at once and the correction follows, as guarantee 8 already states. It does not say when the recommendation is withdrawn instead of corrected. Experimentation & Innovation 3 gives withdrawal to Packaging & dissemination or Reusable frameworks & components for packaged items, and Experimentation & Innovation 4 gives faults in other tooling to the supplying subdomain, but neither says when withdrawal replaces correction. The code stays. The steward may narrow its meaning in `errors.md` to "withdrawing the recommendation is proposed instead of a corrected version". |
| 16, doubtful kept | `off-boarding-tools-release-and-fault-route`: the release and the register are now carried (AI & Agent Engineering 8; row "released versions for the one register"), but no row brings a Product Team's fault report back. |
| 16, doubtful kept | `technical-role-in-live-data-return`: it cites a Business Support journey stage that names Technical roles, so the decision on that stage is Business Support's. |
| 16, doubtful kept | `pipeline-automation-failure-effect-not-defined`: Knowledge Engineering 2 covers ontology checks only. Applying it to pipeline automation by analogy would be a choice, so none is made here. |
| 16, doubtful kept | `ambiguity-detection-check-not-defined`: how the missed-ambiguity test is run depends on the criteria, which are policy content (tech2-078, P). |
| 16, doubtful kept | `method-tooling-selection-not-defined`: "enough use" is policy content (AI & Agent Engineering 11). |
| 16, doubtful kept | `agent-tooling-fault-notice-route`: no rows carry the notice to Product engineering or the corrected version to Packaging & dissemination. |
| 16, doubtful kept | `generator-fault-security-referral`: when a fault counts as a security incident is policy content (tech-071 (2)). |
| 16, doubtful kept | `mcp-change-handover-not-agreed`: Experimentation & Innovation 13 rules out only the scouting hand-over. |
| 16 | Open-register tech-041 sets a trial for every domain agent method, but no error code says that a version of rule proposal, agent-led domain research or agent-conducted interviews is not approved before its trial. `tech.not-ready.method-version-not-trialled-and-tested` names the missed-ambiguity test too, so it fits Ambiguity detection only. Writing a new code is a design choice that the confirmations do not name, so none is written. Listed for The Board or a later pass. |
| 16 | No scenario yet states the new guarantees (agent tooling fault notification 10, rule proposal for stewards 7, agent requirements drafting 7) or the missing-entry rule in tool-catalog refresh guarantee 5. |
| 16 | The row from Automation & agent tooling to Technical standards has no cross-domain contract. Its owner would be this domain, as provider. |
| 23 | Whether the referral output added to `agent-tooling-fault-notification.yaml` should also be an `emits` event depends on the context-map row and a cross-domain contract, and neither exists yet. No event was added. |

## Proposals for The Board

None. Points 8 and 21 are not addressed to this agent.
