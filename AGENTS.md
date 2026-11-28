# Agent instructions

Read https://github.com/mindfox/AI-okf-kb/blob/main/bootstrap.md before substantive work. This repo owns the fork; upstream leonardo-alegria/garlic-llm is read-only provenance. Preserve GPL-3.0 and model/asset notices. Use one bounded branch per task, merge commits only, verify ancestry and clean merged temporary branches. No GitHub-hosted runners. Use only repo-scoped `garlic-llm-ci-01` requiring custom labels `garlic-llm`, `ps4-homebrew`, `openorbis`. Reject external-fork PRs before persistent-runner jobs. No Docker socket, privileged mode, or host dependency installs. Never use the owner's personal Chrome/Browser connector.

Product rules: foreground PS4 app only; headless mode out of scope; no assumption of other workloads concurrent with inference; keep native GPU engine; tool calls are proposals executed by trusted clients, not by PS4; mandatory API authentication; preserve on-screen chat; serialize LLM/STT/TTS by actual shared resources. Synthetic-only tests do not prove real PS4 behavior.

Project acceptance gates: docs/PROJECT-PLAN.md.
