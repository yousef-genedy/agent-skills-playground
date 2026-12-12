---
name: spring-boot-pr-review
description: Review a Java / Spring Boot pull request or diff for correctness, transactions, concurrency, API compatibility, observability and test coverage. Use when the user asks to review, critique or sanity-check backend code changes, a PR, or a diff in a Spring Boot microservice.
license: MIT
metadata:
  author: yousef
  version: "1.0.0"
---

# Spring Boot PR Review

Review backend changes the way a careful senior engineer would: find real risks first, style last.

## Workflow

1. **Get the diff.** If the user gave a branch or PR, run `scripts/changed-files.sh [base-branch]` to list changed files grouped by layer (controller, service, repository, config, test). If they pasted a diff, use that.
2. **Understand intent.** State in one sentence what the change is trying to do. If it is unclear, say so and ask before reviewing.
3. **Walk the checklist** in `references/checklist.md`, but only the sections that apply to the changed layers. Do not pad the review with sections that do not apply.
4. **Verify, don't guess.** For each finding, point at the exact file and line, explain the failure scenario (inputs, state, outcome), and say how confident you are.
5. **Report** using the format below.

## Output format

```
## Summary
<one or two sentences: what changed and overall verdict>

## Blocking
- `path/File.java:42` — <issue>. Scenario: <how it fails>. Fix: <suggestion>.

## Should fix
- ...

## Nits
- ...

## Missing tests
- <behaviour that is changed but not covered>
```

Omit empty sections. If there is nothing blocking, say so explicitly.

## Rules

- Prefer a few high-confidence findings over many speculative ones.
- Never invent line numbers or APIs. If you cannot see the code, say what you would need to see.
- Separate "this is a bug" from "this is a design preference".
- Do not rewrite the whole change; suggest the smallest fix.
