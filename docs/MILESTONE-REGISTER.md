# Milestone register

Status: proposed; M0 must be accepted before any implementation milestone is released.

| Milestone | Objective | Dependencies | Exit evidence | Status |
|---|---|---|---|---|
| M0 Governance & project controls | Provision GitHub tracker and approve charter, templates, gates and serial process | Owner decisions confirmed | Issues enabled, Project v2 board verified, project docs/ADR/issue templates present, M0 acceptance record | In progress — [Project #1](https://github.com/users/mindfox/projects/1) created and configured; [Issue #2](https://github.com/mindfox/garlic-llm/issues/2) added. Templates, hierarchy, views, workflow validation and acceptance packet remain.
| M1 Reproducible baseline | Build exact upstream-aligned baseline | M0 | Reproducible build, host test report, PKG SHA-256, real PS4 launch/health evidence, toolchain record | Not started |
| M2 Profile startup prototype | Demonstrate voice and speech-disabled/max-context startup profiles | M1; upstream architecture coordination | One PKG; both profiles launch; real memory allocations and actual context measured; speech works in voice profile | Not started |
| M3 Model/context integration | Integrate accepted model directory, model switching and context capability | M2; PR #24/#25 reconciliation | Qwen/Maple tests, validated shader/cache dimensions, memory and real long-context evidence | Not started |
| M4 Cluster execution roles | Integrate cluster head/worker as explicit startup roles | M3; maintainer alignment on PR #21 | Two-console 9B equivalence test, connection recovery evidence, per-node logs and resource measurements | Not started |
| M5 Unified integration and regression | Validate supported profile/model/role combinations as one maintainable app | M2-M4 | Compatibility matrix, repeated startup/shutdown, regression suite and real-device acceptance | Not started |
| M6 Upstream contribution | Submit only useful non-duplicate contributions | M5 or independently accepted narrow contribution; maintainer coordination | Focused upstream PR(s), evidence packet, feedback addressed, merge state recorded | Not started |

## Milestone rules
- A milestone is not active until its predecessor dependencies are Accepted.
- An independently useful research task may run ahead as read-only research, but does not authorize implementation or skip a gate.
- M2 does not require dynamic SPRX modules. Startup profiles are the first experiment.
- Dynamic module loading/unloading remains a separate research backlog item and may become a later milestone only after evidence supports it.
- M4 cluster work is gated by real multi-console access and maintainer direction.
- If upstream merges one of the relevant PRs, refresh this register and reduce/replan scope before continuing.

## Acceptance packet
For every milestone, attach exact issue/PR references, source HEAD, package hash (if any), test commands/results, hardware/firmware, failed cases, residual risks, self-review and resource cleanup evidence.
