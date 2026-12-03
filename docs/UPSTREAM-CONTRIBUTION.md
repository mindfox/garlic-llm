# Upstream contribution workflow

This fork exists to contribute back to [leonardo-alegria/garlic-llm](https://github.com/leonardo-alegria/garlic-llm). It must not become a competing implementation.

## Before every task
1. Read [AI OKFKB bootstrap](https://github.com/mindfox/AI-okf-kb/blob/main/bootstrap.md) and the [Garlic LLM upstream collaboration policy](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/garlic-llm/upstream-collaboration.md).
2. Compare fork main and upstream main by exact SHA.
3. Read upstream open issues and PRs. Inspect changed files, diffs, test claims, and overlap with related work.
4. Record whether the proposed functionality is already in upstream, in an open PR, requested in an issue, a verified gap or not yet investigated.
5. Do not develop a capability another contributor is already implementing. Review, reproduce, test, or coordinate instead.

## Branch and PR discipline
- One task, one feature branch, one upstream PR.
- Branch from the latest upstream-synchronized main.
- PR target: `leonardo-alegria/garlic-llm:main`; PR head: `mindfox/garlic-llm:<task-branch>`.
- Keep PRs narrow and self-contained. Add tests/docs with code.
- Respond to maintainer feedback on the same PR/branch.
- Never push to the original repository's branches.
- After upstream merge, sync fork main, verify ancestry and comparison status, then retire the exact merged branch using GIT-HISTORY-001.

## What a good contribution PR contains
- Problem and user impact.
- Upstream context, related issues/PRs and explicit non-duplication statement.
- Scope and compatibility.
- Exact build/test commands and versions.
- Host tests, cross-build, package and real-console results clearly separated.
- Known limitations, failure modes and resource constraints.

## Runtime constraints
Garlic remains a foreground PS4 app. Headless operation is out of scope. Tool calls are proposals for an external trusted client to execute. LLM/STT/TTS share PS4 GPU/context resources and must not be described as independent concurrent services.

## Continuous upstream awareness

The project uses the **Garlic LLM Upstream Watch** recurring read-only monitor. It reviews issues, PRs and reviews, issue/review comments, Discussions where enabled, releases, relevant commits/branches/tags, and meaningful maintainer/contributor activity. It reports meaningful changes with source links and recommended next steps; it never comments, merges, changes settings, pushes code or releases automatically.

Even with monitoring enabled, agents must re-check upstream at the start of a substantive task and immediately before implementation/PR submission. Monitoring is a warning system, not a replacement for exact synchronization and reading current diffs.


## Execution management gates

All contributions are tracked as GitHub Issues and grouped in the Garlic LLM Engineering GitHub Projects v2 board. Every Issue has a parent milestone, dependencies, DoR and explicit acceptance evidence. One implementation Issue/branch is active at a time. A task is not accepted until exact-revision tests, self-review, documentation, handoff and cleanup evidence meet the applicable criteria. See `PROJECT-GOVERNANCE.md` and `QUALITY-AND-ACCEPTANCE.md`.
