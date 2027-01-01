# Implementation review — 31 December 2026

[Live site — Engineering foundation](https://denzilgreenwood.github.io/aiaes/#reference) · [README](README.md) · [Contributing](CONTRIBUTING.md) · [Security Policy](SECURITY.md)

**Review scope:** Static inspection of a supplied 2,061-line Blood policy kernel. Twenty-two embedded test definitions were counted; no compiler execution was performed. The full Node.js host, deployment isolation, external connectors, and storage/cryptographic infrastructure were not part of this attachment. The separate 19/19 synthetic manifest pilot does not test the kernel or establish full conformance.

## Coverage

| Specification | Source-review coverage | Observed scope |
|---|---|---|
| [SPEC-01](https://denzilgreenwood.github.io/aiaes/#spec-01) | Host boundary | Commitment shape and equality checks; canonical hashing and signature verification require a trusted host. |
| [SPEC-02](https://denzilgreenwood.github.io/aiaes/#spec-02) | Not in reviewed file | Merkle inclusion and consistency verification not shown. |
| [SPEC-03](https://denzilgreenwood.github.io/aiaes/#spec-03) | Partial | Typed, versioned request, review, authorization, and result contracts. |
| [SPEC-04](https://denzilgreenwood.github.io/aiaes/#spec-04) | Direct logic | Identity, authority, policy, four governance outcomes, and reviewer separation. |
| [SPEC-05](https://denzilgreenwood.github.io/aiaes/#spec-05) | Direct logic + host | Request-bound decision and dispatch predicates; atomic consumption and durable pre-action proof require host validation. |
| [SPEC-06](https://denzilgreenwood.github.io/aiaes/#spec-06) | Partial | Unknown-outcome and reconciliation state transitions; independent provider evidence not shown. |
| [SPEC-07](https://denzilgreenwood.github.io/aiaes/#spec-07) | Not in reviewed file | Offline audit-pack verification not shown in the kernel. |
| [SPEC-08](https://denzilgreenwood.github.io/aiaes/#spec-08) | Direct logic | Risk-based evidence tiers, materialization decisions, disclosure predicates, and hold-aware transitions. |
| [SPEC-09](https://denzilgreenwood.github.io/aiaes/#spec-09) | Not in reviewed file | Dataset and model lifecycle provenance not shown. |
| [SPEC-10](https://denzilgreenwood.github.io/aiaes/#spec-10) | Partial | Retention and hold predicates; durable storage, recoverability, and privacy controls require host evidence. |
| [SPEC-11](https://denzilgreenwood.github.io/aiaes/#spec-11) | Supporting logic | Explicit decision and evidence states can support bounded assurance claims. |
| [SPEC-12](https://denzilgreenwood.github.io/aiaes/#spec-12) | Not in reviewed file | Regulatory/OSCAL export and control mappings are separate work. |
| [SPEC-13](https://denzilgreenwood.github.io/aiaes/#spec-13) | Not in reviewed file | Artifact provenance and watermarking not shown. |
| [SPEC-14](https://denzilgreenwood.github.io/aiaes/#spec-14) | Test source | Embedded tests and local policy benchmarks; no executed conformance results in this review. |

## Remediation register

| Priority | Finding | Source location | Next step |
|---|---|---|---|
| High | Commitment format and binding | 761–763 | Strict hexadecimal validation and trusted canonical digest recomputation |
| High | Trusted review attestations | 986–998 | Authenticate verifier, bind exact review content and key, define maximum verification age |
| High | Legacy and non-attested paths | 1016–1083, 1346–1417 | Isolate compatibility paths; validate hardened deployment |
| High | Atomic execution | 924–957 | Confirm host atomically consumes authorization, reserves exposure, and durably commits proof/intent before external dispatch |
| Medium | Aggregation obligations | 251–274 | Retain unresolved inspection and reviewer obligations across multiple gates |
| Medium | Worker input handling | 1349–1376 | Bound input, reject malformed requests and unsupported contracts predictably |
| Next | Policy generalization | 853–875 | Versioned validated policy definitions beyond refund example |

These are static findings and validation targets, not evidence that the full deployment is exploitable. Kernel-local benchmarks exclude host and network costs. Independent conformance, operational assurance, compliance, and publication approval remain separate. To report a sensitive security issue or protocol flaw, see [SECURITY.md](SECURITY.md).

## Audience and release

This public repository presents a neutral proposal and does not include the reviewed kernel source, private baseline, credentials, or normative materials awaiting publication clearance. Existing source attribution is preserved in [README.md](README.md) and [LICENSE](LICENSE); the public-facing site uses the neutral proposal name.
