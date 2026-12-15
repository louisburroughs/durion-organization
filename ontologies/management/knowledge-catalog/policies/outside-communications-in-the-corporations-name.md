---
id: mgmt:catalog/policy/outside-communications-in-the-corporations-name
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/corporate-communications, mgmt:subdomain/brand-corporate-communications]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
---

# Communications in the corporation's name sit in Brand & corporate communications

1. **Corporate communications.** The Durion Software Solutions corporate brand and corporate communications sit in Brand & corporate communications (Strategy & Governance, Management Team).[^1]
2. **Product brands stay with their teams.** Product brands, such as Positivity, stay with their Product Teams; a team's communication under its product brand is the team's own.[^1]
3. **A declared emergency.** During a declared emergency, what Durion says outside is coordinated and approved in Brand & corporate communications, for every outside audience.[^2]
4. **The team still delivers.** In a declared emergency a Product Team still delivers messages to its own customers; it receives the approved outside message and delivers it.[^3]
5. **Through the gate.** A corporate communication leaves the company only through the disclosure gate, as [What leaves the company passes the disclosure gate](disclosure-gate-for-what-leaves-the-company.md) states.[^4]

## Classification

`application-policy`: recorded decisions on where communications sit. Point 3 is the one case in which a Product Team's outside message is approved outside the team; it is a recorded decision, not a routine approval gate.

## Open questions

- Who approves which kind of corporate communication is not decided (gap in `mgmt:journey/corporate-communication-release`, stage 3).
- Whether "corporate communications" covers communication inside the company is not recorded; see [Internal corporate announcements](../capabilities/internal-corporate-announcements.md).
- Where the line falls between a corporate communication and a Product Team's own marketing when a message names both the corporation and a product.
- Whether point 3 reaches the Business Support and Technical Teams' outside messages; the context map carries the approved message to Product Teams only.

[^1]: `ontologies/management/domain-models/domain-map.md`, Brand & corporate communications row; Decisions from review, "Who owns the corporate brand and corporate communications?".
[^2]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?"; `ontologies/management/domain-models/context-map.md`, section 1, Enterprise risk to Brand & corporate communications ("Declared emergencies").
[^3]: Same decision; `ontologies/management/domain-models/context-map.md`, section 3, Product Teams and Brand & corporate communications; `ontologies/product-team/domain-models/context-map.md`, Customer support row ("Approved outside messages in a declared emergency, which the team delivers to its own customers").
[^4]: `ontologies/management/domain-models/context-map.md`, section 3, External parties ("Anything leaving the company passes the disclosure gate in Governance and Compliance").
