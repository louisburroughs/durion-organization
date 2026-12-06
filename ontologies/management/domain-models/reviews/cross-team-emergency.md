---
id: mgmt:domain-model/review/cross-team-emergency
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Declaring and coordinating an emergency

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/cross-team-emergency` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`, `mgmt-risk-compliance-1`, `pt-management-1`, `pt-product-development-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Is there a corporate review of a declared emergency (of the Management Team's coordination and binding decisions), and where does it sit? Today stage 7 holds only the teams' post-incident reviews and the journey gap says no capability names one. | the stages of mgmt:journey/cross-team-emergency (stage 7 capabilities) and the outcome of the post-incident-review specification (whether it covers the coordination) |
| `bss-data-management-security-1` | What are the escalation criteria for a security incident that crosses teams or cannot wait for consensus, and does the referral wait for the Privacy officer's notification assessment? | the outcome of the security-incident-escalation specification (no scenario says when a referral must be made) |
| `bss-data-management-security-1` | When a product incident with a security cause grows, does the Product Team (Consensus decisions & escalation), Business Support (Security operations & incident response) or both refer it to Enterprise risk? | the stages of mgmt:journey/cross-team-emergency stage 1 and pt:journey/security-incident-product-side stage 3 (which capabilities refer), and the specification outcome of both referral capabilities |
| `bss-data-management-security-1` | Under a declared emergency, which part of the security response stays in Security operations & incident response and which is run from Enterprise risk's coordination; and does Security incident escalation or Security incident response carry the response under coordination? | the outcome of the security-incident-escalation specification and which capability owns the response under coordination |
| `mgmt-risk-compliance-1` | Does the corporate review of a declared emergency sit in Continuity plan exercising (a declared emergency treated as an unplanned exercise), or does it need a capability of its own? The journey uses this capability at stage 7 but records the gap that no capability names that review. | The capability used at stage 7 of mgmt:journey/cross-team-emergency, and the outcome of the scenario 'What a declared emergency showed reaches the continuity plan and the teams keep their reviews' |
| `pt-management-1` | Who in a Product Team may decide to refer a situation that cannot wait for the team's consensus: the Team governance liaison alone, the Incident coordinator, any member, or only after a quick consensus? | The outcome of pt:catalog/specification/emergency-referral-and-response scenario 1 (who refers) and the callers of hand-over-referral; also stage 1 of mgmt:journey/cross-team-emergency. |
| `pt-management-1` | When a product incident is also a security incident, is it referred by the Product Team, by Business Support's Security operations & incident response, or by both? | Stage 1 of mgmt:journey/cross-team-emergency (which capability refers) and the outcome of a specification scenario. |
| `pt-management-1` | Does a binding emergency decision go into the team's own decision record (Team decision record), or only into the record of the emergency referral as a decision received? | The outcome of scenario 4 and whether pt:capability/team-decision-record joins the journey's stages. |
| `pt-product-development-1` | How is a product incident classified (security, data loss, AI agent, cross-team), and on what criteria is it passed on for referral? | The stages of pt:journey/product-incident (stage 3 decides which journey the incident leaves into) and stage 1 of mgmt:journey/cross-team-emergency |
| `pt-product-development-1` | Which Product Team subdomain refers an incident to the Management Team: SRE (as the Management graph relates it) or Consensus decisions & escalation (as both context maps carry it), and if the latter, is the hand-over from SRE a context-map row? | Which capability in stage 1 of mgmt:journey/cross-team-emergency makes the referral (Incident response or Emergency referral and response), and the owner of the referral |
| `pt-product-development-1` | How do the lessons from a team's post-incident review of a declared emergency reach the continuity plan and the risk register? | The stages of mgmt:journey/cross-team-emergency, stage 7 (a capability or a link is missing for the journey's outcome) |
| `tech-team-management-1` | What kind of matter can the Technical Team refer as an emergency, given that it runs nothing in production? If none, should the Technical Team's referral be removed from stage 1 of mgmt:journey/cross-team-emergency and the capability keep only the response half? | A journey's stages (mgmt:journey/cross-team-emergency stage 1; tech:journey/emergency-referral-and-response stage 1) and the specification's outcome |
| `tech-team-management-1` | May a binding emergency decision of the Management Team require the Technical Team to operate something in production, against the Technical domain map's scope decision 'Production operations: None'? | A specification's outcome (scenario 'A binding decision in a declared emergency is carried out and recorded in the team') |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/security-operations-incident-response | mgmt:subdomain/enterprise-risk | Lessons from a security post-incident review for the continuity plan and the risk register (journey outcome of mgmt:journey/cross-team-emergency); the only row between them carries emergency referrals and the declaration back |
| `bss-data-management-security-1` | bss:subdomain/security-operations-incident-response | tech:subdomain/consensus-decisions-escalation | Lessons for the Technical Team's practice after a security incident affecting it; no row links the Technical Team with Security operations & incident response |
| `mgmt-risk-compliance-1` | pt:subdomain/sre | mgmt:subdomain/enterprise-risk | A Product Team's post-incident review findings after a declared emergency (cross-team-emergency, stage 7), and its recovery results (backup-and-recovery-assurance, stage 8) |
| `mgmt-risk-compliance-1` | bss:subdomain/security-operations-incident-response | mgmt:subdomain/enterprise-risk | Business Support's post-incident review findings after a declared emergency (cross-team-emergency, stage 7) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/enterprise-risk | Participation in exercises of emergency access and corporate systems, and what it showed (graph relates_to) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/brand-corporate-communications | Taking part in an exercise of the plan (corporate-continuity-plan, stage 4); the only row carries declared emergencies |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/consensus-decisions-escalation | A product incident passed on for referral to the Management Team (graph edge pt:capability/incident-response relates_to pt:subdomain/consensus-decisions-escalation; pt:journey/emergency-referral 'Comes from: Incident response') |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/customer-support | Incident status for customers during an incident (only 'reported incidents' flows the other way) |
| `pt-product-development-1` | pt:subdomain/sre | mgmt:subdomain/enterprise-risk | Lessons from the team's post-incident review of a declared emergency, for the continuity plan and the risk register |
| `pt-product-development-1` | pt:subdomain/sre | Technical Team (subdomain not named; Reliability & observability practices or Automation & agent tooling) | Lessons from post-incident reviews, from which tech:journey/agent-incident-learning and tech:journey/incident-practice-learning start |
| `tech-team-management-1` | tech:subdomain/consensus-decisions-escalation | tech:subdomain/project-management | A binding emergency decision handed to the Work coordinator for replanning; both are in the Team Management domain (subdomains in one domain may share a model), listed for confirmation only |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law sets a time by which a security incident must be reported to an authority, other than personal-data breach notification, that an escalation must meet | US federal; Delaware; the US states involved (not listed); Canada federal | regulator guidance or statute (for example a federal or state cybersecurity incident reporting rule; OPC guidance in Canada) |
| `bss-data-management-security-1` | Whether any law requires a review of a security incident, or a record of it, and how long such a record must be kept | US federal; the US states involved (not listed); Canada federal (PIPEDA breach records) | statute or regulator guidance (OPC for Canada; FTC or state regulators for the US) |
| `mgmt-risk-compliance-1` | Whether any law, insurer requirement or customer contract requires a corporate continuity plan to be exercised, or at what interval | US federal; Delaware; the US states involved (not listed); Canada federal | Statute or regulator guidance; insurer policy terms; customer contract standard terms |
| `pt-management-1` | Whether an incident in a product creates any duty to notify regulators, customers or others, and in what time, beyond breach notification | US federal; Delaware; the states involved (not listed); Canada federal and provincial | Statute or regulator guidance (for example a regulator's incident or breach reporting rules) |
| `tech-team-management-1` | Whether any law requires an organization to refer, report or notify internally or externally when an emergency crosses teams (the RAG holds none) | US federal; Delaware; the states involved (not listed); Canada federal | regulator or statute text |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | Two referral routes for one product security incident: the Product Team's Consensus decisions & escalation row and Business Support's Security operations & incident response row both carry emergency referrals to Enterprise risk, and pt:journey/security-incident-product-side stage 3 lists both capabilities; neither map says which refers (Business Support and Product Team context maps; also for pt-management and pt-product-development). |
| `bss-data-management-security-1` | The graph description of bss:capability/security-incident-escalation says it 'keeps running the security response under that coordination', while containment and recovery sit in bss:capability/security-incident-response; within Business Support, not cross-team, but the Management cross-domain contract (open question 2) leaves the same split open. |
| `pt-management-1` | The Management graph relates mgmt:capability/emergency-declaration-and-coordination to the Product Team's SRE subdomain for referrals, while the Product Team's graph and both context maps place the referral in Consensus decisions & escalation (already open question 1 of mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination). Would change none of a journey's stages, an owner or a specification outcome; park in the Management domain map's open questions. |
| `pt-product-development-1` | The Management graph relates mgmt:capability/emergency-declaration-and-coordination to pt:subdomain/sre ('referral of those that cross it'), and the Product Team graph relates pt:capability/incident-response to mgmt:subdomain/enterprise-risk; the Product Team and Management context maps carry the referral between Consensus decisions & escalation and Enterprise risk only (ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md, open question 1). Reported, not resolved; would change which capability owns the referral in stage 1. |
| `tech-team-management-1` | Business Support folds the emergency referral into bss:capability/escalation-to-management-team, while the Technical Team keeps tech:capability/emergency-referral-and-response separate from tech:capability/escalation-to-management (already reported in ontologies/management/domain-models/reviews/escalated-deadlock-resolution.md); reported again, not resolved. |
| `tech-team-management-1` | The Business Support code bss.declined.own-cross-team-emergency-not-led-by-team rests on a Business Support decision; the Technical Team has no recorded decision of its own, so its new code tech.declined.emergency-not-declared-by-the-team rests on the Management policy and the cross-domain contract only. |

## Found while applying the notes

- edge clash (pt-product-development-1): pt:capability/incident-response triggers pt:capability/emergency-referral-and-response, but the graph holds the reverse as parallel_with, which gives the other order; not added

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | The incident-handling cross-domain contract (bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling) does not list lessons from a post-incident review among what it exposes; add them when that contract is next revised. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What a post-incident review record and an emergency referral hold about people, who may read them and how long they are kept; Records management & retention is not linked to either. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What approving findings 'with the affected team' requires of the team (agreement, consultation or approval of its own part). | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Which binding decisions of a declared emergency reach Business Support, and how they sit with its own decisions. | ontologies/management/domain-models/domain-map.md |
| `bss-data-management-security-1` | The mgmt cross-domain contract for the referral row lists the referral's personal data as Open; the tool design marks the emitted referral event personal_data true as a precaution. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the stage 7 review waits for the emergency to be closed; closure is undefined (stage 6 gap) | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | How often the corporate continuity plan is exercised, on which scenarios, and who takes part | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | Whether exercise findings may name people; needs a requirement from bss-data-management-security | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `mgmt-risk-compliance-1` | Whether recorded findings trigger a revision of the plan in Corporate continuity planning, or are only an input at the next scheduled review; not claimed as a triggers edge | ontologies/management/domain-models/domain-map.md (Risk & Compliance open questions) |
| `pt-management-1` | The criteria for 'crosses teams or cannot wait for consensus' (already a journey gap; the Management Team's to set). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What the team may do between referral and declaration beyond handling its product incident. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | How a team learns a declared emergency is closed (already a gap on stage 6 of mgmt:journey/cross-team-emergency). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What a referral may hold about people affected or involved; needs a privacy requirement from Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Which candidate role in the Product Team refers (Team governance liaison is accountable in the graph; the journey map names the Incident coordinator at stage 1). Role question. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Which side decides containment steps that take the product offline, and whether the team may contain a security incident before Security operations takes part | ontologies/product-team/domain-models/domain-map.md (needs agreement from bss-data-management-security) |
| `pt-product-development-1` | No context-map row carries incident status from SRE to Customer support | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What the incident record and the review record hold about people; personal-data flags not reviewed by Data Management & Security | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether committing to fixes after a review is a decision of the team by consensus, and which incidents are reviewed | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row carries lessons from SRE to the Technical Team | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | No product-side capability preserves incident evidence (gap on pt:journey/security-incident-product-side, stage 4) | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What the team does while a declaration is awaited | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Which Technical Team role refers an emergency (gap, mgmt:journey/cross-team-emergency stage 1); graph has Consensus facilitator accountable, Work coordinator contributing. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Criteria for 'crosses teams or cannot wait for consensus', and how one person in a consensus team may judge them. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | How a declared emergency is closed and the Technical Team returns to consensus decision-making (gap, stage 6). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a referral can be withdrawn before Enterprise risk decides. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether a referral or the record of a binding decision may hold facts about people; needs a requirement from bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Reverse edge not reported: mgmt:capability/emergency-declaration-and-coordination makes precondition 4 of this capability true (binding decision made known), a 'triggers' or 'requires' in the other direction; the Management journey has no stage for carrying it out in a team, so it belongs to tech:journey/emergency-referral-and-response. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Realization not proposed (not_decided); the Component sourcing proposal for this capability is for the second pass. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
