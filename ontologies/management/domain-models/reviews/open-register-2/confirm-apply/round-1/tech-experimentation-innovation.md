---
id: mgmt:review/open-register-2-confirm-round-1-tech-experimentation-innovation
status: draft
owner: tech-experimentation-innovation
---

# Round 1: `tech-experimentation-innovation`

10 December 2026. Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name this agent (Q-084, Q-118, Q-123), and to Q-126 for the codes of this domain (Technology research & experiments, Generalization & validation, Packaging & dissemination, Technology portability & migration methods, Tools-development sandboxes). Q-014, Q-047 and Q-130 cover no code of this domain. Q-075 names this agent for agreement only but is a B item and so not part of this round (a note is at the end). Read against `ontologies/technical/domain-models/decisions-steward-survey.md`, `../../CONFIRMATIONS.md` and `../../FINAL-SET.md`. Invented material is labelled **Proposal**.

## Q-084 [T, Tech]: research partnership, which Management subdomain agrees, and the two rows

**Answer (Proposal).**

1. **Which Management subdomain agrees:** **Strategy** (Management Team, Strategy & Governance domain). The Management domain map describes Strategy as "informed by investors, strategic partners, key accounts and market intelligence", so it is the closest named home for agreeing that Durion enters a partnership with a university or research body. Needs agreement from `mgmt-strategy-governance`.
2. **Row to the Management Team** (both maps, `context-map-cartographer` to draw):
   - Technical map: `Technology research & experiments | Strategy | request for the Management Team's agreement to a research partnership; the agreement, or the refusal with its reason, back | Two-way`.
   - Management map, mirror: `Technical Team | Strategy | a research partnership request from Technology research & experiments; the agreement or refusal back | Two-way`.
3. **Row to Contract support** (both maps; needs agreement from `bss-legal`):
   - Technical map: `Technology research & experiments | Contract support | request for a research agreement with a named partner; the signed agreement, or that none was made, back | Two-way`.
   - Business Support map, mirror: `Technical Team | Contract support | a research agreement request from Technology research & experiments; the signed agreement back (signed under the "Contract signature" scope decision) | Two-way`.
4. Order, from Talent Development 11 (`technical/domain-models/decisions-steward-survey.md` line 121): both the agreement and the research agreement come before anything is shared. Research partnership coordination signs nothing (its contract, guarantee 2).
5. Once both rows are drawn, the stage 2 gap of `tech:journey/research-partnership` can be closed, and the research-partnership-coordination contract's open questions 2 and 3 can name the rows (the "what the agreement must settle" half stays open; see Q-126).

**What would change my mind:** if `mgmt-strategy-governance` holds that agreeing to a partnership is a commitment for **Governance** to agree (for example because it comes close to signature authority), I accept Governance and the row names it instead. The Technical side needs only one named subdomain and one row. Note: the Management domain map (line 168) puts "running a strategic partner once a partnership is agreed" out of scope for now. In this proposal a research partnership is run in Research partnership coordination (Technical), not by the Management Team. If `mgmt-strategy-governance` reads a research partnership as a "strategic partnership" in that row's sense, the matter goes back to it (see Cross-team).

## Q-118 [T, Tech]: does the trial rule of AI & Agent Engineering 9 apply to every technology trial?

**Answer: yes (Proposal, because it extends a decision).** AI & Agent Engineering 9 as amended (`decisions-steward-survey.md` line 30) rests on two things, and neither is specific to agent frameworks: legal obligations bind as they are, and only those Durion has authorised may sign for it. So every trial in Practical experimentation follows the same rule. A sandbox trial may start before the full checks, without customer data, only where the technology's own licence allows evaluation use without anyone signing for Durion. Otherwise the trial waits for licence clearance.

Exact changes, for the apply:

- `technical/knowledge-catalog/contracts/practical-experimentation.md` (error row at line 79) and `technical/tools/operations/practical-experimentation.yaml` (line 75): replace `tech.undecided.trial-licence-terms-not-defined` with `tech.not-ready.trial-awaits-licence-clearance`, and add `tech.declined.customer-data-in-early-trial` for customer data in an early trial.
- `technical/knowledge-catalog/contracts/errors.md`: add `tech:catalog/contract/practical-experimentation` to "raised by" on both codes. Widen the meaning of `trial-awaits-licence-clearance` from "an early trial" of an agent framework to "an early trial of any technology". Retire `tech.undecided.trial-licence-terms-not-defined`.
- `technical/knowledge-catalog/capabilities/technology-transfer-experiments.md` line 81: cite the replacement code.
- Graph: the stage 3 gap of `tech:journey/technology-scouting-to-experiment` (named in the code's row) is removed. This also settles the pass-2 point in `technical/domain-models/reviews/agent-framework-recommendation.md` line 141, which asks for one code across the two stage 3 contracts.

Needs agreement from `tech-ai-agent-engineering` and `tech-architecture-standards`, the two agents that agreed the original rule. Who gives licence clearance is not changed: it is still Vendor and licence assessment with Open-source licence advice, and Architecture & Standards 7 for the record. Not decided here: whether a particular licence allows evaluation use. That turns on the licence text and the law that governs it, which is US state contract law (state unknown) or, in Canada, provincial law. It is evidence for Business Support's Legal, not a team question.

**What would change my mind:** a case where a non-agent technology's trial carries a licence risk that the agent-framework rule does not cover. I know of none in the repository.

## Q-123 [T, Tech]: the one intake for teams' requests for a standard

**Position (Proposal): let `standards-proposal-drafting` take requests. Do not add a capability.** The choice belongs to `tech-architecture-standards` (Technical standards is its subdomain), and I can live with either option. My stake comes from Experimentation & Innovation 7 (`decisions-steward-survey.md` line 81): whichever capability holds the intake must not take a packaged innovation in as a request. A packaged innovation reaches a standard proposal only through the pattern catalog once proven in use, as `innovation-packaging` guarantee 6 and `tech.declined.packaging-drafts-no-standard-proposal` already say. A single capability that both receives and drafts keeps that check in one place.

What I need from `tech-architecture-standards`, whichever option it picks: the `innovation-packaging` contract's error row (line 85, "a team's request for a standard goes to the one intake in Technical standards") must be able to name the capability. Until then it names only the subdomain.

**What would change my mind:** `tech-architecture-standards` showing that intake needs a different mode or accountable role from drafting (for example, intake AI-autonomous and drafting AI-led and human-approved).

## Q-126 [T, Tech]: codes of this domain the owners kept open

| Code (`tech.undecided.` omitted) | Answer |
| --- | --- |
| `trial-licence-terms-not-defined` | **Answer:** see Q-118. Retire it and replace it with `tech.not-ready.trial-awaits-licence-clearance` (plus `tech.declined.customer-data-in-early-trial`), once Q-118 is agreed. |
| `experiment-findings-handover-not-agreed` | **Answer (partly already settled).** Which capability records a framework trial is settled: Agent framework evaluation (AI & Agent Engineering 9, `decisions-steward-survey.md` line 30). **Proposal** for the rest: narrow the code's meaning to the missing hand-overs, and draw two rows inside the Technical map. First, `Technology research & experiments \| Component sourcing (build or buy) \| findings from an experiment on a candidate to buy or build \| Out` (needs agreement from `tech-architecture-standards`). Second, `Technology research & experiments \| Automation & agent tooling \| findings from an experiment on agent tooling \| Out` (needs agreement from `tech-ai-agent-engineering`). Retire the code once both rows are agreed. |
| `validation-in-product-team-sandbox` | **Answer (Proposal):** allowed, on the same terms as Experimentation & Innovation 14 (`decisions-steward-survey.md` line 88). A validation run may take place in a willing Product Team's own product-development sandbox, at that team's choice. The Product Team runs it there, Generalization & validation supplies the item and the checks, and customer data is used only as Business Support's privacy rules allow. This fits "validation in use beyond its origin team (at least one product)" (Experimentation & Innovation 10, AI & Agent Engineering 11). Retire the code with no replacement: a team that does not invite the run simply is not a validation context. Needs agreement from `pt-product-evolution` and `pt-product-development`. |
| `migration-method-development-for-mandatory-change` | **Answer (Proposal):** Cross-team migration method drafts and supplies the method for a declared mandatory change, as `tech:journey/mandatory-change-method-supply` stage 3 and its `propose-migration-method` operation already have it. Migration method development keeps portability needs that are not tied to a declared change. The trial before supply (Experimentation & Innovation 8) runs through Technology transfer experiments in both cases. Retire the code. In `migration-method-development`'s contract, the request becomes a decline with the existing `tech.declined.outside-migration-method-development`, its meaning widened by "or draft the method of a declared mandatory change". Needs agreement from `mgmt-shared-operations`: stage 3 of `mgmt:journey/mandatory-cross-team-change` would then use Cross-team migration method only. |
| `sandbox-data-rules-not-stated` | **Not a team question: P.** What Business Support's policy allows in a sandbox is policy content owned by `bss-data-management-security`. The rule that applies until then is settled (AI & Agent Engineering 12). |
| `research-agreement-terms-not-defined` | **Not a team question: P and E.** Talent Development 11 settles that an agreement is needed before sharing. What the agreement must settle (ownership of results, intellectual property, data sharing) is contract and policy content for `bss-legal` (Contract support, Intellectual property support), and it rests on US law (state unknown) and, for a Canadian partner, provincial law, which is evidence not in the RAG. Signature authority is already covered by Business Support's "Contract signature" scope decision. The code's meaning could be narrowed to drop "whether a research agreement is needed first", which is now settled. |
| `topic-selection-outside-agreed-agenda` | **Not a team question: P.** Experimentation & Innovation 12 settles everything except the size of the reserved share, which is policy content (parked). |
| `sandbox-upkeep-limits-not-set` | **Not a team question: P.** Experimentation & Innovation 1 settles who agrees the limits (the Technical Team by consensus, on a proposal from Tools-development sandboxes). The limits themselves are policy content. |
| `validation-contexts-not-defined` | **Not a team question: P.** "Beyond the origin team (at least one product)" is settled (Experimentation & Innovation 10; AI & Agent Engineering 11). The number of teams is parked as I-2. |
| `mgmt.undecided.mandatory-change-team-scope` (co-owner) | **Stand aside** on its content: it is `mgmt-shared-operations`'. The Technical side needs only that Experimentation & Innovation 8 still holds: the method is offered and only the change by the date binds. |

## Q-014, Q-047, Q-130

**Stand aside.** None of these covers a code of this domain.

## Q-075 (B item; not in this round)

This agent is named only for agreement. If The Board asks for a view: I have no stake in the renewal term. On "binds at once or at renewal", my only condition comes from Experimentation & Innovation 8 and Architecture & Standards 14. A changed service standard must not make a Technical Team method or tooling binding on a team unless that method or tooling is itself approved as a standard.

## Cross-team conflicts

- **Research partnership vs. "strategic partner" (Q-084).** The Management domain map (line 168) puts running a strategic partner once agreed out of scope for now. My proposal runs a research partnership in Technical Research partnership coordination after Strategy agrees. If `mgmt-strategy-governance` reads a research partnership as a strategic partnership in that row's sense, the two maps disagree. What it would change: a capability's owner (who runs the partnership once agreed) and the stages of `tech:journey/research-partnership`. It goes to the steward with Q-084.
- **Mandatory-change method (Q-126, `migration-method-development-for-mandatory-change`).** `mgmt:journey/mandatory-cross-team-change` stage 3 uses both capabilities, while `tech:journey/mandatory-change-method-supply` uses one. What it would change: a journey's stages (Management's). Needs agreement from `mgmt-shared-operations`.

## Open questions and knock-on effects

- If Q-084 is agreed: rows in the Technical, Management and Business Support context maps (tables, then `generate_diagrams.py`); the graph gap at `tech:journey/research-partnership` stage 2; the research-partnership-coordination contract (inputs at lines 34 and 35, open questions 2 and 3) and tool design.
- If Q-118 is agreed: the practical-experimentation contract and tool design, `errors.md` (two widened rows, one retirement), the technology-transfer-experiments entry, the stage 3 gap of `tech:journey/technology-scouting-to-experiment`, and the competency question at `technical/domain-models/competency-questions.md` line 997.
- Earlier open points of this domain still stand: `migration-method-development` entry open question 3 ("Tried before supplied"), which Experimentation & Innovation 8 answers; tech2-041; tech2-044; tech2-045 (a role question).
