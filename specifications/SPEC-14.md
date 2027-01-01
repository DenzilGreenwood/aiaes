# SPEC-14 — Technical conformance and interoperability testing

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Conformance  
**Dependencies:** All selected modules

## Scope and contract

Conformance is claim-specific. Independent test suites must record expected and observed results, implementation version, language, environment, scope, and any blocked or skipped tests. Passing an isolated envelope verifier does not establish full module or operational conformance.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S14-R001

Require identical byte results for supported RFC 8785 and RFC 9162 vectors and explicit negative cases across independent implementations.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R002

Exercise the full causal runtime lifecycle for the enforcement profile; reject missing, substituted or contaminated proofs.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R003

Distribute complete versioned independent vectors, schemas and expected results without sibling repository dependencies, subject to publication rights.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R004

A standalone implementation must exercise and report its full applicable lifecycle without hidden repository dependencies; programming-language-specific imports are informative.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R005

Exercise applicable dataset, training, deployment, inference, custody and offline verification lifecycle stages in the provenance profile.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R006

Report specification maturity separately from implementation test status; disclose skipped, blocked, out-of-scope and failing checks.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R007

Separate in-memory microbenchmarks from full durable, signed, networked and reconciled transaction performance.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S14-R008

Publish a versioned release file inventory and verify every file digest; identify inventories of previous releases as historical records.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
