---
id: pt:catalog/capability/usability-testing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/usability-testing]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/capability/customer-discovery-research
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 24)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014)
---

# Usability testing

Trying designs and prototypes with users to find usability problems before and after release (graph description).

This is a candidate capability (`props.status: candidate`, `basis: proposal`). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product design & UX**, in the Product Team's **Product Development** domain (`pt:subdomain/product-design-ux`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to **Customer feedback & discovery** (Customer Experience domain): "source of customer needs and signals". No context-map row connects Customer feedback & discovery and Product design & UX, and no external-party row connects the product's users to Product design & UX (Open questions, 2 and 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product designer (`pt:role/product-designer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Prototypes and test builds for usability sessions".

## How it is done

Candidate, from the graph: **mode** AI-assisted; **provider** in-house. Reason given: "Sessions with real users need a person to observe and build trust; AI helps plan, transcribe and summarise findings."

## Starts when

- A design or prototype is to be checked for usability (`pt:journey/feature-delivery`, stage 4, "Usability check of the design"). It is required before build for any change to a user workflow, and otherwise at the team's choice (decided 7 December 2026, Product Development 14).
- The interface is reviewed in `pt:journey/design-system-upkeep`, stage 3.
- After release, a feature in production is to be tried with users (graph description, "before and after release").

## Ends when

The Product designer has recorded the usability findings against the design, prototype or feature tried. *Proposed:* this entry calls them "usability findings". They go to User experience design as design input (same subdomain).

## Exceptions

Settled by the graph's candidate mode:

- **A person observes the sessions.** AI helps plan, transcribe and summarise; it does not run sessions with users on its own, and a summary is not a finding until the Product designer records it.
- **Tested before build when a user workflow changes.** Any design that changes a user workflow is usability-tested before it is built; otherwise testing is the team's choice (Product Development 14).
- **Session material stays in the research repository.** Usability session material, which is personal data, is kept in the Product Team's own product research repository, held by Product design & UX, with restricted access, the participant's consent and only aggregates leaving it, under Research privacy safeguards (`pt:capability/research-privacy-safeguards`), which names the store once; retention is set under Records management & retention's schedule (Data Management & Security's rule). It never goes into a sandbox, a shared or central store or a Technical Team store, and anything else needs an exception in Security policy & risk (Product Development 15; conflict 24, decided 9 December 2026). The product research repository is not the restricted research store: that store holds practitioner-research personal data in Knowledge acquisition & practitioner research. They are two restricted stores, each with one named holder under the retention schedule (open register 2, bss2-014, decided 10 December 2026).
- **Disposal and new uses.** Session material, including customer discovery material kept in the product research repository, is disposed of here by one operation, `dispose-research-material`, at the end of its period in Records management & retention's schedule entry "Research records", after a legal-hold check before each disposal, with a disposal record holding no content (fifth open register, pt5-061, X17; pt5-064). A use beyond the safeguards needs the participant's fresh, separate consent, recorded here (`record-new-use-consent`, *Proposed* name), and the team's consensus, recorded by the Consensus facilitator (P-42; pt5-058).

Not settled; each is an open question:

- Who may take part (customers' users only, or others) and how they are recruited.
- What the safeguards for sessions are in detail. How long material is kept is set in Records management & retention's schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`; P-12, P-52, C-03) and cited in contract guarantee 6 (fifth open register, pt5-064). All draft, needing evidence. No law is stated here.
- What happens when too few users take part or a participant withdraws.

## Rules it depends on

- [The team designs its own product, using the Technical Team's design methods where they help](../policies/team-designs-its-own-product.md) (Product Team, draft).
- Business Support's privacy policies bind the team (context map, design rules); none applying to usability sessions is stated.

## Personal data

What participants say and are observed doing in a session is personal data. It is named here by kind only and is held in Product design & UX. *Proposed:* usability findings name problems by kind and identify no participant; this has not been reviewed by Data Management & Security.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/feature-delivery` | 4, Usability check of the design |
| `pt:journey/design-system-upkeep` | 3, Accessibility review of the interface |

The specification and contract are written for `pt:journey/feature-delivery`.

## Specification

[`../specifications/usability-testing.feature`](../specifications/usability-testing.feature)

## Contract

[`../contracts/usability-testing.md`](../contracts/usability-testing.md) (draft)

## Open questions

1. **When testing is required before build.** Settled on 7 December 2026 (Product Development 14): for any change to a user workflow; otherwise at the team's choice.
2. **Customer needs and signals.** The graph has Customer feedback & discovery as a source; no context-map row carries anything between it and Product design & UX, in either direction. Whether usability findings that reveal a customer need go to Customer feedback & discovery is not stated.
3. **Users as an external party.** No external-party row connects the product's users or customers to Product design & UX; every external interface goes through an anti-corruption layer (context map, section 3).
4. **Privacy safeguards and recording.** Where material is kept is settled (Product Development 15: the product research repository, restricted access, consent, its own retention). How long material is kept is now cited from the schedule entry "Research records" (pt5-064; contract guarantee 6), and disposal is `dispose-research-material` (pt5-061). What may be recorded in a session is not. Needs agreement from `bss-data-management-security`; the law depends on the states (and provinces) of the participants, which are not listed.
5. **Participants.** Who may take part and how they are recruited; whether `pt.not-permitted.discovery-research-outside-safeguards` (customer discovery research; it replaces the retired `pt.undecided.research-with-non-customers`, fifth open register, pt5-057) applies here too.
