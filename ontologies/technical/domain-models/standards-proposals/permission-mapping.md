---
id: tech:standards-proposal/permission-mapping
status: draft
owner: Technical Team (Architecture & Standards)
contributors: [Technical Team (AI & Agent Engineering)]
sources:
  - ontologies/management/domain-models/reviews/open-register-3/CHOICES.md (P-79, option A)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (recommended option accepted on every policy question)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-026, tech4-094)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (tech5-021, tech5-076)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (E-05)
---

# Standards proposal: mapping permissions to generated tools

**Status: draft, not yet submitted.** The content is decided (The Board, P-79, option A, third open register, 10 December 2026). It waits for the evidence row tech5-076 (E-05: the owners state the question, then the research librarian researches it). Until Standards approves, `tech.not-ready.permission-mapping-standard-not-approved` stays.

**What is proposed.** A standard for every tool generated from a tool design (`tools/operations/*.yaml`), with six rules:

1. A tool exists only for an operation that has a permission entry.
2. The tool carries exactly that permission, no more.
3. An approval the operation requires stays with the tool.
4. No agent-callable tool is generated for an operation marked "no agent".
5. The operation's personal-data flag is carried to the tool.
6. Any widening of what a tool may do beyond its permission is a failed test.

**The question for the evidence (E-05; Proposal, stated with `tech-ai-agent-engineering`).** Which published security or access-control guidance supports these six rules as a practice? In particular: (a) for least privilege, that a generated tool carries exactly the permission of its operation; (b) for human approval of an AI agent's action. Jurisdiction: US federal guidance first (for example NIST publications), then Canada federal (for example the Canadian Centre for Cyber Security), on the allow-listed hosts only. State law is parked (E-03). No law is known to require these rules; the evidence sought is guidance, not a legal duty. Which hosts are allowed is for `research-librarian` to check in `.claude/research-sources.yaml`.

**Decision.** Standards (Management Team, Shared Operations) decides, with the CTO agent's agreement. This file's status becomes `proposed` when it is submitted, and `approved` only once Standards' decision is recorded in the Management domain map's "Decisions from review".
