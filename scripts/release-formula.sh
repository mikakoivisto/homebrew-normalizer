#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <release-tag>" >&2
  exit 64
fi

tag="$1"
if [[ ! "$tag" =~ ^v?[0-9][0-9A-Za-z._+-]*$ ]]; then
  echo "release tag must start with a version number (for example v0.1.0)" >&2
  exit 64
fi

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
template="$root/Formula/normalizer.rb.template"
formula="$root/Formula/normalizer.rb"
archive_url="https://github.com/mikakoivisto/normalizer/archive/refs/tags/${tag}.tar.gz"

checksum="$(curl --fail --location --silent --show-error "$archive_url" | shasum -a 256 | awk '{print $1}')"
if [[ ! "$checksum" =~ ^[0-9a-f]{64}$ ]]; then
  echo "could not calculate an archive SHA-256" >&2
  exit 1
fi

version="${tag#v}"
sed \
  -e "s/__TAG__/${tag}/g" \
  -e "s/__VERSION__/${version}/g" \
  -e "s/__SHA256__/${checksum}/g" \
  "$template" > "$formula"

echo "Rendered $formula for $tag"
