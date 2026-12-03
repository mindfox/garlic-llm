# Handoff protocol

Every continuation between agents, sessions or contributors must use this record. Do not assume conversational history is sufficient.

## Required handoff record

### Identity
- Project:
- Milestone:
- Task / GitHub Issue:
- Handoff date/time (UTC):

### Source state
- Repository:
- Branch:
- Exact HEAD SHA:
- Worktree state (clean/dirty):
- Related PR(s):

### Completed work
- Changes and rationale:
- Files/components:
- Commit links:

### Verification and acceptance
- Exact commands/tool versions:
- Host tests:
- Cross-build:
- PKG hash:
- Real hardware/model/firmware:
- Results/logs:
- Criteria passed:
- Criteria failed/not run:
- Self-review findings and resolution:

### Upstream coordination
- Upstream main SHA:
- Relevant new commits/issues/PR comments:
- Duplicate/conflict re-check:
- Maintainer feedback:

### Outstanding work
- Blockers and unblock conditions:
- Residual risks:
- Decisions required:
- Next executable task (Issue ID):

### Resource accounting
- Workflows/runs:
- Runner/container/image:
- Temporary files/paths:
- Branches:
- Retain or remove, owner, reason, review date:
- Cleanup verified:

### State declaration
Choose one: Backlog / Ready / In progress / Blocked / In review / Accepted / Closed.

An Accepted handoff must link the completed acceptance packet. A Blocked handoff must identify a concrete dependency and the condition that unblocks it.


## GitHub execution surface and fallback
- The GitHub connector is the default for supported operations.
- When the connector lacks a needed action or access/budget constraints prevent it, use the authenticated `gh` CLI on the authorized CI runner; this path is explicitly approved by the project owner.
- Keep credentials out of command arguments/logs/artifacts. Inspect before mutation; read back and verify after mutation. Record exact target, command (redacted), exit status, resulting state and evidence links.
- This fallback does not bypass owner gates, upstream maintainer authority, serial branching, DoR/DoD or milestone acceptance.
