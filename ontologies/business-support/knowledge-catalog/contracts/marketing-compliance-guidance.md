---
id: bss:catalog/contract/marketing-compliance-guidance
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/marketing-compliance-guidance
graph_nodes: [bss:capability/marketing-compliance-guidance]
sources: [bss:catalog/capability/marketing-compliance-guidance, bss:catalog/specification/marketing-compliance-guidance, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/contract/legal-constraint-explanation, bss:catalog/contract/privacy-requirements-publication, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8), ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-097), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-11), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-041, mgmt3-054, E-01)]
---

# Marketing compliance guidance: capability contract

Promises Product Teams and the Management Team that the shared marketing methods and templates carry the advertising, consent and privacy constraints Legal has explained and Privacy & data protection has published, each built in only with the Marketing methods steward's approval and, when new or changed, confirmed by Privacy & data protection and Regulatory & compliance advisory, so that their own marketing starts from a compliant pattern. Nothing is published until this check passes. It sits in Marketing methods & training. It states no law of its own and approves no team's marketing.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Drafted or published method or template | The marketing method or template the constraints are built into | Marketing methods & training (Marketing method library, Marketing template provision, Market and competitor research methods; same subdomain) | no | always |
| Explained legal constraints for marketing | Which advertising and marketing-consent constraints apply, and why, as Legal explained them | Regulatory & compliance advisory (`bss:capability/legal-constraint-explanation`), on request, on the widened row "Regulatory & compliance advisory → Marketing methods & training: explained constraints (on request) and confirmation of new or changed constraints" (third open register, bss3-041) | no | when legal constraints are built in |
| Published privacy requirements | The privacy requirements that bear on marketing, as published | Privacy & data protection (`bss:capability/privacy-requirements-publication`), as a published constraint on the widened row "Privacy & data protection → Marketing methods & training: published privacy requirements; the Privacy officer's help on request; confirmation of new or changed constraints"; a new or changed requirement travels on `bss:event/privacy-requirements-publication/privacy-requirements-published`, with no separate hand-over message (third open register, bss3-041) | no | when privacy constraints are built in |
| Changed marketing obligations | That an advertising, consent or privacy obligation affecting marketing has changed, as recorded in the published obligations register | Compliance (Management Team), the published obligations register read directly, on the row "Compliance to Marketing methods & training"; a new register version arrives as `mgmt:event/obligations-register-publication/register-version-published` (Q-097, second confirmation cycle, 10 December 2026; Legal 14; `bss:journey/marketing-rule-change-update`, stage 1). Regulatory & compliance advisory explains a change only on request (Legal 6) | no | after a change in marketing rules |
| Confirmation of privacy constraints | That the privacy constraints built in carry the published requirements correctly | Privacy & data protection (candidate role `bss:role/privacy-officer`; Marketing & Analytics Enablement 2), on the context-map row "confirmation of new or changed constraints" | no | when a privacy constraint is new or changed; not for constraints already confirmed |
| Confirmation of advertising and consent constraints | That the advertising and consent constraints built in carry Legal's explanation correctly | Regulatory & compliance advisory (candidate role `bss:role/regulatory-advisor`; Marketing & Analytics Enablement 2), on the context-map row "confirmation of new or changed constraints" | no | when an advertising or consent constraint is new or changed; not for constraints already confirmed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Constraints proposed for a method or template | The constraints drafted into a method or template, with the explanation or published requirement each rests on | Marketing methods steward | no |
| Method or template with approved constraints | A method or template carrying the approved constraints: its check has passed and it may be published | Marketing methods & training (Marketing method library; Marketing template provision) | no |
| Affected methods and templates | Which published methods and templates carry a constraint that changed | Marketing methods steward. Open: no register links them to obligations (entry, open question 4) | no |
| Superseded-constraint flag | That an affected published method or template carries a superseded constraint, until its update is approved | Marketing methods & training (Marketing method library; Marketing template provision), which shows it to the teams using them on the row "marketing methods, templates, training", Out to the team (Marketing & Analytics Enablement 3) | no |

## Preconditions

1. One of the entry's starting events has occurred and the method or template exists in Marketing methods & training (entry, "Starts when").
2. For legal constraints: Regulatory & compliance advisory has explained the constraints that apply (scenario "Constraints explained by Legal are built into a method or template"; graph `relates_to`, "source of the legal constraints").
3. For privacy constraints: Privacy & data protection has published the requirements (scenario "Privacy requirements are carried as published"; `bss:catalog/policy/privacy-requirements-published-once-for-every-team`, point 3).
4. For building in or updating: constraints that are new or changed have been confirmed, the privacy ones by Privacy & data protection and the advertising and consent ones by Regulatory & compliance advisory, and the Marketing methods steward has approved the constraints (scenarios "Constraints explained by Legal are built into a method or template", "New or changed constraints are confirmed before they are approved" and "Affected methods and templates are flagged and updated after a change in marketing rules"; graph mode, candidate; Marketing & Analytics Enablement 2).
5. For an update after a change: the change has been identified from the published obligations register and, where needed, Legal has explained the changed obligations on request (scenario "Affected methods and templates are flagged and updated after a change in marketing rules"; `bss:journey/marketing-rule-change-update`, stage 1 before stages 2 and 3).

## Guarantees

1. Once approved, the method or template carries the constraints Legal explained, and states no legal constraint Legal has not explained (scenario "Constraints explained by Legal are built into a method or template").
2. Published privacy requirements are carried as they are; Marketing methods & training keeps no version of its own (scenario "Privacy requirements are carried as published").
3. Constraints that are not approved are never carried into what teams pick up; the method or template stays as last approved (scenario "Constraints that are not approved are not carried into a published method or template").
4. Business Support approves none of a team's own marketing; the team starts from the constraints already in the methods and templates, checks its own material using this guidance, and the marketing stays its own (scenario "A team's own marketing is not approved by Business Support"; Marketing & Analytics Enablement 8).
5. After a change in marketing rules, an affected method or template stays available, flagged as carrying a superseded constraint, until the update is approved, and then carries the changed constraints; teams using it are told and each re-checks its own material (scenario "Affected methods and templates are flagged and updated after a change in marketing rules"; Marketing & Analytics Enablement 3).
6. A new or changed method or template is published only after this check has passed; an unchecked or failed one is not published (scenario "A method or template whose check has not passed is not published"; Marketing & Analytics Enablement 1).
7. Reusing constraints already confirmed needs no second confirmation (scenario "Constraints already confirmed are reused without a second confirmation"; Marketing & Analytics Enablement 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Legal constraints are to be built in and Regulatory & compliance advisory has explained none for the matter | `bss.not-ready.marketing-constraints-not-explained` | Nothing is built in on a guess | Asks Regulatory & compliance advisory for the explanation, then starts again |
| Privacy constraints are to be built in and no published privacy requirement covers the matter | `bss.not-found.no-privacy-requirement-published` | Nothing is stated as a privacy requirement | Raises the need with the Privacy officer |
| Built-in constraints are relied on, or a method or template is to be published, and the Marketing methods steward has not approved them (the check has not passed) | `bss.not-ready.marketing-constraints-not-approved` | The method or template is not published; it stays as last approved | Takes the constraints to approval |
| New or changed constraints are to be approved and Privacy & data protection or Regulatory & compliance advisory has not confirmed them | `bss.not-ready.marketing-constraints-not-confirmed` | Nothing is approved or published | Asks the Privacy officer or the Regulatory advisor to confirm, then proposes again |
| The Marketing methods steward declines the proposed constraints | `bss.declined.marketing-constraints-not-accepted` | The proposal does not stand; what was published stays | Changes the proposal and proposes it again |
| Business Support is asked to approve or check a team's own campaign or material | `bss.declined.team-marketing-not-approved-by-business-support` | The team's marketing stays its own; the methods and templates are unchanged | Produces its material from the methods and templates; for a plan it wants to know is legally possible, may ask Regulatory & compliance advisory for compliant-path design |
| Business Support is asked to produce a team's marketing | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods and templates | Produces its own marketing with them |
| The affected methods and templates are to be found after a change and no register links them to obligations | `bss.undecided.marketing-obligations-register` | No method or template is marked affected on a guess | Stops and raises the open question (entry, open question 4) |
| A constraint depends on the US state, or on whether Canada is in scope, and the jurisdictions are not recorded | `bss.undecided.marketing-rule-jurisdictions` | The constraint names the open point; no state or country is chosen | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: precondition 3, guarantee 2, error `bss.not-found.no-privacy-requirement-published`.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2 (the legal constraints come through Legal, where the advice is given); error `bss.not-ready.marketing-constraints-not-explained`.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4, errors `bss.declined.team-marketing-not-approved-by-business-support` and `bss.declined.marketing-and-analysis-stay-with-team`.
- Guarantee 4 also rests on the Business Support context map, design principle 2 ("Enable, don't gate"); no policy entry states it yet.
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 1 (guarantee 6), 2 (precondition 4, guarantee 7, error `bss.not-ready.marketing-constraints-not-confirmed`), 3 (guarantee 5) and 8 (guarantee 4).

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/marketing-template-provision` | precedes | `bss:capability/marketing-compliance-guidance` | Stage 2 (drafting) before stage 3 |
| `bss:capability/marketing-compliance-guidance` | parallel_with | `bss:capability/legal-constraint-explanation` | Both at stage 3. The explanation is the source of the legal constraints (precondition 2); it now crosses on the widened row (bss3-041). The edge stays `parallel_with` as in the graph: Legal explains only on request, so the check does not always wait for it |
| `bss:capability/marketing-compliance-guidance` | parallel_with | `bss:capability/privacy-requirements-publication` | Both at stage 3. The published requirements are the source of the privacy constraints (precondition 3); they now cross on the widened row (bss3-041). The edge stays `parallel_with` as in the graph: kept `parallel_with` (fourth open register, bss4-052), because the privacy requirements are needed only when a method or template touches personal data, and precondition 3 enforces that case |
| `bss:capability/marketing-compliance-guidance` | precedes | `mgmt:capability/brand-usage-rules` | Stage 3 before stage 4; order only |
| `bss:capability/marketing-method-library` | requires | `bss:capability/marketing-compliance-guidance` | Publication (stage 5) waits for this check to pass (guarantee 6; Marketing & Analytics Enablement 1). Replaces the graph's `precedes` from this capability to the library; not yet in the graph |
| `bss:capability/marketing-template-provision` | requires | `bss:capability/marketing-compliance-guidance` | A template is published at stage 5 by its own capability only after this check passes (Marketing & Analytics Enablement 1 and 5). Not yet in the graph |
| `pt:capability/marketing-material-compliance-check` (new, proposed id) | requires | `bss:capability/marketing-compliance-guidance` | The team's own check of its material uses this guidance (Marketing & Analytics Enablement 8). Not yet in the Product Team graph; needs agreement from `pt-go-to-market` |
| `bss:capability/marketing-compliance-guidance` | precedes | `pt:capability/marketing-materials-production` | Stage 3 before use by teams (stage 6). In `pt:journey/marketing-campaign` both sit at stage 3 (entry, open question 8) |

## Links

- Capability entry: [`../capabilities/marketing-compliance-guidance.md`](../capabilities/marketing-compliance-guidance.md)
- Specification: [`../specifications/marketing-compliance-guidance.feature`](../specifications/marketing-compliance-guidance.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: none of its own. The obligations register is read directly from Compliance on the row "Compliance to Marketing methods & training" (Q-097); the tool design's consumed event cites `mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations`, which names the register's direct readers (option B of mgmt3-054; option A, a contract of its own, also has every consent, and which one is chosen is a point to confirm). Legal's explained constraints and the published privacy requirements cross on the two widened Business Support rows (bss3-041); no separate hand-over message and no contract is written for them.

## Open questions

1. Settled (third open register, bss3-041, 10 December 2026): Legal's explained constraints reach this subdomain on request, and the published privacy requirements as a published constraint with the Privacy officer's help on request, on the two existing rows, widened; no new row and no separate hand-over message. The privacy half travels on `bss:event/privacy-requirements-publication/privacy-requirements-published`. `bss.undecided.privacy-requirements-handover-message` is no longer raised here and is narrowed so that it no longer covers Marketing methods & training. The two edges are kept `parallel_with` (fourth open register, bss4-052): Legal's explanation and the privacy requirements are each needed only sometimes, and preconditions 2 and 3 enforce the dependency when it applies.
2. The confirmations from Privacy & data protection and Regulatory & compliance advisory (decided, Marketing & Analytics Enablement 2) now cross on the Business Support context-map rows "confirmation of new or changed constraints"; no cross-domain contract is written for them yet (entry, open question 3).
3. The missing register linking methods and templates to obligations (entry, open question 4).
4. Settled (Marketing & Analytics Enablement 3 and 5): teams using a flagged or updated method or template are told on the published-once row "Marketing methods & training | marketing methods, templates, training | Out to the team" (Business Support map, Product Teams and Management Team; Product Team map, Marketing; Management map, Brand & corporate communications), through the cross-domain contracts that realize it; each team re-checks its own material. `bss.undecided.template-update-notice-to-teams` is retired (second open register, points confirmed, point 16; reading confirmed by The Board, second confirmation cycle, C-11 item 6).
5. Settled (Q-097, second confirmation cycle, 10 December 2026): a changed marketing obligation reaches this subdomain because it reads Compliance's published obligations register directly, on a new row "Compliance to Marketing methods & training", as People-practice training & materials does (People Enablement 3; Legal 14); Regulatory & compliance advisory explains only on request (Legal 6), with no second channel through it. `bss.undecided.obligation-view-handover-message` is no longer raised here; the answer covers only Marketing methods & training's part of that code. Whether the row gets a cross-domain contract of its own: either option has every consent (third open register, mgmt3-054): A, its own contract `compliance-to-marketing-methods-training-marketing-obligations`; B, keep citing the shared contract, which then names the "Marketing obligations" output. This contract follows B until the choice is confirmed (FINAL-SET section 9, point 12); under A only the consumed event's contract id changes.
6. Which US states, and whether Canada, the constraints must cover (entry, open question 7). The Board parked the list of states and provinces (third open register, E-01), so federal-only answers stand and state and provincial law is not checked.
7. The Product Team capability that checks a team's own material (decided, Marketing & Analytics Enablement 8) is not yet in the Product Team graph (entry, open question 8).
