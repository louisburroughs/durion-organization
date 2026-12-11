---
id: tech:catalog/capability/generator-fault-notification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/generator-fault-notification]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, MCP tool generation; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (section 1, "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh"; section 2, AI & Agent Engineering shared kernel; section 4, "MCP tool generation | MCP generators | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Contracts & MCP tool catalog | MCP generators | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Correcting a faulty MCP generator)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, reason, role and relations; candidate journey; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/mcp-tool-catalog-generation
  - tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators
  - tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/mcp-catalog-refresh
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-14, bss3-061; tech3-051)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-052)
---

# Generator fault notification

Warns the teams using a generator when it is found to produce a wrong MCP tool catalog or permission mapping, and releases a corrected generator (graph description). It confirms the fault and warns; each adopting team regenerates its own catalog with its own pipeline, and nothing here touches a product's catalog.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain ("Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages"). The subdomain says where the responsibility sits; it does not act. Its shared kernel names "generator" and "permission mapping" (Technical context map, section 2).

The graph relates it to two other subdomains:

- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): "carrying of the corrected generator into the catalog refresh step". The row "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh" carries released generator versions as steps ([cross-domain contract](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md)); in this journey that is stage 5, through MCP tool catalog generation and MCP catalog refresh.
- **Contracts & MCP tool catalog** (Product Team): "receipt of the warning and regeneration of its own tool catalog". The row "MCP tool generation | MCP generators | Out to the team" carries released generator versions; its [cross-domain contract](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) says notices of a faulty generator "may travel the same row", but its Exposed table does not list a warning, and no row carries a fault report back (its open question 3) (Open questions 3 and 4).

The adopting teams come from the one register in **Reusable frameworks & components** (Architecture & Standards; journey stage 3), which holds every MCP generator version AI & Agent Engineering releases, with the teams that adopted it (decisions-steward-survey, AI & Agent Engineering 1). No context-map row runs between the two domains yet (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`), whose responsibility includes "the notice of faults to the teams that use them".
- **Contributing:** none recorded in the graph.
- **Named beside it in this journey:** Contract and tool curator (Product Team, `pt:role/contract-and-tool-curator`), stage 1, reporting the fault; Component maintainer (`tech:role/component-maintainer`), stage 3, identifying adopting teams; Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`), stage 5.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI drafts the warning and the fix, but a wrong permission mapping is serious enough that a role holder approves both." The graph does not name the role holder; this entry takes the accountable role, the MCP generator maintainer (Open questions 7).

## Starts when

`tech:journey/generator-fault-correction`, stage 1, "Report and confirmation of the fault". The journey's trigger: "A team or a pipeline check finds that a generator produced a wrong MCP tool catalog or permission mapping". How a team's report reaches MCP tool generation is not recorded (Open questions 3).

It returns at stage 4, "Warning to adopting teams", after the security referral (stage 2, where it applies) and the identification of adopting teams in the register (stage 3).

## Ends when

At stage 1: the MCP generator maintainer has confirmed the fault, or has not and nothing goes further. At stage 4: the maintainer has approved the warning, with the risk and a workaround, and it has been sent at once to every team the register shows as having adopted the generator, without waiting for a corrected version; or has declined the draft and nothing is sent. The corrected version follows (decisions-steward-survey, AI & Agent Engineering 2): the journey goes on to its release, through MCP tool catalog generation, into the refresh step (stage 5), and to each team's own choice to regenerate and check its catalog (stage 6), which it is advised, not required, to do.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Nothing is sent before a person confirms and approves.** A drafted warning or fix reaches no team until the MCP generator maintainer has approved it (graph mode reason).
- **Only a released MCP generator.** The fault is in a generator's output (graph description; journey trigger). A wrong catalog that comes from a team's own `OpenAPI.yaml` or `permissions.yaml` is the team's (Contracts & MCP tool catalog owns its files and its catalog: [MCP generators contract](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md), Owner).
- **The fix is built and tested only in the Technical Team's tools-development sandboxes, and changes no product** ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decision "Production operations"). The team regenerates its own catalog (journey stage 6; graph relation to Contracts & MCP tool catalog).
- **A corrected generator is released as any version is**, through MCP tool catalog generation, whose own approval covers the build and the release; a failed validation or packaging withdraws that approval, and the version is entered in the one register (decisions-steward-survey, AI & Agent Engineering 8 and 1; journey stage 5). This capability does not release it.
- **The warning goes at once and does not wait for the fix.** It carries the risk and a workaround; the corrected version follows (decisions-steward-survey, AI & Agent Engineering 2).
- **The warning requires nothing of a team.** Adopting teams are advised, not required, to regenerate (decisions-steward-survey, AI & Agent Engineering 2; Technical domain map, "Demonstrate, don't police"). The journey's outcome that every adopting team "has regenerated its catalog" is an outcome, not a requirement.
- **A mapping that grants more than `permissions.yaml` allows is referred to Business Support's Data Management & Security.** Whether it is a security incident is for Business Support to decide (decisions-steward-survey, AI & Agent Engineering 3).
- **Every security-relevant generator fault is referred once.** A confirmed fault that meets a test of P-14 (an over-granting mapping among them) goes once, with no personal data, to Security operations & incident response on the widened row and its own cross-domain contract and event, as agent tooling's do (fourth open register, tech4-052; draft). The warning is not held back for it.
- **Security handling is not done here.** Tracking a vulnerability and responding to a security incident moved to Business Support (Technical domain map, scope decision "Security, identity & compliance").

Not settled; each is an open question:

- How teams that took a version without being recorded in the register are reached (Open questions 5).
- What happens to an offered catalog refresh step that runs the faulty version (`tech:catalog/contract/mcp-catalog-refresh`, open question 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Product ontology guidelines, rule 8 and guide 5, "Keep the MCP catalog in sync" and "Enforce authorization at execution time" (Established): what counts as a wrong catalog or permission mapping. No catalog entry.
- Technical domain map, purpose and scope decisions: recorded decisions; no catalog entry.
- No law is stated. Whether any law or customer contract requires notice of a fault in tooling that exposed a tool beyond its permissions has no source in the RAG.

## Used by

- `tech:journey/generator-fault-correction`, "Correcting a faulty MCP generator", stages 1 and 4. The specification and contract are written for this journey. It is the only journey in the graphs that uses this capability.

## Specification

[`../specifications/generator-fault-notification.feature`](../specifications/generator-fault-notification.feature)

## Contract

[`../contracts/generator-fault-notification.md`](../contracts/generator-fault-notification.md) (draft). The existing "MCP generators" and "tool-catalog refresh" contracts carry released versions, not a warning or a fault report. The security referral has its own cross-domain contract, [`../contracts/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md`](../contracts/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md) (fourth open register, tech4-052; draft).

## Personal data

None is needed. A warning names the generator version, the fault and the teams it goes to, never a person (as the register names teams: register contract, guarantee 8). A wrong permission mapping concerns which permission a tool carries, not the data the tool handles.

## Open questions

1. **Security referral route.** Decided: a mapping that grants more than `permissions.yaml` allows is referred to Business Support's Data Management & Security, which decides whether it is a security incident (decisions-steward-survey, AI & Agent Engineering 3). The row is now drawn: "MCP tool generation | Referral of a mapping that grants more than `permissions.yaml` allows, to Security operations & incident response" (Technical context map, section 5). Decided (P-14, third open register, bss3-061; draft): a fault is security-relevant if it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent. Decided (fourth open register, tech4-052, option (a); draft): the row is widened to "a security-relevant generator fault (P-14), an over-granting mapping among them", with its own cross-domain contract and the event `tech:event/generator-fault-notification/security-relevant-finding-referred`. Still open: the `consumes` entry on Business Support's `record-advisory` (`bss-data-management-security`).
2. **Must teams regenerate?** Decided: advised, not required (decisions-steward-survey, AI & Agent Engineering 2).
3. **How a fault report arrives.** No row carries a report from a Product Team or from a pipeline check back to MCP tool generation (MCP generators contract, open question 3). Needs agreement from `pt-product-ontology` and `tech-delivery-practices-tooling`.
4. **Route of the warning.** The MCP generators row's contract does not list a warning among what it exposes. Whether the warning travels that row is not recorded.
5. **The register's reach.** Decided: every MCP generator version released is entered in the one register with its adopting teams (decisions-steward-survey, AI & Agent Engineering 1), and the owning capability releases it (AI & Agent Engineering 8). Still open: no row carries the adopting teams from Reusable frameworks & components, and how teams that ran a version without being recorded are reached. Needs agreement from `tech-architecture-standards`.
6. **Warning and release order.** Decided: the warning goes at once with the risk and a workaround, and the corrected version follows (decisions-steward-survey, AI & Agent Engineering 2).
7. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role.
8. **The faulty version.** Whether a faulty version or the refresh step that runs it is withdrawn, kept with a warning or superseded is not recorded (`tech.undecided.catalog-refresh-step-withdrawal-not-defined`).
9. **Description overlap.** The graph description says this capability "releases a corrected generator"; the journey releases it through MCP tool catalog generation at stage 5, and the owning capability approves the release (decisions-steward-survey, AI & Agent Engineering 8). The graph description still states the older wording.
10. **Role question, parked:** who holds the MCP generator maintainer role is a role question for the Management domain map's open questions.
