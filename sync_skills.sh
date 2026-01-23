#!/bin/bash

# Copyright 2026 yu-iskw
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -euo pipefail

# Source directory
SRC_SKILLS="skills/"

# Destination directories
CLAUDE_GLOBAL_SKILLS="${HOME}/.claude/skills/agentic-workloads/"

# Function to sync
sync_dir() {
	local src=$1
	local dest=$2
	if [[ -d ${src} ]]; then
		mkdir -p "${dest}"
		echo "Syncing ${src} to ${dest}..."
		rsync -av --delete --exclude '.gitkeep' "${src}" "${dest}"
	fi
}

echo "Starting agent skills synchronization..."

sync_dir "${SRC_SKILLS}" "${CLAUDE_GLOBAL_SKILLS}"

echo "Agent skills synchronization complete."
