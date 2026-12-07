---
id: mgmt:domain-model/review/survey-knock-on/bss-procurement-advisory
status: draft
owner: Management Team (Governance)
---

# Survey knock-on: Procurement Advisory (Business Support Team)

Pass 1 for the decisions Procurement Advisory 1 to 13 in `ontologies/business-support/domain-models/decisions-steward-survey.md`. Rows 5, 7, 9 and 13 say "Same as" and are carried by the other question. People Enablement 11 and Legal other 19, which name this domain, were carried into this domain's own files where they touch them. File paths below are relative to `ontologies/business-support/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Procurement Advisory 1, 2, 3 | `knowledge-catalog/capabilities/quote-comparison.md` | Exceptions now settle the basis (purchase requirements and a short fixed set of elements), no template precondition, a quote that does not fit shown with gaps flagged, no budget or limits in the comparison, a wrong comparison corrected and the team notified even after ordering; "Starts when" and "Ends when" follow; open questions 1, 2, 4, 5 settled or narrowed |
| Procurement Advisory 1, 2, 3 | `knowledge-catalog/specifications/quote-comparison.feature` | Five scenarios added: basis of the comparison; issued with no template; a quote that does not fit; no budget or limits in the comparison; correction and notice after ordering |
| Procurement Advisory 1, 2, 3 | `knowledge-catalog/contracts/quote-comparison.md` | Purchase requirements input made always, fixed set of elements added, template made conditional; correction notice output; precondition 3 (requirements settled); guarantees 6 to 9; four `undecided`/`not-found` error rows removed; edges table shows `requires` to purchase requirements definition and `precedes` to budget and limit guidance; open questions updated |
| Procurement Advisory 1, 2, 3 | `tools/operations/quote-comparison.yaml` | Issue operation: inputs, outputs (correction notice), preconditions [1, 2, 3], guarantees 1 to 9, settled errors removed, when-to-use rewritten, open note narrowed; list operation no longer uses the found-wrong code |
| Procurement Advisory 2 | `knowledge-catalog/capabilities/budget-and-limit-guidance.md` | Missing limits or budget give "not given, values missing" and the journey goes on; guidance is its own stage after the comparison in purchase advice; open question 1 narrowed |
| Procurement Advisory 2 | `knowledge-catalog/specifications/budget-and-limit-guidance.feature` | Published limits moved from Background into the scenarios that need them; two scenarios added (limits with no values; no budget), each "not given, values missing" and the journey goes on |
| Procurement Advisory 2 | `knowledge-catalog/contracts/budget-and-limit-guidance.md` | Preconditions 3 and 4 (budget known, limits published) removed; output "not given, values missing"; guarantees 6 and 7; `delegated-limit-values` error row removed and the budget rows reworded; open question 1 narrowed; stage order in purchase advice noted |
| Procurement Advisory 2 | `tools/operations/budget-and-limit-guidance.yaml` | Budget and limits inputs made conditional; new output for "not given, values missing"; preconditions and guarantees renumbered; `bss.undecided.delegated-limit-values` removed from both operations; notes updated |
| Procurement Advisory 3, 8, 10 | `knowledge-catalog/capabilities/renewal-and-exit-advice.md` | Exceptions: warning before a notice date, unapproved advice not released; exit and data-return terms at stage 4 of vendor dependency preparation sit here with Contract support; incident summary, not the record; "Used by" adds that stage |
| Procurement Advisory 3, 10 | `knowledge-catalog/specifications/renewal-and-exit-advice.feature` | Two scenarios added: warning before the notice date; advice after a vendor incident draws on a summary |
| Procurement Advisory 3, 8, 10 | `knowledge-catalog/contracts/renewal-and-exit-advice.md` | Inputs: notice date, incident summary; output: advice-not-ready warning; guarantees 7 and 8; not-approved error row says what the team is told; note on stage 4 of vendor dependency preparation; open question 11 added |
| Procurement Advisory 3, 10 | `tools/operations/renewal-and-exit-advice.yaml` | Propose operation takes the notice date and the incident summary (guarantee 8); read operation cites guarantee 7; open question added for the missing warning operation |
| Procurement Advisory 4, 10; People Enablement 11; Legal other 19 | `knowledge-catalog/capabilities/sourcing-options-advice.md` | Exceptions: technical component goes by service request to the Technical Team; anything used across teams is bought by Procurement; a team's own model provider account is the team's; held vendor listed, need not be chosen; recruiting-partner advice through Recruiting partner sourcing in one hand-back; incident summary; open questions 1, 2, 3, 7 settled or narrowed |
| Procurement Advisory 4, 10; People Enablement 11 | `knowledge-catalog/specifications/sourcing-options-advice.feature` | Two scenarios extended (held vendor need not be chosen; one hand-back for a recruiting partner); four added (technical component; used across teams; own model provider account; incident summary) |
| Procurement Advisory 4, 10; People Enablement 11 | `knowledge-catalog/contracts/sourcing-options-advice.md` | Incident summary input; guarantees 6 to 9; build-or-buy routing error row removed; open questions 2, 3, 7 settled or narrowed |
| Procurement Advisory 4, 10; People Enablement 11 | `tools/operations/sourcing-options-advice.yaml` | Issue operation: incident summary input, wider output, guarantees 1 to 9, `bss.undecided.build-or-buy-routing-of-buying-request` removed, when-not-to-use and open note updated; open questions updated |
| Procurement Advisory 1, 4 | `knowledge-catalog/capabilities/purchase-requirements-definition.md` | Technical component goes by service request; requirements are the basis of quote comparison; open question 5 settled |
| Procurement Advisory 4 | `knowledge-catalog/specifications/purchase-requirements-definition.feature` | Scenario added: a technical component is pointed to the Technical Team by service request |
| Procurement Advisory 1, 4 | `knowledge-catalog/contracts/purchase-requirements-definition.md` | Output "Pointer to the Technical Team"; guarantee 6; build-or-buy routing error row removed; parked question 5 settled |
| Procurement Advisory 4 | `tools/operations/purchase-requirements-definition.yaml` | Issue operation: new output, guarantee 6, routing error removed, when-not-to-use and open note updated; open question updated |
| Procurement Advisory 8, 10 | `knowledge-catalog/capabilities/vendor-dependency-advice.md` | Exceptions: exit and data-return terms at stage 4 sit in Renewal and exit advice; incident summary, not the record |
| Procurement Advisory 10 | `knowledge-catalog/specifications/vendor-dependency-advice.feature` | Scenario added: advice after a vendor incident draws on a summary |
| Procurement Advisory 10 | `knowledge-catalog/contracts/vendor-dependency-advice.md` | Incident summary input; guarantee 7 |
| Procurement Advisory 10 | `tools/operations/vendor-dependency-advice.yaml` | Propose operation takes the incident summary; guarantee 7 |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| Procurement Advisory 1 | Business Support | Remove `bss:capability/purchase-requirements-definition` precedes `bss:capability/quote-comparison` |
| Procurement Advisory 1 | Business Support | Add `bss:capability/quote-comparison` requires `bss:capability/purchase-requirements-definition` (the requirements are the basis; the team may also settle them on its own) |
| Procurement Advisory 2 | Business Support | Remove `bss:capability/budget-and-limit-guidance` precedes `bss:capability/quote-comparison` |
| Procurement Advisory 2 | Business Support | Add `bss:capability/quote-comparison` precedes `bss:capability/budget-and-limit-guidance` |
| Procurement Advisory 2 | Business Support | `bss:journey/purchase-advice`: swap stages 5 and 6 in `props.stages` ("Comparison of vendor quotes" becomes 5, "Guidance on budget and outside-buying limits" 6); `uses` edges: `bss:capability/quote-comparison` stage 5; `bss:capability/budget-and-limit-guidance`, `bss:capability/delegated-limits-publication`, `bss:capability/expense-advice` stage 6 |
| Procurement Advisory 2 | Business Support | Add `bss:capability/budget-and-limit-guidance` precedes `pt:capability/product-purchasing` (stage 6 before 7) |
| Procurement Advisory 2 | Business Support | Add `bss:capability/budget-and-limit-guidance` precedes `pt:capability/consensus-decision-making` (stage 6 before 7) |
| Procurement Advisory 4 | Business Support | `bss:journey/purchase-advice` stage 3: replace the gap text with the route: the team reaches `tech:capability/build-or-buy-evaluation` and `tech:capability/vendor-and-licence-assessment` by service request |
| Procurement Advisory 8 | Business Support | Remove `uses` `bss:journey/vendor-dependency-preparation` → `bss:capability/data-loss-recovery-support` (stage 4) |
| Procurement Advisory 8 | Business Support | Add `uses` `bss:journey/vendor-dependency-preparation` → `bss:capability/renewal-and-exit-advice` (stage 4); add `bss:role/vendor-relationship-advisor` to stage 4's roles |
| Procurement Advisory 8 | Business Support | Remove `bss:capability/data-loss-recovery-support` parallel_with `bss:capability/contract-drafting` (its basis is stage 4 of vendor dependency preparation); the existing `bss:capability/renewal-and-exit-advice` precedes `bss:capability/contract-drafting` stays |
| Procurement Advisory 10 | Business Support | Add `bss:capability/security-incident-response` precedes `bss:capability/renewal-and-exit-advice` (vendor failure advice, stage 2 before 4; the summary is a conditional input, not a precondition) |
| Procurement Advisory 10 | Business Support | Add `bss:capability/security-incident-response` precedes `bss:capability/vendor-dependency-advice` (as above) |
| Procurement Advisory 10 | Business Support | Add `bss:capability/security-incident-response` precedes `bss:capability/sourcing-options-advice` (as above) |
| Procurement Advisory 10 | Business Support | Add `bss:capability/breach-notification` precedes `bss:capability/renewal-and-exit-advice`, `bss:capability/vendor-dependency-advice` and `bss:capability/sourcing-options-advice` (the notification decision, stage 2 before 4) |
| Procurement Advisory 10 | Business Support | Add `bss:capability/security-incident-response` and `bss:capability/breach-notification` precedes `pt:capability/team-vendor-management` (stage 2 before 6), where not already present |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Procurement Advisory 1 | Business Support | `bss.not-ready.purchase-requirements-not-stated` | A quote comparison is asked for and the team has stated no purchase requirements, the basis of the comparison. Contract `bss:catalog/contract/quote-comparison`, precondition 3; add its error row there once defined |
| Procurement Advisory 1 | Business Support | `bss.not-found.no-quote-comparison-template-published` | Retire if no other contract uses it: a comparison is now issued with no template |
| Procurement Advisory 1 | Business Support | `bss.undecided.quote-not-comparable` | Retire if no other contract uses it: a quote that does not fit is shown with gaps flagged |
| Procurement Advisory 2 | Business Support | `bss.undecided.quote-comparison-against-budget-and-limits` | Retire if no other contract uses it: the comparison shows no budget or limits |
| Procurement Advisory 3 | Business Support | `bss.undecided.quote-comparison-found-wrong-at-review` | Retire if no other contract uses it: a wrong comparison is corrected and the team notified |
| Procurement Advisory 4 | Business Support | `bss.undecided.build-or-buy-routing-of-buying-request` | No longer used by sourcing options advice or purchase requirements definition; retire if no other contract uses it |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Procurement Advisory 8 | Business Support, Vendor management advice | Business Support, Contract support (both ways) | Exit and data-return terms with a team's vendor | Partnership (Legal ↔ Procurement Advisory) |
| Procurement Advisory 10 | Business Support, Security operations & incident response | Business Support, Vendor management advice | Summary of a vendor incident's outcome and the notification decision, without the incident record | Open host service, published language (Data Management & Security → other domains) |
| Procurement Advisory 10 | Business Support, Security operations & incident response | Business Support, Sourcing & purchasing advice | Same summary | Open host service, published language |
| Procurement Advisory 10 | Business Support, Security operations & incident response | Business Support, Contract support | Same summary, for stage 3 of vendor failure advice | Open host service, published language |
| Procurement Advisory 4 | Product Team, Purchasing & outside services | Technical Team, Component sourcing (build or buy) | Service request for a build-or-buy evaluation and a vendor and licence assessment (two-way) | Customer–supplier; Product Teams are customers, a service and not a gate (applied: technical) (applied: product-team) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| Procurement Advisory 4 | Management | Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?": Procurement now buys and holds the contract for anything used across teams, not only a vendor every product depends on; the decision text should say so (needs agreement from `mgmt-shared-operations`) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Procurement Advisory 8 | `bss-data-management-security` | `ontologies/business-support/knowledge-catalog/capabilities/data-loss-recovery-support.md` (and its specification, contract, tool design) | Remove the use at stage 4 of `bss:journey/vendor-dependency-preparation`; data-return terms are not part of it |
| Procurement Advisory 8 | `bss-legal` | `ontologies/business-support/knowledge-catalog/capabilities/contract-drafting.md` and `contracts/contract-drafting.md` | At stage 4 of vendor dependency preparation, drafting exit and data-return terms sits beside Renewal and exit advice, not Data loss recovery support |
| Procurement Advisory 10 | `bss-data-management-security` | Contracts and tool designs of `bss:capability/security-incident-response` and `bss:capability/breach-notification` | Output a summary of the incident's outcome and the notification decision, without the record, to stages 3 to 6 of vendor failure advice |
| Procurement Advisory 10 | `bss-legal` | `ontologies/business-support/knowledge-catalog/contracts/contract-obligation-advice.md` | Conditional input of the incident summary at stage 3 of vendor failure advice |
| Procurement Advisory 10 | `pt-finance` | Contract of `pt:capability/team-vendor-management` | Conditional input of the incident summary at stage 6 of vendor failure advice |
| Procurement Advisory 3 | `pt-finance` | Contracts of `pt:capability/product-purchasing` and `pt:capability/team-vendor-management` | Receive a quote-comparison correction notice, even after ordering; receive the renewal advice-not-ready warning before a notice date |
| Procurement Advisory 2 | `pt-finance` | `pt:journey/operating-budget-setting` stage 3 and `pt:capability/operating-budget-planning` | Stage 3 is not skipped and does not wait; budget and limit guidance may arrive as "not given, values missing" |
| Procurement Advisory 4 | `tech-architecture-standards` | Entries and contracts of `tech:capability/build-or-buy-evaluation` and `tech:capability/vendor-and-licence-assessment` | Reached by a team's service request |
| Procurement Advisory 4 | `tech-ai-agent-engineering` | Contract of `tech:capability/model-integration` (precondition 3) | A Product Team buys and holds its own model provider account within its limits |
| Procurement Advisory 4 | `mgmt-shared-operations` | Entry and contract of `mgmt:capability/shared-vendor-contract-ownership` | Procurement buys and holds the contract for anything used across teams |
| Procurement Advisory 6 | `bss-legal`, `tech-architecture-standards` | Licence clearance capability (Legal) and the component licence record (Technical Team) | Two records, each authoritative for its own, linked by component |
| Procurement Advisory other 11 | `bss-coaching-advice` | Mediation suitability screening (entry, specification, contract) | Keep only that the check happened and its result, as process history |
| Procurement Advisory other 12 | `mgmt-human-resources` (agreement from `bss-data-management-security`) | Aggregate people-risk reporting and its contributors' contracts | Contributors supply aggregates only; the compile step reads no individual records |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| Procurement Advisory 1 | The decision does not list the elements of the "short fixed set"; no scenario names them |
| Procurement Advisory 1 | Precondition 3 of quote comparison has no error row: its code is not in `errors.md` yet (listed above) |
| Procurement Advisory 2 | Whether the current period's agreed budget counts as the budget to guide within while the next is set is not said; `bss.undecided.budget-to-guide-within` stays |
| Procurement Advisory 3 | How long before a notice date the warning goes is not said. The warning needs its own tool operation and permission, which would break the assembled `permissions.yaml` until pass 2 regenerates it, so none was added |
| Procurement Advisory 4 | What counts as "used across teams" waits for Procurement's published rule (Legal other 19), which is not written. Vendor dependency advice still tests "a vendor every product depends on" (precondition 3), and the Management and Business Support context-map rows still say "vendors every product depends on" |
| Procurement Advisory 8 | `bss:journey/vendor-dependency-preparation` was not examined for the renewal and exit advice contract; no scenario of its own is written for stage 4 |
| Procurement Advisory 10 | Needs agreement from `bss-data-management-security`; no context-map row carries the summary yet, so the inputs say so |
| Procurement Advisory 5, 7, 9, 13 | "Same as" another question; carried there |
| Procurement Advisory 6, other 11, other 12 | Nothing in this domain's files states them; carried by the owning domains (above). `validate_catalog.py` and `validate_tools.py` could not be run in this session (no shell); the edits were checked by hand against both scripts' rules |
