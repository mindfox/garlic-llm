# Upstream status

Last checked: 2026-11-28 (UTC).

## Synchronization
| Repository/ref | Commit | Relation |
|---|---|---|
| `leonardo-alegria/garlic-llm:main` | `e8263d9cea086297d826092b668d5c86a89a793a` | upstream authority |
| `mindfox/garlic-llm:main` | `e8263d9cea086297d826092b668d5c86a89a793a` | identical; ahead 0, behind 0 |

## Relevant open upstream PRs
| PR | Head | Base | Scope/overlap | Status here |
|---|---|---|---|---|
| [#24](https://github.com/leonardo-alegria/garlic-llm/pull/24) | `DJTOMATO/garlic-llm:feat/v120-agent-maple-tasks-audio` at `3da1c399` | `e8263d9` | Tool calling, durable task queue, TTS/audio, model switching, Maple engine; ~47 files | Must review; do not duplicate |
| [#25](https://github.com/leonardo-alegria/garlic-llm/pull/25) | `Zeepyro/garlic-llm:modeldir-32k-20261127` at `282242cf` | `e8263d9` | Model directories, live switch and 32K context; overlaps API/engine/UI | Must coordinate with #24 |

## Critical conflict
PR #25 explicitly removes voice/dictation/TTS; PR #24 adds TTS and chat audio. Both modify core API/engine/UI files from the same base. The maintainer must decide the desired combined product direction and merge order. No cherry-pick or independent implementation is approved.

## Candidate unserved requirement
An OpenAI-compatible STT transcription endpoint is not listed in stable v1.20 or PR #24. This is not yet cleared for development: search all upstream branches/issues and coordinate with the maintainer first. Retaining Parakeet and its resource arbitration is a requirement to discuss.

## Active contribution
- Fork-local draft plan PR: [#1](https://github.com/mindfox/garlic-llm/pull/1) (documentation/build-runner bootstrap only; not an upstream product PR).
- Upstream contribution PRs opened by Mindfox: none.
- Runner: `garlic-llm-ci-01` not yet registered/online.
- No Garlic application source changes accepted or claimed.

## Runner/build bootstrap status — 2026-11-28

- OMV runner-control preflight confirmed `mindfox` identity, repo-admin permission and repository-scoped registration-token API availability; the Garlic repo has zero registered runners.
- The dedicated runner container and state directory did not exist at preflight.
- The isolated Docker image build succeeded and produced local image `sha256:c5fd734b2533beeb8ab2b2d5c343a82f87d5a70e154b7f3b38503649f9d6fe17` (~2.35 GB). Runner v2.338.2, OpenOrbis v0.5.4 SHA-256 and Zig v0.17.1 signature verification succeeded.
- The unprivileged container smoke test then failed when Zig tried to create `/home/runner/.cache/zig/tmp` (`AccessDenied`). Therefore the image is **not accepted as runner-ready** and no runner was registered.
- The ephemeral smoke container used `--rm`; the image remains on OMV pending a cache-directory permissions correction and a repeated smoke test. The temporary OMV command script was restored to its original content.
- This is infrastructure preflight only. It is not a Garlic source build, PKG build, PS4 launch test or application acceptance.

## Ongoing awareness
An hourly read-only upstream activity watch is enabled. It covers issues, PRs/reviews/comments, Discussions if enabled, releases, commits/branches/tags and maintainer/contributor activity. The watch reports meaningful changes with links and recommended next steps; it has no write/merge/release authority. Direct upstream re-check remains mandatory before implementation and PR submission.
