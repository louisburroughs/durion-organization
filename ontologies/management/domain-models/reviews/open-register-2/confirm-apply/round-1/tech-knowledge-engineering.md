---
id: mgmt:review/open-register-2-confirm-round-1-tech-knowledge-engineering
status: draft
owner: tech-knowledge-engineering
---

# Round 1: `tech-knowledge-engineering`

Brief: [`../ROUND-1.md`](../ROUND-1.md). Register: [`../QUESTIONS.md`](../QUESTIONS.md). The only T item naming this agent is Q-004. Of Q-014, Q-047, Q-126 and Q-130, only Q-126 covers codes in this domain (the four doubtful codes listed in [`../tech-knowledge-engineering.md`](../tech-knowledge-engineering.md), "Doubtful codes owned by this agent"). Decisions checked: `ontologies/technical/domain-models/decisions-steward-survey.md` (Knowledge Engineering 1 to 12), `ontologies/product-team/domain-models/decisions-steward-survey.md` (Product Ontology 17, 18), `ontologies/management/domain-models/decisions-steward-survey.md` (Shared Operations 2), `../../CONFIRMATIONS.md` (points 15, 17) and `../../../open-register/FINAL-SET.md`.

## Q-004 [T, Tech]: `tech.undecided.standards-consultation-before-submission`

**Answer:** (a) and (b), as `tech-architecture-standards` recommends, with nothing more in this domain.

- In `product-ontology-guideline-drafting` (this domain's only citation), the code stays removed with no replacement. The hearing of Product Teams' ontology stewards sits in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`, tech2-034). The basis is Product Ontology 18 and Shared Operations 2: stewards are heard through the Technical Team's proposal, with no separate Standards consultation. `hand-over-guideline-change` hands the approved change over before that hearing, so a code there would wait on something that only happens later. The row does not return.
- In `ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal` and `standards-publication-and-guidance`, the choice is `tech-architecture-standards`'. From this domain's side, (a) and (b) are consistent with the reading above. Option (c) would duplicate the hearing condition in capabilities that do not hold the hearing.
- Once the three stop citing the code, the steward retires it under the mgmt-099 rule (no replacement in those three), and the competency question near line 2601 of `ontologies/technical/domain-models/competency-questions.md` is flagged for retest.

**What would change my mind:** a Board reading of CONFIRMATIONS point 15 that requires a code in every capability that cited the retired one, or a decision that moves the hearing out of `standards-proposal-drafting`.

## Q-014 [T, Mgmt]: `mgmt.undecided.personal-stake-in-decision`

**Stand aside.** This is not a code of this domain.

## Q-047 [T, Mgmt]: Management codes kept open

**Stand aside.** None of the codes is in this domain.

## Q-126 [T, Tech]: Technical codes kept open (this domain's four doubtful codes only)

None of the four named codes (`tracked-status-found-wrong-at-review`, `trial-licence-terms-not-defined`, `agent-tooling-notice-without-corrected-version`, `agent-activity-route-to-security-monitoring`) is this domain's, so for them I **stand aside**. This domain's doubtful codes are answered one by one below.

### `tech.undecided.ontology-method-change-notice-not-defined`

**Answer (Proposal):** retire the code with no replacement. A Product Team learns of a revised or retired method from the method events this domain already emits on the existing "Ontology methods and coaching" row:

- `tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`
- `tech:event/knowledge-graph-and-catalog-method/method-version-approved`
- `tech:event/reverse-engineer-existing-product/method-version-approved`

This mirrors Knowledge Engineering 11 (a "method revised" message on an existing row, with no new capability). A retirement is a method version that withdraws the method. Under Knowledge Engineering 1, methods are offered for adoption, so the notice binds no team.

Where it is cited, the error rows go in:

- `domain-modeling-and-context-mapping-method` (entry, contract, tool design)
- `ontology-rule-correction-method` (entry, contract, tool design)
- the cross-domain contract `ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`, whose Exposed row names the events

What it builds on: Knowledge Engineering 1 and 11, and point 23's consumer list for `pt-product-ontology` in `../tech-knowledge-engineering.md`. To adopt it, `pt-product-ontology` must agree to consume these events on the Product Team side (that agent chooses the operations). Needs agreement from `pt-product-ontology`.

### `tech.undecided.pilot-participation-shortfall-or-withdrawal`

**Already settled:**

- The outcome is decided by tech2-049.
- The id, with its reworded meaning, is kept as a draft name by CONFIRMATIONS point 17 ("kept as draft names").
- Ids are stable (CLAUDE.md, knowledge-graph ids), so the id is not moved out of the `undecided` class.

The code stays as it is and is no longer counted as doubtful.

### `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed`

**Answer (Proposal):** Product Ontology 17's terms are read as covering a running product's decision records and business-rule documents too. Under those terms:

- drafts are made only at the team's request
- drafts are labelled proposals that the team reviews
- documents become evidence
- conflicts with the code are listed as gaps for the steward

On this agent's side (Product Ontology 17 asks for agreement from `tech-knowledge-engineering`), I agree to those terms for all four source kinds. The code would then retire with no replacement in `reverse-engineer-existing-product`.

What it builds on: Product Ontology 17 and Knowledge Engineering 1. To adopt it, `pt-product-ontology` must agree that the decision covers the two further source kinds. Needs agreement from `pt-product-ontology`. If they do not agree, the code stays.

What would change my mind: `pt-product-ontology` holding that decision records carry content a team does not want drafted from outside, such as personal data or restricted decisions. In that case the code stays for those two source kinds only.

### `tech.undecided.guideline-retirement-drafting-not-defined`

**Answer (Proposal):** a guideline's retirement is drafted where a guideline change is drafted. That is `tech:capability/product-ontology-guideline-drafting` in Ontology engineering methods, as a change whose content is withdrawal. It follows the same route as any other change:

1. Hand-over to `standards-proposal-drafting`.
2. Hearing of stewards there (`tech.not-ready.binding-teams-not-heard`).
3. Decision by Standards.

The code would retire with no replacement.

What it builds on: Product Ontology 18, Shared Operations 2 and tech2-034. To adopt it, `tech-architecture-standards` must agree, because retirement could instead be drafted in Technical standards. Needs agreement from `tech-architecture-standards`.

What would change my mind: `tech-architecture-standards` showing that retirement of standards in general is already drafted in Technical standards and that guidelines should follow it.

## Q-130 [T, PT]: Product Team doubtful codes

**Stand aside.** These are not codes of this domain. The Proposals above on method change notice and reverse engineering ask `pt-product-ontology` to agree. They do not answer for its codes.
