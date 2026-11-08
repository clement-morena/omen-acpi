#!/usr/bin/env bash
#
# Copyright (C) 2026 Paolo De Marinis
# SPDX-License-Identifier: GPL-3.0-or-later
#
set -Eeuo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
OMEN="$ROOT/omen-acpi"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT

help_text="$("$OMEN" --help)"
grep -Fq 'omen-acpi {install|repair|sync|status|remove|enable-kernel-sync|disable-kernel-sync}' <<<"$help_text"
grep -Fq 'Asks for sudo' <<<"$help_text"
grep -Fq 'Automatically refresh the rEFInd stanza after kernel or initrd updates' <<<"$(
    grep -F 'ask_yes_no "Automatically refresh the rEFInd stanza after kernel or initrd updates?"' "$OMEN"
)"
grep -Fq -- '--yes' <<<"$help_text"
grep -Fq -- '--kernel' <<<"$help_text"
grep -Fq -- '--internal-sync --kernel' "$OMEN"
grep -Fq 'dpkg --compare-versions' "$OMEN"
grep -Fq 'kernel_sync' <<<"$(grep -n 'kernel_sync=' "$OMEN")"
grep -Fq 'escalate_root()' "$OMEN"
grep -Fq 'escalate_root --internal-sync' "$OMEN"
grep -Fq 'escalate_root --internal-enable-kernel-sync' "$OMEN"
grep -Fq 'escalate_root --internal-disable-kernel-sync' "$OMEN"
grep -Fq 'escalate_root --internal-repair' "$OMEN"
grep -Fq 'escalate_root --internal-remove' "$OMEN"
grep -Fq 'escalate_root --internal-install' "$OMEN"
grep -Fq 'escalate_root --internal-preflight' "$OMEN"

report="$("$OMEN" --internal-report-kernel-sync)"
[[ "$report" == "kernel_sync=disabled" || "$report" == kernel_sync=enabled* ]]

printf 'kernel-sync: PASS\n'
