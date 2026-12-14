---
agent: mgmt-strategy-governance
date: 2026-12-14
subject: runtime-policies DRAFT.md, policy 2, choice B2
---

# Strategy & Governance check: choice B2

## Answer

It is both. Sending curated catalog content to a hosted AI provider is a privacy question and an intellectual-property (IP) question. The catalog is proprietary by default (`guidelines/product-ontology/03-knowledge-authority.md`, line 77), and Product portfolio management owns Durion's IP (Management domain map, line 97). A provider's terms can affect that IP: a right to train on it, to keep it, or to own what is generated from it. Rule 4 covers training (4c) and retention (4d) as data conditions, but not who owns the content and the output, or confidentiality.

## Agreement

**Agree that the answer is "both". Object to B2(a) as worded.** As worded, Product portfolio management would agree "whether a product's catalog may leave Durion" for each product. That makes it a routine approval gate on Product Teams, which the context-map design rules forbid (`CLAUDE.md`, Context-map design rules). Product portfolio management should agree the IP terms **once**, as conditions of a data-handling entry. Security policy & risk then applies them through rule 5, with no further step for Management. Management would be asked again only (i) when a provider's terms fall short of those conditions, or (ii) for a catalog whose IP ownership is not decided. **What would change my mind:** evidence that a standing set of conditions cannot protect the IP, for example provider terms that differ for each product.

## Cross-team conflicts

1. **Positivity.** Who owns the Positivity IP is not decided (Management domain map, lines 202 and 271). Neither B2 option says what happens to a catalog whose owner is unknown. This would change a specification's outcome, an entry's approval, so it goes to the steward.
2. **Licensing.** Licensing Durion's IP to others is "out of scope for now" (Management domain map, line 168). A provider's terms that grant it rights over the content are close to a licence. Changes: none. Park it in the Management domain map's open questions.
3. **No context-map row** links Data Management & Security to Product portfolio management for provider entries. The IP row covers assignments only (Management context map, line 370). Changes: none until B2 is decided. Park it in the Business Support domain map's open questions.

## Proposals

- *Proposal.* Add rule 4(g): the provider claims no ownership of, or licence over, Durion content or output beyond what it needs to provide the service, and keeps it confidential. Product portfolio management agrees this condition once. Builds on guide 3, line 77, and domain map line 97. Needs agreement from `bss-legal` (it reads the terms) and `bss-data-management-security`.
- *Proposal.* Change B2(a) to: "Product portfolio management sets the IP conditions once, and is asked again only on a shortfall or where IP ownership is not decided."
