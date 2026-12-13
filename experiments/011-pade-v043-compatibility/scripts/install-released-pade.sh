#!/usr/bin/env bash
# Checksum-install released PADE v0.4.3 for Experiment 011.
# Does not retarget historical Experiment 005-008 source pins.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
DEST="${PADE_INSTALL_DIR:-$ROOT/.work/bin}"
VERSION="v0.4.3"
SOURCE_COMMIT="da6ffc919ee8b4fa7ae324dc6755bb742764433f"
ARCHIVE="pade-${VERSION}-linux-amd64.tar.gz"
EXPECTED_SHA="c9df22217c914f95b06692c9a129d158d876d1ae739e6066c0439f393f065003"
BASE="https://github.com/After-Certainty/pade/releases/download/${VERSION}"
WORKDIR="${PADE_DOWNLOAD_DIR:-$ROOT/.work/pade-v0.4.3}"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) ;;
  *)
    echo "Experiment 011 CI/host install currently pins linux-amd64" >&2
    exit 1
    ;;
esac

mkdir -p "$DEST" "$WORKDIR"
curl --fail --location --silent --show-error --retry 3 \
  "${BASE}/${ARCHIVE}" -o "$WORKDIR/$ARCHIVE"
(
  cd "$WORKDIR"
  printf '%s  %s\n' "$EXPECTED_SHA" "$ARCHIVE" | sha256sum -c -
)
tar -xzf "$WORKDIR/$ARCHIVE" -C "$WORKDIR" pade
install -m 0755 "$WORKDIR/pade" "$DEST/pade"
VERSION_OUTPUT="$("$DEST/pade" --version)"
echo "$VERSION_OUTPUT"
if [[ "$VERSION_OUTPUT" != *"$VERSION"* || "$VERSION_OUTPUT" != *"${SOURCE_COMMIT:0:7}"* ]]; then
  echo "PADE version/source mismatch" >&2
  exit 1
fi
echo "installed_pade=$DEST/pade"
