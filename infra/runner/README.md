# Garlic LLM isolated CI runner

Runner `garlic-llm-ci-01`, repository scope `mindfox/garlic-llm`, custom labels `garlic-llm`, `ps4-homebrew`, `openorbis` in addition to standard labels. Docker container name: `garlic-llm-ci-01`; image: `garlic-llm-ci:runner-2.338.2-openorbis-0.5.4-zig-0.17.1`. Dedicated workdir: `/srv/mergerfs/media_pool/homes/mindfox/projects/garlic-llm-runner/work`.

No Docker socket, privileged mode or unrelated host mounts. Build dependencies are inside the image. Registration token is supplied through a tmpfs file, not stored in container environment or repository. Workflows must require all custom labels and reject external-fork PRs.

Build from repository root: `docker build -f infra/runner/Dockerfile -t garlic-llm-ci:runner-2.338.2-openorbis-0.5.4-zig-0.17.1 infra/runner`.

Image build does not prove Garlic compiles. Full `python3 build_chat.py` PKG creation is a separate acceptance gate.
