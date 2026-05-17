#!/usr/bin/env bash
# Usage:
#   ./grading/grade.sh <submission.md>
#   ./grading/grade.sh submissions/lab11_garcia.md
#
# Grades a single Lab 11 submission using Claude Code.
# Output: Markdown grade report on stdout — redirect to save.
#
# Batch grade all submissions in a directory:
#   for f in submissions/*.md; do
#       ./grading/grade.sh "$f" > "grades/$(basename $f .md)_grade.md"
#       echo "Graded: $f"
#   done

set -euo pipefail

SUBMISSION="${1:?Usage: $0 <path/to/submission.md>}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROMPT_FILE="${SCRIPT_DIR}/grade_prompt.md"

[[ -f "$SUBMISSION" ]] || { echo "ERROR: not found — $SUBMISSION" >&2; exit 1; }
[[ -f "$PROMPT_FILE" ]] || { echo "ERROR: grade_prompt.md not found at $PROMPT_FILE" >&2; exit 1; }

echo "Grading: $SUBMISSION ..." >&2

claude -p "$(cat "$PROMPT_FILE")

---
## STUDENT SUBMISSION

$(cat "$SUBMISSION")"
