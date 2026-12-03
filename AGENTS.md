# Agent instructions

Read https://github.com/mindfox/AI-okf-kb/blob/main/bootstrap.md and the Garlic LLM project bundle before substantive work.

This is a contribution fork, not a parallel product. Upstream `leonardo-alegria/garlic-llm` is authoritative for product source, roadmap and releases. Keep fork main synchronized. Before selecting work, inspect upstream main, issues and open PR diffs. Do not duplicate functionality in another contributor's PR; review/test/coordinate first. Submit useful code/test/doc work as PRs from this fork to the original developer's main. Keep one short-lived branch per contribution, merge commits, preserve review history and clean exact integrated branches under GIT-HISTORY-001. Keep a single `docs/UPSTREAM-STATUS.md` ledger. Detailed process: `docs/UPSTREAM-CONTRIBUTION.md`.

Runtime constraints: foreground PS4 application only; headless mode out of scope; no assumptions of concurrent unrelated workloads; preserve native GPU inference; tool calls are proposals for trusted external clients, never arbitrary PS4 command execution; serialize LLM/STT/TTS per shared GPU/context resources. Preserve GPL-3.0 and all separate model/asset licence notices.

Use only the repository-scoped `garlic-llm-ci-01` runner, requiring labels `garlic-llm`, `ps4-homebrew`, `openorbis`. Reject external-fork PRs before running on the persistent runner. No Docker socket, privileged mode or host dependency installs. Never use the owner's personal Chrome/Browser connector. Synthetic tests do not prove real PS4 behavior.


## Project management

Follow `docs/PROJECT-GOVERNANCE.md`, `docs/MILESTONE-REGISTER.md`, `docs/QUALITY-AND-ACCEPTANCE.md`, and `docs/HANDOFF-PROTOCOL.md`. Owner decisions: GitHub Issues + Projects v2, serial implementation (one active branch/task), strict milestone acceptance. Do not begin implementation until M0 governance setup is Accepted. GitHub Issues are enabled and Project #1 is created and linked. M0 acceptance remains pending. Every executable task must have an Issue, DoR, dependencies and testable acceptance criteria. Every handoff must use the handoff template. Strict acceptance requires exact revision evidence; see `docs/QUALITY-AND-ACCEPTANCE.md`.

GitHub operations: use the GitHub connector where suitable; when it lacks an operation or access/budget is constrained, use the owner-authorized authenticated `gh` CLI through the dedicated repository CI runner. Access to other repositories requires explicit owner authorization; the central knowledge base remains authorized. Inspect before changes, keep credentials out of logs, verify mutations by reading back authoritative state, and record evidence. This fallback never bypasses governance or acceptance gates.
