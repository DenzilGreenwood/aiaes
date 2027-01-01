# SPEC-12 — Regulatory and compliance interoperability

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Interoperability  
**Dependencies:** 03, 07, 11

## Scope and contract

An exchange format or control crosswalk is not a substitute for assessment. A mapping identifies framework version, scope, applicability, evidence requirements, assessment result and limitations. External schema distribution and regulatory overlays require review.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S12-R001

For a declared OSCAL 1.1.2 profile require compatible version and canonical policy commitments; do not treat imported text as executable policy without validation.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R002

Export OSCAL assessment results with evidence references to receipts, Merkle roots and content hashes under an assessment plan and validate structure.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R003

Distinguish guidance from mandatory requirements; crosswalks are mappings, not certifications.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R004

Keep jurisdictional and industry overlays informative, versioned and separate from core technical conformance.

*Status: Informative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R005

Include non-certification statement, assessment limitations and traceable open risks for unsatisfied applicable controls.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R006

Validate UUIDs, RFC 3339 fields, states and observation/risk references; reject dangling links.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R007

Surface per-control status, unresolved gaps and independent assessment requirements; document lossy mappings.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S12-R008

Validate claimed external OSCAL interoperability against the official versioned schema as well as semantic and referential checks.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-03](SPEC-03.md) — dependency
- [SPEC-07](SPEC-07.md) — dependency
- [SPEC-11](SPEC-11.md) — dependency
