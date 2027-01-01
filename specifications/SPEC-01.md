# SPEC-01 — Cryptographic foundations and digital signatures

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Core  
**Dependencies:** None

## Scope and contract

This module establishes deterministic canonicalization, cryptographic commitments, signatures, encryption and key lifecycle semantics. Exact domain identifiers, signing inputs, algorithm profiles and type-separated key derivation and authenticated associated data (AAD) contracts require a versioned registry. Historical formats are explicitly identified, verify-only, and separate from new evidence. The registry and interoperability tests remain open.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S01-R001

Require new evidence to use RFC 8785 JCS and reject duplicate keys, invalid UTF-8, lone surrogates, non-string object keys and non-finite numbers before canonicalization.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R002

Verify only under the declared canonicalization identifier; never silently fall back.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R003

Permit archived legacy canonicalization only through explicit opt-in historical verification; never rewrite commitments.

*Status: Historical verification only. Validation: not independently demonstrated in this package.*

### AIAES-S01-R004

Separate envelope domains using a registered UTF-8 prefix followed by exactly one NUL before canonical bytes.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R005

Support PureEdDSA Ed25519 for the core profile; optional managed-key adapters may report unsupported algorithms accurately and must isolate private keys.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R006

Declare canonicalization contract, version, and serializer; default to rfc8785-jcs-v1 and isolate all historical serializers.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R007

Maintain a versioned registry of exact domain bytes, delimiter, algorithm and evidence type; preserve original domain values for historical verification.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R008

Compare security-sensitive digests in constant time, accurately declare algorithm support and reject mock signatures for production conformance.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R009

Use schema-defined strings or safe minor units for exact decimal and out-of-range integers; preserve array order and Unicode and newline bytes without normalization.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R010

Separate secret derivation from public commitments, use unique persisted salts and type-separated derivation; historical key-derivation contracts may be supported only through an explicit compatibility profile.

*Status: Historical verification only. Validation: not independently demonstrated in this package.*

### AIAES-S01-R011

AES-256-GCM uses a 32-byte key, unique 12-byte nonce per key, 16-byte tag, explicit framing and fail-closed authentication; rotate keys before random-nonce limits.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R012

Validate legacy AAD field delimiters and identifiers; new versioned AAD must bind structured context without ambiguous concatenation.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R013

Declare RSA-PSS SHA-256 salt length and raw/prehashed input mode explicitly; no profile fallback.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R014

Declare ECDSA P-256 SHA-256 DER or explicit P1363 encoding; reject malformed scalars and avoid silently rewriting historical signatures.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R015

Use RFC 8032 PureEdDSA Ed25519 on raw message bytes; do not accept Ed25519ph or Ed25519ctx as equivalent.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S01-R016

Track active, retired, revoked and pending key states; enforce lifecycle validity and exclude revoked keys from new signing; retain historical verification status and evidence as authorized.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
