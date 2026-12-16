---
id: tech:catalog/contract/generator-fault-notification
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/generator-fault-notification
graph_nodes: [tech:capability/generator-fault-notification]
sources:
  - tech:catalog/capability/generator-fault-notification
  - tech:catalog/specification/generator-fault-notification
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/mcp-tool-catalog-generation
  - tech:catalog/contract/mcp-catalog-refresh
  - tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators
  - tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-14, bss3-061; tech3-051)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-052)
  - tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault
---

# Generator fault notification: capability contract

Promises the teams that adopted a released MCP generator that, when it is found to produce a wrong MCP tool catalog or permission mapping, they are warned only once the MCP generator maintainer has confirmed the fault and approved the warning; that the fix is built and tested only in the Technical Team's tools-development sandboxes; and that the Technical Team regenerates, changes or holds no product's catalog and the warning by itself requires nothing of them. Written for `tech:journey/generator-fault-correction`, stages 1 and 4. The names "suspected generator fault", "drafted generator fault warning" and "generator fault warning" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The suspected generator fault | Which released generator version, what is wrong in the catalog or permission mapping it produced, and what shows it | A Product Team's Contract and tool curator (journey stage 1) or a pipeline check (journey trigger). Open: no context-map row carries a report back to MCP tool generation (entry, open question 2) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building and testing the fix | *Proposed:* Tools-development sandboxes (Sandbox provisioning). Open: no context-map row from that subdomain to this one | no | to build or test the fix |
| The adopting teams | Which teams the register shows as having adopted the generator | Reusable frameworks & components (register contract, Outputs, "The adopting teams of an item"; journey stage 3). Every released generator version is in the register (decisions-steward-survey, AI & Agent Engineering 1); on the context-map row "released versions for the one register; adopting teams back" (AI & Agent Engineering 1) | no | to send |
| The decision on the fault and the draft | The MCP generator maintainer's confirmation of the fault and *Proposed:* approval of the warning, or the decline | MCP generator maintainer (`tech:role/mcp-generator-maintainer`) | no | always, before anything is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted generator fault warning, awaiting approval | The confirmed or suspected fault, the warning and the fix, drafted with AI; available to no team | MCP generator maintainer | no |
| *Proposed.* The generator fault warning | That a generator version the team adopted produces a wrong catalog or permission mapping, and what is wrong | Each adopting team's Contracts & MCP tool catalog. Open: the "MCP generators" contract does not list a warning among what it exposes (entry, open question 3) | no |
| *Proposed.* That a warning was issued, and to which teams | The record of the warning | MCP tool generation, same subdomain | no |
| That nothing is sent | The fault was not confirmed, or the draft was declined | MCP tool generation, same subdomain | no |
| The referral of a security-relevant generator fault, an over-granting mapping among them (event `tech:event/generator-fault-notification/security-relevant-finding-referred`) | The generator version, what is wrong and its security effect; for an over-granting mapping, the mapping and what it grants beyond the file | Security operations & incident response, Business Support's Data Management & Security (decisions-steward-survey, AI & Agent Engineering 3; P-14), on the widened row and the cross-domain contract [`mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault`](mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md) (fourth open register, tech4-052) | no |

The fix goes to teams as a released generator version through MCP tool catalog generation (journey stage 5), which approves its build and release (decisions-steward-survey, AI & Agent Engineering 8), not as an output of this capability. The warning carries the risk and a workaround, and names teams, never a person.

## Preconditions

1. The fault is in what a released MCP generator produced, not in a team's own `OpenAPI.yaml` or `permissions.yaml` (graph description; journey trigger; scenario "A wrong catalog that comes from a team's own files is not a generator fault").
2. To draft: the suspected fault is stated, with the generator version and what shows it (first and second scenarios, Given).
3. To build or test the fix: a tools-development sandbox is ready (sandbox policy, point 1; fourth scenario).
4. To send: the register shows the teams that adopted the generator (third scenario, Given; register contract, guarantee 3). Every released generator version is entered there (decisions-steward-survey, AI & Agent Engineering 1).
5. To send: the MCP generator maintainer has confirmed the fault and *Proposed:* approved the warning (first and third scenarios; graph mode reason).

## Guarantees

1. No warning reaches any team until the MCP generator maintainer has confirmed the fault and *Proposed:* approved it ("Nothing reaches a team until the MCP generator maintainer confirms the fault and approves the warning"; graph mode reason).
2. A fault the maintainer does not confirm, or a draft declined, is not notified, and the released generator version stands as it was ("A fault the MCP generator maintainer does not confirm is not notified").
3. An approved warning is sent to every adopting team the register shows, and names teams, never a person ("An approved warning reaches every team the register shows as having adopted the generator"; register contract, guarantee 8).
4. The fix is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team regenerates, changes or holds no product's MCP tool catalog ("The fix is built in a sandbox and each team regenerates its own catalog"; sandbox policy, point 1; Technical domain map, scope decision "Production operations").
5. The warning by itself requires nothing of a team: adopting teams are advised, not required, to regenerate (same scenario; decisions-steward-survey, AI & Agent Engineering 2; Technical domain map, "Demonstrate, don't police").
6. A wrong catalog that comes from a team's own files gets no warning; its correction stays with the team ("A wrong catalog that comes from a team's own files is not a generator fault").
7. Tracking a vulnerability and responding to a security incident are not done here (Technical domain map, scope decision "Security, identity & compliance"). No scenario states it.
8. An approved warning goes at once, with the risk and a workaround, without waiting for the corrected version, which follows through MCP tool catalog generation ("The warning goes at once with the risk and a workaround, before the corrected version"; decisions-steward-survey, AI & Agent Engineering 2).
9. A confirmed mapping that grants more than the team's `permissions.yaml` allows is referred to Business Support's Data Management & Security, which decides whether it is a security incident; the warning is not held back for the referral ("A mapping that grants more than permissions.yaml allows is referred to Business Support"; decisions-steward-survey, AI & Agent Engineering 3). The referral goes on the row "MCP tool generation | Referral of a security-relevant generator fault (P-14), an over-granting mapping among them, to Security operations & incident response" (Technical context map, section 5; fourth open register, tech4-052).
10. A generator fault is security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is treated as security-relevant (P-14, third open register, bss3-061). An over-granting mapping meets the second test. A confirmed fault that meets a test is referred once, with no personal data, as the event `tech:event/generator-fault-notification/security-relevant-finding-referred` on the cross-domain contract `tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault`; the warning is not held back for it (fourth open register, tech4-052; "A security-relevant generator fault is referred once to Vulnerability tracking"; "A generator fault in doubt is referred").

It promises nothing about how teams the register does not show are reached, or what happens to the faulty version or its refresh step (entry, open questions 4 and 5).

## Error behaviour

`tech.not-ready.tooling-sandbox-not-ready`, `tech.not-found.recommendation-not-in-register`, `tech.not-found.generator-version-not-found`, `tech.undecided.catalog-refresh-step-withdrawal-not-defined` and `tech.declined.vulnerability-handling-sits-in-security-operations` exist. The other codes are new with this contract and are proposed in the notes. `tech.undecided.generator-fault-security-referral` is no longer raised here: every security-relevant generator fault now has a row and a cross-domain contract (fourth open register, tech4-052; retired). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A warning is asked for a wrong catalog that comes from a team's own files, not from a released generator | `tech.declined.generator-fault-only-for-released-generators` | No warning is drafted (precondition 1; guarantee 6) | The team corrects its own files and regenerates (Permissions catalog maintenance, MCP catalog generation) |
| A warning is to be drafted and the fault, the generator version or what shows it is not stated | `tech.not-ready.generator-fault-not-stated` | Nothing is drafted (precondition 2) | States the version, the fault and the evidence |
| *Proposed.* The named generator version does not exist | `tech.not-found.generator-version-not-found` | Nothing is drafted or returned | Checks which version is meant |
| The reported fault is that a generator left out an operation lacking documentation or a `permissions.yaml` entry and reported it | `tech.declined.left-out-operation-is-not-a-generator-fault` | No warning is drafted: leaving the operation out and reporting it is how a generator is to behave (decisions-steward-survey, AI & Agent Engineering 4) | The team adds the documentation or the entry and regenerates |
| A fix is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 4) | Asks the Sandbox steward for a sandbox and tries again |
| The register does not show the generator version | `tech.not-found.recommendation-not-in-register` | No recipients are given (precondition 4) | Has the released version entered in the register (decisions-steward-survey, AI & Agent Engineering 1) |
| *Proposed.* A team that runs the generator is not shown in the register, or the register shows none | `tech.undecided.generator-adopters-beyond-register` | Nobody is warned on an assumed list | Stops and raises the open question (entry, open question 4) |
| A warning is to be sent and the maintainer has not confirmed the fault and *Proposed:* approved it | `tech.not-ready.generator-fault-warning-not-approved` | Nothing is sent (guarantee 1) | Puts the draft to the MCP generator maintainer |
| The maintainer does not confirm the fault | `tech.declined.generator-fault-not-confirmed` | Nothing is sent; the version stands as it was (guarantee 2) | Closes the report, or gathers more evidence and proposes again |
| The maintainer declines the drafted warning | `tech.declined.generator-fault-warning-not-accepted` | Nothing is sent (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A drafted or issued warning is asked about, approved or declined and none exists | `tech.not-found.generator-fault-warning-not-found` | Nothing is changed or returned | Checks what is meant, or has the warning drafted |
| *Proposed.* A fault report is to come from a Product Team or a pipeline check and no context-map row carries it | `tech.undecided.generator-fault-report-route` | Nothing is taken in on an assumed link | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The warning is to go to a Product Team and no row or cross-domain contract carries it | `tech.undecided.generator-fault-warning-route` | Nothing crosses on an assumed link; the approved warning stays recorded here | Stops and raises the open question (entry, open questions 3 and 4) |
| *Proposed.* The faulty version, or a refresh step that runs it, is to be withdrawn, kept or superseded | `tech.undecided.catalog-refresh-step-withdrawal-not-defined` | Nothing is withdrawn on an assumed rule | Stops and raises the open question (entry, open question 5) |
| The capability is asked to track a vulnerability or respond to a security incident | `tech.declined.vulnerability-handling-sits-in-security-operations` | None of it is done here (guarantee 7) | Security operations & incident response, in Business Support |
| The capability is asked to regenerate, change or hold a product's catalog, set a permission, decide a product agent's tools, run a generator or a refresh step for a team, or require a team to regenerate | `tech.declined.outside-generator-fault-notification` | None of it is done here (guarantees 4 and 5) | The team regenerates and exposes its own catalog (MCP catalog generation, Agent tool exposure); a requirement comes only from an approved standard |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), point 1: precondition 3 and guarantee 4.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md), point 1: precondition 4 and guarantee 3.
- Technical domain map, purpose "Demonstrate, don't police": guarantee 5. Scope decisions "Production operations": guarantee 4; "Security, identity & compliance": guarantee 7. Domain-map statements, not yet catalog rules.
- Guarantees 1 and 2 and precondition 5 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to other capabilities of `tech:journey/generator-fault-correction` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Generator fault notification | requires | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Precondition 4: the adopting teams are known only because the register gives them (register guarantee 3; journey stage 3 before stage 4) |
| Generator fault notification | precedes | Security incident response (`bss:capability/security-incident-response`) | Order only: stage 1 before stage 2, and only when the fault has a security effect; not `triggers`, because Business Support decides whether the referred fault is a security incident (P-14; tech4-052). Needs agreement from `bss-data-management-security` |
| Generator fault notification | precedes | Vulnerability tracking (`bss:capability/vulnerability-tracking`) | Order only: a security-relevant fault is referred once on the cross-domain contract (tech4-052); not `triggers`, because Vulnerability tracking decides what follows and the warning is not held back. Needs agreement from `bss-data-management-security` |
| Generator fault notification | precedes | MCP tool catalog generation (`tech:capability/mcp-tool-catalog-generation`) | Order only: stage 4 before stage 5; whether the corrected release depends on the warning is open (entry, open question 6) |
| Generator fault notification | precedes | MCP catalog refresh (`tech:capability/mcp-catalog-refresh`) | Order only: stage 4 before stage 5. Needs agreement from `tech-delivery-practices-tooling` |

Not reported: an edge to the Product Team's MCP catalog generation and Agent tool exposure (stage 6), because regeneration rests on the corrected release (stage 5), not on this capability's output, and whether it is required is open (entry, open question 2).

## Links

- Capability entry: [`../capabilities/generator-fault-notification.md`](../capabilities/generator-fault-notification.md)
- Specification: [`../specifications/generator-fault-notification.feature`](../specifications/generator-fault-notification.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts nearby: [`mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md`](mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) (carries released versions; does not list a warning) and [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`](mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md) (carries refresh steps). None carries a fault report, a warning or the adopting teams. The security referral goes on [`mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md`](mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md) (fourth open register, tech4-052).

## Open questions

1. Decided: an over-granting mapping is referred (AI & Agent Engineering 3) on the drawn row to Security operations & incident response; P-14 (third open register) sets when any fault is security-relevant (guarantee 10). Decided (fourth open register, tech4-052, option (a)): the drawn row is widened to every security-relevant generator fault, and the referral has its own cross-domain contract and event, as for agent tooling (tech3-039). Open: the Business Support `consumes` entry on `record-advisory` (`bss-data-management-security`).
2. Decided: adopting teams are advised, not required, to regenerate (decisions-steward-survey, AI & Agent Engineering 2).
3. How a fault report arrives (entry, open question 2); the first input's source is open.
4. The warning's route (entry, open question 3); the second output's route is open.
5. Generators are in the register (decisions-steward-survey, AI & Agent Engineering 1); adopters the register does not show are open (entry, open question 4).
6. Decided: the warning goes at once and the corrected version follows (decisions-steward-survey, AI & Agent Engineering 2).
7. Who approves besides the MCP generator maintainer (entry, open question 7).
8. What happens to the faulty version and the refresh step that runs it (entry, open question 5).
9. No period for sending a warning is recorded. No law is stated: whether any law or customer contract requires notice of a fault in tooling that exposed a tool beyond its permissions (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
