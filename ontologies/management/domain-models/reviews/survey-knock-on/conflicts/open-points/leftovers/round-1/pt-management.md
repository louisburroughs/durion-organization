---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/pt-management
status: draft
owner: pt-management (Product Team, Management)
---

# Round 1: pt-management

## L3: Which capability produces the team's own risk report, and how does a vendor's risk get into it?

**Answer.** No existing Product Team capability produces the one approved risk report per cycle that the Management context map describes (line 257), so a new capability is proposed, `pt:capability/team-risk-report` (name provisional), which sits in Management in Consensus decisions & escalation. Purchasing & outside services supplies a team vendor's risk to it as an input. The vendor risk is the team's own supplier-risk result, which `pt:capability/team-vendor-exit-planning` already produces and which currently relates straight to `mgmt:subdomain/enterprise-risk`.

**Basis.**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md`, P2: a team vendor's risk reaches Enterprise risk through the team's own risk report. The team makes and keeps its own result, and nobody outside the team approves it.
- `ontologies/management/domain-models/context-map.md` lines 257, 331 and 362: one approved risk report per cycle from the team's Team Management, saying "no risk" when there is none, with key-person dependency, continuity input and, for a Product Team, a team vendor's risk.
- `ontologies/product-team/domain-models/context-map.md` line 224 (Purchasing & outside services to the Management Team: "a team vendor's risk, carried in the team's own risk report"). Its diagram edge is `diagrams/context-map-teams.dot` line 109.
- `ontologies/product-team/knowledge-graph/graph.yaml`: no capability is named or described as the consolidated team report. Eight capabilities each relate directly to `mgmt:subdomain/enterprise-risk` for one kind of risk. They are `financial-risk-reporting`, `team-vendor-exit-planning` ("destination of supplier risk the team reports"), `key-dependency-tracking`, `production-ai-agent-oversight`, `customer-data-loss-handling`, `release-deployment`, `recovery-exercising` and `emergency-referral-and-response`. The journey `pt:journey/team-vendor-exit` has the stage "Report of supplier risk", with `mgmt:role/corporate-buyer` and `mgmt:role/enterprise-risk-officer`, and hands to "Management: supplier risk and exit planning". That reads as a report to the corporation's own Procurement, which P2 no longer supports for a team vendor.
- `ontologies/product-team/domain-models/domain-map.md` (Management section): the team plans its own work and decides by consensus, and no manager role sits above it. Approving the report is therefore the team's own consensus.

**Proposal.** Invented and labelled; it builds on the files above.
- **New capability `pt:capability/team-risk-report`**, "Team risk report", in Management / Consensus decisions & escalation. Once per cycle it gathers the risk inputs the team's other capabilities already hold, puts them to the team for consensus, and sends one approved report to `mgmt:subdomain/enterprise-risk`. It sends "no risk" when there is none. Proposed mode: AI-led and human-approved. AI collects and drafts, and the team approves by consensus, as `financial-risk-reporting` already is. Provider: in-house.
- **Inputs, by existing id.**
  - Vendor risk comes from `pt:capability/team-vendor-exit-planning` (dependency, second source, exit plan). The team's supplier-risk result is made there, with Procurement Advisory's guidance and checklist on request (P2), and nobody outside the team approves it.
  - Financial risk comes from `pt:capability/financial-risk-reporting`.
  - Key-person dependency and continuity come from `pt:capability/key-dependency-tracking`, `pt:capability/product-continuity-planning` and `pt:capability/long-absence-cover`.
  - AI-agent, delivery and data-loss risk come from `production-ai-agent-oversight`, `release-deployment` and `customer-data-loss-handling`, if the team wants them in the same report.
- **How a vendor's risk gets in.** The result is stated in the same terms as the supplier risk assessment Procurement uses, so Enterprise risk reads team and corporate vendors alike. It is attached to the report as a vendor line. A vendor whose failure would stop the product is called out even if the team judges the risk low. Nothing about the vendor goes to Procurement, because the supplier risk condition does not cover team vendors.
- **Edges if adopted.** Direct `relates_to` edges from the input capabilities to Enterprise risk become inputs to `team-risk-report`, and `team-risk-report` takes over the edge to `mgmt:subdomain/enterprise-risk`. Whether the existing direct edges stay for urgent single reports (data loss and emergencies are reported when they happen, not once per cycle) is for the owners of those capabilities to say. I propose they stay for events and only the periodic items move into the report.
- **Adoption needs:** The Board's agreement to the new capability and its place in Management; agreement from `pt-finance` that `team-vendor-exit-planning` feeds the report instead of going straight to Enterprise risk; agreement from `mgmt-risk-compliance` on the report's content and cycle.

**What I could not accept.** Nothing so far. I cannot accept that Procurement or Enterprise risk approves or re-assesses a team vendor's risk before the report is accepted. That would reverse P2 ("nobody outside the team approves it"). I also cannot accept putting the report in Purchasing & outside services, because the report covers more than vendors and its approval is the team's consensus.

**Changes in my domain if adopted.**
- Product Team graph: one new capability node, `part_of` the Consensus decisions & escalation subdomain, with `relates_to` edges to its inputs and to `mgmt:subdomain/enterprise-risk`. Typed edges are `requires` or `precedes` from each input, to be set when the capability is written.
- Catalog: a new entry, specification and contract, a tool design, and the error codes it needs. The Product Team's own Enterprise-risk contracts (SRE, DevOps) are unchanged.
- Domain map and context map (both teams): reword the Product Team's row so the vendor risk and the other periodic risks are carried by the team's risk report from Team Management, as Management's row already says. Product Team line 224 gets a source subdomain of Consensus decisions & escalation, with Purchasing & outside services as an input. Redraw `context-map-teams.dot` edge line 109 and regenerate the SVG.
- Journey `pt:journey/team-vendor-exit` stage 5 ("Report of supplier risk") would need its roles and its hand-over restated: the team's risk report instead of Procurement's supplier risk and exit planning, and `mgmt:role/corporate-buyer` removed. This also touches the first two team vendor journeys. The Procurement hand-over for a vendor every product depends on stays.

**Cross-team conflicts.**
- `pt:journey/team-vendor-exit` (`ontologies/product-team/knowledge-graph/graph.yaml` around line 3122) hands a team vendor's exit to "Management: supplier risk and exit planning", and `ontologies/management/knowledge-graph/graph.yaml` has the capability with a role "source of supplier risk for the vendors the corporation and every product depend on" (line 14965). P2 says a team vendor's risk goes through the team's risk report instead. What the answer changes: a journey's stages (stage 5 of the exit journey) and the capability's owner and provider for the report. Not a specification outcome.
- `ontologies/management/domain-models/context-map.md` line 257 says the report comes from "the team's Team Management". The Product Team context map names no Management subdomain as the source of the report, and nothing in the graph produces it. That is the gap this proposal fills. What it changes: a capability's owner. Needs agreement from `pt-finance` and `mgmt-risk-compliance`.
- `pt:capability/financial-risk-reporting` is `part_of` Team budget & P&L and reports straight to Enterprise risk, and its journey carries a gap ("no agreed link carries it"). If it feeds `team-risk-report`, its owner stays pt-finance. I leave the choice to `pt-finance`.

**Open questions.**
- Cycle length and content of the report are policy content for Enterprise risk, not for me to set.
- Whether event-driven reports (data loss, emergencies) stay separate from the periodic report.
- Roles: none agreed. Which role holds the report is parked in the Management domain map's open questions, per CLAUDE.md.
