#!/bin/bash
# ASF Validate Artifact — Validate an artifact against its AES schema
# Usage: ./validate-artifact.sh <artifact-path> [schema-path]
# Example: ./validate-artifact.sh ../my-project/docs/PRD.md

set -e

ARTIFACT_PATH=$1
SCHEMA_PATH=$2

if [ -z "$ARTIFACT_PATH" ]; then
  echo "Usage: $0 <artifact-path> [schema-path]"
  echo "Example: $0 docs/PRD.md"
  echo ""
  echo "If schema-path is omitted, it's inferred from the artifact's specification field."
  exit 1
fi

# Check if ajv is installed
if ! command -v ajv &> /dev/null; then
  echo "⚠️  ajv-cli not found. Install with: npm install -g ajv-cli"
  echo "Falling back to basic frontmatter check..."
  
  # Basic frontmatter check
  if head -1 "$ARTIFACT_PATH" | grep -q "^---"; then
    echo "✅ YAML frontmatter found"
    # Extract and validate basic fields
    if grep -q "specification:" "$ARTIFACT_PATH"; then
      SPEC=$(grep "specification:" "$ARTIFACT_PATH" | head -1 | sed 's/.*: //')
      echo "   Specification: $SPEC"
    fi
    if grep -q "status:" "$ARTIFACT_PATH"; then
      STATUS=$(grep "status:" "$ARTIFACT_PATH" | head -1 | sed 's/.*: //')
      echo "   Status: $STATUS"
    fi
    echo ""
    echo "⚠️  Full schema validation requires ajv-cli."
    echo "   Install: npm install -g ajv-cli"
  else
    echo "❌ No YAML frontmatter found in $ARTIFACT_PATH"
    exit 1
  fi
  
  exit 0
fi

# Full schema validation with ajv
if [ -z "$SCHEMA_PATH" ]; then
  # Infer schema from specification field
  SPEC=$(grep "specification:" "$ARTIFACT_PATH" | head -1 | sed 's/.*: //' | sed 's/ v.*//' | tr '[:upper:]' '[:lower:]')
  SCHEMA_PATH="../asf/schemas/${SPEC}.schema.json"
fi

if [ ! -f "$SCHEMA_PATH" ]; then
  echo "❌ Schema not found: $SCHEMA_PATH"
  exit 1
fi

echo "🔍 Validating $ARTIFACT_PATH against $SCHEMA_PATH..."
ajv validate -s "$SCHEMA_PATH" -r "../asf/schemas/artifact-metadata.schema.json" -d "$ARTIFACT_PATH" --strict

if [ $? -eq 0 ]; then
  echo "✅ Validation passed!"
else
  echo "❌ Validation failed."
  exit 1
fi
