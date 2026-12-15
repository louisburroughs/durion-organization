---
id: tech:review/engineering-principles/check/bss-marketing-analytics-enablement
status: draft
owner: bss:domain/marketing-analytics-enablement
---

# EP-DOM-12 check: Marketing & Analytics Enablement

**Verdict: agree, with a change.**

The principle itself is sound and fits Business Support's analytics methods: a measure that names its basis, exclusions and sources is exactly what a shared reporting standard should require. The change is about where the template lives. Shared analytics methods and reporting standards sit in Business Support's *Business analytics methods & training* subdomain (domain map), so the measure-definition template should be one template, held as a reporting standard there and reused by the specification method, not a second one in the Technical Team's method alone.

## Exact wording proposed

**Technical Team.** Use the measure-definition template (basis, inclusions, exclusions, period rule, sources) in the specification method, and add a coverage check that each measure names its sources.

**Business Support.** Keep the same template as a reporting standard in the analytics methods, and teach it in analytics training. One template serves both.

**Applies to.** `tech:subdomain/specification-contract-methods`, `tech:capability/ontology-coverage-measurement`, `bss:subdomain/business-analytics-methods-training`, `pt:subdomain/business-analytics`. *Proposal:* guide 6 (measures).

(Remove "Touches analytics methods in Business Support: needs agreement from `bss-marketing-analytics-enablement`" once this is accepted.)

## Open question

Who drafts the shared template first (Technical Team's specification method or Business Support's analytics methods) is not recorded. Neither side gates the other; Product Teams still write their own measures. Park in the Business Support domain map's open questions if not settled with the principles.
