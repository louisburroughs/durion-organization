---
id: tech:domain-model/review/graduate-intake
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Bringing graduate hires into the Technical Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/graduate-intake` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | Is feedback to a university or research partner about how its graduates fared given at all, and if so does it belong to Research partnership coordination (Experimentation & Innovation, Technology researcher) or to Talent Development (where the facts about graduates are held)? The journey uses this capability in stage 4 while its own gap says no capability covers it; the capability's graph description is about shared research questions and experiments, not people. | Stage 4 of tech:journey/graduate-intake (kept, removed, or given a new capability), the owner of that work, and whether this capability's specification gains a feedback scenario. Needs agreement from tech-talent-development. |
| `tech-experimentation-innovation-1` | Does a research partnership count as a strategic partnership that needs the Management Team's agreement before it is taken up? | Stage 2 of tech:journey/research-partnership and precondition and first-scenario outcome of this capability's specification (a partnership could not be recorded before the agreement). Needs agreement from mgmt-strategy-governance. |
| `tech-experimentation-innovation-1` | Must a research agreement exist before anything is shared with a partner or a joint experiment starts, and does every partnership need one? | Precondition 3 of the contract and the specification's outcome for sharing and joint experiments; the order of stages 3 and 4 of tech:journey/research-partnership. Needs agreement from the Business Support legal domain agent. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | tech:subdomain/onboarding-capability-assessment (Talent Development) | tech:subdomain/technology-research-experiments (Research partnership coordination), and on to external party: universities & research community | How graduates from a university or research partner have fared (tech:journey/graduate-intake, stage 4). No row links the two subdomains for this, and the external-party row 'graduate hires' runs into the Technical Team only. |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | Contract support (Business Support Team) | The request for a research agreement, and the agreement back (tech:journey/research-partnership, stage 3). The Technical and Business Support context maps have no row between the Technical Team and Contract support. |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-research-experiments | Strategy (Management Team) | A proposed research partnership put for alignment with strategic partnerships, and the answer back (tech:journey/research-partnership, stage 2). The only Management row into this subdomain carries 'technical priorities'. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | What an employer may tell a university or research body about how a named graduate it employs has fared, and what a university may ask or tell an employer about a former student. | US federal, then the states involved (not listed); Canada federal and provincial | regulator guidance on employee and student records privacy |
| `tech-experimentation-innovation-1` | Who owns the results and intellectual property of research done jointly by a company and a university, and what a research agreement with a university normally has to settle. | US federal and state (Delaware for the entity; the partner's state not known); Canada federal and provincial | statute or regulator guidance; standards-body or university-association model agreements (as evidence only) |
| `tech-experimentation-innovation-1` | Whether trade or export rules bear on sharing technical material or data with a research partner, in particular one outside the US. | US federal; Canada federal; any other country a partner is in | regulator guidance |
| `tech-experimentation-innovation-1` | Which privacy rules bear on holding the contact facts of a partner's people (the counterpart at a research partner). | US federal and the states involved (not listed); Canada federal and provincial; the EU or UK if a partner is there | regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | tech:journey/graduate-intake stage 4 uses tech:capability/research-partnership-coordination for 'Feedback to the university or research partner', while the same stage's gap says no capability covers it, and the Talent Development entry (ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md, open question 5) and the review note ontologies/management/domain-models/reviews/technical-team-placement.md treat the feedback as coming from Onboarding & capability assessment. Two domains of the Technical Team (Experimentation & Innovation, Talent Development) could each be read as holding it; not resolved here. Its answer would change the journey's stage 4 and the capability that carries it. |
| `tech-experimentation-innovation-1` | The Technical journey map (Running a research partnership, stage 2) sends a research partnership to Strategic partnership planning (Management Team), while the Management domain map (Decisions from review) records that running a strategic partner once a partnership is agreed is out of scope for now, and no context-map row in either team's map links Technology research & experiments to Strategy for partnerships. Files: ontologies/technical/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md. Its answer would change a journey's stages (tech:journey/research-partnership, stage 2). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | No cross-domain contract was written for the external-party row 'Universities & research community / Technology research & experiments / research partnerships / Two-way': everything the row carries (what is shared, ownership, data) is open, and no cross-domain contract with an external party exists yet as a precedent. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The contract lists no policy by catalog id under 'Rules enforced', to avoid a governed_by edge nobody decided. If the steward wants tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1, nothing in production) to govern this capability, add the governed_by edge and cite the id there. A team-wide catalog entry for 'the Technical Team runs nothing in production' does not exist. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a research partner's people may work in the Technical Team's sandboxes, on what terms, and with which data (already listed as not settled in the sandbox policy). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Publication of shared results and its review; what closes or renews a partnership; what happens when a partner withdraws. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | What 'the research community' includes, and where a body that is both a vendor and a research body connects. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a partnership may involve payment either way (sponsored research, grants) and through which budget; nothing is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The graph's secondary mode (AI-assisted preparation of material and follow-ups) has no operation, because a human-only capability allows no AI agent caller; where that preparation is done and recorded is not stated. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | tech.undecided.graduate-source-exchange-not-defined is reused from Graduate intake; its 'Raised by' in errors.md should gain tech:catalog/contract/research-partnership-coordination, or the vocabulary's steward may prefer a separate code. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No edge to another capability of tech:journey/graduate-intake is reported: the only basis would be the order of stage 3 and stage 4, and stage 4 is itself undecided. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How Research partnership coordination and Research agenda setting relate in stage 1 of the partnership journey (question first or partner first); what a partnership record holds and for how long. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Role question: who holds the Technology researcher role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
