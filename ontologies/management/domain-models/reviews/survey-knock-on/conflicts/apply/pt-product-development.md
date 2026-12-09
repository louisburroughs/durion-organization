---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Apply: pt-product-development (conflicts 14 and 24)

All files are in `ontologies/product-team/`. Each entry changed has `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict <n>)` added to its sources and keeps `status: draft`.

## Changed

| Conflict | File | Change |
| --- | --- | --- |
| 14 | `knowledge-catalog/capabilities/release-deployment.md` | Exceptions: a switch-over release needs two acts, the team's recorded consensus to switch (A&S 15) and the Product engineer's approval to deploy (PD 9); approval cannot override a consensus not to switch; no Technical, Procurement or Standards approval. "Starts when" names both. |
| 14 | `knowledge-catalog/specifications/release-deployment.feature` | The switch-over scenario now has both givens; four scenarios added (no consensus, no approval, approval does not override a consensus not to switch, no outside approval). |
| 14 | `knowledge-catalog/contracts/release-deployment.md` | New input (recorded consensus to switch), precondition 3, guarantee 8, new error row. |
| 14 | `tools/operations/release-deployment.yaml` | `check-release-ready` and `publish-release-to-production` take the consensus input, precondition 3, guarantee 8 and the new error code. |
| 24 | `knowledge-catalog/capabilities/usability-testing.md` | Session material: Product Team's own product research repository, held by Product design & UX, consent, restricted access, only aggregates leave, retention under Records management & retention's schedule; never a sandbox, shared, central or Technical Team store. |
| 24 | `knowledge-catalog/specifications/usability-testing.feature` | Storage scenario reworded; two scenarios added (only aggregates leave; no shared, central or Technical Team store). |
| 24 | `knowledge-catalog/contracts/usability-testing.md` | Input row and guarantee 5 reworded to match. |
| 24 | `tools/operations/usability-testing.yaml` | Note on the session-material input reworded to match. |

## Graph changes needed

None.

## Error codes needed

| Conflict | Code | Where used |
| --- | --- | --- |
| 14 | `pt.not-ready.switch-over-consensus-not-recorded` (a switch-over release is asked for and the team has not recorded its consensus to switch; nothing is deployed as a switch-over) | `contracts/release-deployment.md`, `tools/operations/release-deployment.yaml` |

## Context-map links implied

| Conflict | Link | Change |
| --- | --- | --- |
| 14 | Technical Team's row on the switch-over | Should read "each team agrees its switch-over by consensus; its release is approved under Product Development 9" (needs agreement from `tech-architecture-standards`). |
| 14 | Product Team context map, Product Development row of the switch-over decision | State both acts: the team's recorded consensus, then the Product engineer's approval. No new link or redraw. |

## Domain map

| Conflict | Change |
| --- | --- |
| 24 | Product Development domain map: reword the usability-material wording (PD 15) to the product research repository held by Product design & UX, retention under the Data Management & Security schedule. |

## Other domains' files

| Conflict | File or domain | Change |
| --- | --- | --- |
| 14 | Technical Team context map and A&S 15 wording (`tech-architecture-standards`) | Row as above. |
| 24 | GTM 19 wording (`pt-go-to-market`) | "In the Product Team's own store, owned by Product design & UX". |
| 24 | `research-privacy-safeguards` (`pt-product-ontology`) | Names the store once. |
| 24 | Records management & retention (`bss-data-management-security`) | Holds the retention schedule for usability material. |

## Open points

| Conflict | Point |
| --- | --- |
| 24 | The retention period for session material is not recorded; it is Data Management & Security's schedule. Also open as before: the participant states, which law depends on. |
| 14 | The tool input "The team's recorded consensus to switch" uses `pt:domain/management` as its source because no subdomain id was named; the cartographer or knowledge steward should confirm the right subdomain (Consensus decisions & escalation is the likely one). |
