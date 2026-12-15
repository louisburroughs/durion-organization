# Recheck notes: Shared Operations (generic class), 14 December 2026

Counts: before 27 buy, 1 provider_handover. After 19 open_source, 2 buy_and_extend, 3 build, 1 buy, 1 manual, 2 provider_handover.

| capability | was | now | reason |
| --- | --- | --- | --- |
| ai-agent-standards-approval | buy | open_source | Generic domain; document and review workflow on an open-source platform. |
| backup-and-recovery-requirements-approval | buy | open_source | Same as above. |
| break-glass-access-custody | buy | manual | Human-only; rare act of judgement; no tool needed. |
| certification-and-external-audits | provider_handover | provider_handover | Third-party provider; outside certifiers and auditors. |
| company-software-administration | buy | buy_and_extend | Thin admin layer over the products' published interfaces. |
| corporate-purchasing | buy | open_source | Open-source procurement platform plus Durion's limits and payment hand-off. |
| corporate-vendor-management | buy | open_source | Same platform as purchasing. |
| device-provisioning-and-lifecycle | buy | buy_and_extend | Thin device-management platform; not in the specialist class. |
| equipment-disposal | buy | build | Small workflow on the asset register. |
| joiner-and-leaver-setup | buy | buy | Exception class: identity and access management. |
| mandatory-cross-team-change-coordination | buy | open_source | Open-source work-tracking platform. |
| product-ontology-guideline-approval | buy | open_source | Same as the other approvals. |
| regulatory-requirements-translation | buy | provider_handover | Needs legal judgement; outside expert through Legal. |
| renewal-and-licence-tracking | buy | open_source | Records and dates on the procurement platform; feeds the subscription register. |
| service-agreement-management | buy | open_source | Open-source request-desk platform. |
| service-performance-review | buy | open_source | Same platform. |
| service-standards-alignment | buy | open_source | Same platform. |
| shared-vendor-contract-ownership | buy | open_source | Contract records stay on the procurement platform. |
| sourcing-strategy-and-spend-overview | buy | build | Small report over data already held. |
| standards-exception-and-non-conformance-handling | buy | open_source | Tracked items on an open-source register platform. |
| standards-publication-and-versioning | buy | open_source | Version-controlled open-source publishing. |
| supplier-risk-and-exit-planning | buy | open_source | Structured vendor records on the procurement platform. |
| technical-standards-approval | buy | open_source | Same as the other approvals. |
| vendor-sourcing-and-selection | buy | open_source | Workflow on the procurement platform. |
| workplace-asset-register | buy | open_source | Open-source asset inventory. |
| workplace-service-management | buy | open_source | Open-source help-desk platform. |
| workplace-technology-planning | buy | build | Small document-and-decision workflow. |
| workplace-user-support | buy | open_source | Open-source help desk with Durion's own AI agent. |

## Questions for The Board

None.

## Cross-team points

- **Identity and access (joiner-and-leaver-setup, break-glass-access-custody, company-software-administration, device-provisioning-and-lifecycle):** the identity product belongs to Business Support's Identity & access management (needs agreement from `bss-data-management-security`). If that subdomain buys an identity product, the joiner and leaver workflow should use it and not a second one. The open point in the new-hire review on where granting access sits is unchanged.
- **Procurement platform:** eleven capabilities (purchasing, vendors, contracts, risk, renewals, sourcing) assume one open-source procurement platform. Procurement also keeps the corporation's subscription register (The Board, answer 2), which should live there too. Needs agreement from `tech-architecture-standards` as the platform choice.
- **Request desk:** the service-management capabilities and workplace support assume one open-source request-desk platform, which Business Support's service request desk may share (needs agreement from the Business Support agents).
- **regulatory-requirements-translation:** the graph says `in-house`, but the work needs legal judgement, so the graph's provider and this capability's owner may need to change to third-party, instructed through `bss-legal`. This is a graph change, left for The Board's go-ahead. `ai-led-human-approved` stays as the mode for the review inside Durion.
- **Disposal:** any legal duty on disposal (data, environmental) goes to Legal and the outside expert.

## Proposals

- Treat `joiner-and-leaver-setup` as in the specialist-service class by its identity-lifecycle content, even though it sits in Workplace technology & support. Needs a recorded decision on class membership.
- Mark `company-software-administration` and `device-provisioning-and-lifecycle` as candidates for the same class if device and account security prove fast-moving. Not done here.
