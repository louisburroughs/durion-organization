---
id: tech:review/engineering-principles
status: draft
owner: tech:domain/architecture-standards
---

# Engineering principles (proposed standards)

These are **92 technology-neutral principles** for how the Technical Team and Product Teams build products. They come from the 77 current architecture decision records (ADRs) of Positivity's repository, and The Board asked for them on 15 December 2026 (Technical domain map, Decisions from review). They are **proposed standards**. They guide teams until Management's Standards subdomain approves them, and bind once it does. All are drafts, and none is agreed yet.

| Theme | File | Principles | Drafted by |
|---|---|---:|---|
| Architecture, boundaries and integration | [principles-architecture.md](principles-architecture.md) | 17 | Architecture & Standards |
| Security, identity, access and data protection | [principles-security.md](principles-security.md) | 15 | Architecture & Standards |
| User experience and front ends | [principles-user-experience.md](principles-user-experience.md) | 15 | Architecture & Standards (Design systems & UX practices) |
| Delivery, quality and operations | [principles-delivery.md](principles-delivery.md) | 15 | Delivery Practices & Tooling |
| AI and agent tools | [principles-ai.md](principles-ai.md) | 14 | AI & Agent Engineering |
| Domain modelling lessons | [principles-domain-modelling.md](principles-domain-modelling.md) | 16 | Knowledge Engineering |

Each principle says what it asks of the Technical Team and of Product Teams, and which subdomains and capabilities it applies to.

## How they were made

1. **Brief.** [BRIEF.md](BRIEF.md) sets the rules. Write the spirit, not the technology. Copy no ADR text and name no Positivity module, service or vendor, because this repository is public. Leave out superseded ADRs. From business-domain ADRs, keep only the lessons any product could use.
2. **Draft.** Each domain agent drafted its theme.
3. **Check.** Five agents checked the drafts; their notes are in [check/](check/).
   - Data Management & Security checked them against Business Support's security and privacy policies, which bind as they are.
   - Product Development checked that a Product Team can follow each principle without being gated.
   - Knowledge Engineering checked for overlaps and contradictions between themes.
   - AI & Agent Engineering and Marketing & Analytics Enablement checked the principles that touch their domains.
4. **Apply.** Each drafter applied the agreed changes ([APPLY.md](APPLY.md)). Duplicates now point to one principle. The four contradictions were settled. One exception record is defined in EP-ARC-04. Product Development's objection to EP-UX-03 was accepted ([reply](check/tech-architecture-standards-reply.md)).

**Citations** to the ADRs were kept only in disposable side notes, deleted on 15 December 2026 once the principles were approved. **The approved principles now live in the Technical knowledge catalog** as six policies (`ontologies/technical/knowledge-catalog/policies/engineering-principles-*.md`) and in the graphs as 92 `Rule` nodes (`tech:policy/ep-<code>-<nn>`); the files in this folder are the working record.

## Still open

Each principles file ends with its own "Points left open". Across all six files:

- **For The Board** (answered below):
  - the accessibility standard;
  - whether the billing decision covers payments a product takes from its own customers;
  - shared or dedicated hosting by default;
  - Business Support's data classification scale;
  - whether to add candidate capabilities for localisation and for testing practice;
  - an exception route for security policies other than runtime access;
  - whether recorded non-goals also go into the ADR template;
  - which product-ontology guides take the domain-modelling lessons.
- **Roles, to park:**
  - who signs off a suppressed finding or a standing change to logging;
  - whether an AI agent may ever accept a risk.
- **Waiting on other work:**
  - the vulnerability limits, which Security policy & risk will publish;
  - which US states and Canadian provinces apply;
  - who drafts the shared measure-definition template first;
  - Product Ontology's agreement to EP-AI-08's line for Product Teams.

## The Board's answers (15 December 2026)

Recorded in the Technical and Business Support domain maps:
1. WCAG 2.2 at level AA for every product's screens.
2. Billing covers card payments a product takes from its own customers too, through a bought, processor-neutral payment service.
3. Shared or dedicated hosting is decided per product.
4. Business Support adopts four data classes: Public, Internal, Confidential and Restricted, with card data outside them.
5. Candidate capabilities for localisation and testing practice are to be proposed later.
6. One exception route covers every security and privacy policy, decided by Security policy & risk.
7. The ADR template gains a non-goals section.
8. The domain-modelling lessons enter the named product-ontology guides as Proposed rules, after approval.

The "Points left open" in each principles file are now settled for these eight, and the files have not been rewritten. The role questions and the points waiting on other work stay open.

## Next

1. The Board answers its questions.
2. The principles go to Standards for approval.
3. Approved principles become Technical catalog policies and graph `Rule` nodes, linked to the capabilities they govern. The side notes are then deleted.
