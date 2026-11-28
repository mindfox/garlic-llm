# Garlic LLM — upstream contribution plan

## Objective

Help the original developer improve Garlic LLM, contributing useful and reviewable changes back to `leonardo-alegria/garlic-llm`. The Mindfox fork is a contribution workspace, not a parallel product.

The intended result remains a foreground PS4 application exposing inference and speech functionality to LAN clients. **Headless operation is explicitly out of scope.** Do not assume unrelated workloads can run during inference. Preserve the native GPU engine and serialize LLM/STT/TTS according to real GPU/context/memory scheduling.

## Authority and non-goals

- Upstream repository is authoritative for product direction, accepted implementation and releases.
- Keep fork `main` synchronized with upstream `main`; one short-lived feature branch per contribution.
- Submit useful code/tests/docs as PRs from this fork to the original repository.
- Do not create parallel implementations, merge other contributors' PRs, change upstream settings or publish packages without appropriate acceptance.
- Tool calls are proposals for trusted client software to execute; the PS4 must not execute arbitrary model-generated commands.

## Baseline and active upstream work — checked 2026-11-28

Fork and upstream main are identical at `e8263d9cea086297d826092b668d5c86a89a793a`; stable main is v1.20. The maintainer withdrew v1.21 after users reported CE-41839-5 startup failures across multiple PS4/FW/GoldHEN combinations.

**Three open upstream PRs target the same v1.20 base. Treat this as an upstream integration decision, not three independent feature branches to combine locally.**

### PR #21 — DarkGarlic cluster 2x
[PR #21](https://github.com/leonardo-alegria/garlic-llm/pull/21), head `bemor187/garlic-llm:darkgarlic-cluster-2x`, 50 files, 18 commits. Adds an abliterated 9B package/branding and a two-console cluster protocol/profile, Qwen3.5-14B 2x plan and related API/engine/UI changes. It overlaps #24 in 15 files and #25 in 9. One non-maintainer approval is present; no exact-head CI checks were found. This is a separate multi-console architecture; do not assume it is part of our single-console scope.

### PR #24 — Agent-ready API, Maple, task queue and TTS
[PR #24](https://github.com/leonardo-alegria/garlic-llm/pull/24), head `DJTOMATO/garlic-llm:feat/v120-agent-maple-tasks-audio`, 47 files, six commits, +10,003/-335. Adds tool calling, queue/disconnect handling, durable tasks, prompt cache, Maple 20B MoE, model selection, Chatterbox TTS/audio and tests. Author reports 557/557 host tests and 10 live PS4 passes; these have not been independently reproduced. No reviews, discussion comments or exact-head CI checks were found in the current review. The API still occupies the foreground UI and documentation says API requests clear visible chat. API key is optional unless `/data/garlic_api_key.txt` is present.

### PR #25 — model directory, hot swap and 32K context
[PR #25](https://github.com/leonardo-alegria/garlic-llm/pull/25), head `Zeepyro/garlic-llm:modeldir-32k-20261127`, 19 files, one commit, +6,553/-5,012. Adds model manifest/directory, hot swap, persistent API context and 32K context. Author reports 10/10 hardware tests and a 21.6K-token needle test; not independently reproduced. Critically, it explicitly removes voice/dictation/TTS and reallocates resources.

### Overlap and decision gate

Pairwise file overlap: #21/#24 = 15; #21/#25 = 9; #24/#25 = 8. All three modify `README.md`, `chat/api.c`, `chat/api_run.inc`, `chat/engine.c`, `chat/engine.h`, `chat/engine_spec.inc`, `chat/main.c`, and `chat/ui.c`.

The directions conflict: #24 adds tool/agent APIs, TTS/audio, Maple and queues; #25 removes speech for a stripped multi-model/32K server; #21 introduces multi-console clustering and DarkGarlic packaging. **Do not cherry-pick, merge or duplicate any of this.** Ask the maintainer what should compose, what should be a separate build/variant, and the intended merge sequence.

## Community signals and candidate contribution opportunities

- [Issue #26](https://github.com/leonardo-alegria/garlic-llm/issues/26): new firsthand compatibility report on two base PS4 models, FW 14.02, GoldHEN 2.4b18.14 and OpenWebUI API use.
- [Issue #18](https://github.com/leonardo-alegria/garlic-llm/issues/18): unresolved CraftAnything 0.6.1 error, `400: The body must be a JSON object`; exact failing request body is missing. Candidate for a minimal client-request reproduction/regression test.
- [Issue #15](https://github.com/leonardo-alegria/garlic-llm/issues/15): Arabic UI now reported working, but latest user still cannot find Arabic voice recognition after trying a fixed 1.21 package. Candidate real-device STT validation; distinguish Arabic UI, dictation and TTS.
- [Issue #17](https://github.com/leonardo-alegria/garlic-llm/issues/17): Maple coding-agent workflow; developer explicitly asked for Maple engine/models as a focused PR. #24 includes Maple within a much broader change set. Coordinate, do not reimplement.
- [Issue #23](https://github.com/leonardo-alegria/garlic-llm/issues/23): community Android client [GarlicChat](https://github.com/OliverStanse/GarlicChat), tested by author on Android 17 and PS4 Pro.
- [Issue #10](https://github.com/leonardo-alegria/garlic-llm/issues/10): adjacent JUPI/Linux Vulkan/LLVM GCN collaboration with an offer of ISA dumps and benchmark evidence.
- [Issue #20](https://github.com/leonardo-alegria/garlic-llm/issues/20): multiple 1.21 startup failures; main has reverted to 1.20.
- [Issue #16](https://github.com/leonardo-alegria/garlic-llm/issues/16): alternative model conversion already answered by maintainer; #24/#25 cover model selection.

External Reddit evidence:
- [r/ps4homebrew project thread](https://www.reddit.com/r/ps4homebrew/comments/1xtuwkf/qwen_35_9_billion_parameters_on_the_ps4_100_local/): users requested an OpenAI endpoint; the developer later announced v1.20 support and a user confirmed OpenWebUI use.
- [r/Qwen_AI developer thread](https://www.reddit.com/r/Qwen_AI/comments/1xu00nd/qwen359b_running_on_a_ps4s_gpu_offline_using_its/): contains PS4 Pro questions, API request and user-confirmed OpenWebUI test; one user noted the `/think` token did not work through OpenWebUI.

## Phases and acceptance

### C0 — Upstream coordination (first)
Re-check main, open PRs, issues, maintainer feedback and exact-head tests. Prepare a neutral technical review of #21/#24/#25 overlaps, speech-resource trade-offs, visible-chat behavior, auth defaults and client compatibility. Ask the maintainer which direction is authoritative and whether focused complementary test work would help. Do not push to other contributors' branches.

### C1 — Reproducible build
After the isolated runner image passes its unprivileged smoke test and the repo-scoped runner is online, pin source/tool versions, reproduce host tests and Linux PKG build, then validate a test PKG on real GoldHEN PS4. Record hashes/device/firmware/logs.

### C2 — Chat/client compatibility (only with maintainer alignment)
Potential focused testing: reproduce CraftAnything #18 using its actual request payload; validate OpenWebUI per #26 and Reddit reports; verify streaming, tool call round-trips, context/history behavior and busy/cancel handling against whichever upstream API changes are accepted.

### C3 — Tool calling
Expected to be covered by #24 or its successor. Do not implement independently. Validate the accepted interface with a separate trusted client; PS4 emits call proposals only.

### C4 — Speech
Preserve Parakeet and Chatterbox only if that is the maintainer's chosen architecture. Confirm whether the Arabic dictation report (#15) is a real regression. An OpenAI-compatible STT transcription endpoint is a candidate gap in stable v1.20 and the listed scope of #24, but #25 removes speech entirely. Search all relevant upstream work and obtain maintainer direction before implementing.

### C5 — Upstream contribution
One small, independently reviewable change at a time. Add regression tests/docs. Separate host test, cross-build, PKG and real-console evidence. Submit a PR from our fork to upstream main. Upstream merge is the acceptance event.

## Monitoring and repository hygiene

The enabled hourly Garlic LLM Upstream Watch is read-only and covers GitHub issues/PRs/reviews/comments, main commits/tags/releases, Discussions if enabled, and public Reddit/forums/Hugging Face posts relevant to Garlic LLM. It reports only meaningful new activity with permalinks; no automatic comments or code changes. Always perform direct source/PR synchronization before implementation and again before PR submission.

Maintain one `docs/UPSTREAM-STATUS.md` ledger. One short-lived task branch at a time; no abandoned workflows or redundant documentation. Preserve PR/review history and use merge commits and deliberate exact branch cleanup under GIT-HISTORY-001.

## Explicit runtime decision

No headless mode. Garlic remains an interactive foreground PS4 application. The API is a network interface to that running app, not a separate inference daemon. LLM/STT/TTS share GPU, context and memory; do not promise independent concurrent workloads.
