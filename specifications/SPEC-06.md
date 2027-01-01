# SPEC-06 — Independent execution reconciliation

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Enforcement  
**Dependencies:** 01, 03, 05

## Scope and contract

Document independent source coverage, correlation, completeness and observation scope. Correlation alone is insufficient: match action parameters and compare intended and observed effects. Source outages and ambiguous matches produce uncertainty, not a pass.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S06-R001

Do not classify an absent event as a missing consequence if the source is unavailable, incomplete or inside its grace window; report the relevant uncertainty.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R002

Sign a canonical reconciliation receipt binding observation interval, query scope, completeness, batch commitment and findings.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R003

Classify unmatched, duplicate, denied and parameter-mismatched downstream actions separately.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R004

Resolve OUTCOME_UNKNOWN only against an appropriately correlated observed event; record unresolved outcomes after a complete observation and grace period.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R005

Apply documented correlation priority: token ID, external execution ID, correlation ID, idempotency key; ambiguous matches remain indeterminate.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R006

Commit canonical raw payload and parameters plus retrieval scope, pagination, source availability and ordered event commitments.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R007

Verify receipt canonicalization, content digest and detached signature against trusted keys.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S06-R008

State source, observation window and completeness limitations; absence of evidence is not proof of nonexecution.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-05](SPEC-05.md) — dependency
