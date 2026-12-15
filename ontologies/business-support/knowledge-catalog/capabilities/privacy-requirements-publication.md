---
id: bss:catalog/capability/privacy-requirements-publication
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/privacy-requirements-publication]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md, bss:rag/research-note-selection-and-applicant-records, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2)"]
---

# Privacy requirements publication

Turns privacy law into published requirements that every team must meet, with explanation and help to meet them.

## Where it sits

Privacy & data protection, in the Data Management & Security domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Privacy officer (`bss:role/privacy-officer`), whose description is "responsibility for Durion's privacy requirements, data protection impact checks and breach notification, including joining non-breach data loss work when personal data is involved".
- Contributing: Vendor security liaison (`bss:role/vendor-security-liaison`), "translation of the privacy requirements into vendor requirements".
- Beside it in `bss:journey/people-practice-materials-upkeep`, stage 3: the Regulatory advisor (`bss:role/regulatory-advisor`), who is accountable for the legal side of the same stage. The People-practice trainer (`bss:role/people-practice-trainer`) and the Candidate screener (`bss:role/candidate-screener`) hold the materials and screening guides that stage concerns.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI can draft requirements from privacy law and answer questions, but a role approves what binds every team."

## Starts when

- A new or changed privacy law applies to Durion, or Durion enters a new jurisdiction or market (`bss:journey/privacy-requirements-lifecycle`, trigger), and the change is in Compliance's obligations register. Decided 7 December 2026 (Business Support steward survey, Legal 14): the register is the single source; Regulatory & compliance advisory watches the law and passes changes to Compliance, which updates the register; Privacy & data protection reads the register. Requirements do not arrive straight from Legal.
- A team asks what a published requirement means for its work, or for help to meet one.
- In `bss:journey/people-practice-materials-upkeep`, stage 3 ("Legal and privacy check of the revised materials"): a scheduled review of the people-practice materials has fallen due and the materials have been reviewed against the hiring procedures and the role and pay frameworks (stage 2). What is asked of this capability there is which published privacy requirements bear on the hiring, interviewing, onboarding, feedback and screening materials, and why.

## Ends when

Current privacy requirements are published and teams know how to meet them (`bss:journey/privacy-requirements-lifecycle`, outcome). For a question: the team or role that asked has been told which published requirements apply and why, and has been offered help to meet them. In the materials-upkeep journey: the People-practice trainer and the Candidate screener know which published requirements bear on the materials before the revision (stage 4).

## Exceptions

Settled by a recorded source:

- **Nothing binds a team until it is approved and published.** The accountable role approves what binds every team (graph, mode reason; candidate). A draft is not a requirement.
- **The requirements are accepted as they are, and come with help.** Privacy policies are among the few constraints a team must accept as they are; they come with an explanation and help to meet them ([policy](../policies/privacy-requirements-published-once-for-every-team.md); context map, design principle 2 and the Conformist row).
- **Every team, including the Technical Team** (domain map, Data Management & Security).
- **Publication is a published constraint with help to meet it, never a routine approval gate** (`CLAUDE.md`, context-map design rules). Checking a planned feature, process or vendor for privacy impact is a different capability, Data protection impact checks ([Data protection impact checks](data-protection-impact-checks.md)).
- **This capability changes only what is published.** People-practice materials and screening guides are changed in People-practice training & materials and Candidate screening support (journey stage 4); the retention schedule in Records management & retention; marketing and analytics methods in Marketing & Analytics Enablement; contracts in Contract support.
- **A jurisdiction that is not known is left open, not chosen.** The US states and Canadian provinces in scope are not recorded (gap in `bss:journey/privacy-requirements-lifecycle`, stage 1; repository jurisdiction convention in `CLAUDE.md`).
- **Personal data from a team's research and assessments stays with the team** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 18): the team doing the work records consent and keeps the data in its own restricted store under the retention schedule; its sensitivity follows Business Support's data classification; a privacy referral runs alongside the work and does not stop it. The published requirements say what the team must meet; they do not move the data here. Where each team keeps it is decided (open register bss-061; bss2-014).
- **People-practice materials are checked by their trainer, against what is published** (Business Support steward survey, People Enablement 4): the people-practice trainer works from the published requirements, asks the Privacy officer when unsure, and checks a release against them at approval; revision may go ahead while no requirement is published. No check by the Privacy officer stands in the way.
- **Privacy constraints built into a marketing or analytics method are confirmed here** (Business Support steward survey, Marketing & Analytics Enablement 2): when a method, template or data-use guidance is new or changed, Privacy & data protection confirms its privacy constraints; the method steward approves the method; reuse of confirmed constraints needs no second confirmation.
- An exception to a published requirement is decided in Security policy & risk, using one exception record ([policy](../policies/one-exception-route-for-security-and-privacy-policies.md)).

Not settled; each is an open question:

- A requirement is needed and none has been published (for candidate data, see open question 3).
- A team disagrees with a requirement or with the explanation of it.
- A published requirement turns out to be wrong, or the law behind it changes while teams are relying on it.

## Rules it depends on

- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft; written with this entry).
- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team, draft). Cited, not restated; how the two publications fit together is open (open question 4).
- The Product Team context map's rule that a team accepts as given only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations. Recorded; no Product Team catalog entry states it.

## Used by

- `bss:journey/people-practice-materials-upkeep`, stage 3, "Legal and privacy check of the revised materials"
- `bss:journey/privacy-requirements-lifecycle`, stage 2, "Translation into privacy requirements", and stage 4, "Publication and explanation to teams"
- `bss:journey/retention-and-disposal-cycle`, stage 1
- `bss:journey/data-policy-change-update`, stage 1
- `bss:journey/contract-request-to-signature`, stage 3
- `bss:journey/contract-template-upkeep`, stage 3
- `bss:journey/legal-obligation-tracking`, stage 4
- `bss:journey/marketing-method-lifecycle`, stage 3
- `bss:journey/analytics-method-lifecycle`, stage 3
- `bss:journey/buying-rule-change-propagation`, stage 1
- `mgmt:journey/hiring-procedure-maintenance`, stage 3
- `mgmt:journey/obligation-adoption`, stage 2
- `pt:journey/customer-discovery-research`, stage 2
- `pt:journey/analysis-request`, stage 2
- `pt:journey/practitioner-research-round`, stage 3
- `tech:journey/agent-interview-method-adaptation`, stage 2
- `tech:journey/agent-requirements-proposal`, stage 2
- `tech:journey/off-boarding-automation-release`, stage 4
- `tech:journey/technical-standard-proposal`, stage 3
- `tech:journey/product-ontology-guideline-revision`, stage 3
- `tech:journey/practitioner-research-method-release`, stage 2
- `tech:journey/practitioner-safeguard-update`, stage 1

## Specification

[`../specifications/privacy-requirements-publication.feature`](../specifications/privacy-requirements-publication.feature)

## Contract

[`../contracts/privacy-requirements-publication.md`](../contracts/privacy-requirements-publication.md) (draft). Cross-domain contract for the one context-map row that carries the requirements to a Product Team: [`../contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md`](../contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md) (draft).

## Evidence

The Business Support RAG holds one research note that touches privacy (`bss:rag/research-note-selection-and-applicant-records`; US federal and Canadian federal only, no state or provincial law). Its findings 20 and 21 report guidance of the Office of the Privacy Commissioner of Canada on employee records and on retention and disposal (Canada, federal); the note itself says the first does not address job applicants specifically, and that US state rules on applicant privacy were not surveyed. That is evidence for the content of a future requirement about candidate data, not for how this capability works, and this entry states no law from it. Nothing in the RAG covers US federal or state privacy law, Canadian provincial privacy law, or any privacy law outside the two countries.

## Open questions

1. **What the privacy step of the materials-upkeep journey is.** Decided (People Enablement 4): the trainer works from the published requirements, with the Privacy officer's help on request, and checks a release at approval; revision does not wait for publication. What follows is the earlier reasoning, kept for the stage order, which the journey still has to follow: the stage is named "Legal and privacy check of the revised materials" and names the Privacy officer, but the capability it uses publishes requirements and explains them; it does not check a team's materials. Either the People-practice trainer checks the materials against the published requirements with the Privacy officer's explanation and help (what this entry and its specification describe), or the Privacy officer checks the materials, which no capability covers and which would need a rule on what a result of "does not meet" does. The stage also comes before the revision (stage 4), so "revised materials" cannot yet exist at stage 3 as the stages are ordered.
2. No context-map row carries privacy requirements from Privacy & data protection to People-practice training & materials or to Candidate screening support (another Business Support domain; between domains only agreed messages cross), to the Technical Team, or to the Management Team other than as "privacy obligations", two-way, with Compliance. The only row out to a team reads "privacy requirements", Out to the team, to Product Teams, and the Product Team map lands it in Knowledge acquisition & practitioner research alone, although the graph names Product development as the destination and the requirements apply to every team.
3. No privacy requirement for candidate data has been written. The people-enablement contracts already raise `bss.undecided.candidate-privacy-requirements` for what candidate data may be collected, what a candidate is told and what an applicant record must meet.
4. How this publication and the Management Team's obligations register fit together. Decided (Legal 14): the register is the single source and Privacy & data protection reads it; the context-map row "legal requirements" from Regulatory & compliance advisory now states an old position. Still open: whether `bss:capability/legal-obligation-tracking` stays at stage 1 of the privacy lifecycle journey beside `mgmt:capability/obligations-register-publication`.
5. Which US states and Canadian provinces the requirements must cover is open, because the states where people and customers are located are not listed. For the materials-upkeep journey this is the journey's own recorded gap at stage 3.
6. What the Privacy officer's approval covers, and whether a requirement that binds every team needs anything more than that role's approval (for example the Management Team's Compliance or Standards), is not recorded. The graph's mode is a candidate.
7. Where the requirements are published and how teams are told that one changed: `bss:journey/data-policy-change-update` starts from the publication, and no agreed message is recorded for any destination but the row in open question 2.
8. What happens when a team disagrees with a requirement.
9. Whether the data inventory (context map, section 1, Data governance & stewardship to Privacy & data protection, "Privacy starts from knowing what data exists") must exist before requirements are published.
10. Whether a version of the requirements that has been replaced is kept, where, and for how long (the retention schedule sets no period for it).
