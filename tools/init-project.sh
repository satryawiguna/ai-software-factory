#!/bin/bash
# ASF Init Project — Bootstrap a new ASF-compliant project
# Usage: ./init-project.sh <project-name> [tier: solo|small|standard|full]
# Example: ./init-project.sh my-saas standard

set -e

if [ $# -lt 1 ]; then
  echo "Usage: $0 <project-name> [tier: solo|small|standard|full]"
  echo "Example: $0 my-saas standard"
  exit 1
fi

PROJECT_NAME=$1
TIER=${2:-standard}
ROOT="${PROJECT_NAME}"

echo "🚀 Creating ASF project: ${PROJECT_NAME} (${TIER} tier)"

# Create canonical directory structure
mkdir -p "${ROOT}/docs/decisions"
mkdir -p "${ROOT}/api"
mkdir -p "${ROOT}/database/migrations"
mkdir -p "${ROOT}/database/seeders"
mkdir -p "${ROOT}/frontend"
mkdir -p "${ROOT}/backend"
mkdir -p "${ROOT}/tests/unit"
mkdir -p "${ROOT}/tests/integration"
mkdir -p "${ROOT}/tests/e2e"
mkdir -p "${ROOT}/deployment"
mkdir -p "${ROOT}/assets"
mkdir -p "${ROOT}/.github"

# Create placeholder README
cat > "${ROOT}/README.md" << EOF
# ${PROJECT_NAME}

**ASF Tier**: ${TIER}

## Project Structure
\`\`\`
docs/              ← Engineering artifacts (PRD, Architecture, etc.)
api/               ← OpenAPI specs, Postman collections
database/          ← Migrations, seeders, schema
frontend/          ← Frontend source code
backend/           ← Backend source code
tests/             ← Unit, integration, E2E tests
deployment/        ← Docker, Kubernetes, CI/CD configs
assets/            ← Images, design files
\`\`\`

## Getting Started
\`\`\`bash
# TODO: Add setup instructions
\`\`\`
EOF

# Create placeholder PRD
cat > "${ROOT}/docs/PRD.md" << EOF
---
asf_artifact:
  name: "${PROJECT_NAME} — Product Requirements Document"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-PRD v1.0.0"
  owner: "Product Manager"
  quality_gate: "Gate 2 — PRD Review"
---
# ${PROJECT_NAME} — PRD

<!-- TODO: Fill in PRD content -->
EOF

# Create default .gitignore
cat > "${ROOT}/.gitignore" << EOF
node_modules/
.env
.env.local
dist/
build/
.next/
*.log
.DS_Store
EOF

echo ""
echo "✅ Project '${PROJECT_NAME}' created at ./${ROOT}"
echo ""
echo "Next steps:"
echo "  1. cd ${ROOT}"
echo "  2. Initialize your frontend/backend (e.g., 'npx create-next-app frontend')"
echo "  3. Write your PRD in docs/PRD.md"
echo "  4. Run your first quality gate"
echo ""
