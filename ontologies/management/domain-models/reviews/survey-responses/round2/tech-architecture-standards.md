---
id: mgmt:domain-model/review/survey-responses/round2/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Round 2: Architecture & Standards (Technical Team)

Objections of `tech-architecture-standards` to the other Technical agents' round 1 responses. All are proposals; none is a decision.

| Agent | # | Objection | What would change my mind |
| --- | --- | --- | --- |
| tech-ai-agent-engineering | 8 | Answer A makes Component maintenance and release (Reusable frameworks & components) the release approver for all AI & Agent Engineering tooling. The Technical domain map gives Reusable frameworks & components "shared frameworks and components that products embed" and the one register of what was recommended and who adopted it ("How many registers…"), not release approval over another domain's tooling. It also contradicts Architecture & Standards round 1 #10 (tooling is released by the domain that builds it) and Delivery Practices & Tooling round 1 #4 (pipeline tooling released by its own domain), giving two release routes inside one team. I can live with: the owning capability approves build and release, a failed validation or packaging withdraws the approval, and every released version is entered in the one register (AI & Agent Engineering #1). | A recorded decision, or the team's agreement, that a given AI & Agent Engineering item is a shared component products embed (for example an agent framework taken into the maintained set); for that item alone, release through Component maintenance and release is acceptable. |
