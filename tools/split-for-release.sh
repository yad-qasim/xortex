#!/bin/bash
# Split the ISO into GitHub-release-compatible parts (<2GB each)
cd "$(dirname "$0")/.."
ISO="${1:-xortex-1.3.iso}"
split -b 1500m -d "$ISO" "${ISO}.part-"
sha256sum "$ISO" > SHA256SUMS
echo "Parts created. Upload all part-* files + SHA256SUMS to the GitHub release."
echo "Users reassemble with: cat ${ISO}.part-* > ${ISO}"
