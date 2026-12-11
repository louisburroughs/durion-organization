---
id: mgmt:domain-model/review/open-register-4/round-1/bss-marketing-analytics-enablement
status: draft
owner: Marketing & Analytics Enablement (Business Support Team)
---

# Fourth open register, round 1: bss-marketing-analytics-enablement

The README names this agent in three rows of the kinds this round covers: two T rows (bss4-052, bss4-053) and one R row (bss4-077). No P row names it. None of the three is listed under "Rows whose kind is in doubt". The E rows (bss4-089, bss4-093), the W rows (bss4-011, bss4-012, bss4-035) and the S row (bss4-004) are not part of this round.

Files read: the team register (`register-business-support.md`), `open-register-3/apply-3/bss-marketing-analytics-enablement.md` (Open points), the contract `ontologies/business-support/knowledge-catalog/contracts/marketing-compliance-guidance.md`, the tool design `ontologies/business-support/tools/operations/marketing-method-library.yaml`, the capability entries and contracts of the two method libraries, the edge definitions in `ontologies/_schemas/README.md`, the Business Support `role-map.md`, and decisions P-02, P-03 and R-04 in the Business Support `decisions-steward-survey.md`.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss4-052 | Answer | **B. Keep both `parallel_with` edges** (`bss:capability/marketing-compliance-guidance` with `bss:capability/legal-constraint-explanation`, and with `bss:capability/privacy-requirements-publication`). Change no edge in the graph. In the contract's "Related capabilities" table, replace the privacy row's "whether it should become `requires` is not decided (open question 1)" with "kept `parallel_with` (fourth open register, bss4-052)". In open question 1, replace "Not decided: whether the two `parallel_with` edges should become `requires`" with "The two edges stay `parallel_with` (bss4-052)". | In the schema, `requires` means the target is always needed first. Here both inputs are needed only sometimes: Legal's explanation "when legal constraints are built in" and only on request, the privacy requirements "when privacy constraints are built in". A method may need neither. The dependency, when it applies, is already enforced by preconditions 2 and 3 and by the errors `bss.not-ready.marketing-constraints-not-explained` and `bss.not-found.no-privacy-requirement-published`. A `requires` edge would claim more than that. | `bss-legal` and `bss-data-management-security` for confirmation only (their capabilities are the targets; none of their files changes) |
| bss4-053 | Answer | **A. Yes, design one.** Add one read-only query operation to each of the five tool designs: `bss:operation/marketing-method-library/read-archived-method`, `bss:operation/analytics-method-library/read-archived-method`, `bss:operation/marketing-template-provision/read-archived-template`, `bss:operation/marketing-training-delivery/read-archived-training-offer` and `bss:operation/analytics-training-delivery/read-archived-training-offer`. Each one: kind `query`; mode deterministic, the same as the capability's own read; the same callers as the capability's existing read operation (for example `read-published-method`); no request and no approval. It returns the archived item, clearly marked "archived: for reference, not for new work", with its retirement date and, where one exists, the item that replaced it. Errors: reuse the existing not-found code of each capability (for example `bss.not-found.no-marketing-method-published`) when the item is not in the archive. No new code is needed. Each operation gets one permission; then run `generate_tools.py`. Pair it with the archive-move operation in bss4-035 (W). | A team may need to explain or reproduce earlier work: a report built to a reporting standard that has since been retired, or a campaign planned with an old method. Serving the archived item read-only keeps the teams' work their own and "enables, not gates". The "archived" mark stops it being taken up as current. How long the archive keeps an item is not decided (see the open point under Cross-team conflicts). | `bss-data-management-security` (Records management & retention), only if the archive falls under its records schedule; `pt-go-to-market` and `mgmt-strategy-governance` for information, as callers |

## P rows

No P row names this agent.

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| None | | | | |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| bss4-077 | Proposal | **A (recommended). The steward accountable for the item sets its review date.** That is `bss:role/marketing-methods-steward` for marketing methods, templates and market-research methods, and `bss:role/analytics-methods-steward` for analytics methods, reporting standards and metric definitions. For a training offer, the steward of the matching subdomain sets the date (marketing or analytics), and `bss:role/marketing-analytics-trainer` contributes the delivery evidence. "Setting" means two things. First, the steward records the yearly date at publication; the tool design can work this date out from the publication date. Second, the steward brings the date forward when usage reports show six months without use (P-03); those reports come from `bss-service-management`. **B.** As A, but `bss:role/marketing-analytics-trainer` sets the review date of training offers. **C.** One new candidate role, `bss:role/method-review-coordinator` ("Method review coordinator": keeps the review dates of every method, template, standard and training offer and calls each review), with the two stewards contributing. | A follows R-04, under which each steward proposes and approves the review mark for its own items. The role that decides the outcome of a review should also hold the date that starts it. B splits the date from the mark, which R-04 does not do for training offers. C adds a role for work too small to need one. | None inside the domain. `bss-service-management` for information (its usage reports trigger the early review) |

## Cross-team conflicts

None found. I checked the related agents' sides in the files above and the Product Team's marketing capability entries; none of them states anything about edges, archives or review dates for these items. `bss-service-management` receives the review marks already. Nothing here changes its service levels.

Open point, not a conflict: how long the archive keeps a retired method, template or training offer is not decided anywhere. It is policy content (P). It may come under Records management & retention (`bss-data-management-security`). bss4-053's operation works whatever the period is. Park it in the Business Support domain map's open questions until a register puts it to The Board. It changes no journey stage, no capability owner and no specification outcome.

Rows answered: T 2, P 0, R 1.
