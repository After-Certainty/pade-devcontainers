#!/usr/bin/env bash
# Experiment 011: released PADE v0.4.3 interoperability inside a Dev Container.
# Historical Experiments 001-010 pins remain unchanged.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
PADE_BIN="${PADE_BIN:-$ROOT/.work/bin/pade}"
FIXTURE="$ROOT/experiments/005-material-isolation/fixtures/pade.yaml"
BINDINGS="$ROOT/experiments/005-material-isolation/fixtures/bindings.yaml"
VERSION="v0.4.3"
SOURCE_COMMIT="da6ffc919ee8b4fa7ae324dc6755bb742764433f"

test -x "$PADE_BIN"
VERSION_OUTPUT="$("$PADE_BIN" --version)"
echo "$VERSION_OUTPUT"
if [[ "$VERSION_OUTPUT" != *"$VERSION"* || "$VERSION_OUTPUT" != *"${SOURCE_COMMIT:0:7}"* ]]; then
  echo "PADE version/source mismatch" >&2
  exit 1
fi

"$PADE_BIN" validate -f "$FIXTURE" --bindings "$BINDINGS"
PLAN="$("$PADE_BIN" --json plan -f "$FIXTURE" --bindings "$BINDINGS")"
printf '%s\n' "$PLAN" | grep -q '"apiVersion": "pade.local/v1alpha1"'
printf '%s\n' "$PLAN" | grep -q '"kind": "DevelopmentSession"'
printf '%s\n' "$PLAN" | grep -q '"name": "github.repo.read"'
printf '%s\n' "$PLAN" | grep -q '"bound": true'
echo "plan_ok=github.repo.read bound"

PADE_BIN="$PADE_BIN" bash "$ROOT/experiments/005-material-isolation/scripts/verify-material-isolation.sh"
echo "experiment_011_pade_v043_compatibility=pass"
