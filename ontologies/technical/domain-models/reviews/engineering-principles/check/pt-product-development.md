---
id: tech:review/engineering-principles/check/pt-product-development
status: draft
owner: pt:domain/product-development
---
# Check from a Product Team's side: Product Development

The question for each principle: can a Product Team follow its "Product Teams" line without being gated? A team is a customer. The Technical Team demonstrates and does not police. Only approved standards, Business Support's security and privacy policies, and legal and financial obligations bind as they are. Verdicts: **OK**, **Change** (with exact wording) or **Object** (with the reason). None of these is a decision.

| EP id | Verdict | Note |
| --- | --- | --- |
| EP-AI-01 | OK | The team decides and reviews this itself. |
| EP-AI-02 | OK | |
| EP-AI-03 | OK | The Business Support access policy binds as it is. |
| EP-AI-04 | OK | The approver is the product's own steward, inside the team. |
| EP-AI-05 | OK | The team records the choice itself. |
| EP-AI-06 | OK | The two Business Support policies bind as they are. |
| EP-AI-07 | OK | Already decided (Technical domain map, 14 December 2026). |
| EP-AI-08 | OK | |
| EP-AI-09 | OK | |
| EP-AI-10 | OK | |
| EP-AI-11 | OK | |
| EP-AI-12 | OK | |
| EP-AI-13 | OK | The team promotes its own steps on its own evidence. |
| EP-AI-14 | OK | |
| EP-ARC-01 | OK | |
| EP-ARC-02 | OK | |
| EP-ARC-03 | Change | Say whose decision grants a use. After "only granted operations" add: "(granted by a recorded decision of the team that owns the part)". |
| EP-ARC-04 | Change | Replace "a recorded decision" with "a recorded decision of the product's team". |
| EP-ARC-05 | Change | Replace "Ask for an exception only for a path a person is waiting on" with "Record an exception, as the team's own decision, only for a path a person is waiting on". "Ask" suggests someone outside the team grants it. |
| EP-ARC-06 | OK | |
| EP-ARC-07 | OK | |
| EP-ARC-08 | OK | The service is the product's own. Using a component from the register stays a choice. |
| EP-ARC-09 | OK | |
| EP-ARC-10 | OK | The security policy on card data binds as it is. |
| EP-ARC-11 | OK | |
| EP-ARC-12 | OK | |
| EP-ARC-13 | OK | |
| EP-ARC-14 | OK | |
| EP-ARC-15 | Change | Replace "apply the pattern from the first table" with "keep customers apart as the principle states from the first table, using the reference pattern or the team's own design". |
| EP-ARC-16 | OK | |
| EP-ARC-17 | OK | |
| EP-OPS-01 | OK | |
| EP-OPS-02 | Change | Replace "Add a new itemised field by proposing an amendment, not by inventing a body" with "Add a new itemised field as a named field in the shared shape, never as a body of the product's own, and offer it to the Technical Team for the reference contract; the team does not wait for the amendment before shipping". |
| EP-OPS-03 | OK | |
| EP-OPS-04 | Change | Replace "Use the shared handler" with "Use the shared handler, or one of the team's own that passes the same check". Until a standard is approved, the Technical Team's component is an offer, not an obligation. |
| EP-OPS-05 | OK | |
| EP-OPS-06 | OK | It binds once "the standard" is approved. Until then it is guidance. |
| EP-OPS-07 | OK | The team's own review blocks the change, not an outside one. |
| EP-OPS-08 | OK | Same as EP-OPS-07. |
| EP-OPS-09 | OK | |
| EP-OPS-10 | OK | It fits SRE's incident handling with Business Support's security operations. |
| EP-OPS-11 | OK | The team runs its own production operations. It rehearses in its own non-production environments (SRE), not only in Technical sandboxes. |
| EP-OPS-12 | OK | |
| EP-OPS-13 | Change | Replace "keep overrides central and annotated" with "keep overrides in one central place in the product's own build, each annotated". |
| EP-OPS-14 | Change | Replace "keep exceptions in the shared file" with "keep exceptions in the product's own exceptions file, in the shared format". The severity limits, expiry periods and who accepts the risk bind only once Business Support's security policy sets them. |
| EP-OPS-15 | OK | |
| EP-DOM-01 | OK | |
| EP-DOM-02 | OK | |
| EP-DOM-03 | OK | |
| EP-DOM-04 | OK | |
| EP-DOM-05 | OK | |
| EP-DOM-06 | OK | |
| EP-DOM-07 | OK | Licence terms are a legal obligation, so they bind. |
| EP-DOM-08 | OK | |
| EP-DOM-09 | OK | |
| EP-DOM-10 | OK | |
| EP-DOM-11 | OK | |
| EP-DOM-12 | OK | |
| EP-DOM-13 | OK | |
| EP-DOM-14 | OK | |
| EP-DOM-15 | OK | |
| EP-DOM-16 | OK | |
| EP-SEC-01 | OK | Customer accounts stay with the Product Team. |
| EP-SEC-02 | OK | |
| EP-SEC-03 | OK | |
| EP-SEC-04 | OK | |
| EP-SEC-05 | OK | |
| EP-SEC-06 | OK | |
| EP-SEC-07 | OK | |
| EP-SEC-08 | OK | |
| EP-SEC-09 | OK | |
| EP-SEC-10 | OK | |
| EP-SEC-11 | OK | |
| EP-SEC-12 | OK | |
| EP-SEC-13 | OK | |
| EP-SEC-14 | OK | Reporting through Business Support's incident process binds as it is. |
| EP-SEC-15 | OK | An exception to a security policy goes through Business Support, and that binds as it is. |
| EP-UX-01 | OK | It binds once Standards approves the level. Accessibility law may bind sooner. |
| EP-UX-02 | OK | |
| EP-UX-03 | Object | "A colour a product needs is added to the shared source first" is a gate. Each product keeps its own design system and uses the Technical Team's methods where they help (Product Team domain map, Product design & UX). Proposed wording: "Take colours from the product's design-system tokens, with each foreground and background pair checked for contrast. Offer useful new pairs back to the Technical Team's shared source." I would accept the line if the shared tokens become an approved standard. |
| EP-UX-04 | OK | The team blocks its own release. |
| EP-UX-05 | OK | The coordination is with the key's consumers, not an approval. |
| EP-UX-06 | OK | |
| EP-UX-07 | OK | |
| EP-UX-08 | OK | |
| EP-UX-09 | OK | |
| EP-UX-10 | OK | |
| EP-UX-11 | OK | |
| EP-UX-12 | Change | Replace "Use the shared checks rather than writing their own" with "Use the shared checks, or the team's own checks if they pass the same tests". What binds is Business Support's security policy, not the component. |
| EP-UX-13 | Change | In the Principle, read "the same design system" as the product's own. In the Product Teams line, add: "Build every setting on the product's one design system, with a documented addition for the new setting." This keeps "one design system" per product, not one for all of Durion. |

## General points

1. **Require the outcome, not the Technical Team's tool or pattern.** Where a line says "use the shared X", let a team meet the same check another way. The Technical Team provides tools and patterns; it does not require them.
2. **Say whose decision.** "Recorded decision" and "exception" should name the product's team as the one deciding, unless a security policy or an approved standard says otherwise.
3. **Mark what binds now.** Mark each reference to a Business Support policy or to the law as binding now. Everything else is guidance until Standards approves it.
4. **Design system ownership** (EP-UX-03, EP-UX-13) is a possible cross-team conflict with `tech-architecture-standards`. It needs agreement from that agent. It would change no journey's stages and no capability's owner, so park it in the Technical domain map's open questions.
5. **Use each team's own environments.** Rehearsing and testing happen in the product's own non-production environments, which sit in SRE. Technical sandboxes are for demonstration only.
