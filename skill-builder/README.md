# Skill builder

This folder contains a PowerShell script for downloading selected skills from
upstream projects into this project's `skills` folder. The included JSON file
records upstream sources and revisions. Each successful run also writes an
updated `UPSTREAM-SKILLS.json` file into the destination folder.

The builder is optional. You can use the skills already in `skills` without
running it.

## Before you start

- Install Git and PowerShell 5.1 or later.
- Open PowerShell in the main project folder.
- Review the changes before replacing any existing skills.

## Preview and run

First preview the default download without changing files:

```powershell
.\skill-builder\skill-builder.ps1 -Destination .\skills -WhatIf
```

If the preview looks right, run it without `-WhatIf`:

```powershell
.\skill-builder\skill-builder.ps1 -Destination .\skills
```

This adds the default selection of upstream skills to `skills`. Existing
folders with the same skill names are skipped.

To include the builder's optional extended selection, add `-IncludeExtended`:

```powershell
.\skill-builder\skill-builder.ps1 -Destination .\skills -IncludeExtended
```

Use `-Force` only when you want to replace skill folders that already exist:

```powershell
.\skill-builder\skill-builder.ps1 -Destination .\skills -Force
```

The script downloads files from public GitHub repositories, but does not run
the downloaded scripts. Review imported skills and their bundled files before
using them. After updating, follow the [skills guide](../skills/README.md) to
install or reload the skills in your coding assistant.
