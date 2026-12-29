#!/bin/bash
set -e

HERE=$(cd "$(dirname "$0")" && pwd)
MANIFEST="$HERE/local_manifest.xml"

case "${1:-}" in
  6.6|bsp-klee-w-oss)
    REV="bsp-klee-w-oss"
    LABEL="Linux 6.6 (bsp-klee-w-oss)"
    ;;
  7.3|lineage-25.0)
    REV="lineage-25.0"
    LABEL="Linux 7.3 (lineage-25.0)"
    ;;
  *)
    echo "Usage: $0 <6.6|7.3>" >&2
    exit 1
    ;;
esac

sed -i -E \
  's/(name="(android_kernel|android_kernel_device_modules|android_vendor_mediatek_kernel_modules)"[^>]*revision=")[^"]+(")/\1'"$REV"'\3/' \
  "$MANIFEST"

echo "Switched kernel manifest to $LABEL"
