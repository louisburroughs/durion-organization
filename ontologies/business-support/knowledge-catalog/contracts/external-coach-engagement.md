---
id: bss:catalog/contract/external-coach-engagement
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/external-coach-engagement
graph_nodes: [bss:capability/external-coach-engagement]
sources: [bss:catalog/capability/external-coach-engagement, bss:catalog/specification/external-coach-engagement, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/contract/team-coaching, bss:catalog/contract/team-capacity-planning, bss:catalog/contract/consensus-decision-making, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 3)]
---

# External coach engagement: capability contract

Promises whoever has a coaching need that in-house coaching cannot meet that the need is scoped by a Durion role holder and handed to an outside coaching provider under contract, with the provider's terms translated at the edge; and promises every team that the engagement signs nothing, buys nothing by itself and arranges no outside mediator. It sits in Team & individual coaching. Written for `bss:journey/capacity-shortfall-response`, stage 4. The capability is a proposal; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The coaching need | What coaching is needed and why in-house coaching cannot meet it, for lack of capacity or of expertise (steward survey, Service Management 1). Only what the coached person has agreed may go to the provider (steward survey, Service Management 3) | Team & individual coaching, `bss:role/self-management-coach` (candidate), who starts the engagement (steward survey, Service Management 2). In the shortfall journey also the team's choice of remedy: Consensus decisions & escalation and Project management (Business Support Team), `bss:role/bss-work-coordinator`, who only coordinates; what the choice hands over is open (open question 8) | yes: it names the team or colleague to be coached | always |
| That a provider is under contract | That Business Support has bought an outside coaching provider from its own team budget (Team budget & profit-share allocation), within its limits, and that its contract has been routed through signature routing (steward survey, Service Management 1; Coaching & Advice 6) | Sourcing advice, Contract support (contract drafting and `bss:capability/signature-routing`) and the Business Support Team's own budget | no | always |
| The provider's terms | The provider's own terms, methods and wording | External party: Training & coaching providers (context map, section 3) | no | always |
| What the provider hands back | Process history only: the sessions held, and whether the coaching finished or not; never coaching content (steward survey, Service Management 3) | External party: Training & coaching providers | yes: it is about a named team or colleague | when the provider has coached |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The scoped need | The need as a Durion role holder scoped it for the provider, limited to what the coached person has agreed (steward survey, Service Management 3) | External party: Training & coaching providers; held in Team & individual coaching | yes |
| The provider's terms, translated | The provider's terms in Business Support's own terms | Team & individual coaching; the team or colleague coached | no |
| That outside coaching was given | Process history: the sessions held, and whether the coaching finished or not; never anything said (steward survey, Service Management 3) | Team & individual coaching. Open: when the engagement has ended (open question 6) | yes: it is about a named team or colleague |
| That the provider did not deliver | That the outside coaching was not given, so the matter returns to the choice of remedy (steward survey, Service Management 2) | Business Support Team, Consensus decisions & escalation (`bss:journey/capacity-shortfall-response`, stage 3) | no |

The purchase, the contract and its signature are **not** outputs of this capability.

## Preconditions

1. A coaching need cannot be met in house, for lack of capacity or of expertise (scenarios "A need that exceeds in-house coaching is scoped by a Durion role holder and handed to an outside coaching provider" and "Outside coaching may cover missing capacity, bought by Business Support from its own budget"; steward survey, Service Management 1). In the shortfall journey the Business Support Team has first chosen its remedy (journey map, stage 3; `bss:capability/consensus-decision-making`, `bss:capability/team-capacity-planning`).
2. The need has been scoped by a Durion role holder, and holds only what the coached person has agreed (same scenario; scenario "Only the coaching need the coached person has agreed goes to the outside coach"; graph, mode reason; steward survey, Service Management 3).
3. An outside coaching provider is under a contract routed through signature routing (`bss:capability/signature-routing`) and paid from Business Support's own team budget (Team budget & profit-share allocation), within its limits (scenario "Outside coaching may cover missing capacity, bought by Business Support from its own budget"; steward survey, Service Management 1). Made true outside this capability: sourcing advice, the purchase and the contract (`bss:capability/contract-drafting`, signed under `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`). The limit values are not defined.

## Guarantees

1. The need is handed to the outside coaching provider as a Durion role holder scoped it, and an outside coach works on it (scenario "A need that exceeds in-house coaching is scoped by a Durion role holder and handed to an outside coaching provider").
2. The provider's terms are translated at the edge and do not become Business Support's own terms (same scenario; context map, section 3).
3. The engagement signs nothing: the contract with the provider is signed under delegated authority within the limits, or by the Management Team above them (scenario "Engaging an outside coach signs no contract").
4. No outside mediator is arranged; a team that wants one is told it may buy one itself within its limits (scenario "An outside mediator is not arranged").
5. *Proposed.* The need is scoped and the terms are translated by a person; AI helps with paperwork only, chooses no provider and agrees no terms (scenario "A person scopes the need and AI only helps with paperwork").
6. Nothing that was said in an in-house Coaching & Advice engagement is passed on outside it beyond what the confidentiality wall lets cross (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). Only the coaching need the coached person has agreed goes to the provider, and only process history (sessions held, finished or not) comes back, never coaching content (scenarios "Only the coaching need the coached person has agreed goes to the outside coach" and "Only process history comes back from the outside coach"; steward survey, Service Management 3).
7. The Self-management coach starts the engagement; the Business Support work coordinator only coordinates (scenario "The Self-management coach starts the engagement and the work coordinator only coordinates"; steward survey, Service Management 2).
8. A provider that does not deliver returns the matter to the Business Support Team's choice of remedy (stage 3 of the shortfall journey), and the need is not recorded as met (scenario "A provider that does not deliver returns the matter to the choice of remedy"; steward survey, Service Management 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the need has not been scoped by a Durion role holder | `bss.not-ready.coaching-need-not-scoped` | Nothing is handed to a provider | The Self-management coach scopes the need |
| A hand-over is asked for and no outside coaching provider is under contract | `bss.not-ready.no-outside-coaching-provider-contracted` | Nothing is handed over; this capability contracts no provider itself | Sourcing advice, the purchase and the contract come first (other capabilities) |
| The engagement is asked to sign, or to stand for, the contract with the provider | `bss.not-permitted.signing-outside-signature-authority` (exists) | Nothing is signed | The contract goes to signature under delegated authority or to the Management Team |
| An outside mediator is asked for | `bss.declined.outside-mediator-not-arranged` | No mediator is arranged | The team buys one itself within its limits, or asks for conflict coaching |
| The provider does not deliver the coaching | `bss.provider-unavailable.outside-coaching-provider-not-delivered` | The need is not recorded as met (guarantee 8) | The matter returns to the Business Support Team's choice of remedy, stage 3 of the shortfall journey |
| *Proposed.* The fee or the contract must be tested against the outside-buying or signature limit | `bss.undecided.delegated-limit-values` (exists) | As that code states | Raises the open question |
| Something of the need beyond what the coached person has agreed, or anything said in coaching, is to be told to the provider, or the provider is to report back more than process history | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing beyond the agreed need goes to the provider, and nothing beyond process history comes back (guarantee 6) | Hands over only the agreed need; records only process history |
| *Proposed.* The confidentiality terms written into the provider's contract must be known | `bss.undecided.outside-coaching-confidentiality-terms` | Nothing said in coaching is passed to or from the provider | Raises the open question (open question 3) |
| Somebody outside the coaching asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, asks for the steps already taken |
| *Proposed.* It must be known whether the engagement has ended, or what may be kept of it | `bss.undecided.team-coaching-engagement-end` (exists) | Nothing said is recorded as an outcome | Raises the open question (open question 6) |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: precondition 3, guarantee 3; error `bss.not-permitted.signing-outside-signature-authority`.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6; errors `bss.not-permitted.coaching-content-behind-confidentiality-wall` and `bss.undecided.outside-coaching-confidentiality-terms`.
- `bss:catalog/policy/procurement-advice-is-advisory`: the sourcing advice that comes before precondition 3 decides nothing.
- Domain map, Decisions from review, "Does Business Support arrange outside professional mediators?": guarantee 4; error `bss.declined.outside-mediator-not-arranged`. Not a catalog entry of its own.
- Context map, section 3 (anti-corruption layer for every external party): guarantee 2. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `bss:journey/capacity-shortfall-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-decision-making` | precedes | `bss:capability/external-coach-engagement` | Stage 3, "Choice of remedy", before stage 4, "Reallocation or outside help" (journey map). Mere order: what the choice hands over is not recorded (open question 8), so not `requires` |
| `bss:capability/team-capacity-planning` | precedes | `bss:capability/external-coach-engagement` | Same stages; the capacity balance shows the shortfall the remedy answers (`bss:catalog/contract/team-capacity-planning`). Mere order |
| `bss:capability/external-coach-engagement` | parallel_with | `bss:capability/responsibility-allocation` | Both are in stage 4; reallocation and outside help are remedies beside each other and neither produces a precondition of the other |
| `bss:capability/external-coach-engagement` | parallel_with | `bss:capability/outside-counsel-engagement` | Both are in stage 4, outside help for different services; neither produces a precondition of the other |
| `bss:capability/external-coach-engagement` | requires | `bss:capability/signature-routing` | A provider is under a signed contract before the engagement: Business Support buys outside help through a purchase stage (sourcing advice, contract, signature routing) before the engagement (steward survey, Service Management 1) |
| `bss:capability/external-coach-engagement` | triggers | `bss:capability/consensus-decision-making` | A provider that does not deliver returns the matter to the choice of remedy, stage 3 (steward survey, Service Management 2) |

No edge to the capabilities of stages 1, 2 or 5 is reported: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/external-coach-engagement.md`](../capabilities/external-coach-engagement.md)
- Specification: [`../specifications/external-coach-engagement.feature`](../specifications/external-coach-engagement.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`../policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../policies/contract-signature-by-delegated-authority-or-the-management-team.md), [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, Scope decisions, "Buying services from outside" and "Contract signature"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" and "Does Business Support arrange outside professional mediators?".
- Cross-domain contracts it relies on: none exists, and none was written. The context-map row "Training & coaching providers | Team & individual coaching | external coaching | Two-way" is a link to an external party; no contract with an external party exists in this catalog (open question 7). No context-map row carries the remedy chosen in the Business Support Team's own Team Management to Team & individual coaching.

## Open questions

1. Closed (steward survey, Service Management 1): capacity as well as expertise (entry, open question 1).
2. Closed (steward survey, Service Management 1; Coaching & Advice 6): Business Support buys from its own team budget, within its limits (entry, open question 2).
3. Partly closed (steward survey, Service Management 3): only the agreed need goes, only process history comes back; the confidentiality terms in the provider's contract are not written (entry, open question 3).
4. Whether published service levels hold under an outside coach and whether teams are told (entry, open question 4).
5. Whose agreement an outside coach needs and who chooses the provider (entry, open question 5).
6. When the engagement ends and what is kept of it (entry, open question 6).
7. Whether a contract is written for an external-party row, and by which side (entry, open question 7).
8. What the choice of remedy hands to this capability; no context-map row links the Business Support Team's own Team Management with Team & individual coaching (entry, open question 8).
9. Closed (steward survey, Service Management 2): a provider that does not deliver returns the matter to the choice of remedy.
