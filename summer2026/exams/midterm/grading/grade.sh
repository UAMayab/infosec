#!/usr/bin/env bash
# ============================================================
#  Operation IRON CURTAIN — Automated grading via Claude Code
#
#  Usage:
#    bash grading/grade.sh path/to/student_submission.md
#
#  Requires: claude (Claude Code CLI) in PATH.
# ============================================================
set -e

SUBMISSION="${1:?Usage: grade.sh <submission.md>}"
PROMPT_FILE="$(dirname "$0")/rubric.md"

if [ ! -f "$SUBMISSION" ]; then
    echo "[ERROR] Submission file not found: $SUBMISSION"
    exit 1
fi

if [ ! -f "$PROMPT_FILE" ]; then
    echo "[ERROR] Rubric file not found: $PROMPT_FILE"
    exit 1
fi

claude -p "$(cat "$PROMPT_FILE")

---
## STUDENT SUBMISSION

$(cat "$SUBMISSION")"
