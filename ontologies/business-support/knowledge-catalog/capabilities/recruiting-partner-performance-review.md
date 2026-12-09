---
id: bss:catalog/capability/recruiting-partner-performance-review
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/recruiting-partner-performance-review]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 8), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-038)]
---

# Recruiting partner performance review

Tracks how engaged recruiting partners perform, so that later recommendations to teams are grounded in results.

This capability is `basis: proposal` in the graph: no domain map names it.

## Where it sits

Recruiting partner sourcing, in the People Enablement domain of the Business Support Team. The graph relates it to Vendor management advice (Procurement Advisory): "advice on vendor performance and renewals". The screening outcomes it draws on are held in Candidate screening support, in the same domain. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/recruiting-partner-liaison`.
- Contributing: `bss:role/candidate-screener` ("Screening outcomes of partner-sourced candidates as performance evidence").
- The journeys that use it also list, at the stages concerned: `pt:role/team-purchasing-coordinator` and `bss:role/vendor-relationship-advisor` (`bss:journey/recruiting-partner-performance-cycle`, stages 1 and 2); `mgmt:role/people-and-pay-framework-steward` and `mgmt:role/compliance-officer` (`mgmt:journey/hiring-procedure-maintenance`, stage 1).

## How it is done

Candidate, from the graph: **AI-autonomous** (also deterministic), **in-house**. "Results per partner are collected by rule and summarised by AI within set measures; a role reviews the summaries periodically, not each case." Neither the rule nor the measures is written anywhere (see Open questions).

## Starts when

A partner engagement ends, or a periodic review of recruiting partners falls due (`bss:journey/recruiting-partner-performance-cycle`, trigger). It is also used when a team ends or does not renew an engagement (`bss:journey/recruiting-partner-exit`, stage 4). It is not used for the scheduled review of the people-practice materials: it leaves stage 1 of `bss:journey/people-practice-materials-upkeep`, whose feedback on the materials sits in a new People-practice training & materials capability (decided 7 December 2026, steward survey People Enablement 6).

## Ends when

Recruiting partner sourcing holds an up-to-date view of the partner's results, which informs future recommendations, renewals and exits (`bss:journey/recruiting-partner-performance-cycle`, outcome). Advice to a team on renewal or exit is `bss:capability/renewal-and-exit-advice`, in Vendor management advice; the renewal or exit itself is the team's.

## Exceptions

- **The team decides.** An engaged partner is the team's vendor: "a Product Team places its own orders and manages its own vendors, with Business Support's advice" (domain map, Decisions from review, "Who buys, and who advises?"). The review informs recommendations and advice; it does not renew, end or choose a partner.
- **The review is after the fact.** A summary is not held back for a person's approval: the accountable role reviews summaries periodically, not each case (graph, mode reason; candidate). A summary the review finds wrong is corrected, and recommendations made from it are revisited (decided 7 December 2026, steward survey People Enablement 8). People-practice training & materials reviews its training providers in a capability that mirrors this one (same decision).
- **Screening outcomes are evidence of a filter, not of a hiring decision** ([`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md)). A background-check result is never among them: screening never includes one (domain map, Decisions from review, 4 December 2026).
- **No personal data here.** Screening outcomes of partner-sourced candidates concern candidates and are held in Candidate screening support's applicant record ([applicant record keeping](applicant-record-keeping.md)). Whether candidate-level outcomes or only results per partner pass to Recruiting partner sourcing is not decided.
- Recruiting partners & agencies are an external party; they connect through an anti-corruption layer (context map, section 3 and the design rules).
- No partner results are held for a partner: later recommendations are made without them, and that is said. *Proposed* handling; no source covers it.

## Rules it depends on

No rule entry of People Enablement's own. It leans on:

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft): the screening outcomes used as evidence are a filter, not a decision.
- "A Product Team places its own orders and manages its own vendors, with Business Support's advice" (domain map, Decisions from review; Scope decisions, "Procurement"): recorded in the domain map, not yet written as a catalog entry; it belongs to the Procurement Advisory domain.
- The privacy requirements for candidate data (Privacy & data protection): not yet written.

## Used by

- `bss:journey/recruiting-partner-performance-cycle`, stage 1, "Collection of results from teams and screening", and stage 2, "Assessment of partner performance"
- `bss:journey/recruiting-partner-engagement`, stage 2, "Search for suitable recruiting partners"
- `bss:journey/recruiting-partner-exit`, stage 4, "Recording of the partner's results"
- `mgmt:journey/hiring-procedure-maintenance`, stage 1, "Intake of rule changes and team feedback": **replaced** by [People-practice materials feedback](people-practice-materials-feedback.md) (open register bss-038; graph change listed)

## Specification

[`../specifications/recruiting-partner-performance-review.feature`](../specifications/recruiting-partner-performance-review.feature)

## Contract

[`../contracts/recruiting-partner-performance-review.md`](../contracts/recruiting-partner-performance-review.md) (draft)

## Open questions

1. *Decided 7 December 2026 (People Enablement 6):* this capability leaves stage 1 of `bss:journey/people-practice-materials-upkeep`; feedback on the materials sits in a new People-practice training & materials capability. The graph change is listed in the survey knock-on notes. *Decided 9 December 2026 (open register bss-038):* in stage 1 of `mgmt:journey/hiring-procedure-maintenance` the `uses` edge to this capability is replaced by one to `bss:capability/people-practice-materials-feedback`.
2. The "set measures" and the "rule" by which results are collected are not defined in any source: what counts as a partner's result, over what period, and from which facts.
3. How often the accountable role reviews the summaries is not decided. A summary the review finds wrong is corrected and recommendations made from it are revisited (People Enablement 8).
4. No context-map row carries a team's results with its partner from Purchasing & outside services (Product Team) into Recruiting partner sourcing, nor partner results from Recruiting partner sourcing to Vendor management advice, nor to Talent acquisition (Management Team) for the hiring procedures. The graph's `relates_to` edge to Vendor management advice is a candidate, not a link.
5. Whether screening outcomes of partner-sourced candidates may be used as performance evidence at all, and whether they cross as candidate-level facts or as results per partner, depends on the privacy requirements for candidate data, which are not written (Privacy & data protection; needs agreement from `bss-data-management-security`). US federal law and the states involved, which are not listed; Canada after. No source for this is in the RAG.
6. Whether a partner sees, or may answer, what is recorded about its results is not stated; nor is what a partner contract says about it (Contract support).
7. Whether a team that did not engage the partner may see the partner's results, and whether the team that did engage it sees the summary directly or only through renewal and exit advice, is not stated.
8. No capability holds a list of recommended recruiting partners; whether one should exist is open (gap in `bss:journey/recruiting-partner-performance-cycle`, stage 4).
9. How long partner results are kept: the retention schedule (Records management & retention) sets no period that any source records.
10. A partner the Business Support Team, the Technical Team or the Management Team engages for its own hire: the sources speak of teams generally; whether results are collected the same way is not stated.
