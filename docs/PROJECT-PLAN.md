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


## Profile-based integration experiment — owner-approved direction (2026-11-28)

The owner wants us to test whether upstream PRs #21, #24 and #25 can be reconciled in one Garlic application using runtime-selectable resource profiles. This authorizes an experiment in the Mindfox fork only; it does not authorize pushing to upstream or merging other contributors' PRs.

### Product model
Treat three concerns separately:
1. **Inference backend/model:** Qwen / Maple / future compatible engines.
2. **Resource profile:** voice enabled, maximum-context, or user-selected combinations.
3. **Execution role:** standalone, cluster head, or cluster worker.

Initial profile candidates:
- `voice`: Qwen + Parakeet + Chatterbox, standard supported context.
- `max-context`: speech disabled, context selected only after the engine/shader allocation is validated against available GPU memory.
- `cluster-head` / `cluster-worker`: PR #21's distributed role, selected at startup; workers do not return to the normal chat loop in the current contribution.
- `custom`: later, explicit compatible feature selections. Do not promise arbitrary combinations until tested.

The first prototype should select a profile at startup. Live switching between profiles is a later gate after safe teardown/reinitialization has been proven. This keeps the first test bounded while exercising the intended shared application architecture.

### Source facts that shape the prototype
- PR #24's `engine_unload(Engine*)` releases the **whole** engine: GPU direct-memory block, flexible Parakeet weights, model/ASR/T3/S3 heaps and file descriptors. Its existing model switch calls this full teardown and then reloads the selected model. It is a useful foundation for model changes, but it is not a speech-only unload API.
- PR #24's Parakeet initialization allocates GPU work buffers via the engine's shared bump allocator (`gpu_alloc`) and may map the Parakeet model weights in flexible system memory. Chatterbox S3Gen borrows Parakeet's idle scratch workspace and part of the LLM KV/context allocation. Releasing only a code module would not reclaim these allocations.
- A safe speech-off profile must conditionally skip Parakeet/T3/S3 initialization and disable the corresponding UI/API actions. If live speech unload is pursued, implement explicit speech ownership/teardown and prove that GPU allocations can be reclaimed without invalidating the LLM allocator, TTS borrowed context, in-flight GPU work or other users of the shared buffers.
- PR #25's 32K claim requires independent source/build/device validation. Context size is constrained by the actual KV/cache layout and shader compile-time dimensions, not merely a UI setting. Do not advertise 32K until both engine and kernels allocate/address the same validated sequence length and a real PS4 test passes.
- PR #21's own `docs/CLUSTER.md` says the code has **not run on PS4 hardware**. Its first hardware milestone is a two-console 9B split where replies match a single-console reference. The worker profile is a distinct boot role, not merely another feature toggle inside an already-running chat loop.

### Integration order (single experimental branch, fork only)
1. Establish baseline v1.20 build and tests. Fix and verify the dedicated Garlic runner/toolchain first; do not count the container-image build as a Garlic application build.
2. Use PR #24 as the initial integration base because it carries API/tool protocol, Maple, model manager and full engine teardown. Preserve its provenance and tests; do not claim its author-reported PS4 tests as our own.
3. Add a startup profile descriptor/configuration and conditionally initialize the speech subsystem. Keep model/backend selection independent. First demonstrate voice profile and max-context profile startup and correct feature availability.
4. Port PR #25's context/model-directory work selectively into the PR #24 engine, resolving changed engine/shader assumptions rather than transplanting the wholesale engine/UI rewrite. Verify the real compiled shader sequence limits, KV layout, allocator sizing and measured direct/flexible memory.
5. Port PR #21's cluster layer-sharding/network hooks as a separate execution role after the engine interface is stable. Preserve its host protocol/shard tests, but treat PS4 two-console M1 as an unpassed hardware gate until actually run.
6. Only then attempt live profile changes, speech unload/reload and dynamic module loading.

### Dynamic module loading research backlog — explicitly retained
Investigate PS4 homebrew dynamic module loading/unloading (e.g. separate SPRX modules loaded by the application) as a future experiment. Determine the supported OpenOrbis/GoldHEN loading contract, relocation/import requirements, module lifetime/thread callbacks and safe unload semantics. Measure whether it actually reduces resident code memory and whether GPU/model resources are separately released. **Do not discard this idea, but do not make SPRX modularization a prerequisite for the first profile prototype.** Start with internal subsystem lifecycle APIs; use separately loaded modules only if the PS4 experiment shows a practical benefit.

### Acceptance gates
- Host tests and deterministic memory-accounting tests for profile parsing and supported combinations.
- Build a single PKG containing the integrated code; confirm profile selection and unavailable features are accurately exposed.
- On real PS4, record direct memory, flexible memory, GPU allocations, model/context size, boot/load failures, tokens/s and stable repeated load/unload cycles for each profile.
- For speech-off: show the speech models/workspaces are genuinely absent/released and that the chosen context fits; then verify full-context prompts beyond the old limit.
- For speech-on: verify real Parakeet transcription and Chatterbox audio after initializing the voice profile.
- For cluster: two-console 9B output equivalence first, then larger model profiles. Do not claim cluster functionality based on host stubs.
- No headless mode. The foreground PS4 application remains the user-facing app; inference is serialized around actual shared hardware resources.

### Expected difficulty
Profiles make the **resulting product** cleaner than maintaining three permanent divergent builds, but do not make the source integration a trivial merge. The PRs replace overlapping portions of the same engine, API and UI. Expect a deliberate adapter/lifecycle refactor and staged cherry-pick/porting work, not an automatic merge. First deliver the profile startup proof, then add 32K and cluster as separate gates.


## M0 tracker execution update — 2026-11-28

- GitHub Issues were enabled using owner-authorized authenticated `gh` on OMV; API read-back confirms `has_issues=true`.
- Created [M0 tracker provisioning Issue #2](https://github.com/mindfox/garlic-llm/issues/2).
- The OMV `gh` credential was refreshed to include `project`; GraphQL read/write operations succeeded.
- Created [Garlic LLM Engineering — Project #1](https://github.com/users/mindfox/projects/1), linked the fork, configured Work type/Priority/Acceptance/Upstream overlap fields and seven Status options, and added M0 setup Issue #2 to the board.
- The OMV control command was restored to its baseline. No Garlic implementation has started; M0 remains unaccepted pending templates, task hierarchy, view validation and M0 acceptance packet.

## Project management commitments — owner-confirmed 2026-11-28

- Tracker: GitHub Issues + Projects v2. GitHub Issues are the task source of truth; Project v2 is the operational board. Do not create a parallel Markdown Kanban.
- Branching: serial implementation, at most one active implementation task/branch. Read-only research and monitoring can continue independently.
- Acceptance: strict, with mandatory milestone exit gates. Dependent milestones remain blocked until prerequisite acceptance is evidenced.
- M0 governance/setup must be accepted before M1 or implementation begins. The fork currently has Issues disabled and the Projects v2 board has not been provisioned; this is explicitly outstanding.
- See `PROJECT-GOVERNANCE.md`, `MILESTONE-REGISTER.md`, `QUALITY-AND-ACCEPTANCE.md`, and `HANDOFF-PROTOCOL.md` for operational rules.


## Authenticated GitHub CLI fallback — owner reminder 2026-11-28

Where the GitHub connector lacks an operation or its available access/budget is insufficient, use the already authenticated `gh` CLI through the authorized CI runner. Do not treat connector limitations as task blockers when the runner can perform the required supported operation. Follow the governance rules: least privilege, no credential exposure, read-before-write, minimal mutation, authoritative read-back and evidence recorded in the Issue/handoff. This does not bypass any owner gate, upstream maintainer authority, serial branch control or strict acceptance criteria.
