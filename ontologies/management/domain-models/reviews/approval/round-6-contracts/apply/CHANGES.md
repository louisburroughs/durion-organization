# Round 6: changes to the findings, from consent rounds 1 to 3, Governance and The Board

Each item changes or settles a findings row in your worklist. Where an item and a row disagree, the item wins. Row references are `findings file:line`.

## The Board (16 December 2026)

- **B1.** All 949 contracts are accepted, covering decided terms only; proposed terms are marked and stay proposals.
- **B2. Stewards of contracts between domains:** the providing side's. Where the Owner section names the side that is not the context-map "from" side, that named side is the providing side. The four team risk report contracts (`mgmt:catalog/contract/enterprise-risk-to-*-team-risk-report`): `mgmt:role/enterprise-risk-officer` (P-32, L3); each report's content and its approval stay with the team that sends it. The three emergency access contracts (`mgmt:catalog/contract/workplace-technology-support-to-*-emergency-access`): `mgmt:role/workplace-technology-administrator` (C-17). `tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`: `tech:role/semantic-registry-curator` (tech-056). `tech:catalog/contract/mentoring-skill-growth-to-technology-research-experiments-learning-through-experiments`: `tech:role/mentor`.
- **B3.** `pt:catalog/contract/outside-service-contracting`, Related capabilities, the row "outside-service-contracting precedes purchase-requirements-definition": mark it "Open: its basis (contract-request-to-signature stage 4) is gone; whether the edge stays is a graph change for the steward." The graph edge stays. The row "precedes product-purchasing" stays as written.
- **B4.** A team carries its own budget line with its request to Procurement Advisory; Financial Advisory passes nothing on (Financial Advisory 7). Settles bss-procurement-advisory row 162; Financial Advisory rewords its contract's "May" cell to say so.

## Named points settled in consent

- **(b) Bonus pay, K-15.** P-58 governs: a leaver is paid pro rata. Payroll's check reads "a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15)". Apply it in `mgmt:catalog/contract/bonus-payout` guarantees 6 and 7 and its "not a member" error row (mgmt-human-resources-a:59, -c:185), in `pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations` (Required row 1, the Payroll & benefits "May" row; pt-finance-a:9, :100), and in the Business Support and Technical allocation contracts to Payroll & benefits (the Technical one cites P-08 for a leaver's part). The bonus-payout specification and the bonus-structure-design entry and contract follow (Human Resources' own files).
- **(c) Privacy legal requirements.** `bss:catalog/contract/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements` is corrected and narrowed, not retired: an explanation of a legal requirement, given on request (Legal 14, Legal 6). Remove the two Exposed rows and the permission to "hand over"; the Exposed rows become "explanation of a legal requirement, on request"; the error code points to "read the register; where no obligation covers the matter, ask on request"; remove the "old position" banner. Use bss-data-management-security-b:259 to 262 and bss-legal-b:119 and 120 as the wording; bss-legal-b:67 and 111 to 113 follow this fix. Context-map rows are drawn separately (not by you).
- **(d) Pricing-advice cap.** Wherever a contract says The Board sets the upper dollar cap, or "values decided by The Board" means the cap (`bss:catalog/contract/pricing-advice` line 41, the two pricing-advice contracts between domains, delegated-limits-publication): "an upper dollar cap set by rule (P-03), its figure fixed at the first operating budget and reviewed by the Management Team with each yearly budget (K-18)". The reserve in profit participation is a separate point: see R2-4.

## Objections settled in round 2 (the objector's fix replaces the row)

- **R2-1.** mgmt-strategy-governance-d:140: open question 4 -> "both teams' rows now name templates". :141: "The row is in both teams' context maps; it has no cross-domain contract yet."
- **R2-2.** mgmt-strategy-governance-d:167 (`tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement`, Permitted interactions): "draft or sign the research agreement (drafted in Contract support, Business Support Team; with no purchase it is signed by the Management Team, C-02 A; where Durion pays, by the purchase rule, `bss:catalog/contract/signature-routing`, guarantee 15)".
- **R2-3.** bss-legal-a:81 (`contract-support-to-governance-contracts-above-delegated-limits`, open question 3): keep the "Closed by bss-017 (9 December 2026)" prefix, then "…to Governance for a customer contract with any term outside the published standard terms, whatever its value (C-01 A, K-17)".
- **R2-4.** bss-financial-advisory:166 (`profit-participation-calculation`, Error behaviour row 3, open question 4): "for The Board to set the reserve percentage" and "set by The Board each year" -> "the board of directors" (accepted profit-participation policy, point 8); the `undecided` code stays.
- **R2-5.** mgmt-finance-investor-relations-c:28 (`revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data`, Owner): name `pt:capability/analytics-data-preparation` and `pt:capability/commercial-results-reporting` (pt3-048); the term stays proposed.
- **R2-6.** tech-ai-agent-engineering-a:133 (Shared meaning "Customer off-boarding"): kind 3, not proposed; the term is in the Product Team glossary.
- **R2-7.** pt-go-to-market-b:168 (`subscription-order-handling`, guarantee 12): "when the customer's move to the new terms is handled in Customer success & accounts".
- **R2-8.** mgmt-team-management-a:27 (`commitment-matching`, Inputs, leave): the long-absence notice is decided (Human Resources 16, mgmt-079; Management context-map line 119); only other leave is proposed.
- **R2-9.** mgmt-shared-operations-a:142 (`joiner-and-leaver-setup`, Inputs, "Access nobody else holds", From): "Member departure handover (`mgmt:capability/member-departure-handover`, Responsibilities & TMLUs)", citing Management context-map line 139 (Team Management 5); delete "Open: no context-map row carries it".
- **R2-10.** tech-delivery-practices-tooling-a:103 and :104: the route is decided (Delivery Practices & Tooling 4, tech-033); keep the Product Ontology 19 citation on :103; only "whether the 'MCP generators' row also carries it" is proposed.
- **R2-11.** pt-product-evolution-b:156: keep `requires` from Proposed ontology drafting to Strategic domain modeling; the `parallel_with` row is removed (Product Evolution 2). The graph edge is removed separately (not by you).
- **R3.** The rows carrying the applicant record to Talent acquisition stand as written, "sent by the team" included (bss-067); no change from bss-people-enablement row 18 or pt-management-b:144.

## Other consent changes

- bss-team-management-a:20 (`bss:catalog/contract/consensus-decision-making`, Error behaviour row 9, `bss.undecided.own-personal-stake-in-decision`): kind 2. "The member declares the stake and stands aside, and the others decide by consensus. A stake every decider shares does not stop the decision" (code-of-conduct and conflict-of-interest policy, items 4 and 5); the case of a candidate for membership stays proposed. Row 18: drop "Governance's rule is not in a catalog".
- bss-legal-b:67, 111 to 113: from "open" to the (c) fix.
- tech-knowledge-engineering accepts pt-product-ontology-b:160 (the specification-contract-templates row carries templates only, pt3-045).
- tech-architecture-standards: its own kind 1 row on "The terms a risk is to be put in" gives way to mgmt-risk-compliance-b:243 (delete the Required row; Management context-map line 210).
- mgmt-shared-operations withdraws mgmt-shared-operations-a:175 (pt-085); pt-finance-b:114 to 116 apply instead. Row a:176 stands.
- mgmt-team-management withdraws its alternative steward (mgmt-team-management-a:148).
- bss-financial-advisory:85: its source is open register 4, BOARD-ANSWERS P-03 (not open register 3 P-31); text as in (d).
- mgmt-strategy-governance-b:87 and bss-coaching-advice-b:89 (`governance-to-tmlu-facilitation-tmlu-procedures`, Error behaviour) are one cell: "Governance's interim TMLU procedures apply until the full ones are published (Strategy & Governance 4). The team may go on without facilitation, which is never a condition of a TMLU (tmlu-commitment-negotiation-support, guarantee 5)."
- pt-management-b:147: "Closed: the existing conflict-coaching row in both maps carries the request" (Product Team Management 11; Coaching & Advice 4).
- mgmt-strategy-governance-d:137: cite R-12 and round 4b.
- bss-data-management-security-b:271 and similar: where a row asks the cartographer to draw a row that already exists, quote the existing row instead (Technical context-map line 261 for the MCP generator fault).
- bss-marketing-analytics-enablement:156: add "in Marketing material compliance check" after "checks its own material".
- pt-go-to-market-b:187 merges with bss-marketing-analytics-enablement:157; pt-management-b:148 with bss-people-enablement:88.
- tech-team-management-b:152 stands with mgmt-risk-compliance-b:12 (the Consensus facilitator is accountable for the referral; any member who holds the incident role may refer).
- tech-talent-development: tech-experimentation-innovation-a:143 ("Learning experiment") is in the Technical glossary (line 188); mgmt-human-resources-c:41: the sender is Onboarding & capability assessment (Technical context-map line 320).
