---
id: mgmt:domain-model/review/survey-knock-on/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Shared Operations

Decisions are the Shared Operations rows of `ontologies/management/domain-models/decisions-steward-survey.md` ("SO n" below). Rows skipped: SO16 ("Same as" Finance & Investor Relations 5). SO19 and SO20 only touch other domains' files (see that section). Every changed entry keeps `status: draft` and lists the decision in its sources. Files are under `ontologies/management/`; "all four" means the capability entry (`knowledge-catalog/capabilities/`), specification (`knowledge-catalog/specifications/`), contract (`knowledge-catalog/contracts/`) and tool design (`tools/operations/`).

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| SO1, SO2 | technical-standards-approval (all four) | Every standard decided by Management Team consensus with the CTO's agreement, and recorded with reasons. A check against Business Support's security policies and Compliance's obligations comes first (precondition 5). Product Teams are heard only through the Technical Team's proposal. Three new scenarios. Undecided authority and consultation rows replaced by new codes. Ops: security policies from `bss:subdomain/security-policy-risk`, and the CTO's agreement and the Management Team decision as inputs |
| SO1, SO2 | ai-agent-standards-approval (all four) | Rewritten as a review step that passes the review to Technical standards approval. Four undecided rows removed. Ops: approve and decline removed; propose-review (open false, to `mgmt:capability/technical-standards-approval`) and check-requirements kept |
| SO1, SO2 | backup-and-recovery-requirements-approval (all four) | Same treatment as the AI agent approval. Ops: approve and decline removed; propose-assessment and check-requirements kept |
| SO1, SO2 | product-ontology-guideline-approval (all four) | Consensus with the CTO's agreement, the check first, hearing through the proposal. Guideline-hearing row removed. Preconditions 3–4, guarantees 6–7 |
| SO1 | regulatory-requirements-translation (all four) | CTO's agreement and consensus (input, precondition 3, guarantee 7, new scenario). The drafting route under option A's wording is left open |
| SO3 | standards-exception-and-non-conformance-handling (all four) | Checks offered, not forced; an exception follows the Technical Team's advice; risk goes to the enterprise risk register and the standard applies meanwhile; security-policy shortfall goes to Business Support; a legal obligation cannot be excepted; certification findings go to Compliance. Five new scenarios, guarantees 6–9, three new codes |
| SO3 | contracts/standards-to-product-engineering-exception-requests-and-decisions.md | Risk register and "standard applies meanwhile" added to the exposed decision. The undecided policy-or-obligation row replaced by two new codes |
| SO3, SO7 | certification-and-external-audits (all four) | Findings go to Compliance; the certification body is bought in Procurement. Two new scenarios. Outside-provider-choice row removed |
| SO3, SO4, SO5 | mandatory-cross-team-change-coordination (all four) | Declaration made in Shared services management by consensus, only on a recorded decision (an approved standard, or a vendor-exit decision). It triggers the Technical Team's method. Declaration-authority and shared-vendor-exit rows removed. New basis code |
| SO5, SO6 | supplier-risk-and-exit-planning (all four) | Procurement prepares; the CTO agrees; risk accepted only within appetite; exit decided by Management Team consensus after Enterprise risk checks the continuity plan; vendor checks are conditions of signature. Four new scenarios, four new codes |
| SO5–SO8, SO17 | shared-vendor-contract-ownership (all four) | Vendor checks are a condition of holding the contract (the result only). The contract stays held until an exit is decided. Billing provider performance matters pass to Procurement. Anything more than one team uses is noted. Three new scenarios. Ops: vendor-checks input; the exit-decision code replaced by the data-return code |
| SO6, SO7, SO17 | vendor-sourcing-and-selection (all four) | Vendor checks run during assessment and are conditions of signature. A failed check or an unsigned contract returns to selection. Nothing is integrated before signature. Checks record results only. Shared items are sourced here, with build-or-buy as a recommendation. Three new scenarios, guarantees 7–8. Ops: screening input made "always" from Compliance; the proposed supplier goes to `mgmt:subdomain/compliance`; the supplier-checks code removed |
| SO6, SO7, SO9, SO13, SO15 | corporate-purchasing (all four) | Recorded capital decision required (new precondition 4): routine spending via Team budget & profit-share allocation, larger items via the board through Board reporting. Requester confirms receipt before payment. Shared items are bought here. A missing joiner licence is bought. A person confirms outward effects. Four new scenarios, guarantees 7–11, two new codes. The budget code is reworded to the parked threshold |
| SO8 | sourcing-strategy-and-spend-overview (all four) | Team purchases come from Payables' records with no duty on teams. A team vendor's risk goes to Enterprise risk. Two new scenarios, guarantees 6–7. Team-purchases code removed. Ops input from `mgmt:subdomain/payables`, output to `mgmt:subdomain/enterprise-risk` |
| SO8 | corporate-vendor-management (entry, contract, ops) | Billing provider performance matters pass to Procurement. Billing operations role added as a caller of record-vendor-experience |
| SO10, SO11 | service-agreement-management (all four) | Technical Team services under agreements like Business Support's: the Technical Team drafts the levels and is a party. A withdrawn agreement withdraws the offering. A lasting shortfall feeds an agreement change. Three new scenarios, guarantees 6–8. Ops: two new inputs |
| SO10, SO11 | service-performance-review (all four) | Improvements are proposals the providing team adopts or declines by consensus. A decline is recorded for follow-up. A lasting shortfall goes to Service agreement management. Technical Team services are reviewed on simple measures. Two new scenarios, guarantees 7–9. Poor-review code replaced by a new not-permitted code |
| SO12, SO15 | workplace-technology-planning (all four) | Owning function accepts the requirements, and a security and data check is made, before sourcing (precondition 5). A plan change stops sourcing. Policies arrive by their own row. Two new scenarios, guarantees 6–8, three new codes. Plan-changed code removed |
| SO13, SO14, SO18 | joiner-and-leaver-setup (all four) | Standard bundle with no per-joiner approval; only payroll, finance or billing access is approved, in Identity & access management. A missing licence starts a purchase and set-up waits. On a departure: access revoked at once, nothing closed or wiped until the legal hold check clears, a sole-held account goes into custody first. Routine confirmations stand alone. Three new scenarios, guarantees 4–6. Ops: two new operations (request-missing-licence, request-leaver-access-revocation) |
| SO13 | company-software-administration (all four) | Standard bundle with no per-joiner approval; set-up waits for a missing licence. Scenario "Nothing is set up before the set-up is approved" replaced by two scenarios. Approval blocks kept in ops only because the graph mode still requires them |
| SO14 | break-glass-access-custody (all four) | A departing person's sole-held account goes into custody first (guarantee 8, new scenario, input from joiner and leaver setup) |
| SO13, SO14 | renewal-and-licence-tracking (all four) | Set-up waits for a missing licence. A leaver's licence is not released before the legal hold check clears. Two new scenarios, guarantees 6–7 |
| SO14, SO18 | workplace-asset-register (all four) | A returned device is shown on the role holder's confirmation alone. Software is shown as released only after the legal hold check clears. One new scenario, guarantees 6–7 |
| SO15 | workplace-user-support (all four) | AI limits come from the approved support offering. A person confirms each irreversible or outward effect. One new scenario, guarantee 8, one new code |
| SO15 | workplace-service-management (entry, contract) | The approved support offering is where the AI limits are set (guarantee 6) |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| SO1 | Management | Remove `mgmt:capability/standards-publication-and-versioning` requires `mgmt:capability/ai-agent-standards-approval` |
| SO1 | Management | Remove `mgmt:capability/standards-publication-and-versioning` requires `mgmt:capability/backup-and-recovery-requirements-approval` |
| SO1 | Management | Add `mgmt:capability/ai-agent-standards-approval` precedes `mgmt:capability/technical-standards-approval` |
| SO1 | Management | Add `mgmt:capability/backup-and-recovery-requirements-approval` precedes `mgmt:capability/technical-standards-approval` |
| SO1 | Management | Relabel `mgmt:capability/ai-agent-standards-approval` and `mgmt:capability/backup-and-recovery-requirements-approval` as review steps (label only; ids stay) |
| SO1 | Technical | `tech:journey/ai-agent-requirements-proposal` stage 3 and `tech:journey/agent-requirements-proposal` stage 6: use `mgmt:capability/technical-standards-approval` for the decision |
| SO1 | Product Team | `pt:journey/backup-and-recovery-assurance` stage 2: use `mgmt:capability/technical-standards-approval` for the decision |
| SO2 | Management | `mgmt:journey/technical-standard-approval`: add a check stage at stage 3, before the decision |
| SO3 | Management | Remove `mgmt:capability/certification-and-external-audits` precedes `mgmt:capability/standards-exception-and-non-conformance-handling` |
| SO3 | Management | Remove `mgmt:capability/standards-exception-and-non-conformance-handling` parallel_with `mgmt:capability/control-remediation-follow-up` |
| SO3 | Management | `mgmt:journey/certification-and-external-audit` stage 5: drop `mgmt:capability/standards-exception-and-non-conformance-handling` |
| SO4 | Management | Replace `mgmt:capability/mandatory-cross-team-change-coordination` precedes `tech:capability/migration-method-development` with `mgmt:capability/mandatory-cross-team-change-coordination` triggers `tech:capability/cross-team-migration-method` |
| SO5 | Management | `mgmt:journey/supplier-exit`: the consensus-decision-making edge into the exit changes from precedes to requires, and `mgmt:capability/corporate-continuity-planning` is added at stage 4, before the exit decision |
| SO5, SO6 | Management | Replace `mgmt:capability/supplier-risk-and-exit-planning` precedes `mgmt:capability/shared-vendor-contract-ownership` with `mgmt:capability/shared-vendor-contract-ownership` requires `mgmt:capability/supplier-risk-and-exit-planning` |
| SO8 | Management | `mgmt:capability/sourcing-strategy-and-spend-overview`: replace relates_to `pt:subdomain/purchasing-outside-services` (team purchases) with the existing relates_to `mgmt:subdomain/payables`; add relates_to `mgmt:subdomain/enterprise-risk` |
| SO9 | Management | `mgmt:capability/corporate-purchasing` requires the Team budget & profit-share allocation capability that records the capital decision (id to be confirmed by `mgmt-team-management`) |
| SO11 | Management | Add `mgmt:capability/service-performance-review` triggers `mgmt:capability/service-agreement-management` (lasting shortfall) |
| SO12 | Management | Replace `mgmt:capability/workplace-technology-planning` precedes `mgmt:capability/vendor-sourcing-and-selection` with `mgmt:capability/vendor-sourcing-and-selection` requires `mgmt:capability/workplace-technology-planning` |
| SO13 | Management | `mgmt:capability/company-software-administration`: `props.mode` from ai-led-human-approved to deterministic, with `props.mode_secondary` ai-led-human-approved (payroll, finance and billing access only) |
| SO13 | Management | Add `mgmt:capability/joiner-and-leaver-setup` triggers `mgmt:capability/corporate-purchasing` (missing licence) |
| SO14 | Management | Add `mgmt:capability/joiner-and-leaver-setup` triggers `mgmt:capability/break-glass-access-custody` (sole-held account first) |
| SO14 | Management | Add `mgmt:capability/joiner-and-leaver-setup` requires `bss:capability/legal-hold-handling` (before closing, releasing or wiping) |
| SO15 | Management | `mgmt:capability/workplace-user-support`: add `props.mode_secondary` ai-led-human-approved for irreversible or outward effects |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| SO2 | Management | `mgmt.not-ready.standard-check-not-made` | A standard or guideline is to be decided before the check against Business Support's security policies and Compliance's obligations |
| SO1 | Management | `mgmt.not-ready.cto-agreement-not-given` | A standard, guideline, working standard or a shared vendor's risk assessment or exit plan is to stand without the CTO's agreement |
| SO3 | Management | `mgmt.not-permitted.security-policy-exception-outside-standards` | An exception to a Business Support security policy is asked of Standards; it goes to Security policy & risk |
| SO3 | Management | `mgmt.not-permitted.legal-obligation-not-excepted` | An exception to a legal obligation is asked; it cannot be excepted |
| SO3 | Management | `mgmt.not-permitted.certification-finding-handled-in-compliance` | A certification finding is brought to Standards; it goes to Compliance |
| SO4 | Management | `mgmt.not-ready.mandatory-change-basis-not-recorded` | A change is to be declared mandatory with no recorded approved standard or vendor-exit decision |
| SO5 | Management | `mgmt.not-ready.vendor-exit-not-decided` | An exit is acted on before the Management Team has decided it by consensus after the continuity check |
| SO5 | Management | `mgmt.declined.supplier-risk-above-appetite` | A supplier risk is above the risk appetite and is not accepted |
| SO6 | Management | `mgmt.not-ready.vendor-checks-not-passed` | A vendor is to be contracted or integrated and a security, privacy, supplier-risk or sanctions check is missing or failed |
| SO9 | Management | `mgmt.not-ready.capital-decision-not-recorded` | An order is to be prepared with no recorded capital decision covering it |
| SO9 | Management | `mgmt.not-ready.receipt-not-confirmed` | A purchase is to be paid and the requester has not confirmed receipt |
| SO11 | Management | `mgmt.not-permitted.review-improvement-binds-providing-team` | An improvement from a service review is treated as binding before the providing team adopts it |
| SO12 | Management | `mgmt.not-ready.owning-function-acceptance-not-given` | System requirements are to pass to sourcing before the owning function accepted them |
| SO12 | Management | `mgmt.not-ready.security-and-data-check-not-made` | System requirements are to pass to sourcing before the security and data check |
| SO12 | Management | `mgmt.withdrawn.plan-changed-sourcing-stopped` | The plan changed or no longer calls for the system; sourcing stops |
| SO13 | Management | `mgmt.not-ready.licence-not-bought` | A licence the standard bundle needs is missing; set-up waits for the purchase |
| SO14 | Management | `mgmt.not-ready.legal-hold-check-not-cleared` | An account is to be closed, a licence released or a device wiped before the legal hold check cleared |
| SO15 | Management | `mgmt.not-ready.person-confirmation-needed` | An AI agent working unattended would make an irreversible or outward effect no person has confirmed |
| SO1 | Management | `mgmt.undecided.standard-approval-authority` | Retire: decided |
| SO2 | Management | `mgmt.undecided.standard-review-consultation` | Retire: decided |
| SO1 | Management | `mgmt.undecided.requirements-approval-boundary-with-technical-standards` | Retire: decided |
| SO2 | Management | `mgmt.undecided.standards-proposal-review-route` | Retire: decided |
| SO2 | Management | `mgmt.undecided.security-and-obligations-check-in-approval` | Retire: decided |
| SO1 | Management | `mgmt.undecided.standards-approval-authority` | Retire: decided |
| SO2 | Management | `mgmt.undecided.guideline-product-team-hearing` | Retire: decided |
| SO3 | Management | `mgmt.undecided.uncorrected-shortfall-handling` | Retire: decided |
| SO4 | Management | `mgmt.undecided.mandatory-change-declaration-authority` | Retire: decided |
| SO5, SO6 | Management | `mgmt.undecided.supplier-risk-before-contract` | Retire: decided |
| SO5 | Management | `mgmt.undecided.shared-vendor-exit-decision` | Retire: decided (no Shared Operations file uses it now) |
| SO6 | Management | `mgmt.undecided.supplier-checks-before-choice` | Retire: decided |
| SO8 | Management | `mgmt.undecided.team-purchases-in-spend-overview` | Retire: decided |
| SO11 | Management | `mgmt.undecided.poor-service-review-consequence` | Retire: decided (still cited in both competency-question files) |
| SO12 | Management | `mgmt.undecided.plan-changed-after-system-requirements` | Retire: decided |
| SO3 | Management | `mgmt.undecided.exception-to-policy-or-obligation-route` | Reword or retire once the Technical Team's standards-exception-advice no longer uses it |
| SO9 | Management | `mgmt.undecided.purchase-without-confirmed-budget` | Reword: only the line between routine and larger spending is undecided (#659) |
| SO10 | Management | `mgmt.undecided.technical-service-performance-measure` | Reword: which simple measures, not whether Technical Team services are reviewed |
| SO14 | Management | `mgmt.undecided.emergency-access-for-a-departing-holder` | Reword: only use before the departure is undecided |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| SO2 | Business Support, Security policy & risk | Management, Standards | Published security policies for the check before a decision | Published constraint (applied: business-support) (applied: management, already present) |
| SO2 | Management, Compliance | Management, Standards | Obligations for the check before a decision | Agreed message (applied, already present) |
| SO3 | Management, Standards | Management, Enterprise risk | Risk of an accepted exception or an open shortfall | Agreed message (applied, already present) |
| SO3 | Management, Standards | Management, Compliance | Certification findings | Agreed message (applied, already present) |
| SO3 | Product Teams, Product engineering | Business Support, Security policy & risk | Request for an exception to a security policy; decision back | Service (applied: product-team) (applied: business-support) |
| SO4 | Management, Shared services management | Technical, Technology portability & migration methods | Declared mandatory change that starts the method | Agreed message (applied: technical) (applied: management, already present) |
| SO5 | Management, Enterprise risk | Management, Procurement | Risk appetite; continuity-plan check before an exit | Agreed message (applied, already present) |
| SO5, SO8 | Management, Procurement | Management, Enterprise risk | Accepted supplier risk assessment; a team vendor's risk | Agreed message (applied, already present) |
| SO6 | Management, Procurement | Management, Compliance | Proposed supplier for sanctions screening; result back | Agreed message, two-way (applied, already present) |
| SO6 | Business Support, Data Management & Security (subdomain to be confirmed) | Management, Procurement | Vendor security and privacy check results | Service (not applied: business-support, the Business Support subdomain is to be confirmed) |
| SO8 | Management, Payables | Management, Procurement | Payment records, including teams' own purchases, for the spend overview | Agreed message (applied, already present) |
| SO8 | Management, Revenue collection & billing operations | Management, Procurement | Billing provider performance matters | Agreed message (applied, already present) |
| SO9 | Management, Team budget & profit-share allocation | Management, Procurement | Recorded capital decision for routine spending | Agreed message (applied, already present) |
| SO9 | Management, Board reporting (Strategy & Governance) | Management, Procurement | Board's capital decision for larger items | Agreed message (applied: management, already present) |
| SO9 | Management, the requesting subdomain (e.g. Workplace technology & support) | Management, Payables | Requester's confirmation of receipt | Agreed message (not applied: the requesting subdomain is only given as an example (Workplace technology & support), so no exact link is named) |
| SO10 | Management, Shared services management | Business Support, Service catalog & service levels | Technical Team services for the service catalog | Open host service (applied: business-support) (applied: management, already present) |
| SO11 | Management, Shared services management | Business Support or Technical Team (providing team) | Service review reports and proposed improvements; adoption or decline back | Two-way, own row (not applied: technical: no Technical Team subdomain is named) (not applied: business-support, no Business Support subdomain is named) |
| SO12 | Management, Payroll & benefits; Accounting & financial reporting | Management, Workplace technology & support | System requirements needs and acceptance; access confirmation | Agreed message (applied, already present) |
| SO12 | Business Support, Security policy & risk | Management, Workplace technology & support | Security and access policies | Published constraint, own row (applied: business-support) (applied: management, already present) |
| SO14 | Business Support, Records management & retention | Management, Workplace technology & support | Legal hold check cleared for a leaver | Agreed message (applied: business-support) (applied: management, already present) |
| SO14 | Management, Workplace technology & support | Business Support, Identity & access management | Request to revoke a leaver's access at once | Service (applied: business-support) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| SO1, SO4 | Management | Open question 6 (consensus or the CEO/CTO list for standards and mandatory declarations) is closed: consensus with the CTO's agreement; declaration by consensus |
| SO1 | Management | Standards row text: "approving the technical standards" should name AI agent and backup and recovery requirements as standards decided there, with those approvals as review steps |
| SO7 | Management | Decision "Who holds the contract ... vendor every product depends on" says the Technical Team keeps selecting the vendor; SO7 calls build-or-buy a recommendation (see Open points) |
| SO13 | Management | Decision of 4 December 2026 on new-employee access: add that only payroll, finance or billing access needs per-joiner approval |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| SO1 | tech-ai-agent-engineering | ontologies/technical/knowledge-catalog/contracts (AI agent requirements proposal) and `tech:journey/ai-agent-requirements-proposal`, `tech:journey/agent-requirements-proposal` | The decision is in Technical standards approval; the AI agent approval is a review step |
| SO1 | tech-architecture-standards | Technical standards proposal contracts | Decision by Management Team consensus with the CTO's agreement; proposal records Product Teams' comments (SO2) |
| SO1 | pt-product-development | `pt:journey/backup-and-recovery-assurance` and its contracts | Decision in Technical standards approval |
| SO3 | tech-architecture-standards | ontologies/technical/knowledge-catalog/contracts/standards-exception-advice.md; ontologies/technical/tools/operations/standards-exception-advice.yaml | Replace `mgmt.undecided.exception-to-policy-or-obligation-route` with the two new not-permitted codes |
| SO3 | mgmt-risk-compliance | Enterprise risk register entries; Compliance (control remediation follow-up) | Takes exception risks and certification findings |
| SO3 | bss-data-management-security | Security policy & risk | Takes security-policy exception requests |
| SO4 | tech-experimentation-innovation | `tech:capability/cross-team-migration-method` contract | Triggered by the declaration; needs agreement |
| SO5 | mgmt-risk-compliance | Enterprise risk, corporate continuity planning | Risk appetite to Procurement; continuity check before an exit |
| SO5 | mgmt-team-management | Consensus decision-making (supplier exit) | Exit decided by consensus (applied) |
| SO6 | bss-data-management-security, bss-procurement-advisory, bss-legal | Vendor security assessment, procurement advice, contract support contracts | Checks during assessment as conditions of signature; return to selection; needs agreement (applied by bss-procurement-advisory in vendor-security-requirements-guidance and vendor-selection-guidance) |
| SO8 | pt-finance | Purchasing & outside services | No new reporting duty; needs agreement |
| SO8 | mgmt-finance-investor-relations | Revenue collection & billing operations; Payables | Billing provider matters pass to Procurement; payment records to the spend overview |
| SO9 | mgmt-finance-investor-relations | procurement-to-payables-purchases-for-payment contract; Payables | Requester's confirmation of receipt before payment; invoice matching stays there |
| SO9 | mgmt-team-management, mgmt-strategy-governance | Team budget & profit-share allocation; Board reporting | Recorded capital decisions reach Procurement (applied: mgmt-team-management, in corporate capital spending planning; the capability id for the SO9 graph row is `mgmt:capability/corporate-capital-spending-planning`) |
| SO10 | tech-experimentation-innovation, bss-service-management | Technical Team service offering; Service catalog | Technical Team drafts service levels and is a party; catalog lists its services; needs agreement |
| SO11 | bss-service-management, Technical Team | Team process improvement contracts | Adopt or decline improvements by consensus |
| SO12 | mgmt-human-resources, mgmt-finance-investor-relations | HR/payroll and finance system configuration | Owning function accepts requirements, confirms access, keeps or disposes of its records (mgmt-human-resources: applied, HR/payroll system) |
| SO13 | bss-data-management-security | `bss:capability/access-provisioning` | Approval only for payroll, finance or billing access |
| SO14 | bss-data-management-security | `bss:capability/legal-hold-handling`; access provisioning | Clearance to Workplace technology & support; revocation at once |
| SO14 | mgmt-human-resources | Offboarding | Leaver signal (applied) |
| SO15 | mgmt-finance-investor-relations, bss-coaching-advice | Their unattended AI operations | A person confirms irreversible or outward effects; needs agreement |
| SO18 | pt agents (Product Team) | Product Team confirmations | Routine confirmations of a fact stand on the role holder alone |
| SO19 | pt-customer-experience | Customer onboarding & education | Help content written once and published to both channels (no Shared Operations file) |
| SO20 | pt-product-ontology, tech-knowledge-engineering | `pt:journey/catalog-error-correction` | Rule correctness review method, then ontology rule correction method (applied: tech-knowledge-engineering) (not applied: pt-product-ontology; journey stages are in graph.yaml, and the row conflicts with Product Ontology 12, which makes the rule correction method optional coaching) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| SO1 | Who records a consensus decision in Standards is a role question (parked) |
| SO1 | Option A says working standards from law are proposed by the Technical Team; the regulatory translation entry leaves the drafting route to the steward |
| SO1 | Option A says Established guideline rules bind only after one Standards decision; no guideline file was changed (outside Shared Operations' catalog) |
| SO3 | No register of exceptions exists; whether a granted exception has conditions or an end date is open |
| SO4 | What follows a missed date for a change forced by a vendor exit is not decided |
| SO7 | "Build-or-buy is a recommendation" and the earlier decision that the Technical Team selects a vendor every product depends on are not reconciled; whether licence records merge is open |
| SO9 | The amount separating routine from larger spending is parked (#659) |
| SO10 | Which Technical Team subdomain is the party, and the cross-domain contract for the Technical Team's "Service agreements" row, are not written |
| SO11 | What makes a shortfall "lasting" is not defined |
| SO12 | Where the security and data check is made, and whether the planner's approval stays beside the owning function's acceptance, are not recorded; "unconfirmed access lapses" (option A) has no capability in Shared Operations to carry it |
| SO13 | The standard bundle's content is not recorded. Company software administration keeps approval blocks until the graph mode changes |
| SO15 | The AI-autonomous mode's rule allows only review after effect, so workplace user support cannot express the before-effect confirmation until a secondary mode is added |
| All | Two new operations in joiner-and-leaver-setup and removed operations in the AI agent and backup approvals need permissions.yaml and access-capabilities.yaml regenerated; new codes are written in plain text until errors.md defines them, so validate_tools.py will report the new permissions as missing until then |
