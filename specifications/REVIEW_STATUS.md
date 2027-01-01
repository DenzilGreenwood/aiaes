# AIAES — Open design and validation questions

**Version:** 0.3 working draft · **Review status:** Not ratified

These are technical work items, not evidence of defects in any particular product. The criteria in this directory are reviewable proposals. Exact contracts, test vectors, schemas and independent conformance reports are not supplied here.

| Module(s) | Open question or release work | Evidence of resolution |
|---|---|---|
| SPEC-01, SPEC-09 | Registry of exact algorithm and domain bytes; type-separated key derivation and structured associated data; key trust, freshness and revocation | Versioned registry, deterministic cross-implementation vectors and negative signature/encryption tests |
| SPEC-02, SPEC-03 | Signed checkpoint and event wire contracts; strict schemas and version dispatch | Exact byte rules, schema fixtures, substitution and malformed input rejection |
| SPEC-04, SPEC-05 | Authenticated facts, authority, human oversight, freshness, content binding, outstanding obligations and protected execution | Negative authorization tests, concurrency, revocation, alternate-path and crash-recovery tests; durable proof and intent before execution |
| SPEC-06 | Independent source boundary, completeness, matching logic and ambiguity | Simulated and independently observed outcome reconciliation with source-gap cases |
| SPEC-07 | Portable exchange manifest, sealing, redaction, historical formats and trusted verification | Exact format, strict schemas, independently implemented verifier; missing/extra/altered data and unknown trust cases |
| SPEC-08, SPEC-10 | Fidelity tiers, state-transition graph, durable queues, recoverability, retention, consent and independent legal holds | Explicit graphs and policies, crash/fault tests, hold enforcement and recovery; comparable total storage/cost accounting |
| SPEC-09 | Lifecycle provenance boundaries and input/output bindings | Independent dataset/model/deployment lineage cases and missing-evidence tests |
| SPEC-11 | Profile-specific evidence acceptance and separation of operational effectiveness | Declared criteria, assessor method and supported/unsupported claim examples |
| SPEC-12 | Exchange schemas and informative regulatory mapping validation | Official versioned schema validation, reference integrity and separately reviewed mappings |
| SPEC-13 | Supported artifact profiles and calibrated limits | Format-specific tests and bounded claims; exclude unsupported modalities |
| SPEC-14 | Portable positive/negative vectors, test reporting and independently developed implementations | Public scope-specific test results including failures, skips, version and environment; documented independent interoperability |

## Release gate

1. Review all 166 candidate criteria for scope, consistency, terminology and applicability.
2. Resolve open format, registry, profile, trust and threat-model decisions.
3. Develop versioned schemas and portable positive/negative vectors; validate independent implementations.
4. Invite external auditors, researchers and implementers to review the evidence and claim boundaries.
5. Confirm publication rights, licenses and naming, and establish a transparent contributor and change-control process before public release.

No implementation pass count, formal certification, production-readiness claim or standards-body endorsement is asserted by this directory.
