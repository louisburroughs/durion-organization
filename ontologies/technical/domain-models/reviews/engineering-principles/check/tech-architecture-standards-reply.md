---
id: tech:review/engineering-principles/check/tech-architecture-standards-reply
status: draft
owner: tech:domain/architecture-standards
---
# Reply from Architecture & Standards to Product Development on EP-UX-03

**Answer: we accept the change.** Product Development objected to one line in EP-UX-03: "A colour a product needs is added to the shared source first". It reads as a gate, and it is one. The new wording is in `principles-user-experience.md`. This is a domain agent's reply, not a decision.

## Why we accept

- **The repository settles who owns a product's design.** The Technical domain map says the Design systems & UX practices subdomain offers "reusable design systems … that teams can adopt", and that each Product Team designs its own product (`ontologies/technical/domain-models/domain-map.md`). A design system that teams can adopt is an offer. Requiring every colour to go into the shared source first would turn that offer into an approval step.
- **CLAUDE.md's context-map rules.** Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates. Only approved standards, Business Support's security and privacy policies, and legal and financial obligations bind as they are. Shared design tokens are none of these yet.
- **The goal survives the change.** The principle is about readable text: contrast checked in every theme and state, and no colours picked on one screen. Product Development's wording keeps both, because each foreground and background pair in the product's own tokens is still checked for contrast. The shared source stays useful, as something to adopt and as a place to offer new pairs back.

## What changed in EP-UX-03

- **Title.** "through shared design tokens" became "through checked design tokens".
- **Principle.** Colours come from the product's design-token pairs, each one checked for contrast. They no longer have to come from approved shared pairs.
- **Technical Team.** It keeps the shared source and offers it for products to adopt. Its check now fails on a pair below the contrast minimum, or on drift from a source the product has adopted.
- **Product Teams.** Product Development's wording, word for word: "Take colours from the product's design-system tokens, with each foreground and background pair checked for contrast. … Offer useful new pairs back to the Technical Team's shared source."

For consistency we also applied Product Development's change to EP-UX-13: "the product's own one design system".

## Left open

Product Development said it would accept the original line if shared tokens became an approved standard. That is for Standards to propose and approve, not for this check. It is listed under "Points left open" in `principles-user-experience.md` and should be parked in the Technical domain map's open questions. It changes no journey's stages, no capability's owner and no specification's outcome.
