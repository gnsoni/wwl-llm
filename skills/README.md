# Copilot CLI Skills

This repository is a collection of task-specific agent skills for GitHub
Copilot CLI. Each skill lives in its own directory and has a `SKILL.md` file
with YAML front matter (`name` and `description`) followed by the instructions
Copilot should use for that task. Some skills also include scripts or reference
files.

Copilot selects skills based on the request and each skill's description. To
request a skill directly in an interactive CLI session, include its slash name,
for example:

```text
/solid-change-engineering Implement this feature while applying SOLID.
```

Skills provide instructions; they do not run their bundled scripts
automatically. A script runs only when the skill workflow calls for it. Review
scripts before running them, especially scripts that download or modify files.

## Skill index

### C# and .NET

- [csharp-expert](./csharp-expert/SKILL.md) — route C#/.NET tasks to the right specialist.
- [csharp-refactoring](./csharp-refactoring/SKILL.md) — behavior-preserving C# refactoring.
- [convert-blazor-server-to-webapp](./convert-blazor-server-to-webapp/SKILL.md) — migrate Blazor Server apps to Blazor Web Apps.
- [dotnet-breaking-changes](./dotnet-breaking-changes/SKILL.md) — assess and preserve .NET API compatibility.
- [dotnet-testability](./dotnet-testability/SKILL.md) — improve deterministic testing through appropriate seams.
- [dotnet-test-runner](./dotnet-test-runner/SKILL.md) — select and diagnose .NET test runs and coverage.
- [dotnet-webapi](./dotnet-webapi/SKILL.md) — build ASP.NET Core Web API endpoints and error handling.
- [setup-local-sdk](./setup-local-sdk/SKILL.md) — install and configure a local .NET SDK.

### MSBuild and build engineering

- [binlog-failure-analysis](./binlog-failure-analysis/SKILL.md) — investigate build failures from binary logs.
- [binlog-generation](./binlog-generation/SKILL.md) — capture MSBuild binary logs.
- [build-parallelism](./build-parallelism/SKILL.md) — diagnose build parallelism.
- [build-perf-baseline](./build-perf-baseline/SKILL.md) — measure and optimize build performance.
- [build-perf-diagnostics](./build-perf-diagnostics/SKILL.md) — diagnose build performance regressions.
- [check-bin-obj-clash](./check-bin-obj-clash/SKILL.md) — detect `bin`/`obj` path collisions.
- [copy-to-output-directory](./copy-to-output-directory/SKILL.md) — choose MSBuild copy behavior.
- [directory-build-organization](./directory-build-organization/SKILL.md) — organize shared MSBuild files.
- [eliminate-redundant-restores](./eliminate-redundant-restores/SKILL.md) — remove redundant package restores safely.
- [eval-performance](./eval-performance/SKILL.md) — diagnose MSBuild evaluation performance.
- [extension-points](./extension-points/SKILL.md) — choose MSBuild extension points.
- [find-repeated-work-within-one-build](./find-repeated-work-within-one-build/SKILL.md) — find duplicated work in one build.
- [including-generated-files](./including-generated-files/SKILL.md) — include generated files in builds.
- [incremental-build](./incremental-build/SKILL.md) — diagnose and repair incremental build behavior.
- [item-management](./item-management/SKILL.md) — manage MSBuild items and globs.
- [msbuild](./msbuild/SKILL.md) — route and troubleshoot MSBuild issues.
- [msbuild-antipatterns](./msbuild-antipatterns/SKILL.md) — identify common MSBuild anti-patterns.
- [msbuild-modernization](./msbuild-modernization/SKILL.md) — modernize legacy MSBuild projects.
- [property-patterns](./property-patterns/SKILL.md) — use MSBuild properties correctly.
- [resolve-project-references](./resolve-project-references/SKILL.md) — diagnose project-reference resolution time.
- [target-authoring](./target-authoring/SKILL.md) — author reliable custom MSBuild targets.
- [troubleshoot-binlog-mcp](./troubleshoot-binlog-mcp/SKILL.md) — diagnose Binlog MCP startup problems.

### Testing

- [test-authoring](./test-authoring/SKILL.md) — write, repair, and wire tests.
- [test-evidence](./test-evidence/SKILL.md) — verify tests detect changes and close mutation gaps.
- [test-review](./test-review/SKILL.md) — review test quality and coverage gaps.

### TypeScript

- [typescript-build-references](./typescript-build-references/SKILL.md) — configure TypeScript project references.
- [typescript-project-setup](./typescript-project-setup/SKILL.md) — set up a TypeScript project.
- [typescript-publish-types](./typescript-publish-types/SKILL.md) — validate and publish TypeScript declarations.
- [typescript-report-issue](./typescript-report-issue/SKILL.md) — prepare TypeScript issue reports.
- [typescript-strict](./typescript-strict/SKILL.md) — enable and maintain strict TypeScript checking.
- [typescript-update](./typescript-update/SKILL.md) — upgrade TypeScript safely.

### Cross-cutting and repository workflows

- [agentic-change-verification](./agentic-change-verification/SKILL.md) —
  build, test, and safely smoke-check affected applications after changes.
- [codeql](./codeql/SKILL.md) — configure and use CodeQL code scanning.
- [conventional-branch](./conventional-branch/SKILL.md) — name branches using Conventional Branch conventions.
- [conventional-commit](./conventional-commit/SKILL.md) — write Conventional Commits.
- [solid-change-engineering](./solid-change-engineering/SKILL.md) — apply SOLID principles to behavior changes.
- [workspace-file-management](./workspace-file-management/SKILL.md) — search, read, and safely manage workspace files.

## Use skills in a project

For skills that should apply to one repository, copy the selected skill
directories into that project's `.github/skills/` folder. Keep each complete
skill directory, including any `references/` or `scripts/` it contains. The
project path for a skill is
`<project>\.github\skills\<skill-name>\SKILL.md`; an arbitrary sibling folder
such as `myskills` is not discovered automatically.

PowerShell:

```powershell
$skillsRoot = 'C:\path\to\myskills'
$projectRoot = 'C:\path\to\my-project'
$destination = Join-Path $projectRoot '.github\skills'
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $skillsRoot 'solid-change-engineering') -Destination $destination -Recurse
Copy-Item -LiteralPath (Join-Path $skillsRoot 'workspace-file-management') -Destination $destination -Recurse
```

Bash (Linux/macOS):

```bash
SKILLS_ROOT=/path/to/myskills
PROJECT_ROOT=/path/to/my-project
mkdir -p "$PROJECT_ROOT/.github/skills"
cp -R "$SKILLS_ROOT/solid-change-engineering" \
      "$SKILLS_ROOT/workspace-file-management" \
      "$PROJECT_ROOT/.github/skills/"
```

To install every skill into the project, repeat the copy for each directory
containing `SKILL.md`. Prefer a selected set when the project only needs some
of these workflows. Keep project-wide instructions that should apply to every
task in `.github/copilot-instructions.md`; use skills for detailed workflows
that Copilot should load when relevant.

For user-wide skills shared across projects, Copilot CLI also supports
`~/.copilot/skills/` (on Windows, `%USERPROFILE%\.copilot\skills\`). Copy the
complete skill directory there to make it available across projects:

```powershell
$skillsRoot = 'C:\path\to\myskills'
$skillName = 'agentic-change-verification'
$destination = Join-Path $HOME '.copilot\skills'
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $skillsRoot $skillName) -Destination $destination -Recurse
```

For other supported locations and installation methods, see the
[Copilot CLI agent skills guide](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills).

After adding project skills:

1. Start Copilot CLI from the project root, or reload the current session with
   `/skills reload`.
2. Run `/skills list` and `/skills get <skill-name>` to confirm discovery and
   inspect the loaded skill's location.
3. Invoke a skill explicitly (for example, `/workspace-file-management Find
   the configuration file for this project`) or make a representative request
   and confirm Copilot selects the intended skill.

The CLI also supports `copilot skill list` outside an interactive session.

## Validate skills and scripts

### Skill files

For each skill, verify that:

- the directory contains `SKILL.md`;
- the YAML front matter has a `name` and `description`, and the name matches
  the directory;
- any linked references or scripts exist at the paths the skill uses; and
- the skill appears in `/skills list` and can be inspected with
  `/skills get <skill-name>` after reloading.

Copilot CLI skill-loading commands and locations can change; consult the
[official guide](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills)
for the current behavior.

### Bundled scripts

The skills folder contains five bundled script files:

| File | Purpose | Validation |
|---|---|---|
| [Compute-CrapScores.ps1](./dotnet-test-runner/scripts/Compute-CrapScores.ps1) | Compute CRAP scores from Cobertura reports. | Parse with PowerShell 7.1+; run against a real Cobertura report using `-OutputFormat json-v1`. |
| [CoverageData.ps1](./dotnet-test-runner/scripts/CoverageData.ps1) | Shared Cobertura parsing and normalization for the two coverage scripts. | Parse with PowerShell 7.1+; exercise through either coverage script. |
| [Extract-MethodCoverage.ps1](./dotnet-test-runner/scripts/Extract-MethodCoverage.ps1) | Extract method-level coverage from Cobertura reports. | Parse with PowerShell 7.1+; run against a real Cobertura report using `-OutputFormat json-v1`. |
| [find_untested_sources.py](./test-authoring/scripts/find_untested_sources.py) | Heuristically pair source files with test files using tree-sitter. | Requires `tree-sitter-language-pack==1.8.1`; run with an absolute repository root and optionally `--output-format json-v1`. |
| [Find-UntestedSources.cs](./test-authoring/scripts/Find-UntestedSources.cs) | Pair C# source and test files using Roslyn syntax analysis. | Requires .NET SDK 10 file-based app support; run with an absolute repository root and optionally `--output-format json-v1`. |

`CoverageData.ps1` is a library script and is dot-sourced by the two command
scripts; it is not intended to run by itself. The coverage scripts use
`SHA256.HashData` and `Convert.ToHexString`, APIs not present in Windows
PowerShell 5.1, so use PowerShell 7.1 or later for them.

For the Python analyzer, install its declared dependency in an isolated
environment before running it:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install tree-sitter-language-pack==1.8.1
```

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install tree-sitter-language-pack==1.8.1
```

Then run the analyzer with an absolute repository root:

```text
python test-authoring/scripts/find_untested_sources.py <absolute-repo-root> --limit-untested 10 --output-format json-v1
```

For the C# analyzer:

```text
dotnet run test-authoring/scripts/Find-UntestedSources.cs -- <absolute-repo-root> --top 10 --output-format json-v1
```

The Python and C# analyzers use static source-to-test pairing heuristics; their
results are not behavioral coverage. For full script checks, also run the
script's representative workflow with valid inputs and verify its exit code,
diagnostics, and output. Do not treat syntax parsing alone as runtime
validation.

### Validation performed for this repository

- The three PowerShell scripts bundled under `skills` passed parser checks.
- The Python analyzer had no workspace diagnostics and passed Python AST parsing and a
  runtime run restricted to Python files (exit 0). An unfiltered run returned
  partial results because the Tree-sitter parser marked the file-based C#
  script and three PowerShell scripts unassessed; native C#/PowerShell parsing
  was checked separately.
- The C# analyzer passed editor diagnostics and ran successfully with .NET SDK
  10.0.401 against a directory containing no C# files. Scanning this repository
  itself reports its own file-based `#:` directives as unassessed input; that
  is a limitation of scanning the analyzer as ordinary source, not a compile
  failure of the script.
- The coverage scripts passed syntax parsing, but their runtime was not
  verified here: this environment has Windows PowerShell 5.1 and lacks the
  PowerShell 7.1+ runtime APIs they use.

## Using these skills with Ollama

Skills are Markdown instructions and are not tied to a specific model. They
must be loaded by a compatible coding assistant; Ollama by itself does not
discover or load this folder. Install skills in a supported location for your
assistant, then select an Ollama model separately if the assistant supports
local models.

For this project's Codewriter setup and how the two folders fit together, see
the [project overview](../README.md) and [Ollama guide](../ollama-make/README.md).

Skills guide the assistant but do not add tools or guarantee correct results.
Review changes and run the project's real build and tests.
