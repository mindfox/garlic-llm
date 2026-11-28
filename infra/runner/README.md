# Garlic LLM isolated CI runner

Runner: `garlic-llm-ci-01`, repository scope `mindfox/garlic-llm`, custom labels `garlic-llm`, `ps4-homebrew`, `openorbis` plus standard GitHub labels. Container/image names are defined by the runner provisioning manifest. Dedicated workdir is supplied by the OMV deployment configuration; no host-specific absolute paths belong in this public repository.

The runner has no Docker socket, privileged mode or unrelated host mounts. Build dependencies are inside the pinned image. Registration token is passed through a tmpfs secret file, never stored in the repository or container environment. Workflows must require all custom labels and reject external-fork PRs.

Build from repository root: `docker build -f infra/runner/Dockerfile -t garlic-llm-ci:runner-2.338.2-openorbis-0.5.4-zig-0.17.1 infra/runner`.

An image build proves only tool installation. Full `python3 build_chat.py` PKG creation and real-console launch are separate acceptance gates.
