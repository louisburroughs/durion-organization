---
id: mgmt:review/open-register-2-confirm-round-3-pt-product-development
status: draft
owner: pt-product-development
---

# Round 3: `pt-product-development`

Items asked of this agent (`ROUND-3.md`): Q-049 only.

## Q-049: typed `requires` edges for facilitation, escalation and product handover

Q-049 (`QUESTIONS.md` line 382) covers three edges. Only one touches Product Development: the one ending at `pt:capability/on-call-and-operating-procedures` (SRE). I answer that one.

### `product-handover` to `on-call-and-operating-procedures`: can live with, exact answer below

**Answer (it rests on a recorded decision, so it is not a Proposal):** keep **one** edge, `pt:capability/product-handover` **`requires`** `pt:capability/on-call-and-operating-procedures`. It runs from Product handover to On-call and operating procedures, and it applies only to confirming a transfer's handover.

- **Basis:** Product Evolution 14 (`ontologies/product-team/domain-models/decisions-steward-survey.md` line 129): "handover requires an agreed plan, complete version history and approved runbooks, and receiving members on call with production access." That decision names what the handover depends on, and SRE's capability produces both the approved runbooks and the receiving members' on-call arrangement. The edge type is therefore `requires`, not `precedes`. Product Evolution 15 (the on-call overlap during a transfer) agrees with it.
- **The edge is already in the graph:** `ontologies/product-team/knowledge-graph/graph.yaml` line 26242, with this basis and note. It matches the handover contract's own table (`contracts/product-handover.md` line 119, precondition 3, and the error `pt.not-ready.transfer-handover-conditions-not-met`). No new graph edge is needed. The work is to bring my side's contract into line.
- **What changes on my side (work for the apply, in Product Development's files):**
  1. In `ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md`, Related capabilities, replace the row "`product-handover` precedes `on-call-and-operating-procedures`" (line 93) with the `requires` row: "Approved runbooks and receiving members on call, before a transfer's handover is confirmed (Product Evolution 14; `product-handover` precondition 3)". The graph has no `precedes` edge in this direction. The row is stale, and keeping a `precedes` beside the `requires` would only repeat the order the `requires` already gives.
  2. Remove the "Not reported" paragraph (line 98), and in open question 1 (line 112) remove "a `requires` edge from Product handover to this capability is listed for the steward". Product Evolution 14 settles it.
- **Condition on the edge's note:** the `requires` holds for confirming a **transfer's** handover (stage 7 of `pt:journey/product-transfer`). It does not make a handover to cover wait for the receiving cover to be on call. Product Evolution 14 is about transfers, and how cover is arranged is the Management Team's (Product portfolio management). Where the cover journey (`pt:journey/product-cover-handover`) needs the same dependency is for `pt-product-evolution` to say. I do not ask for the edge to be widened.
- **Unchanged:** guarantee 2 of my contract (on-call duty is never placed on a member who has not agreed, including by a transfer decision) and guarantee 6 (the overlap). The `requires` does not let the handover put members on call. It waits until they have agreed. The receivers' production access is a separate `requires`, to `bss:capability/access-provisioning`, which is not mine.
- **Agreement:** `pt-product-evolution` owns `product-handover`, the source of the edge. Its contract already carries the `requires`, so I see nothing to object to. Its confirmation in this round would close the item.

### `facilitation-and-mediation-requests` and `bss:capability/consensus-facilitation` to `deadlock-escalation`: stand aside

Neither end is in Product Development. The edges belong to `pt-management` (`deadlock-escalation`, `facilitation-and-mediation-requests`) and `bss-coaching-advice` (`consensus-facilitation`).

## Objections

None.
