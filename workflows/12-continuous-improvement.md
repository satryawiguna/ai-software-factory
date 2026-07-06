# Workflow 12: Continuous Improvement

**Lifecycle Phase**: 12 of 12
**Owner**: All Roles
**Quality Gate**: None (feedback loop)

---

## Purpose

Learn from every completed project or feature to improve the AI Software Factory framework, its knowledge base, and team practices.

---

## Inputs

| Input            | Source      |
| ---------------- | ----------- |
| All Artifacts    | All phases  |
| QA Report        | QA Lead     |
| Incident Reports | DevOps Lead |
| Team Feedback    | All roles   |

---

## Steps

### Step 1: Conduct Retrospective

- What went well?
- What could be improved?
- What was surprising?
- What should we start/stop/continue?

### Step 2: Identify Knowledge Gaps

- Which patterns were missing from the knowledge base?
- Which decisions required excessive research?
- Which templates need improvement?

### Step 3: Update Knowledge Base

- Add new architecture patterns to `knowledge/architecture/`
- Add new API patterns to `knowledge/api/`
- Add new database patterns to `knowledge/database/`
- Add new security patterns to `knowledge/security/`

### Step 4: Improve Templates

- Update templates based on lessons learned
- Add missing sections or clarify existing ones
- Improve documentation and examples

### Step 5: Improve Workflows

- Refine workflow steps based on real usage
- Update quality gate criteria
- Improve checklist items

### Step 6: Update the Framework

- Commit improvements to the ASF repository
- Tag a new ASF version if significant
- Share improvements with the community

---

## Outputs

| Output                 | Destination                    |
| ---------------------- | ------------------------------ |
| Updated Knowledge Base | `knowledge/`                   |
| Updated Templates      | `templates/`                   |
| Updated Checklists     | `checklists/`                  |
| Updated Workflows      | `workflows/`                   |
| Retrospective Notes    | `docs/reviews/retrospectives/` |

---

## Quality Gate

No formal quality gate. Improvements are reviewed through normal PR process.
