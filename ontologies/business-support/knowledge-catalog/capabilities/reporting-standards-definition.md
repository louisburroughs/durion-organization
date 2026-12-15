---
id: bss:catalog/capability/reporting-standards-definition
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/reporting-standards-definition]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/capability/product-p-l-reporting
  - bss:catalog/capability/cost-allocation
  - bss:catalog/capability/analytics-method-library
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
---

# Reporting standards definition

Defines shared reporting standards and common metric definitions that teams adopt by choice, so results compare like with like; a definition binds only once Standards approves it for company-wide reporting. Each team produces its own reports and figures with them.

## Where it sits

Business analytics methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. The domain map gives the subdomain "Shared analytics methods, shared reporting definitions and training that teams use to produce their own analysis. Teams adopt the definitions by choice. A definition binds only once Standards approves it for company-wide reporting". (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Product economics & profit participation (Business Support, Financial Advisory: "reliance on the standards to compare products") and to Business analytics (Product Team: "reporting to the standards"). The Business Support context map carries one row for it: "Business analytics methods & training → Product economics & profit participation: reporting standards. Teams report the same way, so product economics compares like with like."

## Roles

- Accountable: Analytics methods steward (`bss:role/analytics-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): teaching of the reporting standards and common metric definitions.
- Named with it in the journey map (candidates): Product economics analyst (`bss:role/product-economics-analyst`) in building the product-level P&L and in consultation on a standard; Business analyst and Team finance steward (Product Team, `pt:role/business-analyst`, `pt:role/team-finance-steward`) in consultation and in reporting to the standard.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted (secondary: deterministic). Provider: in-house. Reason given in the graph: common metric definitions need judgement and agreement among teams, so a person leads; agreed definitions can then be applied as rules.

## Starts when

One of these, each from a journey map (candidates):

- A need for a common metric, or a change to an existing reporting standard, is raised by a team or by Product economics & profit participation (`bss:journey/reporting-standard-lifecycle`, trigger and stage 2).
- Product economics, the Management Team or a team finds that two teams report the same measure differently (`bss:journey/reporting-inconsistency-resolution`, trigger and stages 2 and 3).
- A cost allocation method is drafted or revised in line with the reporting standards (`bss:journey/cost-allocation-method-upkeep`, stage 2).
- A team's product-level P&L is built for a closed period and the published standards are used (`bss:journey/product-pl-explanation`, stage 3).
- A new team member is introduced to the standards, or the library's scheduled review point is reached (`bss:journey/new-member-method-introduction`, stage 2; `bss:journey/method-library-review`, stage 2).

## Ends when

The reporting standard is defined or changed, published and used by teams in their own reporting (`bss:journey/reporting-standard-lifecycle`, outcome). Business Support publishes it as a shared definition that teams adopt by choice; a standard needed for company-wide reporting goes to the Management Team's Standards for approval and binds every team once approved (decided, Marketing & Analytics Enablement 10; needs agreement from `mgmt-shared-operations`). For an inconsistency: the standard is clarified or corrected and the teams concerned are helped to report to it, without the domain judging or correcting their numbers (`bss:journey/reporting-inconsistency-resolution`, outcome).

## Exceptions

Settled by recorded text:

- Business Support is asked to produce a team's report, analysis or figures: it declines; the team produces its own with the standards ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).
- Two teams report the same measure differently: the standard is clarified or corrected; Business Support does not judge or correct the teams' numbers (`bss:journey/reporting-inconsistency-resolution`, outcome; a candidate journey).

Settled by decision (Business Support, `decisions-steward-survey.md`, Marketing & Analytics Enablement 10):

- Business Support publishes reporting standards as shared definitions; a team adopts one by choice and may report differently.
- Only a standard needed for company-wide reporting goes to the Management Team's Standards for approval (`bss:journey/reporting-standard-lifecycle`, stage 4); once approved it binds every team, as a Management-approved standard. Until then it is a shared definition.

Settled by the third open register (10 December 2026; policy content and role answers, draft):

- **Review and retirement**: the library's review may mark a standard to retire (Marketing & Analytics Enablement 4); a retired standard stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (P-02, bss3-050); each standard is reviewed once a year from its publication, earlier if usage reports show no use for six months (P-03, bss3-051); the Analytics methods steward proposes and approves the mark (R-04, bss3-072).
- **The archive** (fifth open register, bss5-037, Proposal; draft): when the notice period ends and the Analytics methods steward confirms the move (bss5-038), the retired standard is moved to the archive; a move asked for earlier is refused (bss5-039). An archived standard can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the standard that replaced it. Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain (bss5-036, A); the archive keeps a standard for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set.

Resting on the graph's mode (candidate):

- A draft standard or metric definition the Analytics methods steward has not settled is not presented as a published one.

Not settled; each is an open question:

- Which standards count as needed for company-wide reporting, and who says so.
- Whether an inconsistency comes from an unclear standard or from a team's data (gap in `bss:journey/reporting-inconsistency-resolution`, stage 2).
- How the retirement of a standard sits with a standard Standards has approved for company-wide reporting (Marketing & Analytics Enablement 10).

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the standards produce no team's report and set no team's figure, goal or target.
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"): no team needs an approval to use a published standard. No catalog entry states the principles yet.
- `CLAUDE.md`, context-map design rules: the constraints a team must accept as they are include Management-approved standards. A reporting standard is one only once Standards has approved it as needed for company-wide reporting (Marketing & Analytics Enablement 10); every other reporting standard binds no team.

## Used by

- `bss:journey/product-pl-explanation`, stage 3, "Building of the product-level P&L".
- `bss:journey/cost-allocation-method-upkeep`, stage 2.
- `bss:journey/reporting-standard-lifecycle`, stages 2, 3 and 5.
- `bss:journey/reporting-inconsistency-resolution`, stages 2 and 3.
- `bss:journey/new-member-method-introduction`, stage 2.
- `bss:journey/method-library-review`, stage 2.
- `bss:journey/team-usage-reporting`, stage 3.

## Specification

[`../specifications/reporting-standards-definition.feature`](../specifications/reporting-standards-definition.feature)

## Contract

[`../contracts/reporting-standards-definition.md`](../contracts/reporting-standards-definition.md) (draft). Cross-domain: [`../contracts/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md`](../contracts/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md) (draft).

## Open questions

1. **How a standard is agreed, and whether it binds.** Settled (Marketing & Analytics Enablement 10): Business Support publishes shared definitions teams adopt by choice; only those needed for company-wide reporting go to Standards and then bind. Which standards those are, and who decides it, is not recorded. Needs agreement from `mgmt-shared-operations`.
2. **No reporting standard has content.** The glossary entry "Reporting standards" says "No content yet"; the Product P&L reporting and Cost allocation entries both wait on it (their open questions 3 and 8).
3. **The cause of an inconsistency.** Telling an unclear standard from a team's data problem may need Data governance & stewardship; no agreed hand-off exists and no context-map row links the two subdomains.
4. **Order in the P&L cycle.** In `bss:journey/product-pl-explanation` this capability is at stage 3, after Cost allocation at stage 2, while the Cost allocation contract names the reporting standards as one of its inputs. In a closed-period cycle the stage uses a standard already published; defining one belongs to `bss:journey/reporting-standard-lifecycle`.
5. **Publication route.** Whether a standard is published by this capability or through the Analytics method library (Analytics method library entry, open question 8).
6. **Other readers.** The Management graph names this subdomain as "source of analytics methods and common metric definitions" for corporate performance measurement, and the only context-map row that carries reporting standards to the Management Team takes those needed for company-wide reporting to Standards for approval (BSS context map, section on the Management Team); no row carries them to a Product Team or to Strategy; the Product Team row is "analytics methods, training". Whether usage reports (`bss:journey/team-usage-reporting`, stage 3) follow the standards is not stated either.
7. How a standard need reaches this subdomain from Service request intake: no context-map row carries it (`bss:journey/reporting-standard-lifecycle`, stage 1).
8. Whether a standard must agree with the accounting policies the Management Team keeps the books by is not recorded.
