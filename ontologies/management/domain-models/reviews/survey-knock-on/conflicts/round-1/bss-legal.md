---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/bss-legal
status: draft
owner: bss-legal (round 1, own answer; a proposal until The Board confirms)
---

# Round 1: Legal (Business Support), conflicts 10 to 13

Sources for all four: `ontologies/business-support/domain-models/decisions-steward-survey.md`, `ontologies/management/domain-models/decisions-steward-survey.md`, `ontologies/product-team/domain-models/decisions-steward-survey.md`, the README's section 1, and `bss-legal.md` in the survey-knock-on folder. Principles: Product Teams are customers and Business Support enables rather than gates (CLAUDE.md); one authoritative register or check per fact (Team Management other 19).

## Conflict 10

(a) Position: Legal 1 and Service Management 7 stand, with one reconciliation. There is one delegated-limit check, in `bss:capability/signature-routing`. Contract signature routing and outside service contracting in the Product Team call it. Within the limit, a Contract support role on Governance's list signs. Signature routing stays a check and a route, not an approval. Edge: `requires`, from the Product Team side. The Product Team capability keeps the request, the customer relationship and the above-limit hand-over to Governance. Finance 12 holds as it is: the signature result returns to Outside service contracting.
(b) Reasons: four other survey answers (Coaching & Advice 17, Financial Advisory other 18, Service Management 7, Legal 1) ask for one check. A second check in the Product Team would be a second source of the same fact. `requires` fits a check that must pass first.
(c) Sources: Legal 1, Go-to-Market 1, Service Management 7, Finance 12, Team Management other 19.
(d) I could live with: `precedes` instead of `requires` (a graph label only). The Product Team capability sending above-limit contracts to Governance. I could not live with: two limit checks, or no named signing role. Whether a signing capability exists is open, and it is Governance's call.

## Conflict 11

(a) Position: reconciliation. Product portfolio management owns Durion's IP and approves registrations and assignments (S&G 13). The one IP record is kept in Intellectual property support, for it (Legal 16). S&G 13's words "keeps the IP register" should read "owns the IP and reads the one record kept for it in Intellectual property support". No second register. `mgmt.undecided.ip-record-holder` is then settled.
(b) Reasons: ownership and the keeping of a record are different things. Both decisions hold on that reading. People Enablement 17 and Team Management other 19 point the same way.
(c) Sources: Legal 16, Strategy & Governance 13, People Enablement 17, Team Management other 19.
(d) I could live with: Product portfolio management holding the single register, with Intellectual property support preparing the entries, if the record stays single. I could not live with: two records, one in each place.

## Conflict 12

(a) Position: Shared Operations 6 stands, as one more required result. Supplier risk counts as a required result for vendor contracts. Signature routing only checks that it is on record, so Legal 2 already accommodates it. Legal does not judge the result. Contract open question 10 closes on that reading.
(b) Reasons: Legal 2 says the check confirms results, not their content. Its list of required results by contract type is not yet recorded, so supplier risk can be added without changing the rule.
(c) Sources: Shared Operations 6, Legal 2, Legal 3.
(d) I could live with: supplier risk applying only to the corporation's own purchases, if the Management Team's Risk & Compliance says so. I could not live with: Legal judging supplier risk. Whether it applies to team vendors, and who produces the result, are outside my domain: `mgmt-risk-compliance` and `bss-procurement-advisory` decide.

## Conflict 13

(a) Position: Legal 14 stands for changes that come from the law. Compliance declares and publishes them. Proposal: the Management policy keeps Shared services management for a change that is not legal (for example a tooling change), and its wording changes accordingly. The tracking to a date is not mine; I stand aside on it.
(b) Reasons: Legal 14 is a later decision and says Compliance declares any mandatory change that the law drives. The policy file predates it and covers every fixed-date change.
(c) Sources: Legal 6, Legal 14, Management policy `mandatory-cross-team-change-declared-in-shared-services-management.md`, Technical domain map decision on mandatory changes.
(d) I could live with: Shared services management declaring all mandatory changes, if Compliance's register supplies the legal ones. I could not live with: Legal advice itself being what makes a change mandatory. Needs agreement from `mgmt-risk-compliance` and `mgmt-shared-operations`.
