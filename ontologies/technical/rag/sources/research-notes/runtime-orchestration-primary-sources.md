---
id: tech:rag/research-note-runtime-orchestration-primary-sources
kind: research-note
status: draft
owner: TBD
reviewed: 2026-12-13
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
