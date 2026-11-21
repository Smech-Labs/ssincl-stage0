#!/bin/bash
# P2a: pin crosstool-NG + sources, build the stage0 DAG, run the rule-5 gate.
set -uo pipefail
B=/home/smech/ssincl
BIN=$B/boot0/target/release/boot0
cd $B/stage0
echo "== start $(date -u)"
[ -f keys/boot0.secret ] || $BIN --base . keygen
$BIN --base . fetch --pin || { echo "== FAILED at fetch $(date -u)"; exit 1; }
$BIN --base . build || { echo "== FAILED at build $(date -u)"; exit 1; }
$BIN --base . gate --selftest; rc=$?
echo "== end $(date -u) gate rc=$rc"
