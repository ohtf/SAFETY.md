#!/usr/bin/env sh
# SPDX-FileCopyrightText: 2026 Marcus Baw
# SPDX-FileCopyrightText: 2026 Baw Medical Ltd
# SPDX-FileCopyrightText: 2026 Open Health Technology Foundation
# SPDX-License-Identifier: MIT
set -eu

# Backwards-compatible wrapper. The skill pack now uses a harness-neutral installer name.
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec "$script_dir/install-skills.sh" "$@"
