# Follow-up: context-map rows (cartographer)

## Done

1. Privacy (CHANGES (c); bss-legal-b:111 to 113; bss-data-management-security-b:259 to 262; Legal 14, Legal 6):
   - `ontologies/business-support/domain-models/context-map.md`, Management Team table: "Privacy & data protection | privacy obligations | Two-way" became "Privacy & data protection | The published obligations register (privacy obligations), read directly from Compliance (Legal 14) | Into Business Support". The old row was replaced, not kept beside it, because it covered the same pair both ways.
   - `ontologies/management/domain-models/context-map.md`, Business Support Team table: "Compliance | Privacy obligations | Two-way" became "Compliance | The published obligations register (privacy obligations), read directly for Privacy & data protection (Legal 14) | Out to the team" (the direction this table uses for the same kind of row).
   - Business Support map, subdomain table: "Regulatory & compliance advisory | Privacy & data protection" now reads "explanation of privacy law on request".
2. BSS Governance row two-way (bss-coaching-advice-a, mgmt-strategy-governance-d:138): nothing to change. The row "Consensus facilitation & escalation support | escalation: steps already taken, also on Governance's request ..." already reads Two-way in the Business Support map.
3. Diagrams regenerated; `generate_diagrams.py --check` exits 0. Four generated diagrams changed; no hand-kept diagram changed.

## Left open

- Compliant-path routing (pt-product-evolution-b:198; bss-legal-b): whether the plan reaches Regulatory & compliance advisory directly or through Service catalog & service levels is a choice for bss-legal and bss-service-management. No row changed.
- The contract's `context_map_link.carries: legal requirements` (privacy) still needs rewording; it follows the row and is outside the context-map tables.
- Every other note under "Context-map rows" needs a choice (subdomain, content or direction) and was not drawn.
- The script still lists three rows it cannot draw (placeholder subdomains "The subdomain that refers" and "...that asked"), unchanged.
