---
id: mgmt:catalog/policy/signing-authority-kept-in-governance
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/signing-authority-register, mgmt:capability/treasury-controls-administration, mgmt:subdomain/governance, mgmt:subdomain/capital-planning]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# The list of who may bind the company is kept in Governance; the bank controls are operated in Capital planning

Draft. Not agreed until the steward approves it.

1. **One list, in Governance.** The list of who may sign for or bind the company, including the bank mandate, is kept in Governance, with the corporation's other records and authority to act.[^1]
2. **Bank controls are operated elsewhere.** Capital planning operates the bank controls under the authority Governance records. Governance operates no bank control, and Capital planning keeps no list of its own of who may bind the company.[^2]
3. **Contracts above delegated limits.** Signing a contract above a team's delegated limit sits in Governance.[^3]

## Classification

`application-policy`: a recorded decision about where the list and the bank controls sit. A later decision could change it.

## Open questions

- Who is on the list, for which kinds of matter and up to what amount: nothing is recorded, and the delegated signature limits are not yet defined.
- By what act a person is put on or taken off the list (a board resolution, an officer's decision, a rule that follows a role): not decided. It depends in part on Delaware (US) law and the corporate documents, neither of which is in the RAG; no rule is stated here.
- What a bank itself requires before it accepts a change to the mandate: no source is in the RAG.

[^1]: `ontologies/management/domain-models/domain-map.md`, Governance row ("the list of who may sign for or bind the company, including the bank mandate"); Decisions from review, "Who keeps the corporation's own records and the list of who may bind it (directors and officers, minutes and resolutions, registered agent and official mail, signatories and the bank mandate)?".
[^2]: Same decision ("Capital planning operates the bank controls under that authority"); `ontologies/management/domain-models/context-map.md`, section 1, Governance to Capital planning, "Signing authority and the bank mandate".
[^3]: `ontologies/management/domain-models/domain-map.md`, Governance row ("signing contracts above delegated limits").
