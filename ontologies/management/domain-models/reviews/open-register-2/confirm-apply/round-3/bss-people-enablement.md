---
id: mgmt:review/open-register-2-confirm-round-3-bss-people-enablement
status: draft
owner: bss-people-enablement
---

# Round 3: bss-people-enablement (10 December 2026)

This file covers People Enablement only (People-practice training & materials, Candidate screening support, Recruiting partner sourcing). I read [`../ROUND-3.md`](../ROUND-3.md), the "Round 3" section and the Q-067 result of [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md), the round-1 and round-2 files of `bss-procurement-advisory` and `bss-data-management-security` on Q-067 and Q-101, my own round-2 file, and the edges in `ontologies/business-support/knowledge-graph/graph.yaml` (lines 24605 to 24610 and 25473 to 25478). I edited no other file. This file gives no policy content.

Item for this agent: Q-067 (R3-4: the edges at People Enablement's external training and recruiting partner stages, named by `bss-procurement-advisory`).

**No objection.**

## Q-067: can live with

**Response: can live with** the Q-067 wording as agreed in round 2 (it follows Q-100 option (a), and nothing is applied until Q-100 is agreed). I also give the agreement `bss-procurement-advisory` asked for on the edges from this domain's capabilities:

1. **Stages.** I agree to adding `uses` `bss:capability/vendor-security-requirements` at these stages, keeping the guidance's `uses`:
   - `bss:journey/recruiting-partner-engagement` stage 3;
   - `bss:journey/recruiting-partner-sourcing-advice` stage 3.

   `bss:journey/external-training-programme-adoption` stage 3 already uses both, so nothing changes there. `bss:journey/external-programme-adoption` stage 2 belongs to `bss-marketing-analytics-enablement`, which has already confirmed it.
2. **Typed edges from my capabilities.** The two edges stay as they are, because the guidance stays at the check stage (`bss-data-management-security`'s round-1 point 5):
   - `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements-guidance`;
   - `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements-guidance`.

   Because the rule says ordering edges move to the capability that holds the check, each source also gets an edge to that capability (see the Proposal below). This is the same shape `bss-procurement-advisory` gave `sourcing-options-advice`.

### Proposal (for the apply; it rests on the Q-067 rule, Data Management & Security 12 and the Q-101 reading in `round-1/bss-data-management-security.md`)

- Add `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements`.
  - Basis: `bss:journey/recruiting-partner-engagement` and `bss:journey/recruiting-partner-sourcing-advice`.
  - Note: "Stage 2 before stage 3. The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`."
- Add `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements`.
  - Basis: `bss:journey/external-training-programme-adoption` (stage 2 before stage 3) and `bss:journey/external-programme-adoption` (stage 1 before stage 2).
  - Note: "A judgment that no provider fits needs no check (Q-101), so this is not `requires`."
- On the existing edge `external-training-programme-sourcing` `precedes` `vendor-security-requirements-guidance`, reword the note from "before the provider's check at stage 3" to "before the explanation of the check at stage 3". The check itself now sits in Security policy & risk.

To adopt this, the apply would need to accept it alongside the rest of Q-067. It needs nothing from another team. `bss-data-management-security` owns the target capability, and its consent to the Q-067 rule covers ordering edges into it. If it prefers no new typed edge here, I can live with keeping only the stage-order edges to the guidance.

## Cross-team conflicts

None.

## Open questions and knock-on effects

`bss.undecided.vendor-check-required` stays open, narrowed as in my round-2 file. It now covers only whether a provider that receives no personal or restricted data needs a check, and whether a renewal needs a re-check. Both points are for `bss-data-management-security` to answer. Q-067 does not change this.
