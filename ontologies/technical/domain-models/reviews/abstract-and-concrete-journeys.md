---
id: tech:domain-model/review/abstract-and-concrete-journeys
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Abstract and concrete journeys: a method (Proposal)

From `tech-knowledge-engineering`, subdomain *Ontology engineering methods*. **Everything designed below is a Proposal**, not a decision. Nothing in the repository was changed. No outside research was used.

## Decided since

- 5 December 2026 (Management domain map): the abstract shapes live in the Management Team's graph and catalog (question 1 below). The method is in use for hiring: the schema notes, the validator, the journey maps, `scripts/journey.py` and the four hiring journeys follow sections 1, 2, 4, 5 and 7. Questions 2 to 4 are open; section 3 beyond the slot nodes and `is_a` edges is not done.

## Answer

Describe a common journey once as an **abstract journey**: an ordinary `Journey` node marked `props.abstract: true`, whose stages carry a stable `key` and use two kinds of capability: **shared capabilities** (one capability every team uses as it is, such as `mgmt:capability/hiring-procedures`) and **slots** (an abstract `Capability` node that each team fills with its own capability). A team's concrete journey says `is_a` the abstract journey, and a team's capability says `is_a` the slot it fills. Whatever a concrete journey does beyond filling slots is listed in one place, `props.deviations`, each with a reason and a decision reference. The validator compares concrete with abstract: a difference that is in the list is individuality, a difference that is not in the list is drift and fails the check.

Schema additions needed: **no new node type and no new edge type.** `is_a` is used as it stands. The additions are property conventions only (five property names), to be written into `ontologies/_schemas/README.md`.

## From the repository

- The decision: `ontologies/management/domain-models/domain-map.md`, "Decisions from review", row of 4 December 2026 ("One shape ... The Product Team journey is the starting pattern. The method ... is to be proposed by the Technical Team's Knowledge Engineering domain and is not yet decided").
- Format: `ontologies/_schemas/README.md` (Journeys paragraph; `is_a` = "Is a kind of") and `ontologies/_schemas/knowledge-graph.schema.json` (`props` is a free object on nodes and edges, so property conventions need no JSON Schema change).
- Rule 23, `guidelines/product-ontology/README.md` line 72: "one journey per flow" (Proposed). The method keeps it: one flow, one abstract journey; the concrete journeys are that flow per team.
- The four journeys as they stand: `pt:journey/member-hiring` (7 stages), `bss:journey/member-hiring` (8), `tech:journey/member-hiring` (8), `mgmt:journey/mgmt-member-hiring` (8), in the four `ontologies/<team>/knowledge-graph/graph.yaml`.
- Scripts: `scripts/journey.py` (`plan` reads a journey's `uses` edges by `props.stage`; `missing()` looks for four artifacts per capability in the capability's own team folder), `scripts/generate_capability_maps.py` (`render_journeys` groups journeys by home domain), `.claude/skills/run-journey/SKILL.md`.
- Still open and not settled here: where the offer falls among checks, approval and agreement (Management domain map, open question 9); whether the budget is confirmed once or twice and what happens when consensus fails (`ontologies/business-support/domain-models/reviews/member-hiring.md`); whether the Technical Team selects people placed with it (gap on `tech:journey/graduate-and-developing-employee-placement`).

## Related agents consulted

Read the four teams' graphs and the Management and Business Support domain maps' decisions. The method stays on the methods side. Three parts touch other agents and are marked below: where the abstract nodes live (needs agreement from `mgmt-strategy-governance`), approval of the convention as a standard (needs agreement from `mgmt-shared-operations`), and the content of the abstract hiring journey (needs agreement from each team's Team Management domain agent and from `mgmt-human-resources` for stage 7).

## Proposals

Each proposal builds on the 4 December 2026 decision and the schema README. To adopt: a "Decisions from review" row, then the schema README, the validator and the two generators.

### 1. How an abstract journey is represented

**Where it lives.** In the Management Team's graph, because the Management Team (Governance) owns this repository and the decision is recorded in its domain map. No fifth graph: the scripts hard-code the four team folders in four files (`journey.py`, `journey_apply.py`, `generate_capability_maps.py`, `generate_agents.py`), and a fifth would need a catalog, a manifest and a tools folder as well. *Needs agreement from `mgmt-strategy-governance`.* The Technical Team proposes and maintains the method; it does not hold the shapes.

**Ids.** `mgmt:journey/common-<slug>` for an abstract journey and `mgmt:capability/common-<slug>` for a slot. The `common-` slug prefix is for the reader; the scripts rely on `props.abstract: true`, not on the name. Existing ids do not change.

**The abstract journey node.** A `Journey` node with:

- `props.abstract: true` (new property);
- `props.kind`, `props.trigger`, `props.outcome` as today, written for "the team";
- `props.stages`: each stage has `name`, a stable `key` (new property; a short slug such as `selection`) and an optional `gap`. No `roles`: roles are team-specific and stay on the concrete stages;
- **no** `relates_to` home edge: no single domain answers for the outcome. Each concrete journey keeps its own home edge;
- `uses` edges with `props.stage` as today, to either a shared capability or a slot. An edge may carry `props.optional: true` (new property) for an on-request service that a team may leave out without recording anything (for example recruiting-partner search).

**Shared capability versus slot.**

| A stage names | When | Node |
| --- | --- | --- |
| A shared capability | One capability, in one team, serves every team as it is | The existing `Capability` node (for example `bss:capability/application-intake`) |
| A slot | Every team does the same thing itself, with its own roles and records | A `Capability` node with `props.abstract: true`, id `mgmt:capability/common-<slug>`, a label and a description of what any filler must do. It is not `part_of` a subdomain, has no owner role, no `mode` and no `provider`; those belong to the fillers. It is not counted as a candidate capability. |

A team's capability fills a slot by an edge `<team capability> is_a <slot>`. One capability may fill two slots (the Product Team's *Member selection and hiring* fills both *selection* and *hiring within corporate procedures*), and a slot is filled per team by one capability.

Why a slot is a node and not a text label on the stage: the node is where the one specification and the one contract attach (section 3), and `is_a` then says both "this fills the slot" and "this is the same capability as the other teams'", with no further property.

### 2. What a concrete journey may do, and what it must record

The concrete journey has one edge `<concrete journey> is_a <abstract journey>`. Each of its stages carries `of: <key>` (new property) naming the abstract stage it realizes. Stage names and roles stay local.

| The concrete journey | Allowed | Must record |
| --- | --- | --- |
| Fills a slot with its own capability | Always | Nothing beyond the `is_a` edge. This is the expected individuality. |
| Uses a shared capability as the shape says | Always | Nothing |
| Leaves out an `optional` shared capability | Always | Nothing |
| Has no capability for a slot | As a gap | A deviation `slot-unfilled` with a reason. It is reported as a gap, needs no decision, and is not individuality. |
| Adds a capability to a stage | With a record | `add-capability` |
| Leaves out a shared capability that is not optional | With a record | `omit-capability` |
| Adds a stage | With a record | `add-stage` (the stage has no `of`) |
| Leaves a stage out | With a record | `omit-stage` |
| Puts stages in a different order | With a record | `move-stage` |

All records go in one list on the concrete journey, `props.deviations` (new property). Each item:

```yaml
deviations:
  - kind: add-capability            # add-capability | omit-capability | add-stage | omit-stage | move-stage | slot-unfilled
    stage: need                     # abstract stage key (for add-stage: the key it follows)
    capability: tech:capability/mentor-capacity-monitoring   # where the kind concerns a capability
    reason: "A mentor shortfall is one of the Technical Team's reasons to hire."
    decision: ""                    # file and date of the "Decisions from review" row; empty = proposed
```

Three states follow, and they are what tells drift from individuality:

- **Deliberate**: listed, with `reason` and `decision`.
- **Proposed**: listed with a `reason` but no `decision`. Allowed while the journey is a candidate; the validator warns and the journey map shows it as awaiting the steward.
- **Drift**: a difference that is not listed. The validator fails.

A difference that all teams turn out to need is not four deviations; it is a change to the abstract journey.

### 3. Team-side capabilities that are the same in every team

Yes, the same treatment, and it is already there: these are the slots. For hiring, six slots: need identification, operating budget planning, consensus decision-making, vacancy definition, member selection, hiring within corporate procedures. Consensus and budget will be reused by most Team Management journeys.

**Avoiding four copies.**

- The slot carries **one** catalog entry, **one** specification and **one** contract, written for "the team" and kept in the catalog of the graph that holds the slot (`documented_by`, as for any capability).
- Each filler keeps a **binding entry**: its own catalog entry reduced to front matter with `is_a: <slot id>`, the team's bindings (subdomain, accountable role, the team's records and counterpart roles) and a "Differences" section. A difference in behaviour is a scenario in the team's own `.feature`, with a reason and a decision reference, on the same three-state rule as journey deviations. No difference, no team `.feature` and no team contract.
- `validate_catalog.py` then accepts "a capability entry has its specification" through the `is_a` edge.

**Minimum now:** the slot nodes, the `is_a` edges, and a stop on writing new full per-team entries for any capability that fills a slot.

**Can wait:**

- Merging what is already written per team into one abstract entry plus bindings (Product Team *Member selection and hiring*, *Consensus decision-making*, *Operating budget planning*; Business Support *Member selection*, *Hiring under corporate procedures*, *Consensus decision-making*, *Operating budget management*, *Vacancy definition*, *Staffing needs identification*; Technical *Hiring within corporate procedures*; Management *Team hiring within procedures*). One consolidation run once the hiring shape is agreed.
- Tool designs: one operations file per slot with per-team permissions. The tool design is itself an unapproved proposal, so not yet.
- Error codes: the vocabularies are per team; an abstract contract needs shared codes or a per-team mapping.
- Abstract roles (`Actor` `is_a`). No role is agreed yet.

### 4. What the validator checks and what the journey map shows

**Validator** (`scripts/validate_graphs.py`; errors unless marked warning):

1. An abstract journey has unique stage keys, no home edge and no roles; its `uses` edges go only to slots or to non-abstract capabilities.
2. A concrete journey is `is_a` at most one journey, and that journey is abstract. An abstract journey is `is_a` nothing.
3. Every abstract stage key appears exactly once as an `of` in each concrete journey, or in an `omit-stage` deviation.
4. Every concrete stage has an `of`, or is an `add-stage` deviation. No unrecorded extra stage.
5. The concrete stages follow the abstract order, except those in a `move-stage` deviation.
6. In each stage: every non-optional shared capability is used or is in `omit-capability`; every slot is filled by a capability of the journey's own team that `is_a` the slot, or is in `slot-unfilled`; every other capability used is in `add-capability`.
7. Every deviation has a `reason`. A deviation with no `decision` is a **warning**. A deviation that no longer matches a real difference is an error, so the list cannot go stale.
8. A slot is not `part_of` a subdomain and has no `owned_by`; a slot with fewer than two fillers is a **warning**.
9. Slots are left out of the candidate-capability counts and of "every capability is used by a journey"; fillers count as today.

**Journey map** (`scripts/generate_capability_maps.py`):

- In the map of the team that holds the shapes, a section "Common journey shapes": per abstract journey the stage table (key, stage, shared capabilities, slots), then a **conformance table**, stages down and the four teams across, each cell one of: the filler capability, "as the shape", "omitted", "gap", plus any added capabilities; added stages listed underneath; and a count per team (deliberate, proposed, gaps).
- In each team's map, the concrete journey shows "Shape: <abstract label>" and a "Differences" column per stage (blank, or the deviation kind, its reason and "decided" or "proposed").

### 5. `scripts/journey.py` and the `run-journey` skill

- `plan <abstract journey>`: the worklist is the shared capabilities and the slots, each written once. A slot's artifacts are drafted by the Team Management domain agent of the pattern team (the Product Team for hiring, as the decision names it), because only a domain agent may invent and no agent owns a slot. *Needs agreement from the four Team Management domain agents.*
- `plan <concrete journey>` for a journey with an `is_a`: only what the shape does not cover: binding entries still missing, capabilities in `add-capability` and `add-stage` deviations, and unfilled slots. `missing()` asks a filler for its binding entry only.
- `next`: abstract journeys first, since one run serves several teams; a concrete journey whose abstract journey is not written is not offered.
- `run-journey`: run the abstract journey once through both passes. Then one **deviations pass** per team, in parallel: the team's Team Management agent confirms the bindings, writes only its differences and proposes any new deviation with a reason. One set of review notes, with a section per team. Deviations with no decision go to the steward at the end, as the skill already does for questions; they change a journey's stages, so they pass the how-to step 16 test.
- Not in a run: creating or changing an abstract journey's stages. That is a decision (`record-decision`).

### 6. Alternatives rejected

- **A fifth, shared graph with its own prefix:** cleanest home, but four scripts, a catalog, a manifest and a tools folder change for one journey; revisit when there are many shapes.
- **A new node type (`JourneyTemplate`, `Slot`) or edge type (`fills`, `realizes`):** `Journey`, `Capability` and `is_a` already say it.
- **Slots as text labels on the stage, with a `fills` property on the concrete `uses` edge:** no node for the shared specification and contract to attach to.
- **One journey node with a `teams` list and per-team overrides inside it:** breaks "a journey sits in the domain that answers for its outcome" and puts four teams' edits in one node.
- **Generate the concrete journeys from the abstract one:** leaves no place for a team's own roles, names and deviations, and a generated node would be hand-edited sooner or later.
- **Keep four journeys and only diff them in a report:** shows drift but gives no shape to drift from.
- **Give every team the same capability ids:** ids are stable and prefixed by team.
- **Free-text deviations in `gap`:** a gap is a missing capability or an open question, not a decided difference.

### 7. Applied to hiring

**Abstract journey `mgmt:journey/common-member-hiring`, "Hiring a team member".** Trigger: the team identifies a need for a new member. Outcome: the selected person is employed by Durion and is a member of the team. Leads to: `mgmt:journey/new-hire-employment` and the team's own onboarding journey. Pattern: the Product Team journey, with sourcing and screening separated so that application intake has a stage of its own, which gives eight stages.

Slots (all `mgmt:capability/common-…`): `need-identification`, `operating-budget-planning`, `consensus-decision-making`, `vacancy-definition`, `member-selection`, `hiring-within-corporate-procedures`.

| # | Key | Stage | Slots | Shared capabilities (opt = optional) |
| --- | --- | --- | --- | --- |
| 1 | `need` | Identification of the membership need | need-identification | – |
| 2 | `budget` | Check of the hire against the team budget | operating-budget-planning | `bss:capability/budget-planning-advice` (opt) |
| 3 | `open` | Consensus to open, and opening of the vacancy within corporate hiring procedures | consensus-decision-making, vacancy-definition | `mgmt:capability/hiring-procedures`, `mgmt:capability/role-and-pay-frameworks`, `mgmt:capability/conditions-of-employment-publication`, `bss:capability/role-and-pay-framework-alignment` (opt) |
| 4 | `sourcing` | Sourcing of candidates and application intake | – | `bss:capability/application-intake`, `bss:capability/applicant-record-keeping` (the record starts here), `bss:capability/recruiting-partner-search` (opt), `bss:capability/recruiting-partner-engagement-support` (opt). *Gap:* no capability for posting the vacancy was found in the four journeys; the Technical journey records the same question. |
| 5 | `screening` | Preliminary screening of candidates (on request, advisory) | – | `bss:capability/screening-criteria-definition` (opt), `bss:capability/preliminary-candidate-screening` (opt) |
| 6 | `selection` | Interviewing and selection of the candidate by the team | member-selection, consensus-decision-making | `bss:capability/hiring-and-interviewing-training` (opt) |
| 7 | `employment` | Hand-over of the selected hire for employment | hiring-within-corporate-procedures | `mgmt:capability/offer-of-employment`, `mgmt:capability/pre-employment-background-check`, `mgmt:capability/employment-eligibility-verification`, `mgmt:capability/employment-agreements`, `mgmt:capability/new-hire-intake`. Their order is not fixed here (Management open question 9). |
| 8 | `close` | Closing of the applicant record and disposal of unsuccessful candidates' records | – | `bss:capability/applicant-record-keeping`, `bss:capability/non-hire-record-disposal` |

Three choices in this shape that the steward should confirm, because the teams disagree today: the budget check comes **before** the consensus to open (Product, Technical and Management order; Business Support has it after); the consensus to open is in stage 3, not stage 1; the journey **ends at record disposal**, and placement, onboarding and first responsibilities belong to the onboarding journeys.

**How the four journeys map onto it.** (a) = drift to align; (b) = candidate deliberate difference for the steward to confirm; gap = slot unfilled.

| Abstract stage | Product Team (`pt:journey/member-hiring`) | Business Support (`bss:journey/member-hiring`) | Technical (`tech:journey/member-hiring`) | Management (`mgmt:journey/mgmt-member-hiring`) |
| --- | --- | --- | --- | --- |
| 1 need | Stage 1. Slot: **gap**, no need-identification capability. Uses `pt:capability/responsibility-allocation`: (a) drop, or record as added. Uses consensus here: (a) move to stage 3. | Stage 1. Slot: `staffing-needs-identification`. Adds `team-capacity-planning`, `demand-and-capacity-planning`: (b). | Stage 1. Slot: `staffing-needs-planning`. Adds `mentor-capacity-monitoring`, `responsibility-cover-planning`: (b). | Stage 1. Slot: `membership-needs-assessment`. Adds `responsibility-coverage-review`: (b). |
| 2 budget | Stage 2. Slot: `operating-budget-planning`. As the shape. | Part of stage 3, after the consensus: (a) move before it. Slot: `operating-budget-management`. | Stage 2. Slot: `operating-budget-planning`. Also uses `hiring-within-corporate-procedures` here: (a) remove, it belongs to stage 7. | Stage 2. Slot: `operating-budget-planning`. Also uses `team-hiring-within-procedures` here: (a) remove. |
| 3 open | Stage 3. Consensus: (a) add (now in stage 1). Vacancy definition: **gap**. Shared capabilities as the shape. | Stages 2 and 3. Slots: `consensus-decision-making`, `vacancy-definition`. Adds `team-decision-log`: (b). Lacks `conditions-of-employment-publication`: (a) add. | Stage 3 (consensus only). Vacancy definition: **gap**. `hiring-procedures` is in stage 4: (a) move. Lacks `role-and-pay-frameworks` and `conditions-of-employment-publication`: (a) add. | Stage 3. Consensus to open: (a) add (none today). Vacancy definition: **gap**. Lacks `conditions-of-employment-publication`: (a) add. `recruiting-partner-search` here: (a) move to stage 4. Board step for a C-level role (its recorded gap): (b), a likely `add-stage`. |
| 4 sourcing | First half of stage 4: (a) split. Lacks `application-intake` and `applicant-record-keeping`: (a) add. | Stage 4. Has `application-intake`. `applicant-record-keeping` appears only in stage 8: (a) start it here. | Stage 4. Lacks `application-intake` and `applicant-record-keeping`: (a) add. | No sourcing stage: (a) add, with intake and record keeping. |
| 5 screening | Second half of stage 4. Lacks `screening-criteria-definition` (optional, so no record needed). | Stage 5. As the shape. | Stage 5. As the shape. | Stage 4. As the shape. |
| 6 selection | Stage 5. Slot: `member-selection-and-hiring` (fills two slots). As the shape. | Stage 6. Slot: `member-selection`. As the shape. | Stage 6. Slot: `member-selection`. Adds `conduct-and-conflict-of-interest-application`: (b). | Stage 5. Slot: `member-selection`. Adds `decision-conflict-handling`: (b). |
| 7 employment | Stage 6. Slot: `member-selection-and-hiring`. Shared capabilities as the shape. | Stage 7. Slot: `hiring-under-corporate-procedures`. Lacks offer, background check, eligibility verification: (a) add. | Stage 7. Slot: `hiring-within-corporate-procedures`. Lacks the same three: (a) add. | Stage 6. Slot: `team-hiring-within-procedures`. Lacks the same three: (a) add. |
| 8 close | Stage 7. Lacks `applicant-record-keeping`: (a) add. | Stage 8. As the shape. | **Missing**: (a) add. | **Missing**: (a) add. |
| Beyond the shape | – | – | Stage 8, placement and workplace set-up (`mgmt:capability/technical-team-placement`, `mgmt:capability/joiner-and-leaver-setup`): **(b)**. Joiner set-up is already in `mgmt:journey/new-hire-employment`; placement of a person the team itself selected may be drift from the graduate-placement journey. Steward to confirm. | Stages 7 and 8, onboarding and allocation of responsibilities: (a) move to an onboarding journey; the Management Team has none, so that is a **gap**, or (b) keep as two added stages. |

Notes on the mapping:

- Two teams apply the conflict-of-interest rule during selection, and the Product Team has `pt:capability/conflict-of-interest-handling` but does not use it here. If the steward confirms the two (b) entries, that is a seventh slot in stage 6 and not a deviation.
- The Product Team has one capability where the other three have two. The method allows it. Whether to split it is a capability question for the Product Team's Team Management agent, not a method question.
- Unfilled slots found: need identification (Product Team) and vacancy definition (Product, Technical, Management). They are named as gaps, not invented as capabilities.
- By this mapping no team needs an `omit-stage` or `move-stage` once the (a) items are aligned; every remaining difference is an added capability or an added stage.

### 8. Questions for the steward

1. **Where do the abstract shapes live?** In the Management Team's graph and catalog (proposed, no new folder), or in a shared fifth graph with its own prefix (cleaner, but four scripts and a new catalog change)? This fixes the id scheme and where the shared specifications and contracts are kept.
2. **May a proposed deviation (a reason, no decision yet) stay in a graph as a warning, or must every deviation carry a decision before it is merged?** The first lets the agents record candidate differences for a later review; the second makes the steward a gate on every difference.
3. **Is a slot's specification and contract written once, with team bindings, as proposed, or does each team keep a full specification and contract of its own that is only checked against the slot?** This decides whether the entries already written per team are merged or kept.
4. **Does the Product Team's generic model (one shape for every Product Team) use the same mechanism when a product's own ontology differs from it?** If yes, the method must work across repositories, and `is_a` would point at an id outside the repository.

## Cross-team conflicts

- **Where the abstract nodes live** (`.claude/agents/mgmt-strategy-governance.md` governs the repository; this agent owns the method). Changes: none of a journey's stages, a capability's owner or a specification's outcome, but it is question 1 because it fixes the method's shape.
- **Technical Team placement** (`ontologies/technical/knowledge-graph/graph.yaml` uses `mgmt:capability/technical-team-placement` in the team's own hiring journey; the Technical domain map says the team selects its own members). Changes a journey's stages. Already recorded as a gap on `tech:journey/graduate-and-developing-employee-placement`.

## Open questions and knock-on effects

- Adopting the method touches: `ontologies/_schemas/README.md` (five property names: `abstract`, stage `key`, stage `of`, `deviations`, edge `optional`), `scripts/validate_graphs.py`, `scripts/generate_capability_maps.py`, `scripts/journey.py`, `scripts/validate_catalog.py`, `.claude/skills/run-journey/`, rule 23 and guide 9 in `guidelines/product-ontology/` (as *Proposed*), and the counts in `CLAUDE.md`.
- Aligning hiring touches all four graphs and journey maps, and the typed capability edges and competency questions that cite stage numbers of the present journeys (for example `basis: "bss:journey/member-hiring stages 6 and 8"`).
- Parked, not for the steward now: decision references have no ids (file and date are used); shared error codes for abstract contracts; abstract roles.
- The Management Team has no onboarding journey for its own new members.
