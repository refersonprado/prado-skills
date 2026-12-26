---
name: pr-writer
description: Draft an English Conventional Commit title and high-signal PR/MR body with visual summary, evidence, and merge danger.
disable-model-invocation: true
---

# PR Writer

Generate a crisp commit message and PR/MR body strictly from the **ground-truth diff** and observed verification.

## Commit / PR Title

Use English **Conventional Commits**: `<type>(<optional-scope>): <short imperative summary>` (`feat`, `fix`, `refactor`, `test`, `docs`, `chore`).

## PR Body Template

```markdown
## Summary

<smallest visual that clarifies the change: shallow file tree, call tree, diff sketch, or Mermaid diagram>

## Evidence

- **Before:** <failing test, old behavior, or output>
- **After:** <passing test, new behavior, or observed output>

## Merge Danger

**Door:** <one-way or two-way>
**Blast Radius:** <one-word scope, e.g., local, module, api, global>

<optional: 1–2 lines on rollback or consumer impact>
```

## Rules

- Pick **one** smallest visual that makes the change obvious; skip preamble and prose noise.
- Quote only test/command results actually observed in this session; label unrun checks as *unverified*.
- Classify **one-way** doors (migrations, deletions, breaking APIs) honestly; **two-way** doors are cheap to roll back.

## Done Bar

- Title follows Conventional Commits in English.
- Summary visual matches the real diff.
- Evidence reports honest before/after status and Merge Danger specifies both **Door** and **Blast Radius**.
