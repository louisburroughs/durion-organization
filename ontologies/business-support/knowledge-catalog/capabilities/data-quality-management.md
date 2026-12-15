---
id: bss:catalog/capability/data-quality-management
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/data-quality-management]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Data governance & stewardship, "Business data ownership, data catalog and quality (product ontologies stay with their teams)"; Decisions from review, who owns customer data lost or corrupted inside a product without a security breach, and which Business Support subdomain helps)
  - ontologies/business-support/domain-models/context-map.md (section 2, Data Management & Security to Product Teams and to other domains; section 4, Product Teams and Management Team rows)
  - ontologies/business-support/domain-models/journey-map.md (Resolving a business data quality problem, stages 1, 3 and 5)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - CLAUDE.md (Context-map design rules, the constraints a team must accept as they are)
  - bss:catalog/capability/business-data-ownership-assignment
  - bss:catalog/capability/data-catalog-maintenance
  - bss:catalog/capability/data-loss-recovery-support
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - pt:catalog/capability/analytics-data-preparation
  - pt:catalog/capability/catalog-error-correction
  - pt:catalog/capability/live-product-maintenance
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-060)
---

# Data quality management

Defines quality expectations for business data, and tracks and follows up on quality problems with the data's owners (graph description, candidate).

This entry is written for one journey: *Resolving a business data quality problem* (`bss:journey/data-quality-issue`), where the capability is used three times: stage 1, "Report of the quality problem"; stage 3, "Assessment of impact and cause"; and stage 5, "Follow-up and notice to users of the data". The journey takes a quality problem "from report to fixed at source by the data's owner", and ends when "the problem is fixed at source by the data's owner and users of the data know" (graph journey node). No other journey in the graphs uses the capability.

No data asset, data value, owner's identity or personal data is stored in this ontology repository (`CLAUDE.md`, working agreements). Expectations, problems and follow-ups are kept in a company system outside it.

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team: "Business data ownership, data catalog and quality (product ontologies stay with their teams)" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph gives the capability no `relates_to` edge to another subdomain. No context-map row carries a quality problem into Data governance & stewardship, or a follow-up or notice out of it, to a Product Team, the Technical Team or the Management Team (open questions 3 and 4). The domain coupling "Data Management & Security → other domains: open host service, published language" covers policies published once, not a problem report.

## Roles

- Accountable: Data steward (`bss:role/data-steward`), "advising teams on business data ownership, the data catalog and data quality" (graph role description).
- Contributing: none in the graph.
- In this journey: at stage 1 the Data steward and the Product Team's Business analyst (`pt:role/business-analyst`), who finds a problem while preparing data (Analytics data preparation); at stages 3 and 5 the Data steward. At stage 4, between them, the Product engineer (`pt:role/product-engineer`) and the Catalog steward (`pt:role/catalog-steward`) fix at source in the Product Team (journey map).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason: "Checks run as rules and AI drafts expectations and follow-ups, but a role approves expectations that bind the data's owners." So checks against approved expectations may run as rules; an agent drafts expectations, assessments and follow-ups; nothing drafted stands or is sent until the Data steward approves it (*Proposed* reading: the graph names "a role", and the Data steward is the accountable role).

## Starts when

- Quality expectations for a business data asset are to be defined or changed. What starts that is not recorded (open question 5).
- In this journey, stage 1: "a team, analysis or check finds business data that does not meet its quality expectations" (journey trigger). One named route is the Product Team's Business analyst finding a problem while preparing data for analysis (`pt:catalog/capability/analytics-data-preparation`, open question 5: no context-map row carries the report).

## Ends when

- Expectations: the Data steward has approved them, and they stand for the asset; or has not, and nothing new stands.
- In this journey, stage 3: the impact and cause of the problem are assessed and approved by the Data steward, and the problem is put to the data's owner, identified at stage 2 (Business data ownership assignment), to fix at source.
- In this journey, stage 5: the owner's fix has been followed up and users of the data have been told (journey outcome). Who the users are and how they are told is open (open question 4).

The fix itself is not made here: it is made at source by the owner (journey outcome; stage 4 in the Product Team).

## Exceptions

Settled by a recorded source:

- **Nothing drafted stands without approval.** An agent drafts expectations, assessments and follow-ups; the Data steward approves before any of them is relied on or sent (graph mode reason, candidate).
- **The owner fixes at source.** The capability tracks and follows up; it does not change the data (graph description; journey description and outcome, "fixed at source by the data's owner").
- **Customer data lost or corrupted inside a product goes on as a non-breach data loss.** At stage 3, if the assessment shows customer data inside a product is lost or corrupted, the journey continues as *Recovering from customer data loss without a security breach* (journey stage 3 gap and `hands_to`), led by Data loss recovery support in the same subdomain. The loss stays with "the Product Team, with Business Support, reporting the actions taken back to the Management Team" (Business Support domain map, Decisions from review).
- **The approved assessment is the input of a product's catalog correction** (Product steward survey, Product Ontology 13, decided 7 December 2026): where a wrong entry is found in a product's catalog, the Data steward's approved assessment is what the Product Team's Catalog stewardship & change control takes in; the correction notice and telling customers are the Product Team's.
- **Product ontologies stay with their teams.** Where the data at fault is in a product's catalog, its correction stays with the Product Team's Catalog stewardship & change control (stage 4, `pt:capability/catalog-error-correction`); this capability takes over no product ontology ([policy](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md)).
- **No owner is guessed.** The follow-up goes to the owner recorded in Business data ownership assignment; where none is recorded, that is said and nobody is named on an assumption (`bss:catalog/contract/business-data-ownership-assignment`, guarantee 3).
- **Expectations are advice agreed with the owner** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 16): Data governance & stewardship agrees quality expectations with the data's owner and publishes them as advice. They bind no team.
- **An unfixed problem stays open and reported**, with facilitation if the owner asks (Data Management & Security 16). There is no deadline and no escalation by Business Support.
- **Customer data inside a product is recorded as the Product Team's, and Management data is fixed in its owning subdomain** (Data Management & Security 16).

Not settled; each is an open question:

- How a problem reaches the subdomain, and how users of the data are told (open questions 3 and 4).
- To whom an unfixed problem is reported (open question 2).
- What happens when the assessment suggests a security breach rather than a quality problem (open question 7).

## Rules it depends on

- [The data catalog leaves product ontologies with their teams](../policies/data-catalog-leaves-product-ontologies-with-their-teams.md) (Business Support Team, draft).
- The decisions from review on non-breach data loss (Business Support and Product Team domain maps); not yet a catalog policy.
- The context-map design rule that Product Teams are customers and the only constraints a team must accept as they are are Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations (`CLAUDE.md`). A data quality expectation is not one of them: it is advice (Data Management & Security 16).

## Used by

- `bss:journey/data-quality-issue`, stage 1 "Report of the quality problem" (beside Analytics data preparation, Product Team), stage 3 "Assessment of impact and cause", stage 5 "Follow-up and notice to users of the data".

## Specification

[`../specifications/data-quality-management.feature`](../specifications/data-quality-management.feature)

## Contract

[`../contracts/data-quality-management.md`](../contracts/data-quality-management.md) (draft)

## Evidence

Nothing in the RAG covers a duty to keep business or customer data accurate, or to tell anyone of inaccurate data, in the US (federal or the states involved, not listed) or in Canada. This entry states no law.

## Open questions

1. **Whether expectations bind a Product Team.** The graph's mode reason says a role approves "expectations that bind the data's owners". Where the owner is a Product Team, a binding expectation set in Business Support would be a constraint the team must accept, and data quality expectations are not among the constraints `CLAUDE.md` lists (standards approved by the Management Team, security and privacy policies, legal and financial obligations). Decided (Data Management & Security 16): expectations are agreed with the owner and published as advice; they bind no team.
2. **When the owner does not fix.** Decided (Data Management & Security 16): the problem stays open and reported, with facilitation if the owner asks. To whom it is reported, and the context-map row to Consensus facilitation & escalation support, are not recorded.
3. **How a problem is reported.** No context-map row carries a quality problem from a Product Team (Business analytics, among others), the Technical Team or the Management Team into Data governance & stewardship (`pt:catalog/capability/analytics-data-preparation`, open question 5).
4. **Who the users of the data are and how they are told.** The journey outcome says users of the data know; no row carries the notice and the users are not identified (perhaps from the data catalog; not recorded).
5. **What starts an expectation** (a new asset, onboarding of an asset under governance, a found problem) and how expectations are kept current.
6. **Corporate business data.** "Owners of corporate business data (finance, people) are Management Team subdomains; no capability there names fixing data quality" (stage 4 gap). Decided (Data Management & Security 16): Management data is fixed in its owning subdomain. **Decided 9 December 2026 (open register bss-060):** the Data governance & stewardship link goes, in the Management Team, to Payroll & benefits (HR/payroll data) and Accounting & financial reporting (financial records), each for the data it owns; in each Product Team, to DevOps for customer data inside the product. Product ontologies stay with their teams and are not a target. Which capability in those subdomains does the fixing, and the cross-domain contracts for the rows, are still to be added; more Management data sets may need more rows once catalogued.
7. **A suspected security breach.** The journey is for problems without a breach; how a problem that looks like a breach leaves this journey for Security operations & incident response is not recorded here.
8. **Personal data in the evidence.** A report or assessment may carry examples of the faulty data, which may include personal data. Treated as personal data until Privacy & data protection says otherwise (*Proposed*).
9. **What a quality expectation consists of** (kinds of check, thresholds) is not recorded; no threshold is stated here.
