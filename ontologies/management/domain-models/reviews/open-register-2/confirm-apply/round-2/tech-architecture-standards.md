---
id: mgmt:review/open-register-2-confirm-round-2-tech-architecture-standards
status: draft
owner: tech-architecture-standards
---

# Round 2: `tech-architecture-standards` (Architecture & Standards)

Brief: [`../ROUND-2-BRIEF.md`](../ROUND-2-BRIEF.md). Collation: [`../ROUND-2.md`](../ROUND-2.md). My round-1 answers: [`../round-1/tech-architecture-standards.md`](../round-1/tech-architecture-standards.md). Items listed for this agent: Q-004, Q-014, Q-047, Q-118, Q-119, Q-122, Q-123, Q-126, Q-130.

Files read for this round, besides the collation: `round-1/tech-ai-agent-engineering.md` (Q-119), `round-1/tech-experimentation-innovation.md` (Q-118, Q-123), and the contracts `ontologies/technical/knowledge-catalog/contracts/mcp-tool-catalog-generation.md` (input "The permission-mapping rules", precondition 4, guarantee 6), `security-policy-incorporation.md` (guarantee 6, the `tech.declined.generator-check-sits-in-mcp-tool-generation` row) and `standards-publication-and-guidance.md` (input "The approved standard", from `mgmt:capability/standards-publication-and-versioning`).

No policy content is given here: no figures, limits, periods or rule text.

| Item | Response |
| --- | --- |
| Q-004 | **Can live with** the candidate wording: options (a) and (b), not (c). |
| Q-014 | **Stand aside.** Not a code of this domain. |
| Q-047 | **Stand aside.** None of the codes is in this domain. |
| Q-118 | **Can live with** the candidate wording. |
| Q-119 | **Objection** to option A. **Can live with** option B. See below. |
| Q-122 | **Can live with** the candidate wording (fold). |
| Q-123 | **Can live with** the candidate wording. |
| Q-126 | **Can live with** the candidate wording. |
| Q-130 | **Stand aside.** Not codes of this domain. |

## Q-004

**Can live with** the candidate wording, which is my round-1 answer and `tech-knowledge-engineering`'s: remove `tech.undecided.standards-consultation-before-submission` with no replacement from `ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal` and `standards-publication-and-guidance`. The hearing of binding teams is checked once, in `standards-proposal-drafting` (`tech.not-ready.binding-teams-not-heard`, tech2-034).

## Q-118

**Can live with** the candidate wording: the trial rule of AI & Agent Engineering 9 applies to every technology trial in Practical experimentation, and `tech.undecided.trial-licence-terms-not-defined` is replaced by `tech.not-ready.trial-awaits-licence-clearance` (with `tech.declined.customer-data-in-early-trial`).

From this domain's side (Component sourcing), the extension changes nothing in who gives licence clearance or in how a build-or-buy recommendation is made, and the candidate wording says so ("Who gives licence clearance is unchanged"). Whether a given licence allows evaluation use stays evidence (E), as the collation records, and is not answered here.

## Q-119 (Differ)

**Objection to option A** (`mcp-tool-catalog-generation` `requires` `security-policy-incorporation`).

What I object to: the edge would say that MCP tool generation depends on Security policy incorporation. It does not. It depends on an **approved** permission-mapping standard. The repository already says so:

- `mcp-tool-catalog-generation.md`, input "The permission-mapping rules": they come from "Technical standards, once Standards has approved them".
- `mcp-tool-catalog-generation.md`, precondition 4 and the code `tech.not-ready.permission-mapping-standard-not-approved`.
- `security-policy-incorporation.md`, guarantee 6: that capability only carries policy into a *proposed* standard, which "may be" the permission-mapping standard. The standard could equally be drafted in `standards-proposal-drafting`.
- `standards-publication-and-guidance.md`: an approved standard comes from Standards (`mgmt:capability/standards-publication-and-versioning`), not from any Technical capability.

So option A would state a dependency that neither contract promises, and it would point at the wrong side of the proposal-and-approval line that this domain exists to keep (Technical Team proposes, Management's Standards approves). That is wrong for this domain, not just a different preference.

**Can live with option B** (remove the edge, do not redraw it to `security-policy-incorporation`).

On stage 3 of `tech:journey/mcp-generator-release`: I can live with `tech-ai-agent-engineering`'s addition of `tech:capability/mcp-tool-catalog-generation` to stage 3. Whether `security-policy-incorporation` stays in stage 3 I leave to `tech-ai-agent-engineering`, which owns the journey stage; my round-1 view is that it leaves, since its contract does no generator check (guarantee 6). `tech-ai-agent-engineering` said in round 1 it can live with that "provided the `requires` edge to the rules' source is drawn", which brings me to the point below.

**What would change my mind**, either of:

1. A team decision that the permission-mapping standard is always drafted in Security policy incorporation. Then I could live with option A, with a note on the edge that Standards' approval lies between the two capabilities.
2. Option A redrawn to the real source of the approved rules: `tech:capability/mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning` (the capability that publishes approved standards, as `standards-publication-and-guidance.md` names it). I could live with that edge; it meets `tech-ai-agent-engineering`'s condition ("if `tech-architecture-standards` names a different capability as the source of the approved rules, the `requires` points there instead"). It is a cross-team edge, so it needs agreement from `mgmt-shared-operations` (Standards), which is already named on this item, and from `tech-ai-agent-engineering`.

If (2) is agreed by both, the crossed positions agree and the item no longer differs.

## Q-122

**Can live with** the candidate wording: fold the publish operation and `billing-integration-released` into Component maintenance and release, one event for one release. As in round 1, I can also live with `pt-product-development` choosing to consume `component-release-published` filtered to the standard billing integration instead of a specific event, provided the event's fact names the component. This needs `pt-product-development`'s agreement on the receiving side; nothing in this domain changes either way.

## Q-123

**Can live with** the candidate wording: `tech:capability/standards-proposal-drafting` takes teams' requests; no capability is added.

`tech-experimentation-innovation`'s condition is met: the `innovation-packaging` contract's error row (line 85) may now name `tech:capability/standards-proposal-drafting` as the one intake, not only the subdomain. Its change-of-mind case (intake needing a different mode or accountable role from drafting) does not arise: the proposed operation `record-standard-request` is the start of a draft, recorded under the same capability's mode and role.

Not answered here, as in round 1: which context-map row a request from another team travels on. That is for `context-map-cartographer` with the requesting teams.

## Q-126

**Can live with** the candidate wording. This domain's nine doubtful codes stay open as in my round-1 file. On the codes other agents answered that touch this domain's capabilities: I can live with `tech-delivery-practices-tooling` retiring `approved-backup-requirements-route-to-practice` once the cartographer confirms the row Standards to Reliability & observability practices (the requirements are proposed in `backup-and-recovery-requirements-proposal` and approved by Standards; the route to the practice is not this domain's), and with `tech-knowledge-engineering`'s proposal on `guideline-retirement-drafting-not-defined`, as I said in round 1.

## Cross-team conflicts

- **Q-119** touches the Management Team's Standards side if option (2) above is taken: needs agreement from `mgmt-shared-operations`. What it would change: a typed capability edge and, through `tech-ai-agent-engineering`'s proposal, the capabilities used by stage 3 of `tech:journey/mcp-generator-release` (a journey's stages). No capability's owner changes.
