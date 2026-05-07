#!/usr/bin/env bash
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
missing=0

required_files=(
  "README.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "docs/architecture.md"
  "docs/public-overview.md"
  "docs/public-private-boundaries.md"
  "docs/student-data-exclusion.md"
  "docs/status-language.md"
  "docs/review-before-publishing.md"
  "docs/graphs/schools-public-system-map.md"
  "docs/graphs/public-private-boundary-map.md"
  "docs/graphs/report-flow-map.md"
  "docs/graphs/student-data-exclusion-map.md"
  "templates/public-overview.template.md"
  "templates/school-status-update.template.md"
  "templates/review-checklist.template.md"
  "examples/README.md"
  "examples/synthetic-school-overview-example.md"
  "scripts/validate-schools-public-docs.sh"
)

required_graph_sections=(
  "## Purpose"
  "## Mermaid Diagram"
  "## Interpretation Notes"
  "## Boundary Notes"
  "## Follow-Up Actions"
)

printf "218-network repository validation: schools-public-docs
"
printf "Root: %s

" "$ROOT_DIR"

for file in "${required_files[@]}"; do
  if [ -f "$ROOT_DIR/$file" ]; then
    printf "PASS  %s
" "$file"
  else
    printf "FAIL  %s
" "$file"
    missing=$((missing + 1))
  fi
done

printf "
Graph section checks
"
for graph in "$ROOT_DIR"/docs/graphs/*.md; do
  [ -f "$graph" ] || continue
  rel="${graph#$ROOT_DIR/}"
  for section in "${required_graph_sections[@]}"; do
    if grep -qF "$section" "$graph"; then
      printf "PASS  %s contains %s
" "$rel" "$section"
    else
      printf "FAIL  %s missing %s
" "$rel" "$section"
      missing=$((missing + 1))
    fi
  done
done

printf "
Status and boundary checks
"
for term in planned scaffolded published released paused deprecated "private/not-public"; do
  pattern="\`$term\`"
  if grep -RqsF "$pattern" "$ROOT_DIR" --exclude-dir=.git; then
    printf "PASS  status label present: %s
" "$term"
  else
    printf "FAIL  status label missing: %s
" "$term"
    missing=$((missing + 1))
  fi
done

if grep -RInE '(api[_-]?key|secret|token|password)[[:space:]]*[:=][[:space:]]*[^[:space:]]+' "$ROOT_DIR" --exclude-dir=.git; then
  printf "FAIL  possible secret assignment found
"
  missing=$((missing + 1))
else
  printf "PASS  no obvious secret assignments found
"
fi

if grep -RInE 'Status[[:space:]]*:[[:space:]]*(live|active|operational|deployed)' "$ROOT_DIR" --exclude-dir=.git; then
  printf "FAIL  unsupported live/active/deployed status phrasing found
"
  missing=$((missing + 1))
else
  printf "PASS  no unsupported live/active/deployed status phrasing found
"
fi

printf "
Validation result
"
if [ "$missing" -eq 0 ]; then
  printf "PASS  schools-public-docs validation passed
"
  exit 0
fi

printf "FAIL  schools-public-docs validation failed with %s issue(s)
" "$missing"
exit 1
