---
id: tech:domain-model/review/journey-branches
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
sources:
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-063, tech2-064, tech2-066, mgmt2-097, mgmt2-098)
  - ontologies/_schemas/README.md
  - ontologies/_schemas/knowledge-graph.schema.json
  - scripts/validate_graphs.py
---

# Showing a branch in a journey

**Outcome (9 December 2026).** The Board adopted option B as a Technical Team proposal and had it applied to `mgmt:journey/suspected-financial-fraud` only (open register confirmations, follow-up to point 12). The shape is in `ontologies/_schemas/README.md` ("Branches") and is checked by `scripts/validate_graphs.py`; the journey map generator shows it. It is not an approved standard, and no rule was added to the product-ontology guidelines. The other journeys in section 6 were not changed. Open question 1 stayed open then; it and the other four questions of section 7 were answered on 10 December 2026 (second open register; see section 7).

**Proposal.** Everything below is a Technical Team (Knowledge Engineering) proposal in answer to The Board's request (open register, point 12 of `CONFIRMATIONS.md`, from `mgmt-065`). It is not a standard and nothing in a graph has been changed. Adopting it needs agreement from `mgmt-strategy-governance` (it governs this repository's graphs) and Standards if it is to become a rule for product ontologies; the Management domain agents that own the journeys listed at the end would apply it.

## 1. The problem

A journey in the graph format is one ordered list of stages (`props.stages`, each with `name`, `roles`, optional `gap`; abstract journeys add `key`, concrete ones `of`), and one `uses` edge per capability a stage uses, with `props.stage` giving the stage number. There is no way to say "in this case the journey goes differently".

`mgmt:journey/suspected-financial-fraud` shows the cost. When the suspected person is the Financial controller (mgmt-065):

- stage 4 uses `mgmt:capability/controller-fraud-outside-investigation` instead of `financial-fraud-investigation`, held as a second `uses` edge with `props.stage: 4` and a free-text `props.branch: "the suspected person is the Financial controller"`;
- the changed roles of stages 4, 5 and 6 are written only in the stages' `gap` text, which is prose for "missing capability or open question", not for a designed route;
- nothing marks the second stage 4 edge as an alternative, so a reader or a tool that lists "the capabilities of stage 4" sees both as used together.

Nothing validates any of it. `props` is an open object in the JSON Schema, so `branch` passes by accident, not by definition. `validate_graphs.py` reads `uses` edges only for the abstract and concrete comparison (line 55 collects every `uses` edge of a journey, branched or not), so a branched edge on a concrete journey would be counted as an unrecorded `add-capability` difference.

The same need appears elsewhere (section 6): a stage where a role cannot act on itself, a hand-over to another journey, a result that sends a journey somewhere else.

## 2. Options

### A. Keep `props.branch` on `uses` edges and define it in the schema

Document `props.branch` (text) in `_schemas/README.md`, and have the validator require the edge to carry a `stage`.

- For: no new structure; the existing graph is already in this shape; smallest change.
- Against: free text cannot be checked for consistency (two edges worded differently are two branches); a role change still lives only in `gap` prose; nothing says where the branch starts, ends or rejoins; nothing tells a tool that the branched edge replaces another rather than adds to it.

### B. Declare branches on the journey, and refer to them by key from edges and stages (recommended)

The journey lists its branches (`props.branches`) with a key, a condition, and the stage range. A `uses` edge names a branch by key and says whether it adds to or replaces an unbranched edge. A stage may carry `variants`, one per branch, that replace its `roles`. Only property names are added; no new node or edge type, so the JSON Schema enums stay as they are.

- For: checkable (keys must be declared, ranges must fit, a replaced edge must exist); a role change is data, not prose; keeps the existing `stage` numbers and the `uses` edge, so the generated capability, role and journey maps need only a small change; the same journey is still one node.
- Against: three properties to learn; a reader of one stage must look at `variants` to see the other route; branches nest badly (this proposal allows none, see section 3).

### C. Make each branch its own journey, linked by an edge

A concrete case becomes a second `Journey` node (for example `mgmt:journey/suspected-controller-fraud`) linked to the main one.

- For: each journey stays a plain list; fits the rule that a journey is one trigger to one outcome.
- Against: duplicates the stages that do not change (here stages 1 to 3 and the shared tail), so two copies drift; `is_a` between journeys is reserved for abstract and concrete journeys and the validator rejects any other use; a new edge type (for example `branches_from`) would be needed and added to the README and JSON Schema; every capability is counted "used by at least one journey", which the copy would inflate. It suits a branch that is a different journey with its own trigger and outcome, which is better modelled as `hands_to` (already used, as in `hands_to` of this journey).

### D. Add a `Branch` node type, or stage nodes with `branches_to` edges

Turn the stages into a graph.

- For: can express a branch that rejoins, loops back or nests.
- Against: the largest change (new node and edge types in the README and JSON Schema, a rewrite of 545 journeys' stage lists or a second representation beside them, the generators and validator reworked); the repository has no journey that needs a loop; stage lists as `props.stages` were chosen for being easy to review. Revisit if branches that nest or loop turn out to be common.

## 3. Recommendation: Option B, with the exact shape

### 3.1 On the journey node

```yaml
props:
  branches:
    - key: controller-implicated          # slug, unique within the journey
      when: "the suspected person is the Financial controller"
      from_stage: 4                       # first stage that differs
      to_stage: 6                         # last stage that differs (default: the last stage)
      rejoins: false                      # false: the branch runs to the journey's end;
                                          # a stage number: the journey continues unbranched from it
      decision: "open register mgmt-065, confirmed 9 December 2026"   # empty while only proposed
```

Rules of the shape:

- A branch is a case of one journey, not a second journey. Its stages are the journey's stages numbered `from_stage` to `to_stage`; it has no stages of its own. A branch that needs a stage the main route does not have is not covered here (open question 3).
- Branches do not nest. Two branches may cover overlapping stages only if the journey says they exclude each other (`excludes: [other-key]`); this proposal does not need that field yet and leaves it out.
- `when` is the condition in words. It is the only free text.

### 3.2 On a `uses` edge

```yaml
- from: mgmt:journey/suspected-financial-fraud
  to: mgmt:capability/controller-fraud-outside-investigation
  type: uses
  props:
    stage: 4
    branch: controller-implicated                        # a declared key, no longer free text
    replaces: mgmt:capability/financial-fraud-investigation   # the unbranched edge at this stage it displaces
    basis: "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)"
```

- An edge without `branch` belongs to every route.
- An edge with `branch` belongs to that route only. It carries exactly one of `replaces: <capability id>` (the unbranched `uses` edge at the same stage that this route does not use) or `adds: true` (the route uses it in addition).
- A route that drops a capability and puts nothing in its place has no edge to carry that, so the branch declaration lists it as `omits: [<capability id>]` (section 3.4).

### 3.3 How a role change inside a branch is shown

A stage keeps its default `roles` and gains `variants`, one per branch that changes it:

```yaml
- name: "Investigation of the facts and loss"
  roles: ["mgmt:role/financial-controller"]
  variants:
    - branch: controller-implicated
      roles: ["mgmt:role/compliance-officer"]
  gap: "Where an investigation involves an employee, how it joins HR's employee relations investigation is not stated."
- name: "Reporting of findings and follow-on action"
  roles: ["mgmt:role/financial-controller", "mgmt:role/employment-and-separation-officer", "mgmt:role/disputes-and-claims-coordinator", "mgmt:role/enterprise-risk-officer"]
  variants:
    - branch: controller-implicated
      roles: ["mgmt:role/compliance-officer", "mgmt:role/employment-and-separation-officer", "mgmt:role/disputes-and-claims-coordinator", "mgmt:role/enterprise-risk-officer"]
- name: "Correction of controls and booking of the loss"
  roles: ["mgmt:role/financial-controller", "mgmt:role/compliance-officer"]
  variants:
    - branch: controller-implicated
      roles: ["mgmt:role/compliance-officer"]
```

A variant's `roles` replaces the stage's `roles` on that route (it is the whole list, not a delta, so the reader sees the route's roles in one place). A stage with no variant for a branch is unchanged on it. A variant may also carry its own `gap`. The stage's `gap` text about the branch (stages 4 to 6 today) is then removed from the gaps, leaving only the true gaps.

### 3.4 The fraud journey, whole

Journey node: add `branches` (3.1) and the three variants (3.3). Edges: change the existing stage 4 edge to the shape in 3.2. If the Financial controller route also reaches the stage 5 use of `financial-fraud-investigation` (the graph has it at stage 5 too), a second branch edge with `stage: 5` and `replaces` the same capability would be needed, or the stage 5 use stays and the branch's stage 5 reporting is by Compliance from the outside investigator's findings. The graph and the apply notes only replace it at stage 4; this is open question 1. The other edges do not change.

For a drop without a substitute, the branch declaration lists `omits: [<capability id>]` and the validator checks that each is an unbranched `uses` edge in the branch's stage range.

## 4. What `validate_graphs.py` would check

Errors:

1. `branches`: keys unique and slug-shaped; `when` present; `1 <= from_stage <= to_stage <= number of stages`; `rejoins` is `false` or a stage number greater than `to_stage` and at most the number of stages.
2. Every `uses` edge with `props.branch`: the key is declared on the journey; its `stage` lies in `from_stage..to_stage`; it has exactly one of `replaces` or `adds: true`; a `replaces` target is an unbranched `uses` edge of the same journey at the same stage. Free text in `props.branch` is an error once a journey declares `branches`; until the migration, a journey with `props.branch` and no `branches` is a warning.
3. Every `variants` entry: the `branch` key is declared; the stage lies in the branch's range; no two variants of one stage name the same branch; every role id resolves to an `Actor` node.
4. Every declared branch is used by at least one branch edge, variant or `omits`; otherwise it is an empty branch.
5. In the abstract and concrete comparison (the `uses` collection at line 55 of the script), edges with `props.branch` are ignored: a branch is a case inside a team's journey, not a deviation from the shape. A branched edge on an `is_a` journey that fills or adds a shape capability is still checked against the shape by its `replaces` or `adds`, unbranched edge counts only.
6. Existing check that every capability is used by at least one journey counts a branched edge.

Warnings:

7. A branch with an empty `decision` (as for deviations: it is proposed until a decision row names it).
8. A variant whose `roles` equals the stage's `roles` (it changes nothing).
9. A stage `gap` that still mentions a declared branch's `when` (the prose should have moved to the branch).

Not checked: whether a branch's condition is complete, or whether a route rejoins correctly in meaning. Those stay with the domain agent.

## 5. Knock-on effects (listed, not done)

- `ontologies/_schemas/README.md`: a "Branches" paragraph under Journeys. `knowledge-graph.schema.json` needs no enum change (`props` is open); an optional `if`/`then` schema for a Journey node's `branches` and a stage's `variants` could be added if the check should live in the schema rather than the script.
- `scripts/validate_graphs.py`: the checks above.
- `scripts/generate_capability_maps.py` (not read for this proposal): `journey-map.md` should show a branch's route, its roles and its replaced capability, or the generated map will list both stage 4 capabilities as one route.
- `guidelines/product-ontology/` guide 9 (journeys): a short rule, marked Proposed.
- `mgmt:journey/suspected-financial-fraud` and its three stage gaps (graph.yaml, Management): migrate to the shape in section 3.

## 6. Journeys that would use it (listed, not changed)

Found in the graphs' stage gaps and the review notes (wording such as "branch", "where the ... is", "instead"). The first is certain; the rest are candidates for the owning domain agent to confirm, because most of the review notes are open questions, not decisions.

Certain (already carries a branch):

- `mgmt:journey/suspected-financial-fraud` (mgmt-065): the suspected person is the Financial controller; stages 4 to 6, a role change in every one.

Graph gaps that read as a branch with a changed route or role:

- `mgmt:journey/management-member-complaint-investigation`: the investigator role is held by the person complained about; a role change, who steps in is not decided.
- `mgmt:journey/mgmt-member-hiring`: where a C-level role is being filled, the board sets the roles and a board-level search joins the selection.
- `mgmt:journey/mgmt-responsibility-coverage-cycle`: where an allocation touches the CEO's or CTO's named authority, the executive decision list applies.
- `bss:journey/vulnerability-remediation`: if the vulnerability has been exploited, the journey continues as a security incident (more a hand-over to `bss:journey/security-incident-response` than a branch; a `hands_to` may do).
- `bss:journey/screening-challenge-review`: if the challenge alleges discrimination, a US federal and state complaint route applies and ownership sits with Disputes & claims.

Review notes that ask for a branch (all open; no decision recorded in the files read):

- `mgmt:journey/conduct-complaint`: a branch to conflict coaching after intake (`management/.../reviews/conduct-complaint.md`).
- `mgmt:journey/escalated-deadlock-resolution`: what follows after the suitability check turns a complaint away at stage 2.
- `mgmt:journey/profit-share-bonus-payout` and `pt:journey/bonus-structure-and-payout`: an allocation that does not arrive (branch after stage 2).
- `mgmt:journey/long-absence`: a member who does not return, to member departure handling.
- `mgmt:journey/team-spend-and-results-reporting` and `tech:journey/budget-tracking-and-adjustment`: a failure branch for budget tracking.
- `pt:journey/lead-to-signed-contract`: subscription cannot be activated after signature (stage 7).
- `pt:journey/member-hiring` (survey: branches after stages 2 and 6): a hire that does not fit the budget has since been decided as a check that binds, so this one may no longer need a branch.
- `pt:journey/member-removal`: an open review when the removal is decided (stage 1).
- `pt:journey/new-product-proposal`: customer research that cannot be done.
- `bss:journey/contract-renewal-renegotiation-termination`: the customer branch and a third outcome of renewal.
- `bss:journey/external-training-programme-adoption`: a decision not to adopt at stage 2, and a provider that cannot deliver.
- `pt:journey/budget-revision`: the note says the stage that needed a branch was removed (conflict 16 A), so none is needed.

I did not search every review note in the Technical and Product Team folders line by line; the list is from a keyword search on "branch" and on gap wording and may miss journeys that describe the same thing in other words.

## 7. Open questions

All five were answered in the second open register, confirmed by The Board on 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md`).

1. In the fraud journey, does the Financial controller route also replace `financial-fraud-investigation` at stage 5, or does Compliance report from the outside investigator's findings under that stage's existing use? Owner: `mgmt-risk-compliance` (with `mgmt-finance-investor-relations`). **Decided (mgmt2-097):** on branch `controller-implicated`, a branch `uses` edge at stage 5 to `mgmt:capability/controller-fraud-outside-investigation` with `replaces: mgmt:capability/financial-fraud-investigation`, and the stage 5 gap is removed.
2. Is a branch that sends a journey into another journey (vulnerability exploited, discrimination alleged) a branch of this shape or a `hands_to`? This proposal would use `hands_to`; it should be confirmed by the owning agents. **Decided (tech2-063, option A):** a `hands_to`, not a branch. For `bss:journey/vulnerability-remediation` no entry is added to `props.branches` and the stage 5 gap becomes "If the vulnerability has been exploited, the journey hands to `bss:journey/security-incident-response`." The discrimination case is left to its owning agents.
3. Does a branch ever need a stage the main route lacks, or a loop back? None of the journeys listed does clearly; if one does, option D is the one to revisit. **Decided (tech2-064, option A):** no; option B stands. A branch has no stages of its own and does not loop; option D is revisited only when a domain agent records a journey that needs one.
4. Whether the `variants` and `replaces` property names are acceptable, or the Management Team's Standards subdomain wants them in the product-ontology guidelines as Proposed rules (needs agreement from `mgmt-shared-operations`). **Decided (mgmt2-098, option A):** `branches`, `variants`, `replaces`, `adds` and `omits` are acceptable as named and stay a Technical Team proposal in `ontologies/_schemas/README.md`; no rule goes into guide 9 now; the names reach Standards only with the other `props` conventions or the graph-types decision (mgmt2-053).
5. Whether a branch condition needs a decision row of its own each time (this proposal asks for the decision on the branch, as for deviations). **Decided (tech2-066, option A):** yes. Each declared branch's `decision` names the "Decisions from review" row (domain map or decisions file, and date, or a FINAL-SET or CONFIRMATIONS id) that adopted it; one row may cover several branches if it names each by journey and key; an empty `decision` stays a validator warning.
