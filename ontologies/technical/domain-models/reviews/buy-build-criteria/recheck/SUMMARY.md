---
id: tech:review/buy-build-criteria/recheck-summary
status: draft
owner: tech:domain/architecture-standards
sources:
  - ontologies/technical/domain-models/reviews/buy-build-criteria/DRAFT.md
  - ontologies/technical/domain-models/reviews/buy-build-criteria/recheck/BRIEF.md
---

# Buy-or-build re-review: summary (14 December 2026)

The Board asked for every existing buy-or-build proposal to be reviewed again against the new criteria (Technical domain map, "How do the buy-or-build criteria apply?", answer 3). Each of the 29 domain agents reviewed its own tool designs from a worklist (`worklist-<domain>.md`) under one brief (`BRIEF.md`). Its notes are in `notes-<domain>.md`. Every result is a **recommendation**, not a decision (answer 1). For Product Teams it is guidance only (answer 4).

Each agent changed only `realization` and `realization_note` in its own `tools/operations/*.yaml` files. Every changed note starts "Reviewed against the buy-or-build criteria (14 December 2026)".

## Before and after

| Realization | Before | After |
|---|---:|---:|
| `open_source` (new: an open-source platform Durion runs and extends) | – | 416 |
| `build` | 184 | 142 |
| `manual` | 54 | 60 |
| `provider_handover` | 33 | 34 |
| `buy` (now: a full-featured hosted product) | 405 | 18 |
| `buy_and_extend` (new: a thin, cheap product extended in Durion's systems) | – | 14 |
| `not_decided` | 19 | 11 |
| **Total** | 695 | 695 |

**The 18 remaining buys** all fall in the specialist-service class the criteria allow. They are:
- 5 identity and access designs (Data Management & Security);
- 9 billing and card designs (Finance & Investor Relations, company cards among them);
- 3 billing designs (Go-to-Market);
- 1 in Shared Operations (`joiner-and-leaver-setup`, which uses the identity product).

## Eleven hand-overs held as not decided

The agents proposed `provider_handover` for 11 designs because the work needs legal or expert judgement (criterion: hire experts where law shifts). The tool check requires a hand-over design to have an operation that hands the work over and one that records what comes back. These designs have neither, and 10 of them are `provider: in-house` in the graph. Writing the operations, or changing a graph provider, would go beyond this review. So each is set to `not_decided`, and its note keeps the proposal ("proposed provider_handover, held as not_decided until …").

- Business Support: `marketing-compliance-guidance`
- Management: `employment-agreements`, `employment-eligibility-verification`, `payroll-processing`, `payroll-tax-withholding`, `regulatory-requirements-translation`, `tax-assessment-handling`, `well-being-programmes` (the graph already says third-party here)
- Product Team: `customer-breach-notice-delivery`, `product-trade-classification`, `research-privacy-safeguards`

A further design, `collective-separation-measures` (Management), is `provider_handover` with its operations in place but is still `provider: in-house` in the graph.

**Follow-up (The Board, 14 December 2026: leave them held):** the owning domain agents, with `bss-legal` (which instructs outside experts), write the hand-over and return operations and their contract terms. Then the graph's `provider` is changed by decision. Until then the 12 stand as above.

## Cross-team points

The notes repeat these points. Each needs the agents named to agree; none is decided here.

1. **Choose each shared platform once.** Most `open_source` choices rest on a few shared platforms: publishing and documentation, a request desk, a case and workflow platform, a work-planning platform, a records platform, a team budget application, a finance (accounting) platform, a procurement platform, a customer platform, and an applicant platform. Component sourcing (`tech-architecture-standards`) should choose each once per application, with the domains that use it, not once per capability.
2. **One service request desk for Business Support** (`bss-service-management`), shared by Coaching, Legal, Procurement Advisory, Financial Advisory, Data Management & Security and the Technical Team's service offering.
3. **One risk register** (`mgmt-risk-compliance`), used by team risk reporting in every team and by the Technical Team's standards exceptions.
4. **The identity product** belongs to Identity & access management (`bss-data-management-security`). It also serves Management's workplace access and devices. Where granting a new employee's access sits is still an open conflict.
5. **Outside experts go through `bss-legal`.** Who pays for outside counsel that Business Support uses for Product Teams, and for the corporation, is still open with `mgmt-shared-operations`.
6. **The payroll provider and the billing service** are vendors every product depends on. Procurement keeps them in the subscription register (answer 2). The Technical Team's choice binds on technical fit (conflict 22).
7. **Company cards** stay `buy` by analogy with billing (the card issuer carries the card-data burden). The criteria name only billing and identity, so Component sourcing should confirm.
8. **Graph mode and provider mismatch:** `bss:capability/open-source-licence-advice` is AI-autonomous but its provider is third-party. Not changed.
9. **TMLU record keeping** should be one choice across the teams (`bss-coaching-advice`, `bss-team-management`, `tech-team-management`, `mgmt-team-management`).

## Question for The Board (answered)

From `bss-data-management-security`: should security monitoring and vulnerability tracking join the specialist-service class, as identity and access did? The agent recommends **no for now**: the class is meant to be narrow, and open-source tools here are mature. Revisit if Durion's team cannot keep detection current. **The Board, 14 December 2026: no** (Technical domain map, Decisions from review).

No other domain raised a question for The Board.
