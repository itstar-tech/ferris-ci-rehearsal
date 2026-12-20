#!/usr/bin/env bash
set -euo pipefail

app_file="${1:?missing app output path}"
grep -qx "leaf-ok" "$app_file"
grep -qx "mid-ok" "$app_file"
grep -qx "app-ok" "$app_file"
