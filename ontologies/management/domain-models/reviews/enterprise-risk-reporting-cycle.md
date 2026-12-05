---
id: mgmt:domain-model/review/enterprise-risk-reporting-cycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reporting the enterprise risk position

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/enterprise-risk-reporting-cycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`, `mgmt-human-resources-1`, `mgmt-risk-compliance-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | Is a residual key-person dependency of the Business Support Team reported to the enterprise risk register (bss:journey/key-person-cover-planning, stage 4), given the decision that nobody holds the company-wide view of key-person dependency and each team manages its own? | Stage 4 of bss:journey/key-person-cover-planning (kept or removed) and whether a scenario for it is written |
| `bss-team-management-1` | Must the team's own treatment of a risk be agreed by consensus before the report goes, and does the report itself need the team's consensus beyond the Work coordinator's approval? | The specification's outcome for the approval scenario, and the order of stages 2 and 3 in bss:journey/team-risk-reporting |
| `bss-team-management-1` | Should a context-map row carry each team's own risks from its Team Management domain to Enterprise risk (Business Support and Technical both lack one)? Without it the register's contract stops the report as arriving over a link not agreed. | The specification's outcome for 'reported once approved' (today the approved report cannot reach the register) and stage 1 of mgmt:journey/enterprise-risk-reporting-cycle |
| `mgmt-human-resources-1` | What level of aggregation keeps a person unidentifiable in a small company (a minimum group size, or another test), and does a report for a group below it get withheld or merged into a larger group? | The specification's outcome: today only a fact about one person blocks a report; a decided level would add a scenario and give the approving role a test. The same answer settles the matching open codes for engagement signals, well-being take-up, exit feedback and health and safety trends. |
| `mgmt-human-resources-1` | Does a team's own people-risk signal (for example a key-person dependency found in Team Management, or Business Support's and the Technical Team's team risk reports) go to Enterprise risk through aggregate people-risk reporting, or directly from the team? | The journey's stages: whether mgmt:journey/mgmt-key-person-dependency stage 5 uses this capability at all, and whether the team risk reporting capabilities in stage 1 of mgmt:journey/enterprise-risk-reporting-cycle precede this one or run beside it. |
| `mgmt-human-resources-1` | Do Talent retention and Employment & separation supply their trends already in aggregate, or does this capability read their records and aggregate them? | The specification's outcome and the tool design's personal-data flags: if it reads records, the compile step touches personal data and 'personal data stays in the subdomain that holds it' would not hold as written. |
| `mgmt-risk-compliance-1` | Is risk insight carried back to the reporting domains and teams over agreed context-map links, and to which (only Product portfolio management and Security policy & risk as the graph has it, or every reporter including Product Teams directly)? No row exists, so stage 6 of the journey cannot run on an agreed link. | The outcome of the risk insight sharing specification (who receives insight) and whether stage 6 of mgmt:journey/enterprise-risk-reporting-cycle reaches teams directly or through Product portfolio management. |
| `mgmt-risk-compliance-1` | When the domain that operates a control and Compliance do not agree on a fix (in particular a Product Team, to which an interface is never a routine approval gate), what follows: does Compliance's fix bind as a legal obligation, or is it escalated? | The control remediation follow-up specification's outcome (a scenario for disagreement) and possibly a stage of mgmt:journey/control-testing-cycle. |
| `mgmt-risk-compliance-1` | Does a control test result the outside auditor gives need the Compliance officer's approval before it stands as control status, or does it stand as the auditor gave it? | The control testing specification's outcome for the outside auditor's testing, and the approval on record-auditor-test-result. |
| `mgmt-risk-compliance-1` | Does a retest that still fails keep the same shortfall open under the same fix, or start a new fix? | The control remediation follow-up specification's outcome (closing a shortfall) and stage 7 of mgmt:journey/control-testing-cycle. |
| `tech-team-management-1` | Should a context-map row carry the Technical Team's own delivery and financial risk from Project management to Enterprise risk (as the graph edge and the Management domain map imply), in both teams' maps? The same gap exists for Business Support's team risk reporting. | A specification's outcome: today the approved report stops on tech.undecided.team-risk-report-link-not-agreed and the register on mgmt.undecided.risk-report-link-not-agreed; with a row, a cross-domain contract and a triggers edge to the register can be written. |
| `tech-team-management-1` | Does the Technical Team send one risk report or two? Team risk reporting (Work coordinator, Project management) and Technical risk reporting (Reference architect, ADRs) both feed stage 1, but the journey's stage 1 names only the Work coordinator for the Technical Team. | The journey's stage 1 roles and possibly a capability's owner. |
| `tech-team-management-1` | Must the Technical Team agree its risk report by consensus before the Work coordinator approves it? | A specification's outcome (a consensus precondition on approval). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | bss:subdomain/project-management | mgmt:subdomain/enterprise-risk | The Business Support Team's own delivery and budget risks, reported for the enterprise risk register |
| `bss-team-management-1` | mgmt:subdomain/enterprise-risk | bss:subdomain/project-management | That a reporting period for enterprise risk has opened, and the risk insight returned to reporting teams (stage 6) |
| `bss-team-management-1` | bss:subdomain/team-budget-profit-share-allocation | bss:subdomain/project-management | The team's budget risks (same domain, so a shared model is allowed; no link is recorded) |
| `bss-team-management-1` | bss:subdomain/responsibilities-tmlus | bss:subdomain/project-management | That a responsibility has no cover (same domain; no link is recorded) |
| `mgmt-human-resources-1` | mgmt:subdomain/enterprise-risk (risk insight sharing) | mgmt:subdomain/organizational-well-being | Risk insight returned to the reporting domain (mgmt:journey/enterprise-risk-reporting-cycle stage 6); the context-map row runs one way |
| `mgmt-human-resources-1` | mgmt:domain/team-management (Responsibilities & TMLUs; Management Team responsibilities steward) | mgmt:subdomain/organizational-well-being | A team's own aggregate people-risk signal, such as a single-person dependency (mgmt:journey/mgmt-key-person-dependency stage 5) |
| `mgmt-human-resources-1` | tech:subdomain (advancement and transfer reporting, Technical Team) | mgmt:subdomain/organizational-well-being | Advancement and transfer outcomes as an input to people-risk reporting (tech:journey/advancement-and-transfer-reporting stage 3); the recorded row goes to Talent retention, not to Organizational well-being |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/governance | Audit and control findings for the board's reporting (graph edge of control-testing; board reporting contract open question 4) |
| `mgmt-risk-compliance-1` | the domain or team that operates a control (any team; not recorded) | mgmt:subdomain/compliance | Evidence of a control's working, for control testing |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | the domain or team that operates a control (any team; not recorded) | A proposed fix for a control shortfall out, and the operating domain's agreement back |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | mgmt:subdomain/standards | The need to update a working standard when a fix requires it (graph edge; the only Compliance to Standards row carries 'Regulatory requirements') |
| `mgmt-risk-compliance-1` | mgmt:subdomain/governance (outside auditor's findings) and mgmt:subdomain/standards (certification audits) | mgmt:subdomain/compliance | Audit findings about controls, as shortfalls for remediation follow-up |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/product-portfolio-management | Risk insight relevant to products and Product Teams (graph edge of risk-insight-sharing) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | bss:subdomain/security-policy-risk | Enterprise risk context for security risk (graph edge of risk-insight-sharing) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | every other reporting domain and team (Product Teams, Technical Team, Business Support, Organizational well-being, Capital planning, Procurement) | Risk insight returned to those that reported; every existing row runs into Enterprise risk only |
| `tech-team-management-1` | tech:subdomain/project-management | mgmt:subdomain/enterprise-risk | The Technical Team's own delivery and financial risk (the approved team risk report). The graph edge and the Management domain map name the destination; the only Technical Team risk row in either context map is 'Architecture decision practice (ADRs) / technical risk'. No cross-domain contract and no event were written. |
| `tech-team-management-1` | mgmt:subdomain/enterprise-risk | tech:subdomain/project-management | Risk insight returned to the reporting team (mgmt:journey/enterprise-risk-reporting-cycle stage 6) and agreed treatments to reflect in the team's plans (tech:journey/team-risk-reporting stages 3 and 4). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Which rules bear on an employer passing workforce health, injury, complaint and attrition information internally, including the confidentiality of employee health information, and whether aggregation changes what applies. | US federal; the US states involved (not listed) | Regulator guidance (www.eeoc.gov, www.dol.gov, www.osha.gov) and the statutes it cites |
| `mgmt-human-resources-1` | The same question for employees in Canada: federal and provincial privacy and employment rules on internal use of workforce health and complaint information. | Canada federal; provinces not listed | Government of Canada guidance (www.canada.ca); the federal privacy regulator's site is not on the allow-list and is a candidate for it |
| `mgmt-human-resources-1` | Any recognised practice or regulator guidance on a minimum group size for reporting workforce statistics so that individuals are not identifiable. | US first, then Canada | Regulator or statistical-agency guidance (for example www.bls.gov); none in the RAG |
| `mgmt-risk-compliance-1` | Whether any law requires Durion Support Services, as a privately held Delaware entity, to test or attest to its internal controls, or sets what an outside auditor must test | US federal; Delaware; US states involved (not listed); Canada federal and provincial for comparison | Regulator or statute text (for example on www.law.cornell.edu); auditing-standard setter's requirements; COSO internal control framework as the non-binding reference (www.coso.org) |
| `mgmt-risk-compliance-1` | Whether any law or regulator's rule sets a time limit or a reporting duty for remediating a finding of an inspection or an audit | US federal and the states involved (not listed); Canada | Regulator guidance for each regulator Durion deals with; which regulators those are is not recorded |
| `mgmt-risk-compliance-1` | Whether sharing risk information between teams about a named customer or supplier is restricted by privacy or confidentiality law or by contract | US federal and the states involved (not listed); Canada (PIPEDA and provincial law) | Privacy regulator guidance (www.ftc.gov, www.priv.gc.ca); Business Support's privacy policy (bss-data-management-security) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | bss:journey/key-person-cover-planning, stage 4, reports residual key-person dependency risk to the enterprise risk register, while the Business Support and Management domain maps record that nobody holds the company-wide view of key-person dependency and each team manages its own. Would change that journey's stage 4; reported, not resolved. |
| `bss-team-management-1` | mgmt:catalog/contract/enterprise-risk-register stops a report that arrives over a link no context map records (mgmt.undecided.risk-report-link-not-agreed), while mgmt:journey/enterprise-risk-reporting-cycle stage 1 uses bss:capability/team-risk-reporting, for which no context-map row exists in either team's map. Would change a specification's outcome; needs agreement from mgmt-risk-compliance. |
| `mgmt-human-resources-1` | No contradiction met. Near-miss for mgmt-risk-compliance to confirm: this run names mgmt:capability/enterprise-risk-register as the receiving end of the context-map row 'Aggregate people risk (no individual data)', taken from that contract's Inputs; that contract does not list the cross-domain contract written here among those it relies on. |
| `mgmt-human-resources-1` | The Technical Team journey tech:journey/advancement-and-transfer-reporting uses this capability at its intake stage, while the Technical Team glossary leaves open whether the outcome report names members; if it does, it cannot enter this capability under the Management domain map's 'never individual data'. Would change a specification's outcome on the Technical side; reported, not resolved. |
| `mgmt-risk-compliance-1` | The graph's edges for mgmt:capability/risk-insight-sharing name Product portfolio management and bss:subdomain/security-policy-risk as destinations, while no context map (Management or Business Support) has a row carrying risk insight out of Enterprise risk; the journey's outcome says every reporting domain and team receives it. Not resolved: nothing is shared on an assumed link. Would change a specification's outcome (who receives insight); needs agreement from mgmt-strategy-governance and bss-data-management-security. |
| `mgmt-risk-compliance-1` | The context map sends the outside auditor's 'Audit findings, management letters' to Governance and 'Control testing' to Compliance, while the journeys (outside-audit-cycle stage 4, certification-and-external-audit stage 5) pass audit findings to Compliance's control remediation follow-up with no row from Governance or Standards. Would change a capability's inputs, not its owner; park in the Management domain map unless the steward wants the split decided now. |
| `tech-team-management-1` | Management domain map (Enterprise risk draws delivery and financial risk 'from every domain and team') and the Technical graph edge (team-risk-reporting to mgmt:subdomain/enterprise-risk) against both context maps, which carry only 'technical risk' from the Technical Team (ontologies/technical/domain-models/context-map.md; ontologies/management/domain-models/context-map.md). Would change a specification's outcome; put to the steward. |
| `tech-team-management-1` | mgmt:journey/enterprise-risk-reporting-cycle stage 1 names tech:role/work-coordinator as the Technical Team's sender, while tech:capability/technical-risk-reporting, used in the same stage, is owned by tech:role/reference-architect (already noted in tech:catalog/capability/technical-risk-reporting, open question 8). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | What a team risk is, what a report holds and how it is rated; the enterprise risk taxonomy is not defined. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | When team risk reporting happens and how a team learns that an enterprise reporting period has opened. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether a divergence found in budget-to-actuals tracking is by itself a risk to report. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether a risk to a published service level is reported from Project management or from Service Management (needs agreement from bss-service-management). | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Team risk reporting has basis 'proposal': the domain map's Project management row does not name risk reporting. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Who holds the Business Support work coordinator role, and whether drafting and approving may be the same holder. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | How risk insight returned by Enterprise risk (stage 6) reaches the Business Support Team and where its receipt sits. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Which signals make up people risk and what a people-risk report must contain; whether engagement signals are drawn on. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | How often a people-risk report is made, how the opening of Enterprise risk's cycle is made known, and what makes a signal one that cannot wait. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether risk insight comes back to Organizational well-being (no context-map row from Enterprise risk). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | On which grounds, beyond a person being identifiable, the approving role may leave a report unapproved, and what Enterprise risk then holds for the period. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Where compiled and approved people-risk reports are kept, for how long, and who in Human Resources may read them. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether a named role (not a person) may appear in a people-risk report when one person holds it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | A new policy was written, mgmt:catalog/policy/people-risk-reported-in-aggregate-only, from the domain-map and context-map wording. Earlier contracts (enterprise risk register, workplace health and safety, engagement measurement, risk appetite reporting) cite the same wording as 'no catalog entry'; they were not edited and could now link the policy. The graph needs a Rule node for it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The journey mgmt:journey/mgmt-key-person-dependency names the Management Team responsibilities steward at the stage using this capability; that role was not made a caller of any operation because the route is undefined. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The enterprise risk register contract's Related capabilities table lists no edge from this capability; the edge reported here (triggers) is on this side only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who defines a required control and which domain operates each one (and the role that agrees a fix for it). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What a control test consists of, its frequency, the statuses a control can have and what the Compliance officer's approval tests. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The split between the outside financial audit (Governance), certification audits (Standards) and control testing (Compliance). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | A context-map row for audit and control findings from Compliance to Governance (also board reporting contract open question 4). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | A context-map row from Compliance to Standards for a working-standard update that a fix requires. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether a fix has a time limit and what follows a late fix. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The limits risk insight sharing runs within, what the review afterwards tests, and withdrawal of insight found wrong. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether one team's reported risk may be shown to another, and whether a customer or supplier may be named (same as the register entry's open question 7). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Which role receives risk insight in each team (a role question; for Product Teams as domain map open question 7). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether recording a shortfall and closing it each need their own approve operation under the ai-led-human-approved mode (tool-design method). | ontologies/technical/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Personal-data flag on evidence of a control's working needs review by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The validators were not run in this run (no shell available to the agent); the main session's apply step should run validate_catalog.py and validate_tools.py on the twelve files. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | What a team risk is, how it is described and rated; depends on the undefined enterprise risk taxonomy. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | When team risk reporting happens (each enterprise period, the team's own point, each new risk) and whether a nil report is given. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a breached sandbox isolation (tech:journey/sandbox-isolation-breach stage 3) is also reported as team risk; needs agreement from tech-experimentation-innovation and bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who is told when work for a mandatory change cannot meet its fixed date (tech:journey/mandatory-change-work-planning stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a dependency on a single member without cover is reported as team risk, and in what form, alongside the Management Team's aggregate people risk reporting. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the Team budget steward approves the financial part of the report (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Guarantee 6 (a report names no member) is a proposed shape resting on the register's draft contract, not on a Technical Team rule. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The capability's three other journeys (tech:journey/team-risk-reporting, budget-tracking-and-adjustment, mandatory-change-work-planning) and sandbox-isolation-breach were not examined; tech:capability/progress-tracking and tech:capability/budget-tracking, its inputs, have no catalog entry yet. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
