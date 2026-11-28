# Upstream status

Last checked: 2026-11-28 (UTC). Sources checked directly: GitHub repository, issue/PR records, exact PR heads/files/comments/reviews/checks, and public community threads.

## Synchronization
| Repository/ref | Commit | Relation |
|---|---|---|
| `leonardo-alegria/garlic-llm:main` | `e8263d9cea086297d826092b668d5c86a89a793a` | upstream authority |
| `mindfox/garlic-llm:main` | `e8263d9cea086297d826092b668d5c86a89a793a` | identical; ahead 0, behind 0 |

The last upstream main commit is `e8263d9` on 2026-11-23: “Back to 1.20: 1.21 is withdrawn while the cause of its failed start is found.” The main branch is stable v1.20. The repository API reports GitHub Discussions disabled and no GitHub releases currently published.

## All open upstream PRs — three competing directions

All three PRs target the same v1.20 base commit `e8263d9`. None has been merged.

| PR | Head / author | Scope | State and review evidence |
|---|---|---|---|
| [#21 Darkgarlic cluster 2x](https://github.com/leonardo-alegria/garlic-llm/pull/21) | `bemor187/garlic-llm:darkgarlic-cluster-2x` · `bf23600b` | 50 files, 18 commits. DarkGarlic abliterated 9B build/restyle, model overrides/layer shards, two-console cluster protocol, Qwen 3.5-14B two-PS4 profile, tool-call/cluster changes and roadmap/funding docs. | Open; one approval from `ori00fit-tech` (not the maintainer); one non-text comment; no CI checks found on the exact head. Last update Nov 24. |
| [#24 Agent-Ready API, Maple, task queue and TTS](https://github.com/leonardo-alegria/garlic-llm/pull/24) | `DJTOMATO/garlic-llm:feat/v120-agent-maple-tasks-audio` · `3da1c399` | 47 files, 6 commits, +10,003/-335. Tool calling, request queue/disconnect handling, durable tasks, prompt cache, Maple 20B MoE, model selection, Chatterbox TTS/audio and host/device test suites. | Open; no reviews/comments or exact-head CI checks found. PR text claims 557/557 host checks and 10 live PS4 feature passes; these are contributor-reported, not independently reproduced here. Last update Nov 27. |
| [#25 Model directory, hot swap and 32K context](https://github.com/leonardo-alegria/garlic-llm/pull/25) | `Zeepyro/garlic-llm:modeldir-32k-20261127` · `282242cf` | 19 files, 1 commit, +6,553/-5,012. Model manifest/directory, live swap, preserved API conversation and 32K context. | Open; no reviews/comments or exact-head CI checks found. Author claims 10/10 hardware feature tests and a 21.6K-token needle test; not independently reproduced. Last update Nov 27. |

### Exact code overlap

Pairwise changed-file overlap:
- PR #21 / #24: **15 shared files**.
- PR #21 / #25: **9 shared files**.
- PR #24 / #25: **8 shared files**.

All three change these same eight core paths: `README.md`, `chat/api.c`, `chat/api_run.inc`, `chat/engine.c`, `chat/engine.h`, `chat/engine_spec.inc`, `chat/main.c`, `chat/ui.c`.

The conflicts are architectural, not merely textual:
- #24 adds agent/tool APIs, TTS/audio, prompt/task queues, Maple engine and model switching.
- #25 deliberately removes voice/dictation/TTS and reallocates GPU resources to a stripped API/multi-model/32K build.
- #21 introduces a two-console cluster protocol plus a DarkGarlic variant and also changes API/engine/UI and tests.

**No combination order can safely be assumed.** The maintainer must decide intended product direction, whether these should be separate variants or composable changes, and how the overlapping branches should be integrated. Do not cherry-pick, merge, rebase, copy code or begin overlapping feature work.

## Community and open-issue signals

The repository has 15 open issues in the current search snapshot. Relevant reports/discussions:

- [#26 — PS4 Base firmware 14.02 compatibility](https://github.com/leonardo-alegria/garlic-llm/issues/26), Nov 27, by MisterDeee: CUH-1115A and CUH-1215A, GoldHEN 2.4b18.14, Garlic 1.19/1.20 installed; user reports Open-WebUI API operation with a few tweaks. Newest firsthand compatibility evidence; no comments yet.
- [#15 — Arabic support](https://github.com/leonardo-alegria/garlic-llm/issues/15): maintainer said Arabic UI, dictation and voice were being worked on and offered a 1.21 fixed test package. Latest user report (Nov 27) says Arabic interface is present but Arabic voice recognition was not found. This is a concrete validation gap to clarify; do not assume it is already fixed in stable v1.20.
- [#18 — CraftAnything 400 JSON-body error](https://github.com/leonardo-alegria/garlic-llm/issues/18), Nov 22, by Barkfin: CraftAnything 0.6.1 gets `400: The body must be a JSON object` from Garlic API. Includes detailed PS4 Pro FW 9.00 runtime logs. Still open, zero comments. Candidate for a client-request reproduction/regression test, but exact failing request body is not included in the issue.
- [#17 — Maple as an inference server for coding agents](https://github.com/leonardo-alegria/garlic-llm/issues/17): developer praised the work and explicitly asked for a PR with just Maple engine/models folder. Contributors discussed English-only tests, coding-agent loops, prompt-cache value and a later PS4 Pro Maple report. One user noted fans gradually increased; no temperature measurement was supplied. PR #24 now includes Maple as part of a much broader change set.
- [#23 — Android chatbot](https://github.com/leonardo-alegria/garlic-llm/issues/23), Nov 26: user OliverStanse shared [GarlicChat](https://github.com/OliverStanse/GarlicChat), tested on Android 17 with PS4 Pro.
- [#10 — JUPI / Linux Vulkan GPU collaboration](https://github.com/leonardo-alegria/garlic-llm/issues/10): kamdog6414 offered ISA dumps and benchmark receipts after investigating PS4 GCN DS128 behavior in Mesa. Maintainer replied with the `ds_read_b128/ds_write_b128` hardware issue and possible compiler workaround. This is adjacent Linux driver collaboration, not a Garlic API feature.
- [#20 — v1.21 CE-41839-5 startup failure](https://github.com/leonardo-alegria/garlic-llm/issues/20): multiple users report experimental 1.21 failing on different PS4/FW/GoldHEN combinations while 1.19/1.20 work. The maintainer's Nov 23 main commit withdraws 1.21 and returns main to 1.20.
- [#16 — alternative/abliterated models](https://github.com/leonardo-alegria/garlic-llm/issues/16): maintainer already provided a conversion path for shape-compatible Qwen 3.5-9B and put easier model choice on the roadmap; model-directory work in #24/#25 addresses part of that.
- [#22 — PS4 Pro 12.52 test/API report](https://github.com/leonardo-alegria/garlic-llm/issues/22): user reports 52–54 tok/s, voice/dictation working and ~20 seconds to reprocess a 2,500-token agent prompt. This reinforces prompt-cache value; PR #24 contains a cache implementation.

[Closed issue #19](https://github.com/leonardo-alegria/garlic-llm/issues/19) was corrected by its author: the reported failure was 1.21, not 1.19. Do not carry the original mistaken version claim forward.

## External community posts

GitHub Discussions are disabled, so user posts are appearing in issues/PRs and external community threads.

- [r/ps4homebrew Garlic LLM announcement/thread](https://www.reddit.com/r/ps4homebrew/comments/1xtuwkf/qwen_35_9_billion_parameters_on_the_ps4_100_local/) (Nov 11): users asked for a PC/phone OpenAI-compatible endpoint; the developer initially said it was considered but not yet available. A later Nov 19 update from the developer announced v1.20 API support and a user reported success with OpenWebUI.
- [r/Qwen_AI developer post](https://www.reddit.com/r/Qwen_AI/comments/1xu00nd/qwen359b_running_on_a_ps4s_gpu_offline_using_its/) (Nov 12): developer answered questions about PS4 Pro and API access; after v1.20 announcement, a user confirmed OpenWebUI worked, while another noted the `/think` token did not work from OpenWebUI and the developer said they would investigate.

These threads show the developer actively responds to community feedback and that outside users already test OpenAI client compatibility. Continue watching such public posts, but treat firsthand hardware details separately from claims/reposts.

## Contribution assessment — no implementation selected

1. **First: maintainer coordination on the three PRs.** Ask how #21 cluster, #24 agent/TTS/Maple and #25 stripped multi-model/32K work should be reconciled. The conflicts affect the exact speech functions we want to retain.
2. **Potential bounded tests:** reproduce #18 CraftAnything's request shape; extend client compatibility tests around OpenWebUI per #26 and the Reddit report; validate API streaming/tool round trips if #24's code is adopted.
3. **Speech validation:** investigate #15 Arabic STT gap with the fixed 1.21 package or later maintainer build, distinguishing Arabic UI/voice output from Arabic speech recognition.
4. **Candidate STT API gap:** stable v1.20 and the documented scope of #24 do not show an OpenAI-compatible transcription route. #25 removes speech entirely. Confirm the maintainer wants Parakeet retained and exposed before any STT work.
5. **Maple:** do not independently reimplement; the developer asked for a Maple-focused contribution in #17, but #24 contains the Maple engine bundled with many unrelated features. Ask whether splitting, reviewing or testing would help.
6. **DarkGarlic cluster:** currently a separate contributor proposal; do not assume it fits the single-console goal. Review only if the maintainer sees it as a planned project direction.

No upstream comments, PRs, settings, merges or code were changed. This is an assessment, not a maintainer decision.

## Active contribution
- Fork-local draft documentation/build PR: [mindfox PR #1](https://github.com/mindfox/garlic-llm/pull/1); not an upstream product PR.
- Upstream contribution PRs opened by Mindfox: none.
- Hourly read-only **Garlic LLM Upstream Watch** is enabled and has been extended to relevant Reddit/forum/Hugging Face posts.
- Runner `garlic-llm-ci-01` not yet registered/online.

## Runner/build bootstrap status — 2026-11-28

- OMV runner-control preflight confirmed `mindfox` identity, repo-admin permission and repository-scoped registration-token API availability; Garlic repo had zero registered runners.
- Dedicated runner container/state directory did not exist at preflight.
- Isolated Docker image built successfully: `sha256:c5fd734b2533beeb8ab2b2d5c343a82f87d5a70e154b7f3b38503649f9d6fe17` (~2.35 GB). GitHub Actions runner v2.338.2, OpenOrbis v0.5.4 SHA-256 and Zig v0.17.1 signature verification passed.
- Unprivileged container smoke test failed when Zig created `/home/runner/.cache/zig/tmp` (`AccessDenied`). Image is **not runner-ready**; no runner registered.
- Smoke container was ephemeral (`--rm`); image remains on OMV pending cache-permission correction and repeated smoke test. Original temporary OMV command script restored.
- This was infrastructure preflight only, not a Garlic source build, PKG build or PS4 test.


## Profile-based integration feasibility — owner direction 2026-11-28

Owner approved a fork-only experiment to reconcile #21/#24/#25 through a profile-based single Garlic application. No upstream changes or contributor-branch modifications are authorized.

- PR #24 already contains whole-engine teardown/reload (`engine_unload`) for model switching. It releases the direct-memory block and model/speech allocations together; it is not an independent speech-unload implementation.
- Parakeet allocates GPU scratch from the engine's shared bump allocator and may use flexible system memory for weights. Chatterbox borrows Parakeet scratch and part of the LLM context. Speech-only unload therefore needs explicit ownership/teardown and a safe allocator strategy.
- PR #25's 32K context must be verified against actual shader compile-time dimensions, cache layout and allocator size; no 32K acceptance is inferred from its PR description or author-reported needle test.
- PR #21's own cluster documentation says it has not run on PS4 hardware; its first device gate is a two-console 9B equivalence test. Cluster head/worker is a boot execution role, not just a runtime checkbox.
- Start with startup-selected profiles on a single integrated branch; later investigate live profile switching and PS4 dynamic module loading (SPRX). Dynamic modules remain an explicit to-do, not a prerequisite.
- Proposed integration order: baseline -> PR #24 base -> voice/max-context startup profiles -> selectively port PR #25 context/model changes -> selectively port PR #21 cluster hooks -> live profile switching / SPRX experiment.
- No Garlic source implementation or real PS4 profile test has been completed yet. Current builder image still needs its Zig cache permission fixed and a real application build run.
