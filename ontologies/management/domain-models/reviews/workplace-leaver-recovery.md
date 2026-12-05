---
id: mgmt:domain-model/review/workplace-leaver-recovery
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recovering technology from a leaver

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/workplace-leaver-recovery` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | At stage 4 of Recovering technology from a leaver, is Legal hold handling only a check whether a hold already placed covers the leaver's mailbox and chat, or can the departure itself lead to a new hold? | The specification's outcome and the stage: a check never waits on an approval; a new hold needs a request from Legal, Disputes & claims or Compliance and the Records manager's approval. |
| `bss-data-management-security-1` | Must the check for a legal hold come before access is revoked and accounts closed (stage 2) and before licences are released (stage 6), since either can destroy a mailbox or chat a hold covers? | The journey's stages (preservation would move before revocation, or stage 2 would require the check) and typed edges to Access revocation, Joiner and leaver setup and Renewal and licence tracking. Needs agreement from mgmt-shared-operations. |
| `bss-data-management-security-1` | Who may ask for a hold to be lifted: only the Legal domain (the graph), each requester for its own hold, or any of the three? | The specification's outcome for lifting (a scenario that declines a release asked for by another requester). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | mgmt:subdomain/workplace-technology-support | The notice to suspend disposal of workplace mail and chat a hold covers, and the notice that the hold is lifted (the graph edge records the carrying out of a hold there; no context-map row) |
| `bss-data-management-security-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/records-management-retention | The question whether a hold covers a departing person's mailbox and chat, and the holder's confirmation that disposal is suspended |
| `bss-data-management-security-1` | bss:subdomain/records-management-retention | mgmt:subdomain/workplace-technology-support | The published retention period for workplace mail and chat (already reported for Retention schedule management; same gap) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | When a duty to preserve records for litigation, a claim, a government inquiry or an audit arises, what it covers (including workplace mail and chat of a former employee) and what follows a failure to preserve | US federal; Delaware and the other US states involved (not listed) | Court rules and regulator guidance; none is in the RAG and no allow-listed host was searched for this run |
| `bss-data-management-security-1` | The same duty to preserve, and any difference for records held about a former employee | Canada federal and provinces | Court rules or regulator guidance; none is in the RAG |
| `bss-data-management-security-1` | Whether privacy law limits what a hold's scope may record about a named person, whether the person must be told, and how long the hold record itself is kept | US states involved (not listed); Canada federal (PIPEDA) and provinces | Regulator guidance (for example the Office of the Privacy Commissioner of Canada; state privacy regulators) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Journey order against the hold decision: mgmt:journey/workplace-leaver-recovery puts revocation of access and joiner-and-leaver setup (stage 2) before preservation of mailbox and chat (stage 4), while the decision 'How far do legal holds and the retention schedule reach?' makes Workplace technology & support carry out a hold on workplace mail and chat. If closing an account removes the mailbox, the hold cannot be carried out. Would change the journey's stages; put to the steward. Files: ontologies/management/domain-models/journey-map.md and ontologies/business-support/domain-models/domain-map.md. Needs agreement from mgmt-shared-operations. |
| `bss-data-management-security-1` | Graph against decision on lifting: the Business Support graph records requests 'for a hold and for its lifting' for the Legal domain only, while bss:journey/legal-hold names the Disputes and claims coordinator and the Compliance officer at the lifting stage. Would change a specification's outcome (who may ask for release); put to the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | No context-map row between Records management & retention and Workplace technology & support for hold notices, checks and confirmations; the decision that the holder carries a hold out implies one. Needs agreement from mgmt-shared-operations. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | How a holder confirms it has suspended disposal, and how a hold is extended to new holders or record kinds (gaps in bss:journey/legal-hold, stages 4 and 5). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Cross-domain contracts for the three 'Legal hold requests' rows (Regulatory & compliance advisory, Disputes & claims, Compliance into Records management & retention) were not written: this journey makes no request, and which side owns what is exposed (the requester's request, or the hold service) is not decided. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The decision names the Legal domain as a requester; the context-map row names Regulatory & compliance advisory only. Whether Contract support or Intellectual property support may ask directly is not recorded. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What a hold's scope records about a named person, who may read it and whether the person is told: no privacy requirement is published (Privacy & data protection, same domain). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether more than the Records manager's approval is needed to place or lift a hold (for example the requester confirming the scope). A role question. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | The existing policy retention-schedule-and-legal-holds-reach-everything says who may request a hold is 'not yet a catalog entry'; it now is (bss:catalog/policy/who-may-request-a-legal-hold). That line was not edited, to keep to this run's own files. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
