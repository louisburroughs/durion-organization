# Round 6 apply notes: pt-product-development-b

## Progress

done: pt:catalog/contract/post-incident-review, 12 marked proposed, 3 changes
done: pt:catalog/contract/product-design-system-upkeep, 8 marked proposed, 6 changes
done: pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions, 1 marked proposed, 1 changes
done: pt:catalog/contract/product-trade-classification, 17 marked proposed, 7 changes
done: pt:catalog/contract/production-ai-agent-oversight, 13 marked proposed, 13 changes
done: pt:catalog/contract/production-infrastructure-operation, 13 marked proposed, 4 changes
done: pt:catalog/contract/recovery-exercising, 5 marked proposed, 4 changes
done: pt:catalog/contract/release-deployment, 8 marked proposed, 2 changes
done: pt:catalog/contract/release-planning-and-rollback, 15 marked proposed, 5 changes
done: pt:catalog/contract/reliability-monitoring, 18 marked proposed, 8 changes
done: pt:catalog/contract/sandbox-environment-provisioning, 17 marked proposed, 7 changes
done: pt:catalog/contract/secure-coding, 8 marked proposed, 7 changes
done: pt:catalog/contract/shipped-component-inventory, 5 marked proposed, 5 changes
done: pt:catalog/contract/sre-to-enterprise-risk-recovery-results, 1 marked proposed, 2 changes
done: pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss, 3 marked proposed, 6 changes
done: pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents, 3 marked proposed, 2 changes
done: pt:catalog/contract/usability-testing, 10 marked proposed, 2 changes
done: pt:catalog/contract/user-experience-design, 9 marked proposed, 1 changes
done: pt:catalog/contract/vendor-data-recovery, 2 marked proposed, 3 changes

Totals: 19 contracts, 168 terms marked proposed, 88 changes.

## Error codes (errors.md, Product Team and Business Support)

- `pt.undecided.classification-review-by-compliance`: retire. Its row was deleted from `pt:catalog/contract/product-trade-classification` (Compliance records the classification as given, Legal 15; source row pt-product-development-b:51).
- `pt.undecided.classification-handback-not-agreed`: retire. Its row was deleted from `pt:catalog/contract/product-trade-classification` (the Management contract `compliance-to-product-engineering-trade-compliance-programme-and-classification` governs the hand-back, Q-032; source row pt-product-development-b:52).
- `bss.undecided.retention-schedule-handover-message`: no longer cited in `pt:catalog/contract/production-ai-agent-oversight` (row "SRE \| Retention periods for AI agent logs ..." exists, The Board, 14 December 2026; source row pt-product-development-b:67). Whether it retires is for `bss-data-management-security` and `bss-legal` (other contracts may still cite it).
- `pt.undecided.vulnerability-notice-handover-not-agreed`: no longer cited in `pt:catalog/contract/secure-coding` (row "Product engineering \| Single vulnerability notice", Data Management & Security 6; source row pt-product-development-b:151). Retire if no other contract cites it.
- `pt.undecided.data-loss-report-content`: its meaning narrows; "when it is sent" is settled (Risk & Compliance 4). Reword the errors.md entry to "what a report contains, or whether it may identify a customer" (source rows pt-product-development-b:157, mgmt-risk-compliance-b:241).

## Glossary

- Technical glossary term is "Recommendation and adoption register"; the Shared meaning row in `pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` now uses it (source row tech-architecture-standards-b:228). No glossary change needed.

## Points left for the steward (no edit made)

- `pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss`, front matter `context_map_link.carries` still reads "Report of actions taken after customer data is lost or corrupted without a security breach"; both context maps now say "First and final report(s) ..." (Management context map line 316; Product Team context map line 258). Not changed: no row named the field.
- `pt:catalog/contract/production-ai-agent-oversight`, precondition 1: only its restriction part is proposed (pt-product-development-b:62). Marked `*Proposed:*` after the number with the clause "(the restriction part is proposed; a restoration is decided)", taken from the findings row; the Rules enforced bullet says the same.
- `pt:catalog/contract/production-ai-agent-oversight`, open question 4: replaced whole by the settled sentence (row pt-product-development-b:68 allowed the rest to be deleted); the legal-hold-notice text it held went with it.
