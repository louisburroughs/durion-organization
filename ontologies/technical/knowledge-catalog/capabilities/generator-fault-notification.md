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
---

# Generator fault notification

Warns the teams using a generator when it is found to produce a wrong MCP tool catalog or permission mapping, and releases a corrected generator (graph description). It confirms the fault and warns; each adopting team regenerates its own catalog with its own pipeline, and nothing here touches a product's catalog.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain ("Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages"). The subdomain says where the responsibility sits; it does not act. Its shared kernel names "generator" and "permission mapping" (Technical context map, section 2).

The graph relates it to two other subdomains:

- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): "carrying of the corrected generator into the catalog refresh step". The row "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh" carries released generator versions as steps ([cross-domain contract](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md)); in this journey that is stage 5, through MCP tool catalog generation and MCP catalog refresh.
- **Contracts & MCP tool catalog** (Product Team): "receipt of the warning and regeneration of its own tool catalog". The row "MCP tool generation | MCP generators | Out to the team" carries released generator versions; its [cross-domain contract](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) says notices of a faulty generator "may travel the same row", but its Exposed table does not list a warning, and no row carries a fault report back (its open question 3) (Open questions 3 and 4).

The adopting teams come from the one register in **Reusable frameworks & components** (Architecture & Standards; journey stage 3). No context-map row runs between the two domains (Open questions 5).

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

At stage 1: the MCP generator maintainer has confirmed the fault, or has not and nothing goes further. At stage 4: the maintainer has approved the warning and it has been sent to every team the register shows as having adopted the generator; or has declined the draft and nothing is sent. The journey goes on to the release of the corrected generator into the refresh step (stage 5) and to each team's regeneration and check of its own catalog (stage 6).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Nothing is sent before a person confirms and approves.** A drafted warning or fix reaches no team until the MCP generator maintainer has approved it (graph mode reason).
- **Only a released MCP generator.** The fault is in a generator's output (graph description; journey trigger). A wrong catalog that comes from a team's own `OpenAPI.yaml` or `permissions.yaml` is the team's (Contracts & MCP tool catalog owns its files and its catalog: [MCP generators contract](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md), Owner).
- **The fix is built and tested only in the Technical Team's tools-development sandboxes, and changes no product** ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decision "Production operations"). The team regenerates its own catalog (journey stage 6; graph relation to Contracts & MCP tool catalog).
- **A corrected generator is released as any version is**, only once the MCP generator maintainer approves its release ([MCP tool catalog generation](mcp-tool-catalog-generation.md), Exceptions; journey stage 5).
- **The warning requires nothing of a team.** Only standards approved by the Management Team's Standards subdomain bind (Technical domain map, "Demonstrate, don't police"). The journey's outcome that every adopting team "has regenerated its catalog" is an outcome, not a requirement (Open questions 2).
- **Security handling is not done here.** Tracking a vulnerability and responding to a security incident moved to Business Support (Technical domain map, scope decision "Security, identity & compliance").

Not settled; each is an open question:

- Whether a wrong permission mapping is referred to Business Support, and when (Open questions 1).
- Whether every adopting team must regenerate (Open questions 2).
- Whether the warning goes before or with the corrected generator's release (Open questions 6).
- Whether generators are recommendations the register holds, and how teams that took a version without being recorded are reached (Open questions 5).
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

[`../contracts/generator-fault-notification.md`](../contracts/generator-fault-notification.md) (draft). No new cross-domain contract is written: the existing "MCP generators" and "tool-catalog refresh" contracts carry released versions, not a warning or a fault report.

## Personal data

None is needed. A warning names the generator version, the fault and the teams it goes to, never a person (as the register names teams: register contract, guarantee 8). A wrong permission mapping concerns which permission a tool carries, not the data the tool handles.

## Open questions

1. **Security referral.** Stage 2's gap: "When a wrong permission mapping counts as a security incident is for Business Support's security policy to say; not recorded." No context-map row carries a fault from MCP tool generation to Business Support. Needs agreement from `bss-data-management-security`.
2. **Must teams regenerate?** The journey's outcome says every adopting team "has regenerated its catalog"; the Technical domain map says only approved standards bind. Needs agreement from `pt-product-ontology`.
3. **How a fault report arrives.** No row carries a report from a Product Team or from a pipeline check back to MCP tool generation (MCP generators contract, open question 3). Needs agreement from `pt-product-ontology` and `tech-delivery-practices-tooling`.
4. **Route of the warning.** The MCP generators row's contract does not list a warning among what it exposes. Whether the warning travels that row is not recorded.
5. **The register's reach.** Whether MCP generators are recommendations the one register holds is not settled (register policy, Not settled), and the generator release route is undecided (`tech:catalog/capability/mcp-tool-catalog-generation`, open question 3). No row carries the adopting teams from Reusable frameworks & components. Needs agreement from `tech-architecture-standards`.
6. **Warning and release order.** The warning is stage 4 and the release into the refresh step stage 5; whether the corrected version is released to teams with the warning or only later, and whether a warning may go before a fix exists, is not recorded.
7. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role.
8. **The faulty version.** Whether a faulty version or the refresh step that runs it is withdrawn, kept with a warning or superseded is not recorded (`tech.undecided.catalog-refresh-step-withdrawal-not-defined`).
9. **Description overlap.** The graph description says this capability "releases a corrected generator"; the journey releases it through MCP tool catalog generation at stage 5. Which capability carries the release is not recorded.
10. **Role question, parked:** who holds the MCP generator maintainer role is a role question for the Management domain map's open questions.
