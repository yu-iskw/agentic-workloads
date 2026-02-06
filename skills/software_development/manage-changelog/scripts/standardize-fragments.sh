#!/bin/bash
# Standardize Changie fragments to use short keys instead of labels
set -e

REPO_ROOT=$(git rev-parse --show-toplevel)
UNRELEASED_DIR="${REPO_ROOT}/.changes/unreleased"

if [[ ! -d ${UNRELEASED_DIR} ]]; then
	echo "No unreleased directory found at ${UNRELEASED_DIR}"
	exit 0
fi

echo "Standardizing fragments in ${UNRELEASED_DIR}..."

# Define mappings as a list of "Label:key" pairs
MAPPINGS=(
	"Features:feat"
	"Bug Fixes:fix"
	"Chores:chore"
	"Refactors:refactor"
	"Documentation:docs"
	"Performance:perf"
	"Tests:test"
)

count=0
for f in "${UNRELEASED_DIR}"/*.yaml; do
	[[ -e ${f} ]] || continue

	for mapping in "${MAPPINGS[@]}"; do
		label="${mapping%%:*}"
		key="${mapping#*:}"

		# Use grep to check if the label exists in the file
		if grep -q "kind: ${label}" "${f}"; then
			# Use -i '' for macOS compatibility
			sed -i '' "s/kind: ${label}/kind: ${key}/g" "${f}"
			((count++))
		fi
	done
done

echo "Standardized ${count} labels across fragments."
