---
id: mgmt:catalog/policy/outside-audit-arranged-in-governance
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/outside-auditor-arrangement, mgmt:subdomain/governance, mgmt:role/outside-auditor]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# The outside audit is arranged in Governance, and the auditor reports to the board

Draft. Not agreed until the steward approves it.

1. **There is an independent audit, and Governance arranges it.** The independent audit of Durion's books and controls is arranged in Governance.[^1]
2. **The auditor reports to the board.** The audit is made by an outside auditor who reports to the board.[^1] The audit engagement and the findings reported to the board connect the external auditors to Governance.[^2]
3. **The outside auditor is a role.** Its home domain is Strategy & Governance.[^3]
4. **A role held outside, an external party still.** An outside firm holds the role and still connects as an external party through an anti-corruption layer. Who holds the role is a separate fact from the role.[^4]

## Classification

`application-policy`: a choice Durion has made about where a responsibility sits and to whom the auditor reports, recorded in the Management domain map's Decisions from review. It states no law. Whether Delaware law (US, for the entity), US federal law, a state's law, an investor agreement or the corporate documents require an audit, set who appoints the auditor or set what makes an auditor independent is not in the RAG and is not stated here; nor is where Canada would differ.

## Open questions

- Whether the board itself appoints the auditor is not decided (gap in `mgmt:journey/outside-audit-cycle`, stage 1).
- What the audit covers, how often it is due and what makes an auditor independent are not recorded.
- Whether the audit firm is chosen and ordered through Procurement as a corporate vendor (the graph has Procurement as "support for the engagement of the audit firm as a corporate vendor"; open question of [Buying for the corporation sits in Procurement](corporate-buying-sits-in-procurement.md)).
- The context map connects the external auditors to Governance twice ("Audit findings, management letters" and "The audit engagement Governance arranges; findings reported to the board"), and also to Compliance ("Control testing") and to Accounting & financial reporting ("Financial audits"). How the four rows divide one audit is not spelled out (gap in `mgmt:journey/control-testing-cycle`, stage 3).

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Is there an independent audit of Durion's books and controls?"; Governance row ("arranging the outside auditor, who reports to the board").
[^2]: `ontologies/management/domain-models/context-map.md`, section 3, External parties, External auditors and Governance ("The audit engagement Governance arranges; findings reported to the board"; "Audit findings, management letters").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Are the board member, the outside auditor and the registered agent roles?".
[^4]: Same file, Decisions from review, "Can someone outside Durion hold a role, given that external parties connect through an anti-corruption layer?".
