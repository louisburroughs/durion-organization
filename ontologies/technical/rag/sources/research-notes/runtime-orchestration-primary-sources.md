---
id: tech:rag/research-note-runtime-orchestration-primary-sources
kind: research-note
status: draft
owner: TBD
reviewed: 2026-12-14
journeys: []
---

> **Evidence, not policy.** A research note by the research librarian for step 1 of the [validation of the runtime orchestration proposal](../../../domain-models/reviews/runtime-orchestration-guidelines-validation.md) (13 December 2026). It is Durion's own summary: no source text is stored, and every source is linked. Pages were read through a summarising fetch, so they were not seen in full; where a page was cut off, the note says so. Nothing here comes from a search summary alone. It decides nothing. ADR-0068 in `durion`, Positivity's ontology repository, is weighed as evidence of one use only, never as a design to copy.

# Primary-source check of the runtime orchestration proposal (v2)

Scope: the proposal's sections 3 and 13, ADR-0068, and the sources listed below.

## Findings

Key: **C** confirmed, **NF** not found, **X** contradicted.

### W3C SHACL

1. **C.** SHACL is a W3C Recommendation of 20 July 2017. [S1]
2. **C.** A validation report is a graph with one `sh:ValidationReport`. `sh:conforms` is true only if validation produced no results. [S1]
3. **C, read from context.** Severity (Info, Warning, Violation) does not change validation. Any result, even a warning, makes `conforms` false. The spec states the rule; the warning case is the librarian's reading of it. This matters for the proposal's "reject on violation" outcomes (section 3.4). [S1]
4. **C.** Entailment is optional. A processor may validate graphs that include entailments, precomputed or on the fly. If a shapes graph asks for an entailment regime the processor does not support, the processor must signal failure. This supports the proposal's advice to separate asserted and inferred graphs. [S1]
5. **C.** SHACL-SPARQL is part of the Recommendation (its Part 2). A processor that supports only SHACL Core ignores `sh:sparql`. [S1]
6. **NF.** The normative `sh:closed` section could not be read: the page was cut off at 100,000 of 225,306 characters, and only the introductory example was seen. The proposal's use of `sh:closed` is consistent with that example but not confirmed.
7. **NF.** The spec text read does not say that a validator timeout is different from a non-conforming report. That is the proposal's own design rule, not a W3C claim.

### SPARQL 1.1

8. **C.** SPARQL 1.1 Query is a W3C Recommendation of 21 March 2013. It has SELECT and CONSTRUCT. The `*` path means zero or more steps and does not loop on cycles. [S2]
9. **NF.** The definition of ASK was cut off; it was seen only in the table of contents.
10. **C.** Basic graph patterns use simple entailment. Other entailment regimes are defined in a separate document, SPARQL 1.1 Entailment Regimes. SPARQL Update and `SERVICE` federation are also separate specifications. This matches the proposal's "declare the entailment regime" and "Update is a separate pathway". [S2]
11. **NF.** The claim that a false ASK means "no solution under that regime" was not checked against the Entailment Regimes document, which was not fetched.

### SWRL

12. **C.** SWRL is a W3C Member Submission of 21 May 2004. W3C does not endorse it, and it is not the output of a chartered working group. The proposal is right that it is not a Recommendation. [S3]
13. **C.** Adding rules to OWL DL makes it undecidable. [S3]
14. **X, partly.** The submission does not use the term "DL-safe". It describes only a safety condition: every variable in a rule's consequent must also appear in its antecedent. The proposal says that binding the body's variables "is necessary but not by itself proof of DL-safety" (section 3.6). The source does not contradict that, but it does not define DL-safety either, so that definition needs another source, for example an OWL 2 or Protégé SWRL page on an allowed host. [S3]
15. **C.** Built-ins are modular, so each implementation chooses which to support. The list built-ins cannot be used in OWL DL or OWL Lite. This supports the proposal's "verify supported built-ins". [S3]

### Pydantic strict mode

16. **C.** Strict mode rejects conversions that lax mode allows: `'123'` fails for an `int` in strict mode. [S4]
17. **C.** Strict mode is looser for JSON input than for Python input: a date given as a string passes from JSON but fails from a Python object. This supports the proposal's "test both entry points". [S4]
18. **C.** Strict mode can be set per call, per field, or per model with `ConfigDict(strict=True)`. [S4]
19. **NF.** The page read does not mention `extra='forbid'`. The proposal's code example uses it together with strict mode, which is valid but not shown in this source.
20. **Caveat.** The proposal links to `pydantic.dev/docs/...`, a host not on the allow-list. The same document was read in the Pydantic GitHub repository (`docs/concepts/strict_mode.md`, main branch), which is not tied to a release.

### pySHACL

21. **C.** `validate()` has an `inference` option: `none`, `rdfs`, `owlrl` or `both`. The default is `none`. [S5]
22. **C.** `validate()` returns `(conforms, results_graph, results_text)`. [S5]
23. **C.** Its command line exits with 0 (conforms), 1 (does not conform), 2 (runtime error) or 3 (a SHACL feature it has not implemented). So exit 2 or 3 differs from exit 1, which supports section 3.4's "tell a non-conforming result from a validator failure". [S5]
24. **C.** The licence is Apache-2.0. Advanced features, SHACL-JS and meta-SHACL validation are listed. [S5]
25. **NF.** The page does not mention SHACL-SPARQL support. It points to a `FEATURES.md` that was not fetched. Section 3.4 depends on SHACL-SPARQL support, so check that file.
26. **Not settled.** The latest version is shown as 0.27.0, but the Releases section was empty. Check PyPI, which is not on the allow-list.

### RDFLib

27. **C.** RDFLib is pure Python. It includes SPARQL 1.1 query and update, in-memory stores and a Berkeley DB store. The licence is BSD-3-Clause. [S6]
28. **C.** SHACL and OWL-RL support are separate packages (pySHACL and OWL-RL), not part of core RDFLib. [S6]
29. **Not settled.** The page is inconsistent about the current release (7.6.0 against "7.1.3 stable"); 8.0.0 is in development and needs Python 3.11 or later.

### Apache Jena

30. **C, thinly.** Jena is a free, open-source Java framework for the Semantic Web and Linked Data. Its repository has `jena-arq`, `jena-fuseki2`, `jena-tdb2` and `jena-shacl` modules. The licence is Apache-2.0. [S7]
31. **NF.** The GitHub page does not state SPARQL 1.1 support, SHACL coverage (Core or SPARQL) or a release. The proposal's links to `jena.apache.org` are not on the allow-list.

### Jev: interface and the meaning of its scores

Sources: S8, a public gist of the practitioner kind; also S9 and S10.

32. **C.** The endpoint is `POST /v1/systemone` on `api.typesafe.ai`, with a Bearer key. The request has `model`, `state` and `questions`; the response has `model`, `answers` and `usage`. This matches the proposal and ADR-0068. [S8]
33. **C.** Ollama 0.35.0 (28 September 2026 on its release page; ADR-0068 says 29 September) serves the same path, "based on" Jev's API. It names the `nimble` and `tev1` models. [S9] The one-day difference from ADR-0068 is minor and may be a time-zone difference.
34. **C.** There are three question types: Noul (the probability of yes), Choice (up to 255 options, with a probability for each) and Score (2 to 10 levels). [S8]
35. **C.** A Score is the probability-weighted mean of the level numbers (counted from 0), so it can fall between two levels. [S8]
36. **C.** Confidence shows how concentrated the distribution is. It is not a measured chance of being right; error rates must be measured on your own data. This bears on ADR-0068's word "calibrated" and on the proposal's "calibrated policy" (section 3.7). [S8]
37. **C.** A Noul answer has no separate confidence field. One can be derived as |2p − 1|. [S8]
38. **X, partly.** ADR-0068 defines Noul confidence as max(p, 1 − p), while the vendor's derived form is |2p − 1|. These are two formulas for the same idea, so a threshold of 0.75 means different things under each. The ADR's formula is its own design choice, not the vendor's.
39. **C.** Limits documented on 9 October 2026: 64,000 tokens per request, 32,000 per question, 100,000 input tokens per second and 80 requests per second; beyond these the service answers HTTP 429. [S8]
40. **X, partly.** ADR-0068 says Ollama takes at most 64 questions per request. The Ollama release page states no limit (not found there). The figure may come from Ollama's blog or library pages, which were not fetched.
41. **C.** The model id is `jev-1.13.0`, with the moving aliases `jev-latest` and `jev-preview`. [S8]
42. **C.** The price is $0.042 per million input tokens, with output free. The document says to check it again before relying on it. [S8]
43. **C.** Questions are judged independently against the same state, and question ids are not passed to the model. In `jeff`, choice and score questions may influence each other unless `JEFF_ISOLATE=all` is set. [S8, S10]

### Jev: data handling, deployment and licence

44. **C.** Jev is hosted only. Its privacy policy says the services are hosted in the US, and the gist describes no way to host it yourself. [S8]
45. **C, but only from the gist's summary of the privacy policy, not the policy itself.** TypeSafe will not train on customer prompts. Zero data retention is for enterprise customers and must be contracted; no fixed retention period is stated. A data processing agreement is published (a UK addendum to the EU standard contractual clauses, with 72-hour incident notice). ADR-0068's statements on this match, but it cites the vendor's own pages, which could not be read.
46. **NF.** The licence terms for Jev and its SDKs. The gist does not state them. The SDKs are `typesafe-sdk` (Python 3.10 or later) and `@typesafe-ai/sdk` (Node 20 or later). The licence terms for `nimble` and `tev1` are not on the Ollama release page either.
47. **NF.** The vendor's own accuracy figures (75.7, 73.3 and 63.5 percent in ADR-0068). They are on Ollama library or Bespoke Labs pages that were not fetched.
48. **C.** `jeff` is MIT-licensed, hosted by its user and built on GLiFormer (about 400 million parameters). It uses the same request format, but behaves differently: its probabilities are temperature-scaled, and its README reports lower accuracy than Jev (for example 75.5 against 90.5 percent on AG News). A GPU is recommended in production. [S10]

### ADR-0068 as evidence of one use (what it found, not what it chose)

49. It reports, as vendor figures not verified in that repository, a median latency of 275 to 310 ms. It reports that no local candidate met an 800 ms budget on a host without a GPU. On hosted `jev-latest` over 1,044 turns, it reports p50 of 163 to 169 ms and p95 of 206 to 231 ms (changelog of 2 October 2026). It says the French (Canada) and Spanish test sets were unreviewed translations. The run record it links was not read. [ADR-0068]
50. It reports that Ollama's `tev1` rejected a request of 13 questions (a 2,050-token context), and that the 44-question set does not fit `tev1`. This is evidence of a practical limit well below the vendor's 64,000-token figure. [ADR-0068]

## Second pass (14 December 2026)

After The Board added seven hosts to the allow-list, the research librarian read the vendor and project sites first-hand (through a summarising fetch, so no page was seen in full). Key as above; **P** is partly confirmed. Sources S11 to S23 below. The TypeSafe pages' terms bar copying, so they are linked here and never stored.

### TypeSafe and Jev

51. **P. Licence.** Jev has no licence page of its own. TypeSafe's Master Customer Agreement (MCA) grants a limited, non-exclusive, non-transferable right to use the services for the term; it bars resale, reverse engineering and training competing models on the output, and is under California law with arbitration. It does not name Jev or the SDKs. The Python SDK's repository is MIT; the JavaScript SDK's licence was not read. [S14, S18]
52. **P. Training and retention.** The privacy policy says user input is not used for training or fine-tuning; the MCA says not without prior consent. There is no fixed retention period: data is kept as long as reasonably necessary or as law requires. Zero data retention is for enterprise customers, requested through support (stated on the docs' legal page, not in the privacy policy). Services are hosted in the US; no other region is stated. [S12, S14, S16]
53. **C. Data processing agreement.** A DPA is part of the MCA: 72-hour incident notice; EU standard contractual clauses and the UK addendum for transfers; for US state law it names the California Consumer Privacy Act only, with TypeSafe as service provider and no selling or sharing. New sub-processors are on general authorization with 15 days to object; the list is on a host not on the allow-list (`trust.typesafe.ai`). The DPA states no region and does not address training. [S15]
54. **C. API.** `POST /v1/systemone` with a Bearer key; request `model`, `state`, named `questions` and optional `assets`; response `model`, `answers`, `usage` (billed on input tokens). Answer types: yes-or-no probability, choice (1 to 255 options), score (1 to 10 levels) and box. Documented limits: a 32 MiB body, 64 nesting levels, and "rate limited" and "overloaded" errors with no numbers; no cap on questions or tokens per request; long context up to 262,000 tokens by header. [S17, S16]
55. **C. What the scores mean.** Answers are the model's probabilities, and confidence is how concentrated they are. The docs do not claim calibration and advise testing thresholds on your own data. This supports guide 5's rule that a steward approves every decision threshold. [S16]
56. **P. Accuracy.** The vendor gives no accuracy figure with a benchmark; its home page makes speed and cost claims with no data shown. Ollama's library page gives Jev 1.13 a mean accuracy of 76.0% on Bespoke Labs' 13 public datasets (3,880 decisions). A newer model, `jev-1.14.0` (14 October 2026), is now `jev-latest`. [S11, S16, S19]

### Ollama

57. **C. The 64-question limit.** The `nimble` and `tev1` library pages each say 1 to 64 named questions per request and a 64 KiB request body. This settles finding 40: the limit is on the library pages, not the release page. [S19]
58. **P. Licences.** Ollama is MIT; `nimble` is Apache 2.0; `tev1` states no licence for its weights (only its dataset builders and training scripts are MIT), and the weights' own page was not read. [S19]
59. **C. Accuracy figures, corrected.** The 75.7, 73.3 and 63.5 percent figures in ADR-0068 are on Ollama's pages, but they belong to Bespoke Labs' benchmark for `nimble` 9B and `tev1` 4B and 0.8B, not to Jev. This corrects finding 47. [S19]

### Semantic tooling

60. **P. Apache Jena.** ARQ is described as a SPARQL 1.1 compliant engine; `jena-shacl` implements SHACL Core and SHACL-SPARQL constraints. Current release 6.3.0 (no date given). Apache-2.0. [S20]
61. **C. pySHACL.** All SHACL Core components and the SHACL-SPARQL constraints and validators are marked complete; missing are `sh:order`, `sh:group`, `sh:defaultValue`, the SHACL-AF annotation properties and `sh:entailment`, with two known failing test cases. Inference modes `none`, `rdfs`, `owlrl` and `both`, default `none`. This settles finding 26's coverage question; the version is still shown only as 0.27.0. [S21]
62. **C. RDFLib.** The current release is 7.6.0 (13 February 2026); 8.0.0 is in development; SPARQL query and update are supported. Nothing was found on thread safety or read-only stores (the API reference was not read). [S22]
63. **C. Pydantic.** The official strict-mode page matches the GitHub copy (finding 20) on lax and strict modes and where strict is set; documentation is for version 2.14; `docs.pydantic.dev` redirects to `pydantic.dev/docs/validation/latest/`. [S23]

### What changes in the earlier findings

- Finding 39's per-request token and per-second limits (from the gist) are **not confirmed** by the vendor's current docs.
- Finding 40 is settled (57) and finding 47 corrected (59).
- Finding 45: zero data retention is on the docs' legal page, not in the privacy policy, and the DPA does not address training (52, 53).
- Findings 26 and 29 are settled (61, 62).

## Sources

- S1 W3C, Shapes Constraint Language (SHACL), Recommendation, 20 July 2017: https://www.w3.org/TR/shacl/
- S2 W3C, SPARQL 1.1 Query Language, Recommendation, 21 March 2013: https://www.w3.org/TR/sparql11-query/
- S3 W3C, SWRL, Member Submission, 21 May 2004: https://www.w3.org/Submission/SWRL/
- S4 Pydantic documentation, strict mode (GitHub copy): https://github.com/pydantic/pydantic/blob/main/docs/concepts/strict_mode.md
- S5 pySHACL README: https://github.com/RDFLib/pySHACL
- S6 RDFLib README: https://github.com/RDFLib/rdflib
- S7 Apache Jena repository: https://github.com/apache/jena
- S8 TypeSafe Jev project reference, a public gist of the practitioner kind (160,000 of about 162,000 characters read, the middle parts only in summary): https://gist.github.com/pjburnhill/adf8d28efcad9df037bfdece178ef965
- S9 Ollama v0.35.0 release: https://github.com/ollama/ollama/releases/tag/v0.35.0
- S10 jeff README: https://github.com/logan-markewich/jeff
- Local: `durion` repository, `docs/adr/0068-mcp-pre-llm-question-tagging-decision-model.adr.md` (evidence only)

- S11 TypeSafe home page: https://typesafe.ai
- S12 TypeSafe privacy policy: https://typesafe.ai/legal/privacy-policy
- S13 TypeSafe terms of use: https://typesafe.ai/legal/terms
- S14 TypeSafe Master Customer Agreement: https://typesafe.ai/legal/mca
- S15 TypeSafe data processing agreement: https://typesafe.ai/legal/data-processing
- S16 TypeSafe docs (introduction, legal, models, changelog, confidence): https://docs.typesafe.ai/introduction
- S17 TypeSafe API reference (system one, errors, SDKs): https://docs.typesafe.ai/api/system-one.md
- S18 TypeSafe Python SDK: https://github.com/typesafe-ai/typesafe-sdk-python
- S19 Ollama library pages and repository: https://ollama.com/library/nimble ; https://ollama.com/library/tev1 ; https://github.com/ollama/ollama
- S20 Apache Jena: https://jena.apache.org/documentation/shacl/ ; https://jena.apache.org/download/
- S21 pySHACL features: https://github.com/RDFLib/pySHACL/blob/master/FEATURES.md
- S22 RDFLib documentation and changelog: https://rdflib.readthedocs.io/en/stable/changelog/
- S23 Pydantic strict mode: https://pydantic.dev/docs/validation/latest/concepts/strict_mode/

Sources S11 to S23 were read on 14 December 2026.

## Open points

1. **Hosts that hold the primary text but are not on the allow-list:** `typesafe.ai`, `docs.typesafe.ai`, `jev101.org`, `befailproof.ai`, `ollama.com`, `pydantic.dev`, `jena.apache.org`, `rdflib.readthedocs.io` and `neo4j.com/labs` (`neo4j.com` itself is listed). Candidates to add: `typesafe.ai`, `docs.typesafe.ai`, `ollama.com`, `jena.apache.org`, `docs.pydantic.dev` or `pydantic.dev`, and `rdflib.readthedocs.io`. The vendor and Pydantic hosts are vendor documentation; the others are community or vendor blogs. The Board decides on additions. **Decided 14 December 2026:** all six were added (both Pydantic hosts); see the Technical domain map, Decisions from review.
2. Jev's privacy and data processing statements are known only through the gist's summary. Read the vendor's privacy policy and data processing agreement before any use with real customer data.
3. SHACL: the normative `sh:closed` text; pySHACL's SHACL-SPARQL coverage (`FEATURES.md`); Jena's SHACL coverage.
4. SPARQL 1.1 Entailment Regimes, for what a false ASK means. It is on `www.w3.org`, so it can be read if asked.
5. A source that defines "DL-safe" rules (the SWRL submission does not).
6. The licence of Jev, its SDKs and the `nimble` and `tev1` models; Ollama's 64-question cap; the vendor's accuracy figures.
7. The neosemantics (n10s) claims in section 3.2 were not checked, and neither was SWRLAPI's Drools support.
8. It was not checked whether the proposal's section 13 links marked exploratory (Neo4j and Thoughtworks blogs, the Jev_Ontology gist) say what section 4 uses them for.

## Candidates for the RAG

- S1 to S3 (W3C documents, under the W3C document licence): worth adding as text copies, once their licence terms are checked.
- S5 (Apache-2.0), S6 (BSD-3-Clause) and S10 (MIT): their READMEs only, if the team wants them.
- S8: licence unknown, so do not commit it.

### After the second pass (14 December 2026)

- Still not read: TypeSafe's sub-processor list (`trust.typesafe.ai`, not on the allow-list; a candidate host), the `tev1` weights' licence (Hugging Face), the JavaScript SDK's licence, TypeSafe's rate-limit figures and the evidence behind its speed and cost claims, and RDFLib's API reference on thread safety.
- **May a summary be kept?** Jena (Apache-2.0) and the pySHACL and RDFLib repositories (Apache-2.0, BSD-3-Clause) state licences that allow a summary in the RAG. TypeSafe's terms bar copying and scraping, so its pages are linked only. Ollama's and the Pydantic and RDFLib documentation sites state no page licence (Pydantic's project licence was not read).
