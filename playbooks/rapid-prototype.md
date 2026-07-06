# Playbook: Rapid Prototype / MVP

**Use when**: You need to validate an idea quickly before committing to full ASF lifecycle

---

## Overview

The full ASF lifecycle is designed for production software. For prototypes and MVPs, use a fast-tracked version that focuses on learning over completeness.

---

## Fast-Track Lifecycle

### Step 1: One-Page Product Brief (1-2 hours)

Instead of a full PRD, write a single-page brief:

- Problem statement (2-3 sentences)
- Target user (who will use this?)
- Core hypothesis (what do we need to learn?)
- Success criteria (how do we know if it worked?)
- Key features (list, not detailed specs)

### Step 2: Architecture Sketch (1 hour)

- Draw the system on a whiteboard (or Mermaid sketch)
- Decide technology stack (use what you know — speed matters)
- Note 2-3 key decisions

### Step 3: Build (1-5 days)

- Build the smallest possible version
- **Only implement what's needed to test the hypothesis**
- Skip: formal error handling, edge cases, performance optimization, full test coverage
- Keep: core functionality, basic error states, enough logging to debug

### Step 4: Test with Real Users

- Put the prototype in front of actual users
- Observe, don't guide
- Take notes on confusion, delight, and abandonment

### Step 5: Decide

- **Pivot**: The hypothesis was wrong. Change direction.
- **Persevere**: The hypothesis was right. Build the full version with ASF.
- **Kill**: The idea doesn't work. Move on.

---

## What to Skip

| ASF Element           | Skip?     | Notes                              |
| --------------------- | --------- | ---------------------------------- |
| Full PRD              | ✅ Skip   | Use 1-page brief instead           |
| Quality Gates         | ✅ Skip   | Peer review only                   |
| Formal testing        | ⚠️ Reduce | Manual testing of core flow        |
| Documentation         | ✅ Skip   | Brief + code comments only         |
| Architecture ADRs     | ✅ Skip   | Note key decisions in brief        |
| Deployment automation | ⚠️ Reduce | Simple deploy (e.g., `fly deploy`) |
| Monitoring            | ✅ Skip   | Basic error logging only           |

---

## What NOT to Skip

**Never skip**:

- Input validation (prevent security issues)
- Basic error handling (prevent data loss)
- HTTPS (protect user data)
- Secrets management (no hardcoded API keys)

---

## Transition to Full ASF

If the prototype succeeds:

1. Write a proper PRD from the prototype's learnings
2. Design proper architecture (refactor as needed)
3. Follow full ASF lifecycle from here forward
4. Keep the prototype's code as reference, but expect to rewrite most of it

---

## When NOT to Use This Playbook

- **Production software** — use full ASF lifecycle
- **Customer-facing with real data** — at minimum, use standard tier
- **Compliance-regulated projects** — never skip gates for regulated work
