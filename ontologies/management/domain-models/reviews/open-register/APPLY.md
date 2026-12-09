---
id: mgmt:domain-model/review/open-register/apply
status: draft
owner: Management Team (Governance)
---

# Carrying the open register into the ontology (brief)

On 9 December 2026 The Board confirmed the 176 answers in `FINAL-SET.md` (recorded in each team's `decisions-steward-survey.md`, "The open register"). This one apply carries them through, together with the **W** (work) rows of the four `register-<team>.md` files, which need no decision. **You carry decisions and listed work through; you do not invent.** The conditions in each answer are part of it. The P, R and E items (listed in `FINAL-SET.md`) stay open: do not answer them; where a file states one as settled, leave it as it is.

## Each domain agent

Your items are:
- every item in `FINAL-SET.md` whose final answer, or whose register row's "Owning agent(s)" column, names you **first**, or that changes a file your domain owns;
- every **W** row in `register-<team>.md` whose "Owning agent(s)" column names you first.

Then follow steps 1 to 4 of "Each domain agent" in `../survey-knock-on/conflicts/APPLY.md`, with these differences:
- The decision is the item's row in `FINAL-SET.md` (for a W row: the row's "Item" and "Note" columns). Your own earlier answers are in `round-1/`, `round-2/` and `round-3/`.
- The source line to add to each entry you change is `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`.
- Your notes file is `apply/<your-agent-name>.md`, its first column the item id.
- Where a file says the point is open, close it by stating the decision.

**New capabilities.** Where an answer adds a candidate capability in your domain (for example tech-040 `ambiguity-criteria-writing`, pt-052 `plan-service-level-confirmation`, and any other the final set names), write in your own catalog and tools folders its entry, specification, contract and tool design, modelled on an existing capability in your team. Under **Graph changes needed** give the node exactly: id, label, description, `props.status: candidate`, `props.mode` (deterministic, ai-autonomous, ai-led-human-approved, ai-assisted or human-only), `props.provider: in-house`, the `part_of` subdomain, the `owned_by` role (an existing role id), and every edge and journey-stage change the answer implies, with ids. Where an answer widens a capability (pt-075/tech-079: `product-team-innovation-intake`), change its entry, specification, contract and tool design. Where an answer says a capability is **not** added, add nothing.

**Tool designs.** In a `tools/operations/*.yaml`: a command's verb is one of approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw; an `ai-led-human-approved` command has `approval.required: true` and `moment: before_effect`; an `approver_role` is a role id that exists in a graph; every error code used is defined or listed under **Error codes needed** with its meaning. A code a decision settles is retired by the rule of mgmt-099: retired once no contract or tool design uses it, its row kept and marked retired with its replacement, and any competency question citing it flagged for retest.

## Stage 2

As "Stage 2" of `../survey-knock-on/conflicts/APPLY.md`, reading `apply/*.md` and writing `apply/stage2-<team>.md` and `apply/stage2-context-maps.md`. In addition:
- Each team's steward applies the W rows of its register whose owner is "none named (<team> steward)", and the graph, error-code and domain-map rows the final set names directly (for example retiring codes by the mgmt-099 rule).
- The Management steward adds the 84 P, R and E items to the Management domain map's open questions, as one grouped list citing `open-register/FINAL-SET.md`, without answering any.
- The cartographer applies the context-map rows the final set names (for example tech-076, mgmt-075, mgmt-076/tech-081, tech-079, tech-074) in both teams' maps.
- Do not change the Decisions-from-review rows already added.
