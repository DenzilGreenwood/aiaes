# SPEC-07 — Independent verification and audit evidence exchange

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Core  
**Dependencies:** 01, 02, 03, 10

## Scope and contract

A portable evidence exchange requires a versioned manifest, explicit trust inputs, commitments and sealed contents. Verification of an envelope does not establish the validity, completeness or real-world truth of its contained audit events. Exact manifest, sealed exchange layout, redaction and historical profile dispatch remain open.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S07-R001

Support offline verification without private signing keys, live databases or AI execution dependencies.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R002

Redact sensitive parameters only through an explicitly identified projection preserving source and parameter commitments; disclose limits on verification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R003

Verify manifest completeness, item digests/signatures, batch signatures and memberships and report standardized issues.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R004

Define a versioned audit package envelope with manifest identity, content commitments, mandatory seal for sealed exchange, redaction records and strict historical format dispatch.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S07-R005

Require independently trusted public keys and fail closed when required keys are unavailable.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R006

Detect missing or duplicate IDs, missing parents, causal/chronology inconsistencies; distinguish claimed timestamps from trusted time.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R007

Report missing files or records, digest mismatches and index inconsistencies through machine-readable issue codes.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S07-R008

Distinguish verified integrity, authenticated origin, coverage, actual execution and regulatory compliance; no automatic certification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-02](SPEC-02.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-10](SPEC-10.md) — dependency
