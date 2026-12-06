---
id: bss:domain-model/review/quarterly-tmlu-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Quarterly TMLU review

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/quarterly-tmlu-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | In the quarterly review, who may ask for a member's individual coaching when the review shows a self-management need: only the member, or also the team or its TMLU steward on the member's behalf, and with what agreement of the member? | The outcome of bss:catalog/specification/individual-management-coaching (who starts it) and how stage 4 of bss:journey/quarterly-tmlu-review begins |
| `bss-coaching-mediation-1` | What interval do the TMLU procedures set for a TMLU review (the domain map and operating model say 'quarterly'; no procedure records it), and may TMLU facilitation hold a team's review dates to send reminders? | The trigger and stage 1 of bss:journey/quarterly-tmlu-review, and whether the reminder outcome can be specified for bss:capability/quarterly-tmlu-review-facilitation |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | tech:subdomain/responsibilities-tmlus | Support with a Technical Team member's TMLU review (bss:journey/quarterly-tmlu-review stage 2; tech:journey/tmlu-review-cycle stages 1 and 2) |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | bss:subdomain/responsibilities-tmlus | Support with a Business Support Team member's own TMLU review (bss:journey/quarterly-tmlu-review stage 2) |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | mgmt (Management Team member's TMLU) | Periodic review support for a Management Team member's TMLU (mgmt:journey/mgmt-member-tmlu stage 4); no row and Management TMLUs not ratified |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether a TMLU review, or a facilitator's note of one, is an employment or performance record, and what must be kept or disclosed of it | US federal and the states where members work (not listed); Canada by province | Federal and state employment-records statutes and regulator guidance; provincial employment standards |
| `bss-coaching-mediation-1` | Limits on giving a member's TMLU or coaching content to AI for preparation, and law on AI use in employment matters | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (for example the EEOC) and state AI-in-employment statutes; Canadian privacy commissioner guidance |
| `bss-coaching-mediation-1` | Whether a coach's confidentiality has limits in law, for example a reporting duty for something raised in coaching | US federal and the states involved (not listed); Canada | Statutes and regulator guidance; coaching ethics codes (International Coaching Federation) as practice, not law |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The Business Support domain map names 'the quarterly reviews' in TMLU facilitation, while pt:catalog/contract/tmlu-review (pt.undecided.tmlu-review-interval-not-set) and the Technical Team's journey map (tech:journey/tmlu-review-cycle, stage 1 gap) treat the review interval as set by Governance's TMLU procedures and not recorded. Not resolved; needs agreement from mgmt-strategy-governance. |
| `bss-coaching-mediation-1` | The context map carries TMLU facilitation ('TMLU negotiation & reviews') to Product Teams only, while bss:journey/quarterly-tmlu-review stage 2, tech:journey/tmlu-review-cycle and mgmt:journey/mgmt-member-tmlu use quarterly review facilitation for the Technical, Business Support and Management Teams (already raised in ontologies/technical/domain-models/reviews/member-advancement.md). |

## Found while applying the notes

- shared term not in a glossary (bss-coaching-mediation-1): Team Member Letter of Understanding (TMLU) (pt)

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The cross-domain contract tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews exposes negotiation only; review support crosses the same row and should be added to its Exposed table before an event is emitted. Not edited in this run. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The existing codes bss.undecided.tmlu-facilitation-note-content, bss.undecided.tmlu-facilitation-of-own-team and bss.undecided.tmlu-facilitation-for-team-without-link were worded for a negotiation and are now raised for a review; their meaning should be widened to all TMLU facilitation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether, and in what words, the TMLU facilitator may suggest coaching to a member or team without passing on anything of the review. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | When an individual coaching engagement ends and what may be kept of it, and whether the fact of coaching may be told to the colleague's team ('agreed outcomes' undefined). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Individual coaching for Technical Team members (a different 'coaching' row), Management Team members (no coaching row) and Business Support Team members (coach and colleague in one team) is not covered. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether requests for individual and team coaching go through pt:capability/facilitation-and-mediation-requests or through Service request intake, or straight to the coach. | ontologies/product-team/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Realization of both tool designs left not_decided for the Technical Team's Component sourcing proposal. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
