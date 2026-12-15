# tech-architecture-standards: round 4b findings

Proposals only; each rests on the recorded decision named in Source.

| Journey id | Stage | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- | --- |
| tech:journey/technical-standard-proposal | 4 | 2 | `ontologies/technical/domain-models/decisions-steward-survey.md`, Q-004 (hearing of binding teams sits in `standards-proposal-drafting`) | On stage 4 add `tech:capability/standards-proposal-drafting` (accountable role Standards proposer, already named). |
| tech:journey/technical-standard-proposal | 4 | 6 | Same file, Experimentation & Innovation 7 (binding teams comment on a draft without approving it) and Q-004 | Remove the gap ("No capability covers consulting Product Teams on a draft before submission; whether consultation is required is not decided."): both halves are settled. |
| tech:journey/ai-agent-requirements-proposal | 3 | 4 | Same file, Architecture & Standards 4 as amended (Agent requirements drafting drafts; AI agent standards proposal hands the draft to Technical standards, which submits it to Standards) | On stage 3 add `tech:capability/ai-agent-standards-proposal` before `mgmt:capability/technical-standards-approval`. As it stands, the journey goes from drafting to the decision with no hand-over through Technical standards. |
| tech:journey/ai-agent-requirements-proposal | 3 | 3 | Graph: `tech:capability/ai-agent-standards-proposal` owned_by `tech:role/standards-proposer` | On stage 3 add role `tech:role/standards-proposer`. |
| tech:journey/standards-exception-advice | 4 | 2 | `ontologies/management/domain-models/decisions-steward-survey.md`, mgmt-068 (the exceptions register is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling`) | On stage 4 add `mgmt:capability/standards-exception-and-non-conformance-handling` and its accountable role, so that the pattern of granted exceptions is read from that record. |
| tech:journey/standards-exception-advice | 4 | 6 | Same, mgmt-068 | Remove the gap ("No capability records exceptions granted so their pattern can inform a revision."). |
| tech:journey/reference-architecture-lifecycle | 6 | 2 | `ontologies/technical/domain-models/decisions-steward-survey.md`, Architecture & Standards 12 (Reference architecture publication withdraws a retired architecture, tells adopters from the register and revises or withdraws its observability pattern) | On stage 6 add `tech:capability/reference-architecture-publication`; its accountable role, Reference architect, is already named. Pattern catalog curation alone does not withdraw the architecture or notify adopters. |
| tech:journey/build-or-buy-decision | 5 | 6 | Same file, Architecture & Standards 7 (two records: Business Support's is authoritative on the licence; Component sourcing's holds the sourcing decision and points to it); also Team Management other 18 | Remove the gap ("Both teams have a licence-clearance record capability; whether they are one record or two is not stated."). |

Checked and not flagged:
- *Build-or-buy* stages 3 and 4: the gaps stay open. The domain map settles this only for a vendor every product depends on. It does not settle a component several products could embed, and the outside-buying limits are not yet defined.
- *Billing service sourcing* stage 6: no recorded decision states how Billing service configuration is split between Management and the Product Team, so the gap stays open.
- *Shared vendor reselection*: the stage order matches Architecture & Standards 13 and 15 (the new contract is signed before any switch-over).

No other findings: I consent to the rest.
