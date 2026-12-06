---
id: tech:domain-model/review/adopter-fault-notification
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Warning adopters of a faulty packaged innovation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/adopter-fault-notification` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | When a faulty packaged innovation has been taken into the maintained reusable set as a shared component, does Adopter fault notification (Packaging & dissemination, stage 4) or Component advisory and withdrawal (Reusable frameworks & components, stage 5) warn the adopting teams, or both? Needs agreement from tech-architecture-standards. | The journey's stages (stages 4 and 5 both warn adopters) and the outcome of both capabilities' specifications. |
| `tech-experimentation-innovation-1` | Does Adopter fault notification cover faulty delivery tooling and ontology validation tooling, which tech:journey/delivery-tooling-fault-response (stage 3) and tech:journey/ontology-quality-tool-fault (stage 3) route to it although they are not packaged innovations? | A specification's outcome (this draft declines anything not a packaged innovation) and the stages of those two journeys. |
| `tech-experimentation-innovation-1` | Does a security-relevant fault in a packaged innovation also go to Business Support's Data Management & Security, and by what path (journey stage 4 gap)? | The journey's stages (a hand-over or a Business Support capability in stage 4) and the specification's outcome for security-relevant faults. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | pt:subdomain/product-engineering (or pt:subdomain/customer-support) | tech:subdomain/packaging-dissemination | An adopting team's report of a fault in a packaged innovation (journey stage 1 gap; pt:catalog/capability/incident-intake-and-reporting open question 10). |
| `tech-experimentation-innovation-1` | tech:subdomain/reusable-frameworks-components | tech:subdomain/packaging-dissemination | The adopting teams of a packaged innovation, from the one register (the only row between them runs the other way, 'reusable components'). |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | pt:subdomain/product-engineering | The adopter fault warning with guidance; the row 'packaged reusable assets' is not recorded as carrying it. |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | bss:subdomain/security-operations-incident-response | A security-relevant confirmed fault in a packaged innovation (journey stage 4 gap). |
| `tech-experimentation-innovation-1` | tech:subdomain/packaging-dissemination | tech:subdomain/reusable-frameworks-components | That a warning was issued and to which teams, so that stage 5 (correction or withdrawal) can follow; no row carries it. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-experimentation-innovation-1` | Whether any law or customer contract requires notice of a defect or vulnerability in software to those who use it, or to the customers of a product built on it. | US federal and the states involved (not listed); Canada federal and provincial | Statute or regulator guidance (for example consumer-protection or product-safety rules as they apply to software) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-experimentation-innovation-1` | tech:journey/adopter-fault-notification stage 1 uses pt:capability/incident-intake-and-reporting (Customer support) for an adopting team's report of a fault in a Technical Team asset, but that capability's description covers customer reports only (pt:catalog/capability/incident-intake-and-reporting open question 10; owner pt-customer-experience). Report, not resolved; would change the journey's stage 1 capability. |
| `tech-experimentation-innovation-1` | The graph relates re-testing and confirmation of the fault to Generalization & validation and the journey uses tech:capability/cross-context-validation in stage 2, but that capability's contract is about validating an innovation beyond its origin and states nothing about confirming a fault in an adopted one. Inside the Technical Team (same domain); would change no stage, only that capability's contract; park in the Technical domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-experimentation-innovation-1` | What the guidance in the warning says, and whether, or by when, an adopting team must act. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether a second notice follows once stage 5 releases a corrected or withdrawn component. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How teams that use a packaged innovation without a recorded adoption are reached (same gap as for component advisories and agent tooling). | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | No period for sending a warning, and what follows a warning later found wrong. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | The graph mode reason says 'a role holder approves the advice given' without naming the role; this draft takes the accountable Innovation disseminator. Who holds the role is a role question. | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Three near-identical undecided codes for adopters outside the register (component advisory, agent tooling, packaged innovation) and two for security referral are candidates for merging into one each. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Extend the 'Raised by' of tech.declined.vulnerability-handling-sits-in-security-operations to tech:catalog/contract/adopter-fault-notification; its meaning names Component advisory and withdrawal only. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
