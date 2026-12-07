---
id: mgmt:domain-model/review/survey-responses/round1/tech-delivery-practices-tooling
status: draft
owner: Management Team (Governance)
---

# Round 1: Delivery Practices & Tooling (Technical Team)

Responses to the steward survey, section "Delivery Practices & Tooling (Technical Team)". All proposals; none is a decision.

| # | Outcome | Response | Because | Missing |
| --- | --- | --- | --- | --- |
| 1 | Answer A | The row to SRE and DevOps becomes "reliability and observability practices & tooling" and carries recovery, incident and capacity-planning practice from Reliability & observability practices; backup and recovery requirements still travel the standards path. Needs agreement from `pt-product-development`. | Technical domain map: subdomain scope "reliability practices and monitoring tooling that teams operate themselves"; Technical "Decisions from review" (backup and recovery requirements: Technical proposes, Standards approves) | |
| 2 | Answer A | The runbook practice sits in Reliability practice guidance; Incident practice guidance points to it, and on-call stage 2 uses Reliability practice guidance. | Technical graph description of Reliability practice guidance; runbooks serve routine work too | |
| 3 | Answer A | A lesson from an incident goes directly into Incident practice guidance as an input; Product Team innovation intake leaves the journey. | Innovation intake is for innovations bound for generalization (Experimentation & Innovation scope in Technical domain map); principle ranking does not change this | |
| 4 | Answer A | CI/CD practices & pipeline tooling releases pipeline tooling directly to Product Teams on the "pipeline tooling, CI checks" row, versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder. | Technical domain map (CI/CD scope: its own tooling); Technical Team demonstrates rather than polices; four-eyes guards error without gating teams | |
| 5 | Answer A | The contract-change journey runs the Documentation and permissions checks after the documentation update and before deployment, in the team's own pipeline. Needs agreement from `pt-product-development`. | Technical domain map: CI checks "reject missing or stale documentation and permissions" | |
| 6 | Answer A | Tooling from CI/CD practices & pipeline tooling is optional; its check result is accepted evidence, or the team declares the change with its own proof; either goes to Shared services management. Needs agreement from `mgmt-shared-operations`. | Technical "Decisions from review" (Management tracks a mandatory change; Technical supplies method and tooling; CI/CD supplies the tooling); Technical Team demonstrates rather than polices | |
| 7 | Answer A (leaning) | Agent action trail tooling (Automation & agent tooling) records and reads the trail as one component; Agent action observability (Reliability & observability practices) adds practices, dashboards and alerts on top and can export to Security monitoring. | The two graph descriptions already split recording and observing; whether Security monitoring takes agent activity belongs to `bss-data-management-security`, and the split needs `tech-ai-agent-engineering` | |
| other 8 | Answer A | A product's shipped component inventory sits in Product engineering; DevOps uses it in the pipeline and CI/CD practices & pipeline tooling supplies the tooling. | Product Team graph; owning domain (Product Development) recommends A | |
| other 9 | Same as Architecture & Standards 1 | Answer there (recommended: a decision row or another decision log with a stable id). | Survey routes it there | |
| other 10 | Cannot respond | Where approved help content reaches customers is not this domain's question. | Survey: no recommendation; Product Development routes it to `pt-customer-experience` | other team: `pt-customer-experience`, publishing help content to customers sits with customer support and education |
| other 11 | Same as Product Development 15 | Answer there (where usability session material is kept, under Business Support's privacy policy). | Survey routes it there | |
| other 12 | Same as AI & Agent Engineering 3 | Answer there (recommended: a permission-mapping check against an approved standard, with release waiting on it). | Survey routes it there | |
| other 13 | Same as Knowledge Engineering 5 | Answer there (recommended: neither side changes automatically; the difference is listed for both stewards). | Survey routes it there | |
| other 14 | Same as Knowledge Engineering 7 | Answer there (who holds a research method pilot's records). | Survey routes it there | |
