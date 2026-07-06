#!/bin/bash
# ASF Generate Quality Report — Scaffold a quality report from checklist completion
# Usage: ./generate-quality-report.sh <artifact-name> <gate-number> <decision>
# Example: ./generate-quality-report.sh "PRD v1.0.0" 2 "Approved"

set -e

ARTIFACT_NAME=$1
GATE_NUMBER=$2
DECISION=${3:-"Revision Required"}
REPORT_DATE=$(date +%Y-%m-%d)

if [ -z "$ARTIFACT_NAME" ] || [ -z "$GATE_NUMBER" ]; then
  echo "Usage: $0 <artifact-name> <gate-number> [decision]"
  echo "  artifact-name: e.g., 'PRD v1.0.0'"
  echo "  gate-number: 1-9"
  echo "  decision: Approved / Approved with Recommendations / Revision Required / Rejected"
  echo ""
  echo "Example: $0 'Architecture Document v1.0.0' 3 'Approved with Recommendations'"
  exit 1
fi

# Map gate number to name
case $GATE_NUMBER in
  1) GATE_NAME="Discovery Review" ;;
  2) GATE_NAME="PRD Review" ;;
  3) GATE_NAME="Architecture Review" ;;
  4) GATE_NAME="Database Review" ;;
  5) GATE_NAME="API Review" ;;
  6) GATE_NAME="UI/UX Review" ;;
  7) GATE_NAME="Implementation Review" ;;
  8) GATE_NAME="QA Review" ;;
  9) GATE_NAME="Deployment Review" ;;
  *) echo "❌ Invalid gate number: $GATE_NUMBER (must be 1-9)"; exit 1 ;;
esac

OUTPUT_FILE="docs/reviews/gate-${GATE_NUMBER}-review.md"
mkdir -p "docs/reviews"

cat > "$OUTPUT_FILE" << EOF
---
asf_artifact:
  name: "Quality Report — ${ARTIFACT_NAME}"
  version: "0.1.0"
  status: "Draft"
  specification: "AES-QR v1.0.0"
  owner: "QA Lead"
  created: "${REPORT_DATE}"
  quality_gate: "Gate ${GATE_NUMBER} — ${GATE_NAME}"
---

# Quality Report — ${ARTIFACT_NAME}

## 1. Review Summary

| Field | Value |
|-------|-------|
| **Artifact Reviewed** | ${ARTIFACT_NAME} |
| **Review Date** | ${REPORT_DATE} |
| **Gate** | Gate ${GATE_NUMBER} — ${GATE_NAME} |
| **Overall Decision** | ${DECISION} |

## 2. Validation Summary

<!-- TODO: Describe what was validated and key findings -->

## 3. Findings

| ID | Category | Severity | Description | Location | Recommendation |
|----|----------|----------|-------------|----------|----------------|
| F-001 | | | | | |

<!-- Add findings above. Use: Critical/Major/Minor/Suggestion -->

## 4. Quality Scores

| Dimension | Score (1-5) | Notes |
|-----------|-------------|-------|
| Completeness | | |
| Accuracy | | |
| Consistency | | |
| Traceability | | |
| Clarity | | |
| Security Impact | | |
| Performance Impact | | |
| Testability | | |

## 5. Decision

**Decision**: ${DECISION}

**Required Revisions**: <!-- List specific changes needed if Revision Required -->

**Deadline**: <!-- Date -->
EOF

echo "✅ Quality report created at ${OUTPUT_FILE}"
echo ""
echo "Next: Edit ${OUTPUT_FILE} to fill in findings and scores."
echo ""
