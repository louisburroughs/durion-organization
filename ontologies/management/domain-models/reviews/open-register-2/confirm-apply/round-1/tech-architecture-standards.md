---
id: mgmt:review/open-register-2-confirm-round-1-tech-architecture-standards
status: draft
owner: tech-architecture-standards
---

# Round 1: `tech-architecture-standards`

Brief: [`../ROUND-1.md`](../ROUND-1.md). Register: [`../QUESTIONS.md`](../QUESTIONS.md). The T items that name this agent are Q-004, Q-119, Q-122 and Q-123. Of Q-014, Q-047, Q-126 and Q-130, only Q-126 covers codes in this domain. Q-058 also names this agent, but it is a B item and outside this round; a one-line position is given at the end for the record only.

Decisions checked: `ontologies/technical/domain-models/decisions-steward-survey.md` (Architecture & Standards 3, 4, 9, 10; AI & Agent Engineering 3; Experimentation & Innovation 7), `ontologies/management/domain-models/decisions-steward-survey.md` (Shared Operations 2), `../../CONFIRMATIONS.md` (points 15, 16, 17) and `../../FINAL-SET.md` (tech-048, tech2-028, tech2-029, tech2-034). Files read for the current state: the graph edge `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation` and the `uses` edges of `tech:journey/mcp-generator-release` (`ontologies/technical/knowledge-graph/graph.yaml`); the contracts `mcp-tool-catalog-generation.md`, `security-policy-incorporation.md`, `standards-proposal-drafting.md`, `ai-agent-standards-proposal.md`, `backup-and-recovery-requirements-proposal.md` and `standards-publication-and-guidance.md`; the tool designs `standard-billing-integration.yaml`, `component-maintenance-and-release.yaml` and `standards-proposal-drafting.yaml`; and the Product Team tool design `billing-integration-operation.yaml`, which consumes `billing-integration-released`.

## Q-004 [T, Tech]: `tech.undecided.standards-consultation-before-submission`

**Answer:** options (a) and (b). I do not choose (c).

All three capabilities sit in Technical standards (graph `part_of tech:subdomain/technical-standards`). The substance is decided:

- Shared Operations 2: binding teams are heard through the Technical Team's proposal, with no separate Standards consultation.
- Experimentation & Innovation 7: binding teams comment on a draft without approving it.
- Architecture & Standards 4 (amended): Technical standards submits the specialist proposals.
- tech2-034: the hearing is checked in `standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`).

Exact changes:

1. `ai-agent-standards-proposal`: remove the error row (contract, line 81) and the entry in the tool design's `errors` list. Restate entry open question 4 as settled, citing the four records above.
2. `backup-and-recovery-requirements-proposal`: the same (contract line 83, tool design, entry open question 5).
3. `standards-publication-and-guidance`: remove the error row (contract line 88) and the tool design's `errors` entry. Restate entry open question 3 as settled: a draft may be shown to the teams it would bind, they comment without approving, and the existing guarantee that a proposal shown is marked as advice covers it.
4. Then the steward retires the code in `errors.md` with "no replacement code; the hearing is checked in `standards-proposal-drafting` (`tech.not-ready.binding-teams-not-heard`)". The competency questions that cite it get a retest flag (mgmt-099 rule).

Why not (c): it would put the hearing condition in capabilities that do not hold the hearing, and it would duplicate a check that already blocks submission in one place. `tech-knowledge-engineering` gives the same reading in its round 1 file.

What would change my mind: a Board reading of CONFIRMATIONS point 15 that requires a replacement code wherever the old one was cited, or a decision that moves the hearing out of `standards-proposal-drafting`.

## Q-119 [T, Tech]: generator permission-mapping check, edge and journey stage

**Answer (Proposal):** remove the edge and do not redraw it. Do not make it `requires`.

1. **Remove** the edge `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation`. It now states the wrong order. Under AI & Agent Engineering 3, the generator version is tested *against* an approved permission-mapping standard. The policy must therefore be carried into a proposed standard, and Standards must approve it, *before* the test, not after the build.
2. **Do not make it `requires`** in either direction toward my capability.
   - What a generator release needs is an *approved* standard (precondition 4 of `mcp-tool-catalog-generation`, guarded by `tech.not-ready.permission-mapping-standard-not-approved`). That approval is Standards' (Management), not something Security policy incorporation produces.
   - Security policy incorporation only *proposes*. Its contract guarantee 6 says the incorporated policy "may be" the permission-mapping standard. The standard could also be drafted in `standards-proposal-drafting`.
   - A `requires` on my capability would therefore claim more than either contract promises.
   - The dependency is already stated in the contract precondition and its error code. If the team wants it as a typed edge, the target is Standards' one approval capability in the Management graph (Architecture & Standards 4). Naming that capability and agreeing the edge needs agreement from `mgmt-shared-operations`.
3. **Journey `tech:journey/mcp-generator-release`, stage 3:** on my side, `tech:capability/security-policy-incorporation` leaves stage 3. Its contract (guarantee 6, `tech.declined.generator-check-sits-in-mcp-tool-generation`) already says no generator check is done there.
   - What stage 3 uses instead belongs to `tech-ai-agent-engineering`. I suggest `tech:capability/mcp-tool-catalog-generation`, which holds the test under AI & Agent Engineering 3, and possibly a stage name that reads "against the approved permission-mapping standard". Needs agreement from `tech-ai-agent-engineering`.
   - Whether `bss:capability/security-policy-and-standards` stays in stage 3 (the referral of an over-wide mapping goes to Data Management & Security) is for `bss-data-management-security`.
4. **Follow-on in my files once the edge goes:** remove the `precedes` row from the "Related capabilities" table of `security-policy-incorporation.md` (contract) and the matching mention in its entry ("Used by"). The graph's `security-policy-incorporation` `requires` `bss:capability/security-policy-and-standards` stays.

What it builds on: AI & Agent Engineering 3; `mcp-tool-catalog-generation.md` precondition 4 and guarantee 6; `security-policy-incorporation.md` guarantee 6.

What would change my mind:

- A team decision that the permission-mapping standard is always drafted in Security policy incorporation. Then I could live with `mcp-tool-catalog-generation` `requires` `security-policy-incorporation`, with a note that the approval in Standards lies between them.
- Or `tech-ai-agent-engineering` showing that a mere-order edge in the reversed direction (`security-policy-incorporation` `precedes` `mcp-tool-catalog-generation`) is needed for the journey to read correctly.

## Q-122 [T, Tech]: `billing-integration-released` and `component-release-published`

**Answer (Proposal):** fold. Both capabilities are in Reusable frameworks & components. The fold follows the precedent of tech2-028, which moved `design-system-released` into Component maintenance and release while keeping a specific event for a specific receiver.

1. In `ontologies/technical/tools/operations/standard-billing-integration.yaml`, remove the operation `tech:operation/standard-billing-integration/publish-integration-release` (its permission goes when `generate_tools.py` reassembles) and the event `tech:event/standard-billing-integration/billing-integration-released`. The `propose-integration-change`, `decline-integration-change` and `read-integration-release` operations stay. The capability builds and changes the integration; it has no release of its own (Architecture & Standards 10; tech-048).
2. In `component-maintenance-and-release.yaml`, change `publish-component-release`:
   - Add the output "A release of the standard billing integration" to `pt:subdomain/product-engineering`, with the note "when the release is of the standard billing integration".
   - Add the event `tech:event/component-maintenance-and-release/billing-integration-released` (emits; same fact; cross-domain contract `reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`; operation `publish-component-release`).
   - Add one rule in the contract and its `when_to_use`: a release of the standard billing integration emits `billing-integration-released` **instead of** `component-release-published`. One release gives one event.
3. Errors on `publish-component-release`:
   - The open codes `tech.undecided.billing-integration-checks-before-release` and `tech.undecided.billing-integration-release-uptake` move there unchanged.
   - `tech.not-ready.billing-integration-release-not-approved` and `tech.declined.integration-is-provided-not-run` are replaced by the existing `tech.not-ready.component-release-not-approved` and `tech.declined.components-are-provided-not-run`. The steward retires the two billing codes with those replacements.
4. Contracts: the publish guarantees of `standard-billing-integration.md` (1, 4 to 8, as cited by the removed operation) move to, or are referenced from, `component-maintenance-and-release.md`. Open question 1 of the standard billing integration tool design (the consumer in DevOps while the row ends in Product engineering) is unchanged.
5. **Other side:** `pt:capability/billing-integration-operation` consumes `tech:event/standard-billing-integration/billing-integration-released` today. The event id changes, so its `events` entry must name the new id. Needs agreement from `pt-product-development`. If that agent prefers one generic event, the alternative is to consume `component-release-published` filtered to the standard billing integration. I can live with that too, but it would need the event's fact to name the component.

What it builds on: Architecture & Standards 9 and 10 (amended); tech-048; tech2-028; tech2-029.

What would change my mind: `pt-product-development` showing that its DevOps consumer needs the release before Component maintenance and release has published it. I see nothing recorded that says so.

## Q-123 [T, Tech]: one intake for teams' requests for a standard

**Answer (Proposal):** `tech:capability/standards-proposal-drafting` takes the requests. No capability is added.

- Its contract already lists "A team's request for a standard, a revision or a retirement" as an input from "the one intake in Technical standards" (Experimentation & Innovation 7). Its precondition 4 already governs a draft that starts from a request. Its outputs already include retirement proposals.
- A separate intake capability would split one subdomain's drafting from its own input, with no rule of its own to carry.
- Exact change in the tool design `standards-proposal-drafting.yaml`: add an operation `tech:operation/standards-proposal-drafting/record-standard-request` (command). It records a team's request for a standard, a revision or a retirement, and the team's reasons. It is the start of a draft, not an approval. An AI agent may record it with a person on whose behalf it acts.
- Then restate open question 2 of the entry and the contract as settled for the capability. Retire `tech.undecided.standards-request-intake-not-defined` (already retired) with no change.
- **Not answered here:** which context-map row a request from another team travels on, for example a Product Team on the existing Technical standards and Product engineering row in the reverse direction, or a new row. That is the `context-map-cartographer`'s to draw, with the requesting teams' agreement.
- An exception request is not a standard request. It stays with Standards exception advice.

What would change my mind: `tech-experimentation-innovation` showing that Experimentation & Innovation 7 meant an intake that also triages requests toward experimentation or packaging before any standard is drafted. A capability spanning domains like that would need its own home, and I would then support adding one.

## Q-014 [T, Mgmt]: `mgmt.undecided.personal-stake-in-decision`

**Stand aside.** This is not a code of this domain.

## Q-047 [T, Mgmt]: Management codes kept open

**Stand aside.** None of these codes is in this domain.

## Q-126 [T, Tech]: Technical codes kept open (this domain's doubtful codes only)

The four codes named in the item are not this domain's, so I **stand aside** on them. For this domain's nine doubtful codes (listed in [`../tech-architecture-standards.md`](../tech-architecture-standards.md), "Kept open"):

**Answer:** keep all nine open, with the `tech.undecided.` prefix:

- `vendor-selection-agreement-not-defined`
- `shared-component-buyer-not-defined`
- `technical-risk-scope-not-defined`
- `what-counts-as-a-recommendation`
- `exception-advice-before-request`
- `standards-check-mandatory-or-offered`
- `licence-record-scope-not-defined`
- `intake-criteria-not-defined`
- `pattern-evidence-source-not-defined`

No recorded decision names the answer for any of them:

- `what-counts-as-a-recommendation`: Architecture & Standards 9 settles the billing integration and model dependencies, but not reference architectures.
- `shared-component-buyer-not-defined`: needs `mgmt-shared-operations` and `pt-finance`. It also touches a responsibility between teams, so it is not this agent's to settle alone.
- `intake-criteria-not-defined` and `standards-check-mandatory-or-offered`: closing them would need rule content, which is policy (P) or for Standards, not a team design choice.

The rest stay open until a decision names them.

**Related, for `tech-knowledge-engineering`'s round 1 proposal on `tech.undecided.guideline-retirement-drafting-not-defined`:** I can live with it. `standards-proposal-drafting` already takes a drafted product ontology guideline proposal and already submits retirement proposals. A guideline retirement drafted in `product-ontology-guideline-drafting` and handed to it follows the same route as any change. No retirement of a standard is drafted elsewhere in Technical standards that guidelines would have to follow.

## Q-130 [T, PT]: Product Team doubtful codes

**Stand aside.** These are not codes of this domain.

## Outside this round (Q-058, a B item)

For the record only: I agree with `mgmt-shared-operations` that the edge stays undrawn. I do not give the Technical agreement the alternative (`shared-vendor-selection` `precedes` `supplier-risk-and-exit-planning`) would need. Architecture & Standards 13 and tech-073 already separate our reselection from the Management Team's exit decision, and an order edge would suggest one feeds the other routinely.
