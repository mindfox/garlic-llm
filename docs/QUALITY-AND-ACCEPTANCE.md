# Quality and acceptance standard

## Evidence levels
E0 — static review/source inspection.
E1 — automated host/unit tests.
E2 — cross-compilation for PS4.
E3 — valid PKG produced and hash recorded.
E4 — real PS4 launch and functional test (record model, firmware and conditions).
E5 — repeatability, stress, failure recovery and multi-console integration.

A criterion must state the minimum evidence level. Higher levels do not automatically prove unrelated lower-level requirements.

## General acceptance checklist
- [ ] Exact scope matches the Issue and approved design.
- [ ] Upstream overlap was rechecked at implementation start and before PR submission.
- [ ] No unrelated files or scope creep in the diff.
- [ ] Applicable tests ran against exact HEAD and outputs are retained.
- [ ] Build/package artifacts are attributable to exact source and toolchain SHAs.
- [ ] Real hardware behavior is tested when claimed.
- [ ] API/schema compatibility and failure semantics are documented.
- [ ] Resource ownership, memory allocation and shutdown paths are checked.
- [ ] Security/authentication and licensing implications reviewed.
- [ ] Critical implementer SELF-REVIEW completed and disclosed.
- [ ] Documentation and handoff updated.
- [ ] Temporary resources reconciled and cleanup verified.
- [ ] Residual limitations and untested behavior stated honestly.

## PS4-specific validation
Always record console model (Base/Slim/Pro), firmware, GoldHEN version where applicable, package SHA-256, model/quantization, context configuration, direct/flexible memory before/after, tokens/s, crash/restart observations, and whether testing was single-console or multi-console.

## Failure handling
A failed criterion blocks acceptance. Record exact failing evidence, preserve logs/artifacts, classify severity, create a bounded defect issue and re-run the invalidated gates after repair. Do not hide failures by narrowing the test set without a documented decision.
