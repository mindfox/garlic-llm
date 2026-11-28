# Garlic LLM — upstream contribution plan

## Objective

Help the original developer improve Garlic LLM, contributing useful and reviewable changes back to `leonardo-alegria/garlic-llm`. The Mindfox fork is a contribution workspace, not a parallel product.

The desired outcome is a foreground PS4 application that exposes its existing inference and speech capabilities over an authenticated LAN API. **Headless operation is explicitly out of scope.** Do not assume unrelated workloads can run while the PS4 is doing inference. Preserve the native GPU engine and serialize inference/audio according to its actual memory/GPU scheduling.

## Authority and non-goals

- Upstream `leonardo-alegria/garlic-llm` is authoritative for product direction, implementation and releases.
- Keep fork `main` synchronized with upstream `main`. Develop one short-lived feature branch at a time.
- Submit actual code/test/documentation contributions as PRs from `mindfox/garlic-llm` to the original developer's `main`.
- Do not create a competing API, reimplement work already in upstream PRs, change upstream settings, merge another contributor's PR, or publish packages without the appropriate maintainer/owner acceptance.
- Tool calls are structured proposals for trusted client software to execute; the PS4 does not execute arbitrary model-generated commands.

## Current baseline and upstream work — checked 2026-11-28

Fork main and upstream main were identical at `e8263d9cea086297d826092b668d5c86a89a793a`, ahead 0 / behind 0. Stable v1.20 already contains a foreground-enabled OpenAI-compatible chat/SSE API.

Two external contributions are open and require coordination:

### Upstream PR #24
[Agent-Ready API, 2-Slot Prompt Caching, Maple 20B, Live Model Switcher, Durable Task Queue and TTS Audio](https://github.com/leonardo-alegria/garlic-llm/pull/24)

- Author/head: `DJTOMATO/garlic-llm:feat/v120-agent-maple-tasks-audio`
- Base: stable v1.20 commit `e8263d9`
- Scope: tool calling (`tools`, `tool_choice`, `tool_calls`, `role: tool`), queue/concurrency/disconnect changes, durable task queue, prompt caching, Chatterbox TTS `/v1/audio/speech` and voices, chat audio output, model switching, Maple engine and extensive tests.
- Diff: about 47 files, overlapping core API, engine, UI and model files.
- Author reports 557/557 host C checks and a live PS4 test script with 10 passes. These are author-reported results; we have not independently reproduced them.
- The PR continues to describe one generation at a time and a busy foreground chat screen. Its README says the visible console conversation is cleared by an API request. This is a UX/design question, not assumed fixed.
- The upstream API key is optional if `/data/garlic_api_key.txt` is absent. Review the threat model and discuss safer defaults with the maintainer; do not silently fork the auth contract.

### Upstream PR #25
[Model directory, hot swap, live context and 32K changes](https://github.com/leonardo-alegria/garlic-llm/pull/25)

- Author/head: `Zeepyro/garlic-llm:modeldir-32k-20261127`
- Base: the same stable v1.20 commit `e8263d9`
- Author describes a stripped multi-model API build, model directory/manifest, boot model selection, live hot-swap, persistent API conversation and 32K context; author reports 10/10 hardware feature tests and a 21.6K-token needle test. These results are author-reported and not independently reproduced.
- Critically, the PR explicitly removes the voice/dictation/TTS subsystem and reallocates GPU/model resources. This conflicts with #24's TTS/audio features and with our interest in retaining bundled speech capabilities.
- It overlaps #24 in `chat/api.c`, `chat/api_run.inc`, `chat/engine.c`, `chat/engine.h`, `chat/main.c`, `chat/ui.c` and model/kernel code. Both PRs target the same base, so their changes cannot be assumed to compose.

**Decision:** do not cherry-pick, merge or reimplement either PR. First review exact diffs/tests and ask the maintainer how the two product directions should be reconciled. The developer owns merge order and scope.

### Candidate gap: STT HTTP endpoint

The stable v1.20 source has bundled Parakeet-based on-console dictation, but the inspected OpenAI API endpoints did not include an audio transcription route. PR #24 adds TTS, not an STT endpoint; PR #25 removes the speech/dictation subsystem. This is only a *candidate gap*. Before proposing it, search every relevant upstream open PR, issue and branch, verify Parakeet's actual inference/preprocessing ownership, and agree with the maintainer on preserving STT. Do not start implementation while the conflict above remains unresolved.

## Contribution phases and acceptance

### C0 — Upstream coordination and review (first)
1. Re-check upstream main, PR #24, PR #25, issues, comments and CI.
2. Review their changed-file overlap and tests; distinguish author-reported tests from independently verified evidence.
3. Prepare a neutral maintainer-facing review: shared-file conflict, speech-subsystem trade-off, API conversation/UI behavior, auth defaults and real-device reproducibility.
4. Ask the maintainer which direction should be authoritative and whether a focused complementary task would help. Do not push changes to their branches.
5. Choose one small contribution only after the maintainer's direction is clear.

### C1 — Reproducible build and baseline
1. Use the dedicated repository-scoped `garlic-llm-ci-01` runner after its toolchain/image is built and verified.
2. Pin the source SHA and OpenOrbis/Zig versions; run existing host tests and Linux package build.
3. Verify a test PKG launches on a real GoldHEN PS4 before calling the build gate complete.
4. Record the actual device, firmware, package digest, logs and measured behavior.

### C2 — Chat/API improvements (only where upstream has an agreed gap)
Validate chat completions, streaming, error handling, request queue/backpressure, cancellation, API key handling and the foreground chat UX. Reuse upstream's accepted design, not a parallel API. One active GPU inference task is the default unless actual hardware testing proves safe alternatives.

### C3 — Tool calling (expected upstream coverage in #24)
Do not implement from scratch if #24 or its successor is merged. Verify the merged API contract and round-trip tool execution with a separate trusted client. The PS4 only emits tool-call proposals.

### C4 — Speech (maintainer decision required)
Preserve existing Chatterbox TTS and Parakeet STT if that is the chosen product direction. Reuse model/assets and internal processing. Propose an STT endpoint only after confirming no upstream work already covers it. LLM, STT and TTS must respect shared GPU/context/workspace scheduling; no concurrent inference promises.

### C5 — Real device acceptance and upstream PR
A contribution must include relevant host tests, cross-compile/package evidence, and real PS4 tests when behavior is hardware-dependent. Open one clear PR to `leonardo-alegria/garlic-llm:main`, with rationale, scope, compatibility, test commands/results, known limitations and maintainer review notes. The upstream merge—not our fork branch—is acceptance.

## Repository hygiene and documentation

- Keep one working branch per task, with one owner and one upstream PR.
- Do not accumulate runner workflows, build scripts, experimental branches, local model weights, secrets or duplicate docs.
- Maintain `docs/UPSTREAM-STATUS.md` as a single synchronization/overlap ledger and `docs/UPSTREAM-CONTRIBUTION.md` as the standard contribution process.
- Write a concise feature document alongside every material API or runtime change: what, how, why, contract, constraints, tests and limitations.
- Use merge commits and preserve PR/issue/review history under GIT-HISTORY-001. After upstream merges, fast-forward fork main and retire only the exact fully integrated feature branch after checking dependencies.
- Keep fork-only governance/build documentation out of upstream PRs unless the original maintainer explicitly wants it.

## Explicit runtime decision

No headless mode. Garlic remains an interactive foreground PS4 app. The API is a network interface to that running application, not a separate server daemon. The same GPU, memory and audio resources are shared; no assumption that another model or substantial workload can execute alongside inference.
