# Approval round 4b: journeys (brief)

The Board, 15 December 2026: roles first (round 4a, done), then journeys. Same three steps as rounds 2 to 4a: the owner reviews, its team consents, the Management agents agree for Governance, The Board confirms.

## What is approved

For each of the 545 journeys: its **name**, its **description**, its **home domain**, the **order of its stages**, and the **capabilities** (`uses`) and **roles** each stage names. Capabilities and roles are already accepted (rounds 3 and 4a); this round approves how a journey uses them.

**Gaps are not approved.** A stage's `gap` stays open as a point on that stage and goes into one list for later work. This round neither writes nor answers gaps, except one a recorded decision already settles (kind 6).

## Who reviews what

The agent of the journey's **home domain** reviews it. Its list is in `/tmp/claude-1000/s/594408340393/scratchpad/r4b/<agent>.md`, generated from the graphs: each journey with its stages, each stage's capabilities (with ids), roles and gap. The team consent round then lets other agents check stages that use their capabilities.

## What to flag

| Kind | Flag when |
| --- | --- |
| 1 | Stage order is wrong (a stage needs the result of a later one). |
| 2 | A stage uses the wrong accepted capability, or misses one that exists (name it by id). A capability that does not exist stays a gap: do not propose new capabilities. |
| 3 | A stage names the wrong role, or misses the accountable role of a capability it uses. |
| 4 | The name, description or a stage contradicts a recorded decision (cite file and row). |
| 5 | Wording: name or description unclear, says who instead of where, names a technology or vendor. |
| 6 | A gap is already settled by a recorded decision: propose removing it, citing the decision. |

Not a flag: a journey another team also runs in its own way; a gap you would like answered but no decision settles.

## How to write a finding

Write only `findings/<agent>.md` in this folder:

```
# <agent>: round 4b findings
| Journey id | Stage | Kind (1-6) | Source | Proposal |
```

- *Stage*: the stage number, or `-` for the name or description.
- *Proposal*: exact Old and New text for wording; for a stage, the exact change (move stage 3 before 2; on stage 4 replace `<id>` with `<id>`; add role `<id>`; remove the gap).
- End with "No other findings: I consent to the rest." Keep it under 700 words. Labelled Proposals only; never invent a decision.

Human Resources: *Closing the payroll year* (`mgmt:journey/year-end-payroll-reporting`) still has a gap that round 3 left for this round (payroll returns are filed in Payroll & benefits).
