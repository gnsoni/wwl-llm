---
name: agentic-change-verification
description: >-
  ALWAYS USE after making any source-code or executable-configuration change
  in a repository, in any language. Build or compile every affected
  application/project, run the focused relevant tests, perform a safe bounded
  runtime smoke check when possible, and inspect compiler, test, and runtime
  output for errors. Diagnose and repair in-scope regressions before reporting.
  DO NOT USE for read-only reviews, questions, or changes that did not modify
  repository files.
license: MIT
metadata:
  portability: portable
---

# Agentic Change Verification

Use this workflow after implementation edits to catch compile failures and
runtime errors before reporting the task complete. A successful build alone
does not prove that the application starts or runs without errors.

## Workflow

1. **Identify what changed.** Determine the affected projects and executable
   configurations from the changed files, repository instructions, project
   files, and existing scripts or CI workflows. In a monorepo, verify each
   affected application/project; do not build unrelated components merely
   because they share the repository.
2. **Choose the repository's real checks.** Prefer documented commands and
   scripts. Otherwise use the project's configured build/test tooling. Do not
   invent commands, install dependencies or global tools, or change project
   configuration just to make a check run.
3. **Compile/build after the edits.** Run the appropriate build for each
   affected executable/project and retain the actual exit code and diagnostic
   output. Run focused tests that cover the changed behavior, following any
   more specific loaded skill's testing workflow.
4. **Exercise runtime behavior safely.** When the project documents a
   runnable entry point or smoke-test path, run it with bounded input and a
   timeout. Inspect its actual console output and available application logs
   for error-level messages, unhandled exceptions, crashes, and failed
   startup/health checks. A nonzero exit code is a failure even if no error
   text is printed. Do not treat every stderr line as an application error
   without checking its meaning.
5. **Respect runtime boundaries.** Do not run against production systems,
   send real notifications, mutate shared data, or invoke commands with
   unclear side effects. Do not expose secrets in output. For long-running
   services, prefer an existing test host or documented health check; do not
   leave processes you started running. If a safe bounded runtime check is
   unavailable, report it as not run and explain why.
6. **Repair and repeat when appropriate.** For a failed build, test, or smoke
   check, inspect the real diagnostics, identify whether the failure is caused
   by the change, and fix only in-scope causes. Rerun the failed check after a
   relevant fix. Do not hide, suppress, or skip failures to obtain a green
   result. If the failure is unrelated or cannot be resolved safely, stop and
   report the exact blocker.
7. **Report evidence.** State the commands/checks run and their outcomes:
   build/compile, tests, runtime smoke check, and observed error-level logs.
   Mark each as passed, failed, not run, or blocked. Never claim there were no
   errors if output was not inspected. For documentation-only changes, say
   runtime verification is not applicable; run a build only when the
   repository requires it or the change could affect executable behavior.

## Completion criteria

- Every affected executable/project has a successful configured build, or a
  specific blocker is reported.
- Relevant focused tests pass, or their failure/not-run status is reported.
- A safe runtime smoke check is clean when one is available; otherwise its
  omission and reason are explicit.
- Compiler, test, and runtime errors are reported accurately and are not
  mistaken for warnings or benign stderr output.
