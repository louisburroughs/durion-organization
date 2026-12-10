---
id: mgmt:domain-model/review/open-register-2/left-open-2
status: draft
owner: Management Team (knowledge steward)
---

# Second apply: what it leaves open

10 December 2026. This lists what the second carry-through ([`APPLY-2.md`](APPLY-2.md), notes in [`apply-2/`](apply-2/)) left open after The Board's choices C-01 to C-32 and the points D-01 to D-13 ([`BOARD-ANSWERS.md`](BOARD-ANSWERS.md)). **Nothing here is answered.** Each line is a question, a Proposal not yet confirmed, or work not done, with the file it comes from. Policy content, role questions and evidence still sit in Management domain map open question 13 and are not repeated here. Every domain agent's notes file in `apply-2/` has its own "Open points" section; the lines below are the ones the stewards and the main session could not settle.

## Left open by The Board

- `bss.undecided.service-level-without-service-agreement` (Q-111) stays open for `bss-service-management` to reword (D-12).
- `pt-go-to-market`'s role-and-rename Proposal for stage 6 of `pt:journey/price-and-plan-change` stays open (C-30).
- `bss-procurement-advisory`'s optional edge was not drawn (C-31).

## Roles not named (Management open question 13)

- `mgmt:capability/team-risk-reporting` and `mgmt:capability/above-limit-purchase-decision` have no accountable role (`owned_by`).
- The Governance role that decides an above-limit purchase or an above-limit price is a gap at stage 4 of `pt:journey/product-purchase-to-payment` and of `pt:journey/price-and-plan-change` (D-07, D-13). `pt-finance` named the CEO and the corporate secretary as candidates; `mgmt-strategy-governance` has not agreed them.

## Proposals and gaps with no decision behind them

Journey stages (each changes a journey's stages, so it needs the owner's Proposal and The Board):

- Technical: the stage 3 gap of `tech:journey/innovation-generalization-and-validation`; the stage 2 and 3 gaps of `tech:journey/research-partnership` (Q-084); the stage 8 gap of `tech:journey/ontology-method-development`; whether `tech:role/standards-proposer` leaves stage 3 of `tech:journey/mcp-generator-release`; the stage 1 gaps naming `standards-proposal-drafting` as intake. Source: `apply-2/steward-technical.md`.
- Business Support: the stage gaps of `bss:journey/pricing-advice` (5), `bss:journey/profit-participation-query` (3) and `bss:journey/consensus-facilitation` (3); no stage for a credit or refund above the limit in `bss:journey/credit-refund-financial-effect`. Source: `apply-2/steward-business-support.md`.
- Product Team: the optional Q-089 role wording on `operating-budget-planning`; the Q-140 roadmap-steward stage wording. Source: `apply-2/steward-product-team.md`.
- Management: whether `mgmt:capability/aggregate-people-risk-reporting` stays at stage 5 of `mgmt:journey/mgmt-key-person-dependency` (for `mgmt-human-resources`; D-04).

Edges and operations:

- Typed edges no decision names: `board-reporting` to `escalated-deadlock-resolution`; `precedes` edges to `conditions-of-employment-publication` (only `relates_to` drawn); the Q-026 edge; `team-purchase-payment` to `above-limit-purchase-decision`; the journey-stage links implied by C-18, C-19 and C-20 (`apply-2/steward-management.md`). `monitoring-tooling-provision` to Security operations; `member-transfer-handover` to `pt:capability/member-exchange`; `transfer-candidate-availability` to `mgmt:capability/product-team-rebuilding`; `mcp-tool-catalog-generation` to a Standards capability (`apply-2/steward-technical.md`). Two edges from the Business Support guidance capability; optional `relates_to` edges from `team-usage-reporting` (`apply-2/steward-business-support.md`).
- The two new Management operations (D-05: `notify-team-of-case-start`, `record-device-not-returned-decision`) have no event, because no cross-domain contract carries them, and the context-map rows for the device-not-returned decision are not drawn (`apply-2/board-points.md`).
- No operation sends the above-limit credit request (`apply-2/pt-customer-experience.md`); Business Support pricing advice needs an event and a contract (`apply-2/pt-product-evolution.md`); the vendor check result has no event id (`apply-2/pt-finance.md`).
- `mgmt-team-management`'s Q-050 Proposal that `record-tmlu-agreed` reads which version of the TMLU procedures was in force (`apply-2/mgmt-team-management.md`).

Context-map rows not drawn (no source gives the row or its words): see "Not drawn" in `apply-2/context-maps.md` (C-15 decision back on Product Team line 264, C-16 "what gives way back", the C-17 break-glass request, the Q-123 request into Technical standards, the C-26 vendor-exit row, the Q-047 served-papers row). `tech-delivery-practices-tooling`'s C-16 receiver subdomain and the sender on Technical line 290 conflict (`apply-2/tech-delivery-practices-tooling.md`).

## Error codes

- Still cited, so not retired: `mgmt.undecided.persistent-deadlock-criteria` (`common-consensus-decision-making.md`), `mgmt.undecided.risk-report-link-not-agreed` (Business Support `team-risk-reporting` contract); `vendor-issue-to-claim-handover`, `emergency-access-request-and-authorisation` and `continuity-input-link-not-agreed` narrowed instead; `credit-or-refund-above-pricing-limit` untouched (`apply-2/steward-management.md`). Five Business Support vendor-check codes (`apply-2/steward-business-support.md`, `apply-2/bss-procurement-advisory.md`). `tech.undecided.approved-backup-requirements-route-to-practice`, `catalog-refresh-stale-input-handling-not-defined`, `migration-method-route-not-agreed` and `member-does-not-agree-to-hand-over` (`apply-2/steward-technical.md`).
- The Product Team code for "above the limit, awaiting Governance" (Q-024) is not named anywhere (`apply-2/steward-product-team.md`).
- The "what the caller does next" and retry cells of the seven new Team risk reporting codes were written from each code's meaning; `mgmt-team-management` should check them.
- Q-004: precondition 2 of `standards-publication-and-guidance` (when a standards proposal may be shown) is still open.

## Work not done

- Competency questions that cite a retired code are flagged for retest, not retested (all four teams).
- Older review notes and survey-knock-on files still name retired codes; they are records and were not rewritten.
- The domain-coupling diagrams were not updated.
- `validate_tools.py` warnings rose to 377 (generated descriptions still TODO and events no tool design consumes).
