# SPEC-02 — Evidence commitments and transparency proofs

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Core  
**Dependencies:** 01

## Scope and contract

For ordered leaves D, MTH(empty)=H(empty), MTH(single)=H(0x00 || leaf), and MTH(D)=H(0x01 || MTH(left) || MTH(right)), partitioning at the largest power of two smaller than the leaf count. Apply RFC 9162 §2.1 proof rules. Authenticated checkpoints and consistency are separate from log completeness. Exact signed checkpoint schema and signature inputs remain open.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S02-R001

Use ordered RFC 9162 SHA-256 Merkle trees with leaf prefix 0x00 and node prefix 0x01; never sort, duplicate or pad leaves.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R002

For an empty tree use SHA-256 of the empty byte string.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R003

Support inclusion-independent consistency proofs from tree size m to n, binding both roots and proving append-only prefix consistency.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R004

Declare raw bytes or 32-byte content-commitment leaf encoding, separating content hash from leaf hash; prohibit length-based guesses.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R005

Isolate historical Merkle algorithms in explicitly selected verify-only profiles; do not mix with RFC 9162 or overstate unordered legacy proofs.

*Status: Historical verification only. Validation: not independently demonstrated in this package.*

### AIAES-S02-R006

Validate algorithm, integer tree size and index, digest length, exact proof consumption, commitment binding and root equality.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R007

Authenticate tree identifier, size, root, algorithm and timestamp under a trusted signing key before claiming authenticated consistency.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R008

For a declared incremental ledger uniqueness policy enforce ordered insertion and reject duplicate commitments; distinguish this policy from RFC 9162 math.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R009

Do not infer completeness, truth, trusted time or compliance from inclusion/consistency; explicitly address split-view risks and distinguish from full Certificate Transparency.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R010

Report raw-byte integrity separately from explicitly authorized historical newline normalization; normalized matches are not exact-byte integrity.

*Status: Historical verification only. Validation: not independently demonstrated in this package.*

### AIAES-S02-R011

Specify a versioned signed tree head binding schema, canonicalization, Merkle algorithm, leaf encoding, configuration, key, tree ID, size, root and time.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S02-R012

Require signed tree head and proof metadata agreement for authenticated inclusion; reject tree-size or encoding substitution.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R013

Identical decoded bytes produce identical leaf hashes; declare strict Base64 or length-prefixed binary framing and report distinct verification levels.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R014

Permit repeated leaf values in stateless Merkle math; distinguish repeat events with unique producer metadata and handle action replay separately.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S02-R015

Enforce safe integer size/index bounds, digest sizes, exact proof-length limits and strict types; report O(log n) proof work rather than constant-time total verification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
