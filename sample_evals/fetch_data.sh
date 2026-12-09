#!/bin/bash
# Download the task data files into each task's environment/task_data/.
#
# The files are published as assets on this repo's release, not stored in git.
# Run from anywhere; paths are resolved relative to this script.
#
#   ./fetch_data.sh            download everything
#   ./fetch_data.sh eval-257874   download one task's data

set -euo pipefail

REPO="${IMMUNEBENCH_REPO:-latchbio/ImmuneBench-Autoimmunity}"
TAG="${IMMUNEBENCH_DATA_TAG:-data-v1}"
BASE="https://github.com/${REPO}/releases/download/${TAG}"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# task : filename in task_data : release asset name : sha256
MANIFEST="
eval-246761:dataset_node_01.h5ad:eval-246761__dataset_node_01.h5ad:fb0ff0efab78e9363dc65ba127ef8744a9dae6f94a29e898e9f3ea8e8e0e6f2f
eval-246761:dataset_node_07.csv.gz:eval-246761__dataset_node_07.csv.gz:d6c110885a4af679917005e17c1922eb1303b6a41d27f2bfbd3bde29d214bdac
eval-257874:dataset_node_01.h5ad:eval-257874__dataset_node_01.h5ad:d0b137ac4db25dcb6f49052434dce9cf7c24c6b71c9eaf919e010fa9a59a52af
eval-257874:dataset_node_02.tsv:eval-257874__dataset_node_02.tsv:b8e535849f59282a550bfe44f3c4f2df56f7dd9308fec4346df0df31c1e2c6b0
eval-257905:dataset_node_01.h5ad:eval-257874__dataset_node_01.h5ad:d0b137ac4db25dcb6f49052434dce9cf7c24c6b71c9eaf919e010fa9a59a52af
eval-257905:dataset_node_02.tsv:eval-257874__dataset_node_02.tsv:b8e535849f59282a550bfe44f3c4f2df56f7dd9308fec4346df0df31c1e2c6b0
eval-257905:dataset_node_05.h5ad:eval-257905__dataset_node_05.h5ad:2bb50183e6aa15225e00b14b7b225b2655485e453c4839b23ff4d747add7969e
"

want="${1:-all}"

sha256_of() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$1" | cut -d' ' -f1
    else
        shasum -a 256 "$1" | cut -d' ' -f1
    fi
}

while IFS=: read -r task filename asset sha; do
    [ -z "$task" ] && continue
    if [ "$want" != "all" ] && [ "$want" != "$task" ]; then
        continue
    fi

    dest_dir="${here}/${task}/environment/task_data"
    dest="${dest_dir}/${filename}"
    mkdir -p "$dest_dir"

    if [ -f "$dest" ] && [ "$(sha256_of "$dest")" = "$sha" ]; then
        echo "ok    ${task}/${filename} (already present)"
        continue
    fi

    echo "get   ${task}/${filename}"
    curl -fL --progress-bar -o "${dest}.part" "${BASE}/${asset}"

    got="$(sha256_of "${dest}.part")"
    if [ "$got" != "$sha" ]; then
        rm -f "${dest}.part"
        echo "FAIL  ${task}/${filename}: sha256 mismatch" >&2
        echo "      expected ${sha}" >&2
        echo "      got      ${got}" >&2
        exit 1
    fi
    mv "${dest}.part" "$dest"
    echo "ok    ${task}/${filename}"
done <<< "$MANIFEST"

echo "done"
