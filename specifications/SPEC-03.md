# SPEC-03 — Canonical AI audit evidence data models

**Version:** 0.3-working-draft  
**Status:** Candidate technical specification — not ratified  
**Module:** Core  
**Dependencies:** 01, 02

## Scope and contract

Versioned schemas must define each signed and unsigned field, permitted extensions, exact serialization and strict parsing. Exact neutral wire schemas and signed-event profiles remain open; these criteria describe the required behavior, not a completed exchange protocol.

## Candidate requirements

The criteria below are proposals for technical review. The status of each criterion distinguishes proposed mandatory behavior, open design items, historical compatibility, informative material and experimental exclusions. Neither the text nor the presence of a requirement establishes conformance. See [review status](REVIEW_STATUS.md) and the [specification index](README.md).

### AIAES-S03-R001

Require schema version, event ID/type/category, event and recorded timestamps, tenant, source, actor, subject and action on each audit event.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R002

Bind and verify a canonical payload hash and asymmetric signature using independently trusted public keys; protect signed bytes from mutation.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R003

Bind documented business purpose, process, risk, data class, retention, audit requirement and applicable control identifiers to the use case before execution.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R004

Define language-neutral schemas and semantic mappings for policy, gate decision, authorization, outcome, verification, risk, records and signature profiles.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R005

Use a protected, versioned signed event envelope with declared canonicalization and domain separation; keep historical signatures verify-only.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S03-R006

Maintain major-version boundaries for breaking wire changes; require nonempty identifiers, defined timestamp formats and explicit identifier profiles.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R007

Define null omission, empty collection retention, safe integer bounds, finite risk scores and exact numeric string representations in each schema.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R008

Identify signed and unsigned fields in every envelope; independently validate keys and metadata not covered by historical signatures.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R009

Bind evidence ID/type, creation time, source event ID/type and content digest; metadata flags never replace actual verification or authenticated inclusion.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R010

Preserve typed, directed upstream/downstream lineage with declared nonnegative depth.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R011

Reject unknown core fields in new profiles; permit only designated, signed extension containers.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S03-R012

Reject mock signatures and resolve ambiguous algorithm names to explicit, trusted profiles.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R013

Define a versioned event signing input binding schema, canonicalization, payload hash and payload, signer, key, algorithm, signing time and optional parent commitments.

*Status: Open proposal. Validation: not independently demonstrated in this package.*

### AIAES-S03-R014

Use versioned identifier schemes, reject collisions and preserve historical IDs; do not infer generation time from unknown identifiers.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R015

Strictly reject unknown fields, unsupported versions, malformed types, coercion and duplicate keys; extensions must be explicitly allowed and signed.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R016

Separate schema transformations from JCS; distinguish absent and null values in new contracts; preserve historical serialization.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R017

Distinguish claimed actor, authenticated actor, signer, trusted key, tenant, delegation, policy, authorization and execution; signed records alone do not grant authority.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

### AIAES-S03-R018

Distinguish unverified parent IDs from authenticated parent commitments; detect missing/conflicting parents and cycles, and distinguish claimed timestamps from independent chronology.

*Status: Candidate normative. Validation: not independently demonstrated in this package.*

## Conformance and evidence boundary

An implementation claiming this module identifies its applicable criteria, versions and supported profiles, and records evidence and tests for each applicable mandatory criterion. Report failures, blocked checks, gaps, historical-only behavior and justified non-applicability separately. No open proposal, informative criterion or experimental feature is an established mandatory requirement. An approved version of the technical specification, exact profile contracts and independent testing are prerequisites to a definitive conformance claim.

## Related material

- [Specification index and status vocabulary](README.md)
- [Open design and validation questions](REVIEW_STATUS.md)
- [Machine-readable candidate requirements](REQUIREMENTS.csv)
- [SPEC-01](SPEC-01.md) — dependency
- [SPEC-02](SPEC-02.md) — dependency
