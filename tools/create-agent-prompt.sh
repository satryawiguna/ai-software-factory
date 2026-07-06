#!/bin/bash
# ASF Create Agent Prompt — Scaffold a new prompt file from agent definition
# Usage: ./create-agent-prompt.sh <agent-name> <prompt-name> <description>
# Example: ./create-agent-prompt.sh "database-architect" "Design Index Strategy" "Design database indexes for known query patterns"

set -e

AGENT_NAME=$1
PROMPT_NAME=$2
PROMPT_DESC=$3

if [ -z "$AGENT_NAME" ] || [ -z "$PROMPT_NAME" ]; then
  echo "Usage: $0 <agent-name> <prompt-name> [description]"
  echo "  agent-name: kebab-case, e.g., 'database-architect'"
  echo "  prompt-name: short name, e.g., 'design-index-strategy'"
  echo ""
  echo "Example: $0 api-architect design-pagination 'Design pagination for API endpoints'"
  exit 1
fi

# Convert to kebab-case for filename
FILENAME=$(echo "${AGENT_NAME}-${PROMPT_NAME}" | tr ' ' '-' | tr '[:upper:]' '[:lower:]')
OUTPUT_FILE="../prompts/${FILENAME}.md"

# Get agent display name (capitalize, replace hyphens with spaces)
AGENT_DISPLAY=$(echo "$AGENT_NAME" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')

cat > "$OUTPUT_FILE" << EOF
# ${PROMPT_DESC:-$PROMPT_NAME}

**Role**: ${AGENT_DISPLAY}

---

## Context

<!-- TODO: Describe when and why to use this prompt -->

## Instructions

1. <!-- Step 1 -->
2. <!-- Step 2 -->
3. <!-- Step 3 -->

## Output Format

<!-- TODO: Describe expected output format -->

## Quality Checklist

- [ ] <!-- Criterion 1 -->
- [ ] <!-- Criterion 2 -->
EOF

echo "✅ Prompt created at ${OUTPUT_FILE}"
echo "Role: ${AGENT_DISPLAY}"
echo "Description: ${PROMPT_DESC:-$PROMPT_NAME}"
echo ""
echo "Next steps:"
echo "  1. Edit ${OUTPUT_FILE} to fill in instructions"
echo "  2. Optionally create a Copilot prompt at: .github/prompts/${FILENAME}.prompt.md"
echo ""
