---
id: pt:catalog/capability/research-privacy-safeguards
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/research-privacy-safeguards]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements
  - guidelines/product-ontology/04-practitioner-research.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-010)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
---

# Research privacy safeguards

The team can apply the privacy requirements to its practitioner research before a method is chosen, covering practitioners' consent, what is collected from them and how it is kept (graph description, meaning unchanged).

## Where it sits

Knowledge acquisition & practitioner research subdomain, Product Ontology domain, Product Team ("RAG sources and AI-assisted interviews and observation of practitioners, with the privacy safeguards", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The requirements themselves sit in Business Support's Privacy & data protection; the retention schedule and legal holds sit in Business Support's Records management & retention; the methods and the safeguards practitioner interviews and observation must follow are set in the Technical Team's Practitioner research methods (`tech:capability/practitioner-research-safeguards`).

## Roles

- Accountable: Practitioner researcher (`pt:role/practitioner-researcher`).
- Contributing: none recorded in the graph for this capability.
- In `bss:journey/privacy-requirements-lifecycle`, stage 5, the Product engineer (Product Team) and the Practitioner research methodologist (Technical Team) are also named. In `pt:journey/practitioner-research-round`, the Privacy officer (Business Support Team) at stage 3 and the Records manager (Business Support Team) at stage 7.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Retention and redaction can be coded, but consent and what to collect need an accountable person; may be required by law (jurisdiction to check)."

## Starts when

- In `bss:journey/privacy-requirements-lifecycle`, stage 5 ("Building of requirements into product practice"): privacy requirements have been published or changed and are to be built into the team's practitioner research.
- In `pt:journey/practitioner-research-round`: first, before the research method is chosen and before practitioners are recruited (Product Ontology 5; the journey still has it at stage 3, after the method choice); at stage 7, when research records are to be kept or disposed of.
- In `tech:journey/new-product-ontology-start`, at stage 5 (Product Ontology 5).
- When an existing knowledge inventory passes on material holding personal data, listed by kind (Product Ontology 4).

## Ends when

The team's practitioner research applies the published privacy requirements, as they are, to what is collected from practitioners and how it is kept; and research records are kept or disposed of under the rules set in Records management & retention (journey outcome of `pt:journey/practitioner-research-round`: "the research records are kept or disposed of under the retention rules").

## Exceptions

Settled by a recorded decision or catalog rule:

- A requirement that is a draft, not yet approved, is not applied as a requirement ([privacy requirements cross-domain contract](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md), Permitted interactions).
- Research records under a legal hold are not disposed of; the team, as holder, carries the hold out ([retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), point 2).
- Asking Privacy & data protection for an explanation or help is not asking for approval: nothing approves or refuses the team's research through that link (same cross-domain contract).

Decided 7 December 2026 (steward survey, Product Ontology 5): the safeguards, including recording each practitioner's consent, come before the research method is chosen; no practitioner is recorded before consent is recorded.

Decided 7 December 2026 (steward survey, Knowledge Engineering 1, Technical Team): the Technical Team's practitioner research safeguards are offered for adoption; they bind the team only where Standards approves them or where they carry Business Support's privacy policy.

Decided 7 December 2026 (steward survey, Data Management & Security 18, Business Support Team): the team records consent and keeps the personal data from its research in its own restricted store under the retention schedule; its sensitivity follows Business Support's data classification; a privacy referral to Privacy & data protection runs alongside the research and does not stop it.

Decided 10 December 2026 (open register 2, bss2-014): there are two restricted stores, each with one named holder under the retention schedule, and this entry names both once. The **restricted research store**, for practitioner-research personal data, is held in Knowledge acquisition & practitioner research (open register bss-061). The **product research repository**, for usability and research session material, is held by Product design & UX (Conflict 24). They are not the same store. Who holds each is a role question, parked.

Decided 10 December 2026 (open register 2, tech2-049): a practitioner may withdraw at any time; the withdrawal is recorded here and nothing more is recorded from that practitioner. In a pilot of a Technical Team research method the team hosts, the team recruits in Practitioner interviews and observation after the safeguards and consent are recorded here (Practitioner research methods recruits nobody), and the Technical Team's Research method piloting records a pilot with too few practitioners, or one weakened by a withdrawal, as "pilot incomplete".

Not settled (open questions):

- In what form a practitioner's consent is obtained, and under which law (gap in `pt:journey/practitioner-research-round`, stage 3). *Decided* 10 December 2026 for the form (third open register, P-60, draft): written or electronic, with a separate yes for recording and for an AI agent taking part. The separate yes for recording and what the consent must say rest on `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4; the form and the separate yes for an AI agent still need evidence. Under which law stays open.
- Which US state privacy law applies, which depends on where practitioners are (same gap); whether Canadian law applies.
- How long research records are kept: *decided as draft* (third open register, P-12, P-52, K-20; fourth open register, pt4-065 and The Board's C-03, 11 December 2026; needs evidence): session recordings and masked notes follow P-52, other raw material P-12, and a consent record is kept as long as the material plus 12 months (contract guarantee 4). A record kind neither covers stays open.
- Use of research material beyond the safeguards: *decided as draft* (fourth open register, P-42, 11 December 2026): only with the participant's fresh, separate consent and the team's consensus, recorded by the Consensus facilitator (contract guarantee 15). The practitioner's fresh consent is recorded here, by record-new-use-consent, with a reference to the consensus record (fifth open register, pt5-058, Proposal).
- What happens to records already made when a practitioner withdraws (Business Support's privacy policy; policy content), and a practitioner who asks about the data held about them (`pt:journey/research-participant-data-request` uses this capability; not examined here).

## Rules it depends on

- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the requirements are accepted as they are, with an explanation and help.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the period is set in Records management & retention; the team, as holder, carries it out.
- Product ontology guidelines, guide 4, Safeguards (*Proposed*, not ratified): informed consent and authorization before recording; minimal sensitive data; restricted access to recordings and transcripts; defined retention and deletion; personal details kept out of the catalog and the graph. Drawn from the operating model ("Proposed safeguards"). No catalog entry states them; whether and where one should is an open question (the Technical Team's Practitioner research safeguards sets the safeguards, which are offered for adoption; Knowledge Engineering 1).

## Used by

- `bss:journey/privacy-requirements-lifecycle`, stage 5, "Building of requirements into product practice" (with Secure coding, Product Team, and Practitioner research safeguards, Technical Team).
- Also, per the journey maps: `pt:journey/practitioner-research-round` (stages 3 and 7), `pt:journey/ontology-records-request` (stage 2), `pt:journey/research-participant-data-request` (stages 2 and 4), and the Technical Team's `tech:journey/agent-interview-method-adaptation` (stage 5), `tech:journey/practitioner-research-method-release` (stage 6) and `tech:journey/practitioner-safeguard-update` (stage 4). Written for the first; the others were not examined.

## Specification

[`../specifications/research-privacy-safeguards.feature`](../specifications/research-privacy-safeguards.feature)

## Contract

[`../contracts/research-privacy-safeguards.md`](../contracts/research-privacy-safeguards.md) (draft)

## Open questions

1. *Where* consent is recorded is decided (here, before the method choice; Product Ontology 5). *In what form* it is obtained was decided as draft by P-60 (third open register, 10 December 2026; contract guarantee 14). Still open: the law behind it; guide 4 is not ratified, and no law on it is in the RAG.
2. Which jurisdictions' privacy law applies to practitioner research: the US states where practitioners are, and whether Canada applies, are not recorded. No source on US federal or state, or Canadian, law for research interviews or recordings is in the RAG.
3. *Decided as draft (fourth open register, pt4-065; The Board, C-03, 11 December 2026):* the restricted research store applies P-52 to session recordings and masked notes, P-12 to other raw material, and keeps a consent record as long as the material plus 12 months (P-52 follows P-12); cited, not set here (contract guarantee 4). Still open: a record kind neither covers (`pt.undecided.research-records-retention-period`, narrowed), and the evidence behind the periods.
4. Which of the Technical Team's practitioner research safeguards (`tech:capability/practitioner-research-safeguards`) carry Business Support's privacy policy is not listed.
5. *Settled (fifth open register, pt5-065 and pt5-064, 11 December 2026):* a two-way row between Records management & retention and Knowledge acquisition & practitioner research carries the retention schedule and legal holds for research records, and the report that they were kept or disposed of comes back; the periods are stated in Business Support's retention schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`), cited by id in contract guarantee 4. Still open: the row's cross-domain contract and events.
6. The privacy requirements row lands in Knowledge acquisition & practitioner research only, while `bss:journey/privacy-requirements-lifecycle`, stage 5, also names the Product engineer (Business Support cross-domain contract, open question 1).
7. *Decided (third open register, P-57, pt3-062, 10 December 2026; `status: draft`, recorded as needing evidence):* customer discovery research follows these practitioner research safeguards, plus five of its own (voluntary and never affecting service; discovery use only; purpose, recording, viewers and retention explained first; non-customers approached only where agreed; findings name needs, never a person). Those five sit in Customer feedback & discovery (`pt:catalog/contract/customer-discovery-research`), not here; `pt.undecided.customer-research-privacy-safeguards` is no longer cited by this entry. Usability session material is settled: it sits in the product research repository held by Product design & UX, not in this capability's restricted research store (open register 2, bss2-014); its retention is policy content.
8. *Decided 9 and 10 December 2026 (open register bss-061, pt-010; open register 2, bss2-014):* two stores. The team's restricted research store for practitioner-research personal data sits in Knowledge acquisition & practitioner research; the product research repository for usability and research session material is held by Product design & UX; each has one named holder under the retention schedule (who holds each is a role question, parked). The repository is not a catalog entry of its own: it is described once, here (open register pt-010), and in the glossary term "product research repository".
