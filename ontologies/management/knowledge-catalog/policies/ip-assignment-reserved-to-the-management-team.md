---
id: mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/ip-ownership-and-assignment-approval, mgmt:subdomain/product-portfolio-management, bss:subdomain/intellectual-property-support]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
---

# Assigning intellectual property is reserved to the Management Team

Draft. Not agreed until the steward approves it.

1. **Where ownership sits.** Durion's intellectual property is owned in Product portfolio management (Strategy & Governance, Management Team).[^1]
2. **Where approval sits.** IP assignments are approved in Product portfolio management.[^1]
3. **Who prepares.** Business Support's Legal domain (Intellectual property support) records IP and prepares assignments and registrations for Management Team approval. It prepares; it does not approve.[^2]
4. **No team assigns IP.** Assigning intellectual property is reserved outside the Product Team; IP is assigned by the Management Team.[^3]
5. **Licensing is out of scope for now.** Licensing Durion's intellectual property to others is not covered.[^4]

## Classification

`application-policy`: a choice recorded by decision (point 1 to 3 and 5) and stated in the operating model, a working draft (point 4). A later decision could change it. It states where Durion has put the responsibility; it states no law.

## Open questions

- Which role signs an assignment for the corporation. Governance keeps the list of who may sign for or bind the company; no entry for IP assignments is recorded.
- Whether registrations need the same approval: the Business Support domain map says "assignments and registrations for Management Team approval"; the Management domain map and the context-map row name assignments only.
- What the law requires for a valid assignment (US first, then Canada) is not in the RAG and is not stated here.

[^1]: `ontologies/management/domain-models/domain-map.md`, Product portfolio management row; Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?".
[^2]: Same decision; `ontologies/business-support/domain-models/domain-map.md`, Intellectual property support row; `ontologies/business-support/domain-models/context-map.md`, Management Team, "IP assignments for approval".
[^3]: `mgmt:rag/organizational-operating-model`, Product Teams, table "Reserved outside the Product Team"; `ontologies/product-team/domain-models/domain-map.md` (same table); `ontologies/business-support/domain-models/domain-map.md`, Legal ("External contracts are signed, and IP assigned, by the Management Team").
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed?".
