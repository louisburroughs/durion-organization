# Apply 3, confirmations: Management steward

Carries The Board's answers K-01 to K-29 (`../CONFIRMATIONS-3.md`, 10 December 2026) into Management files. Everything is `status: draft`. Nothing was committed. Context-map tables and generated files were not edited. Checks: `validate_graphs.py` passes (0 errors, 0 warnings: the two branch warnings are gone); `validate_catalog.py` has no Management error (its four errors are in Business Support files another steward is changing); `validate_tools.py` passes.

## Applied

- **K-03** (Board's own): the Management Team's decision binds only on a decision that belongs to a team, after the team and Business Support's facilitation have both failed; on hiring it is input and the matter goes back; a reserved matter is not decided this way. Changed in the escalated deadlock resolution entry, contract, specification (two scenarios, one renamed "input"), tool design and policy; the common consensus decision-making entry, contract and specification; the graph (journey description and outcome); the domain map ("Consensus decisions & escalation" row, the escalation row in Decisions from review, the introduction text). Strategy & Governance 6 is marked as replaced for team decisions.
- **K-01** wording: "mediation" changed to "facilitation" in the domain map rows, the policy and the contract.
- **K-02, K-05, K-06**: recorded in the decisions file; no Management file said otherwise.
- **K-04**: the open question about a hiring decision still without consensus is settled in the escalation entry, contract (question 8) and policy; the common contract notes it.
- **K-07**: the Management Team's Consensus facilitator records a referral to The Board. Written into the escalation entry, contract (question 7 narrowed), policy, Board reporting contract and tool design, and the own-deadlock-handling entry and operation note (the facilitator was already the caller of `hand-over-matter-to-board`). The graph edge from the role to `escalated-deadlock-resolution` now says so. No operation exists for a team's matter, so no caller was added.
- **K-08**: R-16 replaces mgmt-081 on who approves; Identity & access management still checks and grants as a separate step (company software administration entry, contract, tool design).
- **K-09**: safeguards added (reads only for the team's work, every read logged, no AI agent reads content, no copies) in the member TMLU record keeping entry, contract (guarantee 10) and tool design.
- **K-10**: R-13 replaces Finance & Investor Relations 4 and 9 on the release (treasury controls administration entry and tool design).
- **K-11**, **K-12**: "listed for confirmation" replaced by the confirmed reading (finance system configuration, the records-to-preserve contract, financing counsel instruction, term sheet negotiation).
- **K-13** (Board's own): the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, an existing Workplace technology & support role) records the use. Break-glass access custody entry, contract, tool design (`record-emergency-access-use` caller), product cover arrangement entry, contract and tool design, and the graph (the Business Support Access administrator leaves stage 4 of *Holding and using emergency access to critical accounts*; it stays in stage 1, registration).
- **K-15**: bonus payout guarantee 6 now pays a leaver pro rata (contract guarantee and error row, entry, specification scenario); the graph description of corporate bonus rule setting follows.
- **K-17**, **K-18** (Board's own): the signature limit applies to purchases only; the Management Team sets the upper dollar cap (delegated limit setting, above-limit price and purchase decisions, corporate purchasing contract, two tool designs). The cap's figure is still not given.
- **K-23** (Board's own): a credit or refund is booked as a cost. The profit participation policy (points 4 and 5) and the rule-setting entry no longer say it lowers revenue. Distributable profit is now worded as revenue after sales taxes, minus credits and refunds (as costs), minus direct costs. The effect on profit is the same; this wording of point 4 is mine, taken from K-23, and the domain agent should check it.
- **K-24**: the escalation entry's conflict-of-interest item is marked settled (P-40 the meeting, P-27 the record, every team).
- **K-25**: the two branches of `mgmt:journey/corporate-vendor-lifecycle` carry the decision; the validator warnings are gone.
- **K-26**: member selection entry says a Technical member may move into the Management Team through its own hiring.
- **Domain map**: open question 13 now points to `CONFIRMATIONS-3.md` and leaves Part 2 of `LEFT-OPEN-3.md` open.
- **Decisions file**: new sub-heading "Points confirmed (CONFIRMATIONS-3)" with a row for each of K-01 to K-29 and what each supersedes.

## Not applied, with reason

- **K-27**: the edge `tech:capability/mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning` starts in the Technical graph (the Technical steward's note names it a Technical graph cross-team edge). Not added here.
- **K-14, K-16, K-19 to K-22**: Product Team or Technical Team points; no Management file cites them.
- **K-28, K-29**: context-map rows; the cartographer's.
- **K-07, operation**: no operation records a team's matter for The Board; which capability holds it stays open.
- **Sweep of "Governance" as where a dispute ends** (service agreement contract guarantee 9, service catalog rule, research agenda): not changed; the Management Team is a party there, and the sources do not say how K-03 applies.
- **Board's answer on hiring**: kept as "direction" (C-32); K-03 speaks of the Management Team's decision, not The Board's.
- **Strategy & Governance 6 elsewhere** (the CEO or CTO who is a party steps aside): kept for that point.
- Specifications and review notes that still say "direction" for a Management hiring outcome were changed only in the two specifications named above; older review notes and competency questions were not rewritten.

## Still open

- Which role judges that Accounting may be implicated (K-11, R-27); the upper dollar cap's figure; how a leaver's pro rata part is counted (K-15).
- Generated files (capability maps, `index.md`, `permissions.yaml`, agents) are the main session's to regenerate; the domain map changed, so `generate_agents.py` is needed.
