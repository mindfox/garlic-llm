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
