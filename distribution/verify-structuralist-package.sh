#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ruby "$script_dir/validate-structuralist-skill.rb"
bash "$script_dir/test-install-structuralist.sh"

echo "Structuralist package checks passed"
