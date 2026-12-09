---
id: mgmt:domain-model/review/open-register/apply/pt-product-evolution
status: draft
owner: Management Team (Governance)
---

# Open register apply: pt-product-evolution

My items: pt-030, pt-053, pt-059, pt-062 (W), pt-075 (with tech-079), pt-076, pt-077 (W), pt-093, pt-096, pt-111. Not mine and left alone: pt-078 (first-named `pt-product-ontology`), pt-060, pt-112, pt-120 (R and P, stay open), pt-012 (P), pt-123 and pt-124 (first-named `pt-management`). Source line added to each entry changed: `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. pt-062 and pt-077 are W rows, whose decision is the register row's Item and Note; they carry the same source line.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt-062, pt-075, pt-076, tech-079 | `ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md` | Sources; the harvest offered to the registry by a typed edge (an offer); one sender of outcome and credit (`tech:capability/product-team-innovation-intake`, stage 5 of the Technical journey); stages 6 and 7 of the Product Team journey removed; the recording operation named; open question 6 closed |
| pt-062, pt-075, pt-076, tech-079 | `ontologies/product-team/knowledge-catalog/contracts/innovation-sharing.md` | Sources; input row for outcome and credit; output row for the harvested ontology; guarantees 7 (operation named), 8 (one sender) and 9 (offer, no obligation); two related-capability rows (new `triggers` edge; stage 7 note); open question 5 |
| pt-062, pt-075, pt-076 | `ontologies/product-team/knowledge-catalog/specifications/innovation-sharing.feature` | New scenario "The outcome and credit are sent by the Technical Team's innovation intake and recorded"; harvest scenario reworded to an offer; adoption-report scenario says "recorded and attached" |
| pt-062, pt-075, pt-076 | `ontologies/product-team/tools/operations/innovation-sharing.yaml` | New operation `pt:operation/innovation-sharing/record-innovation-outcome-and-adoption-report` (verb record; capability is ai-led-human-approved, so approval required, approver `pt:role/innovation-liaison`, moment before_effect; error `pt.not-found.innovation-not-found` exists); output note on the harvested ontology; open question rewritten |
| pt-111 | `ontologies/product-team/knowledge-catalog/capabilities/product-continuity-planning.md` | Sources; the vendor-dependency open point replaced by the decision; `pt.undecided.team-side-without-members` stays |
| pt-111 | `ontologies/product-team/knowledge-catalog/contracts/product-continuity-planning.md` | Sources; input row for the failure notice; guarantee 8; a related-capability row to `team-vendor-exit-planning` (edge type not decided, see Open points); open question 2 |
| pt-111 | `ontologies/product-team/knowledge-catalog/specifications/product-continuity-planning.feature` | Two scenarios: failure notice recorded and plan marked for review; exit planning started by the team's consensus |
| pt-111 | `ontologies/product-team/tools/operations/product-continuity-planning.yaml` | New operation `pt:operation/product-continuity-planning/record-vendor-failure-notice` (verb record; mode ai-assisted, so no approval block); failure-notice input made conditional; guarantee 8 on the propose operation |
| pt-059 | `ontologies/product-team/knowledge-catalog/capabilities/product-handover.md` | Sources; open question 4 and the readiness exception: Product handover confirms, Product portfolio management only records completion; the role stays parked (R) |
| pt-059 | `ontologies/product-team/knowledge-catalog/contracts/product-handover.md` | Sources; input row, guarantee 3, error row of `pt.undecided.product-receivers-readiness` (now about the role only) and open question 4 |
| pt-059 | `ontologies/product-team/knowledge-catalog/specifications/product-handover.feature` | New scenario recording the confirmation in Product handover; header comment |
| pt-059 | `ontologies/product-team/tools/operations/product-handover.yaml` | `record-receivers-ready` input source set to `pt:subdomain/product-succession-continuity`; open note |
| pt-093 | `ontologies/product-team/knowledge-catalog/capabilities/local-innovation-trials.md` | Sources; open questions 2 and 4: the two source rows decided |
| pt-093 | `ontologies/product-team/knowledge-catalog/contracts/local-innovation-trials.md` | Sources; funding input row; open question 3 |
| pt-030 | `ontologies/product-team/knowledge-catalog/capabilities/key-dependency-tracking.md` | Sources; the residual key-person dependency is an aggregate input to the team risk report |
| pt-030 | `ontologies/product-team/knowledge-catalog/contracts/key-dependency-tracking.md` | Sources; new output row (aggregate, no personal data); related-capability row `precedes` `team-risk-reporting` |
| pt-030 | `ontologies/product-team/tools/operations/key-dependency-tracking.yaml` | Open-questions line for the aggregate output (no event until the row and a cross-domain contract exist) |
| pt-053 | `ontologies/product-team/knowledge-catalog/contracts/roadmap-prioritization.md` | Sources; input row names `pt:capability/imposed-change-assessment`; related-capability row `precedes` `roadmap-prioritization`; open question 9 |

The `change-impact-tracing` entry and contract already state the decision (Product Evolution 3) and were not changed.

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-030 | product-team | Add edge `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting` |
| pt-053 | product-team | Add node: id `pt:capability/imposed-change-assessment`; label "Imposed change assessment"; description "Assesses an imposed change (a mandatory cross-team change, a retired standard, an ending AI model) to the product and reports the assessment to Roadmap prioritization."; `props.status: candidate`; `props.mode: ai-assisted` and `props.provider: in-house` (proposed by `pt-product-development`, who adds them); sources the entry and contract the same agent writes |
| pt-053 | product-team | Add edge `pt:capability/imposed-change-assessment` `part_of` `pt:subdomain/product-engineering` |
| pt-053 | product-team | Add edge `pt:capability/imposed-change-assessment` `owned_by` `pt:role/product-engineer` (role exists) |
| pt-053 | product-team | Add edge `pt:capability/imposed-change-assessment` `precedes` `pt:capability/roadmap-prioritization`; `pt-product-development` adds `pt:capability/imposed-change-assessment` `requires` `pt:capability/change-impact-tracing` |
| pt-053 | product-team | In `pt:journey/external-change-into-roadmap`, stage 2: replace the `uses` edge to `pt:capability/change-impact-tracing` with `uses` `pt:capability/imposed-change-assessment`; keep the existing `uses` of `pt:capability/production-ai-agent-oversight` at stage 2 |
| pt-075, tech-079 | product-team | In `pt:journey/local-innovation-sharing`: remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team"; remove their `uses` edges (stage 6: `tech:capability/innovation-generalization`, `tech:capability/reuse-readiness-assessment`, `tech:capability/innovation-packaging`; stage 7: `tech:capability/innovation-adoption-register`); the journey ends at stage 5 "Handoff to the Technical Team" (which keeps `pt:capability/innovation-sharing` and `tech:capability/product-team-innovation-intake`) |
| pt-075, tech-079 | product-team | Reword the outcome of `pt:journey/local-innovation-sharing` (**Proposal** wording, the decision says only "outcome reworded"): "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey" |
| pt-076 | product-team | Add edge `pt:capability/innovation-sharing` `triggers` `tech:capability/semantic-model-registration` (an offer, not an obligation: `props.note` or edge description says so); add no stage to `pt:journey/product-retirement` |
| pt-077 | product-team | Add edge `pt:capability/catalog-version-history` `precedes` `pt:capability/approved-knowledge-publishing` (version recorded at approval, before publishing; in force from release), shown in stage 2 of `pt:journey/product-transfer`; `pt-product-ontology` confirms no other edge between the two |
| pt-093 | product-team | Add edge `pt:capability/local-innovation-trials` `relates_to` `pt:subdomain/profit-participation-allocation`, `props.role` "source of trial funding: the R&D share committed to a trial once a profit share exists" |
| pt-093 | product-team | Add edge `pt:capability/local-innovation-trials` `relates_to` `pt:subdomain/team-budget-pl`, `props.role` "source of trial funding: the operating budget committed to a trial until a profit share exists" |
| pt-075, pt-093 | product-team | Reword the stage 2 gap of `pt:journey/local-innovation-sharing` ("Funding of a trial") to say only what is still open: funding is decided (R&D share once a profit share exists, otherwise the operating budget); no gap remains unless the steward finds one |

## Error codes needed

None.

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| pt-030 | Product Team, Product succession & continuity | Product Team, Project management | The residual key-person dependency, an aggregate with no personal data, an input to the team's risk report | Customer/supplier inside the team's domains; aggregate only |
| pt-093 | Product Team, Profit participation allocation | Product Team, Local innovation | Trial funding: the R&D share committed to a trial once a profit share exists (`r-d-fund-allocation`) | Published message |
| pt-093 | Product Team, Team budget & P&L | Product Team, Local innovation | Trial funding: the operating budget committed to a trial until a profit share exists | Published message |
| pt-096 | Product Team, Customer success & accounts | Product Team, Product roadmap & improvement | Account health (`pt:capability/account-health-monitoring`), aggregated, without personal data | Published message |
| pt-096 | Product Team, Product roadmap & improvement (via Customer success & accounts and Customer support) | Customers (through Customer success & accounts and Customer support) | Feedback outcomes (`pt:capability/feedback-loop-closure`), never sent from Product roadmap & improvement directly | Published message through the customer-facing subdomains |
| tech-079, pt-075 | Technical Team, Generalization & validation | Product Team, Local innovation | Outcome of validating and generalizing an innovation, and credit for the discovery, sent by `tech:capability/product-team-innovation-intake` (stage 5 of `tech:journey/innovation-generalization-and-validation`) | Published message; two-way with "innovations discovered locally" |
| pt-111 | Product Team, SRE | Product Team, Product succession & continuity | Published vendor services and vendor failure notice (row already listed as still to be added in the continuity contract); the cartographer checks it against the existing rows | Published message |

## Domain map

None. Product Team domain-map open question 5 (incubation and failure criteria, pt-120) stays open as policy content. No open question of mine is closed by these items.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-053 | `pt-product-development` | `ontologies/product-team/knowledge-catalog/capabilities/imposed-change-assessment.md`, `specifications/imposed-change-assessment.feature`, `contracts/imposed-change-assessment.md` and `ontologies/product-team/tools/operations/imposed-change-assessment.yaml` | The new capability sits in Product engineering, which is Product Development's domain, so its entry, specification, contract and tool design are theirs (with mode ai-assisted, provider in-house, owner `pt:role/product-engineer`, which I supply above). I wrote none of them. Its contract is the one that `roadmap-prioritization` already refers to as its required input (precondition 3) |
| pt-053 | `pt-product-development` | `capabilities/change-impact-tracing.md`, `contracts/change-impact-tracing.md` | Replace "the Product engineering capability that replaces it is not yet named" with `pt:capability/imposed-change-assessment` (open question 1 in each) |
| pt-075, tech-079 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/capabilities/product-team-innovation-intake.md` and its contract, specification and tool design | Widen the capability to send the origin team the outcome and credit, used at stage 5 of `tech:journey/innovation-generalization-and-validation`; close open question 2 of `innovation-generalization`; no capability `innovation-outcome-reporting` |
| pt-076 | `tech-knowledge-engineering` | `tech:capability/semantic-model-registration` entry and contract | An offer from `pt:capability/innovation-sharing` (typed edge `triggers`), read as an offer and not an obligation |
| pt-111 | `pt-finance` | `capabilities/team-vendor-exit-planning.md` and its contract | Input from Product continuity planning when the team leaves a vendor after a failure notice; the team's consensus still decides whether exit planning starts; budget and purchasing limits do not change. `pt-finance` agreed option B in round 2 only as a needs-agreement point from me: I could not see an answer recorded |
| pt-111 | `pt-product-development` | `contracts/reliability-monitoring.md` | The vendor failure notice goes to Product continuity planning, which records it (guarantee 8 of the continuity contract) |
| pt-093 | `pt-finance` | `capabilities/r-d-fund-allocation.md`, `contracts/r-d-fund-allocation.md` | The R&D share committed to a trial once a profit share exists goes to Local innovation as well as Product roadmap & improvement; the cross-domain contract for the Team budget & P&L row is theirs |
| pt-059 | `pt-management` | `ontologies/product-team/domain-models/competency-questions.md`, review notes | Retest any competency question that cites `pt.undecided.product-receivers-readiness` as "who confirms" |
| pt-062 | `pt-product-ontology` | none | None; recorded for completeness: the operation is in my tool design only |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt-053 | The new capability's entry, specification, contract and tool design are in Product Development's subdomain (Product engineering); the final answer gives `pt-product-development` the mode and the `requires` edge and me only the owner, the stage-2 use and the `precedes` edge, so I did not write them. They are still to be written by `pt-product-development` |
| pt-059 | Which role holds the confirmation (Continuity steward or Portfolio steward) is a parked role question (R, pt-060); `pt.undecided.product-receivers-readiness` stays, now about the role only. Whether the receivers must agree is not recorded |
| pt-075 | The final answer says the journey's "outcome" is reworded but gives no wording; the wording above is a Proposal and needs the steward's confirmation |
| pt-076 | The answer says the edge is read as an offer; `graph.yaml` has no field for that, so the edge's description or `props.note` has to carry it (steward to choose) |
| pt-077 | The answer fixes the order (version recorded at approval, before publishing) but names no edge type; `precedes` between the two capabilities is my reading |
| pt-111 | The answer says that where the team leaves the vendor the plan "hands over" to `team-vendor-exit-planning` but names no edge type, so no graph row is written for it; the contract's related-capability row says it is to be applied only if the steward confirms the type (`triggers` is my reading) |
| pt-096 | The decision draws both rows; the sender of the second row ("feedback outcomes to customers") is `pt-customer-experience`'s subdomains. I only agree to the rows (done in round 2); the cartographer draws them |
| pt-112, pt-120 | Policy content (P), unanswered: the length of the on-call and access overlap, the form of a measurable intended result, and incubation and failure criteria |
| pt-012 | Policy content (P), unanswered: safeguard text for customer discovery research |
| pt-078 | First-named agent is `pt-product-ontology`; the reword to PE 2 and the graph change for Scope change modeling are theirs and the Product Team steward's |
| (checks) | I have no shell; `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run. The two new operations need `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` reassembled by `generate_tools.py`; `validate_tools.py` should be checked for the new input subdomains (`tech:subdomain/generalization-validation`, `tech:subdomain/reusable-frameworks-components`, both found in the Technical graph) |
