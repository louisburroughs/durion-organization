---
id: tech:standards-proposal/guide-8-and-versioning
status: proposed
owner: Technical Team (Architecture & Standards)
contributors: [Technical Team (Knowledge Engineering)]
sources:
  - guidelines/product-ontology/
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R2-4.4, R2-4.9, pt3-043.10, pt3-043.11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-065)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-33)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-027)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (tech5-022)
---

# Standards proposal: guide 8 stewards, registry statuses and versions

Three Technical Team proposals, submitted together because they change the same product-ontology guidance. Each can be approved or returned on its own.

## 1. Guide 8: a steward is named as a role

**What is proposed.** Guide 8 step 2 reads: "Name a steward for each domain as a role (`<prefix>:role/<slug>`); who holds it stays in the team's own records" (R2-4.4). Steps 20 and 21 and the front-matter table follow: **stewardship** is named by a role id; **verification** stays `human:<id>` (tech4-065).

**Until approved.** Guide 8 is not edited, and the reworded lines stay marked `Proposed` until Standards approves them with the CTO's agreement (tech4-065, condition from `mgmt-shared-operations`). Until then the guide and `ontology-bundle-setup` guarantee 1 differ.

## 2. Registry statuses

**What is proposed.** A shared semantic model version in the registry has one of four statuses: `current`, `superseded`, `faulty`, `withdrawn`. The last two stay findable, with a warning (pt3-043.10; R2-4.9).

## 3. Versions

**What is proposed.** Versions have three parts, major.minor.patch (pt3-043.11). A major step is any change of meaning. A minor version adds meaning that existing adopters can ignore (a new concept, relationship or optional property). A patch changes no meaning at all (wording, a typo, an example, a source, formatting) (The Board, P-33, option A, fourth open register).

**When approved.** `registered-model-versioning-not-defined` can be retired (tech5-022).

## Decision

Standards (Management Team, Shared Operations) decides, with the CTO agent's agreement. This file's status becomes `approved` only once Standards' decision is recorded in the Management domain map's "Decisions from review"; a part Standards returns is marked here.
