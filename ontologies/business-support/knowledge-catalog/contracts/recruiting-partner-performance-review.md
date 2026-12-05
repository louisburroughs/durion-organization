---
id: bss:catalog/contract/recruiting-partner-performance-review
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/recruiting-partner-performance-review
graph_nodes: [bss:capability/recruiting-partner-performance-review]
sources: [bss:catalog/capability/recruiting-partner-performance-review, bss:catalog/specification/recruiting-partner-performance-review, bss:catalog/policy/screening-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml]
---

# Recruiting partner performance review: capability contract

Promises that Recruiting partner sourcing holds an up-to-date view of how each engaged recruiting partner performed, so that later recommendations to teams, and advice on renewal or exit, rest on results. It decides nothing about a partner: the partner is the team's vendor.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Partner engagement | That a team has engaged the recruiting partner, and that the engagement has ended or a periodic review has fallen due | Open: the engaging team (Purchasing & outside services, Product Team, in the journeys); no context-map row carries it (open question 1) | no | always |
| The team's results with the partner | What the partner's work produced for the team; what counts as a result is Open (entry, open question 2) | Open: the engaging team, candidate role `pt:role/team-purchasing-coordinator` in the journey; no context-map row carries it | Open; flagged yes if it names a candidate or a hire, and then held by the team | always |
| Screening outcomes of partner-sourced candidates | The outcome of preliminary screening for candidates the partner put forward, as performance evidence | Candidate screening support (candidate role `bss:role/candidate-screener`); same domain | yes; held in Candidate screening support's applicant record. Whether candidate-level outcomes or only results per partner cross is Open (open question 3) | when the team asked for screening of the partner's candidates |
| Measures and collection rule | The measures a summary is made within and the rule results are collected by | Open: no source defines them | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Partner results | The results collected for an engaged recruiting partner | Recruiting partner sourcing (kept there) | Open, as the inputs |
| Partner performance summary | A summary of the partner's results within the set measures; *Proposed:* per partner, naming no candidate | Recruiting partner sourcing, for `bss:capability/recruiting-partner-search`; People-practice training & materials (same domain), for the scheduled review of the materials | no (*Proposed*; see open question 3) |
| Partner performance summary, for advice | The same summary, for advice on vendor performance, renewal and exit | Vendor management advice (Procurement Advisory): a candidate graph edge, no context-map row (open question 1) | no (*Proposed*) |
| Notice that no partner results are held | That nothing has been collected for the partner | Whoever asked | no |

## Preconditions

1. A team has engaged the recruiting partner (scenario "The results of an engaged recruiting partner are collected and summarised"; graph description: "engaged recruiting partners").
2. The engagement has ended or a periodic review of recruiting partners has fallen due (same scenario; `bss:journey/recruiting-partner-performance-cycle`, trigger).
3. Partner results have been collected for the partner (for a summary to be made or read; same scenario).

## Guarantees

1. The partner's results are collected, from the team and from the screening of partner-sourced candidates, and Recruiting partner sourcing holds an up-to-date partner performance summary (scenario "The results of an engaged recruiting partner are collected and summarised").
2. A summary is available without waiting for a person's review; the candidate role `bss:role/recruiting-partner-liaison` reviews the summaries periodically, not each case (scenario "Summaries are reviewed periodically, not case by case"; graph, mode reason; candidate).
3. The partner's results are available to ground a later recommendation of recruiting partners to a team (scenario "A later recommendation rests on the partner's results"; graph description).
4. The review renews, ends and chooses nothing: the team decides whether to renew or end an engagement and which partner to choose (scenario "The review informs renewal or exit and the team decides"; domain map, Decisions from review, "Who buys, and who advises?").
5. The partner performance summaries are among what is collected when a scheduled review of the people-practice materials falls due (scenario "Partner results are at hand when the people-practice materials are reviewed"; `bss:journey/people-practice-materials-upkeep`, stage 1).
6. Where no partner results are held for a partner, that is said; nothing is put in their place (entry, Exceptions; *Proposed* handling, no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Results are offered for a recruiting partner no team has engaged | `bss.not-ready.recruiting-partner-not-engaged` | Nothing is collected or summarised for that partner | Offers results once a team has engaged the partner |
| A summary or results are asked for and none are held for the partner | `bss.not-found.no-partner-results-held` | The caller is told that none are held; nothing is put in their place | Makes the recommendation or gives the advice without results, and says so |
| The review is asked to renew or end an engagement, or to choose a partner for a team | `bss.declined.partner-review-does-not-decide` | Nothing changes for the partner; the summary stays available | The team decides, with advice from Vendor management advice if it wants it |
| Results are to be collected or summarised and no measure or collection rule is defined | `bss.undecided.partner-performance-measures` | Nothing is summarised by an assumed measure | Stops and raises the open question (entry, open question 2) |
| The periodic review finds a summary wrong | `bss.undecided.partner-summary-found-wrong-at-review` | Open: no rule says whether the summary is corrected or withdrawn, or what happens to recommendations made from it | Stops and raises the open question (entry, open question 3) |
| Results are to cross to or from another domain or team and no agreed message carries them | `bss.undecided.partner-results-handover-message` | Nothing crosses by an invented link | Stops and raises the open question (open question 1) |
| Screening outcomes of partner-sourced candidates are to be used as evidence and the privacy requirements for candidate data are not written | `bss.undecided.candidate-privacy-requirements` | No candidate-level fact is taken into Recruiting partner sourcing on an assumed rule | Raises the open question with Privacy & data protection |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: the screening outcomes used as evidence are a filter, not a hiring decision; the review adds no decision to them (guarantee 4).
- "A Product Team places its own orders and manages its own vendors, with Business Support's advice" (domain map, Decisions from review): guarantee 4 and `bss.declined.partner-review-does-not-decide`. Not yet a catalog entry; it belongs to the Procurement Advisory domain.

## Related capabilities

Edges to other capabilities of `bss:journey/people-practice-materials-upkeep` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-performance-review` | parallel_with | `bss:capability/service-satisfaction-measurement` | Both at stage 1, "Collection of feedback from teams and screeners"; neither needs the other's output |
| `bss:capability/recruiting-partner-performance-review` | precedes | `bss:capability/role-and-pay-framework-alignment` | Stage 1 comes before stage 2 in the journey map. Mere order: no source says the alignment needs partner results |

## Links

- Capability entry: [`../capabilities/recruiting-partner-performance-review.md`](../capabilities/recruiting-partner-performance-review.md)
- Specification: [`../specifications/recruiting-partner-performance-review.feature`](../specifications/recruiting-partner-performance-review.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who buys, and who advises?"; "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026).
- Cross-domain contracts it relies on: none can be written. See open question 1.

## Open questions

1. **No context-map row carries what this capability takes in or hands on across a domain boundary.** Recruiting partner sourcing has one row to another domain, "partner requirements" to Sourcing & purchasing advice, which is not this. Nothing carries a team's results with its partner in from Purchasing & outside services (Product Team), partner results out to Vendor management advice (the graph's candidate edge), or out to Talent acquisition (Management Team) for `mgmt:journey/hiring-procedure-maintenance`. No cross-domain contract is written and no event is defined.
2. The measures and the collection rule are not defined (entry, open question 2).
3. Whether screening outcomes may be used as performance evidence, and whether they cross as candidate-level facts or as results per partner, waits on the privacy requirements for candidate data (entry, open question 5). The "no personal data" marking of the summary is *Proposed* until then.
4. How often the summaries are reviewed, and what follows when the review finds one wrong (entry, open question 3).
5. What this capability contributes to stage 1 of `bss:journey/people-practice-materials-upkeep`, a stage about feedback on the materials (entry, open question 1). Guarantee 5 states only what the journey map shows.
6. Whether a partner, the engaging team or another team may see the results (entry, open questions 6 and 7).
7. How long partner results are kept (entry, open question 9).
