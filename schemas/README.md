# ASF Schemas

This directory contains JSON Schema (2020-12) definitions for validating ASF engineering artifacts.

---

# Purpose

JSON Schemas provide machine-validatable structure definitions for every artifact type in the AI Software Factory.

They enable:

- Automated validation of artifact structure in CI/CD pipelines
- IDE autocompletion and validation for YAML/Markdown frontmatter
- Consistent artifact structure across teams and projects
- Early detection of missing sections or invalid metadata

---

# Schema Organization

| File                            | Validates                                                           |
| ------------------------------- | ------------------------------------------------------------------- |
| `artifact-metadata.schema.json` | Shared YAML frontmatter — reused by all artifact schemas via `$ref` |
| `aes-prd.schema.json`           | PRD structure                                                       |
| `aes-arch.schema.json`          | Architecture Document structure                                     |
| `aes-db.schema.json`            | Database Design structure                                           |
| `aes-api.schema.json`           | API Specification structure                                         |
| `aes-async.schema.json`         | Async/Event API Specification structure                             |
| `aes-ui.schema.json`            | UI/UX Specification structure                                       |
| `aes-plan.schema.json`          | Implementation Plan structure                                       |
| `aes-test.schema.json`          | Test Plan structure                                                 |
| `aes-deploy.schema.json`        | Deployment Guide structure                                          |
| `aes-qr.schema.json`            | Quality Report structure                                            |

---

# Naming Conventions

- **File names**: kebab-case matching the AES spec name (e.g., `aes-prd.schema.json`)
- **Schema `$id`**: `https://asf.example.com/schemas/aes-prd.schema.json`
- **Schema versioning**: Version field in schema matches the AES spec version
- **Properties**: camelCase for JSON Schema properties

---

# Reusable Schema Pattern

All artifact schemas reference `artifact-metadata.schema.json` for the shared metadata block:

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://asf.example.com/schemas/aes-prd.schema.json",
  "title": "PRD Artifact",
  "allOf": [
    { "$ref": "artifact-metadata.schema.json" },
    {
      "type": "object",
      "properties": {
        "sections": { ... }
      },
      "required": ["sections"]
    }
  ]
}
```

---

# Validation Commands

Using `ajv` (Another JSON Validator):

```bash
# Validate a single artifact
ajv validate -s schemas/aes-prd.schema.json -d path/to/PRD.yaml --strict

# Validate with metadata schema reference resolution
ajv validate -s schemas/aes-prd.schema.json \
  -d path/to/PRD.yaml \
  -r schemas/artifact-metadata.schema.json \
  --strict
```

Using `yarn`/`npm`:

```bash
npm install -g ajv-cli
```

---

# CI Integration

In `.github/workflows/docs-validation.yml`:

```yaml
- name: Validate PRD Schema
  run: |
    ajv validate -s schemas/aes-prd.schema.json \
      -r schemas/artifact-metadata.schema.json \
      -d docs/PRD.yaml --strict
```

---

# Schema Versioning

Schemas follow the version of the AES spec they validate:

- `artifact-metadata.schema.json` — independent version (changes affect all schemas)
- Each AES schema — version matches its AES spec

When making changes:

- **MAJOR**: Breaking structure changes (new required section, removed section)
- **MINOR**: New optional fields or sections
- **PATCH**: Bug fixes, description improvements
