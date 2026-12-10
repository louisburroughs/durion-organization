---
id: mgmt:review/open-register-2-confirm-round-1-bss-procurement-advisory
status: draft
owner: bss-procurement-advisory
---

# Round 1: bss-procurement-advisory

Procurement Advisory (Sourcing & purchasing advice, Vendor management advice) answers the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name it, following [`../ROUND-1.md`](../ROUND-1.md). Read first: `ontologies/business-support/domain-models/decisions-steward-survey.md` (Legal 2, Legal 3, Legal 17, Service Management 1, Procurement Advisory 1 to 8, open points 2 and 4, bss-022, bss-040, bss-041, bss-086), `../../CONFIRMATIONS.md`, `../../FINAL-SET.md`, this agent's confirm-apply note [`../bss-procurement-advisory.md`](../bss-procurement-advisory.md) and the steward's [`../stage3-business-support.md`](../stage3-business-support.md). No file other than this one was edited.

Items naming this agent: Q-052 (in part), Q-067, Q-100, Q-105. Q-014, Q-047, Q-126 and Q-130 hold no `bss.` code of this domain.

## Q-100: the vendor check after `vendor-check-holder` was settled

**Answer: option (a).** It needs agreement from `bss-data-management-security`.

Remove the check operations from `bss:capability/vendor-security-requirements-guidance`. The capability keeps explaining the published vendor security requirements and the vendor security checklist, and it helps a team work out which evidence to gather. It produces no check result and approves none. The result is produced and signed off in Security policy & risk by `bss:capability/vendor-security-requirements` (Legal 3; bss-041), and it reaches the team from there.

**Why (a) and not (b):**

- Legal 3 gives the sign-off of the result to Security policy & risk.
- `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` already has `propose-vendor-assessment-result` and `approve-vendor-assessment-result`, which take the vendor's evidence and pass the approved result "to the team that asked".
- Option (b) would either approve one result twice or put Vendor management advice in the path of a sign-off as a relay that adds nothing. Both are a gate, which Business Support should not be.
- bss-022 already describes this capability's part on the "Vendor management advice" row as "the security part" of the supplier-risk guidance and checklist. That is guidance, not a check.

**What changes under (a)** (exact, for the apply):

- **Tool design** (`tools/operations/vendor-security-requirements-guidance.yaml`):
  - Remove the operations `propose-vendor-check-result`, `approve-vendor-check-result`, `decline-vendor-check-result` and `read-vendor-check-result`, and their permissions.
  - Remove the emitted event `bss:event/vendor-security-requirements-guidance/vendor-check-result`.
  - Keep `read-applicable-vendor-security-requirements` and its `consumes` of `vendor-security-requirements-published`.
  - Its `when_not_to_use` should say: "for whether a vendor meets the requirements, the team asks for the check in Security policy & risk".
- **Error codes:** these codes are cited only by the removed operations: `bss.not-ready.vendor-evidence-not-provided`, `bss.undecided.vendor-evidence-acceptable`, `bss.declined.vendor-check-result-not-accepted`, `bss.not-ready.vendor-check-result-not-approved`, `bss.not-found.no-vendor-check-result` and `bss.declined.vendor-check-is-not-a-purchase-decision`.
  - This domain no longer uses them.
  - Each one is retired, unless `bss-data-management-security` takes it over for its assessment operations. That is its choice.
- **Contract** (`knowledge-catalog/contracts/vendor-security-requirements-guidance.md`):
  - Guarantees about a result prepared or approved here (3, 4, 5, 8 and 9 as the tool design numbers them) are removed or reworded as pointers to the sign-off in Security policy & risk.
  - Guarantee 10 (a "not met" is the owning team's risk; Legal 3) stays as a pointer.
  - Open question 1 is closed.
- **Specification:** the second scenario (approver the Vendor security liaison) is replaced by "A team that asks whether a vendor meets the requirements is pointed to the vendor check in Security policy & risk". It states only Legal 3 and bss-041.
- **Capability entry and graph description:** "Explaining the security requirements vendors must meet and the vendor security checklist, and pointing a team to the vendor check in Security policy & risk."

**Proposal** (labelled; it rests on the graph's own `mode_reason`, which justifies the human approval only by "a vendor check that wrongly passes"): the capability's mode would move from ai-led-human-approved (secondary ai-autonomous) to ai-autonomous. To adopt it, the steward confirms the mode change; `bss-data-management-security` has no stake in it.

**What I need from `bss-data-management-security`:**

1. Agreement to (a).
2. Confirmation that `approve-vendor-assessment-result` delivers the signed-off result to the asking team, a Product Team included, and on which context-map row. bss-041 draws rows into Procurement only. If there is no row to a Product Team, one is needed. The cartographer draws it.
3. Whether it takes over any of the six codes above.

**What would change my mind:** I would accept a narrow (b) if `bss-data-management-security` says its assessment result should not go to a Product Team directly and wants a team-facing intake. That (b) would keep only taking in the request and the evidence and explaining the signed-off result, and it would never include an approve or decline operation here.

## Q-067: Business Support edges for the vendor-check move

**Answer** (this follows from Q-100 (a); none is applied until Q-100 is agreed). The rule:

- Every existing `uses` edge to `vendor-security-requirements-guidance` stays, because the capability still explains the requirements and checklist at each of those stages.
- Where a stage carries out the check and has no `uses` edge to `bss:capability/vendor-security-requirements`, one is added.
- Typed edges that order the check move to the capability that now holds it.

**`uses` to add, to `bss:capability/vendor-security-requirements`:**

| Journey | Stage | Status |
| --- | --- | --- |
| `bss:journey/recruiting-partner-engagement` | 3 "Vendor security and privacy check of candidate-data handling" | Answer |
| `bss:journey/recruiting-partner-sourcing-advice` | 3 "Vendor checks on the partner, including candidate-data security" | Answer |
| `bss:journey/vendor-security-check` | 3 "Assessment of gaps and residual risk" | Answer. Stage 2 "Gathering of the vendor's evidence" keeps only the guidance edge: helping the team gather evidence is advice |
| `bss:journey/vendor-renewal-or-exit-advice` | 1 "Gathering of performance, spend and security standing" | Answer |
| `bss:journey/external-programme-adoption` | 2 "Contract with the provider" | Needs agreement from `bss-marketing-analytics-enablement` |
| `pt:journey/product-purchase-to-payment` | 3 | Needs agreement from `pt-finance` (Product Team graph) |
| `tech:journey/technology-scouting-to-experiment` | 3 | Needs agreement from `tech-experimentation-innovation` (Technical graph) |

Already present, no change: `vendor-security-assessment` 2, `vendor-selection-advice` 3, `external-training-programme-adoption` 3, `vendor-security-check` 1.

**Typed edges to redraw** (Business Support graph):

| Today | Redrawn as | Agreement needed |
| --- | --- | --- |
| `vendor-security-requirements-guidance` `precedes` `bss:capability/vendor-selection-guidance` | `bss:capability/vendor-security-requirements` `precedes` `bss:capability/vendor-selection-guidance` (Data Management & Security 12: the check comes before the choice) | Data Management & Security, which owns the source capability |
| `vendor-security-requirements-guidance` `precedes` `pt:capability/team-vendor-management` | `bss:capability/vendor-security-requirements` `precedes` `pt:capability/team-vendor-management` | `bss-data-management-security` and `pt-finance` |
| `vendor-security-requirements-guidance` `parallel_with` `bss:capability/data-protection-impact-checks`, and the reverse edge | `bss:capability/vendor-security-requirements` `parallel_with` `bss:capability/data-protection-impact-checks` (one edge; the existing basis note "no source orders them" is kept) | `bss-data-management-security` |
| `bss:capability/sourcing-options-advice` `precedes` `vendor-security-requirements-guidance` | Kept: stage 2 before the explanation at stage 3 still holds. Add `bss:capability/sourcing-options-advice` `precedes` `bss:capability/vendor-security-requirements` (recruiting-partner-engagement, stage 2 before stage 3) | None beyond this domain |
| `bss:capability/recruiting-partner-search` `precedes` `vendor-security-requirements-guidance` and `bss:capability/external-training-programme-sourcing` `precedes` `vendor-security-requirements-guidance` | Moving their target to `vendor-security-requirements` is for `bss-people-enablement` to say (its source capabilities) | `bss-people-enablement` |

`recruiting-partner-engagement-support` `requires` `vendor-security-requirements` (bss-041) already exists, and nothing changes there.

## Q-105: outside counsel outside a capacity shortfall (`outside-counsel-buying-and-budget`)

**Answer, from my side only.** Wherever outside counsel is bought, Procurement Advisory's part is the same as for any vendor: sourcing options advice and quote comparison on request, and vendor selection guidance. Procurement Advisory buys nothing and confirms no spend. Who buys, from which budget and against which limit is for `bss-legal` (with `bss-team-management` for the Business Support budget) to answer. I give no limit or figure.

**Proposal** (labelled; it rests on Service Management 1, bss-040, open point 5 of the conflicts and the Management/Product Team buying split in `CLAUDE.md`). The buyer follows whose matter the counsel serves:

- **(i) Business Support's own service needs expertise it lacks, outside a shortfall:** it uses the same purchase stage as Service Management 1. That means Business Support's own team budget within its limits, sourcing advice, contract and signature routing, with the spend confirmed in `bss:capability/operating-budget-management` (bss-040). Legal 17's rule still applies: a Business Support role instructs the firm and approves its work.
- **(ii) A Product Team's own matter:** the Product Team buys within its own outside-buying limits, as for any of its vendors, and Procurement Advisory advises on request.
- **(iii) A matter of the corporation:** the engagement goes through the Management Team's Procurement (Corporate purchasing), with a named instructing subdomain. Open point 5 is the precedent for financing counsel.

**What would have to be decided to adopt it:**

- `bss-legal` agrees that (i) to (iii) cover the cases where outside counsel is engaged outside a shortfall.
- `bss-team-management` agrees to (i) on the Business Support budget.
- `pt-finance` and `mgmt-shared-operations` stand aside or agree for (ii) and (iii).

Cases (ii) and (iii) restate existing buying responsibilities and move none between teams. If any agent reads them as a move, that is a question for The Board.

## Q-052: Product Team rows with no exact receiving operation (Procurement Advisory's events)

**Answer, from my side; the choice of receiving operation is `pt-finance`'s.** The receiving capabilities, as named in my contracts and the cross-domain contracts, are those already listed in [`../bss-procurement-advisory.md`](../bss-procurement-advisory.md), "Other domains' files", row `pt-finance`:

| Event | Receiving capability |
| --- | --- |
| `budget-and-limit-guidance` | `pt:capability/operating-budget-planning` |
| `quote-comparison` | `pt:capability/product-purchasing` |
| `sourcing-options` and `purchase-requirements-drafts` | `pt:capability/product-purchasing` or `pt:capability/outside-service-contracting` (`pt-finance` to choose) |
| `vendor-selection-guidance` | `pt:capability/outside-service-contracting` or `pt:capability/team-vendor-management` (`pt-finance` to choose) |
| `vendor-performance-review-guidance` and `renewal-and-exit-advice` | `pt:capability/team-vendor-management` |
| `vendor-dependency-advice` | `pt:capability/team-vendor-exit-planning` |

If Q-100 goes to (a), `bss:event/vendor-security-requirements-guidance/vendor-check-result` is removed and needs no consumer. The Product Team then consumes Security policy & risk's assessment result, and the event and row for it are `bss-data-management-security`'s to name.

I accept either way `pt-finance` chooses: a `consumes` entry on the named tool design, or no event, with the team reading the advice. In the second case the warnings on my events stay as "emitted, not consumed", and `pt-finance` should say so, so that the steward can mark them as intended.

## Q-014, Q-047, Q-126, Q-130

**Stand aside.** None of them covers a code of Procurement Advisory.

## Cross-team conflicts

None new. Q-100 (a) and the Q-067 redraws touch `bss-data-management-security`'s capability and rows. They are marked "needs agreement from `bss-data-management-security`" and are not decided here. Q-100 changes a capability's owner at the check stages of seven journeys (listed under Q-067) and a specification outcome.

## Open questions and knock-on effects

- `bss-data-management-security`: agreement to Q-100 (a); the row that carries its signed-off result to a Product Team; whether it takes over the six check codes.
- `bss-people-enablement`, `bss-marketing-analytics-enablement`, `pt-finance`, `tech-experimentation-innovation`: agreement to the edges in their graphs or from their capabilities (Q-067).
- The role that signs off in Security policy & risk is a role question, parked with Management open question 13; it is not answered here.
- Files a change would touch (not edited here):
  - `ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml`;
  - `knowledge-catalog/contracts/vendor-security-requirements-guidance.md`, `specifications/vendor-security-requirements-guidance.feature`, `capabilities/vendor-security-requirements-guidance.md` and `contracts/errors.md`;
  - the Business Support, Product Team and Technical `graph.yaml`;
  - generated `permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`, catalog indexes and capability or journey maps.
