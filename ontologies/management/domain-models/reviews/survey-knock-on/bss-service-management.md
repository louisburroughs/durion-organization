---
id: mgmt:domain-model/review/survey-knock-on/bss-service-management
status: draft
owner: Management Team (Governance)
---

# Survey knock-on: Service Management (Business Support Team)

Pass 1 for `bss-service-management`, from the rows "Service Management 1" to "Service Management 9" in `ontologies/business-support/domain-models/decisions-steward-survey.md`. Rows 8 and 9 say **Same as** (Data Management & Security 6; Financial Advisory 19) and are skipped. Rows 1 to 3 change no file this domain owns: the capabilities they touch sit in Coaching & Advice, Legal, Procurement Advisory and Team Management, so they appear below as graph changes, links and other domains' items. Row 7 was amended in review to "Same as Legal 1: one limit check sits in Contract support's signature routing, which the other capabilities call".

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Service Management 4 | ontologies/business-support/knowledge-catalog/capabilities/service-level-performance-reporting.md | The capability is now recorded as wanted. "Where it sits" now reads Service catalog & service levels, beside Service level definition, and notes that the graph's `part_of` still has to move. Open question 1 is closed; the accountable role is left open. Source added. |
| Service Management 4 | ontologies/business-support/knowledge-catalog/contracts/service-level-performance-reporting.md | The output row now says the report feeds stage 1 and that the capability sits in Service catalog & service levels. Added a "Decisions" link. The cross-domain note and open question 7 are updated. Source added. |
| Service Management 6 | ontologies/business-support/knowledge-catalog/capabilities/service-catalog-publication.md | Added a settled exception: when the agreement owner does not accept a change or withdrawal, the listing stays as last published under the agreement in force. The matter goes to escalation (Governance), and a change that would move a responsibility goes to the steward first, with nothing withdrawn before the steward decides. Source added. |
| Service Management 6 | ontologies/business-support/knowledge-catalog/specifications/service-catalog-publication.feature | Added the scenario "A service change or withdrawal not accepted in the service agreements leaves the listing as it is". The header's limit line and sources are updated. |
| Service Management 6 | ontologies/business-support/knowledge-catalog/contracts/service-catalog-publication.md | Added guarantee 7 (the listing stays, and nothing is withdrawn before the steward decides). It has no error row because no code exists yet. Source added. |
| Service Management 6 | ontologies/business-support/tools/operations/service-catalog-publication.yaml | `read-service-catalog` now also guarantees 7. Added an open-questions line saying that no operation withdraws a listing and no code names the refusal. |
| Service Management 7 | ontologies/business-support/knowledge-catalog/capabilities/delegated-limits-publication.md | "Ends when" now says the one limit check sits in Contract support's Signature routing, which the other capabilities call, and that the check routes rather than approves. Source added. |
| Service Management 7 | ontologies/business-support/knowledge-catalog/contracts/delegated-limits-publication.md | Guarantee 4 now names the one check in Signature routing. The Signature routing row no longer says "to be confirmed". The Product Team's Contract signature routing is explained as calling Signature routing. Open question 1 is updated. Source added. |
| Service Management 7 | ontologies/business-support/tools/operations/delegated-limits-publication.yaml | In `read-published-limits`, `when_to_use` now names Signature routing as the one check, and `when_not_to_use` says not to run a separate limit check. The operation stays open, because its other open questions are unchanged. |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| Service Management 4 | business-support | Remove `bss:capability/service-level-performance-reporting` `part_of` `bss:subdomain/service-usage-demand-reporting`. Add `part_of` `bss:subdomain/service-catalog-service-levels`. Replace its `relates_to` `bss:subdomain/service-catalog-service-levels` ("definition of the service levels measured") with `relates_to` `bss:subdomain/service-usage-demand-reporting` (role "usage and request records measured"). Keep `owned_by` until the role is decided (see Open points). (applied) |
| Service Management 1 | business-support | In `bss:journey/capacity-shortfall-response`, add a new stage 4, "Purchase of outside help", between "Choice of remedy" and "Reallocation or outside help". It `uses` `bss:capability/operating-budget-management` (own budget check, within limits), `bss:capability/sourcing-options-advice`, `bss:capability/contract-drafting` and `bss:capability/signature-routing`, with roles `bss:role/bss-budget-steward`, `bss:role/sourcing-advisor`, `bss:role/contract-counsel` and `bss:role/delegated-contract-signatory`. Renumber the old stages 4 and 5 to 5 and 6, and their `uses` props to match. (applied) |
| Service Management 1 | business-support | Add `bss:capability/external-coach-engagement` `requires` `bss:capability/signature-routing` (basis: a provider is under a signed contract before the engagement). Add the same edge from `bss:capability/outside-counsel-engagement`. Add `bss:capability/operating-budget-management` `precedes` `bss:capability/sourcing-options-advice` (basis: Service Management 1, from the team's own budget and within its limits). (applied) |
| Service Management 1 | business-support | In `bss:journey/outside-counsel-engagement` stage 2, remove the gap "Who buys outside legal services ... is not decided" (Business Support buys from its own team budget). (applied) |
| Service Management 2 | business-support | In `bss:journey/capacity-shortfall-response`, the "Reallocation or outside help" stage (stage 5 after the change above) gets roles `bss:role/self-management-coach` and `bss:role/regulatory-advisor`, who start an outside engagement, beside `bss:role/bss-work-coordinator`, who only coordinates. Add `bss:capability/external-coach-engagement` `triggers` `bss:capability/consensus-decision-making`, and the same from `bss:capability/outside-counsel-engagement` (note: "a provider that does not deliver returns the matter to the choice of remedy, stage 3"). (applied) |
| Service Management 5 | management | Remove `mgmt:capability/service-standards-alignment` `parallel_with` `mgmt:capability/service-agreement-management` (its note leaves the order to the steward). Add `mgmt:capability/service-standards-alignment` `precedes` `mgmt:capability/service-agreement-management` (basis: Service Management 5; the Management lifecycle journey checks at stage 3 and agrees at stage 4). (applied: Management graph) |
| Service Management 5 | business-support | In `bss:journey/new-service-introduction`, split stage 5 in two. Stage 5 becomes "Check of the service against the service standards" (`uses` `mgmt:capability/service-standards-alignment`). Stage 6 becomes "Agreement of the service in the service agreements" (`uses` `mgmt:capability/service-agreement-management`, roles `mgmt:role/shared-services-agreement-owner` and `bss:role/service-catalog-owner`). Renumber the old stages 6 and 7 to 7 and 8, and their `uses` props to match. (applied) |
| Service Management 6 | business-support | In `bss:journey/service-change-or-retirement` stage 2, replace the gap with: "A change that would move a responsibility a decision from review assigned goes to the steward first; nothing is withdrawn before the steward decides". In stage 3, add `uses` `mgmt:capability/escalated-deadlock-resolution` (when the agreement owner does not accept, the current agreement stays in force and Governance returns the matter to the two sides). Add `mgmt:capability/service-agreement-management` `triggers` `mgmt:capability/escalated-deadlock-resolution`, in the management graph. (applied; the `mgmt:capability/service-agreement-management` `triggers` edge belongs in the management graph) |
| Service Management 7 | business-support / product-team | No edge from `pt:capability/contract-signature-routing` or `pt:capability/outside-service-contracting` to `bss:capability/delegated-limits-publication`. Each of them `requires` `bss:capability/signature-routing` (the one check they call), in the product-team graph; this needs agreement with Legal 1's own list. (not applied: business-support: both edges are from product-team capabilities and sit in the product-team graph) (not applied: conflicts with Go-to-Market 1 and Finance 12 (precedes from signature-routing) for the same pair; the edge type is for a steward to choose) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Service Management 6 | business-support | `bss.declined.service-change-not-accepted-in-agreement` | The Management Team's agreement owner has not accepted a change or withdrawal Business Support decided. The current agreement and the published listing stay as they are, and the disagreement goes to escalation (Governance). (applied) |
| Service Management 6 | business-support | `bss.not-ready.service-withdrawal-awaits-steward` | The change or withdrawal would move a responsibility a decision from review assigned. Nothing is withdrawn or changed until the steward decides. (applied) |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Service Management 1 | Business Support, Team & individual coaching | Business Support, Sourcing & purchasing advice | Need for an outside coach to be bought for Business Support's own capacity or expertise | Customer–supplier (applied) |
| Service Management 1 | Business Support, Team & individual coaching | Business Support, Contract support | Contract with an outside coaching provider, routed for signature | Customer–supplier (applied) |
| Service Management 1 | Business Support, Regulatory & compliance advisory | Business Support, Sourcing & purchasing advice | Choice of an outside law firm for Business Support's own capacity | Customer–supplier (applied) |
| Service Management 1 | Business Support, Team budget & profit-share allocation | Business Support, Team & individual coaching; Regulatory & compliance advisory | The team's own budget, within which outside help is bought | Customer–supplier (applied) |
| Service Management 2 | Business Support, Team & individual coaching; Regulatory & compliance advisory | Business Support, Consensus decisions & escalation | An outside provider that did not deliver, returned to the choice of remedy | Partnership (same team) (applied) |
| Service Management 6 | Business Support, Service catalog & service levels | Management, Governance | A service agreement change or withdrawal the agreement owner does not accept, escalated; Governance's perspective back to both sides | Two-way, escalation (not a gate) (applied: business-support) (applied: management, already present) |
| Service Management 7 | Business Support, Service catalog & service levels | Business Support, Contract support | The published delegated signature limit, read by the one limit check in Signature routing | Open host service, published language (applied) |
| Service Management 7 | Product Team, Sales & customer contracts; Purchasing & outside services | Business Support, Contract support | A contract for the signature-limit check (Signature routing), routed above the limit to Management Team signature | Open host service (a service, not an approval) (applied: product-team) (applied: business-support) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| Service Management 4 | Business Support | The Service Management table's responsibility for Service catalog & service levels does not mention reporting how well the service levels are met. Suggested addition: "..., the service levels teams can expect and how well they are met, ...". (applied) |
| Service Management 1 | Business Support | Scope decisions, "Procurement", says Product Teams place their own orders and the Management Team buys for the corporation. It does not say that Business Support buys outside help for its own services from its own team budget, within its limits, through sourcing advice, contract and signature routing. (applied) |
| Service Management 6 | Business Support | None in the domain map. The journey gap (stage 2) is a graph item, above. (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Service Management 1 | bss-coaching-advice | ontologies/business-support/knowledge-catalog/{capabilities,specifications,contracts}/external-coach-engagement.*; tools/operations/external-coach-engagement.yaml | Outside coaching covers missing capacity as well as missing expertise. Add a precondition that a provider is under a contract routed through Signature routing and paid from Business Support's own team budget, within its limits. |
| Service Management 1 | bss-legal | ontologies/business-support/knowledge-catalog/{capabilities,specifications,contracts}/outside-counsel-engagement.*; tools/operations/outside-counsel-engagement.yaml | Close the open precondition on who buys and from which budget (Business Support, from its own team budget, within its limits, after the purchase stage). |
| Service Management 1 | bss-procurement-advisory | ontologies/business-support/knowledge-catalog/{capabilities,contracts}/sourcing-options-advice.*; tools/operations/sourcing-options-advice.yaml | Business Support's own roles (Self-management coach, Regulatory advisor) become callers when they buy outside help for Business Support. (applied) |
| Service Management 1 | bss-team-management | ontologies/business-support/knowledge-catalog/{capabilities,contracts}/operating-budget-management.*; tools/operations/operating-budget-management.yaml | Outside help in a shortfall is bought within the team's own budget, after its own budget check. This links to Team Management 9. |
| Service Management 2 | bss-coaching-advice, bss-legal | external-coach-engagement and outside-counsel-engagement (spec, contract, tool design) | The owning role (Self-management coach; Regulatory advisor) starts the engagement, and the Business Support work coordinator only coordinates (add or adjust callers). Add a scenario and guarantee: a provider that does not deliver returns the matter to the choice of remedy (stage 3), with an error code for provider failure. |
| Service Management 3 | bss-coaching-advice | external-coach-engagement (spec, contract, tool design) | Hand-over: only the coaching need the coached person has agreed. Hand-back: only process history (sessions held, finished or not), never coaching content. One scenario for each. |
| Service Management 5 | mgmt-shared-operations | ontologies/management/knowledge-catalog/contracts/service-agreement-management.md and service-standards-alignment.md (and specs, tool designs) | Agreement of a new service requires the check against the service standards to be finished first. Change the `parallel_with` row to `precedes`. |
| Service Management 6 | mgmt-shared-operations | service-agreement-management (entry, spec, contract, tool design) | When the agreement owner does not accept a change or withdrawal, the current agreement stays in force and the disagreement goes to escalation (Governance). Nothing is withdrawn before the steward decides a change that would move a responsibility. |
| Service Management 6 | mgmt-strategy-governance | escalated-deadlock-resolution (entry, contract) | Accepts a service agreement disagreement between Business Support and Shared services management, gives a perspective, and returns the matter to the two sides without deciding. |
| Service Management 7 | bss-legal | signature-routing (entry, spec, contract, tool design) | It is the one limit check that other capabilities call. It reads the limit published in Service catalog & service levels, and routing above the limit is not an approval. Add the Product Team callers. |
| Service Management 7 | pt-finance | ontologies/product-team/.../outside-service-contracting.* | Remove its own check against the delegated signature limit and call `bss:capability/signature-routing` instead. |
| Service Management 7 | pt-go-to-market | ontologies/product-team/.../contract-signature-routing.* | Its limit check calls `bss:capability/signature-routing` rather than keeping its own. |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| Service Management 4 | The decision names the subdomain, not the accountable role. Whether `owned_by` moves from `bss:role/service-demand-analyst` to `bss:role/service-catalog-owner` is a role question, parked in the Management domain map's open questions. |
| Service Management 1 | The decision names sourcing advice, contract and signature routing, but no Business Support capability places the order or confirms the spend. Whether Business Support's own purchases work like a Product Team's depends on Team Management 12. Using `bss:capability/operating-budget-management` for the budget check is this agent's reading of "from its own team budget (Team budget & profit-share allocation)" and needs confirmation. |
| Service Management 2 | Who holds the Self-management coach, Regulatory advisor and work coordinator roles is parked in the Management domain map's open questions, as the decision says. |
| Service Management 5 | No file this domain owns changes: the check and the agreement are Management capabilities. The `bss:journey/new-service-introduction` stage split is a graph item, above. |
| Service Management 6 | Service Management's entries, specs and contracts are each limited to one other journey. Only the catalog listing's side was carried through, as guarantee 7, a scenario and an exception. Open requests during a disputed change, and the two error codes, wait for the change journey's own run and for Pass 2. |
| Service Management 3 | No file this domain owns changes (outside coaching sits in Coaching & Advice). |
| Service Management 8, 9 | Same as Data Management & Security 6 and Financial Advisory 19, which carry them. |
| All | Neither `scripts/validate_catalog.py` nor `scripts/validate_tools.py` was run, because this agent has no shell. The edits add no error codes, keep every guarantee number used in a tool design defined in its contract (guarantee 7 was added to `service-catalog-publication`), and cite only existing paths. Pass 2 should run both checks. |

## Pass 2: rows from other domains

Rows addressed to `bss-service-management` in the other agents' notes files. Paths are relative to `ontologies/business-support/`. The earlier run had already carried most rows; this run read each file and found them in place. The ` (applied)` marks were not written into the other agents' notes files (this run edits only Service Management's files and this file), so the main session should copy the outcomes below into those rows.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-coaching-advice` | CA 4 | knowledge-catalog/{capabilities,specifications,contracts}/service-request-intake.*; tools/operations/service-request-intake.yaml; service-catalog-publication.* | Coaching & Advice services listed with request routes; requests routed; a person asks and AI only drafts; new team accepts start-up facilitation by asking; request closes when help ends. Already in place from the earlier run (applied) |
| `bss-marketing-analytics-enablement` | MAE 13, 14 | knowledge-catalog/{capabilities,specifications,contracts}/service-level-definition.*; tools/operations/service-level-definition.yaml | Level requires an approved review (exception, precondition 2, guarantee 7, scenario, tool note); provisional level before the agreement is in force (guarantee 8, scenario). Already in place (applied) |
| `bss-people-enablement` | PE 1 | service-request-intake.* | Screening does not pass through intake; scenario and guarantee 8 in place (applied) |
| `bss-people-enablement` | PE 1 | service-usage-recording.* | Records a screening after delivery with no candidate data; scenario, guarantee 7, tool input in place (applied) |
| `bss-people-enablement` | PE 5 | service-catalog-publication.* | Lists the service only; no publishing or versioning of materials; scenario, guarantee 4, tool note in place (applied) |
| `bss-people-enablement` | PE 6 | service-satisfaction-measurement.* | Not used for feedback on the people-practice materials; screeners out of scope; scenario, guarantee 4, tool note in place (applied) |
| `bss-team-management` | TM17 to TM20 | Service Management's own files | Not applied: the row names no file or exact change; usage records already take the team and the service only (Team Management other 17, in place in service-usage-recording.* and service-satisfaction-measurement.*) |
| `mgmt-shared-operations` | SO10 | service-catalog-publication.*, service-level-definition.* | Technical Team drafts its service levels and is a party; the catalog lists its services; in place (applied). Needs agreement from `tech-experimentation-innovation` |
| `mgmt-shared-operations` | SO11 | none | Not applied: the row names the Team process improvement contracts, which sit in Team Management, and no exact change in a Service Management file; the adopt-or-decline step is the providing team's. The reports' own context-map row is for the cartographers |
| `pt-finance` | Finance 11 | delegated-limits-publication.* | Publishes the limit values the one check reads; guarantee 8 and tool note in place (applied) |
| `bss-marketing-analytics-enablement` and `bss-people-enablement` | MAE 13 (graph row 13); PE 6 (graph row) | none | Graph edges for the Business Support knowledge-steward, not files of this domain; not applied here |
