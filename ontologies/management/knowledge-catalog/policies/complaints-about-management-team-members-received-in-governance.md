---
id: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/management-member-complaint-intake, mgmt:subdomain/governance, mgmt:subdomain/employment-separation]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Complaints about Management Team members are received in Governance

1. **Governance receives them.** A complaint about a Management Team member is received in Governance.[^1]
2. **Reports about Governance go to Human Resources.** A report about Governance itself is not received in Governance; Human Resources takes it.[^1]
3. **A member below C-level: investigated in Employment & separation.** A complaint about a Management Team member below C-level is passed from Governance to Employment & separation for investigation, by default.[^2]
4. **A C-level executive: the board.** A complaint about a C-level executive goes to the board, which manages an external investigator.[^3]
5. **Who decides the outcome.** The C-level executives decide the outcome of a complaint about a member below C-level; the board decides for a C-level executive.[^4]
6. **Nobody investigates a complaint about themselves.** Further special cases are not modelled.[^5]

## Classification

`application-policy`: a choice Durion has made about where complaints about Management Team members are received, investigated and decided, recorded in the Management domain map's Decisions from review. It states no law. Whether US federal or state law (or Canadian federal or provincial law) protects a person who raises such a complaint, or governs how it is received or kept, is not in the RAG and is not stated here.

## Open questions

- *Settled* (S&G 14): a complaint is received in Governance through the Corporate secretary role.
- *Settled* (S&G 14): a complaint about several members, some at C-level and some below, goes wholly to the board.
- How a C-level executive steps out of a decision about a peer is not modelled.
- Whether "by default" in item 3 allows any route other than the board's external investigator, and when, is not recorded.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who handles a complaint about a Management Team member?"; Governance row ("receiving complaints about Management Team members"); Employment & separation row ("Its employee relations work includes reports about Governance").
[^2]: Same file, Decisions from review, "Where does investigating a complaint about a Management Team member sit?"; `ontologies/management/domain-models/context-map.md`, section 1, Governance to Employment & separation, "Complaints about Management Team members, for investigation".
[^3]: Same file, Governance row ("A complaint about a C-level executive goes to the board, which manages an external investigator"); Decisions from review, "Can a Management Team member's complaint be investigated from inside?"; context map, section 3, Board of directors & advisors.
[^4]: Same file, Decisions from review, "Who decides the outcome of a complaint about a Management Team member?".
[^5]: Same file, Decisions from review, "Can a Management Team member's complaint be investigated from inside?".
