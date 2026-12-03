# ADR-0001: Garlic LLM project governance and delivery controls

- Status: Accepted by owner for project management policy
- Date: 2026-11-28
- Decision authority: Project owner
- Scope: Mindfox contribution fork `mindfox/garlic-llm`

## Context

The Garlic LLM fork is public and intended to contribute improvements back to the original maintainer. Work spans multiple external contributor PRs with overlapping API, engine, UI, model and speech changes. Ad hoc implementation would risk duplicated work, untraceable decisions, branch proliferation and claims of acceptance without PS4 evidence.

## Owner decisions

1. Use GitHub Issues for authoritative work tracking and GitHub Projects v2 as the operational board.
2. Use serial implementation: at most one active implementation task and branch.
3. Use strict acceptance: every task and milestone has explicit, evidence-based acceptance; dependent milestones do not proceed until prerequisites are accepted.

## Decision

Adopt the governance described in `PROJECT-GOVERNANCE.md`, the milestone gates in `MILESTONE-REGISTER.md`, detailed work breakdown in `WORK-BREAKDOWN.md`, and quality/handoff rules in `QUALITY-AND-ACCEPTANCE.md` and `HANDOFF-PROTOCOL.md`.

GitHub Issues/Projects setup is a required M0 activity. It is not considered complete until Issues are enabled and a real Projects v2 board is created, linked and independently read back. The board is not currently provisioned.

## Consequences

Positive:
- Single authoritative issue/task hierarchy and visible dependencies.
- Serialized, bounded implementation work.
- Strict and auditable acceptance.
- Reusable contributor handoffs and lower risk of abandoned work.
- More credible public upstream contributions.

Costs:
- Additional planning and evidence work before implementation.
- One implementation stream may reduce raw parallel throughput; read-only research remains allowed.
- Hardware validation can block milestones where real PS4 access is required.

## Rejected alternatives

- Markdown-only Kanban: rejected because it duplicates GitHub's issue/Project system and fragments state.
- Parallel implementation branches: rejected by owner decision because prior repositories accumulated too many unfinished branches and conflicting work.
- Continuous implementation without milestone gates: rejected; it would allow downstream work to proceed on unaccepted foundations.

## Review trigger

Revisit only if the owner changes the tracking, branching or acceptance decisions, or if GitHub Projects v2 cannot provide a reliable board. Any replacement must be proposed with evidence and owner decision before changing the system.
