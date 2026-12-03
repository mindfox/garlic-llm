FROM debian:12-slim
ARG ACTIONS_RUNNER_VERSION=2.338.2
ARG ACTIONS_RUNNER_SHA256=baebf204307bac6193480852732f0aba2ae97b6c5597c244f4d5558390147c40
ARG OPENORBIS_VERSION=0.5.4
ARG OPENORBIS_SHA256=3c7cd5bb593ca74fa1c13fd59f3938dc0fc07985167f7275063019e63abe4526
ARG ZIG_VERSION=0.17.1
ARG ZIG_PUBKEY=RWSGOq2NVecA2UPNdBUZykf1CCb147pkmdtYxgb3Ti+JO/wCYvhbAb/U
ENV DEBIAN_FRONTEND=noninteractive HOME=/home/runner GARLIC_TOOLCHAIN=/opt/garlic-toolchain
RUN apt-get update && apt-get install -y --no-install-recommends bash ca-certificates curl file git gzip libcurl4 libgcc-s1 libicu72 libkrb5-3 libssl3 libstdc++6 libunwind8 minisign python3 python3-numpy python3-pil tar xz-utils zlib1g && rm -rf /var/lib/apt/lists/* && groupadd --gid 1001 runner && useradd --uid 1001 --gid 1001 --create-home --shell /bin/bash runner && mkdir -p /opt/actions-runner /opt/garlic-toolchain/OpenOrbis/PS4Toolchain /opt/garlic-toolchain/zig /home/runner/_work && chown -R runner:runner /opt/actions-runner /home/runner
RUN curl --fail --silent --show-error --location --retry 3 "https://github.com/actions/runner/releases/download/v${ACTIONS_RUNNER_VERSION}/actions-runner-linux-x64-${ACTIONS_RUNNER_VERSION}.tar.gz" -o /tmp/actions-runner.tar.gz && echo "${ACTIONS_RUNNER_SHA256}  /tmp/actions-runner.tar.gz" | sha256sum --check --status && tar -xzf /tmp/actions-runner.tar.gz -C /opt/actions-runner && rm /tmp/actions-runner.tar.gz && chown -R runner:runner /opt/actions-runner
RUN curl --fail --silent --show-error --location --retry 3 "https://github.com/OpenOrbis/OpenOrbis-PS4-Toolchain/releases/download/v${OPENORBIS_VERSION}/toolchain-llvm-18.tar.gz" -o /tmp/openorbis.tar.gz && echo "${OPENORBIS_SHA256}  /tmp/openorbis.tar.gz" | sha256sum --check --status && tar -xzf /tmp/openorbis.tar.gz --strip-components=2 -C /opt/garlic-toolchain/OpenOrbis/PS4Toolchain && rm /tmp/openorbis.tar.gz && test -f /opt/garlic-toolchain/OpenOrbis/PS4Toolchain/include/orbis/Net.h && test -f /opt/garlic-toolchain/OpenOrbis/PS4Toolchain/link.x && test -x /opt/garlic-toolchain/OpenOrbis/PS4Toolchain/bin/linux/PkgTool.Core && test -x /opt/garlic-toolchain/OpenOrbis/PS4Toolchain/bin/linux/create-fself
RUN curl --fail --silent --show-error --location --retry 3 "https://ziglang.org/download/${ZIG_VERSION}/zig-x86_64-linux-${ZIG_VERSION}.tar.xz" -o /tmp/zig.tar.xz && curl --fail --silent --show-error --location --retry 3 "https://ziglang.org/download/${ZIG_VERSION}/zig-x86_64-linux-${ZIG_VERSION}.tar.xz.minisig" -o /tmp/zig.tar.xz.minisig && minisign -Vm /tmp/zig.tar.xz -x /tmp/zig.tar.xz.minisig -P "${ZIG_PUBKEY}" && mkdir -p /tmp/zig && tar -xJf /tmp/zig.tar.xz --strip-components=1 -C /tmp/zig && cp -a /tmp/zig/. /opt/garlic-toolchain/zig/ && rm -rf /tmp/zig /tmp/zig.tar.xz /tmp/zig.tar.xz.minisig && /opt/garlic-toolchain/zig/zig version && /opt/garlic-toolchain/zig/zig cc --version && /opt/garlic-toolchain/zig/zig ld.lld --version
COPY entrypoint.sh /usr/local/bin/garlic-runner-entrypoint
RUN chmod 0755 /usr/local/bin/garlic-runner-entrypoint && chown -R root:root /opt/garlic-toolchain && chmod -R a+rX /opt/garlic-toolchain
USER runner:runner
WORKDIR /opt/actions-runner
ENTRYPOINT ["/usr/local/bin/garlic-runner-entrypoint"]
