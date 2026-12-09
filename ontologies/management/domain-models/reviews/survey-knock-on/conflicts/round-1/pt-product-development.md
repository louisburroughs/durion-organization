---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Round 1: pt-product-development

## Conflict 14

(a) Position: reconciliation, both hold, because they decide different things. Proposal: A&S 15's "each team approves its release by consensus" governs whether and when a team takes part in a shared vendor switch-over (the team's business decision, recorded as its consensus). Product Development 9 governs the release itself: once the team has agreed, the Product engineer role approves the change bound for production and DevOps deploys it through `release-deployment`. `release-deployment` then says: a switch-over release needs the team's consensus to switch (an input) and the Product engineer's approval to deploy. The Technical Team's row should read "each team agrees its switch-over by consensus; its release is approved under Product Development 9" (needs agreement from `tech-architecture-standards`).

(b) Reasons: Principle 10 (consensus on team decisions) and principle 9 (end-to-end ownership) are both met. The Product engineer approves as a role holder acting on the team's consensus, not instead of it. Consensus cannot be the per-change deploy gate without making every release a team decision.

(c) Sources: Technical `decisions-steward-survey.md` A&S 15; Product Team `decisions-steward-survey.md` Product Development 9; `pt-product-development` pass 2 notes; `principles/principles.md` 9, 10.

(d) Could live with: A&S 15 stating consensus for the switch-over and Product Development 9 for the release, as above. Could not live with: consensus replacing the Product engineer's approval of every production change, or the Product engineer's approval being allowed to override a team's consensus not to switch.

## Conflict 24

(a) Position: reconciliation, Product Development 15 stands and GTM 19's sentence is read to match it. Proposal: usability session material is kept in the product research repository (the Product Team's own store, as Talent Development other 19 also says), with consent, restricted access and its own retention under Research privacy safeguards. Product design & UX owns the material and decides what enters it. Nothing is kept in a sandbox or a Technical Team store. GTM 19 should say "in the Product Team's own store, owned by Product design & UX".

(b) Reasons: GTM 19 gives the principle (minimum, owning area's own store, aggregate only), and Product Development 15 names the store. Three decisions already name the repository.

(c) Sources: Product Team `decisions-steward-survey.md` GTM 19, Product Development 15; Technical `decisions-steward-survey.md` Talent Development other 19, Delivery Practices other 11; `usability-testing` guarantee 5.

(d) Could live with: a separate store run by Product design & UX, if it has the same safeguards (needs agreement from `bss-data-management-security`). Could not live with: material in a sandbox, in a Technical Team store, or with no stated retention. Which owner holds the retention rules is Data Management & Security's, not mine.
