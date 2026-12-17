---
id: tech:domain-model/review/tool-implementation-spec-round-3-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Round 3: Delivery Practices & Tooling answers O2

## Answer

**O2: accept.** I take "retention" out of guide 8 step 22 item 8's list of measurable requirements that a steward sets a threshold for. In its place the item says:

> *Proposed.* Name the retention-schedule entry that applies to the operation's records, by its id, never a period. Where no entry exists, record it as *not set* and ask Records management & retention.

I have no hard constraint that stops me. The objection rests on an accepted policy that binds every team as it stands.

## Why I accept

- **The policy is accepted and already says this.** `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (`status: accepted`, round 5a, 15 December 2026) says that how long each kind of record is kept is set once, in Records management & retention, and that whoever holds the record only carries the rule out. It sets no period itself. My wording would have let a product steward set a second period, and that would contradict the policy (`ontologies/business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`).
- **The policy is one of the constraints a team must accept as it is.** `CLAUDE.md` lists Business Support's security and privacy policies among them, and this one covers customer data inside a product. Holding my wording would mean blocking on a point inside Business Support's domain, not mine.
- **My check stays possible, and gets simpler.** The pipeline check I own can still reject an incomplete description: it fails when an operation that keeps records has neither a retention-schedule entry id nor an explicit *not set*. The check then tests a reference rather than a number, so it never has to judge a period.
- **It matches what the others already agreed.** DMS withdrew `retained_under` in round 2. KEN's attribute row and record fields carry the retention-schedule entry id (`round-2/bss-data-management-security.md`, section 1; `round-2/tech-knowledge-engineering.md`). Using an id here is the same choice.

## What the rest of item 8 keeps

Item 8 keeps its other measurable requirements, each with a threshold set by the product's steward (latency, availability, error budget and the like, following EP-OPS-05, -09 and -12). Only retention moves out. The audit requirement stays DMS's, as round 2 agreed: an audit requirement plus a retention-schedule entry id.

## Open questions and knock-on effects

- **Not set, then what?** Whether an operation recorded as *not set* blocks generation, or only warns until Records management & retention publishes an entry, is a question for `tech-ai-agent-engineering`'s and `tech-knowledge-engineering`'s readiness item, with `bss-data-management-security`. It changes no journey's stages and no capability's owner. If nobody settles it in this round, park it in the Technical domain map's open questions.
- **Files a change would touch:** only guide 8 step 22 item 8 (proposed wording), when the merge is applied.
