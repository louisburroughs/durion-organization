---
id: mgmt:catalog/policy/corporate-buying-sits-in-procurement
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:subdomain/procurement, mgmt:capability/corporate-purchasing]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Buying for the corporation sits in Procurement and is paid through Payables

What is bought for the corporation is bought in Procurement and paid in Payables; what a Product Team buys for itself is not.

1. **Buying for the corporation.** Buying for the corporation and managing its vendors, for example workplace devices and company software, sit in Procurement (Shared Operations, Management Team). The rule behind it: activities for the corporation belong to the Management Team; advice and guidance for Product Teams belong to Business Support.[^1]
2. **Product Teams buy for themselves.** Product Teams place their own orders and manage their own vendors within their limits, with Business Support's advice. Such a purchase is not placed in Procurement.[^2]
3. **Paid through Payables.** The corporation's purchases are paid through Payables. Procurement passes a purchase on for payment and pays nothing itself.[^3]
4. **Workplace technology.** Workplace devices and company software are bought through Procurement.[^4]
5. **Limits.** The limits for outside buying and delegated contract signature are set in Governance. Their values are not yet defined.[^5]

## Classification

`application-policy`: a choice recorded in the domain map and its "Decisions from review" table, which a later decision could change.

## Open questions

- Whether the limit for outside buying applies to the corporation's own purchases, or only to the teams that buy within "their limits". The domain map says the limits are set in Governance and the context map sends them out to Product Teams and to Business Support; nothing says what limit binds Procurement itself.
- Point 4 is also stated in [Workplace technology stays within Business Support's security and access policies](workplace-technology-within-security-and-access-policies.md), point 3, whose own open question asks whether it belongs in a Procurement policy. If this entry is agreed, that point can be removed there.
- What the Business Support and Technical Teams buy for themselves, and where, is not stated in the Management domain map: the decision names Product Teams only.
- Whether an insurer or broker that another Management domain uses is contracted through Procurement. (Benefits and well-being providers, outplacement providers, the outside auditor, screening providers, counsel for disputes and counsel for a financing are contracted in Procurement by recorded decision.)[^6]

[^1]: `ontologies/management/domain-models/domain-map.md`, Shared Operations, Procurement row; Decisions from review, "Who runs workplace technology and buys for the corporation?".
[^2]: Same file, Procurement row and the same decision ("Product Teams place their own orders and manage their own vendors within their limits, and Payables pays").
[^3]: `ontologies/management/domain-models/context-map.md`, section 1, row Procurement to Payables ("Purchases for payment"; "The corporation's purchases are paid through Payables"); domain map, Payables row.
[^4]: `ontologies/management/domain-models/context-map.md`, section 1, row Procurement to Workplace technology & support ("Devices and software"; "Workplace technology is bought through Procurement").
[^5]: `ontologies/management/domain-models/domain-map.md`, Governance row and "Responsibilities confirmed in review" ("Setting limits for outside buying, delegated contract signature and team pricing: Governance"); Management glossary, "Delegated limits".
[^6]: `ontologies/management/domain-models/domain-map.md`, Shared Operations, Procurement row ("Contracting the providers chosen or instructed in other subdomains sits here"; financing counsel, open point 5); `ontologies/management/domain-models/decisions-steward-survey.md`, Human Resources 18 (outplacement providers: Procurement sources them and holds the contract), Strategy & Governance 8, Risk & Compliance 14; open register row mgmt-091.
