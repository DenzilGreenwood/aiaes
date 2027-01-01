# AIAES Shared Terminology Register

**Version:** 0.3-working-draft · **Review status:** Working draft — open for cross-disciplinary review · **Updated:** 2026-12-31

[Searchable web glossary](https://aiauditevidencestandard.org/terminology.html) · [Machine-readable JSON](terminology/TERMINOLOGY.json) · [Specification Index](specifications/README.md) · [README](README.md) · [Propose a definition change](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml)

> **Working-definition notice:** These are proposed AIAES working definitions intended to support consistent interpretation by legal professionals, auditors, governance officers, and engineers. They are not a replacement for statutory definitions or established professional audit standards.

## Definition origin classifications

Every entry in this register is classified by its origin so reviewers can distinguish established legal or audit concepts from AIAES working proposals:

| Classification | Meaning |
|---|---|
| **Established** | Derived from recognized terminology |
| **Adapted** | An established concept adapted for AI audit evidence |
| **AIAES proposed** | A new working definition requiring community review |
| **Technical** | A definition tied to specific technical requirements |
| **Jurisdiction-dependent** | A term whose legal meaning depends on applicable law |

## Change-control rule

Any proposed changes to definitions in this register must be reviewed through [GitHub Issues](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml) or [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions), because changing a shared definition can change how multiple candidate specifications (`SPEC-01`–`SPEC-14`) are interpreted. Edit [`terminology/TERMINOLOGY.json`](terminology/TERMINOLOGY.json) and regenerate `TERMINOLOGY.md` and `docs/terminology.html` via `scripts/build-spec-pages.ps1`.

## Seven fundamental questions (communication framework)

These seven questions organize communication across attorneys, auditors, governance officers, and software engineers. They are proposed communication categories, not additional specifications.

| # | Theme | Fundamental question | Focus |
|---|---|---|---|
| 01 | **Purpose** | Why is the AI system being used? | Business purpose, intended use, risk and organizational responsibilities. |
| 02 | **Identity and authority** | Who is acting, and what are they permitted to do? | Identity, permissions, delegation and separation of duties. |
| 03 | **Decision and oversight** | Was the proposed action evaluated and approved? | Policy evaluation, authorization, human review and restrictions. |
| 04 | **Activity and outcome** | What actually happened? | Execution, observed results, exceptions and reconciliation. |
| 05 | **Evidence** | What information supports the recorded activity? | Evidence records, integrity, origin, lineage and preservation. |
| 06 | **Verification** | Can someone independently check the evidence? | Verification procedures, trusted sources, coverage and limitations. |
| 07 | **Assessment** | What conclusions can reasonably be drawn? | Technical conformance, operational effectiveness and professional judgment. |

## Standard governance decision outcomes

| Outcome | Definition |
|---|---|
| **APPROVE** | The policy evaluation permits the requested action, subject to remaining execution requirements. |
| **INSPECT** | Additional information or verification is required before the action can proceed. |
| **ESCALATE** | Additional authorized review or approval is required. |
| **DENY** | The requested action is not permitted under the applicable evaluation. |

> These are governance decision outcomes. They should not be confused with execution outcomes or audit findings.

## What key terms establish vs. what they do not establish

| Term | What it establishes | What it does not establish |
|---|---|---|
| **Identity** | Who the actor is | What they are permitted to do |
| **Authority** | What the actor is empowered to do | That a particular action occurred |
| **Authorization** | Permission for an action | Successful execution |
| **Execution** | An activity was performed or attempted | That the intended result occurred |
| **Evidence integrity** | A record matches its established cryptographic reference | That the record is factually true |
| **Verification** | Defined checks have been performed | Overall regulatory compliance |
| **Conformance** | Applicable technical requirements are satisfied | Legal compliance |
| **Assurance** | Confidence supported by an assessment | Absolute certainty |

## Shared glossary (72 terms)

### A. Governance and authorization

> Important distinction: Approval, authorization and execution are different events. A reviewer approving a payment request does not prove that the payment was authorized for dispatch or that it actually occurred.

#### Business purpose

- **Origin classification:** Adapted
- **Plain-language definition:** The organizational reason for using an AI system.
- **Technical precision:** A documented, versioned purpose record bound to a use case, risk tier, retention rule and applicable control identifiers before execution.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-09](specifications/SPEC-09.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** AIAES working definition; aligned conceptually with GDPR purpose limitation and ISO/IEC 42001 context
- **Alternative terminology:** Use-case purpose; Organizational objective
- **Do not treat as equivalent:** Model capability; Technical specification; Legal basis
- **Review status & version:** 0.3-working-draft — Open for review

#### Intended use

- **Origin classification:** Adapted
- **Plain-language definition:** The defined activities and conditions for which an AI system is intended.
- **Technical precision:** Declared operational scope, target domain, user roles and boundary conditions associated with a system version and risk profile.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-09](specifications/SPEC-09.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** AIAES working definition; related to EU AI Act intended purpose and NIST AI RMF 1.0 MAP
- **Alternative terminology:** Intended purpose; Authorized operating scope
- **Do not treat as equivalent:** Actual runtime behavior; Foreseeable misuse
- **Review status & version:** 0.3-working-draft — Open for review

#### Actor

- **Origin classification:** Adapted
- **Plain-language definition:** A person, AI agent, application or service associated with an activity.
- **Technical precision:** An identifiable entity (human user, automated agent, reviewer, service or system component) referenced in an event or decision record.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Principal; Participant; Subject
- **Do not treat as equivalent:** Authenticated identity; Cryptographic signer; Authorized approver
- **Review status & version:** 0.3-working-draft — Open for review

#### Identity

- **Origin classification:** Established
- **Plain-language definition:** Information establishing or identifying the actor responsible for an activity.
- **Technical precision:** Structured actor identifier and tenant context whose authenticity depends on trusted authentication rather than an unverified self-assertion.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Actor identity; Principal identity
- **Do not treat as equivalent:** Authority; Permission; Claimed actor string
- **Review status & version:** 0.3-working-draft — Open for review

#### Authority

- **Origin classification:** Established
- **Plain-language definition:** The recognized organizational power to perform or approve an activity.
- **Technical precision:** Verifiable organizational grant defining what actions or approvals an authenticated actor may exercise within specified scope and validity bounds.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Organizational authority; Decision authority
- **Do not treat as equivalent:** Identity; Valid signature; Technical network access
- **Review status & version:** 0.3-working-draft — Open for review

#### Permission

- **Origin classification:** Established
- **Plain-language definition:** A defined allowance to perform a particular action.
- **Technical precision:** Explicit, scoped allowance evaluated under default-deny policy rules and tenant boundaries.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Access right; Privilege; Entitlement
- **Do not treat as equivalent:** Execution authorization; Human approval
- **Review status & version:** 0.3-working-draft — Open for review

#### Delegation

- **Origin classification:** Adapted
- **Plain-language definition:** The transfer of limited authority to another actor under specified conditions.
- **Technical precision:** Time-bounded, scoped and revocable chain linking an authorizing principal to a delegated human or automated actor.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Delegated authority; Scoped mandate
- **Do not treat as equivalent:** Blanket transfer of accountability; Unbounded credential sharing
- **Review status & version:** 0.3-working-draft — Open for review

#### Policy

- **Origin classification:** Established
- **Plain-language definition:** Rules and conditions established to guide or restrict behavior.
- **Technical precision:** Versioned, validated rule set evaluated against actor, authority, request and risk context to determine governance decisions and evidence obligations.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-08](specifications/SPEC-08.md)
- **Source / established standard:** AIAES working definition; related to ISO/IEC 42001 and NIST AI RMF 1.0 GOVERN
- **Alternative terminology:** Governance rule set; Control policy
- **Do not treat as equivalent:** Law or regulation; Operational effectiveness
- **Review status & version:** 0.3-working-draft — Open for review

#### Control

- **Origin classification:** Established
- **Plain-language definition:** A measure intended to manage risk or ensure defined requirements are followed.
- **Technical precision:** Technical, procedural or organizational safeguard whose design, operation and effectiveness are assessed separately.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Aligned with ISO/IEC risk and management system concepts
- **Alternative terminology:** Safeguard; Governance control
- **Do not treat as equivalent:** Audit log; Compliance certification
- **Review status & version:** 0.3-working-draft — Open for review

#### Governance decision

- **Origin classification:** AIAES proposed
- **Plain-language definition:** The result of evaluating a proposed activity against applicable policy and authority.
- **Technical precision:** Explicit policy evaluation outcome (APPROVE, INSPECT, ESCALATE or DENY) bound to a request and evidence commitment.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Policy evaluation result; Gate decision
- **Do not treat as equivalent:** Execution outcome; Audit finding; Human approval
- **Review status & version:** 0.3-working-draft — Open for review

#### Human oversight

- **Origin classification:** Adapted
- **Plain-language definition:** Human monitoring, review or intervention in AI system activities.
- **Technical precision:** Authenticated human review, approval, denial or intervention bound to a specific request with reviewer separation and recency checks; does not by itself prove reviewer competence or freedom from automation bias.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** AIAES working definition; related to EU AI Act Article 14
- **Alternative terminology:** Human-in-the-loop review; Human intervention
- **Do not treat as equivalent:** Unverified review flag; Guaranteed error prevention
- **Review status & version:** 0.3-working-draft — Open for review

#### Authorization

- **Origin classification:** Established
- **Plain-language definition:** A decision or grant permitting a specified action under defined conditions.
- **Technical precision:** Request-bound, time-bounded, verifiable grant required at the protected execution boundary before a consequential action may proceed.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Execution grant; Action authorization
- **Do not treat as equivalent:** Human review approval; Execution; Identity authentication
- **Review status & version:** 0.3-working-draft — Open for review

#### Revocation

- **Origin classification:** Established
- **Plain-language definition:** Withdrawal of previously granted authority or permission.
- **Technical precision:** State transition invalidating a key, grant, delegation or authorization so it cannot validly authorize new actions or signatures while preserving historical verification context.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Withdrawal of grant; Key or permission invalidation
- **Do not treat as equivalent:** Expiration; Retroactive erasure of history
- **Review status & version:** 0.3-working-draft — Open for review

#### Separation of duties

- **Origin classification:** Established
- **Plain-language definition:** Dividing responsibilities so one actor cannot independently perform every sensitive step.
- **Technical precision:** Enforceable constraint preventing the same actor or equivalent authority from both initiating/proposing and independently approving or overriding a protected action.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** Established internal control and audit principle
- **Alternative terminology:** Dual control; Segregation of duties
- **Do not treat as equivalent:** Role labeling without enforcement
- **Review status & version:** 0.3-working-draft — Open for review

#### Consequential action

- **Origin classification:** AIAES proposed
- **Plain-language definition:** An action capable of producing a significant external effect on people, systems, assets or organizational obligations.
- **Technical precision:** State-changing or externally impactful action subject to pre-action authorization, durable intent preservation and independent downstream reconciliation under enforcement profiles.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Protected action; High-impact action
- **Do not treat as equivalent:** Read-only observation; Internal model inference without external side effects
- **Review status & version:** 0.3-working-draft — Open for review

#### Human approval

- **Origin classification:** Adapted
- **Plain-language definition:** An affirmative review decision by an identified human reviewer supporting a proposed activity.
- **Technical precision:** Authenticated, request-bound approval record produced by a separated human reviewer within defined time-validity bounds; distinct from protected execution authorization and actual execution.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** Adapted from internal control and human-oversight governance concepts
- **Alternative terminology:** Reviewer approval; Human sign-off
- **Do not treat as equivalent:** Execution authorization; Actual execution; Proof of reviewer competence
- **Review status & version:** 0.3-working-draft — Open for review

#### Expiration

- **Origin classification:** Established
- **Plain-language definition:** A predefined point in time after which an authority grant, authorization, or credential is no longer valid for new use.
- **Technical precision:** Deterministic end-of-validity timestamp enforced before granting new signatures or authorizations while preserving historical verification context for records created prior to expiration.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** Established access-control and PKI terminology
- **Alternative terminology:** Validity end time; Grant expiry
- **Do not treat as equivalent:** Revocation; Deletion of historical evidence
- **Review status & version:** 0.3-working-draft — Open for review

### B. Activity and execution

> Distinguishes proposed actions, policy checks, protected execution boundaries, recorded outcomes, uncertainty and independent comparison.

#### Action request

- **Origin classification:** AIAES proposed
- **Plain-language definition:** A proposal to perform a defined activity.
- **Technical precision:** Structured, versioned request payload identifying actor, scope, parameters and target operation, cryptographically bound to downstream evaluations and authorizations.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Proposed action; Execution request
- **Do not treat as equivalent:** Authorization; Executed action
- **Review status & version:** 0.3-working-draft — Open for review

#### Policy evaluation

- **Origin classification:** Adapted
- **Plain-language definition:** Checking a request against applicable rules, permissions and conditions.
- **Technical precision:** Deterministic evaluation of a validated policy against authenticated inputs, returning an explicit governance decision and required evidence obligations while failing closed on error.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Rule evaluation; Policy check
- **Do not treat as equivalent:** Protected execution; Legal compliance assessment
- **Review status & version:** 0.3-working-draft — Open for review

#### Pre-action evidence

- **Origin classification:** AIAES proposed
- **Plain-language definition:** Information created and preserved before an action is performed.
- **Technical precision:** Signed authorization, commitment and record of intended execution durably committed prior to external dispatch so intent cannot be forged retroactively.
- **Related specifications:** [SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Pre-action proof; Record of intended execution
- **Do not treat as equivalent:** Post-hoc log entry; Execution outcome
- **Review status & version:** 0.3-working-draft — Open for review

#### Execution

- **Origin classification:** Adapted
- **Plain-language definition:** Performing or dispatching an authorized activity.
- **Technical precision:** Invocation of the external or protected target operation after authorization verification, single-use consumption and durable pre-action recording.
- **Related specifications:** [SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Action dispatch; Operation performance
- **Do not treat as equivalent:** Approval; Authorization; Verified real-world effect
- **Review status & version:** 0.3-working-draft — Open for review

#### Execution boundary

- **Origin classification:** AIAES proposed
- **Plain-language definition:** The point at which a protected activity is permitted to proceed.
- **Technical precision:** Protected enforcement point responsible for validating credentials, verifying request-bound authorization, enforcing single-use consumption and isolating alternate bypass paths.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Protected execution boundary; Enforcement boundary
- **Do not treat as equivalent:** Policy evaluation logic alone; Observation-only telemetry hook
- **Review status & version:** 0.3-working-draft — Open for review

#### Execution outcome

- **Origin classification:** AIAES proposed
- **Plain-language definition:** The recorded result of an attempted activity.
- **Technical precision:** Structured record of what occurred when dispatch was attempted (succeeded, failed, aborted or unknown), distinct from the prior governance decision.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Action result; Dispatch outcome
- **Do not treat as equivalent:** Governance decision; Independently reconciled provider record
- **Review status & version:** 0.3-working-draft — Open for review

#### Unknown outcome

- **Origin classification:** AIAES proposed
- **Plain-language definition:** A condition in which the actual result cannot yet be established.
- **Technical precision:** Explicit failure/timeout/ambiguity state recorded when dispatch occurred or may have occurred without confirmed downstream completion; must not be treated as a pass.
- **Related specifications:** [SPEC-05](specifications/SPEC-05.md), [SPEC-06](specifications/SPEC-06.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Indeterminate outcome; Unconfirmed result
- **Do not treat as equivalent:** Successful execution; Confirmed failure
- **Review status & version:** 0.3-working-draft — Open for review

#### Reconciliation

- **Origin classification:** Adapted
- **Plain-language definition:** Comparing authorized or intended activity with independently observed results.
- **Technical precision:** Matching action parameters and intended effects against independent downstream provider or system records while explicitly reporting source gaps and ambiguities.
- **Related specifications:** [SPEC-06](specifications/SPEC-06.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** AIAES working definition; aligned with financial and operational audit reconciliation
- **Alternative terminology:** Downstream reconciliation; Independent outcome comparison
- **Do not treat as equivalent:** Self-reported execution status; ID correlation without parameter comparison
- **Review status & version:** 0.3-working-draft — Open for review

#### Exception

- **Origin classification:** Established
- **Plain-language definition:** An event or condition that differs from expected behavior or requirements.
- **Technical precision:** Recorded deviation, policy override, evaluation error, reconciliation mismatch or missing evidence condition surfaced explicitly for review and assurance reporting.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-06](specifications/SPEC-06.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** Established audit and control terminology
- **Alternative terminology:** Deviation; Anomaly; Control exception
- **Do not treat as equivalent:** Silently ignored error
- **Review status & version:** 0.3-working-draft — Open for review

#### Single-use authorization

- **Origin classification:** Technical
- **Plain-language definition:** Authorization that cannot validly be used more than once.
- **Technical precision:** Request-bound authorization enforced as one indivisible operation (atomic consumption) under simultaneous activity and crash-recovery conditions to prevent replay.
- **Related specifications:** [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** One-time authorization; Replay-resistant grant
- **Do not treat as equivalent:** Reusable session token; Broad role permission
- **Review status & version:** 0.3-working-draft — Open for review

#### Verification recency

- **Origin classification:** AIAES proposed
- **Plain-language definition:** How recently a supporting review, assertion, or check was verified relative to when an action proceeds.
- **Technical precision:** Maximum permitted age between a supporting statement or human review verification and protected execution dispatch, enforced to limit stale-approval risk.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Freshness; Recency window
- **Do not treat as equivalent:** Expiration timestamp alone; Real-time operational truth
- **Review status & version:** 0.3-working-draft — Open for review

#### Time validity

- **Origin classification:** Technical
- **Plain-language definition:** The defined time period during which a permission, key, policy version, or authorization may validly be relied upon.
- **Technical precision:** Bounded start-and-end interval evaluated against a declared trusted time source when authorizing actions or validating historical signatures.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** Aligned with X.509/PKI validity period and authorization-token concepts
- **Alternative terminology:** Validity window; Effective period
- **Do not treat as equivalent:** Unverified self-reported clock timestamp
- **Review status & version:** 0.3-working-draft — Open for review

### C. Evidence and accountability

> Covers how audit evidence is structured, linked, preserved, retained, recovered, disclosed and protected under legal holds.

#### Audit evidence

- **Origin classification:** Adapted
- **Plain-language definition:** Information used to support an evaluation, finding or conclusion within a defined audit scope.
- **Technical precision:** Structured, verifiable records, commitments, lineage artifacts and metadata packaged for independent evaluation against declared criteria.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** Adapted from established audit principles for AI technical contexts
- **Alternative terminology:** Supporting evidence; Assurance evidence
- **Do not treat as equivalent:** Legal proof of compliance; Unverified narrative claim
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence record

- **Origin classification:** AIAES proposed
- **Plain-language definition:** A structured record documenting an activity, decision, observation or supporting fact.
- **Technical precision:** Versioned, schema-validated unit containing identifiers, timestamps, context, references and cryptographic integrity metadata.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-08](specifications/SPEC-08.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Audit record; Event receipt
- **Do not treat as equivalent:** Unstructured debug log; Complete audit trail
- **Review status & version:** 0.3-working-draft — Open for review

#### Audit trail

- **Origin classification:** Established
- **Plain-language definition:** A linked collection of records documenting relevant activities over time.
- **Technical precision:** Ordered, commitment-linked sequence or graph of evidence records supporting chronological traceability across governance, execution and reconciliation.
- **Related specifications:** [SPEC-02](specifications/SPEC-02.md), [SPEC-03](specifications/SPEC-03.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** Established audit and information security terminology
- **Alternative terminology:** Evidence log; Chronological evidence record
- **Do not treat as equivalent:** Proof of total system completeness
- **Review status & version:** 0.3-working-draft — Open for review

#### Provenance

- **Origin classification:** Established
- **Plain-language definition:** Information about the origin, history and transformations of data, models or other digital items.
- **Technical precision:** Verifiable metadata and cryptographic bindings linking datasets, training checkpoints, models, deployments, inference events or released artifacts to prior stages.
- **Related specifications:** [SPEC-09](specifications/SPEC-09.md), [SPEC-13](specifications/SPEC-13.md)
- **Source / established standard:** Aligned with W3C PROV concepts and digital provenance literature
- **Alternative terminology:** Origin history; Lifecycle provenance
- **Do not treat as equivalent:** Proof of accuracy, fairness or copyright ownership
- **Review status & version:** 0.3-working-draft — Open for review

#### Lineage

- **Origin classification:** Adapted
- **Plain-language definition:** Documented relationships between related data, models, activities and outputs.
- **Technical precision:** Typed, directed upstream and downstream references (or authenticated parent commitments) connecting lifecycle stages and causal events without cycles.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-09](specifications/SPEC-09.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Causal chain; Data and model lineage
- **Do not treat as equivalent:** Unverified correlation; Provenance authenticity without commitments
- **Review status & version:** 0.3-working-draft — Open for review

#### Traceability

- **Origin classification:** Established
- **Plain-language definition:** The ability to follow relationships between relevant activities, decisions and evidence.
- **Technical precision:** Consistent identifier and commitment binding enabling an assessor to trace from a requirement or policy through requests, approvals, execution and observed outcomes.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-09](specifications/SPEC-09.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Aligned with ISO/IEC quality, safety and AI governance concepts
- **Alternative terminology:** End-to-end linkage; Auditability trail
- **Do not treat as equivalent:** Control effectiveness
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence integrity

- **Origin classification:** Adapted
- **Plain-language definition:** The extent to which evidence remains unaltered relative to its established reference or commitment.
- **Technical precision:** Cryptographically verifiable property that exact canonical or raw bytes match a committed digest, signature or transparency checkpoint.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-02](specifications/SPEC-02.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Tamper evidence; Byte integrity
- **Do not treat as equivalent:** Factual truth; Evidence completeness; Legal admissibility
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence origin

- **Origin classification:** AIAES proposed
- **Plain-language definition:** Information identifying where evidence originated and who produced it.
- **Technical precision:** Authenticated source and key attribution bound through trusted public keys and trust anchors rather than unsigned producer labels.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-03](specifications/SPEC-03.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Source attribution; Producer authenticity
- **Do not treat as equivalent:** Accuracy of reported facts; Actor authority
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence completeness

- **Origin classification:** Adapted
- **Plain-language definition:** The extent to which evidence covers the activities required by a defined scope.
- **Technical precision:** Assessment property evaluating whether all in-scope events were captured without omission, bypass or split-view exclusion; cannot be proven solely by Merkle inclusion or signatures.
- **Related specifications:** [SPEC-02](specifications/SPEC-02.md), [SPEC-06](specifications/SPEC-06.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** Established audit principle
- **Alternative terminology:** Capture completeness; Scope coverage
- **Do not treat as equivalent:** Evidence integrity; Append-only consistency proof
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence preservation

- **Origin classification:** Adapted
- **Plain-language definition:** Protecting evidence against unauthorized alteration, loss or premature disposal.
- **Technical precision:** Durable storage, access restriction, replication, integrity checking and hold enforcement across the evidence lifecycle.
- **Related specifications:** [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Record preservation; Tamper-resistant storage
- **Do not treat as equivalent:** Indefinite retention without privacy controls
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence custody

- **Origin classification:** Adapted
- **Plain-language definition:** Responsibility for the storage, protection and authorized handling of evidence.
- **Technical precision:** Documented stewardship, access governance, key custody and transfer accountability over retained evidence packages and underlying storage.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** Aligned with digital evidence chain-of-custody concepts
- **Alternative terminology:** Custodial responsibility; Chain of custody
- **Do not treat as equivalent:** Cloud provider availability alone
- **Review status & version:** 0.3-working-draft — Open for review

#### Retention

- **Origin classification:** Jurisdiction-dependent
- **Plain-language definition:** Keeping evidence for a defined period or under defined conditions.
- **Technical precision:** Policy-governed duration and lifecycle rules controlling when evidence must be preserved and when authorized disposal or cryptographic erasure may occur.
- **Related specifications:** [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** Established records management and regulatory terminology
- **Alternative terminology:** Retention schedule; Preservation period
- **Do not treat as equivalent:** Legal hold; Recoverability
- **Review status & version:** 0.3-working-draft — Open for review

#### Recoverability

- **Origin classification:** Adapted
- **Plain-language definition:** The ability to retrieve retained evidence when required.
- **Technical precision:** Verified operational capability to restore, decrypt (where authorized) and reconstruct complete evidence packages after failures or across retention periods.
- **Related specifications:** [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Retrievability; Evidence restoration
- **Do not treat as equivalent:** Write-time logging; Backup existence without restore testing
- **Review status & version:** 0.3-working-draft — Open for review

#### Disclosure

- **Origin classification:** Jurisdiction-dependent
- **Plain-language definition:** Authorized release of evidence to an identified recipient or audience.
- **Technical precision:** Policy-controlled export, redaction or selective presentation of evidence packages to auditors, regulators or internal reviewers while preserving verifiable commitments.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Selective disclosure; Authorized evidence exchange
- **Do not treat as equivalent:** Unrestricted public publication
- **Review status & version:** 0.3-working-draft — Open for review

#### Legal hold

- **Origin classification:** Jurisdiction-dependent
- **Plain-language definition:** An authorized preservation instruction intended to prevent specified evidence from being destroyed or disposed of.
- **Technical precision:** Independently enforced preservation state suspending scheduled retention disposal or key destruction for scoped records until formally released.
- **Related specifications:** [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** Established legal and records-governance terminology
- **Alternative terminology:** Litigation hold; Preservation hold
- **Do not treat as equivalent:** Standard retention policy
- **Review status & version:** 0.3-working-draft — Open for review

#### Chain of custody

- **Origin classification:** Jurisdiction-dependent
- **Plain-language definition:** Chronological documentation of who held, protected, accessed, transferred, or preserved evidence over time.
- **Technical precision:** Verifiable custody and transfer records linking evidence creation, storage, access governance, export and legal-hold states; legal admissibility standards vary by jurisdiction.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** Established legal, forensic and digital-evidence concept (admissibility rules vary by jurisdiction)
- **Alternative terminology:** Custody record; Evidence custody trail
- **Do not treat as equivalent:** Cryptographic hash alone; Automatic court admissibility
- **Review status & version:** 0.3-working-draft — Open for review

### D. Cryptographic and technical terminology

> Important clarification: A valid signature or cryptographic commitment does not independently prove that recorded information is true, complete or legally admissible.

#### Hash

- **Origin classification:** Technical
- **Plain-language definition:** A digital fingerprint calculated from information.
- **Technical precision:** Output of a collision-resistant cryptographic hash function (such as SHA-256) computed over explicitly framed raw or canonical bytes.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-02](specifications/SPEC-02.md), [SPEC-13](specifications/SPEC-13.md)
- **Source / established standard:** Standard cryptographic terminology (FIPS 180-4 / RFC 9162)
- **Alternative terminology:** Digest; Cryptographic fingerprint
- **Do not treat as equivalent:** Digital signature; Encryption; Authentication by itself
- **Review status & version:** 0.3-working-draft — Open for review

#### Cryptographic commitment

- **Origin classification:** Technical
- **Plain-language definition:** A cryptographic value that binds a party or record to specific information, permitting defined verification later.
- **Technical precision:** Domain-separated cryptographic digest or authenticated root binding exact serialized bytes without allowing silent substitution; does not by itself prove truth or completeness.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-02](specifications/SPEC-02.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-08](specifications/SPEC-08.md)
- **Source / established standard:** Standard cryptographic terminology
- **Alternative terminology:** Cryptographic binding; Content commitment
- **Do not treat as equivalent:** Unsigned identifier reference; Proof of truthfulness
- **Review status & version:** 0.3-working-draft — Open for review

#### Digital signature

- **Origin classification:** Technical
- **Plain-language definition:** A cryptographic mechanism for verifying whether specified information was signed using a corresponding key and whether the signed information has changed.
- **Technical precision:** Asymmetric signature (e.g., RFC 8032 PureEdDSA Ed25519, RSA-PSS, ECDSA P-256) verified offline against independently trusted public keys; a shared-secret hash is not a public-key signature.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-03](specifications/SPEC-03.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** Standard cryptographic terminology (RFC 8032)
- **Alternative terminology:** Asymmetric signature; Cryptographic signature
- **Do not treat as equivalent:** Hash-only MAC; Proof of factual truth; Proof of legal admissibility
- **Review status & version:** 0.3-working-draft — Open for review

#### Canonicalization

- **Origin classification:** Technical
- **Plain-language definition:** Converting information into a consistently defined representation for processing and verification.
- **Technical precision:** Deterministic byte serialization (defaulting to RFC 8785 JSON Canonicalization Scheme for new evidence) rejecting duplicate keys, invalid UTF-8 and non-finite numbers before hashing or signing.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-03](specifications/SPEC-03.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** RFC 8785 (JCS)
- **Alternative terminology:** Deterministic serialization; Canonical encoding
- **Do not treat as equivalent:** Arbitrary pretty-printing; Silent schema normalization
- **Review status & version:** 0.3-working-draft — Open for review

#### Merkle tree

- **Origin classification:** Technical
- **Plain-language definition:** A cryptographic structure that supports efficient verification of information within a collection.
- **Technical precision:** Ordered binary hash tree (following RFC 9162 with 0x00 leaf and 0x01 node domain prefixes) summarizing a sequence of committed records under a single root hash.
- **Related specifications:** [SPEC-02](specifications/SPEC-02.md)
- **Source / established standard:** RFC 9162 (Certificate Transparency v2.0)
- **Alternative terminology:** Hash tree; Transparency tree
- **Do not treat as equivalent:** Proof that no events were omitted before logging
- **Review status & version:** 0.3-working-draft — Open for review

#### Inclusion proof

- **Origin classification:** Technical
- **Plain-language definition:** Evidence that a particular item is included in a committed collection.
- **Technical precision:** Logarithmic-size Merkle audit path demonstrating that a specific leaf hash was part of the ordered tree producing an authenticated root.
- **Related specifications:** [SPEC-02](specifications/SPEC-02.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** RFC 9162 §2.1
- **Alternative terminology:** Merkle audit path; Membership proof
- **Do not treat as equivalent:** Consistency proof; Proof of complete event capture
- **Review status & version:** 0.3-working-draft — Open for review

#### Consistency proof

- **Origin classification:** Technical
- **Plain-language definition:** Evidence that a later committed collection preserves the earlier ordered collection as its prefix.
- **Technical precision:** Merkle consistency proof between tree sizes m and n demonstrating append-only prefix preservation between two authenticated checkpoints without proving absence of split views.
- **Related specifications:** [SPEC-02](specifications/SPEC-02.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** RFC 9162 §2.1
- **Alternative terminology:** Append-only proof; Prefix consistency proof
- **Do not treat as equivalent:** Inclusion proof; Full transparency gossip verification
- **Review status & version:** 0.3-working-draft — Open for review

#### Attestation

- **Origin classification:** Technical
- **Plain-language definition:** A statement made by an identified source asserting specified facts or conditions.
- **Technical precision:** Signed, verifier-authenticated assertion binding claimed facts (such as a human review, runtime state or environment property) to specific content, key identity and time validity.
- **Related specifications:** [SPEC-04](specifications/SPEC-04.md), [SPEC-05](specifications/SPEC-05.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** Standard security and assurance terminology
- **Alternative terminology:** Supporting statement; Verified assertion
- **Do not treat as equivalent:** Self-signed unverified claim; Independent audit certification
- **Review status & version:** 0.3-working-draft — Open for review

#### Trust anchor

- **Origin classification:** Technical
- **Plain-language definition:** A predefined source of trust used as a starting point for verification.
- **Technical precision:** Independently established public key, certificate or key-distribution root configured by a verifier outside the untrusted evidence bundle.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-07](specifications/SPEC-07.md)
- **Source / established standard:** Standard PKI and cryptographic verification terminology
- **Alternative terminology:** Pinned verification key; Root of trust
- **Do not treat as equivalent:** Public key embedded inside an untrusted bundle without out-of-band pinning
- **Review status & version:** 0.3-working-draft — Open for review

#### Nonce

- **Origin classification:** Technical
- **Plain-language definition:** A value intended for use once within a defined protocol.
- **Technical precision:** Unique per-key 12-byte value for AES-256-GCM authenticated encryption or single-use protocol challenge value preventing replay and keystream reuse.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-05](specifications/SPEC-05.md)
- **Source / established standard:** Standard cryptographic terminology (NIST SP 800-38D)
- **Alternative terminology:** Number used once; Unique initialization value
- **Do not treat as equivalent:** Secret encryption key; Static salt
- **Review status & version:** 0.3-working-draft — Open for review

#### Schema

- **Origin classification:** Technical
- **Plain-language definition:** A defined structure specifying how information must be represented.
- **Technical precision:** Versioned machine-checkable contract specifying required fields, strict types, numeric bounds, null semantics and permitted extension containers.
- **Related specifications:** [SPEC-03](specifications/SPEC-03.md), [SPEC-12](specifications/SPEC-12.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Standard data engineering terminology
- **Alternative terminology:** Data structure specification; Data model
- **Do not treat as equivalent:** Canonical byte serialization (JCS)
- **Review status & version:** 0.3-working-draft — Open for review

#### Artifact

- **Origin classification:** Adapted
- **Plain-language definition:** A digital item, such as a document, dataset, model or generated output.
- **Technical precision:** Discrete byte sequence or packaged digital object whose digest, release record or bounded provenance indicators may be committed and verified.
- **Related specifications:** [SPEC-09](specifications/SPEC-09.md), [SPEC-13](specifications/SPEC-13.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Digital item; Digital asset
- **Do not treat as equivalent:** Audit event record
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence materialization

- **Origin classification:** AIAES proposed
- **Plain-language definition:** Producing or assembling the supporting information represented by an evidence record or commitment.
- **Technical precision:** Policy-governed transition from minimal or deferred commitments (c0) to assembled or enriched evidence capsules (cC) while preserving original commitments without rewriting history.
- **Related specifications:** [SPEC-08](specifications/SPEC-08.md), [SPEC-10](specifications/SPEC-10.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Assembly of supporting evidence; Deferred evidence capture
- **Do not treat as equivalent:** Retroactive alteration of prior commitments
- **Review status & version:** 0.3-working-draft — Open for review

### E. Audit, legal and assessment terminology

> Proposed AIAES working definitions intended to complement — not replace — established professional audit terminology and statutory definitions.

#### Verification

- **Origin classification:** Established
- **Plain-language definition:** Checking whether specified information satisfies defined verification conditions.
- **Technical precision:** Deterministic evaluation of signatures, commitments, schemas, proofs and package structure against declared verification inputs and trust anchors.
- **Related specifications:** [SPEC-01](specifications/SPEC-01.md), [SPEC-02](specifications/SPEC-02.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Aligned with ISO/IEC and cryptographic assurance terminology
- **Alternative terminology:** Technical checking; Integrity verification
- **Do not treat as equivalent:** Validation; Operational effectiveness; Legal compliance
- **Review status & version:** 0.3-working-draft — Open for review

#### Validation

- **Origin classification:** Established
- **Plain-language definition:** Evaluating whether a method, system or result meets its intended requirements or use.
- **Technical precision:** Substantive testing and evaluation confirming that implementations, schemas, policies and workflows perform appropriately for their intended purpose and risk context.
- **Related specifications:** [SPEC-05](specifications/SPEC-05.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Aligned with ISO/IEC 17000 and systems engineering terminology
- **Alternative terminology:** Fitness-for-purpose evaluation; Technical validation
- **Do not treat as equivalent:** Cryptographic verification alone
- **Review status & version:** 0.3-working-draft — Open for review

#### Conformance

- **Origin classification:** Established
- **Plain-language definition:** Demonstrated satisfaction of applicable technical specification requirements.
- **Technical precision:** Scoped, testable claim backed by positive and negative test results for declared AIAES modules and profiles, reporting failures, skips and boundaries transparently.
- **Related specifications:** [SPEC-11](specifications/SPEC-11.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Aligned with ISO/IEC standards conformance terminology
- **Alternative terminology:** Technical conformance; Specification conformance
- **Do not treat as equivalent:** Legal compliance; Operational assurance; Accredited certification
- **Review status & version:** 0.3-working-draft — Open for review

#### Compliance

- **Origin classification:** Jurisdiction-dependent
- **Plain-language definition:** Satisfaction of applicable legal, regulatory, contractual or organizational obligations.
- **Technical precision:** Legal and organizational determination made by accountable parties, counsel or competent authorities; AIAES technical evidence may inform compliance assessments but never establishes compliance automatically.
- **Related specifications:** [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Established legal and governance terminology
- **Alternative terminology:** Regulatory compliance; Legal adherence
- **Do not treat as equivalent:** Technical conformance; Valid audit package
- **Review status & version:** 0.3-working-draft — Open for review

#### Assurance

- **Origin classification:** Established
- **Plain-language definition:** A degree of confidence supported by evidence and an appropriate assessment process.
- **Technical precision:** Bounded conclusion grounded in verified evidence, declared scope, assessment methodology and explicit disclosure of gaps and limitations.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** Aligned with established audit and assurance frameworks
- **Alternative terminology:** Bounded assurance; Evidence-backed confidence
- **Do not treat as equivalent:** Absolute certainty; Guarantee of AI safety or fairness
- **Review status & version:** 0.3-working-draft — Open for review

#### Audit

- **Origin classification:** Established
- **Plain-language definition:** A structured evaluation of evidence against defined criteria.
- **Technical precision:** Systematic, independent examination of technical evidence, organizational controls and operational context performed by qualified assessors under defined scope.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Aligned with ISO 19011 and professional audit standards
- **Alternative terminology:** Independent assessment; Conformity audit
- **Do not treat as equivalent:** Automated log export; Self-attestation
- **Review status & version:** 0.3-working-draft — Open for review

#### Independent verification

- **Origin classification:** Adapted
- **Plain-language definition:** Verification performed without relying solely on the originating system's unsupported assertions.
- **Technical precision:** Offline or external checking of portable evidence packages using independently maintained trust anchors, schemas and verifier software without requiring access to private signing keys.
- **Related specifications:** [SPEC-06](specifications/SPEC-06.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Offline verification; Third-party verification
- **Do not treat as equivalent:** Vendor dashboard checkmark; Full substantive audit
- **Review status & version:** 0.3-working-draft — Open for review

#### Audit finding

- **Origin classification:** Established
- **Plain-language definition:** A documented assessment conclusion based on evidence and applicable criteria.
- **Technical precision:** Structured assessor output linking evaluated criteria, supporting or contradictory evidence references, gaps and limitations (e.g., mapped toward NIST OSCAL Assessment Results).
- **Related specifications:** [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Aligned with ISO 19011 and NIST OSCAL Assessment Results model
- **Alternative terminology:** Assessment finding; Audit conclusion
- **Do not treat as equivalent:** Governance decision; Raw system event
- **Review status & version:** 0.3-working-draft — Open for review

#### Assessment scope

- **Origin classification:** Established
- **Plain-language definition:** The systems, activities, conditions and periods included in an evaluation.
- **Technical precision:** Explicitly bounded coverage declaration specifying included modules, AI systems, time windows, environments and exclusions so claims cannot be overgeneralized.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Established audit terminology
- **Alternative terminology:** Audit scope; Evaluation boundary
- **Do not treat as equivalent:** Enterprise-wide certification
- **Review status & version:** 0.3-working-draft — Open for review

#### Control effectiveness

- **Origin classification:** Established
- **Plain-language definition:** The extent to which a control achieves its intended purpose in practice.
- **Technical precision:** Operational assessment determination requiring independent evaluation of real-world design, execution, reviewer competence and bypass resistance — not proved by record integrity alone.
- **Related specifications:** [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Established internal audit and risk management terminology
- **Alternative terminology:** Operational effectiveness
- **Do not treat as equivalent:** Control design documentation; Cryptographic verification pass
- **Review status & version:** 0.3-working-draft — Open for review

#### Interoperability

- **Origin classification:** Established
- **Plain-language definition:** The ability of different systems to exchange and correctly interpret information under compatible specifications.
- **Technical precision:** Cross-language, cross-vendor consistency demonstrated when independent implementations produce and verify identical canonical bytes, proofs and audit packages.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-12](specifications/SPEC-12.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** Standard technical interoperability terminology
- **Alternative terminology:** Cross-implementation portability
- **Do not treat as equivalent:** Single-vendor compatibility
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence gap

- **Origin classification:** AIAES proposed
- **Plain-language definition:** Missing, unavailable, insufficient or unverifiable evidence relevant to an assessment.
- **Technical precision:** Explicitly surfaced deficiency — such as missing upstream lineage, unverified trust anchors, source reconciliation outage or skipped conformance check — that bounds allowable conclusions.
- **Related specifications:** [SPEC-06](specifications/SPEC-06.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-14](specifications/SPEC-14.md)
- **Source / established standard:** AIAES working definition
- **Alternative terminology:** Assurance limitation; Missing evidence condition
- **Do not treat as equivalent:** Silent pass; Implicit compliance
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence sufficiency

- **Origin classification:** Established
- **Plain-language definition:** Whether the quantity and scope of available evidence are adequate to support an audit finding or conclusion.
- **Technical precision:** Professional assessment judgment evaluating coverage, sampling, corroboration and gaps; an item of evidence can have verified cryptographic integrity and still be insufficient to support an audit conclusion.
- **Related specifications:** [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md), [SPEC-12](specifications/SPEC-12.md)
- **Source / established standard:** Established professional auditing terminology (e.g., ISA / IAASB / ISO 19011 concepts)
- **Alternative terminology:** Sufficient appropriate audit evidence
- **Do not treat as equivalent:** Evidence integrity; Valid digital signature
- **Review status & version:** 0.3-working-draft — Open for review

#### Evidence reliability

- **Origin classification:** Established
- **Plain-language definition:** The degree to which evidence can be trusted based on its origin, integrity, independence, and the controls surrounding its creation.
- **Technical precision:** Assessment quality evaluating whether evidence came from independent, authenticated sources under intact custody controls rather than uncorroborated self-assertions.
- **Related specifications:** [SPEC-06](specifications/SPEC-06.md), [SPEC-07](specifications/SPEC-07.md), [SPEC-11](specifications/SPEC-11.md)
- **Source / established standard:** Established professional auditing terminology
- **Alternative terminology:** Evidence trustworthiness; Source reliability
- **Do not treat as equivalent:** Evidence integrity alone; Absolute factual certainty
- **Review status & version:** 0.3-working-draft — Open for review

## Plain-language website wording guide

The public website uses plain-language phrasing where helpful for non-technical readers while retaining exact technical distinctions inside `specifications/SPEC-01.md`–`SPEC-14.md`.

| Technical terminology | Preferred website wording |
|---|---|
| Evidence contract | Evidence requirements |
| Cryptographic contract | Cryptographic requirements |
| Trust contract | Trust and verification requirements |
| Freshness | Recency or time validity, depending on the context |
| Policy-to-proof | From policy to verifiable evidence |
| Policy predicate | Policy evaluation result |
| Attestation | Supporting statement or verified assertion, where appropriate |
| Canonical request commitment | Cryptographic binding to the specific request |
| Atomic consumption | Single-use authorization enforced as one indivisible operation |
| Durable intent | A record of intended execution preserved before the action proceeds |
| Downstream reconciliation | Comparison of authorized actions with actual results |
| Evidence fidelity | Level of evidence detail |
| Evidence materialization | Assembly of supporting evidence |
| Bounded claims | Conclusions with defined limitations |
| Wire format | Data exchange format |
| Negative test vectors | Tests designed to confirm that invalid inputs or prohibited actions are rejected |
| Concurrency | Simultaneous activity |
| Release gate | Requirements that must be completed before release |
| Ratification | Formal approval |
| Crosswalk | Mapping between requirements |
| Candidate normative criteria | Proposed mandatory requirements |
| Controlled terminology register | Shared terminology register |
| Verify committed bytes | Verify that recorded information has not changed relative to its cryptographic reference |
| Specification hardening | Technical refinement and validation |
| Regulatory interoperability | Evidence exchange and regulatory alignment |
| Seven frameworks mapped | Seven regulatory, standards and technical references mapped |

## Three-level communication architecture

- **Level 1 — Common understanding** (*Executives, legal professionals and the general public*): What is AIAES?; Why might it be needed?; What problem does it address?; What can it help establish?.
- **Level 2 — Professional application** (*Auditors, governance professionals and risk specialists*): Evidence requirements; Regulatory relationships; Audit methodology; Control evaluation and limitations.
- **Level 3 — Technical implementation** (*Engineers, security researchers and independent implementers*): Technical specifications; Cryptographic mechanisms; Data exchange formats; Validation procedures and conformance testing.

## Evidence, assessment, and legal compliance

| Level | Responsibility |
|---|---|
| **Legal and regulatory obligations** | Establish applicable obligations and restrictions |
| **Governance and management standards** | Establish organizational management and risk practices |
| **Organizational policies** | Define internal authority, responsibilities and controls |
| **Technical implementation** | Apply controls to systems and activities |
| **AIAES — proposed** | Define common requirements for recording, preserving, exchanging and verifying evidence |
| **Independent assessment** | Evaluate evidence and determine supported findings |
| **Legal and regulatory determination** | Interpret applicable obligations and determine the legal significance of findings |

AIAES can help provide information that supports assessments at several of these levels. It does not itself make the legal determination.
