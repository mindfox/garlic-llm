# Garlic LLM — LAN API project plan

## Objective and constraints
Extend the existing Garlic LLM PS4 foreground app with authenticated OpenAI-compatible LAN chat/streaming, client-executed tool-call proposals, Parakeet STT and Chatterbox TTS. **No headless mode**; no unrelated concurrent workload while the PS4 GPU/model is busy; no replacement of the custom GPU inference engine; no arbitrary tool execution on-console; no changes to upstream.

## Verified upstream findings (2026-11-28)
- Upstream README documents an OpenAI-compatible API in experimental v1.20, enabled by L3 from the foreground UI, port 8080, routes `/v1/models`, `/v1/chat/completions` (SSE), `/health`, `/openapi.json`.
- `chat/api.c`: network thread queues one chat job for the main loop; additional requests receive HTTP 503 while busy.
- `chat/api_run.inc`: a valid API request resets the visible on-console conversation/history. Fix before general use.
- API authentication is optional upstream; bearer key only checked when `/data/garlic_api_key.txt` exists. Require authentication by default in our LAN-facing build.
- README states `tools` parameters are ignored. Accepting tool-role messages is not evidence of function-calling support.
- Bundled models: Qwen3.5-9B, Parakeet TDT 0.6B v3 (STT), Chatterbox (TTS). No audio HTTP endpoints found in inspected API source.
- `chat/voice_tts.inc` explicitly shares/schedules GPU work with LLM, borrows context and Parakeet work buffers. Serialize LLM/STT/TTS according to measured resources.
- `build.py` has Linux `bin/linux/PkgTool.Core`; `build_chat.py` compiles with Zig and OpenOrbis.
- Inspected: `chat/api.c`, `chat/api_proto.c`, `chat/api_run.inc`, `chat/voice_tts.inc`, `build.py`, `build_chat.py`.

## Delivery gates
**G0 — Baseline/build:** pin upstream commit and v1.20 source; reproducible Linux PKG build; real GoldHEN PS4 launch; record API, UI, tokens/s and memory baseline.

**G1 — Chat API:** validate models/chat/SSE/roles/parameters/errors/context/cancel/disconnect/restart from LAN client; make bearer auth mandatory; retain one active inference job with deterministic busy behavior; stop API from clearing on-screen chat.

**G2 — Tool protocol:** verify Qwen's actual tool format; implement `tools`/`tool_choice`, tool-call objects/IDs, streaming deltas and follow-up tool messages. PS4 only returns proposals; trusted external clients execute tools. Test schema errors and round trips.

**G3 — STT:** add `POST /v1/audio/transcriptions` using existing Parakeet and preprocessing; multipart formats, languages, size limits and bounded memory; test real recordings; serialize with active LLM/TTS.

**G4 — TTS:** add `POST /v1/audio/speech` using existing Chatterbox; specify voices/languages/formats; test actual audio; retain GPU arbitration; don't promise simultaneous LLM/TTS.

**G5 — Device acceptance:** separate LAN client tests for authenticated chat/SSE/tool-call/STT/TTS; invalid keys, busy requests, disconnect/restart/recovery; verify foreground UI and history preserved; record device/firmware/package hash/timings/memory and limitations.

## CI isolation
Runner `garlic-llm-ci-01`, scoped only to `mindfox/garlic-llm`; custom labels `garlic-llm`, `ps4-homebrew`, `openorbis` in addition to standard labels. Dedicated work directory and pinned Docker toolchain; no Docker socket or privileged mode. Reject external-fork PRs before running on this persistent runner.

## Toolchain / licensing
GitHub Actions runner v2.338.2 SHA-256 `baebf204307bac6193480852732f0aba2ae97b6c5597c244f4d5558390147c40`; OpenOrbis v0.5.4 SHA-256 `3c7cd5bb593ca74fa1c13fd59f3938dc0fc07985167f7275063019e63abe4526`; Zig v0.17.1 minisign verification. Full Garlic build is still required to accept these pins. App source is GPL-3.0; model/assets have separate terms (Qwen Apache-2.0, Chatterbox MIT, Parakeet CC-BY-4.0, plus other assets). Preserve all notices and never push to upstream.
