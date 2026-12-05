---
id: bss:domain-model/review/framework-or-law-change-realignment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Realigning people-practice materials after an outside change

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/framework-or-law-change-realignment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-legal-1`, `bss-people-enablement-1`, `mgmt-risk-compliance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-legal-1` | Is the explanation in this capability given by the third-party expert service on every request, or does the Regulatory advisor explain and call on outside counsel only where needed? The decision and the graph mode say the first; bss:journey/compliant-path-design lists 'Specialist advice from outside counsel where needed' as a separate stage after the explanation. | The specification's outcome (scenarios 1 and 2 and guarantee 3 assume the service's advice comes first on every request) and the stages of bss:journey/compliant-path-design. |
| `bss-legal-1` | In the realignment journey, does a changed employment obligation go first to Regulatory & compliance advisory, which then tells People Enablement, or straight from Compliance to People Enablement, which asks Legal only if it wants an explanation? The trigger says Compliance reports it; the only context-map row for obligations ends in Regulatory & compliance advisory. | The journey's stages 1 and 2 (who receives the change, and whether the explanation is requested or automatic) and the edge from obligations-register-publication (precedes now; it would become triggers or requires). |
| `bss-legal-1` | What does the Regulatory advisor's approval cover: that the explanation answers the question in Durion's terms, or also that it is legally correct? | The specification's outcome for a declined draft, and possibly the capability's mode. |
| `bss-people-enablement-1` | Does the update of onboarding and feedback materials after a law change wait for Legal's explanation (a hard dependency with an agreed message from Regulatory & compliance advisory), or may People Enablement revise from the published obligations register directly? | Stage 2 to stage 3 of bss:journey/framework-or-law-change-realignment (precedes would become requires, and a context-map row would be needed) and the specification's outcome for a law change, for which no scenario is written. |
| `bss-people-enablement-1` | Is telling teams what changed part of this capability (and of hiring and interviewing training), or a new capability? Stage 5 of the journey has none. | Stage 5 of the journey and this capability's guarantees: the journey's outcome 'teams and screeners have been told what changed' is not promised by any contract. |
| `bss-people-enablement-1` | tech:journey/talent-practice-review stage 2 uses this capability for 'Collection of member feedback'. Is collecting feedback meant to sit here? The graph description covers training and materials only. | That journey's stage 2 (needs agreement from tech-talent-development) or this capability's scope. |
| `mgmt-risk-compliance-1` | How does a changed employment obligation reach People Enablement: directly from Compliance (a new context-map row to People-practice training & materials), through Business Support's Regulatory & compliance advisory on the existing 'Legal obligations' row, or only through Talent acquisition's changed hiring procedures? | Stage 1 of bss:journey/framework-or-law-change-realignment (which capability and role hand the change over, and whether obligations-register-publication belongs in stage 1 at all or only legal-obligation-tracking / legal-constraint-explanation does), and the outcome of a notice scenario not yet written in the specification. |
| `mgmt-risk-compliance-1` | When the obligations register and Business Support's own view of the obligations (bss:capability/legal-obligation-tracking) differ, which is the source? | The specification's outcome for a disagreement (no scenario is written), and possibly whether identification of obligations is one capability with one owner or two. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/people-practice-training-materials | The approved explanation of which legal constraints a changed obligation places on training and materials (journey stage 2 to stage 3). The only row from Regulatory & compliance advisory inside the team goes to Contract support, Privacy & data protection and Records management & retention. |
| `bss-legal-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/candidate-screening-support | The same explanation, for the screening guides and screening steps affected. |
| `bss-legal-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/regulatory-compliance-advisory | The question: which legal constraints a reported change places on training, materials and screening guides. |
| `bss-legal-1` | external party: third-party legal expert service | bss:subdomain/regulatory-compliance-advisory | The question out and the advice back. The context map names External law firms (specialist advice, two-way); no row names the third-party expert service of the decision, and it is not recorded whether they are the same party. |
| `bss-legal-1` | mgmt:subdomain/compliance | bss:subdomain/people-practice-training-materials | The changed employment obligation (journey trigger and stage 1). The context maps carry obligations only between Compliance and Regulatory & compliance advisory (Business Support map) or the Business Support Team as a whole (Management map); no row reaches People Enablement, and no cross-domain contract exists for the row there is. That contract is the Management Team's to write. |
| `bss-people-enablement-1` | bss:subdomain/regulatory-compliance-advisory | bss:subdomain/people-practice-training-materials | Explanation of a changed employment obligation, for carrying into the materials (journey stage 2 to stage 3). |
| `bss-people-enablement-1` | mgmt:subdomain/compliance | bss:subdomain/people-practice-training-materials | Notice that an employment obligation changed (journey stage 1; the journey map records the gap). |
| `bss-people-enablement-1` | mgmt:subdomain/talent-acquisition | bss:subdomain/people-practice-training-materials | Notice of a change to hiring procedures. The row 'role & pay frameworks' carries the frameworks, not the hiring procedures and not a change notice. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | Technical Team (tech:domain/talent-development) | Onboarding and feedback training and materials used in three Technical Team journeys; the graph has a relates_to edge, no context-map row. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | Management Team (Team Management, own new-member onboarding) | Onboarding and feedback materials used in mgmt:journey/mgmt-new-member-onboarding and mgmt:journey/operating-rule-revision. |
| `bss-people-enablement-1` | bss:subdomain/people-practice-training-materials | bss:subdomain/membership-hiring | Onboarding and feedback materials used in the Business Support Team's own new-member onboarding (bss:journey/new-member-onboarding, stage 2); a different domain of the same team. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | bss:subdomain/people-practice-training-materials | A changed employment obligation (the journey's trigger 'Compliance reports a changed employment obligation'; stage 1 gap). The only rows from Compliance into Business Support go to Regulatory & compliance advisory (legal obligations) and Privacy & data protection (privacy obligations). |
| `mgmt-risk-compliance-1` | external party: external legal counsel | mgmt:subdomain/compliance | Counsel's identification of which obligations bind the corporation. A context-map row exists (External legal counsel, Compliance, 'Regulatory advice', two-way) but no contract covers it, so no event is defined; reported for completeness. |
| `mgmt-risk-compliance-1` | mgmt:subdomain/compliance | every domain of every team | The published version of the obligations register. Section 2 of the Management context map says every domain consumes it, but team-level rows exist only for Business Support (legal and privacy obligations) and Product Teams (trade compliance); no row carries the register to the Technical Team or, in general, to Product Teams. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-legal-1` | Whether outside law restricts who may give legal advice, and so what a Business Support role that is not a lawyer may do when it prepares and passes on the outside service's advice. | US, by state (states not listed); Delaware for the entity; then Canada by province | State rules on the practice of law and bar guidance (www.americanbar.org; www.law.cornell.edu) |
| `bss-legal-1` | Whether and how advice from the outside service stays protected from disclosure once a Business Support role passes it to a team, and whether that changes when AI gives or prepares it. | US federal and state; then Canada | Rules of evidence and bar guidance (www.law.cornell.edu; www.americanbar.org) |
| `bss-legal-1` | The employment law of the US states and Canadian provinces where people work, which an explanation of a changed employment obligation would have to cover (the RAG holds US federal and Canadian federal sources on selection and applicant records only). | US states (not listed); Canadian provinces | State and provincial statutes and regulators |
| `bss-legal-1` | What law, if any, limits sending personal data to an outside legal service when a question is about one person. | US federal and state; then Canada (federal and provincial) | Regulators (www.ftc.gov; Canadian privacy commissioner); for Data Management & Security to confirm |
| `bss-people-enablement-1` | What onboarding and feedback materials must state after a change in employment law (for example on onboarding notices, or on feedback touching protected characteristics). The RAG holds notes on selection, applicant records, eligibility and background checks only; nothing on onboarding or feedback practice. | United States federal; the US states where people work (not listed) | Regulator guidance (EEOC, Department of Labor) and state labour agencies |
| `bss-people-enablement-1` | Where Canada differs for onboarding and feedback practice in employment. | Canada federal and the provinces involved (not listed) | Federal and provincial employment-standards and human-rights regulators |
| `mgmt-risk-compliance-1` | Which employment laws bind Durion as an employer and which a change would oblige people-practice materials (hiring, interviewing, screening, onboarding, feedback) to reflect. The RAG holds research notes on hiring and new-hire employment only; no register content exists. | US federal; the US states where people work (not listed); then Canada federal and the provinces involved | Regulator sources (for example the federal labour and equal-employment agencies and state labour departments), gathered by the research-librarian into Management RAG research notes |
| `mgmt-risk-compliance-1` | Whether any law or recognised framework requires an organization to keep a register of its legal obligations in a particular form, or with versioning; the repository states the register as Durion's choice only. | US (Delaware entity, federal); Canada; standards bodies | Standards bodies' compliance-management and internal-control frameworks (ISO, COSO), cited as evidence, not policy |
| `mgmt-risk-compliance-1` | Whether identifying binding obligations must come from licensed counsel (the graph's reason for the third-party provider), and what an in-house role may decide without it. | US (state rules on the practice of law; states not listed); Canada (provincial law societies) | State bar and court rules; provincial law-society rules; hosts not on the research allow-list are candidates for it |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-legal-1` | Business Support graph, inside one team's own sources: the decision 'legal advice is given by a third-party expert service' and the capability's provider third-party, against bss:journey/compliant-path-design, where the explanation (stage 2) and 'Specialist advice from outside counsel where needed' (stage 3) are separate stages. It would change a specification's outcome and that journey's stages, so it is also listed for the steward. |
| `bss-legal-1` | Management context map row 'Business Support Team / Compliance / Legal obligations / Two-way' names no Business Support subdomain; Business Support context map names Regulatory & compliance advisory for 'obligations'. The journey's trigger has Compliance report a changed employment obligation to People Enablement, which neither row reaches. Files: ontologies/management/domain-models/context-map.md and ontologies/business-support/domain-models/context-map.md. It would change the journey's stages 1 and 2; needs agreement from mgmt-risk-compliance and bss-people-enablement. |
| `bss-people-enablement-1` | Management context map (Other teams, Business Support Team to Talent acquisition) says 'Role and pay frameworks out; people-practice training, candidate screening and recruiting-partner support back', Two-way; the Business Support context map's matching row for People-practice training & materials is 'role & pay frameworks', Into Business Support only. Whether people-practice training flows to the Management Team is not consistent between ontologies/management/domain-models/context-map.md and ontologies/business-support/domain-models/context-map.md. Would change: whether the Management Team's roles are callers of this capability (no stage or owner changes). |
| `bss-people-enablement-1` | Onboarding of technical talent: the Technical Team's Onboarding & capability assessment ('Welcoming new hires and developing employees') and this capability's onboarding training overlap with no boundary in either domain map (ontologies/technical/domain-models/domain-map.md; ontologies/business-support/domain-models/domain-map.md). Needs agreement from tech-talent-development. Would change: stage 2 of bss:journey/onboarding-feedback-training. |
| `mgmt-risk-compliance-1` | The Management context map words the link as 'Business Support Team / Compliance / Legal obligations / Two-way' with no Business Support subdomain; the Business Support context map words it 'Regulatory & compliance advisory / obligations / Two-way'. The cross-domain contract quotes both and uses the Business Support subdomain, which the graph edge also uses. Changes nothing in a journey, an owner or a specification; park in the Management domain map. |
| `mgmt-risk-compliance-1` | Outside counsel: the Management context map links External legal counsel directly to Compliance ('Regulatory advice'), while Business Support's Legal domain has bss:capability/outside-counsel-engagement. Which engages counsel for obligation identification is not reconciled. Would change the provider hand-over's owner side only if the steward moves it; needs agreement from bss-legal. |
| `mgmt-risk-compliance-1` | Two capabilities claim a view of the binding obligations: mgmt:capability/obligations-register-publication ('identifies ... and publishes') and bss:capability/legal-obligation-tracking ('keeping a current view of the legal obligations that bind Durion'). The link is two-way and neither map names the source. Put to the steward (for_steward, second question); needs agreement from bss-legal. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-legal-1` | Whether the third-party expert service and the context map's External law firms are one external party, and which capability puts the service in place (Outside counsel engagement is in-house and speaks of specialist advice). | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | No context-map row carries an explanation from Legal to People Enablement, or to any domain but Contract support, Privacy and Records; and the Product Team row reads 'compliant-path design' only. A row would let the cross-domain contract be written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | 'Enable, don't gate' and the constraints a team must accept as they are have no catalog entry; one policy could state them for every Business Support service. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | What happens when the outside service cannot deliver, when a draft is not accepted, or when a team disagrees with an explanation; and whether any time limit applies. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Personal data in a question about one person (termination, privacy request, breach): which subdomain holds it and what may go to the outside service. The tool design marks every fact as not personal for this journey only; Data Management & Security should review. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | Whether an explanation is a record that is kept, where, and for how long; the retention schedule sets no period. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | The tool design names People-practice training & materials as the asking side because it was written for this journey; the capability is used by 16 other journeys (11 Business Support, 6 Management in all) whose asking teams and reading roles are not designed. | ontologies/business-support/domain-models/domain-map.md |
| `bss-legal-1` | A matter reserved to the Management Team met during an explanation (bss:journey/compliant-path-design, stage 6): no rule says when a constraint is reserved or how it is referred. | ontologies/management/domain-models/domain-map.md |
| `bss-legal-1` | recruiting-partner-engagement-support left an error code 'for Legal to define' for Contract support's third-party expert service not delivering a draft. This run defines bss.provider-unavailable.legal-expert-service-not-delivered for Regulatory & compliance advisory; whether one code serves the whole Legal domain is to be settled when Contract support's capability is written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The cross-domain contract people-practice-training-materials-to-membership-hiring-training exposes hiring and interviewing only; its open question 4 says the same row carries onboarding and feedback. It should be extended (Exposed rows, errors bss.declined.onboarding-and-feedback-stay-with-team and bss.not-ready.materials-release-not-approved) rather than a second contract written for one row. Not edited in this run; no event was written for the same reason. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The context-map row 'people-practice coaching' (People-practice training & materials and Team & individual coaching, both ways) has no cross-domain contract. Not written here: the journey does not use it, it runs both ways and needs agreement from bss-coaching-advice on what each side exposes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The boundary between People Enablement's onboarding training and the Technical Team's onboarding of technical talent is not drawn in either domain map. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | What onboarding must cover, and what feedback practice the materials teach, are not defined, so the materials have no agreed content. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Whether onboarding or feedback training is required or offered; treated as offered. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | Which release applies to a team mid-training or mid-onboarding when materials are revised. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | No policy entry states that onboarding and giving feedback stay with the team (the hiring equivalent is bss:catalog/policy/screening-is-advisory). Guarantee 2 rests on the scope decision alone; a policy could be written from it if the steward wants one. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The hiring and interviewing training tool design carries a 'consumes' event and realization 'buy'; this design follows the current brief (no consumes entries, not_decided), so the two sibling files differ in form. | ontologies/business-support/domain-models/domain-map.md |
| `bss-people-enablement-1` | The accountable role for approving a release is a candidate role; role questions stay in the Management domain map's open questions. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The form of the published language for an obligation is not a catalog entry; proposed shape only (jurisdiction, source, domains it applies to, required controls). | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Whether the obligations register is the knowledge catalog itself ('Changes are versioned in the knowledge catalog') or a record of its own. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who defines the required controls and their owners, and whether the domain that operates a control has a say. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | What a role holder's approval of a version covers: the match with counsel's identification, or the legal judgement itself. Role question. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Who engages outside counsel for obligation identification: Compliance directly (Management context map) or through bss:capability/outside-counsel-engagement. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | When a published version takes effect, and what a domain does between an obligation changing and its publication. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The US states and Canadian provinces where people and customers are located are not listed, so the register cannot cover state or provincial law. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | Outputs to Organizational well-being (health and safety obligations) and Enterprise risk have context-map rows and no relates_to edge from the capability in the graph. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | mgmt.not-ready.payroll-rules-not-published-for-work-location (payroll tax withholding) overlaps the new mgmt.not-found.obligation-not-in-register; not merged. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The policy obligations-published-once-for-every-domain is new and rests on the domain map and context map wording, not on a Decisions from review row. | ontologies/management/domain-models/domain-map.md |
| `mgmt-risk-compliance-1` | The read operation's caller list covers only roles on context-map links; 'every domain' is wider. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
