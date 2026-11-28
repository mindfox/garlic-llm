# Project governance and management plan

Status: **proposed for owner-approved project adoption**. This document governs planning and execution in the Mindfox Garlic LLM contribution fork. It does not supersede upstream maintainer authority or the central OKF bootstrap.

## 1. Confirmed owner decisions

| Concern | Decision | Operational rule |
|---|---|---|
| Project tracking | GitHub Issues + GitHub Projects v2 | Issues are the authoritative work records; Project v2 is the operational view |
| Development branches | Serial | At most one active implementation branch; one bounded task/contribution at a time |
| Acceptance | Strict | Every milestone has explicit exit criteria and must be accepted before dependent milestones are released |

Independent read-only research, upstream monitoring, documentation review and queued planning may continue while an implementation task is active, provided they do not create a second implementation branch or alter its scope.

## 2. Authority and governance sources

Mandatory procedures:
- [AI OKF KB bootstrap](https://github.com/mindfox/AI-okf-kb/blob/main/bootstrap.md)
- [Project orchestration](https://github.com/mindfox/AI-okf-kb/tree/main/bundles/project-orchestration)
- [Dependency-aware execution lifecycle](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/project-orchestration/execution-lifecycle.md)
- [Evidence-based completion](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/project-orchestration/evidence-based-completion.md)
- [Controlled GitHub Actions execution](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/project-orchestration/github-actions-targeted-execution.md)
- [Git history and branch cleanup policy](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/project-orchestration/github-feature-branch-merge-and-cleanup-policy-20261118.md)
- [Garlic upstream-first contribution policy](https://github.com/mindfox/AI-okf-kb/blob/main/bundles/garlic-llm/upstream-collaboration.md)

Authority order:
1. Owner-approved project decisions and constraints.
2. Central OKF governance/bootstrap.
3. Original Garlic maintainer's product direction and accepted upstream source.
4. This project charter, milestone register and architecture decision records.
5. GitHub Issues/PRs and task-level implementation records.

The Mindfox fork is a clean contribution workspace, not a competing product. The original repository is authoritative. No task can authorize changing the original developer's branches/settings or merging another contributor's PR.

## 3. Project management system

### 3.1 GitHub Issues and Projects v2
- One GitHub Issue per milestone (if useful for visibility), one per executable task, and one per defect/risk requiring action. Subtasks use GitHub sub-issues where supported.
- The project board is a view over Issues, not a second source of truth.
- GitHub PRs link to their parent task and milestone. Upstream contribution PRs link to the relevant local task and upstream issue/PR.
- Decisions that change scope or architecture are ADRs linked from the task; comments alone are not the durable decision record.
- Do not maintain a parallel Markdown Kanban board.

**Setup status (2026-11-28):** GitHub Issues are enabled and verified (`has_issues=true`). The owner-authorized OMV `gh` credential was refreshed to include the `project` OAuth scope; `gh auth status` and a Projects v2 GraphQL query both passed. Created [Garlic LLM Engineering — Project #1](https://github.com/users/mindfox/projects/1) and linked `mindfox/garlic-llm`. Verified custom single-select fields: Work type, Priority, Acceptance and Upstream overlap. Configured Status options: Backlog, Ready, In progress, Blocked, In review, Accepted, Closed. Added [M0 tracker provisioning Issue #2](https://github.com/mindfox/garlic-llm/issues/2) to the board. The exact board configuration and task membership were confirmed by OMV runner job evidence. M0 is still in progress: issue/PR templates, milestone/task hierarchy, views, DoR/DoD workflow validation and M0 acceptance packet remain.

### 3.2 Board fields
Required fields:
- Status: `Backlog`, `Ready`, `In progress`, `Blocked`, `In review`, `Accepted`, `Closed`.
- Work type: `Milestone`, `Task`, `Subtask`, `Bug`, `Research`, `Decision`, `Upstream review`.
- Priority: `P0` through `P3`.
- Milestone: `M0` through `M6`.
- Owner: named accountable contributor.
- Acceptance: `Not assessed`, `Pending`, `Passed`, `Failed`, `Waived by owner`.
- Upstream overlap: `None found`, `In upstream PR`, `In upstream issue`, `Maintainer coordination required`, `Verified gap`.

Use native issue relationships for parent/sub-issue and dependency tracking. Avoid duplicating these relationships in custom text fields.

### 3.3 Status semantics
- **Backlog:** recorded but not assessed for readiness.
- **Ready:** DoR passed and all hard dependencies satisfied.
- **In progress:** the single active implementation task.
- **Blocked:** work cannot proceed; blocking dependency and unblock condition are explicit.
- **In review:** implementation is frozen pending exact-diff/self-review, test evidence or maintainer review.
- **Accepted:** task acceptance criteria satisfied with evidence.
- **Closed:** administrative closure after acceptance or documented cancellation/supersession.

A status change is supported by evidence, not optimistic estimates.

## 4. Serial execution and branch discipline

- At most one active implementation task and one active implementation branch in this repository.
- Branch name: `work/<issue-number>-<short-kebab-description>`.
- Branch from fork `main` only after it is synchronized with upstream `main` and clean.
- Every implementation branch maps to exactly one primary Issue. A tightly bounded set of subtasks can share that branch only when they form one reviewable deliverable.
- Do not start another implementation branch until the current branch is merged/upstream-submitted or explicitly abandoned and cleaned according to policy.
- Read-only research, monitoring and issue grooming may continue without an implementation branch.
- One active upstream product PR from Mindfox at a time unless the owner explicitly revises the serial policy.
- Do not develop parallel functionality already present in upstream or another contributor's open PR. Review/test/coordinate first.
- Preserve merge commits, exact ancestry, PR/review history and deliberate branch cleanup per GIT-HISTORY-001. No branch proliferation, squash/rebase or bulk deletion.

## 5. Definition of Ready (DoR)

An Issue may move to Ready only when all applicable items are satisfied:
1. The user problem and intended outcome are clear.
2. Scope, explicit non-goals and affected components are recorded.
3. Upstream main, issues, PRs, comments and recent commits have been checked; overlap is classified.
4. The exact source baseline and relevant dependency commits are recorded.
5. Prerequisites and dependency links are complete.
6. Implementation approach and alternatives have received critical self-review.
7. Acceptance criteria are testable, including the required evidence level (host, cross-build, PKG, real PS4, multi-device).
8. Risk, rollback/recovery and cleanup are assessed.
9. Required hardware, runner, tools and licenses are available.
10. Accountable owner/contributor is explicit.

A task failing DoR stays in Backlog or Blocked. Missing acceptance criteria must be resolved before implementation.

## 6. Definition of Done (DoD)

A task is Done/Accepted only when:
1. The exact intended artifact/change exists at a recorded commit SHA.
2. All task-specific acceptance criteria pass.
3. Required automated tests/builds ran against that exact revision.
4. Hardware-dependent requirements have real hardware evidence; host simulations are not substituted.
5. The implementer has completed and recorded critical SELF-REVIEW of the exact diff, assumptions, security/resource risks and alternatives. Do not invent an independent reviewer.
6. Documentation, comments, changelog/API docs and provenance are updated where needed.
7. Upstream synchronization and contribution implications are recorded.
8. Residual defects, limitations and risks are explicit.
9. Temporary resources are reconciled; no orphan branches, containers, images, runners or temporary files remain unless intentionally retained with owner/reason/review condition.
10. Handoff record is complete.

A merged local PR, green CI, completed build command or agent assertion alone does not establish acceptance.

## 7. Milestone acceptance protocol

- Every milestone has an explicit objective, deliverables, task list, entry criteria, exit criteria, evidence requirements, risks and dependencies.
- The milestone owner submits an acceptance packet linking exact Issues, PRs, commits, logs, test results and open risks.
- Perform adversarial self-review against every exit criterion.
- Mark the milestone Accepted only after all mandatory criteria pass.
- A failed criterion returns only the affected task/dependency to Ready or In progress; do not reopen unrelated accepted work.
- A waiver requires an explicit owner decision, reason, bounded impact and follow-up issue. No silent waivers.
- Dependent milestones remain unreleased until the prerequisite milestone is Accepted.

## 8. Handoff protocol

Every agent/session handoff must include:
- Project/milestone/task/Issue identifiers.
- Current branch and exact HEAD SHA; clean/dirty worktree state.
- What changed and why, with links to commits/PRs.
- Tests/builds performed, exact commands, artifact hashes and pass/fail evidence.
- Acceptance criteria satisfied and outstanding.
- Upstream status and overlapping PR/issue changes since task start.
- Blockers, risks, open questions and next executable task.
- Resource inventory: created workflows, runner jobs, containers, images, files, branches and their retention/cleanup status.
- Explicit statement whether task/milestone is Ready, Blocked, In review or Accepted.

No handoff may rely on conversational memory alone. Durable records must be in Issues/PRs/docs/KB.

## 9. Change control and decisions

Material changes to product scope, architecture, interfaces, resource assumptions, milestone criteria, security defaults or upstream contribution direction require an ADR in `docs/decisions/`.

Each ADR records context, problem, evidence, options, trade-offs, chosen decision, consequences, owner/maintainer authority and date. Rejected alternatives are retained concisely. A superseding ADR links the previous one; do not rewrite history silently.

## 10. Quality and public contribution standard

- Public changes must be maintainable by the upstream developer, with conventional naming, focused diffs, tests, user-facing documentation and preserved notices/licenses.
- Do not submit internal governance scaffolding to upstream unless the maintainer requests it.
- Never include secrets, private user data, model weights or assets without redistribution rights.
- Distinguish upstream-author-reported test results from our independently reproduced results.
- Every release/device claim includes model, firmware, package hash and test conditions.
- No headless mode; Garlic remains a foreground PS4 application.
- Tool calls are proposals executed by trusted clients; PS4 does not execute arbitrary model-generated commands.
- LLM/STT/TTS share constrained resources; no unverified concurrency promises.

## 11. Initial project phase gates

See `PROJECT-PLAN.md` and `MILESTONE-REGISTER.md`. The current planned order is M0 governance -> M1 reproducible baseline -> M2 startup profile prototype -> M3 model/context integration -> M4 cluster role integration -> M5 unified application regression -> M6 upstream contribution. The sequence is provisional until M0 is accepted and upstream maintainer direction is understood.

## 12. Current setup status

- Owner decisions (GitHub tracking, serial development, strict acceptance): confirmed 2026-11-28.
- GitHub Issues: currently disabled on the fork.
- GitHub Projects v2 board: not yet created; no direct Projects v2 creation action is available in the connected GitHub toolset.
- Therefore, the management system is **proposed but not operationally provisioned**. Do not move tasks to Ready or start implementation until M0 setup is accepted.


## Authenticated GitHub CLI fallback

The owner confirms that the authenticated `gh` CLI available through the authorized CI runner is an approved execution route when the GitHub connector lacks a required operation or its access/budget limits prevent the task.

Rules:
- Prefer the GitHub connector for operations it supports reliably. Use the authorized CI runner's authenticated `gh` for missing capabilities (for example, repository settings, Projects v2 operations, runner registration, or other supported GitHub CLI actions) rather than abandoning the task or claiming the capability is unavailable.
- Use the least-privileged existing authenticated identity and the exact repository/organization scope required. Do not expose tokens in arguments, logs, artifacts, shell history or handoffs.
- Do not use this fallback to bypass owner-only gates, upstream maintainer authority, branch policy, strict DoR/DoD, or the serial implementation rule.
- For every mutation, inspect current state first, make the smallest scoped change, then read back the authoritative state and verify the intended effect. Capture command (redacting secrets), target, before/after state, exit status and evidence URL/ID.
- For long or asynchronous Actions jobs, record run/job IDs, inspect logs and wait for a terminal result before acceptance. A successful dispatch is not a successful task.
- Do not install host dependencies or alter runner/host configuration merely to make the CLI fallback work. Use the already authorized runner environment and its existing governance.
- Record which surface was used (connector or authenticated CLI), why the fallback was needed, and the verified result in the Issue/handoff.
