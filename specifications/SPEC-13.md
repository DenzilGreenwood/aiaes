# SPEC-13 — Digital artifact provenance

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Extension  
**Dependencies:** 01, 03

## Scope and contract

Optional artifact extension. Byte integrity, statistical matching and authorship attribution are different claims. Report supported formats and declared algorithm profiles with relevant validation and limitations; do not certify unvalidated algorithms or modalities.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S13-R001

For the optional distinctive-anchor text matching profile declare segmentation, shingle length, weighting, threshold, zone agreement and short-document limits.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R002

Declare supported artifact types and deterministic detection; bind artifact evidence for supported transformations and clearly identify unsupported formats.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R003

Require consistent matching semantics across interfaces; avoid divergent implementations; implementation-specific re-export rules are informative only.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R004

Keep audio and video outside initial conformance; unsupported requests fail closed.

*Status: Experimental / excluded from initial conformance. Validation: not independently demonstrated in this package.*

### AIAES-S13-R005

Version tokenization, segmentation, selection, corpus frequencies, similarity and threshold parameters; distinguish empirical matching from cryptographic integrity.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R006

Bind raw and distributed artifact digests, transformation metadata, signature and key custody profile.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R007

Reject unsupported or ambiguous artifact categories rather than silently dispatching experimental stubs.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R008

Report overlap/match indicators under defined thresholds, not calibrated authorship probabilities or absolute authenticity.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S13-R009

Use versioned canonical evidence envelopes for new fingerprints; preserve historical digests unchanged.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-03](SPEC-03.md) — dependency
