---
id: tech:review/engineering-principles/new-capabilities/localisation
status: draft
owner: tech:domain/architecture-standards
sources:
  - ontologies/technical/domain-models/reviews/engineering-principles/principles-user-experience.md
  - ontologies/technical/domain-models/domain-map.md
---
# Proposal: a candidate capability for localisation

**This is a Proposal** from the Architecture & Standards domain agent. Nothing here is decided. It answers The Board's decision of 15 December 2026 (Technical domain map, Decisions from review, row "What do the engineering principles leave for The Board?", item 5): a candidate capability for localisation is to be proposed in Design systems & UX practices. It is not in `graph.yaml`, the capability map or the knowledge catalog; it reaches them only if adopted, through the `change-subdomain` skill.

**Localisation** means making a product work for each language and region: its words translated, and its dates, times, numbers and money shown the way people there expect.

## The capability

| Field | Proposed value |
| --- | --- |
| Id | `tech:capability/localisation-practice-guidance` |
| Label | Localisation practice guidance |
| Subdomain | `tech:subdomain/design-systems-ux-practices` (`part_of`) |
| Relates to | `pt:subdomain/product-design-ux` (`relates_to`, role: "destination of localisation practice; each product localises its own screens") |
| Mode | `ai-led-human-approved` |
| Provider | `in-house` |
| Accountable role | `tech:role/design-system-steward` (`owned_by`) |
| Contributing roles | `tech:role/component-maintainer` (`relates_to`, role: "versioning and release of the formatting helpers and the missing-key and pseudo-translation tooling"); `tech:role/standards-proposer` (`relates_to`, role: "the key-naming convention, message format and fallback order proposed for the standards path") |
| Status, basis | `candidate`, `proposal` |

**Description.** Providing the localisation practice and tooling that Product Teams can adopt so that their products can be translated and formatted for each language and region. It covers: a key-naming convention for translation resources, a message format with placeholders and plural rules, and the order in which a language is chosen (the person's choice, then the device's, then the product default); layout patterns that work in left-to-right and right-to-left scripts; helpers that format dates, times, numbers and money by locale, a pattern for calendar-day values, and a test helper that derives "today" from an injected clock; and tooling that finds missing translation keys and runs pseudo-translation (replacing text with longer, accented stand-ins) to expose text that overflows or is cut off. Each Product Team decides which languages its product ships and does the translating; this capability provides the method and the tools, not the translations.

**Mode reason.** AI can draft conventions, helpers and test cases from published locale data and the principles, and can find missing keys; a role approves each release because Product Teams build on it and a wrong format shows people the wrong day or amount.

**Provider reason.** The conventions and patterns are Durion's own. The locale data the helpers read (formats per region) would come from an existing published source rather than be written by Durion; which one is a Component sourcing question (open question 3).

## Engineering principles it serves

| Principle | What this capability provides for it |
| --- | --- |
| EP-UX-05 Words live outside the code and are written for every language | The key-naming convention, message format, fallback order, right-to-left layout patterns, and the missing-key and pseudo-translation tooling (the principle's whole "Technical Team" line). |
| EP-UX-06 Dates, times and numbers follow the person's locale and calendar | The formatting helpers, the calendar-day pattern and the injected-clock test helper (the principle's whole "Technical Team" line). |
| EP-UX-09 A screen says only what it knows | Shares with Pattern catalog curation the test approach that checks each message's wording "in the real language files". |
| EP-UX-15 Notifications reveal nothing to a bystander | Its message format is how a notification's visible words come "from the app in the person's language". |
| EP-UX-01 and EP-UX-04 (accessibility) | Right-to-left layout and pseudo-translation overflow checks feed the accessibility review; Accessibility practice guidance stays accountable for accessibility itself. |
| EP-AI-08 (the model's map of the product) | Light touch: a product's glossary holds "its terms per language"; this capability's key convention should not conflict with it. Owned by AI & Agent Engineering; consistency only, no new duty. |

Today EP-UX-05 and EP-UX-06 list `tech:capability/design-method-guidance` under "Applies to". If this proposal is adopted, both should list `tech:capability/localisation-practice-guidance` instead or as well (open question 2).

## Journeys that would use it

All are existing candidate journeys; stage numbers are those in the graphs.

| Journey | Stage | Why |
| --- | --- | --- |
| `tech:journey/design-and-accessibility-practice-update` | 2, "Revision of the practice and design system" | Localisation practice is revised alongside design and accessibility practice when a method or a locale standard changes. |
| `tech:journey/design-system-release-and-adoption` | 2, "Build and release of the design system version" | The formatting helpers and right-to-left patterns ship with a design system version. |
| `pt:journey/feature-delivery` | 3, "Design of the user experience" | A new feature's words and formats are designed to the practice. Needs agreement from `pt-product-development`. |
| `pt:journey/feature-delivery` | 6, "Testing against contracts and catalog rules" | Missing-key and pseudo-translation checks run with the feature's tests. Needs agreement from `pt-product-development`. |
| `pt:journey/design-system-upkeep` | 1 (the stage that already uses Design system maintenance and Accessibility practice guidance) | A product's own design system takes up a changed localisation practice. Needs agreement from `pt-product-development`. |
| `pt:journey/help-content-update` | 3, "Rewriting from the approved catalog" | Help content is written to the same keys and message format, so guides in each language match the product. Needs agreement from the Product Team's Customer Experience agent. |

## Typed edges to existing capabilities

| From | Edge | To | Why |
| --- | --- | --- | --- |
| `tech:capability/localisation-practice-guidance` | `parallel_with` | `tech:capability/accessibility-practice-guidance` | Both are revised in the same stage of the practice-update journey; neither waits for the other. |
| `tech:capability/localisation-practice-guidance` | `precedes` | `tech:capability/design-system-maintenance` | Formatting helpers and right-to-left patterns are settled before they are released in a design system version. |
| `tech:capability/localisation-practice-guidance` | `relates_to` | `tech:capability/design-method-guidance` | Localisation is one of the design methods; this split takes it out of the general method guidance. |
| `tech:capability/localisation-practice-guidance` | `relates_to` | `tech:capability/pattern-catalog-curation` | The right-to-left and calendar-day patterns are listed in the pattern catalog. |
| `tech:capability/standards-check-definition` | `requires` | `tech:capability/localisation-practice-guidance` | Only if Standards approves the key convention as a standard: a pipeline check for missing keys then needs its definition. |
| `tech:capability/localisation-practice-guidance` | `precedes` | `pt:capability/user-experience-design` | A product designs its screens to the published practice. Needs agreement from `pt-product-development`. |

## Open questions

1. **Separate capability or part of Design method guidance?** The Board asked for a candidate capability, so one is proposed; the alternative is to widen Design method guidance's description. Recommendation: separate, because it ships tooling and helpers, which method guidance does not.
2. **"Applies to" in EP-UX-05 and EP-UX-06.** Whether to replace or add to `tech:capability/design-method-guidance` there.
3. **Locale data source.** Which published source of regional formats the helpers read is a build-or-buy question for Component sourcing; none is chosen here.
4. **Where the missing-key and pseudo-translation checks sit in a pipeline** is for Delivery Practices & Tooling (`tech-delivery-practices-tooling`), as EP-UX-04 already says for accessibility checks.
5. **Jurisdiction.** US first, then Canada: whether any law requires a product to be offered in a given language (for example French for customers in Quebec) is a legal question for `bss-legal`, not answered here, and depends on which provinces and states customers are in, which are not yet listed. Going into the EU or the UK would add more languages, not a different practice.

## Knock-on effects if adopted

- Technical `graph.yaml`: one capability node, its `part_of`, `relates_to`, `owned_by` and typed edges, and the `uses` edges in the two Technical journeys; Product Team `graph.yaml`: the `uses` edges in its three journeys and the edge to `pt:capability/user-experience-design` (both teams' agreement).
- Regenerate the capability, role and journey maps; a catalog entry, specification, contract and tool design follow the standard run.
- `principles-user-experience.md`: the "Applies to" lines of EP-UX-05 and EP-UX-06.
