---
id: mgmt:review/open-register-3-apply-3-confirm-tech
status: draft
owner: knowledge-steward (Technical Team)
---

# Confirmations K-01 to K-29: Technical Team files

Source: `CONFIRMATIONS-3.md`. Only Technical files were changed (no context-map table, generated file, diagram or agent).

## Carried through

- **K-01, K-03, K-04, K-05, K-06 (escalation).** "Mediation" became consensus facilitation by a Coaching & Advice member outside the debate. The Management Team's decision binds only on a decision that belongs to the team, after the team and facilitation both fail; on a hiring decision it is input and the matter goes back to the team, with no vacancy and no hand-over until the team agrees (the team may withdraw the need). A Management decision cannot set a member's TMLU. Changed in: the Escalation to management entry, contract, specification and tool design; Consensus decision-making; Member selection; Hiring within corporate procedures (entry and contract); the escalated-hiring cross-domain contract; Team decision record keeping; TMLU negotiation and review; Profit share allocation; budget, work planning and research agenda entries, contracts and specifications; the journey outcome of `tech:journey/unresolved-issue-escalation`; the domain map (rows and the closed open point).
- **K-16.** Decision 14 is scoped to Technical experiments in `decisions-steward-survey.md`, the Product Team innovation intake and Cross-context validation entries, contracts and tool designs.
- **K-21.** The four allowed kinds of sandbox data are stated in the sandbox policy (point 4) and in the sandbox entries, contracts, specifications and tool designs. `tech.undecided.sandbox-data-rules-not-stated` is retired with replacement `tech.declined.data-not-allowed-in-sandbox` (widened); eight contracts and tool designs now use the declined code; the stage 4 gap of `tech:journey/sandbox-lifecycle` is removed.
- **K-22.** Settled in the Advancement and transfer reporting contract (open question 2) and entry, and stated in Transfer candidate availability.
- **K-25.** "The Board to confirm" removed from tech3-021 and tech3-025; tech3-027 stays out.
- **K-26.** Settled in Member transfer handover (entry and contract); the receiving Management role stays open.
- **K-27.** Edge `tech:capability/mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning` added to the Technical graph; row added to the generator contract's "Related capabilities"; open question 2 reworded.
- **Decisions.** 14 rows added to `ontologies/technical/domain-models/decisions-steward-survey.md`, "Points confirmed (CONFIRMATIONS-3)".

## Checks

`validate_graphs.py` 0 errors; `validate_catalog.py` 0 errors; `validate_tools.py` OK (368 warnings, as before).

## Left

- Competency questions that cite the retired sandbox code keep their retest flags; not retested.
- Specification scenario wording was widened only where it listed the allowed data; no scenario was added for public data or non-personal artifacts.
- Whether a copy of a product's own application counts as a Durion non-personal artifact is not stated (Technical transfer experiments).
- The Management-side records and the context-map rows (K-02, K-07, K-28 and tech3-037) belong to the other stewards and the cartographer.
- Generated files (indexes, permissions, access capabilities, lexicon, maps, agents) were not regenerated; the domain map changed, so the agents need `generate_agents.py`.
