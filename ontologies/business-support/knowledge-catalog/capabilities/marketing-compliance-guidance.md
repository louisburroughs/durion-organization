---
id: bss:catalog/capability/marketing-compliance-guidance
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/marketing-compliance-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/capability/legal-constraint-explanation
  - bss:catalog/capability/privacy-requirements-publication
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-035)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-097)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-11)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-041, mgmt3-054, E-01, E-04, E-06)
---

# Marketing compliance guidance

Builds advertising and marketing-consent constraints into the methods and templates so teams' own marketing starts from a compliant pattern. The constraints come from the Legal domain and the privacy requirements from Privacy & data protection; this capability carries them into the shared methods and templates and states no law of its own.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. In the graph it `relates_to` Regulatory & compliance advisory ("source of the legal constraints") and Privacy & data protection ("source of the privacy requirements"). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Marketing methods steward (`bss:role/marketing-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): "Coverage of the advertising and consent constraints in marketing training".
- Beside it at stage 3 of `bss:journey/marketing-method-lifecycle`, "Building in advertising, consent and privacy constraints": the Regulatory advisor (`bss:role/regulatory-advisor`, accountable for Legal constraint explanation) and the Privacy officer (`bss:role/privacy-officer`, accountable for Privacy requirements publication). They supply the constraints, and, when a constraint is new or changed, confirm what was built in: the confirmation sits in Privacy & data protection (privacy constraints) and in Regulatory & compliance advisory (advertising and consent constraints) (decided, Marketing & Analytics Enablement 2; needs agreement from `bss-data-management-security` and `bss-legal`). They are not roles of this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI drafts the constraints into templates, but a role holder must approve each because errors create legal exposure; legal input comes from the Legal domain. Legal advice itself comes from a third-party expert service through Legal ([policy](../policies/legal-advice-from-third-party-expert-service.md)); this capability is in-house because it carries advice already given into methods and templates.

## Starts when

One of these, each from a journey map (candidates):

- A marketing method or template has been drafted or revised and the constraints are to be built in before publication (`bss:journey/marketing-method-lifecycle`, stage 3).
- A change in advertising, consent or privacy law or regulator guidance affecting marketing has been identified and its obligations explained (`bss:journey/marketing-rule-change-update`, stage 1), and the affected methods and templates are to be assessed (stage 2) and updated (stage 3).
- Privacy requirements have been published or changed and are being explained to teams (`bss:journey/privacy-requirements-lifecycle`, stage 4, "Publication and explanation to teams", where the Marketing methods steward is named).
- A team's practice is being generalized into a shared method and is checked for compliance (`bss:journey/team-practice-harvest`, stage 3, "Compliance and data-use check").
- A team produces material for a campaign from the methods and templates (`pt:journey/marketing-campaign`, stage 3). Checking the team's material sits in a new Product Team capability in Go-to-Market, which uses this capability's guidance; the Product marketer approves campaigns within an approach the team agreed by consensus (decided, Marketing & Analytics Enablement 8; needs agreement from `pt-go-to-market`). This capability supplies the constraints already built in, not a check.

## Ends when

The method or template carries the advertising, consent and privacy constraints that apply, as Legal explained them and as Privacy & data protection published them; new or changed constraints have been confirmed, the confirmation sitting in Privacy & data protection (privacy constraints) and in Regulatory & compliance advisory (advertising and consent constraints); and the Marketing methods steward has approved it, so that the check has passed and the method or template may be published, and teams' own marketing starts from a compliant pattern (graph description; `bss:journey/marketing-method-lifecycle`, outcome "A compliant marketing method or template is published"). After a change in marketing rules: the affected methods and templates stay available, flagged as carrying a superseded constraint, until the update is approved; teams using them are told and each re-checks its own material (`bss:journey/marketing-rule-change-update`, outcome; decided, Marketing & Analytics Enablement 3). They are told by the flag on the published method or template (open question 5).

## Exceptions

Settled by recorded text:

- **No law of its own.** The legal constraints come from the Legal domain (graph `relates_to` and mode reason) and the privacy requirements from Privacy & data protection, where they are published once; other domains do not keep a version of their own ([Privacy requirements published once for every team](../policies/privacy-requirements-published-once-for-every-team.md), point 3). Where no constraint has been explained or no requirement published for a matter, nothing is built in on a guess.
- **No approval of a team's marketing.** Supplying a method is never a routine approval of what a team does with it ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)); interfaces carry advice, options and services (context map, design principle 2). A team asking Business Support to check or approve its own campaign or material before release is told that the constraints are in the methods and templates and that the marketing is its own. For a plan it wants to know is legally possible, the team may ask Regulatory & compliance advisory for compliant-path design (Business Support context map, section 4, "compliant-path design", two-way). The alternatives go back on one team-level row, Regulatory & compliance advisory to Product Teams and Management Team, to the team subdomain that asked, named in the message and not in the row (decided, Marketing & Analytics Enablement 15, first register bss-064; the row is drawn in the Product Team's and Management Team's maps under second register bss2-035).
- **The constraints are accepted as they are, with help.** Legal and privacy constraints are among those a team must accept as they are, and they come with an explanation and help to meet them (context map, design principle 2).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **A condition of publication** (Marketing & Analytics Enablement 1): a new or changed method or template is published only after this check passes; an unchecked or failed one is not published.
- **Who confirms** (Marketing & Analytics Enablement 2): the Marketing methods steward approves; when constraints are new or changed, the confirmation sits in Privacy & data protection (privacy constraints) and in Regulatory & compliance advisory (advertising and consent constraints); reusing constraints already confirmed needs no second confirmation.
- **A built-in rule changes** (Marketing & Analytics Enablement 3): the method or template stays available, flagged as carrying a superseded constraint; teams are told and each re-checks its own material.
- **A team's own material** (Marketing & Analytics Enablement 8): checked by the team, in a new Product Team capability in Go-to-Market, using this guidance; never by Business Support.

Resting on the graph's mode (candidate):

- Constraints built into a method or template that the Marketing methods steward has not approved are not published; the method or template stays as last approved.

Not settled; each is an open question:

- Which methods and templates a change in marketing rules affects (no register links them to the obligations they carry).
- Which US states, and whether Canada, the constraints must cover.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- [Privacy requirements published once for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): points 3 to 5.
- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft): the source of the legal constraints.
- Business Support context map, design principle 2 ("Enable, don't gate"). No catalog entry states it as a rule.

## Used by

- `bss:journey/marketing-method-lifecycle`, stage 3, "Building in advertising, consent and privacy constraints".
- `bss:journey/marketing-rule-change-update`, stage 2, "Assessment of affected methods and templates", and stage 3, "Update of methods and templates".
- `bss:journey/privacy-requirements-lifecycle`, stage 4, "Publication and explanation to teams".
- `bss:journey/team-practice-harvest`, stage 3, "Compliance and data-use check".
- `pt:journey/marketing-campaign`, stage 3, "Production of materials".

## Specification

[`../specifications/marketing-compliance-guidance.feature`](../specifications/marketing-compliance-guidance.feature)

## Contract

[`../contracts/marketing-compliance-guidance.md`](../contracts/marketing-compliance-guidance.md) (draft)

## Evidence

The RAG holds one research note on marketing and consent (US federal, Canada federal; `bss:rag/research-note-marketing-and-consent`), evidence and not policy; it holds no source for any US state or Canadian province. This entry therefore states no law, and no scenario names a legal requirement. See the notes' `evidence_needed`.

## Open questions

1. Settled (third open register, bss3-041, 10 December 2026): **how the constraints reach this subdomain.** The two existing Business Support rows are widened and no new row is added: "Regulatory & compliance advisory → Marketing methods & training" carries "explained constraints (on request)" as well as the confirmation of new or changed constraints, and "Privacy & data protection → Marketing methods & training" carries "published privacy requirements; the Privacy officer's help on request" as well as the confirmation, the same wording as the People-practice training & materials row (People Enablement 18). The privacy half travels on `bss:event/privacy-requirements-publication/privacy-requirements-published`; there is no separate hand-over message. Legal still explains only on request (Legal 6).
2. Settled (Marketing & Analytics Enablement 1): this stage is a condition of publication.
3. Settled (Marketing & Analytics Enablement 2): the steward approves; the confirmation of new or changed constraints sits in Privacy & data protection (privacy constraints) and in Regulatory & compliance advisory (advertising and consent constraints). The confirmations cross on the rows "confirmation of new or changed constraints", widened by bss3-041 (open question 1); no cross-domain contract is written for them.
4. No register links methods and templates to the obligations they carry, so which ones a change affects cannot be shown (gap in `bss:journey/marketing-rule-change-update`, stage 2).
5. Settled (Marketing & Analytics Enablement 3 and 5; second open register, points confirmed, point 16): teams using a flagged method or template are told by the flag on it, on the published-once row "marketing methods, templates, training", Out to the team; `bss.undecided.template-update-notice-to-teams` is retired. The reading was confirmed by The Board (second confirmation cycle, C-11 item 6).6. Settled (Q-097, second confirmation cycle, 10 December 2026): a changed marketing obligation reaches this subdomain because it reads Compliance's published obligations register directly, on a new row "Compliance to Marketing methods & training" (as People-practice training & materials does, People Enablement 3; Legal 14), and a new register version arrives as the event `mgmt:event/obligations-register-publication/register-version-published` (`bss:journey/marketing-rule-change-update`, stage 1). Regulatory & compliance advisory explains a change only on request (Legal 6); there is no second channel through it. `bss.undecided.obligation-view-handover-message` is no longer raised by this capability; the answer covers only this subdomain's part of the code.
7. Which US states, and whether Canada, the constraints must cover: the states where Durion's customers and the people its marketing reaches are located are not listed. The Board parked the list (third open register, E-01), so federal-only answers stand and state and provincial law is not checked. Advertising and marketing-consent rules (bss3-088) rest on that research note at federal level only: The Board added fightspam.gc.ca and crtc.gc.ca (Canada's anti-spam law, CASL) to the research list (E-04) and accepted a research note "Marketing and consent (US federal, Canada federal)" once its sources' licence is known (E-06); it is in the RAG (`bss:rag/research-note-marketing-and-consent`).
8. Settled (Marketing & Analytics Enablement 8): a new Product Team capability in Go-to-Market checks a team's own material, using this guidance; the capability does not exist in the Product Team graph yet (needs agreement from `pt-go-to-market`).
9. What the "Compliance and data-use check" of a team's practice (`bss:journey/team-practice-harvest`, stage 3) does with a practice that cannot be made compliant is not recorded.
10. Whether a constraint built in that later turns out wrong is corrected through a new release only, and what teams already using it are told, is not recorded.
