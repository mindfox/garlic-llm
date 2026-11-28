#!/usr/bin/env bash
set -Eeuo pipefail
cd /opt/actions-runner
: "${RUNNER_URL:?RUNNER_URL required}"
: "${RUNNER_NAME:?RUNNER_NAME required}"
: "${RUNNER_LABELS:?RUNNER_LABELS required}"
: "${RUNNER_WORKDIR:=/home/runner/_work}"
if [[ ! -f .runner ]]; then
  token_file=/run/secrets/runner-token
  for _ in $(seq 1 300); do [[ -s "$token_file" ]] && break; sleep 1; done
  [[ -s "$token_file" ]] || { echo GARLIC_RUNNER_REGISTRATION_TOKEN_NOT_SUPPLIED >&2; exit 20; }
  token="$(cat "$token_file")"
  rm -f "$token_file"
  [[ -n "$token" ]] || { echo GARLIC_RUNNER_REGISTRATION_TOKEN_EMPTY >&2; exit 21; }
  ./config.sh --unattended --url "$RUNNER_URL" --token "$token" --name "$RUNNER_NAME" --labels "$RUNNER_LABELS" --work "$RUNNER_WORKDIR"
  unset token
  echo "GARLIC_RUNNER_CONFIGURED name=$RUNNER_NAME labels=$RUNNER_LABELS"
fi
exec ./run.sh
