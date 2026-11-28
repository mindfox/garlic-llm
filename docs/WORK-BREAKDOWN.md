# Work breakdown structure

Status: proposed execution baseline. Task identifiers below are stable planning IDs. GitHub Issues are enabled; corresponding issue numbers are assigned during tracker population. Do not create execution branches from these IDs alone; each task must pass DoR and be represented by a GitHub Issue.

## M0 — Governance and project controls

**Exit:** GitHub Issues enabled; one GitHub Projects v2 board created and linked; governance documents/issue template/fields/statuses are verified; M0 acceptance packet recorded.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M0-T01 | Verify fork settings, permissions, project owner and current GitHub issue/project state | None | Exact repo/settings evidence; no settings changed without authorized setup procedure | **Provisioning checkpoint open** — Issues enabled, runner identity/admin verified, Projects v2 authorization resolved; remaining tracker provisioning is tracked in [Issue #2](https://github.com/mindfox/garlic-llm/issues/2)
| M0-T02 | Enable GitHub Issues on the fork | M0-T01 | Repository API confirms `has_issues=true` | **Accepted** — verified via GitHub API after authenticated `gh` PATCH.
| M0-T03 | Create GitHub Projects v2 board `Garlic LLM Engineering` and link fork | M0-T02 | Project URL/id, owner and linked repository verified | **Accepted** — [Project #1](https://github.com/users/mindfox/projects/1), linked repository verified.
| M0-T04 | Configure fields, statuses, views and automation-free defaults | M0-T03 | Board schema matches PROJECT-GOVERNANCE.md; no unapproved auto-actions | **Partially complete** — four custom fields and seven Status options configured; views/default automation still need verification.
| M0-T05 | Install/verify Issue templates and PR template | M0-T02 | GitHub renders templates; required sections present |
| M0-T06 | Populate milestone Issues and task hierarchy | M0-T04, M0-T05 | All M0-M6 milestones and initial task tree linked; dependencies visible |
| M0-T07 | Validate serial branch process, DoR/DoD and handoff templates | M0-T01..T06 | Dry-run against one non-implementation governance task; no branch creation |
| M0-T08 | Produce and accept M0 governance packet | M0-T01..T07 | Owner decision trace, board URL, templates, status and risks linked; milestone marked Accepted |

## M1 — Reproducible baseline

**Exit:** exact baseline source builds repeatably, resulting PKG launches on a real PS4, baseline behavior and resource metrics recorded.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M1-T01 | Repair dedicated Garlic runner image cache permissions | M0 | Unprivileged Zig smoke test passes |
| M1-T02 | Register isolated repo-scoped runner | M1-T01 | Runner online only in mindfox/garlic-llm with all required labels |
| M1-T03 | Pin baseline source/toolchain and reproduce host test baseline | M1-T02 | Commands, versions, source SHA and exact test results retained |
| M1-T04 | Cross-compile and package pristine upstream baseline | M1-T03 | PKG created, SHA-256 recorded, repeatable build |
| M1-T05 | Install and launch baseline on real GoldHEN PS4 | M1-T04 | Model/firmware/GoldHEN/package identity and launch logs recorded |
| M1-T06 | Record baseline chat/API/speech behavior and memory/performance | M1-T05 | Baseline report with measured metrics and known defects |

## M2 — Startup profile prototype

**Exit:** a single Garlic PKG supports startup selection of at least voice and speech-disabled/max-context profiles; both are hardware-validated.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M2-T01 | Inventory ownership/lifetime of LLM, Parakeet, T3, S3Gen and scratch/context allocations | M1 | Allocation map and teardown dependency graph reviewed |
| M2-T02 | Define profile schema, supported combinations and resource invariants | M2-T01 | ADR and profile matrix specify defaults, invalid combinations and fallback |
| M2-T03 | Implement profile parsing/validation and startup selection | M2-T02 | Host tests cover valid/invalid profiles and backward-compatible defaults |
| M2-T04 | Gate speech initialization and UI/API capabilities by profile | M2-T03 | Speech-off does not initialize Parakeet/T3/S3 resources; feature availability accurate |
| M2-T05 | Build voice profile PKG and validate on-console STT/TTS | M2-T04 | Real dictation and generated speech pass; memory measurements recorded |
| M2-T06 | Build speech-disabled/max-context profile PKG | M2-T04 | Speech model/work buffers absent; target context allocation validated |
| M2-T07 | Measure memory and verify long-context behavior on PS4 | M2-T05, M2-T06 | Actual available memory, max context and prompt beyond old limit recorded; no OOM/crash |
| M2-T08 | M2 acceptance packet and regression | M2-T01..T07 | Both profiles pass; limitations and resource trade-offs documented |

## M3 — Model and context integration

**Exit:** agreed model directory/hot-swap/context features operate on the profile-aware engine and pass hardware validation.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M3-T01 | Compare PR #24 and #25 engine/model/shader changes at exact heads | M2 accepted | Conflict map and accepted source provenance recorded |
| M3-T02 | Port model directory/manifest handling selectively | M3-T01 | Host model-manifest tests and compatibility behavior pass |
| M3-T03 | Port model unload/switch lifecycle using validated ownership | M3-T02 | Repeated model switching without leaks, stale pointers or lost memory |
| M3-T04 | Port context/cache changes and shader dimensions | M3-T01 | Host/static checks confirm coherent limits; no unsupported context claim |
| M3-T05 | Validate each model/profile/context tuple on hardware | M3-T03, M3-T04 | Tested compatibility matrix with memory and throughput evidence |
| M3-T06 | M3 acceptance packet | M3-T01..T05 | All supported tuples pass; unsupported tuples rejected cleanly |

## M4 — Cluster execution roles

**Exit:** a supported cluster-head/worker profile operates across two real consoles and matches single-console reference output.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M4-T01 | Review cluster architecture/protocol and maintainer direction | M3 accepted | Risks, supported topology and non-goals documented |
| M4-T02 | Host-test shard format/protocol/planner and failure cases | M4-T01 | Existing and added tests pass |
| M4-T03 | Integrate cluster head/worker startup role | M4-T02 | Non-cluster standalone path remains unchanged |
| M4-T04 | Cross-build and deploy test packages/shards to two consoles | M4-T03 | Both nodes initialize with verified shard identity |
| M4-T05 | Run two-console 9B equivalence and disconnect tests | M4-T04 | Greedy outputs match reference; per-node logs, metrics and failure behavior recorded |
| M4-T06 | M4 acceptance packet | M4-T01..T05 | Real hardware gate passes; limitations recorded |

## M5 — Unified integration and regression

**Exit:** one documented profile/model/role matrix works with repeatable resource lifecycle and no critical regressions.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M5-T01 | Build complete supported-configuration matrix | M2-M4 | Every supported/unsupported combination explicit |
| M5-T02 | Add regression tests for profile/model/role transitions | M5-T01 | Automated tests pass |
| M5-T03 | Repeated startup/shutdown/switch and memory stability tests | M5-T02 | No progressive memory loss, stale allocation, deadlock or crash |
| M5-T04 | Network/API/client/audio compatibility regression | M5-T02 | Existing client behavior documented and tests pass |
| M5-T05 | Documentation, install/upgrade/recovery guide | M5-T01..T04 | Fresh contributor can reproduce supported configurations |
| M5-T06 | M5 release-candidate acceptance packet | M5-T01..T05 | Full hardware and regression evidence; known limitations and rollback |

## M6 — Upstream contribution

**Exit:** maintainer-aligned contribution(s) have been submitted, feedback addressed and merge/rejection/deferral recorded.

| Task ID | Deliverable | Dependencies | Acceptance |
|---|---|---|---|
| M6-T01 | Recheck upstream main, issues, PRs and discussions | Can begin after M0; repeat before submission | Exact check timestamp/SHA and duplicate-work matrix |
| M6-T02 | Agree contribution scope with maintainer where overlap exists | M6-T01 | Maintainer direction captured; no parallel implementation |
| M6-T03 | Prepare focused PR from Mindfox fork | M6-T02 and relevant accepted milestone(s) | Narrow diff, tests, rationale, licenses and evidence |
| M6-T04 | Address review feedback on same branch | M6-T03 | All review threads resolved or explicitly deferred |
| M6-T05 | Record upstream outcome and synchronize fork | M6-T04 | Merge/rejection/deferral recorded; fork comparison verified; branch cleaned under policy |

## Global rules

- Serial implementation: only one task from any milestone may be In progress in a working branch at a time.
- Dependencies are hard gates; downstream tasks stay Backlog/Blocked until prerequisites are Accepted.
- Read-only research tasks may run independently and do not count as implementation.
- Dynamic SPRX loading/unloading remains a separate research backlog item; it is not required for M2 startup profiles.
- If upstream changes, re-evaluate overlapping tasks before proceeding.
